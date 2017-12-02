id 'crack-sha'

inputs do
    text :password
end

def judge(password:)
    if password == 'P1f7'
        1
    else
        0
    end
end
