# Makefile for UESTC Academic Graduate Thesis Forms (Linux / macOS)

LATEXMK := latexmk
TARGETS := proposal midterm predefense

.PHONY: all $(TARGETS) clean distclean

all: $(TARGETS)

proposal:
	$(LATEXMK) proposal.tex

midterm:
	$(LATEXMK) midterm.tex

predefense:
	$(LATEXMK) predefense.tex

clean:
	$(LATEXMK) -c proposal.tex midterm.tex predefense.tex

distclean:
	$(LATEXMK) -C proposal.tex midterm.tex predefense.tex
