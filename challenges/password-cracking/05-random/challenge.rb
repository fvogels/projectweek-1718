id 'crack-random'

inputs do
    text :password
end

def judge(password:)
    if password == 'E8tMukNUhp93HTIV'
        1
    else
        0
    end
end
