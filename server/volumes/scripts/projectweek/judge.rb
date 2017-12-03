require 'projectweek/challenges'
require 'projectweek/db'


module Judge
    def self.judge(submission)
        already_judged = false

        submission.transaction do
            submission.lock!

            if submission.judged?
                already_judged = true
            else
                submission.judging!
                submission.save!
            end
        end

        unless already_judged
            # Get challenge object
            challenge_id = submission.challenge_id
            challenge = Challenges.find_challenge_by_id challenge_id

            # Get type of judgments
            judgment_type = challenge.judgment_type

            # Judge submission
            challenge_inputs = challenge.inputs
            inputs_hash = challenge_inputs.parse submission.data
            current_judgment = challenge.judge(**inputs_hash)

            # Fetch old judgment from database
            old_judgment = Database.find_judgment(student_id: submission.student_id, challenge_id: submission.challenge_id)
            old_judgment_data = old_judgment.data
            
            old_judgment.transaction do
                old_judgment.lock!

                if not old_judgment_data
                    # No old judgment data
                    old_judgment.data = judgment_type.stringify current_judgment
                    old_judgment.save!
                    rescore = true
                else
                    # Parse old judgment
                    parsed_old = judgment_type.parse(old_judgment.data)

                    # Compare old with current
                    if type.compare(current_judgment, parsed_old) > 0
                        # Current judgment is better than the old one
                        # Overwrite old with current
                        old_judgment.data = judgment_type.stringify judgment
                        old_judgment.save!

                        rescore = true
                    else
                        # Current judgment is worse than old one; ignore it
                        rescore = false
                    end
                end
                
                if rescore
                    # recompute score
                end
            end

            submission.judged!
            submission.save!
        end
    end

    def self.judge_all
        Database.find_unjudged_submissions.each do |submission|
            judge submission
        end
    end
end
