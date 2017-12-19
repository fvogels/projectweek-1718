extend Challenges::Judging::BoolJudgment

id 'sumproduct'

inputs do
    text :values
end

def judge(values:)
    typecheck do
        assert values: string
    end

    values.strip.split(/\s*,\s*/).map(&:to_i).sort == [ 4, 13 ]
end
