inputs do
    text :answer
end

def judge(answer:)
    answer.upcase.strip == 'GEORGE RAYMOND RICHARD MARTIN'
end

