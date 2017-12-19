require 'digest'


srand 38591

data = (1..10).map { rand(255) }

def md5(data)
    str = data.pack('c*')
    Digest::MD5.hexdigest(str)
end

puts(data.map { |x| x.to_s(16).rjust(2, '0') }.join(''))
puts(md5(data))