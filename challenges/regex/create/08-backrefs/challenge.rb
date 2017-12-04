extend Challenges::Judging::BoolJudgment

id 'backref'

inputs do
    regex :regex
end

def judge(regex:)
    Challenges::Judging.regex(
        regex: regex,
        positive_matches: [ 'aaa', 'axaxa', 'xaxax', ' p 1px p', 'a x b s' ],
        negative_matches: [ '', 'a', 'aa', '123', '4 31 978' ]
    )
end

def test
    success = true
    failure = false

    unless judge(regex: /(.).*\1.*\1/) == success
        raise Failure
    end

    [ /aa/, /a+/ ].each do |regex|
        unless judge(regex: regex) == failure
            raise Failure, regex.inspect
        end
    end
end