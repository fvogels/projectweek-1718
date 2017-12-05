id 'regex5'

extend Challenges::Templates.regex(
    positive_matches: [ 'a', '  e', 'i   ', 'fffffohhhh', 'pppuppp', 'aaa', 'aeiou' ],
    negative_matches: [ '', '1', 'f', 'pppp', '5' ]
)

def test
    unless judge(regex: /[aeiou]/) == success
        raise Failure
    end

    [ //, /\w/, /./ ].each do |regex|
        unless judge(regex: regex) == failure
            raise Failure, regex.inspect
        end
    end
end