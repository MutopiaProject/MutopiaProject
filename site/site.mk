# Website, included by the Makefile at the root.
#
# The catalog in $(BUILD)/catalog.scm, which Guile writes with
# site/catalog.scm, joins the metadata of the pieces with the composers,
# the typesetters, and the collections in catalog/, and gives each
# composer the name that the website shows.  Haunt reads the catalog with
# site/haunt.scm and writes the pages into $(BUILD)/site, which replaces
# everything in $(DIST) but ftp/.  Each LilyPond source in $(DIST)/ftp
# gets a copy with .txt appended, which web servers send as plain text, so
# that the raw link of a piece shows the source in the browser instead of
# downloading it.  Pagefind then indexes the pages of the pieces and of
# the groups of pieces, such as each composer, for the search page.

CATALOG := $(BUILD)/catalog.scm
COMPOSERS := catalog/schema.scm catalog/composers.scm
TYPESETTERS := catalog/typesetters.scm
COLLECTIONS := catalog/collections.dat
SITE_SOURCES := $(shell find site -type f ! -name '*.mk')
# Keys of the composers of the pieces, which are their first directories
PIECE_COMPOSERS := $(sort $(foreach p,$(PIECES),$(firstword $(subst /, ,$(p)))))

$(CATALOG): site/catalog.scm $(PIECE_META) $(COMPOSERS) $(TYPESETTERS) $(COLLECTIONS)
	@mkdir -p -- $(@D)
	$(file >$@.list,$(PIECE_META))
	guile --no-auto-compile $< '$(LILYPOND_VERSION)' $@.list >$@.tmp
	mv -- $@.tmp $@
	rm -f -- $@.list

.PHONY: catalog
catalog: $(CATALOG) ## Join the metadata of the pieces into $(CATALOG)

.PHONY: check-composers
check-composers: ## Fail if the composer of a piece has no entry in catalog/composers.scm, listing them
	@mkdir -p -- $(BUILD)
	@guile --no-auto-compile $(addprefix -l ,$(COMPOSERS)) -c \
	  '(for-each (lambda (key) (unless (composer-ref key (quote name)) (display key) (newline))) (cdr (command-line)))' \
	  $(PIECE_COMPOSERS) >$(BUILD)/unknown-composers.txt
	@build-aux/report-failures.sh $(BUILD)/unknown-composers.txt $(words $(PIECE_COMPOSERS)) \
	  'composer directories have no entry in catalog/composers.scm'

# Each piece whose maintainer field names someone whom no typesetter
# matches, and those names, one piece on each line.  The output is UTF-8
# whatever the locale, which the build sandbox of Nix lacks.
.PHONY: check-typesetters
check-typesetters: $(CATALOG) ## Fail if a typesetter of a piece has no entry in catalog/typesetters.scm, listing them
	@guile --no-auto-compile -c \
	  '(begin (set-port-encoding! (current-output-port) "UTF-8") (for-each (lambda (entry) (format #t "~a: ~a~%" (car entry) (string-join (cdr entry) ", "))) (assq-ref (call-with-input-file "$(CATALOG)" read #:encoding "UTF-8") (quote unknown-typesetters))))' \
	  >$(BUILD)/unknown-typesetters.txt
	@build-aux/report-failures.sh $(BUILD)/unknown-typesetters.txt \
	  "$$(guile --no-auto-compile -c '(display (assq-ref (call-with-input-file "$(CATALOG)" read #:encoding "UTF-8") (quote count)))')" \
	  'pieces name a typesetter that has no entry in catalog/typesetters.scm'

.PHONY: summary
summary: $(CATALOG) ## Print the engraved and failed pieces as Markdown
	@guile --no-auto-compile -c \
	  '(let* ((catalog (call-with-input-file "$(CATALOG)" read #:encoding "UTF-8")) (failed (assq-ref catalog (quote failed)))) (format #t "## Pieces~%~%~a engraved, ~a failed:~%~%" (assq-ref catalog (quote count)) (length failed)) (for-each (lambda (path) (format #t "- ~a~%" path)) failed))'

# HTML manual, which the website publishes at manual/.  doc/Makefile
# builds the Info manual with it, since makeinfo checks the menus only for
# Info.
MANUAL_HTML := doc/build/mutopia.html

$(MANUAL_HTML): $(wildcard doc/*.texi) doc/Makefile
	$(MAKE) --directory=doc

# The home page stands for the whole site
$(DIST)/index.html: $(CATALOG) $(SITE_SOURCES) $(MANUAL_HTML)
	rm -rf -- $(BUILD)/site
	CATALOG=$(CATALOG) OUT=$(BUILD)/site SITE_URL='$(SITE_URL)' \
	  SITE_PATH='$(SITE_PATH)' FTP_URL='$(FTP_URL)' \
	  haunt build --config=site/haunt.scm
	mkdir -p -- $(BUILD)/site/manual
	cp -- $(MANUAL_HTML) $(BUILD)/site/manual/index.html
	mkdir -p -- $(DIST)/ftp
	find $(DIST) -mindepth 1 -maxdepth 1 ! -name ftp -exec rm -rf -- {} +
	cp -r -- $(BUILD)/site/. $(DIST)/
	find $(DIST)/ftp -name '*.ly' -exec cp -- {} {}.txt ';'
	pagefind --site $(DIST) --glob '{piece,composer,instrument,style,collection,typesetter}/**/*.html' --quiet

.PHONY: site
site: $(DIST)/index.html ## Build the website into $(DIST)

.PHONY: serve
serve: site ## Serve $(DIST) on http://localhost:8000
	python3 -m http.server --directory $(DIST) 8000
