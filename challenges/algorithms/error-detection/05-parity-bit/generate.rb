BITS_PER_BLOCK = 5
N_BLOCKS = 4


srand 241316

data = []
sent = []
solution = ""
received = []

(1..N_BLOCKS).each do
    bits = (1..5).map { rand(2) }
    parity = bits.count(1) % 2

    data += bits
    sent += bits + [parity]

    if rand < 0.5
        i = rand(bits.size)
        bits[i] = 1 - bits[i]
        solution += "?" * bits.size
    else
        solution += bits.join('')
    end

    received += bits + [parity]
end

STDERR.puts "Solution:\n#{solution}"
puts(received.join(''))
