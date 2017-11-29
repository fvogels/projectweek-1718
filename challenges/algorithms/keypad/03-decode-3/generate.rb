require 'keypad'

rng = Random.new 46637

xs = (2..9).map do |n|
    r = if n == 7 || n == 9 then 4 else 3 end

    (1..r).map do |k|
        n.to_s * k
    end
end.flatten(1)

input = (xs * 20).shuffle(random: rng).join(' ')
output = Keypad.to_string input

puts input
puts
puts output