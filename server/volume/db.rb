require 'rubygems'
require 'bundler/setup'

require 'active_record'
require 'active_support'
require 'with_advisory_lock'
require 'securerandom'
require 'digest'

require_relative './settings.rb'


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
  end


  #
  # Error classes
  #
  class DatabaseError < StandardError; end

  class UnknownStudentError < DatabaseError; end

  class StudentAlreadyExistsError < DatabaseError; end


  def self.logger
    Settings.database_logger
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

  def self.verify_password(id:, password:)
    logger.info('Database') { "Verifying password for student #{id}" }

    begin
      student = Student.find(id)
      password_hash = student.password_hash
      password_salt = student.password_salt

      hash_password(password, password_salt) == password_hash
    rescue ActiveRecord::RecordNotFound
      raise UnknownStudentError
    end
  end

  def self.add_submission(student_id:, data:)
    Submission.create(student_id: student_id, value: data)
  end

  def self.find_submissions(student_id:, challenge_id:)
    Submission.where({student_id: student_id, challenge_id: challenge_id})
  end
end




# class UnknownSessionError < StandardError; end
# class UnknownStudentError < StandardError; end
# class UnknownPortalError < StandardError; end

# def find_session(session_id)
#   sessions = Session.where(session_id: session_id)
  
#   if sessions.blank?
#     raise UnknownSessionError
#   end

#   sessions.first
# end

# def find_student(student_id)
#   students = Student.where(student_id: student_id)
  
#   if students.blank?
#     raise UnknownStudentError
#   end

#   students.first
# end

# def find_portal(portal_id)
#   portals = Portal.where(portal_id: portal_id)

#   if portals.blank?
#     raise UnknownPortalError
#   end

#   portals.first
# end

# def create_session(description)
#   Session.create(description: description)
# end

# def create_student(student_id:, fname:, lname:)
#   Student.create(student_id: student_id, fname: fname, lname: lname)
# end

# def create_portal(portal_id)
#   now = DateTime.now

#   Portal.create(portal_id: portal_id, birth: now, death: now - 1.seconds)
# end

# def find_open_portals
#   now = DateTime.now  

#   Portal.where("? BETWEEN birth AND death", now)
# end


# def quick(portal_id, description)
#   s = create_session description
#   p = find_portal portal_id
#   p.open! s
# end

# def reopen(portal_id)
#   p = find_portal portal_id

#   p.reopen!
# end

# def close(portal_id)
#   p = find_portal portal_id
  
#     p.close!
# end