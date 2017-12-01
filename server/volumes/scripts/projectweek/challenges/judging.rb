require 'brainfuck'


module Challenges
    module Judging
        def self.regex(regex:, positive_matches:, negative_matches:, success: 1, failure: 0)
            positive_matches.each do |positive_match|
                if regex !~ positive_match
                    Log.debug "#{regex.inspect} should match '#{positive_match}'"
                    return failure
                end
            end

            negative_matches.each do |negative_match|
                if regex =~ negative_match
                    Log.debug "#{regex.inspect} should not match '#{negative_match}'"
                    return failure
                end
            end

            success
        end


        class BrainfuckContext
            def initialize(code:, memory_size:, max_steps:)
                @code = code
                @memory_size = memory_size
                @max_steps = max_steps
                @success = true
            end

            attr_reader :success

            def testcase(input, expected_output)
                if @success
                    actual = Brainfuck.interpret(@code, input, max_steps: @max_steps, memory_size: @memory_size)

                    @success = (actual == expected_output)
                end
            end
        end

        def self.brainfuck(code:, memory_size: 30000, max_steps: 100, success: 1, failure: 0, &block)
            context = BrainfuckContext.new(code: code, memory_size: memory_size, max_steps: max_steps)
            context.instance_eval(&block)

            if context.success
                success
            else
                failure
            end
        end
    end
end
