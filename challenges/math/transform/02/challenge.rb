id 'transform2'

extend Challenges::Templates.matrix(expected: [ [0.5, 0], [0, 0.5] ])

def test
    raise Failure unless judge(matrix: '[ 0.5, 0; 0, 0.5 ]') == success
end
