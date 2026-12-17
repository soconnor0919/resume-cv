LATEXMK ?= latexmk
LATEX_FLAGS = -file-line-error -halt-on-error -interaction=nonstopmode
CONTACT_FILE ?= .secrets
export CONTACT_FILE

DOCUMENTS = resume cv
PUBLIC_PDFS = $(DOCUMENTS:%=output/%-public.pdf)
PRIVATE_PDFS = $(DOCUMENTS:%=output/%-private.pdf)
DOCKER_IMAGE = resume-builder

.PHONY: all public private resume cv clean docker-build docker FORCE
all: public private
public: $(PUBLIC_PDFS)
private: $(PRIVATE_PDFS)
resume: output/resume-public.pdf output/resume-private.pdf
cv: output/cv-public.pdf output/cv-private.pdf

resume_ENGINE = -xelatex
cv_ENGINE = -pdf

# Keep each document and contact variant in its own build directory.
output/%-public.pdf: FORCE
	$(call build_pdf,$*,public)

output/%-private.pdf: FORCE
	$(call build_pdf,$*,private)

define build_pdf
	mkdir -p output build/$(1)-$(2)
	scripts/generate-personal-info.sh $(2) build/$(1)-$(2)
	TEXINPUTS="$(CURDIR)/build/$(1)-$(2):.:" $(LATEXMK) $($(1)_ENGINE) $(LATEX_FLAGS) \
		-outdir=build/$(1)-$(2) $(1).tex
	cp build/$(1)-$(2)/$(1).pdf $@
endef

FORCE:

clean:
	rm -rf build output

docker-build:
	docker build -t $(DOCKER_IMAGE) .

docker: docker-build
	docker run --rm -v "$(CURDIR):/workspace" $(DOCKER_IMAGE)
