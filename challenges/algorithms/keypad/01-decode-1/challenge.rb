id 'keypad-decode1'

inputs do
    text :text
end

def judge(text:)
    if text.downcase == 'nokia'
        1
    else
        0
    end
end