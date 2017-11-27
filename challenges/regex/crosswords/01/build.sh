mkdir -p resources
pdflatex crosswords.tex
convert -density 300 crosswords.pdf resources/crosswords.png
