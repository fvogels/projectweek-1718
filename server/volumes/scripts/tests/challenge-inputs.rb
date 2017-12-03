require 'projectweek/challenges/inputs'


class ChallengeInputTests < Test::Unit::TestCase
    def test_text_simple_validation
        text_input = Challenges::InputTypes::Text.new

        ['', '1', 'abc', '4143', '   '].each do |str|
            assert(text_input.validate str)
        end
    end

    def test_text_regex_validation
        text_input = Challenges::InputTypes::Text.new(regex_string: '^.{3}$')

        ['123', '   ', 'abc'].each do |str|
            assert(text_input.validate(str))
        end

        ['13', 'f   ', ''].each do |str|
            assert(!text_input.validate(str))
        end
    end

    def test_text_parsing
        text_input = Challenges::InputTypes::Text.new(regex_string: '^.{3}$')

        assert_equal('abc', text_input.parse('abc'))
    end

    def test_integer_validation
        integer_input = Challenges::InputTypes::Integer.new

        ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9', '12', '541', '-4', '-654'].each do |str|
            assert(integer_input.validate(str))
        end

        ['', 'a', 'g2', '3q', '--45'].each do |str|
            assert(!integer_input.validate(str))
        end
    end

    def test_integer_parsing
        integer_input = Challenges::InputTypes::Integer.new

        assert_equal(4, integer_input.parse('4'))
        assert_equal(-77, integer_input.parse('-77'))
    end

    def test_regex_validation
        regex_input = Challenges::InputTypes::Regex.new

        ['', '0', '()', '.+'].each do |str|
            assert(regex_input.validate(str))
        end

        ['+', '?', '(fa'].each do |str|
            assert(!regex_input.validate(str))
        end
    end
end


class ChallengeInputDefinitionTests < Test::Unit::TestCase
    def test_integer_validation
        context = Challenges::InputsContext.new
        
        context.instance_eval do
            integer :x
        end

        inputs = context.build

        assert(inputs.validate('{"x": "5"}'))
        assert(!inputs.validate('{"x": "f"}'))
    end

    def test_missing_variables
        context = Challenges::InputsContext.new
        
        context.instance_eval do
            text :x
            text :y
        end

        inputs = context.build

        assert(!inputs.validate('{ "x": "1" }'))
        assert(!inputs.validate('{ "y": "1" }'))
    end

    def test_superfluous_variables
        context = Challenges::InputsContext.new
        
        context.instance_eval do
            text :x
            text :y
        end

        inputs = context.build

        assert(!inputs.validate('{ "x": "1", "y": "2", "z": "3" }'))
    end

    def test_invalid_json
        context = Challenges::InputsContext.new
        
        context.instance_eval do
            text :x
            text :y
        end

        inputs = context.build

        assert(!inputs.validate('xyz'))
    end

    def test_parsing
        context = Challenges::InputsContext.new
        
        context.instance_eval do
            integer :a
            text :b
            regex :c
        end

        inputs = context.build

        data = '{ "a": "1", "b": "xyz", "c": ".+" }'
        hash = inputs.parse data

        assert(Hash === hash)
        assert_equal(3, hash.size)
        assert(hash.has_key? :a)
        assert(hash.has_key? :b)
        assert(hash.has_key? :c)
        assert(Integer === hash[:a])
        assert(String === hash[:b])
        assert(Regexp === hash[:c])
    end
end