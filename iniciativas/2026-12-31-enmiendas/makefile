all: enmiendas.pdf enmiendas.md

enmiendas.pdf: enmiendas.tex
	pdflatex enmiendas.tex

enmiendas.md: enmiendas.tex
	pandoc enmiendas.tex -t gfm --wrap=preserve -o enmiendas.md
