id 'thunder'

inputs do
    text :locatie
end

def judge(locatie:)
    if locatie.downcase == 'aldi'
        1
    else
        0
    end
end
