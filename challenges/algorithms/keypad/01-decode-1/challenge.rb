inputs do
    text :text
end

def judge(text)
    text.downcase == 'nokia'
end