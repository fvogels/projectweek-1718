extend Challenges::Judging::BoolJudgment

id 'murder2'

inputs do
    text :names
end

def judge(names:)
    typecheck do
        assert names: string
    end

    names.strip.split(/\s*,\s*/).sort.map(&:downcase) == [ 'bart', 'eric' ]
end
