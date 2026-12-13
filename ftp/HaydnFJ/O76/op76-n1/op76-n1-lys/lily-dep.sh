#!/bin/sh

# print to stdout all the dependencies of $@

for F in "$@"; do
    grep '\\include' "$F" | while read -r _ DEP; do
        NEXT=$(echo "$DEP" | sed 's/"//g')
        printf ' %s' "$NEXT"
        sh "$0" "$NEXT"
    done
done
