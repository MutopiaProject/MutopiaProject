# Website, included by the Makefile at the root.
#
# The catalog in $(BUILD)/catalog.json joins the metadata of the pieces
# with the data files in datafiles/.  taplo first converts the composers in
# datafiles/composers.toml to JSON for jq, and the catalog gives each the
# name that the website shows.  Haunt reads the catalog with site/haunt.scm
# and writes the pages into $(BUILD)/site, which replaces everything in
# $(DIST) but ftp/.  Pagefind then indexes the piece pages for the search
# page.

CATALOG := $(BUILD)/catalog.json
COMPOSERS := $(BUILD)/composers.json
DATAFILES := $(addprefix datafiles/,instruments.dat styles.dat collections.dat)
SITE_SOURCES := $(shell find site -type f ! -name '*.mk')

$(COMPOSERS): datafiles/composers.toml
	@mkdir -p -- $(@D)
	taplo get --file-path=$< --output-format=json >$@.tmp
	mv -- $@.tmp $@

# The list of metadata files goes through a file, since a recipe is one
# argument of the shell, which Linux limits to 128 KiB
$(CATALOG): $(PIECE_META) $(COMPOSERS) $(DATAFILES) site/catalog.jq
	@mkdir -p -- $(@D)
	$(file >$@.list,$(PIECE_META))
	xargs --arg-file=$@.list cat -- | jq --slurp --sort-keys --from-file site/catalog.jq \
	  --arg lilypond '$(LILYPOND_VERSION)' --slurpfile composers $(COMPOSERS) \
	  $(foreach f,$(DATAFILES),--rawfile $(basename $(notdir $(f))) $(f)) >$@.tmp
	mv -- $@.tmp $@
	rm -f -- $@.list

.PHONY: catalog
catalog: $(CATALOG) ## Join the metadata of the pieces into $(CATALOG)

.PHONY: summary
summary: $(CATALOG) ## Print the engraved and failed pieces as Markdown
	@jq --raw-output '"## Pieces\n\n\(.count) engraved, \(.failed | length) failed:\n", (.failed[] | "- \(.)")' $(CATALOG)

# The home page stands for the whole site
$(DIST)/index.html: $(CATALOG) $(SITE_SOURCES)
	rm -rf -- $(BUILD)/site
	CATALOG=$(CATALOG) OUT=$(BUILD)/site SITE_URL='$(SITE_URL)' \
	  SITE_PATH='$(SITE_PATH)' FTP_URL='$(FTP_URL)' \
	  haunt build --config=site/haunt.scm
	cp -- $(CATALOG) $(BUILD)/site/catalog.json
	mkdir -p -- $(DIST)
	find $(DIST) -mindepth 1 -maxdepth 1 ! -name ftp -exec rm -rf -- {} +
	cp -r -- $(BUILD)/site/. $(DIST)/
	pagefind --site $(DIST) --glob 'piece/**/*.html' --quiet

.PHONY: site
site: $(DIST)/index.html ## Build the website into $(DIST)

.PHONY: serve
serve: site ## Serve $(DIST) on http://localhost:8000
	python3 -m http.server --directory $(DIST) 8000
