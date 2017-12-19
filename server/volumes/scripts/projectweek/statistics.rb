require 'date'

require 'projectweek/db'
require 'typecheck'


module Statistics
    class TimeInterval
        def initialize(from, to)
            typecheck do
                assert from: of_class(DateTime), to: of_class(DateTime)
            end

            @from = from
            @to = to
        end

        attr_reader :from, :to

        def split(n)
            typecheck do
                assert n: integer
            end

            (0...n).map do |i|
                a = @from + (@to - @from) / n * i
                b = @from + (@to - @from) / n * (i + 1)
                TimeInterval.new(a, b)
            end
        end

        def include?(time)
            typecheck do
                assert time: of_class(DateTime)
            end

            @from <= time && time <= @to
        end

        def before?(time)
            @to < time
        end

        def after?(time)
            time < @from
        end
    end

    def to_time_bins(xs, interval, n)
        typecheck do
            assert xs: array(any), interval: of_class(TimeInterval), n: integer
        end

        xs = xs.sort { |x, y| yield(x) <=> yield(y) }
        intervals = interval.split n
        result = (0...n).map { [] }

        i, j = 0, 0

        while i < xs.size and j < n
            x = xs[i]
            t = yield x
            interval = intervals[j]

            if interval.include? t
                result[j] << x
                i += 1
            elsif interval.after? t
                i += 1
            else
                j += 1
            end
        end

        Hash[ (0...intervals.size).map do |i|
            [ intervals[i], result[i] ]
        end ]
    end

    def submission_bins(submissions, interval, n)
        typecheck do
            assert submissions: array(any), interval: of_class(TimeInterval), n: integer
        end


    end
end

include Statistics
$a = DateTime.now.yesterday.beginning_of_day
$b = DateTime.now.tomorrow.end_of_day
$ti = TimeInterval.new $a, $b
$ss = Database::Submission.all.to_a

def test
    to_time_bins($ss, $ti, 10) { |x| x.timestamp.to_datetime }
end