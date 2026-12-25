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
my %translations = (
  'zh_CN' => {
    'Table of Contents' => {'contents section heading' => '目录'},
    'Table of contents' => {'Contents direction description' => '目录'},
    'Contents' => {'Contents direction string' => '目录'},
    'Next' => {'NodeNext direction string' => '下一节'},
    'Previous' => {'NodePrev direction string' => '上一节'},
    'Up' => {'NodeUp direction string' => '上一级'},
    'Appendix {number} {section_title}' =>
      {'' => '附录 {number} {section_title}'},
  },
  'eo' => {
    'Table of Contents' => {'contents section heading' => 'Enhavtabelo'},
    'Table of contents' => {'Contents direction description' => 'Enhavtabelo'},
    'Contents' => {'Contents direction string' => 'Enhavo'},
    'Next' => {'NodeNext direction string' => 'Sekva'},
    'Previous' => {'NodePrev direction string' => 'Antaŭa'},
    'Up' => {'NodeUp direction string' => 'Supra'},
    'Appendix {number} {section_title}' =>
      {'' => 'Aldono {number} {section_title}'},
  },
);

texinfo_register_formatting_function(
  'format_translate_message',
  sub {
    my ($converter, $string, $lang, $context) = @_;
    return $translations{$lang // ''}{$string}{$context // ''} // $string;
  });

1;
