require 'projectweek/judge'

require 'projectweek/log'


module AutoJudge
    LOGGER = Log::ProgNamer.new(Log.log, "AutoJudge")

    def self.start
        LOGGER.info "Started autojudge"

        while true
            Judge.judge_and_score_all
            
            sleep 5
        end
    end
end

AutoJudge.start
