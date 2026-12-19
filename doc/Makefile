# SPDX-License-Identifier: GPL-3.0-or-later
#
# Build of this manual into build/ with GNU Texinfo: Info and HTML with
# makeinfo, and PDF with texi2pdf, which needs TeX.  makeinfo reports a
# broken reference or menu as a warning and still succeeds, so a build or
# check that warns fails here.  Each translation, which po4a writes from
# its PO file in po/ (po4a.cfg), gets an HTML manual in build/LANG/.

TEXI := $(wildcard *.texi)
LANGUAGES := $(basename $(notdir $(wildcard po/*.po)))

# Run of makeinfo on the manual with the options $(1), which fails if
# makeinfo prints a message
run-makeinfo = messages=$$(makeinfo $(1) mutopia.texi 2>&1 >/dev/null); \
  status=$$?; \
  if [ -n "$$messages" ]; then printf '%s\n' "$$messages" >&2; status=1; fi; \
  exit $$status

.PHONY: all
all: build/mutopia.info build/mutopia.html $(LANGUAGES:%=build/%/mutopia.html)

.PHONY: pdf
pdf: build/mutopia.pdf

# Check of the manual, which writes no output
.PHONY: check
check:
	$(call run-makeinfo,--output=/dev/null)

.PHONY: clean
clean:
	rm -rf -- build

# Update of po/mutopia.pot and the PO files from the Texinfo files, after
# which the new and changed text of each PO file awaits its translation
.PHONY: update-po
update-po:
	po4a --no-translations po4a.cfg

# Output of a failed build is removed
.DELETE_ON_ERROR:

# Options of makeinfo for each format.  The HTML page declares its
# language $(1), which makeinfo leaves out.
lang_option = --set-customization-variable HTML_ROOT_ELEMENT_ATTRIBUTES='lang="$(1)"'
info_options :=
html_options := $(call lang_option,en)

build/mutopia.info build/mutopia.html: build/mutopia.%: $(TEXI)
	mkdir -p -- build
	$(call run-makeinfo,--$* --no-split $($*_options) --output=$@)

# Auxiliary files of TeX go to build/mutopia.t2d/
build/mutopia.pdf: $(TEXI)
	mkdir -p -- build
	cd build && texi2pdf --batch --quiet --build=tidy ../mutopia.texi

# Texinfo files of the translations, beside a copy of the license.  po4a
# leaves a file whose text has not changed as it is, so the recipe touches
# the main file of each translation, on which its HTML manual depends.
ifneq ($(LANGUAGES),)
$(LANGUAGES:%=build/%/mutopia.texi) &: po4a.cfg $(wildcard po/*.po) $(TEXI)
	po4a --no-update --force po4a.cfg
	$(foreach l,$(LANGUAGES),cp -- fdl.texi build/$(l)/;)
	touch -- $(LANGUAGES:%=build/%/mutopia.texi)
endif

# HTML manual of a translation, such as build/zh_CN/mutopia.html in zh-CN,
# which makeinfo builds in its directory, since it looks for an included
# file in the current directory first
build/%/mutopia.html: build/%/mutopia.texi
	cd build/$* && $(call run-makeinfo,--html --no-split $(call lang_option,$(subst _,-,$*)) --output=mutopia.html)
