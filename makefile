build:
	lualatex mémoire.tex

ref:
	make build
	make build

bib:
	biber mémoire

index:
	makeindex mémoire

all:
	make build
	make index
	make bib
	make ref

clean:
	@rm -f *.{aux,log,out,toc}
	@rm -f *.{bcf,glo,acn,glsdefs,ist,run.xml,bbl,blg,acr,alg,glg,gls}
	@rm -f *.{idx,ilg,ind}
