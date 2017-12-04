extend Challenges::Judging::BoolJudgment

id 'regex1'

inputs do
    regex :regex
end

def judge(regex:)
    Challenges::Judging.regex(
        regex: regex,
        positive_matches: [ 'a', ' a', 'a ', ' a ', 'xxxaxxx', 'aaaaa' ],
        negative_matches: [ '', 'x', 'A', 'gggggggg', '12345' ]
    )
end

def test
    success = true
    failure = false

    unless judge(regex: /a/) == success
        raise Failure
    end

    [ /aa/, /x/ ].each do |regex|
        unless judge(regex: regex) == failure
            raise Failure
        end
    end
end