{ inputs, ... }:
{
  imports = [ inputs.treefmt-nix.flakeModule ];

  perSystem = {
    # Only the tooling and the Markdown documentation are formatted.  The
    # music keeps the layout its contributors gave it, so that a correction
    # to one bar does not rewrite the rest of the file.
    treefmt = {
      projectRootFile = "flake.nix";
      programs = {
        nixfmt.enable = true;
        rumdl-format.enable = true;
        shfmt = {
          enable = true;
          includes = [
            "*.envrc"
            "flake/*.sh"
          ];
          indent_size = 2;
        };
        taplo.enable = true;
        yamlfmt.enable = true;
      };
    };
  };
}
