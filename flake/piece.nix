{ lib, ... }:
{
  perSystem =
    { config, pkgs, ... }:
    let
      inherit (config.packages) lilypond;

      piece = pkgs.writeShellApplication {
        name = "piece";
        runtimeInputs = [
          lilypond
          pkgs.coreutils
          pkgs.diffutils
          pkgs.dos2unix
          pkgs.findutils
          pkgs.git
          pkgs.gnugrep
          pkgs.gnused
        ];
        runtimeEnv.LILYPOND_VERSION = lilypond.version;
        text = builtins.readFile ./piece.sh;
      };

      # Font configuration with a writable cache and no fonts of the host,
      # which leaves only those of LilyPond
      fontsConf = ''
        cat >fonts.conf <<EOF
        <?xml version="1.0"?>
        <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
        <fontconfig><cachedir>$TMPDIR/fontconfig</cachedir></fontconfig>
        EOF
        export FONTCONFIG_FILE=$PWD/fonts.conf HOME=$TMPDIR
      '';

      # Engraving of the piece at a path under ftp/ from a copy of its files,
      # by piece engrave
      engrave =
        path: src:
        pkgs.runCommandLocal "engraved-${lib.strings.sanitizeDerivationName (baseNameOf path)}"
          {
            nativeBuildInputs = [ piece ];
            inherit src;
          }
          ''
            ${fontsConf}
            mkdir -p "$(dirname -- ftp/${lib.escapeShellArg path})"
            cp -r --no-preserve=mode "$src" ftp/${lib.escapeShellArg path}
            piece engrave -o "$TMPDIR/out" ftp/${lib.escapeShellArg path}
            mv "$TMPDIR/out/"${lib.escapeShellArg path} "$out"
          '';

      isSource =
        name:
        lib.any (lib.flip lib.hasSuffix name) [
          ".ly"
          ".ily"
          ".lyi"
          ".lyp"
          ".ily2"
        ];

      # Directories under ftp/ as nested attributes, whose leaves are the
      # pieces.  A piece is a directory that holds LilyPond files or a -lys
      # directory, as piece finds them.
      tree =
        path: dir:
        let
          entries = builtins.readDir dir;
          isPiece = lib.any (
            name:
            entries.${name} == "directory" && lib.hasSuffix "-lys" name
            || entries.${name} == "regular" && isSource name
          ) (lib.attrNames entries);
        in
        if isPiece then
          engrave path (
            builtins.path {
              path = dir;
              name = "piece";
            }
          )
        else
          lib.mapAttrs (name: _: tree (lib.removePrefix "/" "${path}/${name}") (dir + "/${name}")) (
            lib.filterAttrs (_: type: type == "directory") entries
          );
    in
    {
      packages.piece = piece;
      shell.packages = [ piece ];

      # Each piece, as in nix build .#ftp.BachJS.BWV776.bach-invention-05
      legacyPackages.ftp = tree "" ../ftp;

      # Upgrade and engraving of pieces in a scratch repository
      checks.piece =
        pkgs.runCommandLocal "piece-test"
          {
            nativeBuildInputs = [
              piece
              pkgs.dos2unix
              pkgs.git
            ];
          }
          ''
            ${fontsConf}
            export SERIES=${lib.versions.majorMinor lilypond.version}
            bash ${./piece-test.sh}
            touch "$out"
          '';

      # Engraving of a piece in the Nix sandbox, as nix build runs it
      checks.piece-build = engrave "Test/scale" (
        pkgs.writeTextDir "scale.ly" ''
          \version "${lilypond.version}"
          { c'4 d' e' f' }
        ''
      );
    };
}
