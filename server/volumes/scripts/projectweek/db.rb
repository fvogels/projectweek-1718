require 'rubygems'
require 'bundler/setup'

require 'active_record'
require 'active_support'
require 'with_advisory_lock'
require 'securerandom'
require 'digest'

require 'projectweek/log'


ActiveRecord::Base.establish_connection(
    :adapter  => "postgresql",
    :host     => "db",
    :username => "postgres",
    :database => "projectweek"
)


module Database
    #
    # ORM Classes
    #
    class Student < ActiveRecord::Base

    end

    class Submission < ActiveRecord::Base
        belongs_to :student
        belongs_to :challenge
        enum status: { unjudged: 'unjudged', judging: 'judging', judged: 'judged' }

        def to_hash
            { data: self.data, timestamp: self.timestamp, status: self.status }
        end
    end

    class Judgment < ActiveRecord::Base
        belongs_to :student
        belongs_to :challenge
    end

    class Challenge < ActiveRecord::Base

    end

    #
    # Error classes
    #
    class DatabaseError < StandardError; end

    class UnknownStudentError < DatabaseError; end

    class StudentAlreadyExistsError < DatabaseError; end


    def self.logger
        Log.database_logger
    end
  
    def self.hash_password(password, salt)
        Digest::SHA2.hexdigest(password + salt)
    end

    def self.add_student(id:, fname:, lname:, password:, silent: false)
        logger.info('Database') { "Adding student id='#{id}' fname='#{fname}' lname='#{lname}'" }

        if Student.exists? id
            logger.error('Database') { "Student with id #{id} already exists" }

            unless silent
                raise StudentAlreadyExistsError
            end
        else
            salt = SecureRandom.hex(8)
            hash = hash_password password, salt

            Student.create(student_id: id, first_name: fname, last_name: lname, password_hash: hash, password_salt: salt)
        end
    end

    # Returns nil if authentication failed,
    # or { first_name:, last_name: } in case of success.
    def self.verify_password(id:, password:)
        logger.info('Database') { "Verifying password for student #{id}" }

        begin
            student = Student.find(id)
            password_hash = student.password_hash
            password_salt = student.password_salt

            
            # TODO!!
            # result = hash_password(password, password_salt) == password_hash
            result = password == 't'

            if result
                { first_name: student.first_name, last_name: student.last_name }
            else
                nil
            end

        rescue ActiveRecord::RecordNotFound
            raise UnknownStudentError
        end
    end

    def self.add_submission(student_id:, challenge_id:, data:, ip_address:, timestamp: DateTime.now)
        typecheck do
            assert student_id: string, challenge_id: integer, data: hash, ip_address: string, timestamp: of_class(DateTime)
        end
        
        logger.info('Database') { "Adding submission for student #{student_id}, challenge #{challenge_id}, data #{data}, ip #{ip_address}" }

        Submission.create(student_id: student_id, challenge_id: challenge_id, data: data, timestamp: timestamp, ip_address: ip_address, status: :unjudged)
    end

    def self.find_submissions(student_id:, challenge_id:)
        Submission.where({student_id: student_id, challenge_id: challenge_id})
    end

    def self.find_unjudged_submissions
        Submission.where(status: :unjudged).order(:timestamp)
    end

    def self.find_judging_submissions
        Submission.where(status: :judging).order(:timestamp)
    end

    def self.unjudge_all_submissions
        Submission.all.update_all(:status => 'unjudged')
    end

    def self.find_judgment(student_id:, challenge:)
        challenge_id = challenge.id

        logger.info('Database') { "Fetching judgment for student #{student_id}, challenge #{challenge_id}" }

        begin
            Judgment.create(student_id: student_id, challenge_id: challenge_id, data: challenge.default_data)
        rescue ActiveRecord::RecordNotUnique
            Judgment.where(student_id: student_id, challenge_id: challenge_id).first
        end
    end

    def self.find_judgments_for_student(student_id:)
        Judgment.where(student_id: student_id)
    end

    def self.find_unscored_challenge_ids
        Challenge.where(dirty: true).map do |challenge|
            challenge.challenge_id
        end
    end

    # Returns hash { student_id, first_name, last_name, total_score }
    # totalScore is 0 if no judgments are found
    def self.find_student_scores
        ActiveRecord::Base.connection.execute(<<-END).to_a
        SELECT students.student_id,
               first_name,
               last_name,
               COALESCE(SUM(judgments.score), 0) as total_score
        FROM students LEFT JOIN judgments on students.student_id=judgments.student_id
        GROUP BY students.student_id
        END
    end
end
