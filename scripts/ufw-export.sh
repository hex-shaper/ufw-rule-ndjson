#!/bin/sh
set -eu
while IFS= read -r line; do
  case "$line" in
    *ALLOW*|*DENY*)
      set -- $line
      printf '{"target":"%s","action":"%s","from":"%s"}\n' "$1" "$2" "${4:-any}"
      ;;
  esac
done