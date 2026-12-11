# Aronnax Extensions

Extensions for [Aronnax](https://github.com/hoxton314/aronnax), a Nemo fork that doubles as the
system file chooser. This is a fork of [nemo-extensions](https://github.com/linuxmint/nemo-extensions)
(`upstream` remote, push disabled).

Extensions are adapted one by one and listed in [`ported`](ported). Adapting one only renames what
gets installed: the project and library are called `aronnax-*` and build against
`libaronnax-extension`, so they install into Aronnax's extension directory
(`/usr/lib/aronnax/extensions-3.0`) and never clash with Nemo's. Directory and source names stay as
upstream so upstream changes merge cleanly.

| Extension | Package (AUR) | Status |
|---|---|---|
| nemo-fileroller | `aronnax-fileroller` | ported: Compress..., Extract Here (needs file-roller) |

Install: `yay -S aronnax-fileroller` (pkgbase `aronnax-extensions`), then restart Aronnax
(`aronnax -q`).

To port another extension: rename `project()`, the `libnemo-extension` dependency (to
`libaronnax-extension`) and the installed library in its meson files, set its version to the
repository version, add it to `ported`, and add a `package_aronnax-<name>()` function and a check in
`.github/scripts/test-pkgbuild.sh`. Python extensions additionally need nemo-python ported first.
Releasing: [docs/RELEASING.md](docs/RELEASING.md).

---

# Nemo Extensions

## Status

- nemo-wallpaper: (built in to Nemo)
- nemo-dropbox: functional
- nemo-fileroller: functional
- nemo-seahorse: functional
- nemo-share: functional
- nemo-pastebin: functional
- nemo-compare: functional
- nemo-python (python bindings for Nemo): functional
- nemo-terminal: functional (forked from nautilus-terminal-1.0.0)
- nemo-filename-repairer forked from (nautilus-filename-repairer-0.0.6)
- nemo-image-converter forked from (nautilus-image-converter-0.3.1)
- nemo-audio-tab forked from nemo-media-columns and nemo-emblems

## NOT YET INCLUDED:

- nemo-bzr: part of bzr-gtk, needs to be isolated from it

## NAUTILUS EXTENSIONS MISSING IN NEMO:

- nautilus-actions                - nautilus extension to configure programs t
- nautilus-clamscan               - Antivirus scanning for Nautilus
- nautilus-ideviceinfo            - utility showing information of idevices on
- nautilus-image-manipulator      - Resize and send images from Nautilus
- nautilus-qdigidoc               - Nautilus file manager support for QDigiDoc
- nautilus-script-audio-convert   - A nautilus audio converter script
- nautilus-script-collection-svn  - Nautilus subversion management scripts
- nautilus-script-manager         - A simple management tool for nautilus scri
- nautilus-script-purrr           -
- nautilus-scripts-manager        - simple tool for nautilus scripts managemen
- nautilus-search                 - Add gnome-search-tool to context menu
- nautilus-sendto-empathy         - GNOME multi-protocol chat and call client
- nautilus-wipe                   - Secure deletion extension for Nautilus
