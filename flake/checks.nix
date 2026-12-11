{ inputs, lib, ... }:
{
  imports = [ inputs.treefmt-nix.flakeModule ];

  perSystem =
    { pkgs, ... }:
    {
      treefmt = {
        projectRootFile = "flake.nix";
        programs = {
          nixfmt.enable = true;
          rumdl-format.enable = true;
          shellcheck.enable = true;
          # shfmt reads the indentation from .editorconfig
          shfmt.enable = true;
          taplo.enable = true;
          yamlfmt.enable = true;
        };
        settings.formatter = {
          # python-ly formats the LilyPond files.  An empty backup suffix
          # keeps ly from leaving a copy of each file it changes.
          python-ly = {
            command = lib.getExe pkgs.python3Packages.python-ly;
            options = [
              "-d"
              "backup-suffix="
              "--in-place"
              "reformat"
              "--"
            ];
            includes = [
              "*.ily"
              "*.ly"
            ];
          };
          # ly reformat keeps CRLF and CR line endings in a file that it does
          # not change otherwise, so sed converts them after it runs.  See
          # <https://github.com/frescobaldi/python-ly/pull/207>.
          line-endings = {
            command = lib.getExe pkgs.gnused;
            options = [
              "--in-place"
              "--expression=s/\\r$//"
              "--expression=s/\\r/\\n/g"
              "--"
            ];
            includes = [
              "*.ily"
              "*.ly"
            ];
            priority = 1;
          };
          # ly reformat keeps a missing final newline and the blank lines at
          # the end of a file, so sed fixes the end of the file after it runs.
          # See <https://github.com/frescobaldi/python-ly/pull/208>.
          end-of-file = {
            command = lib.getExe pkgs.gnused;
            options = [
              "--in-place"
              # Delete the blank lines at the end
              "--expression=:a"
              "--expression=/^[[:space:]]*$/{$d;N;ba"
              "--expression=}"
              # Add a newline after the last line if it has none
              "--expression=$a\\"
              "--"
            ];
            includes = [
              "*.ily"
              "*.ly"
            ];
            priority = 2;
          };
        };
      };
    };
}
