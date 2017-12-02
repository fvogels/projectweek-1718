id 'crack-revengineer'

inputs do
    text :password
end

def judge(password:)
    if password == 'efghijklmnopqrst'
        1
    else
        0
    end
end
