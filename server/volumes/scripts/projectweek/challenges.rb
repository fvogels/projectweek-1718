require 'pathname'
require 'erb'
require 'digest'

require 'brainfuck'
require 'projectweek/db'
require 'projectweek/log'
require 'projectweek/challenges/restrictions'
require 'projectweek/challenges/inputs'
require 'projectweek/challenges/judging'
require 'projectweek/challenges/description'
require 'projectweek/challenges/scoring'
require 'projectweek/challenges/templates'


module Challenges

    LOGGER = Log::ProgNamer.new(Log.log, "Challenges")

    class ChallengeNotFoundError < StandardError; end
    class Failure < StandardError; end

    module Internals
        BY_PATH = {}
        BY_ID = {}

        class Challenge
            include Challenges::Scoring::Split
            include Challenges::Description::Markdown
            include Challenges::Judging::IntegerJudgment
    
            def initialize(directory:, path:)
                @directory = directory
                @path = path

                restrictions do
                    seconds_between_submissions 60
                end
            end
    
            def hash(x)
                Digest::SHA2.hexdigest(x.to_s)[0..6].to_i(16)
            end
    
            attr_reader :path, :directory
    
            # Gets/sets id
            def id(x = nil)
                @id = @id || hash(x)
            end
    
            # Respond to get request
            def get(student_id:)
                stats = self.statistics

                {
                    description: description,
                    inputs: inputs.to_hash,
                    pastSubmissions: past_submissions(student_id).map(&:to_hash),
                    status: status_for(student_id: student_id),
                    nextScore: stats[:next_score],
                    score: score_for(student_id: student_id),
                    nSolved: stats[:n_solved]
                }.to_json
            end

            def status_for(student_id:)
                judgment = Database.find_judgment(student_id: student_id, challenge: self)

                if judgment.score
                    if judgment.score > 0
                        'valid'
                    else
                        'invalid'
                    end
                else
                    'unanswered'
                end
            end
    
            # Performed before accepting post request to verify if the restrictions are not violated (e.g. submission limit)
            def post_check(student_id:, data:)
                typecheck do
                    assert student_id: string, data: hash
                end
    
                messages = []
    
                unless inputs.validate data
                    messages << "Ongeldige inzendingsdata"
                end
    
                past_submissions = self.past_submissions(student_id)
                restriction = @submission_restriction
                messages += restriction.verify(past_submissions)
    
                messages
            end
    
            # Respond to post request; called after post_check verified input
            def post(student_id:, post_data:, ip_address:)
                typecheck do
                    assert student_id: string, post_data: hash, ip_address: string
                end
    
                Database.add_submission(student_id: student_id, challenge_id: @id, data: post_data, ip_address: ip_address)
                
                { status: 'ok' }.to_json
            end
    
            def inputs(&block)
                if block_given?
                    context = InputsContext.new
                    context.instance_eval(&block)
                    @inputs = context.build
                else
                    @inputs
                end
            end
    
            def judgment_type(&block)
                if block_given?
                    context = Challenges::Judging::Types::Context.new
                    @judgment_type = context.instance_eval(&block)
                else
                    @judgment_type
                end
            end
    
            def restrictions(&block)
                context = SubmissionRestrictions::Context.new
    
                @submission_restriction = context.instance_eval(&block)
            end
    
            def past_submissions(student_id)
                Database.find_submissions(student_id: student_id, challenge_id: @id)
            end
    
            def test
                # Empty by default
            end
    
            def fail
                raise ChallengeFailure
            end
    
            def in_challenge_directory
                Dir.chdir @directory.to_s do
                    yield
                end
            end

            def statistics
                data = get_db_data

                { next_score: data.next_score, n_solved: data.n_solved }
            end

            def get_db_data
                Database::Challenge.find(id)
            end

            # Fetches score for given student
            def score_for(student_id:)
                Database.find_judgment(student_id: student_id, challenge: self).score
            end
        end

        def self.root_directory
            Settings::CHALLENGES_ROOT
        end
    
        def self.challenge_directory(*path)
            path.inject(root_directory, :+)
        end

        def self.load_challenge(*path)
            typecheck do
                assert path: array(string)
            end

            directory = challenge_directory(*path)
            file_path = directory + 'challenge.rb'

            if not file_path.exist?
                LOGGER.error("Failed to load challenge #{path.join('/')}")

                raise ChallengeNotFoundError, path.join('/')
            else
                # Read code as string
                code = file_path.read

                # Create new Challenge subclass
                fresh_class = Class.new(Challenge)

                # Instantiate challenge object
                challenge = fresh_class.new(directory: directory, path: path)

                # Fetch bindings
                bindings = challenge.instance_eval { binding }
                
                # Evaluate code inside object
                eval code, bindings, file_path.to_s

                # Store in tables
                BY_PATH[path.join('/')] = challenge
                BY_ID[challenge.id] = challenge

                # Update database
                unless Database::Challenge.exists? challenge.id
                    LOGGER.info("Updating database for challenge #{path.join('/')}")

                    Database::Challenge.create(challenge_id: challenge.id, next_score: challenge.initial_score)
                end

                LOGGER.info("Successfully loaded challenge #{path.join('/')}")

                # Return challenge object
                challenge
            end
        end

        # Enumerates paths. Each path is an array of strings
        def self.find_all_challenge_paths
            queue = [ { path: [], directory: root_directory } ]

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

        def self.load_all_challenges
            LOGGER.info("Loading all challenges")

            find_all_challenge_paths do |path|
                typecheck do
                    assert path: array(string)
                end

                load_challenge(*path)
            end
        end
    end

    def self.find_challenge(*path)
        path_string = path.join '/'

        if Internals::BY_PATH.has_key? path_string
            Internals::BY_PATH[path_string]
        else
            LOGGER.error "find_challenge(#{path_string}) failed"

            raise ChallengeNotFoundError, "No challenge with path #{path_string}"
        end
    end

    def self.find_challenge_by_regex(regex)
        Internals::BY_PATH.keys.select do |path|
            regex =~ path
        end.map do |path|
            Internals::BY_PATH[path]
        end
    end

    def self.find_challenge_by_id(challenge_id)
        if Internals::BY_ID.has_key? challenge_id
            Internals::BY_ID[challenge_id]
        else
            LOGGER.error "find_challenge_by_id(#{challenge_id}) failed"

            raise ChallengeNotFoundError, "No challenge with id #{challenge_id}"
        end
    end

    def self.find_all_challenges
        if block_given?
            Internals::BY_PATH.values.each do |challenge|
                yield challenge
            end
        else
            result = []

            find_all_challenges do |challenge|
                result << challenge
            end

            result
        end
    end

    def self.count
        Internals::BY_ID.size
    end

    def self.reset
        LOGGER.info "Resetting challenges"

        Internals::BY_PATH.clear
        Internals::BY_ID.clear
        Internals.load_all_challenges
    end

    # Initialization
    Internals.load_all_challenges
end
