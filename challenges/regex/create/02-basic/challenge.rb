extend Challenges::Judging::BoolJudgment

id 'regex2'

inputs do
    regex :regex
end

def judge(regex:)
    Challenges::Judging.regex(
        regex: regex,
        positive_matches: [ 'aa', 'xx', '  ', 'aaaaa', '1234567' ],
        negative_matches: [ '', '1', 'a', 'x' ]
    )
end

def test
    unless judge(regex: /../) == 1
        raise Failure
    end

    [ //, /./ ].each do |regex|
        unless judge(regex: regex) == 0
            raise Failure, regex.inspect
        end
    end
end