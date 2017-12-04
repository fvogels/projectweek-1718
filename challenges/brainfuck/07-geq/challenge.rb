extend Challenges::Judging::BoolJudgment

id 'geq'

inputs do
    brainfuck :code
end

def judge(code:)
    Challenges::Judging.brainfuck(code: code) do
        testcase [0, 0], [1]
        testcase [0, 1], [0]
        testcase [0, 2], [0], max_steps: 6000
        testcase [1, 0], [1]
        testcase [10, 0], [1]
        testcase [2, 1], [1]
        testcase [1, 2], [0]
        testcase [4, 4], [1], max_steps: 1000
        testcase [7, 1], [1], max_steps: 1000
    end
end

def test
    success = true
    failure = false

    raise Failure unless judge(code: '+>>,<,[>[->+>+<<]>>[-<<+>>]<<<<->>>[[-]<<<+>>>]<-<-]<.') == success
end