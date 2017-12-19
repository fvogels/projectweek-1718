def closest(frequency, tick)
    dt = 1.0 / frequency

    (tick / dt).ceil * dt - tick
end

def wins1(f1, f2, tick)
    t1 = tick
    t2 = tick

    while t1 == t2
        t1 = closest(f1, t1 + 0.0001)
        t2 = closest(f2, t2 + 0.0001)
    end

    t1 < t2
end

def simulate(n, f1, f2)
    count = 0

    n.times do
        tick = rand() + 1

        if wins1(f1, f2, tick)
            count += 1
        end
    end

    1.0 * count / n
end

puts(simulate(1000000, 4.7, 4.75))