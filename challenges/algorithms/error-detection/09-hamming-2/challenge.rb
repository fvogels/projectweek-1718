extend Challenges::Judging::BoolJudgment

id 'hamming2'

inputs do
    text :indices
end

def judge(indices:)
    typecheck do
        assert indices: string
    end

    indices.strip.split(/\s*,\s*/).map(&:to_i).sort == [ 0,6,0,5,2,0,6,15,0,3,10,8,13,12,15,15,6,1,2,9,14,2,4,12,5,12,6,6,8,9,7,10,15,14,12,4,12,3,10,2,2,2,4,10,12,11,3,15,8,12,11,4,1,7,1,14,3,1,10,6,6,1,6,9,8,13,4,6,3,0,15,8,9,14,7,10,4,11,13,13,12,4,1,3,14,2,1,14,0,3,12,6,12,1,4,11,6,15,3,8 ]
end
