# Catalog of the archive, from the metadata of every piece and the data
# files of the project.  Any website generator reads this one file, and the
# site publishes it as catalog.json for other programs.
#
# Input: an array with the metadata of each piece, as engrave-piece writes
# it.  Named arguments: $lilypond, and the text of the data files as
# $composers, $instruments, $styles, and $collections.

# Data file of key and name on alternate lines, as an object
def pairs:
  split("\n") | map(select(length > 0)) as $lines
  | [range(0; $lines | length; 2) | {key: $lines[.], value: $lines[. + 1]}]
  | from_entries;

($composers | pairs) as $names
| ($collections | split("\n") | map(
    select(length > 0)
    | capture("^(?<key>[^:]+):\\s*(?<title>.*):(?<ids>[0-9, ]*)$")
    | .ids |= (split(",") | map(select(test("[0-9]")) | tonumber))
  )) as $collections
# Pieces that engraved.  The first directory of a piece is the key of its
# composer, which the header may leave out, as it may leave out the title.
| (map(
    select(.status == "ok")
    | . + {composer: (.path | split("/")[0]), title: (.title // .name)}
  ) | sort_by(.path)) as $ok
| {
    lilypond: $lilypond,
    count: ($ok | length),
    failed: (map(select(.status != "ok") | .path) | sort),
    composers: ($ok | map(.composer) | unique | map({key: ., value: ($names[.] // .)}) | from_entries),
    styles: ($ok | map(.style // empty) | unique),
    instruments: ($ok | map(.instrument // "" | split(",")[] | gsub("^\\s+|\\s+$"; "") | select(length > 0)) | unique),
    collections: $collections,
    pieces: ($ok | map(
      . as $piece
      | . + {
          composerName: ($names[.composer] // .composer),
          instruments: (.instrument // "" | split(",") | map(gsub("^\\s+|\\s+$"; "") | select(length > 0))),
          collections: [$collections[] | select(.ids | index($piece.id // -1)) | .key]
        }
      | del(.seconds, .warnings, .maintainerEmail)
    ))
  }
