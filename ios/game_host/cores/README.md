# Bundled libretro cores (iOS)

This directory holds the interpreter-only libretro cores embedded in the iOS
app. The binaries are not committed. Populate it before a build:

- `../fetch_cores.sh` downloads prebuilt `ios-arm64` cores from the libretro
  buildbot and wraps them into flat frameworks. Use for development.
- `../build_cores.sh` builds each core from a pinned commit for the App Store,
  interpreter-only, and fails if any core would ship a JIT.

Both leave `*.framework` bundles here, which `moonfin_game_host.podspec`
embeds. The set matches `appleBundledCores` in `lib/util/game_cores.dart`:
fceumm, mgba, pcsx_rearmed. Snes9x and Genesis Plus GX are dropped from every
build (non-commercial licences, not GPL-compatible; the owner, 2026-11-16), and
Gambatte (GPL-2.0-only) with them: mGBA plays Game Boy and Game Boy Color.

No store build populates this folder, so the App Store iPhone and iPad app
carries no cores (`assets/licenses/bundled_components.txt`).
