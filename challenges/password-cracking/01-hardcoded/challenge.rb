id 'crack-hardcoded'

inputs do
    text :password
end

def judge(password:)
    if password == 'Kf4a31PPmfs51N1'
        1
    else
        0
    end
end
