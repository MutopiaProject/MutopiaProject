{ lib, ... }:
{
  perSystem =
    { pkgs, ... }:
    let
      # TeX for texi2pdf, which runs pdfTeX on texinfo.tex
      tex = pkgs.texliveBasic.withPackages (ps: [ ps.texinfo ]);

      # po4a, which writes the translations of the manual and runs msgfmt
      # and msgmerge of gettext
      translation = [
        pkgs.po4a
        pkgs.gettext
      ];

      # Manual in doc/, which its Makefile builds as Info, HTML, and PDF,
      # and as HTML in each translation in doc/po/
      manual = pkgs.stdenvNoCC.mkDerivation {
        name = "mutopia-manual";

        # Sources of the manual, without the Texinfo files that the build
        # writes into doc/build/, which a source outside a git checkout has
        src = lib.fileset.toSource {
          root = ../doc;
          fileset = lib.fileset.difference (lib.fileset.fileFilter (
            file:
            lib.any file.hasExt [
              "texi"
              "po"
              "pot"
            ]
            || lib.elem file.name [
              "Makefile"
              "document-strings.pm"
              "node-anchors.awk"
              "po4a.cfg"
            ]
          ) ../doc) (lib.fileset.maybeMissing ../doc/build);
        };

        nativeBuildInputs = [
          pkgs.texinfo
          tex
        ]
        ++ translation;

        __structuredAttrs = true;
        strictDeps = true;

        buildFlags = [
          "all"
          "pdf"
        ];
        doCheck = true;

        installPhase = ''
          runHook preInstall
          install -D --mode=644 build/mutopia.info "$out/share/info/mutopia.info"
          install -D --mode=644 --target-directory="$out/share/doc/mutopia" \
            build/mutopia.html build/mutopia.pdf
          for html in build/*/mutopia.html; do
            install -D --mode=644 "$html" "$out/share/doc/mutopia/''${html#build/}"
          done
          runHook postInstall
        '';
      };
    in
    {
      packages.manual = manual;
      checks.manual = manual;

      # makeinfo, the info reader that texinfo leaves out, TeX, and po4a
      shell.packages = [
        pkgs.texinfoInteractive
        tex
      ]
      ++ translation;
    };
}
