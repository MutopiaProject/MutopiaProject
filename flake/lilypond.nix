{
  perSystem =
    { pkgs, ... }:
    let
      inherit (pkgs.lilypond) version;

      # LilyPond with the TeX Gyre fonts that its official binaries bundle.
      # Without them, the text of a score takes whichever font the host
      # provides, which changes the width of lyrics and markup and so the
      # spacing of the music.
      lilypond = pkgs.symlinkJoin {
        inherit (pkgs.lilypond) name version;
        meta = pkgs.lilypond.meta // {
          outputsToInstall = [ "out" ]; # Manual pages included
        };
        paths = [
          pkgs.lilypond
          pkgs.lilypond.man
        ];
        nativeBuildInputs = [ pkgs.makeWrapper ];
        postBuild = ''
          datadir=$out/share/lilypond/${version}
          ln --symbolic ${pkgs.gyre-fonts}/share/fonts/opentype/texgyre{cursor,heros,schola}-*.otf "$datadir/fonts/otf"
          # Only the engraver reads the fonts, and lilypond-book runs it
          wrapProgram "$out/bin/lilypond" --set LILYPOND_DATADIR "$datadir"
        '';
      };
    in
    {
      # Engraver of the website in build.nix
      packages.lilypond = lilypond;

      shell.packages = [
        lilypond
        pkgs.python3Packages.python-ly # ly command, which formats LilyPond files
      ];

      # Engraving of a short score with no warning, which shows that the
      # LilyPond of the shell runs on each system and finds its text fonts
      # without help from the host
      checks.lilypond =
        pkgs.runCommandLocal "lilypond-engrave"
          {
            nativeBuildInputs = [ lilypond ];
            score = pkgs.writeText "scale.ly" ''
              \version "${version}"
              \header { title = "Scale" composer = "Anonymous" }
              \score {
                \new Staff { \relative { c'4 d e f g a b c } }
                \addlyrics { do re mi fa sol la ti do }
                \layout { }
                \midi { }
              }
            '';
          }
          ''
            # Font configuration of a host with no fonts, which leaves only
            # those of LilyPond.  LilyPond caches its own fonts under HOME.
            cat >fonts.conf <<EOF
            <?xml version="1.0"?>
            <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
            <fontconfig><cachedir>$TMPDIR/fontconfig</cachedir></fontconfig>
            EOF
            export FONTCONFIG_FILE=$PWD/fonts.conf HOME=$TMPDIR
            mkdir "$out"
            if ! lilypond --loglevel=WARNING --output="$out/scale" "$score" 2>warnings || [ -s warnings ]; then
              cat warnings >&2
              exit 1
            fi
            test -s "$out/scale.pdf"
            test -s "$out/scale.midi"
          '';
    };
}
