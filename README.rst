The Mutopia Project
===================

The Mutopia Project offers sheet music based on editions in the public
domain. All sheet music is written in `LilyPond
<http://lilypond.org>`_ by volunteers and the entire archive is openly
available for download. If you are new to the project please visit
`MutopiaProject.org <http://www.mutopiaproject.org>`_ and browse the
sheet music.

This GITHUB repository is made available to promote this volunteer
effort. There is a
`wiki <https://github.com/MutopiaProject/MutopiaProject/wiki>`_
available if you are interested in contributing using GITHUB.
Please see the main website
`contribution page <http://www.mutopiaproject.org/contribute.html>`_ for
information on how to submit by email if you are not comfortable with GITHUB.

Development environment
-----------------------

The `Nix <https://nixos.org>`_ flake at the root of this repository is a
convenience for setting up an environment, not a requirement.  Any
installation of LilyPond is sufficient to contribute.

The flake provides an up-to-date release of LilyPond, with the TeX Gyre
text fonts that the official LilyPond binaries bundle.  ``nix develop``
enters a shell with LilyPond and its tools, such as ``convert-ly``.  With
`direnv <https://direnv.net>`_, ``direnv allow`` loads the shell on entry
to the repository.

``nix flake check`` tests the tooling and checks that it and the Markdown
files are formatted, and ``nix fmt`` formats them.  The music is left as
its contributors wrote it.

For each pull request, GitHub Actions runs ``lint-commits``, which checks
that every commit subject has the form ``area: description`` and that no
commit is a merge or a fixup.  ``lint-commits origin/master``, in the
shell, runs the same check on a local branch.

The shell also provides ``ly`` from `python-ly
<https://github.com/frescobaldi/python-ly>`_, the library behind
Frescobaldi, which formats LilyPond files.  ``ly -i reformat FILE``
reindents a file in place, breaks lines at braces, and removes trailing
whitespace, without changing the music.  Its use is optional, and nothing
checks it.  It can rewrite a large part of an existing file and converts
CRLF line endings to LF, so it is best applied to new pieces rather than
to corrections.

Engraving and upgrading pieces
------------------------------

The shell provides ``piece``, which ``nix run .#piece --`` also runs.  It
writes PDF and MIDI files to ``engraved/``.  A path names a piece, a file
of one, or a directory such as a composer or an opus. ::

  piece engrave ftp/BachJS/BWV776/bach-invention-05
  piece build ftp/BachJS/BWV776/bach-invention-05
  piece upgrade ftp/BurgmullerJFF/O100

``piece engrave`` runs LilyPond directly, which is faster but also sees the
fonts of the host.  ``piece build`` engraves each piece with ``nix build``
in the Nix sandbox, as GitHub Actions does, and so gives the most accurate
result.  Nix sees only the files that Git tracks.  The same build is
available without ``piece``, with the output linked at ``result``.  A
directory name that contains a dot is quoted. ::

  nix build .#ftp.BachJS.BWV776.bach-invention-05
  nix build '.#ftp.BachJS."Nun_komm.28"'

``piece upgrade`` converts every file of each piece to the release of
LilyPond in the flake with ``convert-ly``, and then engraves it.  The diff
and the PDFs need review before a commit, as ``convert-ly`` cannot convert
every construct and a converted piece can engrave differently.

Continuous integration
----------------------

For each pull request, GitHub Actions builds every changed piece that
declares the same stable series as the LilyPond in the flake, in the Nix
sandbox, and fails if LilyPond fails.  A changed piece that declares an
older version is reported and skipped, so that a correction to an old
piece does not require its upgrade.

Building a piece locally with ``nix build`` reproduces this result exactly
and is recommended, but it is not required: the PDFs of each run can be
downloaded from GitHub Actions as the ``engraved`` artifact.
