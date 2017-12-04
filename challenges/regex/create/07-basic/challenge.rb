extend Challenges::Judging::BoolJudgment

id 'regex7'

inputs do
    regex :regex
end

def judge(regex:)
    Challenges::Judging.regex(
        regex: regex,
        positive_matches: [ '', 'x', ' 4', '1 2 3 4 5' ],
        negative_matches: [ ' ', '1   ', 'tralala ', "    foo\n", "rudi!!\t" ]
    )
end

def test
    success = true
    failure = false

    unless judge(regex: /(\A\z)|(\S\z)/) == success
        raise Failure
    end

    [ //, /\s/, /\S/ ].each do |regex|
        unless judge(regex: regex) == failure
            raise Failure, regex.inspect
        end
    end
end