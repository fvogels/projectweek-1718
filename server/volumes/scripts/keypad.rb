require 'typecheck'


module Keypad
    KEYPAD = {
        2 => 'abc'.chars,
        3 => 'def'.chars,
        4 => 'ghi'.chars,
        5 => 'jkl'.chars,
        6 => 'mno'.chars,
        7 => 'pqrs'.chars,
        8 => 'tuv'.chars,
        9 => 'wxyz'.chars,
        0 => ' '.chars
    }

    def self.inverse_keypad
        Hash['abcdefghijklmnopqrstuvwxyz '.chars.map do |letter|
            num, str = KEYPAD.to_a.find do |n, chars|
                chars.include? letter
            end

            repeat = 1 + str.find_index(letter)

            [letter, num.to_s * repeat]
        end]
    end

    INVERSE_KEYPAD = inverse_keypad

    def self.to_digits(str)
        typecheck do
            assert str: satisfies_regex(/^[a-z ]+$/)
        end

        str.chars.map do |char|
            INVERSE_KEYPAD[char]
        end.inject do |acc, x|
            acc + ' ' + x
        end
    end

    def self.to_string(digits, cyclic_space: false)
        typecheck do
            assert digits: satisfies_regex(/^[0-9 ]+$/)
        end

        digits.scan(/((.)\2*)/).select do |str, _|
            str[0] != ' '
        end.map do |str, _|
            digit = str[0].to_i
            repeat = str.size

            if digit == 0 && !cyclic_space
                " " * repeat
            else
                letters = KEYPAD[digit]

                letters[(repeat - 1) % letters.size]
            end
        end.join
    end

    def self.remove_redundant_whitespace(str)
        typecheck do
            assert str: satisfies_regex(/^[0-9 ]+$/)
        end

        str.strip.gsub(/([0-9])\s+(?!\1)/, '\1')
    end
end