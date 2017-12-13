# Multiplication

Tegenwoordig bieden processoren een groot aantal instructies. Vaak zijn deze nieuwe instructies gespecialiseerd
in het uitvoeren van meerdere berekeningen in &eacute;&eacute;n enkele stap. Bijvoorbeeld, matrixvermenigvuldiging (belangrijk voor 3D berekeningen)
bestaat uit relatief veel optellingen en vermenigvuldigingen, maar als de processor hier een enkele instructie `MATRIXMUL` voor zou bieden,
kunnen al deze operaties tezamen worden uitgevoerd, met snelheidswinst als gevolg.

Er waren vroeger echter processoren die niet eens konden vermenigvuldigen, maar enkel een optelinstructie aanboden.
Om twee getallen te vermenigvuldigen moesten we dus een lusje maken dat herhaaldelijk optelt.
Om 3 &times; 7 uit te rekenen moest dus 3+3+3+3+3+3+3 uitgerekend worden. Een `mul`-functie zou er dan als volgt uitzien in JavaScript:
```
function sum(a, b)
{
    let result = 0;

    for ( let i = 0; i != a; ++i )
    {
        result += b;
    }

    return result;
}
```

Het kan uiteraard ook veel effici&euml;nter door gewoon 7+7+7 uit te rekenen. Deze optimisatie kunnen we invoeren als volgt:
```
function sum(a, b)
{
    let smallest = Math.min(a, b);
    let largest = Math.max(a, b);
    let result = 0;

    for ( let i = 0; i != smallest; ++i )
    {
        result += largest;
    }

    return result;
}
```

We kunnen ons dan afvragen wat de optimale manier is om getallen te vermenigvuldigen, meer bepaald,
hoe gebruik we een minimaal aantal optellingen.
Bijvoorbeeld, als we 100 &times; 8 willen uitrekenen, kunnen we het slimmer aanpakken dan 100 + 100 + 100 + 100 + 100 + 100 + 100 + 100:

* 100 + 100 = 200
* 200 + 200 = 400
* 400 + 400 = 800

Er zijn dus slechts 3 optellingen nodig om te vermenigvuldigen met 8. Reken nu uit hoeveel optellingen er minimaal nodig zijn
om 19 &times; 20 uit te rekenen.

*Je mag voor deze opgave slechts &eacute;&eacute;n keer een antwoord inzenden.*