extend Challenges::Judging::BoolJudgment

id 'backref2'

inputs do
    regex :regex
end

def judge(regex:)
    Challenges::Judging.regex(
        regex: regex,
        positive_matches: [ '', '1', '121', 'xyyx', 'aaaaa', '12321', '65456' ],
        negative_matches: [ '12', 'abcddcba', '123123', ' 12321 ', 'a12321', 'gggp' ]
    )
end

def test
    success = true
    failure = false

    unless judge(regex: /^(.?)(.?)(.?)\2\1$/) == success
        raise Failure
    end

    [ //, /(.)(.)(.)\2\1/ ].each do |regex|
        unless judge(regex: regex) == failure
            raise Failure, regex.inspect
        end
    end
end