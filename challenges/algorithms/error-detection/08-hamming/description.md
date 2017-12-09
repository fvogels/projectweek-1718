# Hammingcodes

Hammingcodes vormen een robuuste aanpak om fouten te detecteren
en te corrigeren. We worden veelvuldig gebruikt, o.a.:

* CD's/DVD's
* Mobiele communicatie
* Modems

## Voorbeeld met tekst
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

$$
\begin{array}{cl}
  \texttt{DATUM} & \textrm{bestaand woord "datum"} \\\\
  \texttt{DATEM} & \textrm{"datum" met 1 fout} \\\\
  \texttt{LATEM} & \textrm{"datum" met 2 fouten} \\\\
  \texttt{LATER} & \textrm{"datum" met 3 fouten}
\end{array}
$$

In dit voorbeeld kan je `DATEM` nog gemakkelijk herkennen als
een foute `DATUM`, maar als er ook nog eens een tweede letter
verkeerd is wordt het lastiger: `LATEM` lijkt meer
op een ander bestaand woord (`LATER`) dan op `DATUM`.

Het aantal verschillende tekens tussen 2 woorden wordt de *Hammingafstand tussen de 2 woorden*
genoemd. Enkele voorbeelden:

$$
\begin{array}{ccc}
  \textbf{Woord 1} & \textbf{Woord 2} & \textbf{Hammingafstand} \\\\
  \hline
  \texttt{DATUM} & \texttt{DATEM} & 1 \\\\
  \texttt{DATUM} & \texttt{LATEM} & 2 \\\\
  \texttt{DATUM} & \texttt{LATER} & 3 \\\\
  \texttt{LATER} & \texttt{LATEM} & 1 \\\\
\end{array}
$$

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


## Bits

Laten we dit nu allemaal vertalen naar bits.
Beschouw de volgende transmissie:

```
10011101    <-- verzonden
11011101    <-- ontvangen
```

De 2de bit is fout aangekomen.
We zitten echter met een probleem:
`11011101` is een geldige binaire code,
waardoor we onmogelijk kunnen detecteren dat er
een fout is opgetreden.

In de binaire wereld is *elke*
combinatie van `1`'en en `0`'en geldig.
We gaan dus, ongeacht welke bits we ontvangen,
nooit een reden hebben om te denken dat er iets fout gelopen is.
Gebruik maken van de Hammingafstand lijkt dus volstrekt nutteloos.

Er is echter wel een oplossing: wat indien we
zeggen dat niet alle binaire codes geldig zijn?
Laten we, om het overzichtelijk te houden, werken met codes van 4 bits lang.
Dit laat ons toe om waarden van 0 t.e.m. 15 voor te stellen:

$$
  \begin{array}{cc}
    \textbf{Getal} &amp; \textbf{Binaire Code} \\\\
    \hline
    0 &amp; 0000 \\\\
    1 &amp; 0001 \\\\
    2 &amp; 0010 \\\\
    3 &amp; 0011 \\\\
    ... \\\\
    15 &amp; 1111 \\\\
    \hline
  \end{array}
$$

Als we echter een andere encodering gebruiken, waarbij de gebruikte binaire codes
altijd minstens 3 bits van elkaar verschillen. Bijvoorbeeld,

$$
\begin{array}{ccc}
  \textbf{Waarde} & \textbf{Origineel} & \textbf{Hammingcode} \\\\
  \hline
  0  &amp;  0000  &amp;  0000000 \\\\
  1  &amp;  0001  &amp;  1101001 \\\\
  2  &amp;  0010  &amp;  0101010 \\\\
  3  &amp;  0011  &amp;  1000011 \\\\
  4  &amp;  0100  &amp;  1001100 \\\\
  5  &amp;  0101  &amp;  0100101 \\\\
  6  &amp;  0110  &amp;  1100110 \\\\
  7  &amp;  0111  &amp;  0001111 \\\\
  8  &amp;  1000  &amp;  1110000 \\\\
  9  &amp;  1001  &amp;  0011001 \\\\
  10 &amp;  1010  &amp;  1011010 \\\\
  11 &amp;  1011  &amp;  0110011 \\\\
  12 &amp;  1100  &amp;  0111100 \\\\
  13 &amp;  1101  &amp;  1010101 \\\\
  14 &amp;  1110  &amp;  0010110 \\\\
  15 &amp;  1111  &amp;  1111111 \\\\
  \hline
\end{array}
$$

De derde kolom bevat nieuwe binaire codes. Deze gebruiken telkens 7 bits i.p.v. 4.
Enkel bovenstaande codes worden gebruikt: `0000001` beschouwen we bijvoorbeeld als ongeldig.
Als je 2 willekeurige Hammingcodes vergelijkt, zal je merken
dat de Hammingafstand altijd minstens 3 is.

Als we een 3 willen verzenden, moet we de bits `1000011` sturen.
Stel dat er een bit fout aankomt en we ontvangen `1010011`. We zoeken naar
een geldige binaire code die het minst afwijkt van deze ontvangen bits.


\begin{array}{ccc}
  \textbf{Waarde} & \textbf{Hammingcode} & \textbf{Hammingafstand} \\\\
  \hline
  0  &amp; 0000000 &amp; 4 \\\\
  1  &amp; 1101001 &amp; 4 \\\\
  2  &amp; 0101010 &amp; 5 \\\\
  3  &amp; 1000011 &amp; 1 \\\\
  4  &amp; 1001100 &amp; 5 \\\\
  5  &amp; 0100101 &amp; 5 \\\\
  6  &amp; 1100110 &amp; 4 \\\\
  7  &amp; 0001111 &amp; 4 \\\\
  8  &amp; 1110000 &amp; 3 \\\\
  9  &amp; 0011001 &amp; 3 \\\\
  10 &amp; 1011010 &amp; 2 \\\\
  11 &amp; 0110011 &amp; 2 \\\\
  12 &amp; 0111100 &amp; 6 \\\\
  13 &amp; 1010101 &amp; 2 \\\\
  14 &amp; 0010110 &amp; 3 \\\\
  15 &amp; 1111111 &amp; 3 \\\\
  \hline
\end{array}

`1000011` is de code die het minst verschilt van de ontvangen code `1010011`.
Dit is inderdaad ook de code die oorspronkelijk verzonden werd.


## Opgave

We maken gebruik van onderstaande codes.

$$
\begin{array}{ccc}
  \textbf{Waarde} & \textbf{Origineel} & \textbf{Hammingcode} \\\\
  \hline
  0  &amp;  0000  &amp;  0000000 \\\\
  1  &amp;  0001  &amp;  1101001 \\\\
  2  &amp;  0010  &amp;  0101010 \\\\
  3  &amp;  0011  &amp;  1000011 \\\\
  4  &amp;  0100  &amp;  1001100 \\\\
  5  &amp;  0101  &amp;  0100101 \\\\
  6  &amp;  0110  &amp;  1100110 \\\\
  7  &amp;  0111  &amp;  0001111 \\\\
  8  &amp;  1000  &amp;  1110000 \\\\
  9  &amp;  1001  &amp;  0011001 \\\\
  10 &amp;  1010  &amp;  1011010 \\\\
  11 &amp;  1011  &amp;  0110011 \\\\
  12 &amp;  1100  &amp;  0111100 \\\\
  13 &amp;  1101  &amp;  1010101 \\\\
  14 &amp;  1110  &amp;  0010110 \\\\
  15 &amp;  1111  &amp;  1111111 \\\\
  \hline
\end{array}
$$

Je ontvangt de bits

```
00100000100110
```

Welke waren de oorspronkelijke waardes die verzonden werden? Voer je antwoord
in als een lijst getallen gescheiden door komma's (bv. `5, 7, 1, 3, 5, 15`.)
