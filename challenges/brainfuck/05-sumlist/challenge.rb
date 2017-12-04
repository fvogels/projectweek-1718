extend Challenges::Judging::BoolJudgment

id 'sumlist'

inputs do
    brainfuck :code
end

def judge(code:)
    Challenges::Judging.brainfuck(code: code) do
        testcase [0], [0]
        testcase [1, 0], [0]
        testcase [1, 5], [5]
        testcase [2, 1, 2], [3]
        testcase [5, 1, 2, 3, 4, 5], [15], max_steps: 200
    end
end

def test
    success = true
    failure = false

    raise Failure unless judge(code: ',[->,[->+<]<]>>.') == success
end