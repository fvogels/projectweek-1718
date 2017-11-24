inputs do
    text :answer
end

def judge(answer:)
    answer.downcase == 'FXZDFOLTN'
end
