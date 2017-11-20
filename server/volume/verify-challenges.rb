require_relative './challenges.rb'


def verify_id_uniqueness
    ids = {}

    Challenges.find_all_challenges do |challenge|
        if ids.has_key? challenge.id
            other = ids[challenge.id]

            abort "Challenges with same id found: #{challenge.path.join("/")} and #{other.path.join("/")}"
        else
            ids[challenge.id] = challenge
        end
    end
end


verify_id_uniqueness