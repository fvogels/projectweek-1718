id 'transform3'

extend Challenges::Templates.matrix(expected: [ [-1, 0], [0, -1] ])

def test
    raise Failure unless judge(matrix: '[ -1, 0; 0, -1 ]') == success
end
