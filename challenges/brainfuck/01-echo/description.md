# Brainfuck

[Brainfuck](https://nl.wikipedia.org/wiki/Brainfuck) is een esoterische programmeertaal, d.i. een taal die niet bedoeld
is om echte programma's in te schrijven, maar eerder een speeltaal is.

Brainfuck is op zich een zeer minimalistische en gemakkelijk te begrijpen taal.
Dit betekent echter niet dat het eenvoudig is om er iets mee te implementeren.

We beschrijven kort hoe Brainfuck in elkaar steekt. Allereerst
is er het "geheugen" in de vorm van een array van 30000 bytes.
Dit is de enige plek waar je waarden kunt opslaan. Laten we deze
bytes *geheugencellen* noemen. Het geheugen zou er bijvoorbeeld zo kunnen uitzien:

$$
\begin{array}{cccccccc}
 5 & 1 & 9 & 100 & 0 & 5 & 1 & 3
\end{array}
$$

Bij de aanvang van een Brainfuck programma kan je ervan uitgaan dat elke geheugencel
`0` bevat.

Je kan dit geheugen niet zomaar indexeren zoals het geval is met een normale array.
Er is sprake van een 'actieve geheugencel'. Laten we dit aanduiden met een pijltje aanduiden:

$$
\begin{array}{cccccccc}
   &   & \downarrow &     &   &   &   &   \\\\
 5 & 1 & 9 & 100 & 0 & 5 & 1 & 3
\end{array}
$$

Je kan de waarde van de actieve geheugencel verhogen en verlagen met `+` en `-`, respectievelijk.
Bijvoorbeeld, het programma `+++` zou de geheugentoestand wijzigen naar

$$
\begin{array}{cccccccc}
   &   & \downarrow &     &   &   &   &   \\\\
 5 & 1 & 12 & 100 & 0 & 5 & 1 & 3
\end{array}
$$

Merk op dat de geheugencellen *bytes* bevatten. Dit betekent dat ze enkel gehele getallen van `0` t.e.m. `255` kunnen bevatten.
Als de actieve geheugencel `255` bevat en we voeren een `+` uit, dan zal de cel `0` als nieuwe waarde bevatten, m.a.w. er is een overflow.
Omgekeerd geldt hetzelfde, `0` wordt door een `-` instructie vervangen door `255`.

Je kan veranderen van actieve cel met de `<` en `>` operatoren. Deze verplaatsen het pijltje
naar links en rechts, respectievelijk. Bijvoorbeeld, we kunnen onszelf verplaatsen
naar de `0` met `>>`.

$$
\begin{array}{cccccccc}
   &   & &     & \downarrow &   &   &   \\\\
 5 & 1 & 12 & 100 & 0 & 5 & 1 & 3
\end{array}
$$

Je kan de inhoud van de actieve cel afprinten met `.`. Een waarde inlezen gebeurt met `,`:
het door de gebruiker ingevoerde getal zal dan geschreven worden naar de actieve cel.

Uiteindelijk hebben we een looping construct: de instructies `[` en `]` vormen samen een `while`-lus.
Een `[` heeft als effect dat er gekeken wordt naar de inhoud van de actieve geheugencel.
Indien deze `0` bevat, wordt de lus overgeslagen en verspringt men tot juist na de sluitende `]`.
Indien er geen `0` zit in de actieve cel, worden de instructies tussen de `[` en `]` uitgevoerd.
De `]` zorgt ervoor dat er terug naar de `[` gesprongen wordt, waar dan opnieuw gekeken zal
worden over de lus nog eens herhaald moet worden, etc.

Schrijf een Brainfuck programma dat een getal inleest en het tweemaal afprint.
Het programma mag maximaal 3 stappen uitvoeren.

Je kan gebruik maken van deze [online Brainfuckinterpreter](https://fatiherikli.github.io/brainfuck-visualizer/)
om je bij te staan in het schrijven van Brainfuckcode. Merk wel op dat deze interpreter invoer lichtjes lastig maakt.
Als je `0` intypt, zal de interpreter dit interpreteren als het invoeren van `48` (ASCII code voor `0`).
Voor onze opgaves mag je ervan uitgaan dat de gebruiker rechtstreeks gehele getallen kan invoren, m.a.w.
dat `,` een `int` inleest, geen `char`. Je hoeft dus geen strings te parsen naar integers.
