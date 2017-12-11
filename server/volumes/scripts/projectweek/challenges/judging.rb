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

        def self.numeric(actual:, expected:, epsilon: 0.0001)
            typecheck do
                assert actual: numeric, expected: numeric, epsilon: numeric
            end

            (actual - expected).abs <= epsilon
        end

        def self.matrix2d(actual:, expected:, success: true, failure: false, epsilon: 0.0001)
            typecheck do
                assert(actual: string | matrix(size: 2), expected: matrix(size: 2), epsilon: numeric)
            end

            # If necessary, onvert input string to matrix
            if String === actual
                actual = actual.strip

                # Check for enclosing [ ]
                unless actual.start_with?('[') and actual.end_with?(']')
                    return failure
                end

                # Remove enclosing [ ]
                actual = actual[1...-1]

                rows = actual.split(/\s*;\s*/)

                unless rows.size == 2
                    return false
                end

                r1 = rows[0].split(/\s*,\s*/).map(&:to_f)
                r2 = rows[1].split(/\s*,\s*/).map(&:to_f)
                
                unless r1.size == 2 and r2.size == 2
                    return false
                end

                actual = [r1, r2]
            end

            typecheck do
                assert(actual: matrix(size: 2), expected: matrix(size: 2), epsilon: numeric)
            end

            # Check equality
            are_equal = (0...actual.size).all? do |i|
                (0...actual[i].size).all? do |j|
                    x = actual[i][j]
                    y = expected[i][j]

                    Challenges::Judging.numeric(actual: x, expected: y, epsilon: epsilon)
                end
            end

            if are_equal
                success
            else
                failure
            end
        end
    end
end
