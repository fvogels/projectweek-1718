require_relative './settings.rb'


module Log    
    Settings::LOG_PATH.dirname.mkpath
    @@logger = Logger.new(Settings::LOG_PATH, Settings::LOG_GENERATIONS, Settings::LOG_MAX_SIZE)

    def self.debug(message)
        if Settings::DEBUG
            STDERR.puts message
        end
    end

    def self.database_logger
        @@logger
    end

    def self.server_logger
        @@logger
    end
end