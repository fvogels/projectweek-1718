# Repetition Codes

Door blokken bits telkens twee maal te herhalen kunnen we transmissiefouten detecteren.
Bij fouten moeten we echter vragen aan de verzender om bepaalde blokken terug te sturen.
Wat als we niet enkel fouten konden detecteren, maar ook *corrigeren*?

We kunnen blijven verder werken met het repetitieprincipe, maar we laten elk
blok bits 3 &times; doorsturen. Indien de 3 kopies dan niet overeenstemmen
over een bit, dan laten we de meerderheid winnen.

Stel dat de blokken telkens 5 bit lang zijn. We ontvangen

```
01101 01101 01111
```

Er bestaat onenigheid over de 4de bit: de eerste 2 blokken claimen dat dit 0 is,
terwijl het derde beweert dat dit een 1 moet zijn. Dit betekent dat

* de eerste 2 blokken toevallig dezelfde bit verkeerd hebben
* het 3de blok een fout bevat

Het 2de scenario is statistisch veel waarschijnlijker. We gaan er dus vanuit dat
de bits moeten zijn:

```
01101
```

Merk op dat er meerdere foute bits in eenzelfde blok kunnen voorkomen.
We kunnen dan het meerderheid-heeft-gelijk principe toepassen op elke bit afzonderlijk:

```
10000 00100 00001
```

wordt dan gecorrigeerd naar

```
000000
```

Dankzij deze aanpak is het niet meer nodig om de verzender te vragen om bits
opnieuw op te sturen, maar je transmissiesnelheid wordt wel 3 &times; kleiner.

Stel dat je de volgende bits ontvangt:

```
111100111011111110001100011000101111011110110000010000100001
```

Pas hierop het bovenstaande foutcorrectiealgoritme op, met blokgrootte 5 bits. Vul het resultaat in als een bitsequentie (bv. 11010110101).
