id 'regex-csv'

extend Challenges::Templates.regex(
    positive_matches: [ '', '1', '1,1', '3,5', '2,77', '64,1', '1,22,333', '1, 2, 3, 4, 5, 6, 7', '4, 1 , 2 , 66, 4', "4\t,\t99" ],
    negative_matches: [ 'a', '1,', ',2', '1,,2' ]
)

def test
    unless judge(regex: %r{^(\d+(\s*,\s*\d+)*)?$}) == success
        raise Failure
    end

    [ %r{(.+(,.+)*)} ].each do |regex|
        unless judge(regex: regex) == failure
            raise Failure, regex.inspect
        end
    end
end