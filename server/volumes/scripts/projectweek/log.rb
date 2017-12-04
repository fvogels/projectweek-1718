require 'projectweek/settings'
require 'debugging'


module Log    
    Settings::LOG_PATH.dirname.mkpath
    # @@logger = Logger.new(Settings::LOG_PATH, Settings::LOG_GENERATIONS, Settings::LOG_MAX_SIZE)
    @@logger = Logger.new($stdout)

    def self.debug(message)
        Debug.if_debug do
            STDERR.puts message
        end
    end

    def self.database_logger
        @@logger
    end

    def self.server_logger
        @@logger
    end

    def self.judge_logger
        @@logger
    end
end