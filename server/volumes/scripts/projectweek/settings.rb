require 'logger'
require 'pathname'


module Settings
    # Debug mode
    DEBUG = false

    # Path to challenge root directory
    CHALLENGES_ROOT = Pathname.new ENV['PROJECTWEEK_CHALLENGES']

    # Path to static resources
    STATIC_RESOURCES_ROOT = Pathname.new ENV['PROJECTWEEK_STATIC']

    # Log settings
    LOG_GENERATIONS = 10
    LOG_MAX_SIZE = 4 * 1024 ** 2
    LOG_PATH = Pathname.new './logs/projectweek.log'
end
