.PHONY: examples resume.pdf cv.pdf coverletter.pdf clean

LATEXMK = latexmk
LATEXMK_FLAGS = -xelatex -interaction=nonstopmode -halt-on-error -outdir=$(EXAMPLES_DIR)
RESUME_LATEXMK_FLAGS = -gg $(LATEXMK_FLAGS)
EXAMPLES_DIR = examples
RESUME_DIR = examples/resume
CV_DIR = examples/cv
RESUME_SRCS = $(shell find $(RESUME_DIR) -name '*.tex')
CV_SRCS = $(shell find $(CV_DIR) -name '*.tex')
RESUME_BIBS = $(shell find $(RESUME_DIR) -name '*.bib')

examples: $(foreach x, coverletter cv resume, $(EXAMPLES_DIR)/$x.pdf)

resume.pdf: $(EXAMPLES_DIR)/resume.pdf

cv.pdf: $(EXAMPLES_DIR)/cv.pdf

coverletter.pdf: $(EXAMPLES_DIR)/coverletter.pdf

$(EXAMPLES_DIR)/resume.pdf: $(EXAMPLES_DIR)/resume.tex $(RESUME_SRCS) $(RESUME_BIBS)
	$(LATEXMK) $(RESUME_LATEXMK_FLAGS) $<

$(EXAMPLES_DIR)/cv.pdf: $(EXAMPLES_DIR)/cv.tex $(CV_SRCS)
	$(LATEXMK) $(LATEXMK_FLAGS) $<

$(EXAMPLES_DIR)/coverletter.pdf: $(EXAMPLES_DIR)/coverletter.tex
	$(LATEXMK) $(LATEXMK_FLAGS) $<

clean:
	$(LATEXMK) -c -outdir=$(EXAMPLES_DIR) $(EXAMPLES_DIR)/coverletter.tex $(EXAMPLES_DIR)/cv.tex $(EXAMPLES_DIR)/resume.tex
