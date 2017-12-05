# Regular Expressions

Schrijf een regular expression die nagaat of een gegeven string een geldige datum is.

* Een geldige datum bestaat uit drie getallen, gescheiden door een slash (`/`).
* De eerste twee getallen stellen de dag en maand voor en moeten bestaan
  uit exact twee cijfers.
* Het derde getal stelt het jaartal voor en moet bestaan uit 4 cijfers.
* De string mag uitsluitend de datum bevatten.
* De regex mag willekeurige getalwaarden toelaten. M.a.w. je hoeft niet af te dwingen dat de maand een getal tussen 1 en 12 is, noch moet je nakijken dat het aantal dagen geldig is. Zulke checks worden nooit via regexes uitgevoerd, maar in "gewone" code.
