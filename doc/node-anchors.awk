# SPDX-License-Identifier: GPL-3.0-or-later
#
# Translation of a Texinfo file, the second file, with an anchor after
# each node line whose name the translation changes, named as the node in
# the English file, the first file.  A cross-reference in English text
# that has no translation yet names the English node, and the anchor
# leads it there.

# Node name of an @node line, with its spaces collapsed and trimmed as
# makeinfo does
function node_name(line) {
    line = substr(line, 7)
    gsub(/[ \t]+/, " ", line)
    gsub(/^ | $/, "", line)
    return line
}

# Node names of the English file, in order
FNR == NR {
    if (/^@node /)
        english[++n] = node_name($0)
    next
}

{ print }

# Anchor after a translated node line
/^@node / && node_name($0) != english[++i] {
    print "@anchor{" english[i] "}"
}
