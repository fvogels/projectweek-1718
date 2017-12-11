require 'keypad'


rng = Random.new 46637
digits = [0] + (2..9).to_a

xs = digits.map do |n|
    r = Keypad::KEYPAD[n].size

    (1..r).map do |k|
        n.to_s * k
    end
end.flatten(1)

input = (xs * 20).shuffle(random: rng).join(' ')
output = Keypad.to_string input



case ARGV[0]
when '--input'
    puts input
when '--solution'
    puts output
else
    abort "Run with --input or --solution"
end
