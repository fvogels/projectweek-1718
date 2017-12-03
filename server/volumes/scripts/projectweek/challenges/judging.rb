require 'brainfuck'
require 'typecheck'


module Challenges
    module Judging
        # module Types
        #     class Integer
        #         def parse(str)
        #             typecheck do
        #                 assert str: string
        #             end

        #             str.to_i
        #         end

        #         def stringify(n)
        #             typecheck do
        #                 assert n: integer
        #             end

        #             n.to_s
        #         end

        #         def compare(x, y)
        #             x <=> y
        #         end
        #     end

        #     class Context
        #         def integer
        #             Integer.new
        #         end
        #     end
        # end

        module IntegerJudgment
            def better?(x, y)
                x > y
            end
        end

        def self.regex(regex:, positive_matches:, negative_matches:, success: 1, failure: 0)
            typecheck do
                assert regex: regular_expression, positive_matches: array(string), negative_matches: array(string)
            end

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
            def initialize(code:, memory_size:)
                @code = code
                @memory_size = memory_size
                @success = true
            end

            attr_reader :success

            def testcase(input, expected_output, max_steps: 100)
                if @success
                    begin
                        actual = Brainfuck.interpret(@code, input, max_steps: max_steps, memory_size: @memory_size)

                        @success = (actual == expected_output)

                    rescue Brainfuck::NoDataLeftError
                        @success = false

                    rescue Brainfuck::MaxStepsExceededError
                        @success = false
                    end
                end
            end
        end

        def self.brainfuck(code:, memory_size: 30000, success: 1, failure: 0, &block)
            context = BrainfuckContext.new(code: code, memory_size: memory_size)
            context.instance_eval(&block)

            if context.success
                success
            else
                failure
            end
        end
    end
end
