#!/usr/bin/env bash
# Usage: prune-pieces.sh LIST BUILD DIST
#
# Removes the metadata, stamp, log, compiled copy, and published files of
# every piece that has metadata under BUILD/meta but is not in LIST, a file
# of piece paths separated by spaces or newlines, such as the pieces of a
# shard, and every file under BUILD/meta that is not metadata, such as
# metadata in an earlier format.  A piece that was deleted or renamed so
# leaves nothing behind in a build restored from a cache.

set -o errexit -o nounset -o pipefail

if (($# != 3)); then
  printf 'Usage: prune-pieces.sh LIST BUILD DIST\n' >&2
  exit 2
fi
list=$1
build=$2
dist=$3

[[ -d $build/meta ]] || exit 0
find "$build/meta" -type f ! -name '*.scm' -delete
find "$build/meta" -name '*.scm' -printf '%P\n' | sed 's/\.scm$//' | sort >"$list.old"
tr --squeeze-repeats ' \n' '\n' <"$list" | sed '/^$/d' | sort >"$list.new"
comm -23 "$list.old" "$list.new" | while IFS= read -r piece; do
  rm --recursive --force -- "$build/meta/$piece.scm" "$build/stamps/$piece.stamp" \
    "$build/logs/$piece.log" "$build/ly/$piece" "$dist/ftp/$piece"
  printf 'pruned %s\n' "$piece"
done
# A piece under the directory of a pruned piece loses its metadata too,
# since its outputs went with that directory, so that make engraves it
# again.
comm -23 "$list.old" "$list.new" >"$list.gone"
while IFS= read -r piece; do
  rm --force -- "$build/meta/$piece.scm"
done < <(awk 'FILENAME == ARGV[1] { gone[$0] = 1; next }
  { dir = $0; while (sub(/\/[^\/]*$/, "", dir)) if (dir in gone) { print; next } }' \
  "$list.gone" "$list.new")
rm --force -- "$list.gone"
rm --force -- "$list.old" "$list.new"
for dir in "$build/meta" "$build/stamps" "$build/logs" "$build/ly" "$dist/ftp"; do
  [[ ! -d $dir ]] || find "$dir" -mindepth 1 -type d -empty -delete
done
