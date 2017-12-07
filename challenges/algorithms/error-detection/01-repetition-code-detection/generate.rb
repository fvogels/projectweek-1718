BITS_PER_BLOCK = 5
N_BLOCKS = 5
WRONG_BLOCKS = [ 3, 4  ]



srand 4545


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
