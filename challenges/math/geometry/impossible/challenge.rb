id 'geom-impossible'

extend Challenges::Templates.numerical(expected: 9.25)

def test
    raise Failure unless judge(number: 9.25) == success
    raise Failure unless judge(number: 9.2501) == success
    raise Failure unless judge(number: 9.26) == failure
end