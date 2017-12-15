# Fix me

[Deze Java-code](App.java) bevat een bug. Negeer de `main`-methode:
deze dient er enkel voor om een resultaat te genereren dat je hier moet invullen.

De fout zit in de `middle` methode. De intentie van deze methode
is om "het middelste getal" te vinden. Indien dit een kommagetal is,
moet het naar onder afgerond worden. Gewenste resultaten zijn bijvoorbeeld:

* `middle(1, 3)`  moet `2` teruggeven.
* `middle(1, 5)`  moet `3` teruggeven.
* `middle(10, 12)`  moet `11` teruggeven.
* `middle(10, 15)`  moet `12` teruggeven. Merk op dat het normaal is dat dit niet `12.5` is.

De fout ligt dus niet bij het feit dat er `int`s gebruikt worden i.p.v. `double`s: dit is
gewenst gedrag.

Corrigeer de `middle` functie. Compileer en voer het programma uit.
