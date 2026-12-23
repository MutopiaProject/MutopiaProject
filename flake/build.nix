{ lib, ... }:
{
  perSystem =
    { config, pkgs, ... }:
    let
      # Crates of site/wasm, which cargoSetupHook gives Cargo in the
      # sandbox, where it cannot download them
      cargoDeps = pkgs.rustPlatform.importCargoLock { lockFile = ../site/wasm/Cargo.lock; };

      # SoundFont with which the players of the website synthesize the MIDI
      # files
      soundfont = "${pkgs.soundfont-generaluser-gs}/share/soundfonts/GeneralUser-GS.sf2";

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
        # Rust, which compiles the scripts of the website in site/wasm to
        # WebAssembly and links them with lld, wasm-bindgen, which writes
        # their JavaScript glue, and wasm-opt from Binaryen, which
        # optimizes the modules.  wasm-bindgen-cli has the version of the
        # wasm-bindgen crate in site/wasm/Cargo.lock.
        pkgs.cargo
        pkgs.rustc
        pkgs.lld
        pkgs.wasm-bindgen-cli_0_2_130
        pkgs.binaryen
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

          nativeBuildInputs = programs ++ [ pkgs.rustPlatform.cargoSetupHook ];
          inherit cargoDeps;
          cargoRoot = "site/wasm";
          env.SOUNDFONT = soundfont;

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

      # Clippy on the scripts of the website and the synthesizer of their
      # player, which fails on a warning, and their tests, which run on the
      # build platform
      checks.scripts = pkgs.stdenv.mkDerivation {
        name = "mutopia-scripts";
        src = lib.fileset.toSource {
          root = ../site/wasm;
          fileset = ../site/wasm;
        };
        nativeBuildInputs = [
          pkgs.cargo
          pkgs.clippy
          pkgs.rustc
          pkgs.rustPlatform.cargoSetupHook
        ];
        inherit cargoDeps;
        buildPhase = ''
          cargo clippy --locked --workspace --target=wasm32-unknown-unknown -- --deny warnings
          cargo clippy --locked --workspace --tests -- --deny warnings
          cargo test --locked --workspace
        '';
        installPhase = ''
          touch $out
        '';
      };

      # Server of "make serve" and Clippy besides
      shell.packages = programs ++ [
        pkgs.miniserve
        pkgs.clippy
      ];
      shell.env.SOUNDFONT = soundfont;
    };
}
