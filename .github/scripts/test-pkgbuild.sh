#!/usr/bin/env bash
# Build the staged AUR packages from the local tarball (no download) to prove the PKGBUILD works
# before anything is published, and check each extension lands in Aronnax's extension dir.
#
#   test-pkgbuild.sh OUT_DIR VERSION      (OUT_DIR as given to stage-release.sh)
set -euo pipefail

out=${1:?output dir}
version=${2:?version}
work=$(mktemp -d)
extdir=$(pkg-config --variable=extensiondir libaronnax-extension)
extdir=${extdir#/}

cp "$out/aur/PKGBUILD" "$out/aronnax-extensions-${version}.tar.gz" "$work/"
(cd "$work" && makepkg --nodeps --force --noconfirm)

check() {
  local pkg=$1 file=$2 archive
  archive=$(ls "$work/${pkg}-${version}"-1-x86_64.pkg.tar.*)
  tar -tf "$archive" | grep -qx "$file" || { echo "::error::$file missing from $pkg"; exit 1; }
  cp "$archive" "$out/"
  echo "ok: $(basename "$archive") has $file"
}
check aronnax-fileroller "$extdir/libaronnax-fileroller.so"

rm -rf "$work"
