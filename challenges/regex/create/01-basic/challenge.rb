id 'regex1'

extend Challenges::Templates.regex(
    positive_matches: [ 'a', ' a', 'a ', ' a ', 'xxxaxxx', 'aaaaa' ],
    negative_matches: [ '', 'x', 'A', 'gggggggg', '12345' ]
)

def test
    unless judge(regex: /a/) == success
        raise Failure
    end

    [ /aa/, /x/ ].each do |regex|
        unless judge(regex: regex) == failure
            raise Failure
        end
    end
end
