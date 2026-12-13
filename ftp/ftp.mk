# Engraving of the pieces, included by the Makefile at the root.
#
# Each piece P, a directory under ftp/, gives $(DIST)/ftp/P with the files
# that the Mutopia Project publishes, and $(BUILD)/meta/P.json with its
# metadata.  The metadata is the target: it depends only on the stamp that
# build-aux/list-pieces.sh writes from the hashes of the files of the
# piece, so a piece is engraved again exactly when its files, LilyPond, or
# the engraving script change.  A piece that LilyPond fails on is recorded
# as failed in its metadata and the build goes on; "make check-pieces"
# lists the failures.

# Only these pieces and the pieces under these directories, such as
# ftp/BachJS, or every piece when empty
PIECES_UNDER ?=

STAMPS := $(BUILD)/stamps
META := $(BUILD)/meta
LOGS := $(BUILD)/logs

# Every piece of the shard, refreshing the stamps on each run of make
PIECES := $(shell build-aux/list-pieces.sh $(STAMPS) $(SHARD))
ifneq ($(.SHELLSTATUS),0)
$(error build-aux/list-pieces.sh failed)
endif
ifneq ($(strip $(PIECES_UNDER)),)
under := $(patsubst ftp/%,%,$(patsubst %/,%,$(PIECES_UNDER)))
PIECES := $(filter $(under) $(addsuffix /%,$(under)),$(PIECES))
endif

PIECE_META := $(PIECES:%=$(META)/%.json)

$(META)/%.json: $(STAMPS)/%.stamp
	@build-aux/engrave-piece.sh $* $(DIST)/ftp/$* $@ $(LOGS)/$*.log

.PHONY: pieces
pieces: $(PIECE_META) ## Engrave the pieces into $(DIST)/ftp

# Lists of files go through a file, since a recipe is one argument of the
# shell, which Linux limits to 128 KiB
.PHONY: check-pieces
check-pieces: $(PIECE_META) ## Fail if a piece did not engrave, listing them
	$(file >$(BUILD)/meta.list,$^)
	@xargs --arg-file=$(BUILD)/meta.list cat -- | \
	  jq --raw-output 'select(.status != "ok") | .path' | sort >$(BUILD)/failed.txt
	@if [[ -s $(BUILD)/failed.txt ]]; then \
	  printf '%s of %s pieces failed, with logs in $(LOGS):\n' \
	    "$$(wc -l <$(BUILD)/failed.txt)" '$(words $^)' >&2; \
	  cat $(BUILD)/failed.txt >&2; exit 1; \
	fi

.PHONY: prune
prune: ## Remove the outputs of the pieces that no longer exist
ifneq ($(strip $(PIECES_UNDER)),)
	$(error prune needs every piece of the shard, so PIECES_UNDER must be empty)
endif
	@mkdir -p -- $(BUILD)
	$(file >$(BUILD)/pieces.list,$(PIECES))
	@build-aux/prune-pieces.sh $(BUILD)/pieces.list $(BUILD) $(DIST)
