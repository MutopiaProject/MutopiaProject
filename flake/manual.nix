{ lib, ... }:
{
  perSystem =
    { pkgs, ... }:
    let
      # TeX for texi2pdf, which runs pdfTeX on texinfo.tex
      tex = pkgs.texliveBasic.withPackages (ps: [ ps.texinfo ]);

      # Manual in doc/, which its Makefile builds as Info, HTML, and PDF
      manual = pkgs.stdenvNoCC.mkDerivation {
        name = "mutopia-manual";

        src = lib.fileset.toSource {
          root = ../doc;
          fileset = lib.fileset.fileFilter (file: file.hasExt "texi" || file.name == "Makefile") ../doc;
        };

        nativeBuildInputs = [
          pkgs.texinfo
          tex
        ];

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
          runHook postInstall
        '';
      };
    in
    {
      packages.manual = manual;
      checks.manual = manual;

      # makeinfo, the info reader that texinfo leaves out, and TeX
      shell.packages = [
        pkgs.texinfoInteractive
        tex
      ];
    };
}
