extend Challenges::Judging::BoolJudgment

id 'echo'

inputs do
    brainfuck :code
end

def judge(code:)
    Challenges::Judging.brainfuck(code: code) do
        testcase [0], [0, 0], max_steps: 3
        testcase [1], [1, 1], max_steps: 3
        testcase [200], [200, 200], max_steps: 3
    end
end

def test
    raise Failure unless judge(code: ',..') == 1
    raise Failure unless judge(code: ',.') == 0
    raise Failure unless judge(code: ',...') == 0
    raise Failure unless judge(code: ',,,,,') == 0
    raise Failure unless judge(code: '+[]') == 0
end