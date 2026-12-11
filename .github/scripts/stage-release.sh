#!/usr/bin/env bash
# Stage a release: the source tarball of HEAD and a PKGBUILD/.SRCINFO for it with the real
# checksum. The tarball is uploaded to the GitHub release and is what the AUR package builds.
#
#   stage-release.sh VERSION OUT_DIR
#
# OUT_DIR gets aronnax-extensions-VERSION.tar.gz and aur/ (PKGBUILD, .SRCINFO).
set -euo pipefail

version=${1:?version}
out=${2:?output dir}
root=$(git rev-parse --show-toplevel)
name="aronnax-extensions-${version}"

mkdir -p "$out/aur"
git -C "$root" archive --format=tar.gz --prefix="$name/" -o "$out/$name.tar.gz" HEAD
sum=$(sha256sum "$out/$name.tar.gz" | cut -d' ' -f1)

cp "$root/aur/aronnax-extensions/PKGBUILD" "$out/aur/"
sed -i \
  -e "s/^pkgver=.*/pkgver=${version}/" \
  -e "s/^pkgrel=.*/pkgrel=1/" \
  -e "s/^sha256sums=.*/sha256sums=('${sum}')/" \
  "$out/aur/PKGBUILD"
(cd "$out/aur" && makepkg --printsrcinfo > .SRCINFO)

echo "staged $name.tar.gz ($sum)"
