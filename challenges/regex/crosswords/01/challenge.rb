id 'regex-crosswords1'

inputs do
    text :answer
end

def judge(answer:)
    answer.downcase == 'the usual suspects'
end
