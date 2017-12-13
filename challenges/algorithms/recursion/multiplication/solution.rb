require 'set'


State = Struct.new(:additions, :values) do
    def better?(other, goal)
        if self.values.include? goal
            self.additions <= other.additions
        else
            self.additions <= other.additions && self.values.superset?(other.values)
        end
    end
end

def init
    State.new(0, Set.new([1]))
end

def expand(state, goal)
    result = []

    vs = state.values.to_a
    (0...vs.size).each do |i|
        x = vs[i]

        (i...vs.size).each do |j|
            y = vs[j]
            
            unless state.values.include?(x + y) or x + y > goal
                values = state.values.dup
                values.add(x + y)
                result << State.new(state.additions + 1,values)
            end
        end
    end

    result
end

def minimum_additions_needed(goal)
    queue = [init]
    result = []

    while not queue.empty?
        state = queue.shift

        unless queue.any? { |s| s.better? state, goal }
            if state.values.include? goal
                result << state
            else
                queue += expand(state, goal)
            end
        end
    end

    result.inject do |x, y|
        if x.additions < y.additions
            x
        elsif x.additions > y.additions
            y
        else
            x
        end
    end
end

def solve(*xs)
    xs.map do |x|
        minimum_additions_needed(x).additions
    end.min
end

