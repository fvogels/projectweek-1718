# Regular Expressions

Schrijf een regular expression die nagaat of een gegeven string bestaat uit door komma gescheiden getallen.

Voorbeelden van geldige strings zijn
* `""`: de lege string wordt beschouwd als geldig.
* `"456"`: strings bestaande uit een enkel getal is geldig.
* `"1,2,3"` 
* `"1, 2, 3"`: rond de komma's mag er whitespace staan

Ongeldige strings:
* `"a,b,c"`: enkel getallen zijn toegelaten
* `",1"`
* `"1,"`
* `"1,,,2"`