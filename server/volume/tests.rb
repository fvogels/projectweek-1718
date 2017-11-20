require 'test/unit'
require_relative './brainfuck.rb'


class BrainfuckParsingTests < Test::Unit::TestCase
    def parse_succeeds(code)
        Brainfuck.parse code
    end

    def parse_fails(code)
        assert_raise(Brainfuck::ParseError) do
            Brainfuck.parse code
        end
    end

    def test_inc
        parse_succeeds '+'
    end

    def test_dec
        parse_succeeds '-'
    end

    def test_left
        parse_succeeds '<'
    end

    def test_right
        parse_succeeds '>'
    end

    def test_write
        parse_succeeds '.'
    end

    def test_read
        parse_succeeds ','
    end

    def test_loop
        parse_succeeds '[]'
    end

    def test_looped_inc
        parse_succeeds '[+]'
    end

    def test_missing_left
        parse_fails ']'
    end

    def test_missing_right
        parse_fails '['
    end

    def test_ignore
        parse_succeeds '7113'
    end
end


class BrainfuckExecutionTests < Test::Unit::TestCase
    def check(code, input, expected_output, max_steps: 100, memory_size: 30000)
        actual_output = Brainfuck.interpret(code, input, max_steps: max_steps, memory_size: memory_size)
        assert_equal(expected_output, actual_output)
    end    

    def test_read_write
        check(",.", [1], [1])
    end

    def test_read_inc_write
        check(",+.", [1], [2])
    end

    def test_read_dec_write
        check(",-.", [1], [0])
    end

    def test_write
        check(".", [], [0])
    end

    def test_inc_write
        check("+.", [], [1])
    end

    def test_inc_inc_write
        check("++.", [], [2])
    end

    def test_dec_write
        check("-.", [], [255])
    end

    def test_dec_write_dec_write
        check("-.-.", [], [255, 254])
    end

    def test_addition
        code = ",>,<[->+<]>."

        check(code, [1, 2], [3])
        check(code, [0, 2], [2])
        check(code, [5, 0], [5])
        check(code, [100, 100], [200], max_steps: 1000)
    end

    def test_add4
        check("++[->++<]>.", [], [4])
    end

    def test_nested_loops
        check("+[[-]]", [], [])
    end

    def test_add64
        check("++++++++[->++++++++[->+<]<]>>.", [], [64], max_steps: 1000, memory_size: 3)
    end

    def test_cyclic_memory
        check("+>>+>>+>>+.", [], [4], memory_size: 2)
    end

    def test_countdown
        code = ',[.-].'

        check(code, [0], [0])
        check(code, [1], [1,0])
        check(code, [2], [2,1,0])
        check(code, [5], [5,4,3,2,1,0])
    end

    def test_multiply
        code = ",>,<[->[->+<]>[-<+>>+<]<<]>>>." 

        check(code, [1, 1], [1])
        check(code, [1, 2], [2])
        check(code, [2, 1], [2])
        check(code, [2, 0], [0])
        check(code, [0, 5], [0])
        check(code, [4, 5], [20], max_steps: 1000)
        check(code, [7, 3], [21], max_steps: 1000)
    end

    def test_iszero
        code = ',>+<[->[-]<]>.'

        check(code, [0], [1])
        check(code, [1], [0])
        check(code, [2], [0])
        check(code, [3], [0])
        check(code, [50], [0], max_steps: 500)
    end
end
