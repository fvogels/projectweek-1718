extend Challenges::Judging::BoolJudgment

id 'regex3'

inputs do
    regex :regex
end

def judge(regex:)
    Challenges::Judging.regex(
        regex: regex,
        positive_matches: [ 'aa', 'a a', 'axa', 'xaxax', 'qqqaaaa' ],
        negative_matches: [ '', 'a', 'xx' ]
    )
end

def test
    success = true
    failure = false

    unless judge(regex: /a.*a/) == success
        raise Failure
    end

    [ /aa/, /a+/ ].each do |regex|
        unless judge(regex: regex) == failure
            raise Failure, regex.inspect
        end
    end
end