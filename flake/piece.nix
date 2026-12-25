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
          pkgs.findutils
          pkgs.git
          pkgs.gnugrep
          pkgs.gnused
          pkgs.python3Packages.python-ly
        ];
        runtimeEnv = {
          LILYPOND_VERSION = lilypond.version;
          PIECE_FILES = "${../build-aux/piece-files.sh}";
        };
        text = builtins.readFile ./piece.sh;
        # Not following PIECE_FILES, which treefmt checks on its own
        excludeShellChecks = [ "SC1091" ];
      };

      # Files of the catalog that give the composers of the headers that
      # name only the key of one, the typesetters of the headers that name
      # their keys, and the footer of the pieces
      catalog = lib.fileset.toSource {
        root = ../catalog;
        fileset = lib.fileset.unions [
          ../catalog/composers.ily
          ../catalog/composers.scm
          ../catalog/footer.ily
          ../catalog/schema.scm
          ../catalog/typesetters.ily
          ../catalog/typesetters.scm
        ];
      };

      # Engraving of the piece at a path under ftp/ from a copy of its files
      # and of the catalog, by piece engrave.  The piece is at SUBDIR in SRC,
      # whose symbolic links the copy follows.
      engrave =
        path: src: subdir:
        pkgs.runCommandLocal "engraved-${lib.strings.sanitizeDerivationName (baseNameOf path)}"
          {
            nativeBuildInputs = [ piece ];
            inherit catalog src;
          }
          ''
            # LilyPond and Fontconfig cache the fonts under HOME
            export HOME=$TMPDIR
            cp --recursive --no-preserve=mode "$catalog" catalog
            mkdir --parents "$(dirname -- ftp/${lib.escapeShellArg path})"
            cp --recursive --dereference --no-preserve=mode "$src"${lib.escapeShellArg subdir} \
              ftp/${lib.escapeShellArg path}
            piece engrave --output="$TMPDIR/out" ftp/${lib.escapeShellArg path}
            mv "$TMPDIR/out/"${lib.escapeShellArg path} "$out"
          '';

      isSource =
        name:
        lib.any (lib.flip lib.hasSuffix name) [
          ".ly"
          ".ily"
        ];

      # Directories under ftp/ as nested attributes, whose leaves are the
      # pieces: the directories that hold LilyPond files or a -lys
      # directory, as piece finds them.  A -lys directory that is a
      # symbolic link, as in HaydnFJ/O76, points into a sibling piece, so
      # the copy of such a piece holds its parent directory.
      tree =
        path: dir:
        let
          entries = builtins.readDir dir;
          isPiece = lib.any (
            name:
            lib.elem entries.${name} [
              "directory"
              "symlink"
            ]
            && lib.hasSuffix "-lys" name
            || entries.${name} == "regular" && isSource name
          ) (lib.attrNames entries);
          linked = lib.elem "symlink" (lib.attrValues entries);
        in
        if isPiece && linked then
          engrave path (builtins.path {
            path = dir + "/..";
            name = "pieces";
          }) "/${baseNameOf path}"
        else if isPiece then
          engrave path (builtins.path {
            path = dir;
            name = "piece";
          }) ""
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
              pkgs.git
              pkgs.python3Packages.python-ly
            ];
          }
          ''
            export HOME=$TMPDIR
            export SERIES=${lib.versions.majorMinor lilypond.version}
            bash ${./piece-test.sh}
            touch "$out"
          '';

      # Engraving of a piece in the Nix sandbox, as nix build runs it
      checks.piece-build = engrave "Test/scale" (pkgs.writeTextDir "scale.ly" ''
        \version "${lilypond.version}"
        { c'4 d' e' f' }
      '') "";
    };
}
