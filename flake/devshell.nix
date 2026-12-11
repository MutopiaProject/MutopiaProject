{ lib, ... }:
{
  perSystem =
    { config, pkgs, ... }:
    {
      # Parts of the default shell, which the other modules add to
      options.shell = {
        packages = lib.mkOption {
          type = lib.types.listOf lib.types.package;
          default = [ ];
          description = "Programs on the PATH of the shell";
        };
        inputsFrom = lib.mkOption {
          type = lib.types.listOf lib.types.package;
          default = [ ];
          description = "Packages whose build inputs the shell takes";
        };
        env = lib.mkOption {
          type = lib.types.attrsOf lib.types.str;
          default = { };
          description = "Environment variables of the shell";
        };
      };

      config.devShells.default = pkgs.mkShell { inherit (config.shell) packages inputsFrom env; };
    };
}
