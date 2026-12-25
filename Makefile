
# Tools
PANDOC = pandoc
LATEX = xelatex
LATEXMK = latexmk

# Document configuration
TEMPLATE = ieee
VERSION = 0.1.0

# Directory structure
ROOT_DIR = .
SECTION_DIR = $(ROOT_DIR)/sections
ASSET_DIR = $(ROOT_DIR)/assets
SOURCE_DIR = $(ROOT_DIR)/src

BIB_FILE = $(ROOT_DIR)/bibliography.bib
CSL_FILE = $(ROOT_DIR)/abnt.csl

# Main files
MAIN_FILE = $(ROOT_DIR)/main.md
TEX_FILE = $(ROOT_DIR)/main.tex
PDF_FILE = $(ROOT_DIR)/main.pdf

# Markdown sections, sorted alphabetically
MD_FILES = $(sort $(wildcard $(SECTION_DIR)/*.md))

# Resource paths (Linux/macOS separator: :)
RESOURCE_PATH = $(ROOT_DIR):$(SECTION_DIR):$(ASSET_DIR):$(SOURCE_DIR)

PANDOC_FILTERS = --filter=pandoc-plot

# Parallel jobs
NPROCS ?= $(shell \
    if [ "$$(uname)" = "Linux" ]; then \
        nproc; \
    else \
        echo 1; \
    fi \
)

.PHONY: all convert pdf clean dist-clean install

all: pdf

# Generate a single LaTeX document from Markdown sources
convert: $(TEX_FILE)

$(TEX_FILE): $(MAIN_FILE) $(MD_FILES) $(TEMPLATE).latex $(CSL_FILE)
	@echo "Converting Markdown files:"
	@printf '  %s\n' $(MAIN_FILE) $(MD_FILES)
	$(PANDOC) \
		--read=markdown \
		--write=latex \
		--template=$(TEMPLATE).latex \
		--resource-path=$(RESOURCE_PATH) \
		--listings \
		--biblatex \
		--bibliography=$(BIB_FILE) \
		--csl=$(CSL_FILE) \
		-o $@ \
		$(MAIN_FILE) $(MD_FILES)

# Compile LaTeX into PDF
pdf: $(PDF_FILE)

$(PDF_FILE): $(TEX_FILE)
	$(LATEXMK) -$(LATEX) \
		-interaction=nonstopmode \
		-halt-on-error \
		$<

# Remove temporary compilation files
clean:
	rm -f *.aux *.log *.out *.xdv *.fls *.fdb_latexmk *.xdv *.tex
	rm -f *.lof *.lot *.bbl *.blg *.brf *.toc *.idx *.lol *.bcf *.xml

# Remove generated files as well
dist-clean: clean
	rm -f $(TEX_FILE) $(PDF_FILE)

# Install local fonts
install:
	mkdir -p ~/.local/share/fonts
	cp -v *.ttf ~/.local/share/fonts/
	fc-cache -fv
