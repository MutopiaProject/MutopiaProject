# Tests of lint-commits in a scratch repository, which checks.lint-commits
# runs with lint-commits and git on the PATH

set -euo pipefail

fail() {
  printf 'FAIL: %s\n' "$*" >&2
  exit 1
}

# Commit of a new file under a path, with a subject
commit() {
  mkdir -p "$(dirname "$1")"
  printf '%s\n' "$RANDOM" >>"$1"
  git add "$1"
  git commit -q -m "$2"
}

# Check of the commits after base on the current branch, which must fail
# with a message that contains the given text
rejects() {
  if lint-commits base HEAD >/dev/null 2>err; then
    fail "lint-commits passed: $(git log -1 --format=%s)"
  fi
  grep -qF -- "$1" err || fail "lint-commits did not report: $1"
}

git init -q -b master repo
cd repo
git config user.name Test
git config user.email test@example.invalid
git config commit.gpgsign false

commit README.rst 'README.rst: add readme'
git tag base

# Subjects that pass
git switch -q -c good
commit ftp/BachJS/BWV776/bach-invention-05/bach-invention-05.ly \
  'BachJS/BWV776/bach-invention-05: fix fourth left-hand note in bar 17'
commit ftp/BurgmullerJFF/O100/25EF-01/25EF-01.ly 'treewide: remove \pointAndClickOff'
commit test/run.sh 'test: add a test script'
commit datafiles/collections.dat 'datafiles: add collection to collections.dat'
lint-commits base HEAD >out || fail "lint-commits rejected good commits"
[[ $(grep -c '^ok ' out) == 4 ]] || fail "lint-commits did not pass 4 commits"

# Subjects that fail, each on a branch of its own
git switch -q -c no-area base
commit ftp/BachJS/x.ly 'Add credits'
rejects 'does not have the form area: description'

git switch -q -c period base
commit ftp/BachJS/x.ly 'BachJS: fix bar 17.'
rejects 'ends with a period'

git switch -q -c fixup base
commit ftp/BachJS/x.ly 'BachJS: fix bar 17'
commit ftp/BachJS/x.ly 'fixup! BachJS: fix bar 17'
rejects 'begins with fixup!'

git switch -q -c conventional base
commit ftp/BachJS/x.ly 'feat: add a piece'
rejects 'conventional commit type feat'

git switch -q -c conventional-scope base
commit ftp/BachJS/x.ly 'fix(BachJS): correct bar 17'
rejects 'conventional commit type fix'

git switch -q -c merge base
commit ftp/BachJS/x.ly 'BachJS: fix bar 17'
git switch -q master
commit ftp/ChopinFF/y.ly 'ChopinFF: fix bar 3'
git switch -q merge
git merge -q --no-edit -m 'Merge branch master into merge' master
rejects 'is a merge commit'

git switch -q -c author-email base
printf 'x\n' >x
git add x
git commit -q --author='Test <>' -m 'x: add x'
rejects 'the author has no valid email address'

# Range without commits
git switch -q master
lint-commits HEAD HEAD 2>err || fail "lint-commits failed on an empty range"
grep -qF 'no commit in' err || fail "lint-commits did not report an empty range"

# Arguments that are not commits
if lint-commits nonexistent 2>err; then fail "lint-commits accepted nonexistent"; fi
grep -qF 'nonexistent is not a commit' err || fail "lint-commits did not reject nonexistent"
