# Keypad

![Key pad](keypad.png)

Letters worden cyclisch afgegaan worden indien men "te vaak" op dezelfde toets drukt. Bijvoorbeeld:

* `2` geeft a
* `22` geeft b
* `222` geeft c
* `2222` geeft weer a

Dit geldt voor deze opgave ook voor de spatie: `000` moet ge&iuml;nterpreteerd worden als een enkele spatie.

Zet [deze toetsaanslagen](input.txt) om naar tekst. Groepjes cijfers die een letter voorstellen zijn **niet** telkens gescheiden door een spatie. Enkel indien
men letters moet invoeren die op dezelfde toets staan, zullen de cijfers d.m.v. een spatie gescheiden zijn. Bijvoorbeeld, `adg` wordt voorgesteld door
`234`, maar `abc` door `2 22 222`.
