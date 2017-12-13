def format(xs)
    xs.each do |x|
        puts "* `\"#{x}\"`"
    end
end


format [ '1 2', '1 3', '6 5', '5 8', '4 1', '3 7', '5 3' ]
puts
format [ '4 4', '1 1', ' 1 2', '5 4 ', '5   8' ]