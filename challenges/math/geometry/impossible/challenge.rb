id 'geom-impossible'

extend Challenges::Templates.numerical(expected: 9.25, epsilon: 0.005)

def test
    raise Failure unless judge(number: 9.25) == success
    raise Failure unless judge(number: 9.2501) == success
    raise Failure unless judge(number: 9.2549) == success
    raise Failure unless judge(number: 9.2451) == success
    raise Failure unless judge(number: 9.26) == failure
end