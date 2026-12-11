#!/usr/bin/env bash
# Check of the commit messages of a pull request, after the lint-commits job
# of Nixpkgs.  The flake puts git and coreutils on the PATH.

set -o errexit -o nounset -o pipefail

usage() {
  cat <<EOF
Usage: lint-commits BASE [HEAD]

Check each commit in BASE..HEAD, where HEAD defaults to HEAD.  A commit
fails if it is a merge commit, if the name or email address of its author
or committer is missing, or if its subject

- does not have the form area: description,
- ends with a period,
- begins with amend!, fixup!, or squash!, or
- begins with a conventional commit type, such as feat: or fix(scope):,
  that is not the name of a directory or file that the commit changes.
EOF
}

# Message on standard error, which GitHub Actions shows as an annotation
report() {
  if [[ ${GITHUB_ACTIONS:-} == true ]]; then
    printf '::%s::%s\n' "$1" "$2"
  else
    printf '%s\n' "$2" >&2
  fi
}

conventional_types=(build chore ci doc docs feat feature fix perf refactor style test update)

# Check of one commit, which reports each problem and fails if there is one
check_commit() {
  local sha=$1 short subject parents path parts part type pattern status=0
  local -A segments=()
  short=$(git rev-parse --short "$sha")
  subject=$(git log --max-count=1 --format=%s "$sha")
  read -ra parents < <(git rev-list --parents --max-count=1 "$sha")

  if ((${#parents[@]} > 2)); then
    report error "$short is a merge commit.  Rebase the branch onto its base instead of merging the base into it."
    status=1
  fi

  [[ -n $(git log --max-count=1 --format=%an "$sha") ]] ||
    { report error "$short: the author has no name." && status=1; }
  [[ $(git log --max-count=1 --format=%ae "$sha") == ?*@* ]] ||
    { report error "$short: the author has no valid email address." && status=1; }
  [[ -n $(git log --max-count=1 --format=%cn "$sha") ]] ||
    { report error "$short: the committer has no name." && status=1; }
  [[ $(git log --max-count=1 --format=%ce "$sha") == ?*@* ]] ||
    { report error "$short: the committer has no valid email address." && status=1; }

  if [[ $subject != *': '* ]]; then
    report error "$short: the subject \"$subject\" does not have the form area: description."
    status=1
  fi
  if [[ $subject == *. ]]; then
    report error "$short: the subject \"$subject\" ends with a period."
    status=1
  fi
  if [[ $subject =~ ^(amend|fixup|squash)! ]]; then
    report error "$short: the subject \"$subject\" begins with ${BASH_REMATCH[0]}  Squash it with git rebase --interactive --autosquash."
    status=1
  fi

  # Types that name a directory or file of the commit, such as test/, are
  # areas
  while IFS= read -r -d '' path; do
    IFS=/ read -ra parts <<<"$path"
    for part in "${parts[@]}"; do segments[$part]=1; done
  done < <(git diff-tree --no-commit-id --name-only -r -z --root "$sha")
  pattern=
  for type in "${conventional_types[@]}"; do
    [[ -n ${segments[$type]:-} ]] || pattern+=${pattern:+|}$type
  done
  if [[ -n $pattern && $subject =~ ^($pattern)!?(\(.*\))?!?: ]]; then
    report error "$short: the subject \"$subject\" begins with the conventional commit type ${BASH_REMATCH[1]}, where the area of the commit belongs."
    status=1
  fi

  ((status == 0)) && printf 'ok %s %s\n' "$short" "$subject"
  return "$status"
}

case ${1:-} in
-h | --help)
  usage
  exit 0
  ;;
'' | -*)
  usage >&2
  exit 2
  ;;
esac
if (($# > 2)); then
  usage >&2
  exit 2
fi
base=$1
head=${2:-HEAD}
for rev in "$base" "$head"; do
  if ! git rev-parse --verify --quiet "$rev^{commit}" >/dev/null; then
    printf 'lint-commits: %s is not a commit\n' "$rev" >&2
    exit 2
  fi
done

failed=0
count=0
while IFS= read -r sha; do
  count=$((count + 1))
  check_commit "$sha" || failed=1
done < <(git rev-list --reverse "$base..$head")

if ((count == 0)); then
  printf 'lint-commits: no commit in %s..%s\n' "$base" "$head" >&2
  exit 0
fi
if ((failed)); then
  report error "The subject of a commit has the form area: description.  The area is the piece directory under ftp/, such as BachJS/BWV776/bach-invention-05, or the directory or file outside ftp/ that the commit changes.  The description begins with a lowercase verb in the imperative mood and has no final period."
  exit 1
fi
