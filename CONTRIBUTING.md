# Contributing to the Mutopia Project

The [wiki](https://github.com/MutopiaProject/MutopiaProject/wiki)
describes how to contribute through GitHub.  The
[contribution page](http://www.mutopiaproject.org/contribute.html) on the
website describes how to submit music by email.

## Commit messages

Write the subject line as `area: description`, as in the Linux kernel and
Nixpkgs.  Keep the subject to about 72 characters.

### Area

The area is the deepest directory that contains every file the commit
changes.  Paths under `ftp/` are written relative to `ftp/`.  All other
paths are written relative to the repository root.

| Files changed                   | Area              | Example                                                         |
|---------------------------------|-------------------|-----------------------------------------------------------------|
| One piece                       | Piece directory   | `BachJS/BWV776/bach-invention-05: fix left-hand note in bar 17` |
| Several pieces in one opus      | `Composer/Opus`   | `BurgmullerJFF/O100: update to LilyPond 2.24`                   |
| Several pieces by one composer  | `Composer`        | `BrownCJ: update maintainerWeb`                                 |
| Pieces by several composers     | `treewide`        | `treewide: remove \pointAndClickOff`                            |
| Files outside `ftp/`            | Directory or file | `datafiles: add collection to collections.dat`                  |

The area ends at the piece directory and never includes a `-lys` directory or a
file name.  For example, the area for
`ftp/ChopinFF/O23/chopin-op23-ballade-1/chopin-op23-ballade-1-lys/chopin-op23-ballade-1-defs.ly`
is `ChopinFF/O23/chopin-op23-ballade-1`.

Directory names are copied exactly, including case, and are not
abbreviated or translated.  If the subject is too long, shorten the
description.  A new piece uses the directory that the commit creates for
it.  The area is the path that `git log -- ftp/<area>` accepts.

A commit whose files belong to two unrelated areas, such as a new piece
and its entry in `datafiles/collections.dat`, is split into two commits.

### Description

The description begins with a lowercase verb in the imperative mood and
has no final period.  A commit that adds a new piece uses the
description `init`, as Nixpkgs does for a new package, because the area
already names the piece.

- New piece: `Hulak-ArtemovskyS/StoitYavirNadVodoiu: init`
- Note correction:
  `BurgmullerJFF/O100/25EF-01: move octave mark before duration in bar 9`
- LilyPond update: `ChopinFF/O23/chopin-op23-ballade-1: update to LilyPond 2.24`

The commit body states what changed and cites the source edition, with
the page or bar number.

### Pull requests

Pull request titles use the same format.  A squash merge uses the pull
request title as the commit subject.  A pull request that adds several
pieces keeps one `init` commit per piece and is merged by rebasing
instead of squashing.

## Large language models

Contributions made with the assistance of a large language model (LLM)
are accepted, and disclosure is not required.  A contributor who chooses
to disclose LLM assistance adds the following trailer to the commit
message:

    Assisted-by: LLM

The trailer does not name a specific model or tool.
