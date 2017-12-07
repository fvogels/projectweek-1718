BITS_PER_BLOCK = 5
N_BLOCKS = 4


srand 7800

expected = []
received = []

N_BLOCKS.times do |i|
    correct = (1..BITS_PER_BLOCK).map do
        rand(2)
    end

    bits = [ correct.dup, correct.dup, correct.dup ]

    (0...correct.size).each do |i|
        if rand < 0.1
            index = rand(bits.size)

            bits[index][i] = 1 - bits[index][i]
        end
    end

    expected += correct
    received += bits[0] + bits[1] + bits[2]
end

puts "Expected: #{expected.join('')}"
puts "Received: #{received.join('')}"
