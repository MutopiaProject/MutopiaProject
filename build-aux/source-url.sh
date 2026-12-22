#!/usr/bin/env bash
# Usage: source-url.sh
#
# Prints the prefix of the links to the files of the repository on its
# forge: the web address of the remote origin, then raw/ and the commit of
# the checkout, such as
# https://github.com/MutopiaProject/MutopiaProject/raw/COMMIT.  GitHub,
# GitLab, and Forgejo, as on Codeberg, serve each file of a commit as plain
# text at raw/COMMIT/PATH under the address of the repository.  The web
# address comes from an HTTPS, SSH, or user@host:path address of origin,
# without its user, password, port, and .git suffix.  Prints nothing
# outside a Git checkout or for another kind of address, such as a path.

set -o errexit -o nounset -o pipefail

if (($# != 0)); then
  printf 'Usage: source-url.sh\n' >&2
  exit 2
fi
url=$(git remote get-url origin 2>/dev/null) || exit 0
commit=$(git rev-parse --verify --quiet HEAD 2>/dev/null) || exit 0
scheme=https
if [[ $url == http://* || $url == https://* ]]; then
  scheme=${url%%://*}
  rest=${url#*://}
elif [[ $url == ssh://* ]]; then
  rest=${url#ssh://}
elif [[ $url == *://* ]]; then
  exit 0
elif [[ $url == *:* && ${url%%:*} != */* ]]; then
  # user@host:path, with the path after the first colon
  rest=${url/:/\/}
else
  exit 0
fi
host=${rest%%/*}
path=${rest#*/}
host=${host##*@}
host=${host%%:*}
path=${path%/}
path=${path%.git}
[[ -n $host && -n $path && $rest == */* ]] || exit 0
printf '%s://%s/%s/raw/%s\n' "$scheme" "$host" "$path" "$commit"
