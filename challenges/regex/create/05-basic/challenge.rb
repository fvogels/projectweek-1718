extend Challenges::Judging::BoolJudgment

id 'regex5'

inputs do
    regex :regex
end

def judge(regex:)
    Challenges::Judging.regex(
        regex: regex,
        positive_matches: [ 'a', '  e', 'i   ', 'fffffohhhh', 'pppuppp', 'aaa', 'aeiou' ],
        negative_matches: [ '', '1', 'f', 'pppp', '5' ]
    )
end

def test
    success = true
    failure = false

    unless judge(regex: /[aeiou]/) == success
        raise Failure
    end

    [ //, /\w/, /./ ].each do |regex|
        unless judge(regex: regex) == failure
            raise Failure, regex.inspect
        end
    end
end