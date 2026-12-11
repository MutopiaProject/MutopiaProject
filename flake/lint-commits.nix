{
  perSystem =
    { lib, pkgs, ... }:
    let
      lint-commits = pkgs.writeShellApplication {
        name = "lint-commits";
        runtimeInputs = [
          pkgs.coreutils
          pkgs.git
        ];
        text = builtins.readFile ./lint-commits.sh;
      };
    in
    {
      apps.lint-commits = {
        program = lib.getExe lint-commits;
        meta.description = "Check the commit messages of a range of commits";
      };
      shell.packages = [ lint-commits ];

      # Commits that pass and fail in a scratch repository
      checks.lint-commits =
        pkgs.runCommandLocal "lint-commits-test"
          {
            nativeBuildInputs = [
              lint-commits
              pkgs.git
            ];
          }
          ''
            export HOME=$TMPDIR
            bash ${./lint-commits-test.sh}
            touch "$out"
          '';
    };
}
