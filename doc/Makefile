# SPDX-License-Identifier: GPL-3.0-or-later
#
# Build of this manual into build/ with GNU Texinfo: Info and HTML with
# makeinfo, and PDF with texi2pdf, which needs TeX.  makeinfo reports a
# broken reference or menu as a warning and still succeeds, so a build or
# check that warns fails here.  Each output depends on this Makefile as
# well, so that a change to its recipe rebuilds it.

TEXI := $(wildcard *.texi)

# Run of makeinfo on the manual with the options $(1), which fails if
# makeinfo prints a message
run-makeinfo = messages=$$(makeinfo $(1) mutopia.texi 2>&1 >/dev/null); \
  status=$$?; \
  if [ -n "$$messages" ]; then printf '%s\n' "$$messages" >&2; status=1; fi; \
  exit $$status

.PHONY: all
all: build/mutopia.info build/mutopia.html

.PHONY: pdf
pdf: build/mutopia.pdf

# Check of the manual, which writes no output
.PHONY: check
check:
	$(call run-makeinfo,--output=/dev/null)

.PHONY: clean
clean:
	rm -rf -- build

# Output of a failed build is removed
.DELETE_ON_ERROR:

# Options of makeinfo for each format.  The HTML page declares its
# language, which makeinfo leaves out.
info_options :=
html_options := --set-customization-variable HTML_ROOT_ELEMENT_ATTRIBUTES='lang="en"'

build/mutopia.info build/mutopia.html: build/mutopia.%: $(TEXI) Makefile
	mkdir -p -- build
	$(call run-makeinfo,--$* --no-split $($*_options) --output=$@)

# Auxiliary files of TeX go to build/mutopia.t2d/
build/mutopia.pdf: $(TEXI) Makefile
	mkdir -p -- build
	cd build && texi2pdf --batch --quiet --build=tidy ../mutopia.texi
