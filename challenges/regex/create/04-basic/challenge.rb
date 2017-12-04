extend Challenges::Judging::BoolJudgment

id 'regex4'

inputs do
    regex :regex
end

def judge(regex:)
    Challenges::Judging.regex(
        regex: regex,
        positive_matches: [ '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', '15', '     1', '4   ', 'abffgg6afa' ],
        negative_matches: [ '', 'a', 'fdfgdg' ]
    )
end

def test
    success = true
    failure = false

    unless judge(regex: /\d/) == success
        raise Failure
    end

    [ /\w/, /./ ].each do |regex|
        unless judge(regex: regex) == failure
            raise Failure, regex.inspect
        end
    end
end