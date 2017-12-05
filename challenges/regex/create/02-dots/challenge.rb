id 'regex2'

extend Challenges::Templates.regex(
    positive_matches: [ 'aa', 'xx', '  ', 'aaaaa', '1234567' ],
    negative_matches: [ '', '1', 'a', 'x' ]
)

def test
    unless judge(regex: /../) == success
        raise Failure
    end

    [ //, /./ ].each do |regex|
        unless judge(regex: regex) == failure
            raise Failure, regex.inspect
        end
    end
end