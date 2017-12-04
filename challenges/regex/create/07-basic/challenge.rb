id 'regex7'

extend Challenges::Templates.regex(
    positive_matches: [ '', 'x', ' 4', '1 2 3 4 5' ],
    negative_matches: [ ' ', '1   ', 'tralala ', "    foo\n", "rudi!!\t" ]
)

def test
    unless judge(regex: /(\A\z)|(\S\z)/) == success
        raise Failure
    end

    [ //, /\s/, /\S/ ].each do |regex|
        unless judge(regex: regex) == failure
            raise Failure, regex.inspect
        end
    end
end
