module Dynamic
    class DynamicVariable
        def initialize(initial_value)
            @value = initial_value
        end

        attr_reader :value

        def with(value)
            begin
                old_value = @value
                @value = value

                yield
            ensure
                @value = old_value
            end
        end
    end

    # Create dynamic variable
    def self.create(value)
        DynamicVariable.new(value)
    end
end