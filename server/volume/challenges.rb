require 'pathname'
require 'erb'
require 'digest'

require_relative './brainfuck.rb'
require_relative './validators.rb'
require_relative './db.rb'

module Challenges
    class Input
        def initialize(variable, validator)
            @variable = variable
            @validator = validator
        end

        def to_hash
            {
                variable: @variable,
                validator: @validator.to_hash
            }
        end

        attr_reader :variable
    end

    class InputDefinitions
        def initialize(inputs)
            @inputs = inputs
        end

        def to_hash
            inputs = @inputs.map { |input| input.to_hash }
        end
    end

    class InputsContext
        def initialize
            @inputs = []
        end

        def add_input(input)
            variable_in_use = @inputs.any? do |i|
                input.variable == i.variable
            end

            if variable_in_use
                raise 'Multiple inputs with same name!'
            else
                @inputs << input
            end
        end

        def brainfuck(variable, max_size: 100)
            validator = Validators::Regex.new("^[-+<>.,\\[\\]]{1,#{max_size}}$")

            add_input( Input.new(variable, validator) )
        end

        def build
            InputDefinitions.new @inputs
        end
    end


    class ChallengeNotFoundError < StandardError
    end

    # Used as context to read in challenges
    class ChallengeContext
        def initialize(directory:, path:)
            @directory = directory
            @path = path
            @id = compute_id(path)
        end

        def compute_id(path)
            hash = Digest::SHA2.hexdigest(path.join('/'))
    
            hash[0..6].to_i(16)
        end

        attr_reader :path, :location, :id

        def bindings
            binding
        end

        def description
            (@directory + 'description.md').read
        end

        # Default implementation for get
        def get(student_id:)
            {
                 description: description,
                 inputs: @inputs.to_hash,
                 pastSubmissions: past_submissions(student_id).map(&:to_hash)
            }.to_json
        end

        def post(student_id:, post_data:, ip_address:)
            Database.add_submission(student_id: student_id, challenge_id: @id, data: post_data, ip_address: ip_address)
            
            { status: 'ok' }.to_json
        end

        def inputs(&block)
            context = InputsContext.new
            context.instance_eval(&block)
            @inputs = context.build
        end

        def past_submissions(student_id)
            Database.find_submissions(student_id: student_id, challenge_id: @id)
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
            context = ChallengeContext.new(directory: directory, path: path)
            
            eval code, context.bindings, file_path.to_s

            context
        end
    end

    def self.find_all_challenge_paths
        queue = [ { path: [], location: Pathname.new('./challenges') } ]

        while not queue.empty?
            current = queue.shift
            file_path = current[:location] + 'challenge.rb'

            if file_path.file?
                yield current[:path]
            else
                current[:location].children.each do |pathname|
                    if pathname.directory?
                        queue << { path: current[:path] + [pathname.basename.to_s], location: pathname }
                    end
                end
            end
        end
    end

    def self.find_all_challenges
        find_all_challenge_paths do |path|
            find_challenge(*path)
        end
    end
end