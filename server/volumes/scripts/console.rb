require 'projectweek/db'
require 'projectweek/challenges'
require 'projectweek/judge'
require 'json'


include Database

def reset(i_am_sure:)
    Submission.destroy_all
    Judgment.destroy_all
    Challenge.destroy_all
    Challenges.reset
end

def chall(*x)
    if x.size > 1
        Challenges.find_challenge(*x)
    else
        x = x[0]

        case x
        when Regexp
        then Challenges.find_challenge_by_regex x
        when Integer
        then Challenges.find_challenge_by_id x
        else
            raise StandardError, 'Invalid argument'
        end
    end
end

def refresh(all = true)
    Judge.judge_and_score_all(include_judging: all)
end

def dummy
    Database::add_student(id: 'r0000000', fname: 'Jef', lname: 'K', silent: true)
    Database::add_student(id: 'r0000001', fname: 'Bert', lname: 'V', silent: true)
    Database::add_student(id: 'r0000002', fname: 'Tom', lname: 'P', silent: true)

    c = Challenges.find_challenge('regex', 'create', '01-verbatim')

    $s1 = Database.add_submission(student_id: 'r1234567', challenge_id: c.id, data: { 'regex': 'a' }, ip_address: '127.0.0.1' )
    $s2 = Database.add_submission(student_id: 'r0000000', challenge_id: c.id, data: { 'regex': 'a' }, ip_address: '127.0.0.1' )
    $s3 = Database.add_submission(student_id: 'r0000001', challenge_id: c.id, data: { 'regex': 'b' }, ip_address: '127.0.0.1' )
end

def judge(s)
    Judge.judge(s)
end

# refresh
