extend Challenges::Judging::BoolJudgment

id 'sum'

inputs do
    brainfuck :code
end

def judge(code:)
    Challenges::Judging.brainfuck(code: code) do
        testcase [0, 0], [0]
        testcase [0, 1], [1]
        testcase [1, 0], [1]
        testcase [1, 1], [2]
        testcase [10, 15], [25]
    end
end

def test
    success = true
    failure = false

    raise Failure unless judge(code: ',>,<[>+<-]>.') == success
    raise Failure unless judge(code: '++++') == failure
end