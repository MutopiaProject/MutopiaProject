# The Mutopia Project

The Mutopia Project offers sheet music based on editions in the public domain.
Volunteers typeset the music with [LilyPond](https://lilypond.org/), and the
whole archive is free to download from
[mutopiaproject.org](https://www.mutopiaproject.org/).

This repository holds the LilyPond source of every piece.  The manual in `doc/`
covers contributing, engraving, the development environment, and the layout of
the repository.  `make --directory=doc` builds it into `doc/build/` as Info and
HTML with makeinfo from GNU Texinfo, and `make --directory=doc pdf` builds a PDF
with TeX.  Alternatively, `nix build .#manual` builds all three with Nix, which
provides the dependencies.
