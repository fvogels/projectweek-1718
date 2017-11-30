module Challenges
    module SubmissionRestrictions
        class Context
            def count_limit(n)
                SubmissionCountLimit.new n
            end

            def seconds_between_submissions(seconds)
                TimeBetweenSubmissions.new seconds
            end
        end

        class Base
            def &(other)
                Conjunction.new(self, other)
            end
        end

        class Conjunction < Base
            def initialize(*operands)
                @operands = operands
            end

            def verify(past_submissions)
                @operands.map do |operand|
                    operand.verify past_submissions
                end.flatten
            end
            
            def &(other)
                Conjunction.new( @operands + [other] )
            end
        end

        class SubmissionCountLimit < Base
            def initialize(max)
                @max = max
            end

            def verify(past_submissions)
                if past_submissions.size >= @max
                    [ "Maximum allowed submissions (#{@max}) has been reached" ]
                else
                    []
                end
            end
        end

        class TimeBetweenSubmissions < Base
            def initialize(seconds)
                @seconds = seconds
            end

            def verify(past_submissions)
                if past_submissions.blank?
                    []
                else
                    last_submission_timestamp = past_submissions.order(timestamp: :desc).first.timestamp.to_datetime
                    days_since_last_submission = DateTime.now - last_submission_timestamp
                    seconds_since_last_submission = days_since_last_submission * 24 * 60 * 60

                    if seconds_since_last_submission < @seconds
                        to_wait = (@seconds - seconds_since_last_submission).to_i + 1
                                                
                        [ "Wacht #{to_wait} seconde#{if to_wait > 1 then 'n' else '' end} eer je nogmaals probeert." ]
                    else
                        []
                    end
                end
            end
        end
    end
end