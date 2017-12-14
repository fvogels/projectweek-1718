extend Challenges::Judging::BoolJudgment

id 'dries1'

inputs do
    text :indices
end

def judge(indices:)
    typecheck do
        assert indices: string
    end

    indices.strip.split(/\s*,\s*/).map(&:to_i).sort == [ 1, 2, 3, 5, 6, 7, 10 ]
end
