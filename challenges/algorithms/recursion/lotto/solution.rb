class Solver
    def initialize
        @table = (1..100).map do
            (1..100).map do
                -1
            end
        end
    end

    def count(n, k)
        unless @table[n][k] >= 0
            if k == 0
                @table[n][k] = 1
            elsif n == 0
                @table[n][k] = 0
            else
                @table[n][k] = count(n-1, k) + count(n-1, k-1)
            end
        end

        @table[n][k]
    end
end

puts Solver.new.count(30,8) * 0.1
