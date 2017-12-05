id 'generalize-regex-2'

extend Challenges::Templates.regex(
    positive_matches: [ '6', '11', '4+5', '8-5', '77*23', '10/5', '1+2+3', '1+2-3*4/5', '1 + 2 + 3', '1    + 2', '74 - 5   + 4 * 45 * 46 / 78945123' ],
    negative_matches: [ '', '+5', '-7', '*8', '/5', '7*', '45+', '1++2', '2**3', ' 1+2 ', 'x+5' ]
)

def test
    unless judge(regex: %r{^\d+(\s*[+/*-]\s*\d+)*$}) == success
        raise Failure
    end

    [ %r{\d+(\s*[+/*-]\s*\d+)*} ].each do |regex|
        unless judge(regex: regex) == failure
            raise Failure
        end
    end
end
