extend Challenges::Judging::BoolJudgment

id 'countdown'

inputs do
    brainfuck :code
end

def judge(code:)
    Challenges::Judging.brainfuck(code: code) do
        testcase [0], [0]
        testcase [1], [1,0]
        testcase [2], [2,1,0]
        testcase [5], [5,4,3,2,1,0]
    end
end

def test
    success = true
    failure = false

    raise Failure unless judge(code: ',[.-].') == success
end