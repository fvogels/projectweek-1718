require 'projectweek/settings'
require 'debugging'
require 'logger'


module Log    
    Settings::LOG_PATH.dirname.mkpath

    @@logger = Logger.new(Settings::LOG_PATH, Settings::LOG_GENERATIONS, Settings::LOG_MAX_SIZE)

    def self.debug(message)
        Debug.if_debug do
            STDERR.puts message
        end
    end

    def self.server_logger
        @@logger
    end

    def self.judge_logger
        @@logger
    end

    def self.log
        @@logger
    end

    class ProgNamer
        def initialize(log, progname)
            @log = log
            @progname = progname
        end

        def debug(message)
            @log.debug(@progname) { message }
        end

        def info(message)
            @log.info(@progname) { message }
        end

        def error(message)
            @log.error(@progname) { message }
        end

        def warn(message)
            @log.warn(@progname) { message }
        end

        def fatal(message)
            @log.fatal(@progname) { message }
        end
    end
end