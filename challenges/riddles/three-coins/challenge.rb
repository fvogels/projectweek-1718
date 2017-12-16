id 'three-coins'

extend Challenges::Templates.integer(expected: 3)

restrictions do
    count_limit 1
end
