# The Mutopia Project

The Mutopia Project offers sheet music based on editions in the public domain.
Volunteers typeset the music with [LilyPond](https://lilypond.org/), and the
whole archive is free to download from
[mutopiaproject.org](https://www.mutopiaproject.org/).

This repository holds the LilyPond source of every piece and the tooling that
engraves the pieces and builds the website.  To contribute, read
[doc/contributing.texi](doc/contributing.texi).  The rest of the
[manual](doc/mutopia.texi), written in Texinfo, covers the development
environment and the build, and `nix build .#manual` builds it as Info and HTML.
