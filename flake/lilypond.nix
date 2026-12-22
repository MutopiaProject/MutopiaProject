{
  perSystem =
    { pkgs, ... }:
    let
      inherit (pkgs.lilypond) version;

      # Font configuration of LilyPond, which leaves out the fonts and the
      # configuration of the host and the user, so that a score engraves the
      # same in the shell, in the sandbox, and on any machine.  DejaVu draws
      # what TeX Gyre lacks, such as Cyrillic, music signs in text, and the
      # bars of the logo footer of the Mutopia Project that some pieces keep,
      # and it is the font that many pieces name.  The IPA fonts draw the
      # Japanese text that neither has, in Mincho for serif and Gothic for
      # sans-serif.  The rules of Fontconfig give a font that a piece names
      # but the configuration lacks, such as Georgia or Sazanami Mincho, a
      # generic family, so that DejaVu or IPA draws what the replacement
      # lacks.  50-user.conf and 51-local.conf, which read the configuration
      # of the user and the host, are left out.  Fontconfig caches the fonts
      # under XDG_CACHE_HOME or HOME.
      fontsConf = pkgs.runCommandLocal "lilypond-fonts.conf" { } ''
        {
          printf '%s\n' '<?xml version="1.0"?>' \
            '<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">' \
            '<fontconfig>' \
            '  <dir>${pkgs.dejavu_fonts}/share/fonts</dir>' \
            '  <dir>${pkgs.ipafont}/share/fonts</dir>' \
            '  <cachedir prefix="xdg">fontconfig</cachedir>'
          for rules in ${pkgs.fontconfig.out}/etc/fonts/conf.d/*.conf; do
            case ''${rules##*/} in
              50-user.conf | 51-local.conf) ;;
              *) printf '  <include>%s</include>\n' "$rules" ;;
            esac
          done
          printf '%s\n' '</fontconfig>'
        } >"$out"
      '';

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
          wrapProgram "$out/bin/lilypond" --set LILYPOND_DATADIR "$datadir" \
            --set FONTCONFIG_FILE ${fontsConf}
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
      # LilyPond of the shell runs on each system and finds its fonts
      # without help from the host: TeX Gyre for the title and the Latin
      # lyrics, DejaVu for the Cyrillic lyrics, the music sign, and the bar
      # of the tagline, and IPA for the Japanese lyrics
      checks.lilypond =
        pkgs.runCommandLocal "lilypond-engrave"
          {
            nativeBuildInputs = [ lilypond ];
            score = pkgs.writeText "scale.ly" ''
              \version "${version}"
              \header {
                title = "Scale ♫"
                composer = "Anonymous"
                tagline = "Mutopia ǀ Scale"
              }
              \score {
                \new Staff { \relative { c'4 d e f g a b c } }
                \addlyrics { do re mi fa sol la ti do }
                \addlyrics { до ре ми фа соль ля си до }
                \addlyrics { ド レ ミ ファ ソ ラ シ ド }
                \layout { }
                \midi { }
              }
            '';
          }
          ''
            # LilyPond and Fontconfig cache the fonts under HOME
            export HOME=$TMPDIR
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
