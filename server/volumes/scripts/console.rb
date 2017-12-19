require 'projectweek/db'
require 'projectweek/challenges'
require 'projectweek/judge'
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

def dummy
    Database::add_student(id: 'r0000000', fname: 'Boaty', lname: 'McBoatFace', silent: true)
end

# refresh
