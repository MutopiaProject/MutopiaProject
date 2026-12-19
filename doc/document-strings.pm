# SPDX-License-Identifier: GPL-3.0-or-later
#
# Init file of makeinfo with its own words, such as Next and Table of
# Contents, in the document language of a translation of this manual.
# GNU Texinfo translates them with gettext, which needs a locale other
# than C that the Nix sandbox lacks, and it has no Chinese translation of
# them.  A word without an entry here for its language and its context
# stays in English.

use strict;
use utf8;

# Words by language, by English text, and by the context that makeinfo
# gives them
my %translations = ();

texinfo_register_formatting_function(
  'format_translate_message',
  sub {
    my ($converter, $string, $lang, $context) = @_;
    return $translations{$lang // ''}{$string}{$context // ''} // $string;
  });

1;
