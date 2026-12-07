# TEBIN edition of RustDesk for Windows

An unofficial build of [RustDesk](https://github.com/rustdesk/rustdesk) in TEBIN style, for
PCs that TEBIN IT looks after. It is not made or supported by the RustDesk authors.

It shows itself as "TEBIN Remote", but keeps the RustDesk service, folder, settings and ID, so
it installs over the official client and the other way round. The built-in updater is switched
off: it would install the official client. Only Windows x64 is built.

## Licence

The code is under the AGPL-3.0, like RustDesk itself: see [LICENCE](LICENCE). The source of
every release is the tag it was built from. Roboto and Roboto Condensed are under the
Apache License 2.0 (`flutter/assets/fonts/LICENSE-Roboto.txt`).

The TEBIN name, logo and icon are © TEBIN, all rights reserved, and are **not** under the
AGPL. Replace them if you distribute your own build:

- `flutter/assets/logo_light.png`, `logo_dark.png`, `icon.png`, `icon.ico`, `icon.svg`
- `res/icon.ico`, `res/tray-icon.ico`, `flutter/windows/runner/resources/app_icon.ico`

## What differs from upstream

- `src/tebin.rs`: edition flag, display name, updater off.
- `flutter/lib/tebin.dart`: colours, source link. The theme itself is in `common.dart`.
- Logo, icons, fonts and the exe's file description.
- `.github/workflows/tebin-windows.yml`: the build. The inherited workflows are disabled.

## Moving to a new RustDesk version

1. `git fetch upstream refs/tags/<version>:refs/tags/<version>`
2. `git rebase --onto <version> <old version> tebin`, then `git submodule update --init --recursive`.
3. Compare the tool versions and SHA-256 values in `tebin-windows.yml` with the x86_64 job in
   `flutter-build.yml`.
4. Push `tebin`, run the `tebin-windows` workflow by hand, and look at the tests and screenshots.
5. Tag `<version>-tebin.1` and push only that tag. A repeated build of the same version gets the
   next number. The tag builds and publishes the release.
