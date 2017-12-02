require 'typecheck'


module Brainfuck
    class BrainfuckError < StandardError; end
    class ExecutionError < BrainfuckError; end    
    class EndReachedError < ExecutionError; end
    class NoDataLeftError < ExecutionError; end
    class MaxStepsExceededError < ExecutionError; end
    class ParseError < BrainfuckError; end


    class VirtualMachine
        def initialize(instructions:, memory_size:, input:, output:)
            typecheck do
                assert memory_size: positive_integer(zero: false)
            end
            
            @instructions = instructions
            @instruction_index = 0
            @memory_index = 0
            @memory = [0] * memory_size
            @input = input
            @output = output
        end

        def jump(new_instruction_index)
            @instruction_index = new_instruction_index
        end

        def next_instruction
            jump(@instruction_index + 1)
        end

        def previous_instruction
            jump(@instruction_index - 1)
        end

        def increment
            @memory[@memory_index] = (@memory[@memory_index] + 1) % 256
        end

        def decrement
            @memory[@memory_index] = (@memory[@memory_index] + 255) % 256
        end

        def left
            @memory_index = (@memory_index + @memory.size - 1) % @memory.size
        end

        def right
            @memory_index = (@memory_index + 1) % @memory.size
        end

        def read
            @memory[@memory_index] = @input.read
        end

        def write
            @output.write @memory[@memory_index]
        end

        def zero?
            @memory[@memory_index] == 0
        end

        def end_reached?
            @instructions.size == @instruction_index
        end

        def step
            if end_reached?
                raise EndReachedError
            else
                @instructions[@instruction_index].execute(self)
            end
        end

        def run(max_steps:)
            step_count = 0

            while not end_reached?
                step
                step_count += 1

                if step_count > max_steps
                    raise MaxStepsExceededError
                end
            end
        end
    end

    class ArrayInput
        def initialize(input_values)
            @input_values = input_values
        end

        def read
            if @input_values.empty?
                raise NoDataLeftError
            else
                @input_values.shift
            end
        end
    end

    class ArrayOutput
        def initialize
            @output_values = []
        end

        def write(x)
            @output_values << x
        end

        attr_reader :output_values
    end

    class Increment
        def execute(vm)
            vm.increment
            vm.next_instruction
        end
    end

    class Decrement
        def execute(vm)
            vm.decrement
            vm.next_instruction
        end
    end

    class MoveLeft
        def execute(vm)
            vm.left
            vm.next_instruction
        end
    end

    class MoveRight
        def execute(vm)
            vm.right
            vm.next_instruction
        end
    end

    class Read
        def execute(vm)
            vm.read
            vm.next_instruction
        end
    end

    class Write
        def execute(vm)
            vm.write
            vm.next_instruction
        end
    end

    class ConditionalJump
        def initialize(target)
            @target = target
        end

        def execute(vm)
            if vm.zero?
                vm.jump @target
            else
                vm.next_instruction
            end
        end
    end

    class Jump
        def initialize(target)
            @target = target
        end

        def execute(vm)
            vm.jump(@target)
        end
    end


    def self.parse(code)
        result = []
        jumps = []

        code.chars.each do |c|
            case c
            when "+"
                then result << Increment.new
            when "-"
                then result << Decrement.new
            when "<"
                then result << MoveLeft.new
            when ">"
                then result << MoveRight.new
            when "["
                then
                    current_index = result.size
                    jumps << current_index
                    result << nil
            when "]"
                then
                    current_index = result.size

                    if jumps.empty?
                        raise ParseError, 'Unmatched ]'
                    else
                        corresponding = jumps.pop
                        result << Jump.new(corresponding)
                        result[corresponding] = ConditionalJump.new(current_index + 1)
                    end
            when "."
                then result << Write.new
            when ","
                then result << Read.new
            end
        end

        unless jumps.empty?
            raise ParseError, "#{jumps.size} unmatched [ left"
        end

        result
    end

    def self.interpret(code, input_values, max_steps: 100, memory_size: 30000)
        typecheck do
            assert code: string, input_values: array(integer & in_range(0, 255)), max_steps: positive_integer(zero: false), memory_size: positive_integer(zero: false)
        end

        instructions = parse code
        input = ArrayInput.new input_values
        output = ArrayOutput.new
        vm = VirtualMachine.new(instructions: instructions, memory_size: memory_size, input: input, output: output)
        vm.run(max_steps: max_steps)

        output.output_values
    end
end

