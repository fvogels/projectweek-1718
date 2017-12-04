extend Challenges::Judging::BoolJudgment

id 'backref3'

inputs do
    regex :regex
end

def judge(regex:)
    Challenges::Judging.regex(
        regex: regex,
        positive_matches: [ '', ' ', 'x', '  ', 'qqqq', '4444444' ],
        negative_matches: [ 'xa', ' 1', ' ffffff' ]
    )
end

def test
    success = true
    failure = false

    unless judge(regex: /^((.)\2*)?$/) == success
        raise Failure
    end

    [ /aa/, /a+/ ].each do |regex|
        unless judge(regex: regex) == failure
            raise Failure, regex.inspect
        end
    end
end