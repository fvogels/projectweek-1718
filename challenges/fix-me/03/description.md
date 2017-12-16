# Fix me

[Deze JavaScript-code](app.js) bevat een bug. De intentie is om in een array de langste deelrij te vinden
die als som 0 heeft. Bv. `[4, -4, 3, 2, -5]`. De deelrij `[4, -4]` heeft som `0`, maar
ook `[3, 2, -5]`. Deze laatste wordt verkozen omwille van de lengte. De langst mogelijke zero-sum deelrij
is `[4, -4, 3, 2, -5]`.

`generateResult` is gegarandeerd correct. Deze functie geeft het in te voeren resultaat terug,
maar gaat er wel van uit dat de twee voorgaande functies `findLongestZeroSumPrefix` en `findLongestZeroSumSublist`
correct geschreven zijn. Je zal dus eerst de code moeten corrigeren voordat je het
resultaatn van `generateResult` kan vertrouwen.

We raden je aan om de code te copy-pasten naar een browser-console en beiden functies
`findLongestZeroSumPrefix` en `findLongestZeroSumSublist`
manueel te testen. Gebruik maken van de debugger kan je hierbij enorm helpen.
