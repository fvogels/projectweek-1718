# Hamming rotatie

## Hammingafstand

De *Hammingafstand* tussen 2 binaire codes is gelijk aan het aantal bits waarin ze verschillen. Bijvoorbeeld,

$$
\begin{array}{cccccccc}
  1 & 1 & \mathbf{0} & 1 & 1 & 0 & \mathbf{1} & 0 \\\\
  1 & 1 & \mathbf{1} & 1 & 1 & 0 & \mathbf{0} & 0
\end{array}
$$

Deze twee codes verschillen in 2 bits, dus de Hammingafstand tussen beide is gelijk aan 2.

## Rotatie

Beschouw de binaire code `10110100`. We kunnen deze bits &eacute;&eacute;n positie naar links *roteren*
door alle bits een positie naar links te verschuiven behalve de meest linkse bit: deze wordt verplaatst naar helemaal rechts.

$$
\begin{array}{ccccccccc}
  \textbf{Rotatie} \\\\
  \textbf{0} & 1 & 0 & 1 & 1 & 0 & 1 & 0 & 0 \\\\
  \textbf{1} & 0 & 1 & 1 & 0 & 1 & 0 & 0 & 1 \\\\
  \textbf{2} & 1 & 1 & 0 & 1 & 0 & 0 & 1 & 0 \\\\
  \textbf{3} & 1 & 0 & 1 & 0 & 0 & 1 & 0 & 1 \\\\
  \textbf{4} & 0 & 1 & 0 & 0 & 1 & 0 & 1 & 1 \\\\
  \textbf{5} & 1 & 0 & 0 & 1 & 0 & 1 & 1 & 0 \\\\
  \textbf{6} & 0 & 0 & 1 & 0 & 1 & 1 & 0 & 1 \\\\
  \textbf{7} & 0 & 1 & 0 & 1 & 1 & 0 & 1 & 0 \\\\
  \textbf{8} & 1 & 0 & 1 & 1 & 0 & 1 & 0 & 0 \\\\
\end{array}
$$

Zoals je ziet is de rotatie met 8 stappen naar links een nuloperatie: we komen opnieuw de originele binaire code uit.
Dit ligt uiteraard aan het feit dat de binaire code 8 bits telt.

## Hammingafstand tussen rotaties

Beschouw rotatie 1 en rotatie 4:

$$
\begin{array}{ccccccccc}
  \textbf{Rotatie} \\\\
  \textbf{1} & \textbf{0} & 1 & \textbf{1} & 0 & 1 & 0 & \textbf{0} & 1 \\\\
  \textbf{4} & \textbf{0} & 1 & \textbf{0} & 0 & 1 & 0 & \textbf{1} & 1 \\\\
\end{array}
$$

De Hammingafstand tussen deze twee rotaties is 4. We kunnen zo alle paren rotaties afgaan op zoek naar de meest "uiteenliggende".
In ons geval is de grootst mogelijke Hammingafstand 8 dat je o.a. kan vinden tussen rotaties 2 en 6.

## Opgave

We nemen het getal `2017201720172017`. Zet dit om naar binair en zoek naar de grootste Hammingafstand tussen 2 rotaties.
