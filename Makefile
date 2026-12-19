SHELL:=/bin/bash

.PHONY: all help
.DEFAULT_GOAL := all

# ---
# VARIABLES
# ---
PROJECT_PATH := $(shell dirname $(realpath $(lastword $(MAKEFILE_LIST))))
GIT_REMOTE=$(shell basename $(shell git remote get-url origin))
PROJECT_NAME=$(shell echo $(GIT_REMOTE:.git=))

DOCKER_IMAGE_NAME=hsteinshiromoto/${PROJECT_NAME}

BUILD_DATE = $(shell date +%Y%m%d-%H:%M:%S)

BASE_IMAGE_TAG=$(shell git ls-files -s Dockerfile.base | awk '{print $$2}' | cut -c1-16)
DOCKER_TAG=$(shell git ls-files -s Dockerfile | awk '{print $$2}' | cut -c1-16)

COMPILER = latexmk                        # compiler to use

TEXVARIANT = -xelatex

SRCS := $(wildcard src/*.tex)
BINS := $(SRCS:%.tex=%)
BACKSLASH = '\\'

# ---
# Makefile arguments
# ---
ifndef DOCKER_PARENT_IMAGE
DOCKER_PARENT_IMAGE="ubuntu:latest"
endif

ifndef TEX_FILENAME
TEX_FILENAME=HSteinShiromoto
endif

ifndef PYTHON_VERSION
PYTHON_VERSION=3.9.7
endif

# Colour theme. One of the files in src/conf/themes/, without the extension. It is passed to
# the compiler with -usepretex, the same way \rootpath is, so `make THEME=tokyonight` is the
# whole command. src/conf/settings.tex declares \decktheme with \providecommand, which is what
# lets this win while a deck that sets nothing still builds.
THEME ?= default
THEME_STAMP := $(PROJECT_PATH)/src/.theme

# ---
# Commands
# ---
# References:
# 	[1] https://tex.stackexchange.com/questions/79193/is-it-possible-to-pass-definitions-to-latex-from-the-command-line
# 	[2] https://opensource.com/article/18/8/what-how-makefile
# 	[3] https://stackoverflow.com/questions/58602758/basic-if-else-statement-in-makefile

all: ${BINS}

# The theme reaches the compiler through -usepretex, which latexmk does not fingerprint: it
# compares source files, sees none of them changed, and reports the PDF up to date even though
# the colours would differ. The stamp file is what makes a theme change visible to it. On a
# change the run is forced with -g, and on an ordinary build nothing is forced.
%: %.tex
	@echo "Compiling $< with theme ${THEME}"
	@echo "Outputting to $@.pdf"
	$(eval OUTFILE=$@)
	@if [ "$$(cat ${THEME_STAMP} 2>/dev/null)" != "${THEME}" ]; then \
		echo "Theme changed to ${THEME}, forcing a full run"; FORCE=-g; else FORCE=; fi; \
	echo "${THEME}" > ${THEME_STAMP}; \
	${COMPILER} ${TEXVARIANT} $$FORCE -jobname=${OUTFILE} -usepretex="\\def\\rootpath{${PROJECT_PATH}/src}\\def\\decktheme{${THEME}}" $<

%.tex:
	@echo "Creating object $@"

## Build base Docker image
base_image:
	$(eval DOCKER_IMAGE_TAG=${DOCKER_IMAGE_NAME}.base:${BASE_IMAGE_TAG})

	@echo "Building docker image ${DOCKER_IMAGE_TAG}"
	docker build --build-arg BUILD_DATE=${BUILD_DATE} \
				-f Dockerfile.base \
				-t ${DOCKER_IMAGE_TAG} .
	@echo "Done"


## Build application Docker image
app_image:
	$(eval DOCKER_PARENT_IMAGE=${DOCKER_IMAGE_NAME}.base:${BASE_IMAGE_TAG})
	$(eval DOCKER_IMAGE_TAG=${DOCKER_IMAGE_NAME}:${DOCKER_TAG})

	@echo "Building docker image ${DOCKER_IMAGE_TAG}"
	docker build --build-arg BUILD_DATE=${BUILD_DATE} \
				--build-arg PROJECT_NAME=${PROJECT_NAME} \
				--build-arg PYTHON_VERSION=${PYTHON_VERSION} \
				--build-arg DOCKER_PARENT_IMAGE=${DOCKER_PARENT_IMAGE} \
				-f Dockerfile \
				-t ${DOCKER_IMAGE_TAG} .
	@echo "Done"

## Build all Docker images
image: base_image app_image

## Git hooks
hooks:
	cp bin/post-checkout .git/hooks/post-checkout

# ---
# Self Documenting Commands
# ---

# Inspired by <http://marmelab.com/blog/2016/02/29/auto-documented-makefile.html>
# sed script explained:
# /^##/:
# 	* save line in hold space
# 	* purge line
# 	* Loop:
# 		* append newline + line to hold space
# 		* go to next line
# 		* if line starts with doc comment, strip comment character off and loop
# 	* remove target prerequisites
# 	* append hold space (+ newline) to line
# 	* replace newline plus comments by `---`
# 	* print line
# Separate expressions are necessary because labels cannot be delimited by
# semicolon; see <http://stackoverflow.com/a/11799865/1968>

help:
	@echo "$$(tput bold)Available rules:$$(tput sgr0)"
	@echo
	@sed -n -e "/^## / { \
		h; \
		s/.*//; \
		:doc" \
		-e "H; \
		n; \
		s/^## //; \
		t doc" \
		-e "s/:.*//; \
		G; \
		s/\\n## /---/; \
		s/\\n/ /g; \
		p; \
	}" ${MAKEFILE_LIST} \
	| LC_ALL='C' sort --ignore-case \
	| awk -F '---' \
		-v ncol=$$(tput cols) \
		-v indent=19 \
		-v col_on="$$(tput setaf 6)" \
		-v col_off="$$(tput sgr0)" \
	'{ \
		printf "%s%*s%s ", col_on, -indent, $$1, col_off; \
		n = split($$2, words, " "); \
		line_length = ncol - indent; \
		for (i = 1; i <= n; i++) { \
			line_length -= length(words[i]) + 1; \
			if (line_length <= 0) { \
				line_length = ncol - indent - length(words[i]) - 1; \
				printf "\n%*s ", -indent, " "; \
			} \
			printf "%s ", words[i]; \
		} \
		printf "\n"; \
	}' \
	| more $(shell test $(shell uname) = Darwin && echo '--no-init --raw-control-chars')
