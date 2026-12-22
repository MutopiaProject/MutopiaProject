{ inputs, lib, ... }:
{
  imports = [ inputs.treefmt-nix.flakeModule ];

  perSystem =
    { pkgs, ... }:
    {
      treefmt = {
        projectRootFile = "flake.nix";
        programs = {
          # Biome formats only the JavaScript and CSS files.  rumdl formats
          # the Markdown, in which Biome would leave one space after a full
          # stop.
          biome = {
            enable = true;
            formatCommand = "format";
            includes = [
              "*.css"
              "*.js"
            ];
            settings.formatter.indentStyle = "space";
          };
          nixfmt.enable = true;
          rumdl-format.enable = true;
          rustfmt.enable = true;
          shellcheck = {
            enable = true;
            # Each sourced file checked with its script, at the path of the
            # source directive from the root
            external-sources = true;
          };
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
          # Texinfo has no formatter, so Emacs in batch mode fills the
          # paragraphs as Texinfo mode does and fixes the whitespace with
          # format-texinfo.el.  The license in doc/fdl.texi stays as the
          # FSF publishes it.
          texinfo = {
            command = lib.getExe pkgs.emacs-nox;
            options = [
              "--batch"
              "--quick"
              "--load=${./format-texinfo.el}"
            ];
            includes = [ "*.texi" ];
            excludes = [ "doc/fdl.texi" ];
          };
          # Emacs in batch mode indents the Scheme files with
          # indent-scheme.el.  The Scheme files of the pieces, which
          # LilyPond loads, stay as their typesetters wrote them.
          scheme = {
            command = lib.getExe pkgs.emacs-nox;
            options = [
              "--batch"
              "--quick"
              "--load=${./indent-scheme.el}"
            ];
            includes = [ "*.scm" ];
            excludes = [ "ftp/*" ];
          };
        };
      };
    };
}
