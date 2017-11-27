mkdir -p resources
pdflatex transformation.tex
convert -density 300 transformation.pdf resources/transformation.png
