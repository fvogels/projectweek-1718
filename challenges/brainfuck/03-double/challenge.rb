extend Challenges::Judging::BoolJudgment

id 'double'

inputs do
    brainfuck :code
end

def judge(code:)
    Challenges::Judging.brainfuck(code: code) do
        testcase [0], [0], max_steps: 20
        testcase [1], [2], max_steps: 20
        testcase [5], [10], max_steps: 50
        testcase [100], [200], max_steps: 800
    end
end

def test
    success = true
    failure = false

    raise Failure unless judge(code: ',[>++<-]>.') == success
    raise Failure unless judge(code: ',.') == failure
end
