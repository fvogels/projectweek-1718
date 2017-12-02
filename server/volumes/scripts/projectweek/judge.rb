require 'challenges'
require 'db'


module Judge
    def judge(submission)
        challenge_id = submission.challenge_id
        challenge = Challenges.find_challenge challenge_id
        judgement = challenge.judge(submission.data)

        submission.judge(judgment)
    end

    def judge_all
        Database.find_unjudged_submissions.each do |submission|
            judge submission
        end
    end
end
