# Formatter of the Texinfo files, which have no formatter of their own.  It
# fills each paragraph to 72 columns, as in the manuals of GNU Emacs and
# glibc, and puts two spaces after a sentence that ends with two spaces or
# at the end of a line, as Emacs does.  It keeps the line breaks of an
# environment such as example and the lines that begin with an @-command
# without braces or call a macro that the file defines, since it does not
# expand macros.  It also removes trailing whitespace and the blank lines at
# the end.  It runs with --characters-as-bytes, so that its output does not
# depend on the locale, and counts a UTF-8 character as one column.

BEGIN {
  width = 72
  # Environments whose line breaks are kept
  keep = "^(detailmenu|direntry|display|displaymath|docbook|example|" \
    "flushleft|flushright|format|html|ignore|latex|linemacro|lisp|macro|" \
    "menu|multitable|rmacro|smalldisplay|smallexample|smallformat|" \
    "smalllisp|tex|titlepage|verbatim|xml)$"
}

BEGINFILE {
  env = ""
  depth = 0
  bye = 0
  open = 0
  more = 0
  blanks = 0
  n = 0
  macros = ""
  calls = ""
}

{ sub(/[[:blank:]\r]+$/, "") }

# Blank lines, held back so that those at the end are dropped
/^$/ {
  fill()
  open = 0
  more = 0
  blanks++
  next
}

{
  for (; blanks > 0; blanks--)
    print ""
}

# Lines after @bye
bye {
  print
  next
}

# Lines of an environment whose line breaks are kept
env != "" {
  print
  if ($0 ~ "^[[:blank:]]*@end[[:blank:]]+" env "([[:blank:]]|$)")
    depth--
  else if ($0 ~ "^[[:blank:]]*@" env "([[:blank:]]|$)")
    depth++
  if (depth == 0)
    env = ""
  next
}

# Lines that continue a kept line, after @ at the end of a line or inside
# braces that it opens
more {
  print
  carry()
  next
}

# Lines that begin with an @-command without braces or \input, and lines
# with a macro call, @image, @verb, or a comment after text, whose line
# breaks or spaces matter
/^[[:blank:]]*@[[:alpha:]]+([^[:alpha:]{]|$)/ || /^\\input/ ||
(calls != "" && $0 ~ calls) || /@(image|verb)\{/ ||
/[^@](@@)*@c(omment)?([[:blank:]]|$)/ {
  fill()
  print
  carry()
  if (match($0, /^[[:blank:]]*@[[:alpha:]]+/)) {
    command = substr($0, RSTART, RLENGTH)
    sub(/^[[:blank:]]*@/, "", command)
    if (command ~ keep) {
      env = command
      depth = 1
    } else if (command == "bye")
      bye = 1
    # Names of the macros, aliases, and new highlighting commands
    if (command ~ /^(alias|definfoenclose|linemacro|macro|rmacro)$/ &&
        match($0, /@[[:alpha:]]+[[:blank:]]+[[:alnum:]_-]+/)) {
      name = substr($0, RSTART, RLENGTH)
      sub(/^@[[:alpha:]]+[[:blank:]]+/, "", name)
      macros = macros == "" ? name : macros "|" name
      calls = "@(" macros ")([^[:alnum:]_-]|$)"
    }
  }
  next
}

# Prose, which continues the paragraph unless its indentation changes
{
  match($0, /^[[:blank:]]*/)
  if (n > 0 && substr($0, 1, RLENGTH) != indent)
    fill()
  indent = substr($0, 1, RLENGTH)
  line = substr($0, RLENGTH + 1)
  # @ followed by a space is a command, so the space stays in the word
  while ((joined = gensub(/(^|[^@])((@@)*@) /, "\\1\\2\001", 1, line)) != line)
    line = joined
  count = split(line, words, /[[:blank:]]+/, gaps)
  for (i = 1; i <= count; i++) {
    word[++n] = words[i]
    # Whether a sentence ends after the word
    stop[n] = words[i] ~ /[.?!][]})"']*$/ &&
      (i == count || length(gaps[i]) > 1)
    # Whether a line break follows the word: after @* and after @ at the end
    # of a line, which is a command as well
    brk[n] = words[i] ~ /(^|[^@])(@@)*@\*$/ ||
      (i == count && words[i] ~ /(^|[^@])(@@)*@$/)
  }
}

ENDFILE {
  fill()
}

# Whether the next line continues a kept line
function carry(   i, c) {
  for (i = 1; i <= length($0); i++) {
    c = substr($0, i, 1)
    if (c == "@")
      i++
    else if (c == "{")
      open++
    else if (c == "}" && open > 0)
      open--
  }
  more = open > 0 || /(^|[^@])(@@)*@$/
}

# Number of columns of a string, which counts a UTF-8 character as one
function columns(s) {
  return length(s) - gsub(/[\200-\277]/, "", s)
}

# Output of the paragraph, filled.  A word that would read as an @-command
# without braces at the start of a line stays on the line before it.
function fill(   out, gap, i) {
  if (n == 0)
    return
  out = indent word[1]
  for (i = 2; i <= n; i++) {
    gap = stop[i - 1] ? "  " : " "
    if (brk[i - 1] || (columns(out gap word[i]) > width &&
                       word[i] !~ /^@[[:alpha:]]+([^[:alpha:]{]|$)/)) {
      emit(out)
      out = indent word[i]
    } else
      out = out gap word[i]
  }
  emit(out)
  n = 0
}

function emit(s) {
  gsub(/\001/, " ", s)
  print s
}
