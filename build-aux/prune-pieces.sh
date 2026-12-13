#!/usr/bin/env bash
# Usage: prune-pieces.sh LIST BUILD DIST
#
# Removes the metadata, stamp, log, and published files of every piece that
# has metadata under BUILD/meta but is not in LIST, a file of piece paths
# separated by spaces or newlines, such as the pieces of a shard.  A piece
# that was deleted or renamed so leaves nothing behind in a build restored
# from a cache.

set -o errexit -o nounset -o pipefail

if (($# != 3)); then
  printf 'Usage: prune-pieces.sh LIST BUILD DIST\n' >&2
  exit 2
fi
list=$1
build=$2
dist=$3

[[ -d $build/meta ]] || exit 0
find "$build/meta" -name '*.json' -printf '%P\n' | sed 's/\.json$//' | sort >"$list.old"
tr -s ' \n' '\n' <"$list" | sed '/^$/d' | sort >"$list.new"
comm -23 "$list.old" "$list.new" | while IFS= read -r piece; do
  rm -rf -- "$build/meta/$piece.json" "$build/stamps/$piece.stamp" \
    "$build/logs/$piece.log" "$dist/ftp/$piece"
  printf 'pruned %s\n' "$piece"
done
rm -f -- "$list.old" "$list.new"
for dir in "$build/meta" "$build/stamps" "$build/logs" "$dist/ftp"; do
  [[ ! -d $dir ]] || find "$dir" -mindepth 1 -type d -empty -delete
done
