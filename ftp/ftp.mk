# Engraving of the pieces, included by the Makefile at the root.
#
# Each piece P, a directory under ftp/, gives $(DIST)/ftp/P with the files
# that the Mutopia Project publishes, $(BUILD)/meta/P.scm with its
# metadata, and $(BUILD)/ly/P with the copy of its files that LilyPond
# compiled, which the books of the collections include.  The metadata is
# the target: it depends only on the stamp that build-aux/list-pieces.sh
# writes from the hashes of the files of the piece, so a piece is engraved
# again exactly when its files, LilyPond, the engraving scripts,
# catalog/composers.ily, catalog/typesetters.ily, catalog/schema.scm,
# catalog/footer.ily, or the names of its composers or typesetters in the
# catalog change.  A piece that LilyPond fails on is recorded as failed in
# its metadata and the build goes on; "make check-pieces" lists the
# failures.

# Only these pieces and the pieces under these directories, such as
# ftp/BachJS, or every piece when empty or ftp
PIECES_UNDER ?=

STAMPS := $(BUILD)/stamps
META := $(BUILD)/meta
LOGS := $(BUILD)/logs
LY := $(BUILD)/ly

# Stop before engraving when catalog/composers.scm or
# catalog/typesetters.scm, which LilyPond loads for every score, does not
# load, since every piece would then fail and keep its failure until its
# own stamp changed
$(shell guile --no-auto-compile -l catalog/schema.scm -l catalog/composers.scm \
	-l catalog/typesetters.scm -c '' >&2)
ifneq ($(.SHELLSTATUS),0)
$(error catalog/composers.scm or catalog/typesetters.scm does not load)
endif

# Every piece of the shard, refreshing the stamps on each run of make,
# with the variables that make before 4.4 does not export to $(shell)
PIECES := $(shell LILYPOND_VERSION='$(LILYPOND_VERSION)' \
	    LILYPOND_HASH='$(LILYPOND_HASH)' build-aux/list-pieces.sh $(STAMPS) $(SHARD))
ifneq ($(.SHELLSTATUS),0)
$(error build-aux/list-pieces.sh failed)
endif
# ftp itself, which holds every piece, is the same as no directory, so
# that the rest of the build sees a build of every piece
under := $(patsubst ftp/%,%,$(patsubst %/,%,$(PIECES_UNDER)))
ifneq ($(filter ftp,$(under)),)
override PIECES_UNDER :=
endif
ifneq ($(strip $(PIECES_UNDER)),)
PIECES := $(filter $(under) $(addsuffix /%,$(under)),$(PIECES))
endif

PIECE_META := $(PIECES:%=$(META)/%.scm)

$(META)/%.scm: $(STAMPS)/%.stamp
	@build-aux/engrave-piece.sh $* $(DIST)/ftp/$* $@ $(LOGS)/$*.log $(LY)/$*

.PHONY: pieces
pieces: $(PIECE_META) ## Engrave the pieces into $(DIST)/ftp

# engrave-piece.sh writes the status of a piece on a line of its own
.PHONY: check-pieces
check-pieces: $(PIECE_META) ## Fail if a piece did not engrave, listing them
	$(file >$(BUILD)/meta.list,$^)
	@xargs --no-run-if-empty --arg-file=$(BUILD)/meta.list awk '$$0 == " (status . failed)" { print FILENAME; nextfile }' | \
	  sed --expression='s|^$(META)/||' --expression='s|\.scm$$||' | sort >$(BUILD)/failed.txt
	@build-aux/report-failures.sh $(BUILD)/failed.txt $(words $^) \
	  'pieces failed, with logs in $(LOGS)'

# LilyPond warns of each character that no font it finds can draw, and
# leaves the character out of the score
.PHONY: check-glyphs
check-glyphs: $(PIECE_META) ## Fail if a score lacks characters for want of a font, listing them
	$(file >$(BUILD)/logs.list,$(PIECES:%=$(LOGS)/%.log))
	@xargs --no-run-if-empty --arg-file=$(BUILD)/logs.list awk '/warning: no glyph for character/ { print FILENAME; nextfile }' | \
	  sed --expression='s|^$(LOGS)/||' --expression='s|\.log$$||' | sort >$(BUILD)/glyphs.txt
	@build-aux/report-failures.sh $(BUILD)/glyphs.txt $(words $^) \
	  'pieces lack characters, with logs in $(LOGS)'

.PHONY: prune
prune: ## Remove the outputs of the pieces that no longer exist
ifneq ($(strip $(PIECES_UNDER)),)
	$(error prune needs every piece of the shard, so PIECES_UNDER must be empty)
endif
	$(file >$(BUILD)/pieces.list,$(PIECES))
	@build-aux/prune-pieces.sh $(BUILD)/pieces.list $(BUILD) $(DIST)

# A build split over several machines engraves each shard with "make pack",
# and the machine that builds the site gathers the archives and runs
# "make unpack" before "make site".  tar keeps the times of the files, so
# each piece's metadata stays newer than its stamp and make engraves
# nothing again.
SHARD_TAR := $(BUILD)/shard.tar
# Archives of the shards for unpack, as a glob such as shards/*/shard.tar
SHARDS ?=

.PHONY: pack
pack: $(PIECE_META) ## Engrave the shard and archive its outputs in $(BUILD)/shard.tar
	@mkdir --parents -- $(STAMPS) $(META) $(LOGS) $(LY) $(DIST)/ftp
	tar --create --file=$(SHARD_TAR) $(STAMPS) $(META) $(LOGS) $(LY) $(DIST)/ftp

.PHONY: unpack
unpack: ## Extract the archives of the shards that $(SHARDS) matches
	$(if $(wildcard $(SHARDS)),,$(error unpack found no archive matching SHARDS, which is "$(SHARDS)"))
	for f in $(wildcard $(SHARDS)); do tar --extract --file="$$f"; done
