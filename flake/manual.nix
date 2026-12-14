{ lib, ... }:
{
  perSystem =
    { pkgs, ... }:
    let
      # Manual in doc/, as Info and HTML.  makeinfo warns of a broken
      # reference or menu without failing, so the build fails on any
      # warning.
      manual = pkgs.stdenvNoCC.mkDerivation {
        name = "mutopia-manual";

        src = lib.fileset.toSource {
          root = ../doc;
          fileset = lib.fileset.fileFilter (file: file.hasExt "texi") ../doc;
        };

        nativeBuildInputs = [ pkgs.texinfo ];

        __structuredAttrs = true;
        strictDeps = true;

        buildPhase = ''
          runHook preBuild
          for format in info html; do
            if ! makeinfo --"$format" --no-split --output="mutopia.$format" mutopia.texi 2>warnings ||
              [ -s warnings ]; then
              cat warnings >&2
              exit 1
            fi
          done
          runHook postBuild
        '';

        installPhase = ''
          runHook preInstall
          install -D --mode=644 mutopia.info "$out/share/info/mutopia.info"
          install -D --mode=644 mutopia.html "$out/share/doc/mutopia/mutopia.html"
          runHook postInstall
        '';
      };
    in
    {
      packages.manual = manual;
      checks.manual = manual;

      # makeinfo, and the info reader that texinfo leaves out
      shell.packages = [ pkgs.texinfoInteractive ];
    };
}
