extend Challenges::Judging::BoolJudgment

id 'keypad-decode1'

inputs do
    text :text
end

def judge(text:)
    text.downcase == 'nokia'
end
