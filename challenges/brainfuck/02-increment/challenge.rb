extend Challenges::Judging::BoolJudgment

id 'increment'

inputs do
    brainfuck :code
end

def judge(code:)
    Challenges::Judging.brainfuck(code: code) do
        testcase [0], [1], max_steps: 3
        testcase [1], [2], max_steps: 3
        testcase [200], [201], max_steps: 3
    end
end

def test
    success = true
    failure = false
    
    raise Failure unless judge(code: ',+.') == success
    raise Failure unless judge(code: ',+') == failure
end