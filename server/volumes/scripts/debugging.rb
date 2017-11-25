require 'dynamic'


module Debug
    # Debug mode
    DEBUG = Dynamic.create(false)

    def self.debug?
        DEBUG.value
    end

    def self.debug
        DEBUG.with(true) do
            yield
        end
    end

    def self.if_debug
        if debug?
            yield
        end
    end
end