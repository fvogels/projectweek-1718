id 'crack-string-builder'

inputs do
    text :password
end

def judge(password:)
    if password.size == 20 && password == password.reverse
        1
    else
        0
    end
end
