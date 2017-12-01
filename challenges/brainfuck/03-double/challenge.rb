inputs do
    brainfuck :code
end

def judge(code:)
    Challenges::Judging.brainfuck(code: code) do
        testcase [0], [0]
        testcase [1], [2]
        testcase [5], [10]
    end
end

def test
    raise Failure unless judge(code: ',[>++<-]>.') == 1
    raise Failure unless judge(code: ',.') == 0
end
