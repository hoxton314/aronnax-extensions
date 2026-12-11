#!/usr/bin/env bash
# Print the repository version and check every ported extension's meson.build has it.
#
#   check-versions.sh [EXPECTED]      (fails if EXPECTED is given and differs)
set -euo pipefail

root=$(cd "$(dirname "$0")/../.." && pwd)
version=
while read -r ext; do
  case "$ext" in ''|'#'*) continue ;; esac
  v=$(sed -n "s/^ *version: '\([^']*\)',*$/\1/p" "$root/$ext/meson.build" | head -n1)
  [ -n "$v" ] || { echo "::error::no version in $ext/meson.build" >&2; exit 1; }
  if [ -z "$version" ]; then
    version=$v
  elif [ "$v" != "$version" ]; then
    echo "::error::$ext is at $v, other extensions at $version" >&2
    exit 1
  fi
done < "$root/ported"

if [ $# -ge 1 ] && [ "$1" != "$version" ]; then
  echo "::error::expected version $1, extensions are at $version" >&2
  exit 1
fi
echo "$version"
