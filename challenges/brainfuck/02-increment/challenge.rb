inputs do
    brainfuck :code
end

def judge(code:)
    Challenges::Judging.brainfuck(code: code) do
        testcase [0], [1]
        testcase [1], [2]
        testcase [200], [201]
    end
end

def test
    raise Failure unless judge(code: ',+.') == 1
    raise Failure unless judge(code: ',+') == 0
end