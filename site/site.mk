# Website, included by the Makefile at the root.
#
# The catalog in $(BUILD)/catalog.scm, which Guile writes with
# site/catalog.scm, joins the metadata of the pieces with the composers,
# the typesetters, the instruments, the styles, and the collections in
# catalog/ and with the metadata of the books of the collections, and
# gives each composer the name that the website shows.  Emacs writes the
# colors of the Modus themes that the stylesheet uses into
# $(BUILD)/modus.css with site/modus.el.  Cargo compiles the scripts of
# the website, the crate in site/wasm, to WebAssembly, and wasm-bindgen
# writes the module with its JavaScript glue into $(BUILD)/wasm.  Haunt
# reads the catalog with site/haunt.scm and writes the pages, with the
# stylesheets and the scripts, into $(BUILD)/site, which replaces
# everything in $(DIST) but ftp/.  The
# files under collections/KEY but its book go beside the page of the
# collection, each other LilyPond file as an SVG image that LilyPond
# engraves from it, with the PDFs of its book.  Pagefind then indexes the
# pages of the pieces and of the groups of pieces, such as each
# composer, for the search page.

CATALOG := $(BUILD)/catalog.scm
COMPOSERS := catalog/schema.scm catalog/composers.scm
TYPESETTERS := catalog/typesetters.scm
INSTRUMENTS := catalog/instruments.scm
STYLES := catalog/styles.scm
COLLECTIONS := catalog/collections.scm
# Files of the website, without what Cargo writes into site/wasm/target
# when it runs in site/wasm
SITE_SOURCES := $(shell find site -path site/wasm/target -prune -o -type f ! -name '*.mk' -print)
# Directory site/, as site/. to tell it from the phony target site, and
# the directories under it, whose times change when a file or a
# directory in them is added or removed
SITE_DIRS := site/. $(shell find site -mindepth 1 -path site/wasm/target -prune -o -type d -print)
# Directory collections/ and the directories under it, whose times change
# when a file or a directory in them is added or removed
COLLECTION_DIRS := $(shell find collections -type d)
# Files that the descriptions link to: every file under collections/KEY
# but its book, what LilyPond writes for it, other LilyPond files, and
# hidden files
COLLECTION_FILES := $(shell find collections -mindepth 2 -type f ! -name 'book.*' \
		      ! -name 'book-*' ! -name '*.ly' ! -name '*.ily' ! -name '.*')
# Images that the descriptions show, which LilyPond engraves from the
# LilyPond files under collections/KEY but its book into
# $(BUILD)/collections/KEY
COLLECTION_IMAGES := $(patsubst %.ly,$(BUILD)/%.svg,$(shell find collections -mindepth 2 \
		       -type f -name '*.ly' ! -name 'book.ly'))
# LilyPond files that the images may include
COLLECTION_INCLUDES := $(shell find collections -mindepth 2 -type f -name '*.ily')
# Version of Pagefind, whose source the page of the licenses of the
# scripts links to
PAGEFIND_VERSION = $(lastword $(shell pagefind --version))
# Keys of the composers of the pieces, which are their first directories
PIECE_COMPOSERS := $(sort $(foreach p,$(PIECES),$(firstword $(subst /, ,$(p)))))

# Values that the catalog, the pages, the images, the colors, and the
# scripts depend on beside their files: the pieces and the books of the
# build and the LilyPond version, the addresses of the site, the
# LilyPond version and binary, the Emacs version, and the versions of
# Rust, wasm-bindgen, and wasm-opt.  Each file is rewritten only when
# its value changes, so that the catalog follows a piece or a book that
# leaves the build, the pages follow the addresses, the images follow
# LilyPond, the colors follow the Modus themes of Emacs, and the scripts
# follow the compilers.  $(BUILD)
# is made here, since list-pieces.sh writes no stamp in it for a shard
# without pieces.
$(shell mkdir --parents -- $(BUILD))
CATALOG_VARS := $(BUILD)/catalog.vars
SITE_VARS := $(BUILD)/site.vars
LILYPOND_VARS := $(BUILD)/lilypond.vars
EMACS_VARS := $(BUILD)/emacs.vars
RUST_VARS := $(BUILD)/rust.vars
catalog_vars := $(LILYPOND_VERSION) $(PIECES) $(BOOKS)
site_vars := $(SITE_URL) $(SITE_PATH) $(FTP_URL) $(SOURCE_URL) $(SOUNDFONT)
lilypond_vars := $(LILYPOND_VERSION) $(LILYPOND_HASH)
emacs_vars := $(shell emacs --version 2>/dev/null | sed --quiet 1p)
rust_vars := $(shell rustc --version 2>/dev/null) $(shell wasm-bindgen --version 2>/dev/null) \
  $(shell wasm-opt --version 2>/dev/null)
ifneq ($(catalog_vars),$(file <$(CATALOG_VARS)))
$(file >$(CATALOG_VARS),$(catalog_vars))
endif
ifneq ($(site_vars),$(file <$(SITE_VARS)))
$(file >$(SITE_VARS),$(site_vars))
endif
ifneq ($(lilypond_vars),$(file <$(LILYPOND_VARS)))
$(file >$(LILYPOND_VARS),$(lilypond_vars))
endif
ifneq ($(emacs_vars),$(file <$(EMACS_VARS)))
$(file >$(EMACS_VARS),$(emacs_vars))
endif
ifneq ($(rust_vars),$(file <$(RUST_VARS)))
$(file >$(RUST_VARS),$(rust_vars))
endif

$(CATALOG): site/catalog.scm $(PIECE_META) $(CATALOG_VARS) $(COMPOSERS) $(TYPESETTERS) \
	    $(INSTRUMENTS) $(STYLES) $(COLLECTIONS) $(BOOK_META)
	@mkdir --parents -- $(@D)
	$(file >$@.list,$(PIECE_META))
	$(file >$@.books,$(BOOK_META))
	guile --no-auto-compile $< '$(LILYPOND_VERSION)' $@.list $@.books >$@.tmp
	mv -- $@.tmp $@
	rm --force -- $@.list $@.books

.PHONY: catalog
catalog: $(CATALOG) ## Join the metadata of the pieces into $(CATALOG)

.PHONY: check-composers
check-composers: ## Fail if the composer of a piece has no entry in catalog/composers.scm, listing them
	@guile --no-auto-compile $(addprefix -l ,$(COMPOSERS)) -c \
	  '(for-each (lambda (key) (unless (composer-ref key (quote name)) (display key) (newline))) (cdr (command-line)))' \
	  $(PIECE_COMPOSERS) >$(BUILD)/unknown-composers.txt
	@build-aux/report-failures.sh $(BUILD)/unknown-composers.txt $(words $(PIECE_COMPOSERS)) \
	  'composer directories have no entry in catalog/composers.scm'

# Recipe of a check that fails if the list $(1) of the catalog is not
# empty, with $(2) describing its pieces.  Each piece goes on a line with
# what the catalog could not match: the names in its maintainer field or
# its instrument or style field.  The output is UTF-8 whatever the locale,
# which the build sandbox of Nix lacks.
define check-catalog
@guile --no-auto-compile -c \
  '(begin (set-port-encoding! (current-output-port) "UTF-8") (for-each (lambda (entry) (format #t "~a: ~a~%" (car entry) (string-join (cdr entry) ", "))) (assq-ref (call-with-input-file "$(CATALOG)" read #:encoding "UTF-8") (quote $(1)))))' \
  >$(BUILD)/$(1).txt
@build-aux/report-failures.sh $(BUILD)/$(1).txt \
  "$$(guile --no-auto-compile -c '(display (assq-ref (call-with-input-file "$(CATALOG)" read #:encoding "UTF-8") (quote count)))')" \
  '$(2)'
endef

.PHONY: check-typesetters
check-typesetters: $(CATALOG) ## Fail if a typesetter of a piece has no entry in catalog/typesetters.scm, listing them
	$(call check-catalog,unknown-typesetters,pieces name a typesetter that has no entry in catalog/typesetters.scm)

.PHONY: check-instruments
check-instruments: $(CATALOG) ## Fail if no instrument in catalog/instruments.scm matches the instrument field of a piece, listing them
	$(call check-catalog,unknown-instruments,pieces have an instrument field that no instrument in catalog/instruments.scm matches)

.PHONY: check-styles
check-styles: $(CATALOG) ## Fail if no style in catalog/styles.scm matches the style field of a piece, listing them
	$(call check-catalog,unknown-styles,pieces have a style field that no style in catalog/styles.scm matches)

.PHONY: summary
summary: $(CATALOG) ## Print the engraved and failed pieces as Markdown
	@guile --no-auto-compile -c \
	  '(let* ((catalog (call-with-input-file "$(CATALOG)" read #:encoding "UTF-8")) (failed (assq-ref catalog (quote failed)))) (format #t "## Pieces~%~%~a engraved, ~a failed:~%~%" (assq-ref catalog (quote count)) (length failed)) (for-each (lambda (path) (format #t "- ~a~%" path)) failed))'

# Directory of the page of the collection of a file under collections/ or
# $(BUILD)/collections/ in $(BUILD)/site
page-dir = $(BUILD)/site/collection/$(dir $(patsubst collections/%,%,$(patsubst $(BUILD)/%,%,$(1))))

# Image of a description, the music of a LilyPond file cropped to its
# size, which LilyPond writes as NAME.cropped.svg.  LilyPond adds PNG to
# the formats of cropped output whatever the backend, so grep drops the
# warning that the SVG backend ignores it.
$(BUILD)/collections/%.svg: collections/%.ly $(COLLECTION_INCLUDES) \
			    $(LILYPOND_VARS)
	@mkdir --parents -- $(@D)
	lilypond --loglevel=WARNING --svg -dcrop -dno-print-pages --output=$(basename $@) $< 2>&1 | \
	  { grep --invert-match --fixed-strings 'ignoring unsupported formats (png)' || true; }
	mv -- $(basename $@).cropped.svg $@

# Colors of the Modus themes that the stylesheet uses, as custom
# properties, which Emacs writes with site/modus.el from the themes that
# it bundles
MODUS_CSS := $(BUILD)/modus.css

$(MODUS_CSS): site/modus.el $(EMACS_VARS)
	emacs --batch --quick --load=$< >$@.tmp
	mv -- $@.tmp $@

# Scripts of the website: the WebAssembly module that Cargo compiles from
# the crate in site/wasm, the JavaScript glue that wasm-bindgen writes to
# load it, and the module of the synthesizer of the MIDI files that Cargo
# compiles from the crate in site/wasm/synth, which site/static/js/player.js
# loads without glue.  Cargo builds again what the crates need.  wasm-opt
# from Binaryen then makes the module of the scripts smaller and the
# synthesizer faster, and strips them, which Cargo does not, since
# wasm-bindgen reads the features of the module from a section that
# stripping removes.
WASM := $(BUILD)/wasm
WASM_FILES := $(WASM)/mutopia.js $(WASM)/mutopia_bg.wasm $(WASM)/mutopia_synth.wasm
CRATE := $(sort site/wasm/Cargo.toml site/wasm/Cargo.lock \
	   $(shell find site/wasm/src site/wasm/synth -type f))

$(WASM_FILES) &: $(CRATE) $(RUST_VARS)
	cargo build --manifest-path=site/wasm/Cargo.toml --locked --release --workspace \
	  --target=wasm32-unknown-unknown --target-dir=$(BUILD)/cargo
	wasm-bindgen --target=web --no-typescript --out-dir=$(WASM) \
	  $(BUILD)/cargo/wasm32-unknown-unknown/release/mutopia.wasm
	wasm-opt -Oz --strip-debug --strip-producers --output=$(WASM)/mutopia_bg.wasm \
	  $(WASM)/mutopia_bg.wasm
	wasm-opt -O3 --strip-debug --strip-producers --output=$(WASM)/mutopia_synth.wasm \
	  $(BUILD)/cargo/wasm32-unknown-unknown/release/mutopia_synth.wasm

# Source of the WebAssembly modules, which the page of the licenses of
# the scripts links to: the crates with the license of the scripts, in an
# archive that is the same for the same files
WASM_SOURCE := $(WASM)/mutopia-source.tar.gz

$(WASM_SOURCE): $(CRATE) site/static/js/COPYING
	@mkdir --parents -- $(@D)
	tar --create --owner=0 --group=0 --numeric-owner --mode=u=rw,go=r --mtime=@0 \
	  --transform='s,^site/wasm/,mutopia/,;s,^site/static/js/,mutopia/,' -- $^ | \
	  gzip --no-name --best >$@.tmp
	mv -- $@.tmp $@

# HTML manual in English and in each translation in doc/po/, which
# doc/Makefile builds, and which fails on a warning of makeinfo, with the
# Info manual, since makeinfo checks the menus only for Info.
# site/haunt.scm builds the pages of the manual from the same Texinfo
# files.  doc/Makefile alone knows what the manual depends on, so it runs
# on every build, and the site is built again only when it writes a new
# HTML manual.
MANUAL_HTML := doc/build/mutopia.html \
  $(patsubst doc/po/%.po,doc/build/%/mutopia.html,$(wildcard doc/po/*.po))

$(MANUAL_HTML) &: FORCE
	$(MAKE) --directory=doc build/mutopia.info $(MANUAL_HTML:doc/%=%)

# Prerequisite of a target whose recipe runs on every build
.PHONY: FORCE
FORCE:

# Directories of the pages that the search finds, in English at the top of
# the site and under the directory of each other language
SEARCHED := piece,composer,instrument,style,collection,typesetter

# The home page stands for the whole site.  The files of each collection
# go beside its English page, to which the links of its description lead
# from the page in every language, and the PDFs of its book, if it
# engraved.  doc/po/ changes when a translation of the manual comes or
# goes.  The files in $(DIST) take the usual modes, since a read-only file
# such as the SoundFont from the Nix store would stop a second make
# install.
$(DIST)/index.html: $(CATALOG) $(MODUS_CSS) $(WASM_FILES) $(WASM_SOURCE) \
		    $(SITE_VARS) $(SITE_SOURCES) $(SITE_DIRS) $(MANUAL_HTML) doc/po/. $(SOUNDFONT) \
		    $(COLLECTION_FILES) $(COLLECTION_IMAGES) $(COLLECTION_DIRS)
	rm --recursive --force -- $(BUILD)/site
	CATALOG=$(CATALOG) MODUS_CSS=$(MODUS_CSS) WASM=$(WASM) OUT=$(BUILD)/site \
	  SITE_URL='$(SITE_URL)' SITE_PATH='$(SITE_PATH)' FTP_URL='$(FTP_URL)' \
	  SOURCE_URL='$(SOURCE_URL)' PAGEFIND_VERSION='$(PAGEFIND_VERSION)' SOUNDFONT='$(SOUNDFONT)' \
	  haunt build --config=site/haunt.scm
	$(foreach f,$(COLLECTION_FILES) $(COLLECTION_IMAGES),mkdir --parents -- $(call page-dir,$(f)) && cp -- $(f) $(call page-dir,$(f));)
	$(foreach k,$(BOOKS),[[ ! -d $(BOOKS_DIR)/$(k) ]] || \
	  { mkdir --parents -- $(BUILD)/site/collection/$(k) && cp -- $(BOOKS_DIR)/$(k)/*.pdf $(BUILD)/site/collection/$(k)/; };)
	mkdir --parents -- $(DIST)/ftp
	find $(DIST) -mindepth 1 -maxdepth 1 ! -name ftp -exec rm --recursive --force -- {} +
	cp --recursive --no-preserve=mode -- $(BUILD)/site/. $(DIST)/
	pagefind --site $(DIST) --glob '{{$(SEARCHED)},*/{$(SEARCHED)}}/**/*.html' --quiet

.PHONY: site
site: $(DIST)/index.html ## Build the website into $(DIST)

# Port that "make serve" serves $(DIST) on
SERVE_PORT ?= 8000

.PHONY: serve
serve: site ## Serve $(DIST) on <http://localhost:$(SERVE_PORT)>
	miniserve --index=index.html --port=$(SERVE_PORT) $(DIST)
