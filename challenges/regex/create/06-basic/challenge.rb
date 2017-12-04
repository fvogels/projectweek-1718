extend Challenges::Judging::BoolJudgment

id 'regex6'

inputs do
    regex :regex
end

def judge(regex:)
    Challenges::Judging.regex(
        regex: regex,
        positive_matches: [ '12345', '     ', 'popop' ],
        negative_matches: [ '', ' ', 'a', '1234', '123456', '   4578  ' ]
    )
end

def test
    unless judge(regex: /^.{5}$/) == 1
        raise Failure
    end

    [ //, /.{5}/ ].each do |regex|
        unless judge(regex: regex) == 0
            raise Failure, regex.inspect
        end
    end
end