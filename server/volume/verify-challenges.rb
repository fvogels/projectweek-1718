require_relative './challenges.rb'



def log(message)
    STDERR.puts message
end

def error(message)
    STDERR.puts "**** ERROR ****"
    STDERR.puts message

    abort
end

def verify_id_uniqueness
    log 'Verifying id uniqueness'

    ids = {}

    $challenges.each do |challenge|
        if ids.has_key? challenge.id
            other = ids[challenge.id]

            error "Challenges with same id found: #{challenge.path.join("/")} and #{other.path.join("/")}"
        else
            ids[challenge.id] = challenge
        end
    end
end

def test_challenges
    log 'Testing challenges'

    $challenges.each do |challenge|
        log "  Testing #{challenge.path.join('/')}"

        challenge.test
    end
end

def check_inputs
    log 'Checking inputs'

    $challenges.each do |challenge|
        log "  Checking #{challenge.path.join('/')}"
        
        unless challenge.has_inputs?
            error "Missing inputs"
        end
    end
end




$challenges = []

log 'Collecting challenges...'

Challenges.find_all_challenges do |challenge|
    log "  Found #{challenge.path.join('/')}"
    $challenges << challenge
end

log "Found #{$challenges.size} challenges"


verify_id_uniqueness
check_inputs
test_challenges