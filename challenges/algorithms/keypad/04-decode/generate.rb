require 'keypad'

KEYS = [2,3,4,5,6,7,8,9,0]

srand 13446

input = (1..100).map do
    key = KEYS[rand(KEYS.size)]
    n = rand(10)

    key.to_s * n
end.join(' ')

output = Keypad.to_string(input, cyclic_space: true)

case ARGV[0]
when '--input'
    puts input
when '--solution'
    puts output
else
    abort "Run with --input or --solution"
end
