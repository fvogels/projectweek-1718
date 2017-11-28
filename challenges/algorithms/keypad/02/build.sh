FILENAME=keypad
mkdir -p resources
pdflatex $FILENAME.tex
convert -density 300 $FILENAME.pdf resources/$FILENAME.png
cp input.txt resources
