id 'repcode-correction'

inputs do
    text :bits
end

def judge(bits:)
    bits == "100001001100000?????"
end
