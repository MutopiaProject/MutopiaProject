#!/usr/bin/env bash
# Usage: report-failures.sh FILE TOTAL DESCRIPTION
#
# Reports the failures of a check of make, which FILE lists one on each
# line.  If FILE is not empty, prints "N of TOTAL DESCRIPTION:", where N is
# the number of failures, and then the failures to standard error, and
# exits with status 1.

set -o errexit -o nounset -o pipefail

if (($# != 3)); then
  printf 'Usage: report-failures.sh FILE TOTAL DESCRIPTION\n' >&2
  exit 2
fi
file=$1
total=$2
description=$3

[[ -s $file ]] || exit 0
printf '%s of %s %s:\n' "$(wc --lines <"$file")" "$total" "$description" >&2
cat -- "$file" >&2
exit 1
