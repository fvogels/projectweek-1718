extend Challenges::Judging::BoolJudgment

id 'sumproduct'

inputs do
    text :values
end

def judge(indices:)
    typecheck do
        assert values: string
    end

    indices.strip.split(/\s*,\s*/).map(&:to_i).sort == [ 4, 13 ]
end
