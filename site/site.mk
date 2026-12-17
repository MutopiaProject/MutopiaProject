# Website, included by the Makefile at the root.
#
# The catalog in $(BUILD)/catalog.scm, which Guile writes with
# site/catalog.scm, joins the metadata of the pieces with the composers,
# the typesetters, the instruments, the styles, and the collections in
# catalog/ and with the metadata of the books of the collections, and
# gives each composer the name that the website shows.  Haunt reads the
# catalog with site/haunt.scm and writes the pages into $(BUILD)/site,
# which replaces everything in $(DIST) but ftp/.  The files under
# collections/KEY but its book go beside the page of the collection, each
# other LilyPond file as an SVG image that LilyPond engraves from it, with
# the PDFs of its book.  Each LilyPond source in $(DIST)/ftp gets a copy
# with .txt appended, which web servers send as plain text, so that the
# raw link of a piece shows the source in the browser instead of
# downloading it.  Pagefind then indexes the pages of the pieces and of
# the groups of pieces, such as each composer, for the search page.

CATALOG := $(BUILD)/catalog.scm
COMPOSERS := catalog/schema.scm catalog/composers.scm
TYPESETTERS := catalog/typesetters.scm
INSTRUMENTS := catalog/instruments.scm
STYLES := catalog/styles.scm
COLLECTIONS := catalog/collections.scm
SITE_SOURCES := $(shell find site -type f ! -name '*.mk')
# Directory site/, as site/. to tell it from the phony target site, and
# the directories under it, whose times change when a file or a
# directory in them is added or removed
SITE_DIRS := site/. $(shell find site -mindepth 1 -type d)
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

# Values that the catalog, the pages, and the images depend on beside
# their files: the pieces and the books of the build and the LilyPond
# version, the addresses of the site, and the LilyPond version and
# binary.  Each file is rewritten only when its value changes, so that
# the catalog follows a piece or a book that leaves the build, the pages
# follow the addresses, and the images follow LilyPond.  $(BUILD) is made
# here, since list-pieces.sh writes no stamp in it for a shard without
# pieces.
$(shell mkdir --parents -- $(BUILD))
CATALOG_VARS := $(BUILD)/catalog.vars
SITE_VARS := $(BUILD)/site.vars
LILYPOND_VARS := $(BUILD)/lilypond.vars
catalog_vars := $(LILYPOND_VERSION) $(PIECES) $(BOOKS)
site_vars := $(SITE_URL) $(SITE_PATH) $(FTP_URL)
lilypond_vars := $(LILYPOND_VERSION) $(LILYPOND_HASH)
ifneq ($(catalog_vars),$(file <$(CATALOG_VARS)))
$(file >$(CATALOG_VARS),$(catalog_vars))
endif
ifneq ($(site_vars),$(file <$(SITE_VARS)))
$(file >$(SITE_VARS),$(site_vars))
endif
ifneq ($(lilypond_vars),$(file <$(LILYPOND_VARS)))
$(file >$(LILYPOND_VARS),$(lilypond_vars))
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

# HTML manual, which doc/Makefile builds with the Info manual, since
# makeinfo checks the menus only for Info, and which fails on a warning of
# makeinfo
MANUAL_HTML := doc/build/mutopia.html

$(MANUAL_HTML): $(wildcard doc/*.texi) doc/Makefile
	$(MAKE) --directory=doc

# The website publishes its own build of the HTML manual at manual/, to
# which makeinfo adds the color-scheme, the stylesheet, the theme script,
# the header, the main element, and the footer of the layout in
# site/haunt.scm, with the year of the build in UTC.
MANUAL_HEAD = <meta name="color-scheme" content="light dark"> \
  <link rel="stylesheet" href="$(SITE_PATH)css/mutopia.css"> \
  <script src="$(SITE_PATH)js/theme.js"></script>
MANUAL_HEADER = <header><a class="brand" href="$(SITE_PATH)">Mutopia Project</a> \
  <button id="theme" type="button" hidden>Theme</button> \
  <nav aria-label="Main"><a href="$(SITE_PATH)composer/">Composers</a> \
  <a href="$(SITE_PATH)instrument/">Instruments</a> \
  <a href="$(SITE_PATH)style/">Styles</a> \
  <a href="$(SITE_PATH)collection/">Collections</a> \
  <a href="$(SITE_PATH)typesetter/">Typesetters</a> \
  <a href="$(SITE_PATH)latest/">Latest</a> \
  <a href="$(SITE_PATH)search/">Search</a> \
  <a href="$(SITE_PATH)manual/">Manual</a></nav></header> \
  <main>
MANUAL_FOOTER = </main> <footer class="meta"> \
  <p>Copyright &copy; $(shell date --utc +%Y) Mutopia Project</p> \
  <p>All pieces may be freely performed, modified, and redistributed, in \
  their original or a modified form, under the terms of their licenses.</p> \
  <p><a href="$(SITE_PATH)javascript/" data-jslicense="1">JavaScript license \
  information</a></p></footer>

# The home page stands for the whole site.  The files of each collection
# go beside its page, where the relative links of its description lead,
# and the PDFs of its book, if it engraved.
$(DIST)/index.html: $(CATALOG) $(SITE_VARS) $(SITE_SOURCES) $(SITE_DIRS) \
		    $(MANUAL_HTML) $(COLLECTION_FILES) $(COLLECTION_IMAGES) \
		    $(COLLECTION_DIRS)
	rm --recursive --force -- $(BUILD)/site
	CATALOG=$(CATALOG) OUT=$(BUILD)/site SITE_URL='$(SITE_URL)' \
	  SITE_PATH='$(SITE_PATH)' FTP_URL='$(FTP_URL)' \
	  PAGEFIND_VERSION='$(PAGEFIND_VERSION)' haunt build --config=site/haunt.scm
	mkdir --parents -- $(BUILD)/site/manual
	makeinfo --html --no-split \
	  --set-customization-variable HTML_ROOT_ELEMENT_ATTRIBUTES='lang="en"' \
	  --set-customization-variable EXTRA_HEAD='$(MANUAL_HEAD)' \
	  --set-customization-variable AFTER_BODY_OPEN='$(MANUAL_HEADER)' \
	  --set-customization-variable PRE_BODY_CLOSE='$(MANUAL_FOOTER)' \
	  --output=$(BUILD)/site/manual/index.html doc/mutopia.texi
	$(foreach f,$(COLLECTION_FILES) $(COLLECTION_IMAGES),mkdir --parents -- $(call page-dir,$(f)) && cp -- $(f) $(call page-dir,$(f));)
	$(foreach k,$(BOOKS),[[ ! -d $(BOOKS_DIR)/$(k) ]] || \
	  { mkdir --parents -- $(BUILD)/site/collection/$(k) && cp -- $(BOOKS_DIR)/$(k)/*.pdf $(BUILD)/site/collection/$(k)/; };)
	mkdir --parents -- $(DIST)/ftp
	find $(DIST) -mindepth 1 -maxdepth 1 ! -name ftp -exec rm --recursive --force -- {} +
	cp --recursive -- $(BUILD)/site/. $(DIST)/
	find $(DIST)/ftp -name '*.ly' -exec cp -- {} {}.txt ';'
	pagefind --site $(DIST) --glob '{piece,composer,instrument,style,collection,typesetter}/**/*.html' --quiet

.PHONY: site
site: $(DIST)/index.html ## Build the website into $(DIST)

# Port that "make serve" serves $(DIST) on
SERVE_PORT ?= 8000

.PHONY: serve
serve: site ## Serve $(DIST) on <http://localhost:$(SERVE_PORT)>
	miniserve --index=index.html --port=$(SERVE_PORT) $(DIST)
