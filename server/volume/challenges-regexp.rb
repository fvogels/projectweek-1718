module Challenges
    module RegularExpressions
        def self.judge(regex:, positive_matches:, negative_matches:, success: 1, failure: 0)
            result = positive_matches.all? do |positive_match|
                regex =~ positive_match
            end and negative_matches.all? do |negative_match|
                regex !~ negative_match
            end

            if result
                success
            else
                failure
            end
        end
    end
end