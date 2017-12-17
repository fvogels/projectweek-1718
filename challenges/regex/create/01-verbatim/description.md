# Regular Expressions

Het herkennen van patronen in strings is een vaak terugkomend probleem. Enkele voorbeelden:

* Vormt deze string een geldige datum?
* Is dit een geldig e-mailadres?
* Voldoet deze string aan de syntaxregels?

Je kan natuurlijk voor elk van deze patronen apart code beginnen schrijven, maar dit
kan vrij complex worden. Daarom ontwikkelde men een gespecialiseerde minitaal, *regular expressions*,
die het beschrijven van stringpatronen moet vereenvoudigen. Deze minitaal vindt men overal terug:

* De meeste teksteditors ondersteunen regexes voor bv. zoekopdrachten.
* Java biedt de [Pattern](https://docs.oracle.com/javase/7/docs/api/java/util/regex/Pattern.html) klasse.
* JavaScript [ondersteunt ze rechtstreeks](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Guide/Regular_Expressions).
* Op de command line gebruikt men [grep](https://en.wikipedia.org/wiki/Grep) om gemakkelijk veel bestanden (bv. logbestanden van Apache) te doorzoeken.

Het loont dus om wat tijd te investeren in het ontdekken van regular expression. Er zijn talloze [online tutorials](http://codular.com/regex)
en [overzichten](http://www.rexegg.com/regex-quickstart.html) beschikbaar die je hierbij kunnen bijstaan.


## Opgave

Schrijf een regular expression die nagaat of een gegeven string de letter a bevat.

Om je regexes te kunnen checken, kun je gebruik maken van [online hulpmiddelen](https://regex101.com/).