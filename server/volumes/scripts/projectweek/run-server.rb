require 'rubygems'
require 'bundler/setup'

require 'sinatra'
require 'sinatra/namespace'
require 'json'

require 'projectweek/challenges'
require 'projectweek/settings'
require 'projectweek/log'
require 'projectweek/authenticate'


set :bind, '0.0.0.0'
set :server, :thin

if Settings.development_mode?
    set :environment, :development # TODO development test production
else
    set :environment, :production # TODO development test production
end

enable :sessions


$serverlog = Log::ProgNamer.new(Log.log, "Server")

module LoginHelpers
    def logged_in?
        session.has_key?(:student_id) and not session[:student_id].nil?
    end

    def rest_readable?
        logged_in? or Settings.development_mode?
    end

    def rest_writeable?
        logged_in? && !Settings.readonly_mode?
    end

    def student_id
        session[:student_id]
    end

    def login(student_id)
        session[:student_id] = student_id
    end

    def logout
        session[:student_id] = nil
    end
end


module MiscHelpers
    def post_data
        request.body.read
    end

    def post_json
        JSON.parse post_data
    end

    def ip_address
        request.ip
    end

    def find_challenge(path:)
        begin
            Challenges.find_challenge(*path)
        rescue Challenges::ChallengeNotFoundError
            halt 404
        end
    end
end


helpers LoginHelpers, MiscHelpers


get '/' do
    redirect '/challenges'
end

get '/login' do
    send_file((Settings::STATIC_RESOURCES_ROOT + 'index.html').to_s)
end

get '/login/:id' do |id|
    login id

    redirect '/challenges'
end

post '/login' do
    credentials = post_json

    if not ['login', 'password'].all? { |key| credentials.has_key? key }
        $serverlog.warn "POST /login: someone is doing something iffy from #{ip_address}; sent #{credentials.inspect}"

        halt 400
    else
        student_id = credentials['login']
        password = credentials['password']

        begin
            # Fetch student name from DB
            student_name = Database.find_student_name(student_id: student_id)

            $serverlog.info "Student #{student_id} (#{student_name.first_name} #{student_name.last_name}) trying to log in"

            authenticated = authenticate(id: student_id, password: password)

            if authenticated
                # Tell Sinatra about the login
                login student_id

                $serverlog.info "Student #{student_id} (#{student_name.first_name} #{student_name.last_name}) successfully logged in"

                {
                    success: true,
                    first_name: student_name.first_name,
                    last_name: student_name.last_name
                }.to_json

            else
                $serverlog.info "Student #{student_id} (#{student_name.first_name} #{student_name.last_name}) authentication failed"

                { success: false, reason: "Authenticatie mislukt" }.to_json
            end

        rescue Database::UnknownStudentError
            $serverlog.info "Rejected student #{student_id}"

            { success: false, reason: "Student met id #{student_id} zit niet in database" }.to_json

        rescue StandardError => e
            $serverlog.error "Unexpected exception while processing POST /login for #{student_id}: #{e.message}"

            { success: false, reason: "Onverwachte fout" }.to_json
        end
    end
end

get '/logout' do
    logout

    redirect '/login'
end

get '/scores' do
    if not logged_in?
        redirect '/login'
    else
        send_file((Settings::STATIC_RESOURCES_ROOT + 'index.html').to_s)
    end
end

get '/challenges' do
    if not logged_in?
        redirect '/login'
    else
        send_file((Settings::STATIC_RESOURCES_ROOT + 'index.html').to_s)
    end
end

get '/challenges/*' do |path_string|
    if not logged_in?
        redirect '/login'
    else
        $serverlog.info "Challenge resource request #{path_string} by #{student_id}"
        
        path = path_string.split '/'
        challenge_path = path[0...-1]
        resource_name = path[-1]
        challenge = find_challenge(path: challenge_path)

        # Path in challenge directory
        resource_path = challenge.directory + 'resources' + resource_name

        # Path in shared static directory
        shared_path = Settings::STATIC_RESOURCES_ROOT + resource_name

        # Find first path that leads to existing file
        to_send = [ resource_path, shared_path ].find(nil) do |p|
            p.file?
        end

        if not to_send
            # File nowhere to be found
            halt 404
        else
            send_file to_send.to_s
        end
    end
end


# REST API
namespace '/api/v1' do
    # Get scores
    get '/scores' do
        if not rest_readable?
            $serverlog.info "GET /scores refused for #{ip_address}"

            halt 401
        else
            $serverlog.info "GET /scores by #{student_id}"
        
            Database.find_student_scores.to_json
        end
    end

    # Get challenge list
    get '/challenges' do
        if not rest_readable?
            $serverlog.info "GET /challenges refused for #{ip_address}"

            halt 401
        else
            $serverlog.info "GET /challenges by #{student_id}"

            challenges = Challenges.find_all_challenges

            # Fetch scores in one go
            scores = {}
            judgments = Database::find_judgments_for_student(student_id: student_id).each do |judgment|
                scores[judgment.challenge_id] = judgment.score
            end

            { :challenges => challenges.map do |challenge|
                statistics = challenge.statistics

                { 
                    :path => challenge.path.join('/'),
                    :score => scores[challenge.id],
                    :nextScore => statistics[:next_score],
                    :nSolved => statistics[:n_solved]
                }
            end }.to_json
        end
    end

    # Get challenge-specific information
    get '/challenges/*' do |path_string|
        if not rest_readable?
            $serverlog.info "GET /challenges/#{path_string} refused for #{ip_address}"

            halt 401
        else
            begin
                $serverlog.info "GET challenge #{path_string} by #{student_id}"

                challenge = find_challenge(path: path_string.split('/'))
                challenge.get(student_id: student_id)

            rescue Challenges::ChallengeNotFoundError
                halt 404
            end
        end
    end

    # Challenge submission
    post '/challenges/*' do |path_string|
        if not rest_writeable?
            halt 401
        else
            begin
                $serverlog.info "POST challenge #{path_string} by #{student_id}"

                challenge = find_challenge(path: path_string.split('/'))
                submitted_data = post_json
                post_check_messages = challenge.post_check(student_id: student_id, data: submitted_data)

                if post_check_messages.empty?
                    challenge.post(student_id: student_id, post_data: submitted_data, ip_address: ip_address)

                    { status: 'ok', messages: [ 'Goed ontvangen. Je inzending zal binnenkort beoordeeld worden.' ] }.to_json
                else
                    { status: 'nok', messages: post_check_messages }.to_json
                end

            rescue Challenges::ChallengeNotFoundError
                halt 404

            rescue JSON::ParserError
                halt 400
            end
        end
    end

    get '/status' do
        {
            development_mode: Settings.development_mode?,
            readonly_mode: Settings.readonly_mode?
        }.to_json
    end
end


after do
  ActiveRecord::Base.clear_active_connections!
end

set :public_folder, Settings::STATIC_RESOURCES_ROOT.to_s
