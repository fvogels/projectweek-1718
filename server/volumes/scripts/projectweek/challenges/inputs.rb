module Challenges
    module InputTypes
        class Text
            def initialize(regex_string: '')
                @regex_string = regex_string
                @regex = Regexp.new regex_string
            end
    
            def validate(s)
                @regex =~ s
            end
    
            def to_hash
                {
                    type: 'text',
                    options: { regex: @regex_string }
                }
            end
        end

        class Integer
            def initialize
                @regex_string = '-?\d+'
                @regex = Regexp.new @regex_string
            end
    
            def validate(s)
                @regex =~ s
            end
    
            def to_hash
                {
                    type: 'text',
                    options: { regex: @regex_string }
                }
            end
        end

        class Regex
            def initialize(max_size: 20)
                @max_size = max_size
            end
    
            def validate(s)
                begin
                    # Check if we can create a regex from s
                    Regexp.new s

                    s.size <= @max_size
                rescue SyntaxError
                    false
                end
                
            end
    
            def to_hash
                {
                    type: 'regex',
                    options: { maxSize: @max_size }
                }
            end
        end
    end
    
    class Input
        def initialize(variable, input_type)
            @variable = variable
            @input_type = input_type
        end

        def to_hash
            {
                variable: @variable,
                validator: @input_type.to_hash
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

        def text(variable, regex_string: '')
            input_type = InputTypes::Text.new(regex_string: regex_string)
            
            add_input( Input.new(variable, input_type) )
        end

        def integer(variable)
            input_type = InputTypes::Integer.new

            add_input( Input.new(variable, input_type) )
        end

        def brainfuck(variable, max_size: 100)
            text(variable, regex_string: "^[-+<>.,\\[\\]]{1,#{max_size}}$")
        end

        def regex(variable, max_size: 20)
            validator = InputTypes::Regex.new(max_size: max_size)
            
            add_input( Input.new(variable, validator) )
        end

        def build
            InputDefinitions.new @inputs
        end
    end
end