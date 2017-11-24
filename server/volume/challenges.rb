require 'pathname'
require 'erb'
require 'digest'

require_relative './brainfuck.rb'
require_relative './db.rb'
require_relative './challenges-restrictions.rb'
require_relative './challenges-inputs.rb'
require_relative './challenges-regexp.rb'
require_relative './challenges-description.rb'


module Challenges

    class ChallengeNotFoundError < StandardError; end
    class Failure < StandardError; end

    class Challenge
        def initialize(directory:, path:)
            @directory = directory
            @path = path
            @id = compute_id(path)
            @submission_restriction = SubmissionRestrictions::TimeBetweenSubmissions.new(60)
        end

        def compute_id(path)
            hash = Digest::SHA2.hexdigest(path.join('/'))
    
            hash[0..6].to_i(16)
        end

        attr_reader :path, :directory, :id

        def bindings
            binding
        end

        # Default implementation reads description from file
        def description
            Description.markdown((@directory + 'description.md').read)
        end

        # Respond to get request
        def get(student_id:)
            {
                 description: description,
                 inputs: @inputs.to_hash,
                 pastSubmissions: past_submissions(student_id).map(&:to_hash)
            }.to_json
        end

        # Performed before accepting post request to verify if the restrictions are not violated (e.g. submission limit)
        def post_check(student_id:)
            past_submissions = self.past_submissions(student_id)
            restriction = @submission_restriction

            restriction.verify(past_submissions)
        end

        # Respond to post request
        def post(student_id:, post_data:, ip_address:)
            Database.add_submission(student_id: student_id, challenge_id: @id, data: post_data, ip_address: ip_address)
            
            { status: 'ok' }.to_json
        end

        def inputs(&block)
            context = InputsContext.new
            context.instance_eval(&block)
            @inputs = context.build
        end

        def has_inputs?
            @inputs
        end

        def restrictions(&block)
            context = SubmissionRestrictions::Context.new

            @submission_restriction = context.instance_eval(&block)
        end

        def past_submissions(student_id)
            Database.find_submissions(student_id: student_id, challenge_id: @id)
        end

        def test
            # NOP
        end

        def fail
            raise ChallengeFailure
        end
    end

    def self.root_directory
        Pathname.new './challenges'
    end

    def self.challenge_directory(*path)
        path.inject(root_directory, :+)
    end

    def self.find_challenge(*path)
        directory = challenge_directory(*path)
        file_path = directory + 'challenge.rb'

        if not file_path.exist?
            raise ChallengeNotFoundError
        else
            code = file_path.read
            context = Challenge.new(directory: directory, path: path)
            
            eval code, context.bindings, file_path.to_s

            context
        end
    end

    def self.find_all_challenge_paths
        queue = [ { path: [], directory: Pathname.new('./challenges') } ]

        while not queue.empty?
            current = queue.shift
            file_path = current[:directory] + 'challenge.rb'

            if file_path.file?
                yield current[:path]
            else
                current[:directory].children.each do |pathname|
                    if pathname.directory?
                        queue << { path: current[:path] + [pathname.basename.to_s], directory: pathname }
                    end
                end
            end
        end
    end

    def self.find_all_challenges
        find_all_challenge_paths do |path|
            yield find_challenge(*path)
        end
    end
end