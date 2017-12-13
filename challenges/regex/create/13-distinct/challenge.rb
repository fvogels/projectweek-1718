id 'regex-distinct'

extend Challenges::Templates.regex(
    positive_matches: [ '123', '146', '483', '753', '015', '614', '457', '987' ],
    negative_matches: [ '111', '12', '5132', '1 2', ' 123', '123 ', '414', '544', '885' ]
)

def test
    unless judge(regex: %r{^(\d)(?!\1)(\d)(?!\1)(?!\2)\d$}) == success
        raise Failure
    end
end