# Fitbit

We zeggen dat een *getal in een ander past* indien
ze in hun binaire notatie geen `1`-bits op dezelfde plaats hebben.
Bijvoorbeeld, 6 en 8 passen in elkaar.

$$
\begin{array}{cccc}
  0 & 1 & 1 & 0 \\\\
  1 & 0 & 0 & 0
\end{array}
$$

5 en 9 passen echter niet in elkaar, omwille van de least significant bit.

$$
\begin{array}{cccc}
  0 & 1 & 0 & \textbf{1} \\\\
  1 & 0 & 0 & \textbf{1}
\end{array}
$$

Als we zoeken naar alle koppels getallen $(a, b)$ met $0 \leq a \leq b \leq 4$ die in elkaar passen,
dan krijgen we:

$$
\begin{array}{cc}
  0 & 1 \\\\
  0 & 2 \\\\
  0 & 3 \\\\
  0 & 4 \\\\
  1 & 2 \\\\
  1 & 4 \\\\
  2 & 4 \\\\
  3 & 4 \\\\
\end{array}
$$

Er zijn hier dus 8 koppels in elkaar passende getallen. Hoeveel koppels kan je vinden
met $0 \leq a \leq b \leq 100000$?
