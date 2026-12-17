# Books of the collections, included by the Makefile at the root.
#
# A collection KEY with a file collections/KEY/book.ly has a book, a
# LilyPond book of score files of its pieces, which collections/book.ily
# describes.  build-aux/engrave-book.sh engraves it from the copies of the
# pieces that LilyPond compiled, in $(LY), into $(BUILD)/books/KEY as
# KEY-a4.pdf and KEY-let.pdf, with its metadata in $(BUILD)/books/KEY.scm
# and the messages of LilyPond in $(BUILD)/books/KEY.log.  The metadata is
# the target, and it depends on the metadata of each piece whose score
# files the book names, so a book is engraved again when one of its pieces
# is, or when its files or the engraving script change.  A book whose
# pieces are not all among the pieces of the build, as with PIECES_UNDER,
# is left out.  A book that LilyPond fails on is recorded as failed in its
# metadata and the build goes on; "make check-books" lists the failures.

BOOKS_DIR := $(BUILD)/books

# Keys of the collections that have a book
BOOK_KEYS := $(patsubst collections/%/book.ly,%,$(wildcard collections/*/book.ly))

# Pieces of the book of the collection $(1): the piece of each score file
# that it names with \piece, which is the directory above the -lys
# directory of the file, if any, or else its directory, as
# build-aux/list-pieces.sh finds it
book-pieces = $(shell sed --quiet --regexp-extended \
  --expression='s;^[[:space:]]*\\piece[[:space:]]+"([^"]*)".*;\1;' --expression=T \
  --expression='s;/[^/]*$$;;' --expression='s;(^|/)[^/]*-lys(/.*)?$$;;' --expression=p \
  collections/$(1)/book.ly)

# Books whose pieces are all among the pieces of the build, and in a build
# of every piece, the books that name a score file of no piece
BOOKS := $(foreach k,$(BOOK_KEYS),$(if $(filter-out $(PIECES),$(call book-pieces,$(k))),,$(k)))
ifeq ($(strip $(PIECES_UNDER))$(SHARD),1/1)
BOOKS_OUTSIDE := $(filter-out $(BOOKS),$(BOOK_KEYS))
endif
BOOK_META := $(BOOKS:%=$(BOOKS_DIR)/%.scm)

define book-rule
$(BOOKS_DIR)/$(1).scm: collections/$(1)/book.ly collections/book.ily build-aux/engrave-book.sh build-aux/piece-files.sh \
		       $(patsubst %,$(META)/%.scm,$(call book-pieces,$(1)))
	@build-aux/engrave-book.sh $(1) $(BOOKS_DIR)/$(1) $$@ $(BOOKS_DIR)/$(1).log $(LY)
endef
$(foreach k,$(BOOKS),$(eval $(call book-rule,$(k))))

.PHONY: books
books: $(BOOK_META) ## Engrave the books of the collections into $(BUILD)/books

# engrave-book.sh writes the status of a book on a line of its own
.PHONY: check-books
check-books: $(BOOK_META) ## Fail if a book did not engrave or names a score file of no piece, listing them
	@mkdir --parents -- $(BOOKS_DIR)
	@{ $(foreach k,$(BOOKS_OUTSIDE),printf '%s: names a score file of no piece\n' '$(k)';) \
	   $(foreach k,$(BOOKS),awk '$$0 == " (status . failed)" { print "$(k): see $(BOOKS_DIR)/$(k).log" }' $(BOOKS_DIR)/$(k).scm;) \
	   true; } >$(BOOKS_DIR)/failed.txt
	@build-aux/report-failures.sh $(BOOKS_DIR)/failed.txt $(words $(BOOKS) $(BOOKS_OUTSIDE)) 'books failed'
