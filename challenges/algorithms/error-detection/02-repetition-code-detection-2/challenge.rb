extend Challenges::Judging::BoolJudgment

id 'repetition-code-detection2'

inputs do
    text :indices
end

def judge(indices:)
    typecheck do
        assert indices: string
    end

    indices.strip.split(/\s*,\s*/).map(&:to_i).sort == [ 0, 17, 38, 111, 159, 345, 444, 578, 619, 999 ]
end

def test
    raise Failure unless judge(indices: '0, 17, 38, 111, 159, 345, 444, 578, 619, 999')
    raise Failure unless judge(indices: '  0, 17, 38, 111, 159, 345, 444, 578, 619, 999')
    raise Failure unless judge(indices: '0, 17, 38, 111, 159, 345, 444, 578, 619, 999  ')
    raise Failure unless judge(indices:'0,17,38,111,159,345,444,578,619,999')
    raise Failure unless judge(indices:'0,17,38,111,159 ,345,444,578 ,619,999')
    raise Failure if judge(indices:'17,38,111,159 ,345,444,578 ,619,999')
end
