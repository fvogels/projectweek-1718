extend Challenges::Judging::BoolJudgment

id 'hamming'

inputs do
    text :indices
end

def judge(indices:)
    typecheck do
        assert indices: string
    end

    indices.strip.split(/\s*,\s*/).map(&:to_i).sort == [ 0, 6 ]
end

def test
    raise Failure unless judge(indices: '0, 6')
    raise Failure unless judge(indices: '0,6')
    raise Failure unless judge(indices: ' 0, 6')
    raise Failure unless judge(indices: '0 ,6')
    raise Failure unless judge(indices: '6, 0')

    raise Failure if judge(indices: '0, 4')
end
