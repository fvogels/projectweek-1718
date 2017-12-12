# Sum

We spelen een (vrij simplistisch) spel waarbij 2 spelers elk 5 dobbelstenen werpen.
Degene die het meest aantal ogen werpt, wint.

Je tegenspeler gooit 5, 1, 2, 6, 6, m.a.w. 20 ogen.
Wat is de kans dat je meer ogen gooit?

Je kan dit uiteraard oplossen met zuivere wiskunde. Er bestaat echter een eenvoudigere (maar weliswaar minder nauwkeurige) methode:
een Monte Carlo simulatie. Dit bestaat erin het werpen van de dobbelstenen te herhaaldelijk
simuleren met een [random number generator](https://en.wikipedia.org/wiki/Random_number_generation).

Concreet ga je als volgt te werk om een Monte Carlo simulatie te implementeren voor deze opgave.

* Je schrijft een functie die 5 dobbelstenen werpt. Deze functie geeft `true` terug indien de som groter is dan 20, `false` indien niet.
* Vervolgens roep je deze functie een groot aantal keren op (bv. een miljoen keer).
* Je telt hoe vaak de functie `true` teruggaf.
* Dit deel je door het aantal keer dat je de simulatie hebt uitgevoerd.

```
// Pseudocode
function simulate()
{
    a = random(1, 6)
    b = random(1, 6)
    c = random(1, 6)
    d = random(1, 6)
    e = random(1, 6)

    return a + b + c + d + e > 20
}

count = 0
N = 1000000

repeat N times
    if simulate()
        count += 1

chance = round(count / N * 100)
```

Deze waarde benadert de kans dat je zou winnen. Hoe hoger het aantal keer je de simulatie uitvoert, hoe nauwkeuriger het resultaat.

Voer deze simulatie uit om de kans uit te rekenen. Druk het resultaat uit als een percentage. Je antwoord moet correct zijn tot op de percent.
M.a.w. je moet een positief geheel getal invullen.
