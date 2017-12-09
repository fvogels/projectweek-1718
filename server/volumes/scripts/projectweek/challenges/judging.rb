require 'brainfuck'
require 'typecheck'


module Challenges
    module Judging
        # Mixin
        module BoolJudgment
            def better?(x, y)
                typecheck do
                    assert x: bool, y: bool
                end

                x && !y
            end

            def is_correct?(data)
                typecheck do
                    assert data: bool
                end

                data
            end

            def success
                true
            end

            def failure
                false
            end

            def default_data
                failure
            end
        end

        # Mixin
        module IntegerJudgment
            def better?(x, y)
                typecheck do
                    assert x: integer, y: integer
                end

                x > y
            end

            def is_correct?(data)
                typecheck do
                    assert data: integer
                end

                data == 1
            end

            def default_data
                0
            end
        end

        def self.regex(regex:, positive_matches:, negative_matches:, success: true, failure: false)
            typecheck do
                assert regex: regular_expression, positive_matches: array(string), negative_matches: array(string)
            end

            positive_matches.each do |positive_match|
                if regex !~ positive_match
                    return failure
                end
            end

            negative_matches.each do |negative_match|
                if regex =~ negative_match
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

        def self.brainfuck(code:, memory_size: 30000, success: true, failure: false, &block)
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
