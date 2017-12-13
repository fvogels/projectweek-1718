require 'test/unit'
require 'keypad'


class KeypadTests < Test::Unit::TestCase
    def check(str, nums)
        assert_equal(nums, Keypad.to_digits(str))
        assert_equal(str, Keypad.to_string(nums))
    end

    def test_letters
        check 'a', '2'
        check 'b', '22'
        check 'c', '222'
        check 'd', '3'
        check 'e', '33'
        check 'f', '333'
        check 'g', '4'
        check 'h', '44'
        check 'i', '444'
        check 'j', '5'
        check 'k', '55'
        check 'l', '555'
        check 'm', '6'
        check 'n', '66'
        check 'o', '666'
        check 'p', '7'
        check 'q', '77'
        check 'r', '777'
        check 's', '7777'
        check 't', '8'
        check 'u', '88'
        check 'v', '888'
        check 'w', '9'
        check 'x', '99'
        check 'y', '999'
        check 'z', '9999'
        check ' ', '0'
    end

    def test_strings
        check 'aa', '2 2'
        check 'abc', '2 22 222'
        check 'an', '2 66'
        check 'adgj', '2 3 4 5'
    end

    def test_cyclic
        assert_equal('a', Keypad.to_string('2'))
        assert_equal('a', Keypad.to_string('2222'))
        assert_equal('a', Keypad.to_string('2222222'))
        assert_equal('b', Keypad.to_string('22'))
        assert_equal('b', Keypad.to_string('22222'))
        assert_equal('z', Keypad.to_string('9999'))
        assert_equal('z', Keypad.to_string('99999999'))
        assert_equal('az', Keypad.to_string('222299999999'))
        assert_equal('  ', Keypad.to_string('00'))
    end

    def test_noncyclic_space
        assert_equal('   ', Keypad.to_string('000', cyclic_space: false))
        assert_equal(' ', Keypad.to_string('000', cyclic_space: true))
    end

    def test_remove_redundant_whitespace
        assert_equal('12', Keypad.remove_redundant_whitespace('1 2'))
        assert_equal('1 1', Keypad.remove_redundant_whitespace('1 1'))
        assert_equal('1 1222333', Keypad.remove_redundant_whitespace('1 1 222 333'))
        assert_equal('1 1', Keypad.remove_redundant_whitespace('1  1'))
        assert_equal('1 1', Keypad.remove_redundant_whitespace('1      1'))
        assert_equal('1', Keypad.remove_redundant_whitespace(' 1'))
        assert_equal('1', Keypad.remove_redundant_whitespace('1 '))
    end
end