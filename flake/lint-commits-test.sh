#!/usr/bin/env bash
# Tests of lint-commits in a scratch repository, which checks.lint-commits
# runs with lint-commits and git on the PATH

set -o errexit -o nounset -o pipefail

fail() {
  printf 'FAIL: %s\n' "$*" >&2
  exit 1
}

# Commit of a new file under a path, with a subject
commit() {
  mkdir --parents "$(dirname "$1")"
  printf '%s\n' "$RANDOM" >>"$1"
  git add "$1"
  git commit --quiet --message="$2"
}

# Check of the commits after base on the current branch, which must fail
# with a message that contains the given text
rejects() {
  if lint-commits base HEAD >/dev/null 2>err; then
    fail "lint-commits passed: $(git log --max-count=1 --format=%s)"
  fi
  grep --quiet --fixed-strings -- "$1" err || fail "lint-commits did not report: $1"
}

git init --quiet --initial-branch=master repo
cd repo
git config user.name Test
git config user.email test@example.invalid
git config commit.gpgsign false

commit README.rst 'README.rst: add readme'
git tag base

# Subjects that pass
git switch --quiet --create good
commit ftp/BachJS/BWV776/bach-invention-05/bach-invention-05.ly \
  'BachJS/BWV776/bach-invention-05: fix fourth left-hand note in bar 17'
commit ftp/BurgmullerJFF/O100/25EF-01/25EF-01.ly 'treewide: remove \pointAndClickOff'
commit test/run.sh 'test: add a test script'
commit datafiles/collections.dat 'datafiles: add collection to collections.dat'
lint-commits base HEAD >out || fail "lint-commits rejected good commits"
[[ $(grep --count '^ok ' out) == 4 ]] || fail "lint-commits did not pass 4 commits"

# Subjects that fail, each on a branch of its own
git switch --quiet --create no-area base
commit ftp/BachJS/x.ly 'Add credits'
rejects 'does not have the form area: description'

git switch --quiet --create period base
commit ftp/BachJS/x.ly 'BachJS: fix bar 17.'
rejects 'ends with a period'

git switch --quiet --create fixup base
commit ftp/BachJS/x.ly 'BachJS: fix bar 17'
commit ftp/BachJS/x.ly 'fixup! BachJS: fix bar 17'
rejects 'begins with fixup!'

git switch --quiet --create conventional base
commit ftp/BachJS/x.ly 'feat: add a piece'
rejects 'conventional commit type feat'

git switch --quiet --create conventional-scope base
commit ftp/BachJS/x.ly 'fix(BachJS): correct bar 17'
rejects 'conventional commit type fix'

git switch --quiet --create merge base
commit ftp/BachJS/x.ly 'BachJS: fix bar 17'
git switch --quiet master
commit ftp/ChopinFF/y.ly 'ChopinFF: fix bar 3'
git switch --quiet merge
git merge --quiet --no-edit --message='Merge branch master into merge' master
rejects 'is a merge commit'

git switch --quiet --create author-email base
printf 'x\n' >x
git add x
git commit --quiet --author='Test <>' --message='x: add x'
rejects 'the author has no valid email address'

# Range without commits
git switch --quiet master
lint-commits HEAD HEAD 2>err || fail "lint-commits failed on an empty range"
grep --quiet --fixed-strings 'no commit in' err || fail "lint-commits did not report an empty range"

# Arguments that are not commits
if lint-commits nonexistent 2>err; then fail "lint-commits accepted nonexistent"; fi
grep --quiet --fixed-strings 'nonexistent is not a commit' err || fail "lint-commits did not reject nonexistent"
