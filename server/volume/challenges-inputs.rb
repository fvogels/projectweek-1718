module Challenges
    class Input
        def initialize(variable, validator)
            @variable = variable
            @validator = validator
        end

        def to_hash
            {
                variable: @variable,
                validator: @validator.to_hash
            }
        end

        attr_reader :variable
    end

    class InputDefinitions
        def initialize(inputs)
            @inputs = inputs
        end

        def to_hash
            inputs = @inputs.map { |input| input.to_hash }
        end
    end

    class InputsContext
        def initialize
            @inputs = []
        end

        def add_input(input)
            variable_in_use = @inputs.any? do |i|
                input.variable == i.variable
            end

            if variable_in_use
                raise 'Multiple inputs with same name!'
            else
                @inputs << input
            end
        end

        def brainfuck(variable, max_size: 100)
            validator = Validators::Regex.new("^[-+<>.,\\[\\]]{1,#{max_size}}$")

            add_input( Input.new(variable, validator) )
        end

        def regex(variable, max_size: 20)
            validator = Validators::Regex.new("^.#{max_size}$")

            add_input( Input.new(variable, validator) )
        end

        def build
            InputDefinitions.new @inputs
        end
    end
end