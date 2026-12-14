# Build of the Mutopia Project: the engraved pieces and the website, into
# $(DIST), ready to deploy as static files.  It needs LilyPond, jq, zip,
# Haunt, and Pagefind on the PATH, which the shell of the flake provides:
#
#   nix develop --command make --jobs="$(nproc)"
#
# Each part of the repository keeps its rules in a makefile of its own,
# which this one includes, so that make sees one dependency graph:
#
#   ftp/ftp.mk     engraving of the pieces into $(DIST)/ftp
#   site/site.mk   catalog, website, and search index
#
# Run "make help" for the targets and variables.

SHELL := bash
.SHELLFLAGS := -o errexit -o nounset -o pipefail -c
MAKEFLAGS += --no-builtin-rules --no-builtin-variables
.DEFAULT_GOAL := all
.DELETE_ON_ERROR:
.SUFFIXES:

# Output of the build, which is deployed as it is
DIST ?= dist
# Intermediate files: stamps, metadata, logs, and the catalog
BUILD ?= build
# Address of the site, for the feed and the links that leave the site
SITE_URL ?= https://www.mutopiaproject.org
# Path of the site under its host, ending with a slash, such as
# /MutopiaProject/ for a GitHub Pages project site without a custom domain
SITE_PATH ?= /
# Prefix of the links to the files of the pieces: ftp/ in $(DIST) by
# default, or the address of another host that serves them
FTP_URL ?= $(SITE_PATH)ftp
# Engrave only every Nth piece starting with the Kth, as K/N
SHARD ?= 1/1

# Version of the LilyPond on the PATH, which the stamps of the pieces and
# the catalog record
ifndef LILYPOND_VERSION
LILYPOND_VERSION := $(shell lilypond --version 2>/dev/null | sed -nE '1s/^GNU LilyPond ([0-9][0-9.]*).*/\1/p')
endif
ifeq ($(LILYPOND_VERSION),)
$(error LilyPond is not on the PATH; run make in the shell of nix develop)
endif
export LILYPOND_VERSION

include ftp/ftp.mk
include site/site.mk

.PHONY: all
all: site ## Engrave every piece and build the website into $(DIST)

.PHONY: clean
clean: ## Remove $(DIST) and $(BUILD)
	rm -rf -- $(DIST) $(BUILD)

.PHONY: help
help: ## Show the targets and variables
	@printf 'Targets:\n'
	@sed -nE 's/^([a-z-]+):.*## (.*)/  \1\t\2/p' $(MAKEFILE_LIST) | expand -t 18
	@printf '\nVariables, with their values:\n'
	@$(foreach v,DIST BUILD SITE_URL SITE_PATH FTP_URL SHARD PIECES_UNDER SHARDS LILYPOND_VERSION,printf '  %-18s%s\n' '$(v)' '$($(v))';)
