require 'projectweek/db'


module Challenges
    module Scoring
        # Mixin for dividing points evenly among those with the correct answer
        module Split
            def recompute_scores
                judgments = Database::Judgment.where(challenge_id: id).to_a
                incorrect_judgments = judgments.select do |judgment|
                    judgment.data == 0
                end

                correct_judgments = judgments.select do |judgment|
                    judgment.data == 1
                end

                incorrect_judgments.each do |incorrect_judgment|
                    incorrect_judgment.score = 0
                    incorrect_judgment.save!
                end

                
                if correct_judgments.size > 0
                    score_for_each = (1000.0 / correct_judgments.size).floor

                    correct_judgments.each do |correct_judgment|
                        correct_judgment.score = score_for_each
                        correct_judgment.save!
                    end
                end
            end
        end
    end
end