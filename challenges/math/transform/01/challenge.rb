id 'transform1'

extend Challenges::Templates.matrix(expected: [ [0.707107, -0.707107], [0.707107, 0.707107] ])

def test
    raise Failure unless judge(matrix: '[ 0.707107, -0.707107; 0.707107, 0.707107]') == success
    raise Failure unless judge(matrix: '[ 0.7071, -0.7071; 0.7071, 0.7071]') == success
    raise Failure unless judge(matrix: '  [ 0.7071, -0.7071; 0.7071, 0.7071]') == success
    raise Failure unless judge(matrix: '  [ 0.7071, -0.7071; 0.7071, 0.7071]   ') == success
    raise Failure unless judge(matrix: '  [ 0.7071,-0.7071;0.7071,0.7071]   ') == success
    raise Failure unless judge(matrix: '  [ 0.7071 ,-0.7071  ; 0.7071 , 0.7071  ]   ') == success
    raise Failure if judge(matrix: '[ 0.708, -0.7071; 0.7071, 0.7071]') == success
    raise Failure if judge(matrix: '  [ 0.7071,-0.7071,0.7071,0.7071]   ') == success
end
