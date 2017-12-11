def format(xs)
    xs.each do |x|
        puts "* `\"#{x}\"`"
    end
end

format [ '123', '146', '483', '753', '015', '614' ]
puts
format [ '111', '12', '5132', '1 2', ' 123', '123 ', '414', '544' ]