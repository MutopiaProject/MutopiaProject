# Build of the Mutopia Project: the engraved pieces and the website, into
# $(DIST), ready to deploy as static files.  It needs LilyPond, zip,
# Guile, Haunt, Emacs, Rust with lld, wasm-bindgen, Binaryen, Pagefind,
# makeinfo, and po4a with gettext on the PATH, and miniserve for "make
# serve", which the shell of the flake provides:
#
#   nix develop --command make --jobs="$(nproc)"
#
# The package of the flake runs this Makefile too, on the files that Git
# tracks, so "nix build" gives in result/ the website that make gives in a
# working tree with no file that Git does not track.
#
# Each part of the repository keeps its rules in a makefile of its own,
# which this one includes, so that make sees one dependency graph:
#
#   ftp/ftp.mk                  engraving of the pieces into $(DIST)/ftp
#   collections/collections.mk  books of the collections
#   site/site.mk                catalog of the pieces and of catalog/,
#                               website, and search index
#
# They take the suffix .mk of an included makefile, not the name Makefile,
# since they use the variables of this one and paths from the root and so
# do not run on their own.  doc/Makefile needs nothing from the rest and
# runs on its own.
#
# A recipe that takes a long list, such as the metadata files of the
# pieces, reads it from a file that $(file ...) writes, since a recipe is
# one argument of the shell, which Linux limits to 128 KiB.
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
# Scheme and host of the site, without SITE_PATH, for full addresses: the
# links of the feed and the links in the head of each page to its
# translations
SITE_URL ?= https://www.mutopiaproject.org
# Path of the site under its host, ending with a slash, such as
# /MutopiaProject/ for a GitHub Pages project site without a custom domain
SITE_PATH ?= /
# Prefix of the links to the files of the pieces: ftp/ in $(DIST) by
# default, or the address of another host that serves them
FTP_URL ?= $(SITE_PATH)ftp
# Prefix of the links to the files of the repository on its forge, such
# as https://github.com/MutopiaProject/MutopiaProject/raw/COMMIT, which
# build-aux/source-url.sh derives from the remote origin and the commit
# of the checkout, or empty for no such links
ifeq ($(origin SOURCE_URL),undefined)
SOURCE_URL := $(shell build-aux/source-url.sh)
endif
# SoundFont with which the players of the piece pages synthesize the MIDI
# files, served under audio/, or empty for no players.  The shell of the
# flake sets it to GeneralUser GS.
SOUNDFONT ?=
# Engrave only the pieces whose paths hash to the Kth of N shares, as K/N
SHARD ?= 1/1
# Directory that "make install" copies $(DIST) into, below DESTDIR
prefix ?=

# Refusal of an empty DIST or BUILD, whose contents the recipes remove
ifeq ($(strip $(DIST)),)
$(error DIST is empty)
endif
ifeq ($(strip $(BUILD)),)
$(error BUILD is empty)
endif

# Version of the LilyPond on the PATH, which the stamps of the pieces and
# the catalog record
ifndef LILYPOND_VERSION
LILYPOND_VERSION := $(shell lilypond --version 2>/dev/null | sed --quiet --regexp-extended '1s/^GNU LilyPond ([0-9][0-9.]*).*/\1/p')
endif
ifeq ($(LILYPOND_VERSION),)
$(error LilyPond is not on the PATH; run make in the shell of nix develop)
endif
export LILYPOND_VERSION
# Hash of the lilypond on the PATH for the stamps of the pieces, which for
# the wrapper of the flake changes with the fonts as well
LILYPOND_HASH := $(shell sha256sum <"$$(command -v lilypond)" | cut --delimiter=' ' --fields=1)
export LILYPOND_HASH

# Checked before anything is built
ifneq ($(filter install,$(MAKECMDGOALS)),)
ifeq ($(strip $(prefix)),)
$(error make install needs prefix, the directory to install the website into)
endif
endif
# Refusal of clean with other targets, whose stamps list-pieces.sh writes
# while make reads the makefiles, before clean removes them
ifneq ($(filter clean,$(MAKECMDGOALS)),)
ifneq ($(filter-out clean,$(MAKECMDGOALS)),)
$(error make clean takes no other target; run make clean, then make $(filter-out clean,$(MAKECMDGOALS)))
endif
endif

include ftp/ftp.mk
include collections/collections.mk
include site/site.mk

.PHONY: all
all: site ## Engrave every piece and build the website into $(DIST)

.PHONY: check
check: check-pieces check-glyphs check-composers check-typesetters check-instruments check-styles check-books ## Fail if a piece did not engrave, lacks characters, or lacks the entry of its composer, a typesetter, an instrument, or a style, or if a book did not engrave

.PHONY: install
install: all ## Copy $(DIST) into $(DESTDIR)$(prefix)
	mkdir --parents -- '$(DESTDIR)$(prefix)'
	cp --recursive -- $(DIST)/. '$(DESTDIR)$(prefix)/'

.PHONY: clean
clean: ## Remove $(DIST), $(BUILD), and the build of the manual in doc/build
	rm --recursive --force -- $(DIST) $(BUILD)
	$(MAKE) --directory=doc clean

.PHONY: help
help: ## Show the targets and variables
	@printf 'Targets:\n'
	@sed --quiet --regexp-extended 's/^([a-z-]+):.*## (.*)/  \1\t\2/p' $(MAKEFILE_LIST) | expand --tabs=21
	@printf '\nVariables, with their values:\n'
	@$(foreach v,DIST BUILD SITE_URL SITE_PATH FTP_URL SOURCE_URL SOUNDFONT SHARD PIECES_UNDER SHARDS SERVE_PORT prefix LILYPOND_VERSION,printf '  %-19s%s\n' '$(v)' '$($(v))';)
