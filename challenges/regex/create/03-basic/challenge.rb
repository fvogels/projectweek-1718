id 'regex3'

extend Challenges::Templates.regex(
    positive_matches: [ 'aa', 'a a', 'axa', 'xaxax', 'qqqaaaa' ],
    negative_matches: [ '', 'a', 'xx' ]
)

def test
    unless judge(regex: /a.*a/) == success
        raise Failure
    end

    [ /aa/, /a+/ ].each do |regex|
        unless judge(regex: regex) == failure
            raise Failure, regex.inspect
        end
    end
end