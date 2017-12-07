BITS_PER_BLOCK = 5
N_BLOCKS = 1000
WRONG_BLOCKS = [ 0, 17, 38, 111, 159, 345, 444, 578, 619, 999 ]



srand 2017


N_BLOCKS.times do |i|
    first = (1..BITS_PER_BLOCK).map do
        rand(2)
    end

    second = first.dup

    if WRONG_BLOCKS.include? i
        i = rand(second.size)
        second[i] = 1 - second[i]
    end

    print first.join('')
    print second.join('')
end
