require 'logger'
require 'fileutils'


module Settings
    LOG_GENERATIONS = 10
    LOG_MAX_SIZE = 4 * 1024 ** 2

    # Path to challenge root directory
    CHALLENGES_ROOT = Pathname.new ENV['PROJECTWEEK_CHALLENGES']

    # Path to static resources
    STATIC_RESOURCES_ROOT = Pathname.new ENV['PROJECTWEEK_STATIC']

    FileUtils.mkdir_p 'logs'

    @@logger = Logger.new('logs/projectweek.log', LOG_GENERATIONS, LOG_MAX_SIZE)

    def self.database_logger
        @@logger
    end

    def self.server_logger
        @@logger
    end
end
