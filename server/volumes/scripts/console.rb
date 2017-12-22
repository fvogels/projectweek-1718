require 'projectweek/db'
require 'projectweek/challenges'
require 'projectweek/judge'
require 'projectweek/statistics'
require 'json'


include Database


# REMOVES ALL SUBMISSIONS
def reset(i_am_sure:)
    Database::Submission.destroy_all
    Database::Judgment.destroy_all
    Database::Challenge.destroy_all
    Challenges.reset
    refresh
end

# Resets all judgments, keeps submissions
def soft_reset(i_am_sure:)
    Database.unjudge_all_submissions
    Database::Judgment.destroy_all
    Database::dirty_all_challenges
    refresh
end

def challenge(*x)
    if x.size > 1
        Challenges.find_challenge(*x)
    else
        x = x[0]

        case x
        when Regexp
        then
            r = Challenges.find_challenge_by_regex x

            if r.size != 1
                raise StandardError, "#{r.size} matching challenges found"
            else
                r.first
            end
        when Integer
        then 
            Challenges.find_challenge_by_id x
        else
            raise StandardError, 'Invalid argument'
        end
    end
end

def student(x)
    case x
    when String
    then Database::find_student_by_id(student_id: x)
    when Regexp
    then
        students = Database.find_students_matching(x)
        if students.size == 0
            raise StandardError, 'No matching student'
        elsif students.size > 1
            raise StandardError, "Multiple (#{students.size}) students matching"
        else
            students[0]
        end
    else
        raise StandardError, 'Invalid argument'
    end
end

def reset_student(student_id, i_am_sure:)
    Database::Submission.where(student_id: student_id).destroy_all
    Database::Judgment.where(student_id: student_id).destroy_all
    Database::dirty_all_challenges
    Judge.judge_and_score_all(include_judging: true)
end

def refresh(all = true)
    Judge.judge_and_score_all(include_judging: all)
end

def reevaluate_challenge(challenge_id:)
    typecheck do
        assert challenge_id: integer
    end

    challenge_data = Database::Challenge.find(challenge_id)
    c = Challenges.find_challenge_by_id challenge_id
    Database::Submission.where(challenge_id: challenge_id).update_all(status: 'unjudged')
    Database::Judgment.where(challenge_id: challenge_id).destroy_all
    refresh
end

def write_student_statistics(filename)
    File.open(filename, "w") do |out|
        Database::Student.all.to_a.sort { |x, y| [x.last_name, x.first_name] <=> [y.last_name, y.first_name] }. each do |student|
            counts = Statistics.counts_by_hour(student.student_id)

            out.puts "#{student.full_name},#{counts.map(&:to_s).join(',')}"
        end
    end
end