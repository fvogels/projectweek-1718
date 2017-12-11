extend Challenges::Judging::BoolJudgment

id 'transform1'

inputs do
    text :matrix
end

def judge(matrix:)
    expected = [ [0.707107, -0.707107], [0.707107, 0.707107] ]

    Challenges::Judging.matrix2d(actual: matrix, expected: expected)
end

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
