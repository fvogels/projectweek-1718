mkdir -p resources

ruby generate.rb --input > resources/input.txt

for file in `ls *.tex`; do
    pdflatex $file;
    convert -density 300 `basename $file .tex`.pdf resources/`basename $file .tex`.png;
done
