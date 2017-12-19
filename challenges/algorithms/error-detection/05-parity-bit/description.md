# Parity Bit

Alle data twee maal doorsturen laat ons toe om foute bits te detecteren.
Het nadeel van deze aanpak is dat we heel wat bandbreedte moeten inboeten:
onze transmissiesnelheid halveert.

Dat we bandbreedte moeten opgeven iets onvermijdelijk: we kunnen niet
zomaar verwachten dat gratis en voor niks transmissiefouten kunnen
verhelpen. Maar is het echt nodig om zoveel te moeten inboeten?

Als we ervan uitgaan dat transmissiefouten min of meer gelijkmatig verspreid zijn over
alle bits en dus niet in groepjes voorkomen, dan kunnen we hiervan gebruik
maken om het aantal extra nodige foutdetectiebits drastisch te verlagen.
We gaan als volgt we werk:

* We groeperen onze bits weeral in blokken. 
* Per blok tellen we het aantal 1-bits.
* Na de transmissie van elk blok sturen we een parity bit. Deze bit is 0 indien het blok een *even* aantal bits bevatte, anders 1.

Bijvoorbeeld, stel dat een blok de volgende bits bevat:

```
11001
```

Dit blok bevat drie 1'tjes, m.a.w. een oneven aantal. Na dit blok verzonden werd, moet er dus een extra 1 worden meegestuurd.
Toegepast op meerdere blokken geeft dit:

```
11001 1     <-- blok bevat oneven aantal 1-bits
01100 0     <-- blok bevat even aantal 1-bits
11111 1
00000 0
01010 0
```

Bij het ontvangen kunnen we deze extra bit gebruiken om te inhoud van het blok te controleren.
Het voordeel van deze aanpak is dat er veel minder bits verloren gaan aan foutdetectie:
indien elk blok 5 bits telt, groeit het aantal bits slechts met 20% i.p.v. 100%.
We kunnen ervoor kiezen om de blokken groter te maken, bv. 10 bits + 1 parity bit, wat betekent
dat we slechts 10% extra bits moeten versturen om fouten te kunnen detecteren.

Hoewel het gebruik van grote blokken ervoor zorgt dat we minder bits moeten verliezen
aan foutdetectie, verhoogt het echter ook de kans dat er binnen een enkel blok *twee* fouten voorkomen.
In zulke gevallen zullen we de fout niet opmerken:

```
100101 1    <-- de bits die verstuurd worden
001101 1    <-- eerste en derde bit worden fout ontvangen
```

De ontvanger telt het aantal 1'tjes in het ontvangen blok: het zijn er 3. De ontvanger
verwacht bijgevolg dat er parity bit 1 is, en dat is dan ook het geval. De ontvanger
gelooft hierdoor onterecht dat de bits juist zijn aangekomen.

Parity bits laten ons toe om een evenwicht te zoeken in enerzijds transmissiesnelheid
(grote blokken zijn beter) en anderzijds risico op fouten die door de mazen van het
net glippen (kleine blokken zijn beter.) Bij betrouwbare communicatiekanalen
kunnen we er dus voor kiezen om grote blokken door te sturen. Indien we robuuste
foutdetectie verkiezen, kunnen we kiezen voor blokgrootte 1, wat even betrouwbaar is
als de repetition codes. Het gebruik van parity bits om fouten te detecteren
is dus in zijn geheel beter dan repetition codes dankzij het feit dat het ons
toelaat te *kiezen* tussen snelheid en betrouwbaarheid.

Stel dat de blokgrootte 5 is en dat je onderstaande bits ontvangt. Van welke
blokken weet je dan zeker dat ze een foutieve bit bevatten?

```
011110000110000100010100
```

Als antwoord moet je de verzonden bits (m.a.w. de juiste bits) ingeven zonder parity bits.
Bits die mogelijk fout zijn geef je aan met een `?`. Bijvoorbeeld, je ontvangt

```
100001100111000000011100
```

We groeperen de bits in blokken:

```
10111 0     <-- alles ok
00110 0     <-- alles ok
10001 1     <-- fout gedetecteerd!
```

Als antwoord moet je dan geven

```
1011100110?????
```
