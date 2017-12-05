id 'regex-date'

extend Challenges::Templates.regex(
    positive_matches: [ '01/01/2000', '30/12/9999', '12/08/3497' ],
    negative_matches: [ '', '1', '1/1', '1/1/1', '1/10/2000', '01/5/2000', 'aa/aa/aaaa', '10/10/10', '10/10/2000 ', ' 10/10/2000' ]
)

def test
    unless judge(regex: %r{^\d{2}/\d{2}/\d{4}$}) == success
        raise Failure
    end

    [ %r{\d{2}/\d{2}/\d{4}}, %r{\d/\d/\d} ].each do |regex|
        unless judge(regex: regex) == failure
            raise Failure, regex.inspect
        end
    end
end