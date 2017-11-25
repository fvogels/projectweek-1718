module Validators
    class Regex
        def initialize(str)
            @str = str
            @regex = Regexp.new str
        end

        def validate(s)
            @regex =~ s
        end

        def to_hash
            {
                type: 'regex',
                options: { regex: @str }
            }
        end
    end
end