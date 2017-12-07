extend Challenges::Judging::BoolJudgment

id 'repetition-code-detection'

inputs do
    text :indices
end

def judge(indices:)
    typecheck do
        assert indices: string
    end

    indices.strip.split(/\s*,\s*/).map(&:to_i).sort == [ 3, 4 ]
end

def test
    raise Failure unless judge(indices: '3, 4')
    raise Failure unless judge(indices: '3,4')
    raise Failure unless judge(indices: ' 3, 4 ')
    raise Failure unless judge(indices: '3 , 4 ')
    raise Failure if judge(indices:'3')
    raise Failure if judge(indices:'3 4')
end
