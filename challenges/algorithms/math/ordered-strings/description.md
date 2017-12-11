# Hoeveel geordende strings?

Beschouw een reeks van 10 tekens (string van 10 karakters) bestaande uit de getallen 0 tot en met 9. Elk cijfer komt juist 1 keer voor.

Deze string heeft bovendien een speciale eigenschap. Elk cijfer (behalve het meest linkse) heeft aan de linkerkant van dit cijfer ergens een cijfer dat maar 1 verwijderd is van dit cijfer (buren).

Met "1 verwijderd" bedoelen we bvb. als het cijfer een 6 is, ofwel de 5 of de 7. Het getal 9 heeft alleen 8 als buur en 0 heeft alleen 1 als buur.

Een voorbeeld van een string die aan de voorwaarden voldoet: 3452671089. Elk getal (behalve de linkse 3) heeft een buur links ervan. Neem bvb. de 8. Als je drie plaatsen naar links gaat, zie  je de buur 7 staan. 
 
Een andere geldige string is 0123456789, die deze regel opnieuw volgt. 

Een voorbeeld van een ongeldige reeks is 1023457689. Bekijk bvb. het getal 7. De buren hiervan zijn 6 en 8. Geen van beide getallen staat echter links van 7. Deze string van cijfers voldoet dus niet aan de voorwaarde.

Hoeveel strings van 10 tekens zijn er die aan de beschreven criteria voldoen?
