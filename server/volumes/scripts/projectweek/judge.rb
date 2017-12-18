require 'projectweek/challenges'
require 'projectweek/db'
require 'projectweek/log'


module Judge
    LOGGER = Log::ProgNamer.new(Log.log, "Judge")

    def self.judge(submission)
        typecheck do
            assert submission: of_class(Database::Submission)
        end

        LOGGER.info "Judging submission #{submission.submission_id} (challenge #{submission.challenge_id}, student #{submission.student_id})"
        
        already_judged = false
        rescore = false

        submission.transaction do
            submission.lock!

            if submission.judged?
                already_judged = true
            else
                submission.judging!
                submission.save!
            end
        end

        begin
            unless already_judged
                # Get challenge object
                challenge_id = submission.challenge_id
                challenge = Challenges.find_challenge_by_id challenge_id

                # Judge submission
                challenge_inputs = challenge.inputs
                inputs_hash = challenge_inputs.parse submission.data
                current_judgment_json = challenge.judge(**inputs_hash)

                # Fetch old judgment from database
                old_judgment = Database.find_judgment(student_id: submission.student_id, challenge: challenge)

                old_judgment.transaction do
                    old_judgment.lock!

                    if not old_judgment.data
                        # No old judgment data
                        old_judgment.data = current_judgment_json
                        old_judgment.save!
                        rescore = true
                    else
                        # Compare old with current
                        if challenge.better?(current_judgment_json, old_judgment.data)
                            # Current judgment is better than the old one
                            # Overwrite old with current
                            old_judgment.data = current_judgment_json
                            old_judgment.save!

                            rescore = true
                        end
                    end
                end

                if rescore
                    challenge_data = Database::Challenge.find(challenge_id)
                    challenge_data.dirty = true
                    challenge_data.save!
                end

                submission.judged!
                submission.save!
            end

        rescue StandardError => e
            LOGGER.error(e.backtrace.join("\n"))
            raise e
        end
    end

    def self.judge_all(include_judging: false)
        Database.find_unjudged_submissions.each do |submission|
            judge submission
        end

        if include_judging
            Database.find_judging_submissions.each do |submission|
                judge submission
            end
        end
    end

    def self.score_all
        Database.find_unscored_challenge_ids.each do |challenge_id|
            LOGGER.info "Scoring challenge #{challenge_id}"

            challenge = Challenges.find_challenge_by_id challenge_id
            challenge.recompute_scores

            # Register that challenge has been scored
            challenge_data = Database::Challenge.find(challenge_id)
            challenge_data.dirty = false
            challenge_data.save!
        end
    end

    def self.judge_and_score_all(include_judging: false)
        judge_all(include_judging: include_judging)
        score_all
    end
end
