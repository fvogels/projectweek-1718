require 'set'


module Challenges
    module InputTypes
        class Base; end

        class Text < Base
            def initialize(regex_string: '')
                @regex_string = regex_string
                @regex = Regexp.new regex_string
            end
    
            def validate(s)
                typecheck do
                    assert s: string
                end

                @regex =~ s
            end

            def parse(s)
                typecheck do
                    assert s: string
                end

                s
            end
    
            def to_hash
                {
                    type: 'text',
                    options: { regex: @regex_string }
                }
            end
        end

        class Integer < Base
            def initialize
                @regex_string = '^-?\d+$'
                @regex = Regexp.new @regex_string
            end
    
            def validate(s)
                typecheck do
                    assert s: string
                end

                @regex =~ s
            end

            def parse(s)
                typecheck do
                    assert s: string
                end

                s.to_i
            end
    
            def to_hash
                {
                    type: 'text',
                    options: { regex: @regex_string }
                }
            end
        end

        class Numerical < Base
            def initialize
                @regex_string = '^-?\d+(\.\d+)?$'
                @regex = Regexp.new @regex_string
            end
    
            def validate(s)
                typecheck do
                    assert s: string
                end

                @regex =~ s
            end

            def parse(s)
                typecheck do
                    assert s: string
                end

                s.to_f
            end
    
            def to_hash
                {
                    type: 'text',
                    options: { regex: @regex_string }
                }
            end
        end

        class Regex < Base
            def initialize(max_size: 20)
                @max_size = max_size
            end
    
            def validate(s)
                typecheck do
                    assert s: string
                end

                begin
                    # Check if we can create a regex from s
                    Regexp.new s

                    s.size <= @max_size
                rescue StandardError
                    false
                end
                
            end
            
            def parse(s)
                typecheck do
                    assert s: string
                end

                Regexp.new s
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
            typecheck do
                assert(variable: string | symbol, input_type: of_class(InputTypes::Base))
            end

            @variable = variable.to_s
            @type = input_type
        end

        def to_hash
            {
                variable: @variable,
                validator: @type.to_hash
            }
        end

        attr_reader :variable, :type
    end

    class InputDefinitions
        def initialize(inputs)
            @inputs = Hash[
                inputs.map do |input|
                    [ input.variable, input ]
                end
            ]
        end

        def to_hash
            inputs = @inputs.values.map { |input| input.to_hash }
        end

        def validate(json)
            typecheck do
                assert json: hash
            end

            begin
                # Check if all inputs are given
                actual_variables = Set.new(json.keys)
                expected_variables = Set.new(@inputs.keys)

                if actual_variables != expected_variables
                    false
                else
                    # Check if all inputs are valid according to their corresponding types
                    actual_variables.all? do |variable|
                        @inputs[variable].type.validate(json[variable])
                    end
                end

            rescue StandardError
                false
            end
        end

        def parse(json)
            typecheck do
                assert json: hash
            end

            Hash[
                json.map do |variable, value_string|
                    [variable.to_sym, @inputs[variable].type.parse(value_string)]
                end
            ]
        end
    end

    # Used in challenge.rb files to define inputs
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

        def numerical(variable)
            input_type = InputTypes::Numerical.new
            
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
