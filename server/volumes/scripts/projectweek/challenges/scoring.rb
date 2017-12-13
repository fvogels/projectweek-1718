require 'projectweek/db'


module Challenges
    module Scoring
        # Mixin for dividing points evenly among those with the correct answer
        module Split
            def initial_score
                1000
            end

            def recompute_scores
                judgments = Database::Judgment.where(challenge_id: id).to_a

                # Get challenge data
                challenge_data = get_db_data

                # Group all incorrect judgments (i.e. judgments that indicate the student has as of yet sent incorrect submissions)
                incorrect_judgments = judgments.select do |judgment|
                    not is_correct?(judgment.data)
                end

                # Group all correct judgments
                correct_judgments = judgments.select do |judgment|
                    is_correct? judgment.data
                end

                # Set incorrect judgments to score 0
                incorrect_judgments.each do |incorrect_judgment|
                    incorrect_judgment.score = 0
                    incorrect_judgment.save!
                end
                
                # Divide 1000 points evenly among correct judgments
                if correct_judgments.size > 0
                    score_for_each = (1000.0 / correct_judgments.size).floor

                    correct_judgments.each do |correct_judgment|
                        correct_judgment.score = score_for_each
                        correct_judgment.save!
                    end

                    challenge_data.next_score = (1000.0 / (correct_judgments.size + 1)).floor
                else
                    challenge_data.next_score = 1000
                end

                challenge_data.n_solved = correct_judgments.size
                challenge_data.save!
            end
        end
    end
end