id 'even/odd'

extend Challenges::Templates.integer(expected: 5)

restrictions do
    count_limit 1
end
