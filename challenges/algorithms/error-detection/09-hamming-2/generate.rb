$codes = [ '0000000',
           '1101001',
           '0101010',
           '1000011',
           '1001100',
           '0100101',
           '1100110',
           '0001111',
           '1110000',
           '0011001',
           '1011010',
           '0110011',
           '0111100',
           '1010101',
           '0010110',
           '1111111' ].map do |code|
            code.chars.map(&:to_i)
           end

def hamming(xs, ys)
    (0...xs.size).count do |i|
        xs[i] != ys[i]
    end
end

def closest(target)
    $codes.min do |x, y|
        hamming(target, x) <=> hamming(target, y)
    end
end

def encode(numbers, error_rate: 0.1)
    numbers.map do |number|
        bits = $codes[number].dup
        
        if rand < error_rate
            i = rand(bits.size)
            bits[i] = 1-bits[i]
        end

        bits.map(&:to_s).join
    end.join
end

def decode(string)
    (0...string.size / 7).map do |i|
        str = string[7 * i...7 * (i+1)]
        bits = str.chars.map(&:to_i)
        $codes.find_index(closest(bits))
    end
end

srand 9451

NUMBERS = (1..100).map { rand(16) }
ENCODED = encode(NUMBERS, error_rate: 0.1)

STDERR.puts(NUMBERS.map(&:to_s).join(','))
puts ENCODED
