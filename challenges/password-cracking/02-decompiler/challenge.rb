id 'crack-decompiler'

inputs do
    text :password
end

def judge(password:)
    if password == 'F1sMJjqKF1sMJjqK'
        1
    else
        0
    end
end
