FILE=keypad
pdflatex $FILE.tex
convert -density 300 $FILE.pdf $FILE.png