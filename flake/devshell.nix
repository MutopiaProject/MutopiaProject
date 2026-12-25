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

      # Locale of the shell, whatever the host sets.  Guile, which LilyPond,
      # Haunt, and the Makefile run, reads the names of files in the
      # encoding of the locale, so in the C locale, which the programs take
      # when the host sets no locale or one that it lacks, it cannot open
      # the catalog under a directory whose name is not ASCII.  LilyPond
      # also writes its messages in English, which the build looks for in
      # the logs.
      config.shell.env.LC_ALL = "C.UTF-8";

      config.devShells.default = pkgs.mkShell { inherit (config.shell) packages inputsFrom env; };
    };
}
