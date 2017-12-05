id 'generalize-regex-1'

extend Challenges::Templates.regex(
    positive_matches: [ '', 'a', 'ab', 'aba', 'abab', 'ababa', 'ababab', 'ababababababababab' ],
    negative_matches: [ 'x', 'aa', 'bb', 'abaa', 'bababa', ' ababab' ]
)

def test
    unless judge(regex: /^(ab)*a?$/) == success
        raise Failure
    end

    [ /(ab)*a?/, /^(ab*)$/ ].each do |regex|
        unless judge(regex: regex) == failure
            raise Failure
        end
    end
end
