extend Challenges::Judging::BoolJudgment

id 'vacuum-cleaner'

inputs do
    text :indices
end

def judge(indices:)
    typecheck do
        assert indices: string
    end

    indices.strip.split(/\s*,\s*/).map(&:to_i).sort == [ 1, 1, 3 ]
end
