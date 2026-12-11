#!/usr/bin/env bash
# Install what the extensions need to build, as root, on Arch: the PKGBUILD's makedepends, with
# Aronnax itself built from the AUR (makepkg as the unprivileged `builder` user).
#
#   install-deps.sh [EXTRA_PACKAGE...]
set -euo pipefail

root=$(cd "$(dirname "$0")/../.." && pwd)
# shellcheck disable=SC1091
source "$root/aur/aronnax-extensions/PKGBUILD"

repo_deps=()
for dep in "${makedepends[@]}"; do
  case "$dep" in aronnax*) ;; *) repo_deps+=("$dep") ;; esac
done
pacman -Syu --noconfirm --needed base-devel git "${repo_deps[@]}" "$@"

id builder > /dev/null 2>&1 || useradd -m builder
work=$(runuser -u builder -- mktemp -d)
runuser -u builder -- git clone -q --depth 1 https://aur.archlinux.org/aronnax.git "$work/aronnax"
# shellcheck disable=SC1091
(cd "$work/aronnax" && source ./PKGBUILD && pacman -S --noconfirm --needed "${depends[@]}" "${makedepends[@]}")
(cd "$work/aronnax" && runuser -u builder -- makepkg --noconfirm)
pacman -U --noconfirm "$work"/aronnax/aronnax-*.pkg.tar.*
rm -rf "$work"
