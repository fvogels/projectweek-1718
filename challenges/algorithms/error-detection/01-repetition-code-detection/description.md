# Repetition Codes

Wanneer data moet verzonden worden kan het altijd gebeuren dat er transmissiefouten optreden. Het is echter
meestal van groot belang dat elke bit correct aankomt:

* Data is meestal gecomprimeerd. Indien er dan 1 bit fout is, zullen meestal alle daarop volgende bits ook fout ontvangen worden.
* Code is tevens zeer fragiel: verander een bit en je verandert het gedrag van het programma. Jullie zullen wel al ondervonden hebben dat een enkel teken het verschil kan maken tussen werkende en falende tests.

Gebruik maken van *repetition codes* is een eenvoudige (maar weliswaar zeer oneffici&euml;nte) manier om transmissiefouten te kunnen detecteren en corrigeren.
Het principe is als volgt: stel dat je 20 bits wil doorsturen:

```
10111001010110101010
```

Je verdeelt deze blokken in 4 blokken van 5 bits:
 
```
10111
00101
01101
01010
```

(We schrijven de bits op aparte regels voor de duidelijkheid, maar voor een computer zijn dit 20 op elkaar volgende bits.)
Elk blok stuur je twee maal na elkaar door:

```
10111
10111

00101
00101

01101
01101

01010
01010
```

Als ontvanger verifieer je dat je elk blok telkens 2 maal ontvangt. Als 2 blokken niet overeenkomen, weet je dat er een transmissiefout is opgetreden tijdens het verzenden van dat blok.
Stel dat je de volgende bits ontvangt:

```
10111
10111

00101
10101

01101
01101

01110
01010
```

Het 2de en 4de blok bevatten dus een fout. Je kan hier echter onmogelijk afleiden welke bits correct zijn: moet het tweede blok `00101` of `10101` zijn? Is het vierde blok `01110` of `01010`?
Een transmissiefout kan immers zowel in de eerste als tweede kopie voorkomen. Er is dus sprake van *foutdetectie*, maar niet van *foutcorrectie*.
Als je een fout detecteert, zit er niets anders op dan om de verzender te vragen om blokken 2 en 4 opnieuw te versturen.

Er zijn echter heel wat nadelen verbonden met deze aanpak:

* Elke bit moet telkens tweemaal verstuurd worden. Je transmissiesnelheid wordt meteen gehalveerd.
* Telkens er fouten zijn moet er weer data heen en weer verzonden worden, waardoor je nog meer bandbreedte moet inboeten.
* Als de ontvanger de zender vraagt om bits opnieuw te verzenden, is dit verzoek weer onderhevig aan transmissiefouten. Hierdoor kan de verzender de verkeerde blokken doorsturen. Om dit te vermijden ga je dan hetzelfde foutdetectieprotocol moeten toepassen; zo blijven we bezig en sturen we [verzoeken om verzoeken te verzoeken](https://www.youtube.com/watch?v=n9o1E222iFQ)&hellip; of zoiets toch.

Laten we deze problemen momenteel negeren en toch gebruik maken van repetition codes. Stel dat je de volgende bits ontvangt

```
11000110000100001000111101111010101101001011110110
```

Welke blokken moeten herzonden worden? Geef je antwoord in als een lijst indices (bv. 5, 11, 18). Het eerste blok heeft index 0.
