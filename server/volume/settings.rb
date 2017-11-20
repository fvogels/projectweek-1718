require 'logger'
require 'fileutils'


module Settings
    LOG_GENERATIONS = 10
    LOG_MAX_SIZE = 4 * 1024 ** 2

    FileUtils.mkdir_p 'logs'

    @@logger = Logger.new('logs/projectweek.log', LOG_GENERATIONS, LOG_MAX_SIZE)

    def self.database_logger
        @@logger
    end

    def self.server_logger
        @@logger
    end
end