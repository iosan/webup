# WebUp build automation for docs and diagrams

# Requirements (local):
#  - mmdc, the Mermaid CLI (npm install -g @mermaid-js/mermaid-cli)
#  - asciidoctor-pdf (Ruby gem)
# Optional via Docker:
#  - docker (uses asciidoctor/docker-asciidoctor and mermaid-cli)

SHELL := /bin/bash

DOCS_DIR := docs
DIAGRAMS_SRC_DIR := $(DOCS_DIR)/diagrams
DIAGRAMS_OUT_DIR := $(DOCS_DIR)/images

ADOC_ALL := $(wildcard $(DOCS_DIR)/*.adoc)
# Do not generate a PDF for the docs index page if it's README; build PDFs for the rest
ADOC_SOURCES := $(filter-out $(DOCS_DIR)/README.adoc,$(ADOC_ALL))
PDFS := $(patsubst $(DOCS_DIR)/%.adoc,$(DOCS_DIR)/%.pdf,$(ADOC_SOURCES))

# Mermaid CLI, can be overridden: make diagrams MMDC=/path/to/mmdc
MMDC ?= mmdc
MMDC_CONFIG := $(DIAGRAMS_SRC_DIR)/mermaid-config.json
MMDC_PUPPETEER := $(DIAGRAMS_SRC_DIR)/puppeteer-config.json
MMD_SOURCES := $(wildcard $(DIAGRAMS_SRC_DIR)/*.mmd)
DIAGRAM_PNGS := $(patsubst $(DIAGRAMS_SRC_DIR)/%.mmd,$(DIAGRAMS_OUT_DIR)/%.png,$(MMD_SOURCES))

.PHONY: all docs diagrams pdfs clean clean-diagrams clean-pdfs docker-diagrams docker-pdfs
.PHONY: validate-html validate-css validate-all

all: docs

# Build everything (diagrams + PDFs)
docs: diagrams pdfs

# Render Mermaid to PNGs
diagrams: $(DIAGRAM_PNGS)

$(DIAGRAMS_OUT_DIR)/%.png: $(DIAGRAMS_SRC_DIR)/%.mmd $(MMDC_CONFIG)
	@mkdir -p $(DIAGRAMS_OUT_DIR)
	@echo "[Mermaid] Rendering $< -> $@"
	@$(MMDC) -q -w 1600 -s 2 -b white -c $(MMDC_CONFIG) -p $(MMDC_PUPPETEER) -i $< -o $@

# Build PDFs for all AsciiDoc files (except docs/README.adoc)
pdfs: $(PDFS)

$(DOCS_DIR)/%.pdf: $(DOCS_DIR)/%.adoc $(DIAGRAM_PNGS)
	@echo "[Asciidoctor PDF] Building $< -> $@"
	@cd $(DOCS_DIR) && asciidoctor-pdf -a toc -a icons=font $(notdir $<)

# Optional: Build diagrams using Docker (no local Mermaid CLI required)
docker-diagrams:
	@mkdir -p $(DIAGRAMS_OUT_DIR)
	@echo "[Docker/Mermaid] Rendering diagrams to $(DIAGRAMS_OUT_DIR)"
	@for f in $(notdir $(basename $(MMD_SOURCES))); do \
	  docker run --rm -u "$$(id -u):$$(id -g)" -v "$$PWD/$(DOCS_DIR):/data" ghcr.io/mermaid-js/mermaid-cli/mermaid-cli \
	    -q -w 1600 -s 2 -b white -c diagrams/mermaid-config.json -i diagrams/$$f.mmd -o images/$$f.png || exit 1; \
	done

# Optional: Build PDFs using Docker Asciidoctor image
docker-pdfs:
	@echo "[Docker/Asciidoctor] Building PDFs in $(DOCS_DIR)"
	@docker run --rm -v "$$PWD:/documents" asciidoctor/docker-asciidoctor \
		asciidoctor-pdf -a toc -a icons=font $(ADOC_SOURCES)

clean: clean-diagrams clean-pdfs

clean-diagrams:
	@echo "[Clean] Removing generated diagram PNGs"
	@rm -f $(DIAGRAMS_OUT_DIR)/*.png

clean-pdfs:
	@echo "[Clean] Removing generated PDFs (keeps committed ones if any)"
	@find $(DOCS_DIR) -maxdepth 1 -name '*.pdf' -print -delete || true

# -------------------------------
# Validation (requires network access)
# HTML validation uses W3C Nu via curl POST; CSS uses Jigsaw API.
# -------------------------------
HTML_PAGES := $(wildcard html/*.html)

validate-html:
	@echo "[Validate HTML] Using W3C Nu HTML Checker (remote)"
	@for f in $(HTML_PAGES); do \
	  echo "-- $$f"; \
	  curl -s -H "Content-Type: text/html; charset=utf-8" --data-binary @"$$f" https://validator.w3.org/nu/?out=gnu | sed 's/^/   /'; \
	done || true

validate-css:
	@echo "[Validate CSS] Using W3C Jigsaw CSS Validator (remote)"; \
	CSS_FILE="html/css/style.css"; \
	curl -sG --data-urlencode "text=$(shell cat html/css/style.css)" --data-urlencode "profile=css3svg" --data-urlencode "output=gnu" https://jigsaw.w3.org/css-validator/validator | sed 's/^/   /'

validate-all: validate-html validate-css
