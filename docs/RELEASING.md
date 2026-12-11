# Releasing

Same flow as [Aronnax](https://github.com/hoxton314/aronnax/blob/master/docs/RELEASING.md).
Pushing a `v*` tag builds a source tarball and the split AUR package `aronnax-extensions`
(one `aronnax-<name>` package per ported extension), and publishes both after approval of the `aur`
environment.

## Cutting a release

1. Set the same `version` in the `project()` of every extension listed in `ported`
   (`.github/scripts/check-versions.sh` prints it and fails on a mismatch) and merge to `master`.
2. `git tag v0.2.0 && git push origin v0.2.0`
3. **draft** checks the tag against the extensions' version and creates a draft release. **linux**
   builds Aronnax from the AUR, stages `aronnax-extensions-<ver>.tar.gz`, renders the PKGBUILD with
   its sha256, builds the packages with makepkg and uploads the tarball to the draft.
4. In *Actions*, **Review deployments → Approve** the `aur` environment. **publish** then publishes
   the release, checks the public tarball against the PKGBUILD and pushes it to the AUR.

If the build fails, fix it, delete the tag and the draft release, and tag again.

Pre-release tags (`v0.2.0-beta.1`) get a GitHub pre-release only, no AUR package.

## One-time setup

- Environment `aur` with **Required reviewers** and a deployment rule allowing only `v*` tags.
- Secrets of the `aur` environment (same values as Aronnax):
  ```sh
  gh secret set AUR_USERNAME        --env aur -R hoxton314/aronnax-extensions
  gh secret set AUR_EMAIL           --env aur -R hoxton314/aronnax-extensions
  gh secret set AUR_SSH_PRIVATE_KEY --env aur -R hoxton314/aronnax-extensions < ~/.ssh/aur
  ```
  The first push creates the `aronnax-extensions` pkgbase on the AUR.

The packages build against `libaronnax-extension` from Aronnax >= 0.1.2 (earlier releases report
the wrong API version in pkg-config).
