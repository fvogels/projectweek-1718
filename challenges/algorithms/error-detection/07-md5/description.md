# MD5

Een hashfunctie is een functie die, gegeven data van willekeurige grootte, er bewerkingen op loslaat
om uit te komen op een getal van vaste grootte, hetgeen een soort 'samenvatting' voorstelt van de oorspronkelijke data.

Een voorbeeld van een triviale hashfunctie is

```java
public int hash(int[] data)
{
    return 0;
}
```

Met andere woorden, deze hash functie neemt willekeurige grote data (de `int[]` parameter) en
associeert alle mogelijke arrays met eenzelfde waarde, nl. `0`. Deze hashfunctie heeft echter maar weinig nut.
Laten we er een betere schrijven:

```java
public int hash2(int[] data)
{
    int sum = 0;

    for ( int i = 0; i != data.length; ++i )
        sum += i;

    return sum;
}
```

De ganse array wordt hier door `hash2` gereduceerd tot de som van zijn elementen. Je kan je nu natuurlijk afvragen wat het nut
is van hashfuncties. Enkele voorbeelden van enkele belangrijke toepassingen:

* Tegengaan van spam d.m.v. hashcash.
* Gebruikerspaswoorden bewaren.
* Bitcoin.
* Cryptografische handtekeningen.

In deze context zullen we beroep doen op hashfuncties om fouten te kunnen detecteren.
Stel dat we een reeks getallen $n_i$ willen versturen. We versturen elk getal om beurt en sluiten
af met de hash van al deze waarden. De ontvanger kan dan nakijken of de aangekomen getallen
wel correct zijn door zelf ook de hash uit te rekenen en na te gaan of deze gelijk is aan de ontvangen hash.

Bijvoorbeeld, stel dat de te versturen gegevens bestaan uit vijf `int`s `45 311 78 54 32`.
Gebruik makende van `hash2` is de hash van deze data 45 + 311 + 78 + 54 + 32 = 520.
De verzender stuurt dan als data door

```
45 311 78 54 32 520
```

De ontvanger krijgt deze waarden binnen en voert dezelfde berekening uit: 45 + 311 + 78 + 54 + 32 = 520.
Hierdoor krijgt hij bevestiging dat de gegevens correct zijn aangekomen. Zou er een transmissiefout zijn
opgetreden, dan zou de som (met grote kans) niet geklopt hebben.

Onze `hash2` is echter relatief fragiel: stel dat er ook een fout optreedt in de hashcode zelf:

```
45 311 78 54 32 520      <-- verstuurde data
45 311 79 54 32 521      <-- 3de en laatste getal komen verkeerd aan
```

Hoewel er in bovenstaand voorbeeld er slechts 2 bits fout aangekomen zijn, faalt onze aanpak al.
Om dit probleem op te lossen kunnen we gebruik maken van een 'chaotischere' hashfunctie, nl.
een hashfunctie die, van zodra er ook maar een enkel bitje verschilt aan de invoer,
een heel ander resultaat oplevert.

Een bekende hashfunctie is MD5. Deze zet willekeurige hoeveelheden data om naar een vast getal van 128 bit lang.
Hieronder zijn enkele voorbeelden om de "chaotische" aard van het algoritme te illustreren:

```
45 311 78 54 32     -->    6e7180449e617a8839630d648c4f5ee8
45 311 79 54 32     -->    3ecefcd8280a03571b77914381d3906e
45 311 78 54 33     -->    796604242c0304aeec2d90b369fedddf
```

Hierbij hebben we de hashwaarde in het hexadecimaal geschreven zodat het duidelijker is dat de output
van MD5 een vaste lengte heeft. Als er nu een bit verkeerd is in de data, moeten er in de overeenkomstige hash
heel wat tientallen bits ook "op perfecte wijze" verkeerd zijn eer we verkeerdelijk de indruk zouden krijgen
dat de data correct is aangekomen. Met andere woorden, dankzij MD5 is de kans nu heel wat kleiner geworden
dat de hash per ongeluk juist zou zijn.

Zoals eerder vermeld is MD5 een standaard hashfunctie die beschikbaar is in elke cryptografische library.
MD5 wordt dan ook vaak online gebruikt om op effici&euml; de integriteit van downloads te checken:
je haalt iets binnen van 5GB, en door slechts een kleine 128 extra bits af te halen kan je checken
of de 40 miljard bits correct zijn aangekomen. De kans dat een foute bit niet gedetecteerd zou worden
is ontzettend klein: 1 kans op 340282366920938463463374607431768211456.

Reken de MD5 hash uit van de volgende reeks bytes (geschreven in hexadecimaal):

```
25b333eb12088ba67a9b
```

Schrijf het resultaat in het hexadecimaal.