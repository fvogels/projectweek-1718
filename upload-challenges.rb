require 'net/scp'
require 'pathname'


SERVER      = 'leone.ucll.be'
PORT        = 22345
LOCAL_ROOT  = Pathname.pwd.expand_path + 'challenges'
REMOTE_ROOT = Pathname.new "/www/projectweek/challenges"

def default_settings
    { server: SERVER, port: PORT, username: ENV['LEONE_REMOTE_LOGIN'], password: ENV['LEONE_REMOTE_PASSWORD'] }
end
  
def self.scp_connect(**opts)
    opts     = default_settings.merge opts
    
    server   = opts[:server]
    username = opts[:username]
    port     = opts[:port]
    password = opts[:password]
    
    puts "SCP'ing to #{username}@#{server}:#{port}"

    Net::SCP.start(server, username, :port => port, :password => password) do |scp|
      yield scp
    end

    puts "Disconnected SCP from #{server}"
end

def self.ssh_connect(**opts)
    opts     = default_settings.merge opts
    
    server   = opts[:server]
    username = opts[:username]
    port     = opts[:port]
    password = opts[:password]
    
    puts "SSH'ing to #{username}@#{server}:#{port}"

    Net::SSH.start(server, username, :port => port, :password => password) do |ssh|
      yield ssh
    end

    puts "Disconnected SSH from #{server}"
end


class UploadContext
    def initialize(ssh, scp)
        @ssh = ssh
        @scp = scp
    end
    
    def transfer(local_path, remote_path)
        puts "Copying #{local_path} to #{remote_path}..."
        ensure_remote_path_existence remote_path

        @scp.upload!(local_path.to_s, remote_path.to_s) do |channel, name, sent, total|
            puts "Uploaded #{sent}/#{total}"
        end      
    end

    def ensure_remote_path_existence(path)
        dirname = File.dirname path

        puts "Making sure #{dirname} exists"
        puts @ssh.exec! "mkdir -p #{dirname}"
    end

    def to_remote_path(path)
        relative = path.relative_path_from LOCAL_ROOT

        REMOTE_ROOT + relative
    end

    def upload(path)
        path.children.each do |child|
            if child.file?
                transfer(child, to_remote_path(child))
            else
                upload child
            end
        end
    end
end
  
def upload
    ssh_connect do |ssh|
        scp_connect do |scp|
            context = UploadContext.new(ssh, scp)

            context.upload LOCAL_ROOT
        end
    end
end

upload