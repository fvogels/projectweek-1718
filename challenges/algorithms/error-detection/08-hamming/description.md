# Hamming

Stel dat iemand je de volgende tekst verstuurt:

```
Laten we afspreken bij de kotmadam om 19 uur.
```

Er treden echter transmissiefouten op en je ontvangt

```
Late; we afsprqken bij de kotmadam om 19 uuz.
```

Je kan gemakkelijk de originele boodschap reconstrueren.
De reden hiervoor is dat `Late;`, `afsprqken` en `uuz`
geen bestaande woorden zijn, en je dus beseft dat
deze verbeterd moeten worden. Je gaat er ook voor kiezen
om deze op de meest voor de hand liggende wijze de corrigeren.
Het is immers veel logischer dat `afsprqken` wordt verbeterd
naar `afspreken` dan naar `trombones`.

Eenzelfde woord kan meerdere foute letters bevatten:

```
DATUM      <-- bestaand woord
DATEM      <-- datum, met 1 fout
LATEM      <-- datum, met 2 fouten
LATER
```

In dit voorbeeld kan je `DATEM` nog gemakkelijk herkennen als
een foute `DATUM`, maar als er ook nog eens een tweede letter
verkeerd is wordt het lastiger: `LATEM` lijkt meer
op `LATER` dan op `DATUM`.

Het aantal verschillende tekens wordt de *Hammingafstand*
genoemd. Enkele voorbeelden:

```
DATUM - DATEM    --> Hammingafstand 1
DATUM - LATEM    --> Hammingafstand 2
LATER - LATEM    --> Hammingafstand 1
```

Voor elk ontvangen woord zal je dus zoeken naar het "dichtstbijzijnde" geldige woord.
Het "foutcorrectiealgoritme" ziet er dus als volgt uit:

```
Voor elk woord X in de ontvangen zin
  Zoek naar bestaand woord Y waarvoor Hamming(X, Y) minimaal is
  Y vervangt X in de zin
```

Dit algoritme werkt ook voor geldige woorden: indien je
`kotmadam` ontvangt, dan is `kotmadam` het dichtstbijzijnde
bestaande woord: `Hamming(kotmadam, kotmadam)` is immers 0.


Stel nu echter dat je onderstaande boodschap ontvangt:

```
Laten we afspreken bij de kotmadam om 18 uur.
```

Hoewel 18 niet het juiste uur is, is het wel een geldig uur.
18 zou dus "gecorrigeerd" worden naar 18. Er is geen enkele
reden om te denken dat 19 een betere interpretatie zou zijn.


Laten we dit nu allemaal vertalen naar bits.
Beschouw de volgende transmissie:

```
10011101    <-- verzonden
11011101    <-- ontvangen
```

Met andere woorden, de 2de bit is fout aangekomen.
We zitten echter met een serieus probleem:
`11011101` is een geldige binaire code.
We kunnen onmogelijk detecteren dat er een fout is opgetreden,
en dus zeker niet de fout corrigeren.

In de binaire wereld is het probleem dat *elke*
combinatie van `1`'en en `0`'en geldig is.
We gaan dus, ongeacht welke bits we ontvangen,
nooit een reden hebben om te denken dat er iets fout gelopen is.
Gebruik maken van de Hammingafstand lijkt dus volstrekt nutteloos.

Er is echter wel een oplossing: wat indien we
zeggen dat niet alle binaire codes geldig zijn?
Standaard worden de volgende binaire voorstellingen gehanteerd voor waarden:

```
0   ->   00000000
1   ->   00000001
2   ->   00000010
3   ->   00000011
4   ->   00000100
5   ->   00000101
...
```

Als we een andere vertaling van getal naar binair hanteren,
kunnen we ervoor kiezen dat 2 binaire codes minstens 2 bits van elkaar verschillen i.p.v. slechts 1.
Laten we beginnen met 0 te associ&euml;ren met `00000000` zoals gebruikelijk.
Alle codes die hier slechts 1 bit verschillen wensen we nu te schrappen.
M.a.w. we mogen geen gebruik maken van `00000001`, `00000010`, `00000100`, etc.

We willen nu een code toekennen aan de waarde `1`. We kiezen bijvoorbeeld
`00000011`. Alle codes die hier slechts 1 bit van verschillen moeten we weeral schrappen:
`10000011`, `01000011`, `00100011`, etc. smijten we weg.

We kunnen ze verder codes blijven toekennen, met als regel dat de afstand tussen 2 gebruikte
codes minimaal 2 bits van elkaar verschillen. Als we te maken hebben met de volgende situatie:

```
00000000    <-- verzonden
00000010    <-- ontvangen
```

We kunnen hier detecteren dat er een fout is opgetreden: we hebben immers `00010000` nooit geassocieerd
met een getal. We kunnen echter geen correctie uitvoeren:

```
Hamming(00000000, 00000010) = 1
Hamming(00000011, 00000010) = 1
```

De codes voor `0` (`00000000`) en `1` (`00000011`) zijn even ver verwijderd. Je weet dus niet in welke
richting je moet verbeteren.

Om toch fouten te kunnen *corrigeren*, moeten we de afstand tussen geldige codes nog meer verhogen.
Stel dat we ervoor zorgen dat de Hammingafstand tussen twee geldige codes minimaal 3 moet zijn, bijvoorbeeld:

```
0  ->  00000000
1  ->  00000111
2  ->  00011100
3  ->  01110000
4  ->  11000001
...
```

Nemen we dan de volgende transmissie:

```
00011100   <-- verzonden
00010100   <-- ontvangen
```

We herkennen `00010100` als een ongeldige code. Er is slechts &eacute;&eacute;n
dichtstbijzijnde geldige code, nl. `00011100`. We kunnen dus `00010100` corrigeren naar `00011100`.


TODO

Hamming codes worden veelvuldig gebruikt in de praktijk:

* CD's/DVD's
* Mobiele communicatie
* Modems