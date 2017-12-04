id 'backref3'

extend Challenges::Templates.regex(
    positive_matches: [ '', ' ', 'x', '  ', 'qqqq', '4444444' ],
    negative_matches: [ 'xa', ' 1', ' ffffff' ]
)

def test
    unless judge(regex: /^((.)\2*)?$/) == success
        raise Failure
    end

    [ /aa/, /a+/ ].each do |regex|
        unless judge(regex: regex) == failure
            raise Failure, regex.inspect
        end
    end
end