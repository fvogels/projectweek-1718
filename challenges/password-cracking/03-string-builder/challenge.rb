extend Challenges::Judging::BoolJudgment

id 'crack-string-builder'

inputs do
    text :password
end

def judge(password:)
    password.size == 20 && password == password.reverse
end
