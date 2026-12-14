{ lib, ... }:
{
  perSystem =
    { config, pkgs, ... }:
    let
      # Programs that the Makefile at the root runs
      programs = [
        config.packages.lilypond
        pkgs.jq
        pkgs.zip
        # Website generator, written in Guile, and the JSON reader of
        # site/haunt.scm.  The setup hook of guile sets GUILE_LOAD_PATH.
        pkgs.guile
        pkgs.guile-json
        pkgs.haunt
        # Search index of the website
        pkgs.pagefind
      ];

      # Engraved archive and website, built by the Makefile at the root
      # into result/.  Every step of the build is in the Makefile; this
      # derivation provides its programs and runs it in the sandbox.
      #
      # pieces limits the build and its source to these directories under
      # ftp/, such as BachJS/BWV772, so that a change elsewhere does not
      # rebuild it.  An empty list builds every piece.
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
                ../datafiles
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

          # LilyPond caches its fonts under HOME, and finds no font
          # configuration in the sandbox but this one
          preBuild = ''
            export HOME=$TMPDIR
            export FONTCONFIG_FILE=$TMPDIR/fonts.conf
            cat >"$FONTCONFIG_FILE" <<EOF
            <?xml version="1.0"?>
            <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
            <fontconfig><cachedir>$TMPDIR/fontconfig</cachedir></fontconfig>
            EOF
          '';
        }
      ) { };
    in
    {
      packages.default = website;

      # Build of a few pieces that cover a single file, -lys directories,
      # several scores, and conversion from an older LilyPond, with the
      # website around them
      checks.website = website.override {
        pieces = [
          "AlkanCV/O75/toccatina"
          "Anonymous/gimo-359"
          "BachJS/BWV776/bach-invention-05"
        ];
      };

      # Server of "make serve" besides
      shell.packages = programs ++ [ pkgs.python3 ];
    };
}
