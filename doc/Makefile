# SPDX-License-Identifier: GPL-3.0-or-later
#
# Build of this manual into build/ with GNU Texinfo: Info and HTML with
# makeinfo, and PDF with texi2pdf, which needs TeX.  makeinfo reports a
# broken reference or menu as a warning and still succeeds, so a build or
# check that warns fails here.  Each translation, which po4a writes from
# its PO file in po/ (po4a.cfg), gets an HTML manual in build/LANG/.
# Each output depends on this Makefile as well, so that a change to its
# recipe rebuilds it.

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

# Options of makeinfo for the translation $(1), such as zh_CN, whose HTML
# page declares its language, and in whose language document-strings.pm
# gives the words that makeinfo adds, such as Next.  makeinfo gives the
# body element the document language, which HTML does not allow with an
# underscore, unless BODY_ELEMENT_ATTRIBUTES is set.
translation_options = $(call lang_option,$(subst _,-,$(1))) \
  --set-customization-variable documentlanguage=$(1) \
  --set-customization-variable BODY_ELEMENT_ATTRIBUTES= \
  --init-file=$(CURDIR)/document-strings.pm

build/mutopia.info build/mutopia.html: build/mutopia.%: $(TEXI) Makefile
	mkdir -p -- build
	$(call run-makeinfo,--$* --no-split $($*_options) --output=$@)

# Auxiliary files of TeX go to build/mutopia.t2d/
build/mutopia.pdf: $(TEXI) Makefile
	mkdir -p -- build
	cd build && texi2pdf --batch --quiet --build=tidy ../mutopia.texi

# Texinfo files of the translations, beside a copy of the license.  After
# po4a writes them, node-anchors.awk adds an anchor with the English name
# of each node that a translation renames, which a cross-reference in
# text without a translation names.  The recipe rewrites every file, so
# the main file of each translation, on which its HTML manual depends,
# is newer than its prerequisites.
ifneq ($(LANGUAGES),)
$(LANGUAGES:%=build/%/mutopia.texi) &: po4a.cfg node-anchors.awk Makefile \
  $(wildcard po/*.po) $(TEXI)
	po4a --no-update --force po4a.cfg
	for lang in $(LANGUAGES); do \
	  for file in $(filter-out fdl.texi,$(TEXI)); do \
	    awk -f node-anchors.awk $$file build/$$lang/$$file > build/$$lang/$$file.tmp \
	      && mv -- build/$$lang/$$file.tmp build/$$lang/$$file || exit; \
	  done; \
	  cp -- fdl.texi build/$$lang/ || exit; \
	done
endif

# HTML manual of a translation, such as build/zh_CN/mutopia.html in zh-CN,
# which makeinfo builds in its directory, since it looks for an included
# file in the current directory first
build/%/mutopia.html: build/%/mutopia.texi document-strings.pm Makefile
	cd build/$* && $(call run-makeinfo,--html --no-split $(call translation_options,$*) --output=mutopia.html)
