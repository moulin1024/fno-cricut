TEX = main
PDFLATEX = pdflatex -interaction=nonstopmode -halt-on-error
BIBTEX = bibtex

.PHONY: all clean sync-figs pages

all: $(TEX).pdf

$(TEX).pdf: $(TEX).tex references.bib sections/*.tex figures/*.pdf
	$(PDFLATEX) $(TEX)
	$(BIBTEX) $(TEX)
	$(PDFLATEX) $(TEX)
	$(PDFLATEX) $(TEX)

sync-figs:
	mkdir -p figures
	cp ../experiments/figures/fig2_embeddings_potentials.pdf figures/
	cp ../experiments/figures/fig3_scaling_diagnostics.pdf figures/

pages: $(TEX).pdf
	mkdir -p build_preview
	gs -dNOPAUSE -dBATCH -sDEVICE=png16m -r150 -sOutputFile=build_preview/page_%02d.png $(TEX).pdf

clean:
	rm -f $(TEX).aux $(TEX).bbl $(TEX).blg $(TEX).log $(TEX).out $(TEX).toc $(TEX).lof $(TEX).lot $(TEX).fls $(TEX).fdb_latexmk $(TEX).synctex.gz
	rm -rf build_preview
