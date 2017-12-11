mkdir -p resources
cp input.txt resources

for file in `ls *.tex`; do
    pdflatex $file;
    convert -density 300 `basename $file .tex`.pdf resources/`basename $file .tex`.png;
done
