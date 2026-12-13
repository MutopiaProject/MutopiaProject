{
  perSystem =
    { pkgs, ... }:
    {
      # Programs that the Makefile at the root runs, beside LilyPond and
      # python-ly from lilypond.nix
      shell.packages = [
        pkgs.gnumake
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
      shell.env.LILYPOND_VERSION = pkgs.lilypond.version;
    };
}
