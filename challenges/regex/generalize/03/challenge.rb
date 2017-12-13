id 'generalize-regex-3'

extend Challenges::Templates.regex(
    positive_matches: [ '1 2', '1 3', '6 5', '5 8', '4 1', '3 7', '5 3', '9 5', '4 1', '7 4' ],
    negative_matches: [ '4 4', '1 1', ' 1 2', '5 4 ', '5   8', '1 2 3', '7 7' ]
)

def test
    unless judge(regex: %r{^(\d) (?!\1)\d$}) == success
        raise Failure
    end

    [ %r{\d+(\s*[+/*-]\s*\d+)*} ].each do |regex|
        unless judge(regex: regex) == failure
            raise Failure
        end
    end
end
