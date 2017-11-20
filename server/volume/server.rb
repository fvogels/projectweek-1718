require 'rubygems'
require 'bundler/setup'

require 'sinatra'
require 'sinatra/namespace'
require 'json'

require_relative './challenges.rb'
require_relative './settings.rb'

set :bind, '0.0.0.0'
set :server, :thin
enable :sessions


module LoginHelpers
    def logged_in?
        session.has_key?(:student_id) and not session[:student_id].nil?

        true # TODO REMOVE!!
    end

    def student_id
        session[:student_id]

        'r1234567' # TODO REMOVE!!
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
        JSON.parse(request.body.read)
    end

    def logger
        Settings.server_logger
    end

    def ip_address
        request.ip
    end
end


helpers LoginHelpers, MiscHelpers


get '/' do
    redirect '/challenges/'
end

get '/login' do
    "<html>Login page</html>"
end

get '/login/:id' do |id|
    login id
    redirect '/index.html'
end

get '/logout' do
    logout
end


get '/challenges/*' do |path_string|
    if not logged_in?
        redirect '/login'
    else        
        send_file 'static/index.html'
        # "<html>#{path_string}</html>"
    end
end


# REST API
namespace '/api/v1' do
    get '/challenges/*' do |path_string|
        begin
            logger.info('Server') { "Student #{student_id} gets challenge #{path_string}" }

            path = path_string.split('/')
            challenge = Challenges.find_challenge(*path)

            challenge.get(student_id: student_id)

        rescue Challenges::ChallengeNotFoundError
            halt 404
        end
    end

    post '/challenges/*' do |path_string|
        begin
            logger.info('Server') { "Student #{student_id} posts to challenge #{path_string}" }

            path = path_string.split('/')
            challenge = Challenges.find_challenge(*path)

            post_check_messages = challenge.post_check(student_id: student_id)

            if post_check_messages.empty?
                challenge.post(student_id: student_id, post_data: post_data, ip_address: ip_address)
            else
                { status: 'nok', reasons: post_check_messages }.to_json
            end

        rescue Challenges::ChallengeNotFoundError
            halt 404
        end
    end
end



after do
  ActiveRecord::Base.clear_active_connections!
end

set :public_folder, 'static'
