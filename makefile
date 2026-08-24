all: estatutos-es.pdf estatutos-fr.pdf estatutos-pt.pdf estatutos-en.pdf

estatutos-es.pdf:
	sed -i 's/\\pttrue/\\estrue/g' estatutos.tex
	sed -i 's/\\frtrue/\\estrue/g' estatutos.tex
	sed -i 's/\\entrue/\\estrue/g' estatutos.tex
	rm -f estatutos.aux
	pdflatex estatutos.tex
	mv estatutos.pdf estatutos-es.pdf

estatutos-fr.pdf:
	sed -i 's/\\estrue/\\frtrue/g' estatutos.tex
	rm -f estatutos.aux
	pdflatex estatutos.tex
	mv estatutos.pdf estatutos-fr.pdf

estatutos-pt.pdf:
	sed -i 's/\\frtrue/\\pttrue/g' estatutos.tex
	rm -f estatutos.aux
	pdflatex estatutos.tex
	mv estatutos.pdf estatutos-pt.pdf

estatutos-en.pdf:
	sed -i 's/\\pttrue/\\entrue/g' estatutos.tex
	rm -f estatutos.aux
	pdflatex estatutos.tex
	mv estatutos.pdf estatutos-en.pdf
