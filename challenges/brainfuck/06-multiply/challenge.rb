extend Challenges::Judging::BoolJudgment

id 'multiply'

inputs do
    brainfuck :code
end

def judge(code:)
    Challenges::Judging.brainfuck(code: code) do
        testcase [0, 0, 0], [0]
        testcase [0, 0, 1], [0]
        testcase [1, 1, 1], [1]
        testcase [2, 1, 2], [4], max_steps: 200
        testcase [2, 2, 2], [8], max_steps: 400
        testcase [1, 2, 3], [6], max_steps: 500
        testcase [4, 5, 6], [120], max_steps: 4000
    end
end

def test
    success = true
    failure = false

    raise Failure unless judge(code: ',>,>,<[->[->+>+<<]>[<+>-]<<]>[-]>>[-<<<+>>>]<<<<[->[->+>+<<]>[-<+>]<<]>>>.') == success
end
