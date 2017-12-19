require 'pathname'
require 'optparse'

require 'dynamic'


module Settings
    # Path to challenge root directory
    CHALLENGES_ROOT = Pathname.new ENV['PROJECTWEEK_CHALLENGES']

    # Path to static resources
    STATIC_RESOURCES_ROOT = Pathname.new ENV['PROJECTWEEK_STATIC']

    # Log settings
    LOG_GENERATIONS = 100
    LOG_MAX_SIZE = 4 * 1024 ** 2
    LOG_PATH = Pathname.new(ENV['PROJECTWEEK_LOGS']) + 'projectweek.log'

    def self.development_mode?
        # Does not seem to work
        # Sinatra::Base.development?

        ENV['PROJECTWEEK_ENVIRONMENT'] == 'development'
    end

    def self.readonly_mode?
        ENV['PROJECTWEEK_MODE'] == 'readonly'
    end
end
