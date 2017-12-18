# Matching words

In deze vraag zoek je hoeveel van deze [woordparen](http://u0012047.webontwerp.ucll.be/project1/jannick/woorden.txt) 'matchen'.

Om te weten te komen of 2 woorden matchen moet je met elk woord enkele bewerkingen doen.

Eerst moet je van elk woord elke letter omzetten naar een cijfer (a wordt 1, b wordt 2, enz.). Dan maak je per woord het product van deze cijfers. Dit getal deel je door 47 en je houdt de rest bij. Je doet dezelfde bewerking daarna ook met het ander woord en vergelijkt de 2 resten. Indien deze resten gelijk zijn matchen de 2 woorden.

Vb1. de woorden 'bal' en 'feest' :
* bal = 2&times;1&times;12= 24 &rarr; 24/47 heeft rest 24
* feest=6&times;5&times;5&times;19&times;20=57 000 &rarr; 57 000/47 heeft rest 36
* geen match

Vb2. de woorden 'veel'  en  'visjes':
* veel = 22 &times; 5 &times; 5 &times; 12=6600 &rarr; 6600/47 heeft rest 20
* visjes = 22&times;9&times;19&times;10&times;5&times;19=3 573 900 &rarr; 3 573 900/47 heeft rest 20
* wel een match

Het resultaat is het aantal paren die matchen.
