# Catalog of the archive, from the metadata of every piece and the data
# files of the project.  Any website generator reads this one file, and the
# site publishes it as catalog.json for other programs.
#
# Input: an array with the metadata of each piece, as engrave-piece writes
# it.  Named arguments: $lilypond; $composers, an array that holds
# datafiles/composers.toml converted to JSON, as --slurpfile reads it; and
# the text of the other data files as $instruments, $styles, and
# $collections.
#
# The catalog gives each composer the name that the website shows in
# composers, and the fields of its entry in datafiles/composers.toml in
# composerDetails.  Names of an instrument or a style that differ only in
# case or punctuation take the spelling that most pieces use.

# Year of birth or death of a composer, as the shown name writes it
def year($side):
  if has($side) then
    .[$side] as $year
    | .["\($side)-approx"] as $approx
    | (if $approx == "century" then "\($year / 100 | floor)??" else "\($year)" end)
      + (.["\($side)-alt"] as $alt
        | if $alt == null then ""
          # Last two digits of another year in the same century, as in 1582/83
          elif ($alt / 100 | floor) == ($year / 100 | floor) then "/\($alt % 100 + 100 | tostring | .[1:])"
          else " or \($alt)"
          end)
    | if $approx == "circa" then "c." + .
      elif $approx == "uncertain" then . + "?"
      else .
      end
  else
    "?"
  end;

# Name of a composer as the website shows it, from its entry in
# datafiles/composers.toml: the name, then the real name behind a pseudonym
# and the dates, each in parentheses, with an en dash between the years
def display:
  .name
  + (if has("real-name") then " (\(.["real-name"]))" else "" end)
  + if .undated then ""
    elif has("floruit") then
      " (fl. \(if .["floruit-approx"] == "circa" then "c." else "" end)\(.floruit | map(tostring) | join("\u2013")))"
    else " (\(year("born"))\u2013\(if .living then "" else year("died") end))"
    end;

# Instruments of a piece, from the list in its header separated by commas.
# A comma inside parentheses, as in Voice (Soprano, Alto), stays in its
# name.
def instruments_of:
  .instrument // ""
  | [splits(",(?![^(]*\\))")]
  | map(gsub("^\\s+|\\s+$"; "") | select(length > 0));

# Key of a name of an instrument or a style, which names that differ only
# in case or punctuation share, such as Piano and piano, or Cello and
# 'Cello.  The website gives each key one page.
def spelling_key:
  ascii_downcase | gsub("[^a-z0-9]+"; "-") | ltrimstr("-") | rtrimstr("-");

# Spelling of each name in the input, an array with one name for each use,
# as an object: the spelling that most uses of its key take
def spellings:
  group_by(spelling_key)
  | map((group_by(.) | max_by(length) | .[0]) as $spelling
    | unique | map({key: ., value: $spelling}))
  | add // []
  | from_entries;

$composers[0] as $entries
| ($entries | map_values(display)) as $names
| ($collections | split("\n") | map(
    select(length > 0)
    | capture("^(?<key>[^:]+):\\s*(?<title>.*):(?<ids>[0-9, ]*)$")
    | .ids |= (split(",") | map(select(test("[0-9]")) | tonumber))
  )) as $collections
# Pieces that engraved.  The first directory of a piece is the key of its
# composer, which the header may leave out, as it may leave out the title.
| (map(
    select(.status == "ok")
    | . + {composer: (.path | split("/")[0]), title: (.title // .name), instruments: instruments_of}
  ) | sort_by(.path)) as $engraved
| ([$engraved[] | .instruments[]] | spellings) as $instrument_spellings
| ([$engraved[] | .style // empty] | spellings) as $style_spellings
| ($engraved | map(
    .instruments |= map($instrument_spellings[.])
    | if .style then .style |= $style_spellings[.] else . end
  )) as $ok
| ($ok | map(.composer) | unique) as $keys
| {
    lilypond: $lilypond,
    count: ($ok | length),
    failed: (map(select(.status != "ok") | .path) | sort),
    composers: ($keys | map({key: ., value: ($names[.] // .)}) | from_entries),
    composerDetails: ($keys | map(select($entries[.]) | {key: ., value: $entries[.]}) | from_entries),
    styles: ($ok | map(.style // empty) | unique),
    instruments: ($ok | map(.instruments[]) | unique),
    collections: $collections,
    pieces: ($ok | map(
      . as $piece
      | . + {
          composerName: ($names[.composer] // .composer),
          collections: [$collections[] | select(.ids | index($piece.id // -1)) | .key]
        }
      | del(.seconds, .warnings, .maintainerEmail)
    ))
  }
