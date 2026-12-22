{ lib, ... }:
{
  perSystem =
    { config, pkgs, ... }:
    let
      # Programs that the Makefile at the root runs
      programs = [
        config.packages.lilypond
        pkgs.zip
        # Website generator, written in Guile, which runs site/catalog.scm
        # too.  The setup hook of guile sets GUILE_LOAD_PATH.
        pkgs.guile
        pkgs.haunt
        # Emacs, whose Modus themes give the colors of the website to
        # site/modus.el
        pkgs.emacs-nox
        # Search index of the website
        pkgs.pagefind
        # makeinfo, which builds the manual on the website, and po4a with
        # gettext, which writes its translations
        pkgs.texinfo
        pkgs.po4a
        pkgs.gettext
      ];

      # Engraved archive and website, built by the Makefile at the root
      # into result/.  Every step of the build is in the Makefile; this
      # derivation provides its programs and runs it in the sandbox.
      #
      # pieces limits the build and its source to these directories under
      # ftp/, such as BachJS/BWV772, so that a change elsewhere does not
      # rebuild it.  An empty list builds every piece.  A piece whose
      # symbolic links lead into another directory, as the -lys
      # directories of HaydnFJ/O76/op76-n2 to op76-n6 lead into op76-n1,
      # needs that directory in the list as well.
      website = lib.makeOverridable (
        {
          pieces ? [ ],
        }:
        pkgs.stdenvNoCC.mkDerivation {
          name = "mutopia-website";

          src = lib.fileset.toSource {
            root = ../.;
            fileset = lib.fileset.unions (
              [
                ../Makefile
                ../build-aux
                ../catalog
                ../collections
                # Manual without what its build writes into doc/build/,
                # which a source outside a git checkout has
                (lib.fileset.difference ../doc (lib.fileset.maybeMissing ../doc/build))
                ../site
                ../ftp/ftp.mk
              ]
              ++ (if pieces == [ ] then [ ../ftp ] else map (piece: ../ftp + "/${piece}") pieces)
            );
          };

          nativeBuildInputs = programs;

          __structuredAttrs = true;
          strictDeps = true;
          enableParallelBuilding = true;
          makeFlags = [
            "prefix=${placeholder "out"}"
          ]
          ++ lib.optional (pieces != [ ]) "PIECES_UNDER=${lib.concatStringsSep " " pieces}";
          # "make check" fails on a failed piece, which only a build of
          # chosen pieces can promise not to have
          doCheck = pieces != [ ];
          checkTarget = "check";
          # Static files, with nothing to patch or strip
          dontFixup = true;

          postPatch = ''
            patchShebangs build-aux
          '';

          # LilyPond and Fontconfig cache the fonts under HOME
          preBuild = ''
            export HOME=$TMPDIR
          '';
        }
      ) { };
    in
    {
      packages.default = website;

      # Build of a few pieces that cover a single file, -lys directories,
      # several scores, conversion from an older LilyPond, the Mutopia
      # footer, and Cyrillic lyrics, with the website around them
      checks.website = website.override {
        pieces = [
          "AbtF/Vocalise1"
          "AlkanCV/O75/toccatina"
          "Anonymous/gimo-359"
          "BachJS/BWV776/bach-invention-05"
          "KopylovA/kopylov-gladsome-light"
        ];
      };

      # Server of "make serve" besides
      shell.packages = programs ++ [ pkgs.miniserve ];
    };
}
