require 'projectweek/db'
require 'projectweek/challenges'
require 'projectweek/judge'
require 'json'


$c = Challenges.find_challenge 'regex', 'create', '01-basic'

Database::Submission.destroy_all
$s = Database.add_submission(student_id: 'r1234567', challenge_id: $c.id, data: { 'regex': 'a' }, ip_address: '127.0.0.1' )
$j = Database.find_judgment(student_id: 'r1234567', challenge_id: $c.id)