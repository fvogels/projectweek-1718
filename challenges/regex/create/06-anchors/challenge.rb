id 'regex6'

extend Challenges::Templates.regex(
    positive_matches: [ '12345', '     ', 'popop' ],
    negative_matches: [ '', ' ', 'a', '1234', '123456', '   4578  ' ]
)

def test
    unless judge(regex: /^.{5}$/) == success
        raise Failure
    end

    [ //, /.{5}/ ].each do |regex|
        unless judge(regex: regex) == failure
            raise Failure, regex.inspect
        end
    end
end