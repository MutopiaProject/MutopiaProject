# The Mutopia Project

The Mutopia Project offers sheet music based on editions in the public domain.
Volunteers typeset the music with [LilyPond](https://lilypond.org/), and the
whole archive is free to download from
[mutopiaproject.org](https://www.mutopiaproject.org/).

This repository holds the LilyPond source of every piece and the tooling that
engraves the pieces and builds the website.  The manual in `doc/` covers
contributing, engraving, MIDI output, the development environment, the build,
and the layout of the repository.  `make --directory=doc` builds it into
`doc/build/` as Info and HTML with makeinfo from GNU Texinfo, and as HTML
in each translation in `doc/po/`, which po4a with gettext writes.
`make --directory=doc pdf` builds a PDF with TeX.  Alternatively,
`nix build .#manual` builds all of them with Nix, which provides the
dependencies.
