module Challenges
    module RegularExpressions
        def self.judge(regex:, positive_matches:, negative_matches:, success: 1, failure: 0)
            positive_matches.each do |positive_match|
                if regex !~ positive_match
                    Log.debug "#{regex.inspect} should match '#{positive_match}'"
                    return failure
                end
            end

            negative_matches.each do |negative_match|
                if regex =~ negative_match
                    Log.debug "#{regex.inspect} should not match '#{negative_match}'"
                    return failure
                end
            end

            success
        end
    end
end