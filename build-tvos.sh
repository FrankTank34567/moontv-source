#!/usr/bin/env bash
set -euo pipefail

# Builds the Apple TV app. This is the script that did not exist: the repo shipped
# build-ios.sh, build-macos.sh, build-android.sh, build-linux.sh and build-tizen.sh,
# and nothing for tvOS, which is the platform this whole project is heading for.
#
# EVERYTHING BELOW THAT LOOKS FUSSY IS LOAD-BEARING. Each line is one trap that was hit
# while getting this Mac to build tvOS at all on 2026-09-12.
#
# 1. THE `flutter` ON YOUR PATH CANNOT BUILD TVOS. Stock Flutter has no tvos target; run
#    `flutter build --help` and there is no entry for it. tvOS support comes from a
#    separate CLI, flutter-tvos, which drives its own pinned checkout of the same Flutter
#    3.44.1 (revision 924134a44c, identical to the stock install here) plus tvOS engine
#    artifacts from fluttertv/engine-artifacts.
#
# 2. THE TAG IS PINNED ON PURPOSE. v3.44.1-tvos.1.2.0, matching FLUTTER_TVOS_REF in
#    .github/workflows/build-tvos.yml. A newer v3.44.1-tvos.1.3.0 exists and carries the
#    SAME engine, so it is not an engine question: 1.3.0 makes Swift Package Manager the
#    default dependency manager. tvos/Podfile has careful CocoaPods logic in it, including
#    a step that re-injects the tvOS plugin list, and its own comment warns that losing
#    that leaves a Runner with no secure storage which cannot keep a signed in session.
#    Do not move to 1.3.0 without working through that Podfile first.
#
# 3. COCOAPODS MUST BE 1.16.2, NOT 1.11.3. Both ios/Podfile.lock and tvos/Podfile.lock say
#    `COCOAPODS: 1.16.2`. Running 1.11.3 against them does not fail, it SILENTLY DROPS
#    PODS and rewrites every checksum. That was observed on 2026-09-12: 1.11.3 quietly
#    removed media_kit_video from the iOS lockfile. A silent drop on the tvOS side is the
#    exact failure tvos/Podfile warns about.
#
# 4. RUBYOPT=-rlogger IS NOT OPTIONAL. This Mac has only system Ruby 2.6.10 and no
#    Homebrew. CocoaPods 1.16.2 does install there, against activesupport 6.1.7.10, but it
#    then dies on startup with:
#        uninitialized constant ActiveSupport::LoggerThreadSafeLevel::Logger (NameError)
#    concurrent-ruby 1.3.5 dropped an implicit `require "logger"` that activesupport 6.1
#    leaned on, and 1.3.8 is what resolves here. Preloading logger fixes it in one flag,
#    with nothing uninstalled and no second Ruby to maintain.

# the owner's Mac keeps the tools in /path/to/toolchains, out of his home folder (it syncs to his other
# computers; 2026-11-14): toolchains/env.sh sets MOONTV_TOOLCHAINS and the cache locations. Elsewhere, $HOME as before.
[ -f /path/to/toolchains/env.sh ] && . /path/to/toolchains/env.sh
TC="${MOONTV_TOOLCHAINS:-$HOME}"
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FLUTTER_TVOS_DEFAULT="$TC/flutter-tvos/bin/flutter-tvos"
GEM_BIN="${GEM_HOME:-$HOME/.gem/ruby/2.6.0}/bin"
MODE="${1:-release}"

# See note 4. Exported before anything can shell out to CocoaPods, including the flutter
# tool's own implicit `pod install`.
export RUBYOPT="${RUBYOPT:-} -rlogger"
export PATH="$GEM_BIN:$PATH"

resolve_flutter_tvos() {
  if [ -n "${FLUTTER_TVOS_BIN:-}" ] && [ -x "$FLUTTER_TVOS_BIN" ]; then
    printf '%s\n' "$FLUTTER_TVOS_BIN"; return 0
  fi
  if [ -x "$FLUTTER_TVOS_DEFAULT" ]; then
    printf '%s\n' "$FLUTTER_TVOS_DEFAULT"; return 0
  fi
  if command -v flutter-tvos >/dev/null 2>&1; then
    command -v flutter-tvos; return 0
  fi
  cat >&2 <<'MSG'
Error: flutter-tvos not found, and the plain `flutter` on your PATH cannot build tvOS.

Install it:
    git clone --depth 1 --branch v3.44.1-tvos.1.2.0 \
      https://github.com/fluttertv/flutter-tvos.git ~/flutter-tvos
    ~/flutter-tvos/bin/flutter-tvos precache

Or set FLUTTER_TVOS_BIN to the full path of the flutter-tvos executable.
MSG
  exit 1
}

FLUTTER_TVOS="$(resolve_flutter_tvos)"
echo "==> flutter-tvos: $FLUTTER_TVOS"

# See note 3. Refuse rather than produce a Runner that is quietly missing plugins.
POD_WANT=$(grep -h '^COCOAPODS:' "$REPO_ROOT/tvos/Podfile.lock" 2>/dev/null | awk '{print $2}')
if [ -n "$POD_WANT" ]; then
  if ! command -v pod >/dev/null 2>&1; then
    echo "Error: CocoaPods not on PATH. tvos/Podfile.lock was written by $POD_WANT." >&2
    exit 1
  fi
  POD_HAVE=$(pod --version 2>/dev/null | tail -1)
  echo "==> CocoaPods: have $POD_HAVE, lockfile written by $POD_WANT"
  if [ "$POD_HAVE" != "$POD_WANT" ]; then
    cat >&2 <<MSG
Error: CocoaPods version mismatch. Have $POD_HAVE, tvos/Podfile.lock needs $POD_WANT.

This is refused rather than warned about because an older CocoaPods does not fail here,
it silently drops pods and rewrites the checksums. tvos/Podfile says what that costs:
a Runner with no secure storage, which cannot keep a signed in session.

    gem install cocoapods -v $POD_WANT --user-install
MSG
    exit 1
  fi
fi

# The tvOS SDK is what builds for a real Apple TV. The simulator RUNTIME is a separate
# multi-gigabyte download and is not needed to build for hardware, so it is deliberately
# not required here. `flutter-tvos doctor` will still report it missing; that is expected.
if ! xcodebuild -showsdks 2>/dev/null | grep -q 'appletvos'; then
  echo "Error: no tvOS SDK in Xcode. Xcode > Settings > Platforms > tvOS." >&2
  exit 1
fi
echo "==> tvOS SDK: $(xcodebuild -showsdks 2>/dev/null | grep -m1 'appletvos' | awk '{print $NF}')"

cd "$REPO_ROOT"
echo "==> flutter-tvos pub get"
"$FLUTTER_TVOS" pub get

# tvos/Podfile runs scripts/restore_tvos_plugins.py itself and raises if the tvOS plugin
# list is still empty afterwards, so a silent plugin drop cannot get past this point.
echo "==> building tvOS ($MODE)"
# MOONFIN_TVOS is a compile-time constant (lib/util/platform_detection.dart reads it with
# bool.fromEnvironment). Without it the Dart side believes it is running on an iPhone:
# it picks AetherBackend and the iOS player UI instead of AppleTvBackend and the tvOS
# player, so nothing built without this flag is a test of the Apple TV app at all.
# The CI workflow (.github/workflows/build-tvos.yml) passes the same flag.
#
# SIMULATOR=1 builds for the Apple TV simulator instead of a real Apple TV.
DEST_FLAG=""
if [ "${SIMULATOR:-0}" = "1" ]; then DEST_FLAG="--simulator"; fi

# NATIVE PROBES IN THE PROFILE BUILD. Measured 2026-09-25: flutter-tvos builds
# the Xcode configuration `Release` for BOTH --release and --profile
# (~/flutter-tvos/lib/build_targets/application.dart, `configuration =
# isDebug ? 'Debug' : 'Release'`; it is why a profile build lands in
# Release-appletvos). The project's `Profile` configurations, where commit
# 737f9222a set MOONTV_PROBES, are never built by it, so every profile build
# since compiled MoonTvLog.probe, MoonTvProbeForwarder and the launch probe
# out, and no report from the television ever carried a "[native]" line.
#
# Flutter/Debug.xcconfig and Flutter/Release.xcconfig are rewritten by
# flutter-tvos on every build, so the hook is a project-level xcconfig it does
# not touch (tvos/Flutter/MoonTvRelease.xcconfig, on the project's Release
# configuration), which optionally includes the file written here. It exists
# for the length of a PROFILE build and nothing else: removed first for every
# mode, and again on exit, so a release built later cannot pick it up. The
# binary check after the build proves the outcome either way.
PROBES_XCCONFIG="$REPO_ROOT/tvos/Flutter/MoonTvProfileBuild.xcconfig"
rm -f "$PROBES_XCCONFIG"
trap 'rm -f "$PROBES_XCCONFIG"' EXIT
# MOONTV_DIAG_DEFINES (round 10): extra --dart-define flags for a profile DIAG build only (never
# with MOONTV_NO_TEST_REMOTE=1), e.g. --dart-define=NAME=value. (The grid's
# diagnostic hear-in-place define is retired: every build hears a grid picture in place, 2026-11-14.)
# MOONTV_DIAG_GRID (multi-picture Phase 0, 2026-10-30): the diagnostic grid's native
# engines (AppleTvDiagGridChannel) go only into the profile build that also carries the test
# remote, its one caller. Never into a release, never into MOONTV_NO_TEST_REMOTE=1; the binary
# check after the build proves it ("moonfin/diag_grid" in the Runner binary).
DIAG_GRID_CONDITION=""
if [ "$MODE" = "profile" ] && [ "${MOONTV_NO_TEST_REMOTE:-0}" != "1" ]; then DIAG_GRID_CONDITION=" MOONTV_DIAG_GRID"; fi
# SIRI (the owner 2026-11-17, Phase A: "Yes, do Phase A", household builds only):
# MOONTV_SIRI compiles the App Intents and App Shortcuts (ios/Runner/Intents)
# into the household's device builds, which are the PROFILE builds (the gate's
# real and diag apps). NEVER release: that is the App Store's line
# (tool/app_store/archive.sh), whose preflight refuses App Intents metadata.
# Not debug either: archive.sh runs a debug build on the store path (for
# flutter_assets), and the Debug configuration has no file of ours to put it
# in. MOONTV_NO_SIRI=1 builds a profile without it. The SIRI GATE after the
# build proves the outcome against the app.
# MOONTV_SIRI_VIDEO (Phase B, the Video schema, MoonTvVideoSchema.swift) is
# off until Xcode 27.3 is released: MOONTV_SIRI_VIDEO=1 adds it to a Siri
# profile build. The 27.2 SDK cannot compile it (the server scripts
# the design notes, "Phase B switch-on").
SIRI_CONDITION=""
SIRI_WANT=0
if [ "$MODE" = "profile" ] && [ "${MOONTV_NO_SIRI:-0}" != "1" ]; then
  SIRI_CONDITION=" MOONTV_SIRI"; SIRI_WANT=1
  if [ "${MOONTV_SIRI_VIDEO:-0}" = "1" ]; then SIRI_CONDITION="$SIRI_CONDITION MOONTV_SIRI_VIDEO"; fi
fi
# THE PRIVATE EXIT (the owner 2026-11-30, "Drop the private call" for the App Store):
# Back on Home going straight to the Apple TV Home Screen uses UIApplication's
# private `suspend` (MoonTvFlutterViewController.leaveToHomeScreen). It is
# compiled under MOONTV_HOUSEHOLD_EXIT, which only PROFILE builds get (the
# household's real and diag apps), or DEBUG. Release, the App Store's line,
# gets neither and shows the hold-Back hint; the PRIVATE EXIT GATE below proves
# it against the binary, and tool/app_store/preflight.py checks every archive.
if [ "$MODE" = "profile" ]; then
  cat > "$PROBES_XCCONFIG" <<XCCONFIG
// WRITTEN BY build-tvos.sh FOR ONE PROFILE BUILD AND DELETED WHEN IT EXITS.
// Not committed (tvos/.gitignore). See tvos/Flutter/MoonTvRelease.xcconfig.
SWIFT_ACTIVE_COMPILATION_CONDITIONS = \$(inherited) MOONTV_HOUSEHOLD_EXIT MOONTV_PROBES${DIAG_GRID_CONDITION}${SIRI_CONDITION}
XCCONFIG
fi

# WHICH BUILD THIS IS, on the About screen and the sign-in footer (the owner 2026-10-05,
# "Yes": the release tag in the app's version; lib/util/build_release.dart).
# MOONTV_RELEASE=<id> names it (a site tag such as release/2026-10-05.2);
# otherwise the app repo's exact tag on HEAD, otherwise its short commit hash. A
# git-archive tree has no .git, so a gate passes MOONTV_RELEASE=<hash> itself. Only
# letters, digits and . / _ - are kept; nothing at all leaves the define off.
if [ -z "${MOONTV_RELEASE:-}" ] && [ -e "$REPO_ROOT/.git" ]; then
  MOONTV_RELEASE="$(git -C "$REPO_ROOT" describe --tags --exact-match 2>/dev/null \
    || git -C "$REPO_ROOT" rev-parse --short=9 HEAD 2>/dev/null || true)"
fi
# ${...:-}: a git-archive gate tree has no .git, so with the variable unset
# nothing above set it, and under set -u a bare read stopped the build with
# "unbound variable" instead of building with no identifier.
MOONTV_RELEASE="$(printf '%s' "${MOONTV_RELEASE:-}" | tr -cd 'A-Za-z0-9._/-' | cut -c1-40)"
RELEASE_DEFINE=""
if [ -n "$MOONTV_RELEASE" ]; then RELEASE_DEFINE="--dart-define=MOONTV_RELEASE=$MOONTV_RELEASE"; fi
echo "==> build identifier: ${MOONTV_RELEASE:-none}"

# TRAILERS (round 9, lib/util/trailer_sources.dart): the Mac-signed household
# builds (debug, profile) fetch YouTube trailers in the app as before; the
# release line, which is the App Store's (tool/app_store/archive.sh), never
# does: there a YouTube trailer opens in the YouTube app. Never add
# MOONTV_YOUTUBE_STREAMS to the release line (App Review 5.2.3).
YOUTUBE_DEFINE="--dart-define=MOONTV_YOUTUBE_STREAMS=true"
# HOUSEHOLD (the owner 2026-11-09, lib/util/household_build.dart): the household's
# own builds (debug, profile) draw its test aids; the release line, the App
# Store's, never passes it (archive.sh refuses it).
HOUSEHOLD_DEFINE="--dart-define=MOONTV_HOUSEHOLD_BUILD=true"

# APP.FRAMEWORK'S MINIMUM tvOS (2026-11-17, the App Store preflight). flutter-tvos links
# App.framework with a bare `clang -arch arm64 -isysroot <sdk> -dynamiclib`, no -target and no
# version-min (lib/build_targets/application.dart), so clang falls back to the SDK's own version:
# store build 2026111607 shipped an App.framework for tvOS 27.2 inside an app that says 26.0, and an
# Apple TV on tvOS 26 would not load it. With no explicit target, clang reads TVOS_DEPLOYMENT_TARGET
# from the environment, so it is exported here at the project's own value (Runner.xcodeproj; the
# Xcode build that flutter-tvos runs sets the same value itself). The check after the build refuses
# an App.framework built for anything else, and tool/app_store/preflight.py fails one too.
TVOS_DEPLOYMENT_TARGET="$(sed -n 's/^[[:space:]]*TVOS_DEPLOYMENT_TARGET = \([0-9.]*\);$/\1/p' \
  "$REPO_ROOT/tvos/Runner.xcodeproj/project.pbxproj" | sort -u)"
case "$TVOS_DEPLOYMENT_TARGET" in
  ''|*[!0-9.]*) echo "Error: tvos/Runner.xcodeproj must set one TVOS_DEPLOYMENT_TARGET, found: ${TVOS_DEPLOYMENT_TARGET:-none}" >&2; exit 1 ;;
esac
export TVOS_DEPLOYMENT_TARGET
echo "==> tvOS deployment target: $TVOS_DEPLOYMENT_TARGET"

case "$MODE" in
  release) "$FLUTTER_TVOS" build tvos --release $DEST_FLAG --dart-define=MOONFIN_TVOS=true $RELEASE_DEFINE ;;
  # SIMULATOR=1 debug builds also carry the loopback test remote, because the
  # simulator delivers Mac arrow keys to the virtual Siri Remote as swipes and
  # never as key presses (measured 2026-09-13). A device debug build does not
  # get it, and release never can: see lib/util/debug_remote_server.dart.
  # CORRECTED 2026-09-13. This used to read ${SIMULATOR:+...}, which expands
  # whenever SIMULATOR is SET AND NON-EMPTY. `SIMULATOR=0 ./build-tvos.sh debug`
  # is a device build and it carried the loopback test remote anyway. Test the
  # VALUE, not whether the variable exists.
  debug)   "$FLUTTER_TVOS" build tvos --debug   $DEST_FLAG --dart-define=MOONFIN_TVOS=true $RELEASE_DEFINE $YOUTUBE_DEFINE $HOUSEHOLD_DEFINE \
             $( [ "${SIMULATOR:-0}" = "1" ] && echo --dart-define=MOONFIN_DEBUG_REMOTE=true ) ;;
  # PROFILE CARRIES THE LAN-BOUND TEST REMOTE. RELEASE MUST NEVER.
  #
  # the owner, 2026-09-19: "go ahead and install your button pusher, but leave a
  # note in the documentation that says never for the production release".
  # This is the note on the build side; lib/util/debug_remote_server.dart
  # carries the long form.
  #
  # Profile is the build that goes on the Apple TV while something is being
  # diagnosed, because release compiles every MTV- probe out. Adding the two
  # defines here lets the television be driven unattended over HTTP, which is
  # the only way to exercise a HOLD (the transport ladder needs real key
  # repeats) without a person sitting in front of it.
  #
  # The cost, stated plainly: any device on the household network can press
  # buttons on the television for as long as a profile build is installed.
  # Set MOONTV_NO_TEST_REMOTE=1 to build profile without it.
  #
  # Since 2026-11-17 (security review H1) the LAN remote answers only requests
  # carrying this build's random token in the X-MoonTV-Remote header, and the
  # app refuses the LAN binding without one. The token is made here, once per
  # profile build, and written to MOONTV_REMOTE_TOKEN_FILE (default
  # build/remote-token, mode 600) for the proof scripts; it is never printed.
  #
  # THE RELEASE LINE BELOW PASSES NEITHER DEFINE AND MUST NEVER BE MADE TO.
  profile)
    REMOTE_DEFINES=""
    if [ "${MOONTV_NO_TEST_REMOTE:-0}" != "1" ]; then
      REMOTE_TOKEN="$(openssl rand -hex 16)" || { echo "FAIL: no random token for the test remote" >&2; exit 1; }
      [ "${#REMOTE_TOKEN}" = 32 ] || { echo "FAIL: the test remote token is not 32 hex characters" >&2; exit 1; }
      REMOTE_TOKEN_FILE="${MOONTV_REMOTE_TOKEN_FILE:-$REPO_ROOT/build/remote-token}"
      mkdir -p "$(dirname "$REMOTE_TOKEN_FILE")"
      ( umask 077; printf '%s\n' "$REMOTE_TOKEN" > "$REMOTE_TOKEN_FILE" ) && chmod 600 "$REMOTE_TOKEN_FILE" \
        || { echo "FAIL: could not write the test remote token to $REMOTE_TOKEN_FILE" >&2; exit 1; }
      echo "==> test remote token written to $REMOTE_TOKEN_FILE (mode 600; send it as X-MoonTV-Remote)"
      REMOTE_DEFINES="--dart-define=MOONFIN_DEBUG_REMOTE=true --dart-define=MOONFIN_DEBUG_REMOTE_LAN=true --dart-define=MOONFIN_DEBUG_REMOTE_TOKEN=$REMOTE_TOKEN ${MOONTV_DIAG_DEFINES:-}"
    fi
    "$FLUTTER_TVOS" build tvos --profile $DEST_FLAG --dart-define=MOONFIN_TVOS=true $RELEASE_DEFINE $YOUTUBE_DEFINE $HOUSEHOLD_DEFINE $REMOTE_DEFINES ;;
  *) echo "Usage: [SIMULATOR=1] $0 [release|debug|profile]" >&2; exit 1 ;;
esac

# The AOT App.framework (device release and profile) must be built for the project's minimum, not the SDK's.
if [ "$MODE" != debug ] && [ "${SIMULATOR:-0}" != 1 ] && [ -f "$REPO_ROOT/tvos/Flutter/App.framework/App" ]; then
  APP_MINOS="$(xcrun vtool -show-build "$REPO_ROOT/tvos/Flutter/App.framework/App" 2>/dev/null | awk '/minos/{print $2; exit}')"
  if [ "$APP_MINOS" != "$TVOS_DEPLOYMENT_TARGET" ]; then
    echo "Error: tvos/Flutter/App.framework is built for tvOS ${APP_MINOS:-unknown}, the app for $TVOS_DEPLOYMENT_TARGET." >&2
    echo "       flutter-tvos no longer takes TVOS_DEPLOYMENT_TARGET from the environment; see the note above." >&2
    exit 1
  fi
  echo "==> App.framework minimum tvOS: $APP_MINOS"
fi

# FRESHNESS GATE. Two different failures have shipped a STALE app to the simulator and
# both cost a full round of testing against code that was not running:
#
#   1. A Dart compile error. The flutter build exits non-zero and this script stops, but
#      build/tvos/.../Runner.app is still sitting there from last time, so a separate
#      `simctl install` happily deploys the OLD binary and everything looks normal.
#   2. `SIMULATOR=1 ... release`. Flutter cannot AOT compile for a simulator, so the
#      engine falls back to Runner.app/flutter_assets/kernel_blob.bin, which a release
#      build NEVER regenerates. On 2026-09-12 that file was stuck at 10:18 and every
#      "release" install for the next ninety minutes ran it.
#
# Both are invisible: the app launches, logs normally, and behaves like the old code.
# So assert the opposite of what you want to be told: the compiled kernel must be NEWER
# than every Dart source that went into it. If it is not, fail loudly here rather than
# letting someone test a ghost.
if [ "${SIMULATOR:-0}" = "1" ]; then
  APP_DIR="$REPO_ROOT/build/tvos/$( [ "$MODE" = "debug" ] && echo Debug || echo Release )-appletvsimulator/Runner.app"
  KERNEL="$APP_DIR/flutter_assets/kernel_blob.bin"
  if [ ! -f "$KERNEL" ]; then
    echo "FAIL: no kernel_blob.bin at $KERNEL. Nothing was built; do not install." >&2
    exit 1
  fi
  # -newer is a plain mtime comparison, which is all that is needed and needs no stat
  # flags that differ between BSD and GNU.
  NEWEST_SRC="$(find "$REPO_ROOT/lib" "$REPO_ROOT/packages" -name '*.dart' -newer "$KERNEL" -print -quit 2>/dev/null || true)"
  if [ -n "$NEWEST_SRC" ]; then
    # Third way this bit, 2026-09-12 afternoon: the gate printed FAIL and exited 1,
    # and a `./build-tvos.sh | grep ... ; simctl install` pipeline swallowed the
    # exit status and installed the app anyway. A gate that only prints can be
    # walked past. So on failure the app is moved out from under `simctl install`:
    # there is then nothing at the expected path to deploy by accident. It is a
    # rename, not a delete, so the artifact can still be inspected.
    STALE="${APP_DIR%.app}.stale.app"
    rm -rf "$STALE"
    mv "$APP_DIR" "$STALE"
    echo >&2
    echo "FAIL: the built kernel is OLDER than a Dart source file." >&2
    echo "      kernel: $KERNEL" >&2
    echo "      newer:  $NEWEST_SRC" >&2
    echo "      The app has been moved to $STALE so it cannot be installed by" >&2
    echo "      mistake. Rebuild. See the freshness gate comment in this script." >&2
    exit 1
  fi
  echo "kernel_blob.bin is newer than every .dart source. Safe to install."

      fi

# The device Runner.app this run produced.
#
# ADDED 2026-09-19, replacing `find ... | head -1`. `find` returns directory
# order, not sorted order, so `head -1` picked whichever of Debug-appletvos
# and Release-appletvos the filesystem happened to list first. The shader
# fix-up below could therefore patch the bundle from a PREVIOUS build while
# printing that it had succeeded, and the bundle actually about to be
# installed kept its unusable shaders. Newest mtime is the one this run just
# wrote. Note that `flutter build tvos --profile` writes into
# Release-appletvos, not a Profile directory, which is why this cannot simply
# be derived from $MODE.
newest_device_app() {
  find "$REPO_ROOT/build/tvos" -maxdepth 2 -name 'Runner.app' -path '*appletvos*' \
    -exec stat -f '%m %N' {} + 2>/dev/null | sort -rn | head -1 | cut -d' ' -f2-
}

# -----------------------------------------------------------------------------
# SHADER FIX-UP. Works around a real gap in the tvOS toolchain, 2026-09-13.
#
# Every fragment shader in the bundle is compiled to SkSL ONLY, with no Metal
# runtime stage, while the engine runs on Metal. So EVERY shader fails to load
# at runtime, including Flutter's own ink_sparkle. The app degrades silently:
# liquid_glass_widgets catches the failure and falls back to a uniform blur, so
# the only trace is three lines in the log, and the message they print is
# misleading. The package tries the package-qualified path, and on ANY failure
# retries a bare path meant for unit tests, so what reaches the log is always
# "Asset 'shaders/x.frag' not found" when the asset is in fact present.
#
# The real error, obtained by calling FragmentProgram.fromAsset directly:
#   Asset '...progressive_blur.frag' does not contain appropriate runtime
#   stage data for current backend (Metal).
#
# Measured: the tvOS build produces 13992 bytes of SkSL; the macOS target
# produces 6640 bytes containing #include <metal_stdlib>. flutter_tools'
# _shaderTargetsFromTargetPlatform has a case for ios giving
# --runtime-stage-metal and no case for tvOS at all.
#
# CORRECTED 2026-09-13, second pass. This block first lived INSIDE the
# `if SIMULATOR` guard, so a real Apple TV would have received no Metal shaders
# at all and the workaround would have helped only the machine it was written
# on. It now runs for every target and picks the engine artefacts to match.
#
# Deliberately not a patch to the vendored toolchain: `flutter-tvos` self
# updates on every invocation and could silently revert it. Non-fatal by
# design; if anything is missing the app runs on the uniform-blur fallback
# exactly as before.
if [ "${SIMULATOR:-0}" = "1" ]; then
  SHADER_ENGINE="tvos_debug_sim_arm64"
  SHADER_APP="$REPO_ROOT/build/tvos/$( [ "$MODE" = "debug" ] && echo Debug || echo Release )-appletvsimulator/Runner.app"
elif [ "$MODE" = "release" ]; then
  SHADER_ENGINE="tvos_release_arm64"
  SHADER_APP="$(newest_device_app)"
elif [ "$MODE" = "profile" ]; then
  # CORRECTED 2026-09-19. Profile fell through to the `else` below and was
  # handed tvos_debug_arm64, the DEBUG engine's impellerc and shader_lib, for
  # a profile build. `ls ~/flutter-tvos/engine_artifacts` lists a
  # tvos_profile_arm64 right there; nothing was using it. A profile build is
  # the build that goes on the television while anything is being diagnosed,
  # because release compiles every MTV- probe out (lib/util/mtv_probe.dart),
  # so it is exactly the build whose shaders need to be right.
  SHADER_ENGINE="tvos_profile_arm64"
  SHADER_APP="$(newest_device_app)"
else
  SHADER_ENGINE="tvos_debug_arm64"
  SHADER_APP="$(newest_device_app)"
fi
ENGINE_DIR="$TC/flutter-tvos/engine_artifacts/$SHADER_ENGINE/clang_arm64"
IMPELLERC="$ENGINE_DIR/impellerc"
SHADER_LIB="$ENGINE_DIR/shader_lib"
GLASS_SRC="$(find "${PUB_CACHE:-$HOME/.pub-cache}/hosted/pub.dev" -maxdepth 1 -type d -name 'liquid_glass_widgets-*' 2>/dev/null | sort | tail -1)/shaders"
GLASS_DEST="$SHADER_APP/flutter_assets/packages/liquid_glass_widgets/shaders"
if [ -n "$SHADER_APP" ] && [ -x "$IMPELLERC" ] && [ -d "$GLASS_SRC" ] && [ -d "$GLASS_DEST" ]; then
  SHADER_TMP="$(mktemp -d)"
  SHADER_N=0
  for SHADER in "$GLASS_SRC"/*.frag; do
    SHADER_BASE="$(basename "$SHADER")"
    if "$IMPELLERC" --sksl --runtime-stage-metal --iplr \
        --sl="$SHADER_TMP/$SHADER_BASE" --spirv="$SHADER_TMP/$SHADER_BASE.spv" \
        --input="$SHADER" --input-type=frag \
        --include="$GLASS_SRC" --include="$SHADER_LIB" >/dev/null 2>&1; then
      cp "$SHADER_TMP/$SHADER_BASE" "$GLASS_DEST/$SHADER_BASE"
      SHADER_N=$((SHADER_N + 1))
    else
      echo "WARN: could not recompile $SHADER_BASE for Metal; it will fall back to a uniform blur." >&2
    fi
  done
  rm -rf "$SHADER_TMP"
  echo "recompiled $SHADER_N glass shaders for Metal from $SHADER_ENGINE"
else
  echo "WARN: skipping the Metal shader fix-up; impellerc, the sources or the built app were not found." >&2
  echo "      The app will run on the uniform-blur fallback." >&2
fi

# NATIVE PROBE GATE. The check that would have caught the profile build above
# compiling the native probes out for two days (2026-09-23 to 2026-09-25)
# while every Dart probe kept printing. "moontv/native_probe" is the method
# channel MoonTvProbeForwarder opens (tvos/Runner/AppDelegate.swift), the
# contract with lib/util/native_probe_channel.dart; it is compiled under
# `#if DEBUG || MOONTV_PROBES`, so its presence in the Runner binary is the
# native probes' presence. Debug and profile must carry it. Release must NOT,
# ever (the 2026-09-13 audit found ninety-nine probes in release; see the
# MoonTvLog comment), so the same string is asserted absent there. As with the
# freshness gate, a failure moves the app aside so nothing installs it.
PROBE_MARK="moontv/native_probe"
PROBE_BIN="$SHADER_APP/Runner"
if [ -z "$SHADER_APP" ] || [ ! -f "$PROBE_BIN" ]; then
  echo "FAIL: no Runner binary to check for native probes (looked in '$SHADER_APP'). Do not install." >&2
  exit 1
fi
# `grep -c`, not `grep -q`: this script runs under `set -o pipefail`, and `-q`
# exits on the first match while `strings` is still writing, which kills
# `strings` with SIGPIPE and turns a FOUND string into a failed pipeline. That
# is exactly what the first run of this gate did (2026-09-25): it moved a
# correct build aside. `-c` reads everything; its exit status is 1 for a
# count of zero, hence the `|| true`.
# A debug build (device or simulator) keeps the app's code in Runner.debug.dylib and leaves Runner a stub, so
# the mark is looked for in both (found 2026-11-14: every debug gate run had "failed" this check, always counted
# as normal).
PROBE_HITS=0
for PROBE_FILE in "$PROBE_BIN" "$(dirname "$PROBE_BIN")/Runner.debug.dylib"; do
  [ -f "$PROBE_FILE" ] || continue
  n="$(strings "$PROBE_FILE" | grep -c -F "$PROBE_MARK" || true)"
  PROBE_HITS=$(( PROBE_HITS + ${n:-0} ))
done
if [ "${PROBE_HITS:-0}" -gt 0 ]; then PROBE_PRESENT=1; else PROBE_PRESENT=0; fi
PROBE_WANT=1
[ "$MODE" = "release" ] && PROBE_WANT=0
if [ "$PROBE_PRESENT" != "$PROBE_WANT" ]; then
  STALE="${SHADER_APP%.app}.probe-gate-failed.app"
  rm -rf "$STALE"
  mv "$SHADER_APP" "$STALE"
  echo >&2
  if [ "$PROBE_WANT" = "1" ]; then
    echo "FAIL: this $MODE build carries NO native probes: '$PROBE_MARK' is not in $PROBE_BIN." >&2
    echo "      MOONTV_PROBES did not reach the Swift compiler. Check that Runner.xcodeproj's" >&2
    echo "      project-level Release configuration still bases on Flutter/MoonTvRelease.xcconfig" >&2
    echo "      and that $PROBES_XCCONFIG was written (profile) or DEBUG is set (debug)." >&2
  else
    echo "FAIL: this RELEASE build carries the native probes: '$PROBE_MARK' is in $PROBE_BIN." >&2
    echo "      Release must never. A stale $PROBES_XCCONFIG or MOONTV_PROBES/DEBUG on a" >&2
    echo "      Release configuration is the likely cause." >&2
  fi
  echo "      The app has been moved to $STALE so it cannot be installed by mistake." >&2
  exit 1
fi
if [ "$PROBE_WANT" = "1" ]; then
  echo "native probes present in $MODE binary ('$PROBE_MARK' found). MoonTvLog.probe lines will reach the report as [native]."
else
  echo "native probes absent from release binary, as required."
fi

# PRIVATE EXIT GATE (the owner 2026-11-30). Each branch of
# MoonTvFlutterViewController.leaveToHomeScreen passes its own mark to Dart, so
# exactly one literal is in the Runner: "MTV-HOUSEHOLD-EXIT" where the private
# `suspend` exit is compiled (profile: the household's builds), and
# "MTV-STORE-EXIT-HINT" where it is not (release: the App Store's line). The
# `suspend` selector itself proves nothing: AetherEngine, linked statically,
# names the public URLSessionDataTask.suspend(), so every Runner has it (the
# first version of this gate failed every release build; re-review 2026-11-30).
# Debug is not checked (DEBUG compiles the household branch on purpose, in
# Runner.debug.dylib).
if [ "$MODE" != "debug" ]; then
  EXIT_HOUSE="$( (LC_ALL=C strings -a "$PROBE_BIN" | grep -c -x 'MTV-HOUSEHOLD-EXIT') || true)"
  EXIT_STORE="$( (LC_ALL=C strings -a "$PROBE_BIN" | grep -c -x 'MTV-STORE-EXIT-HINT') || true)"
  EXIT_HOUSE="${EXIT_HOUSE:-0}"; EXIT_STORE="${EXIT_STORE:-0}"
  if [ "$MODE" = "release" ]; then EXIT_OK=$([ "$EXIT_HOUSE" = 0 ] && [ "$EXIT_STORE" -gt 0 ] && echo 1 || echo 0)
  else EXIT_OK=$([ "$EXIT_HOUSE" -gt 0 ] && [ "$EXIT_STORE" = 0 ] && echo 1 || echo 0); fi
  if [ "$EXIT_OK" != 1 ]; then
    STALE="${SHADER_APP%.app}.exit-gate-failed.app"
    rm -rf "$STALE"; mv "$SHADER_APP" "$STALE"
    if [ "$MODE" = "release" ]; then
      echo "FAIL: this RELEASE build is not the store exit (household mark $EXIT_HOUSE, store mark $EXIT_STORE): MOONTV_HOUSEHOLD_EXIT or DEBUG reached a Release build (a stale $PROBES_XCCONFIG?), so it may carry the private suspend call (App Review 2.5.1)." >&2
    else
      echo "FAIL: this $MODE build is not the household exit (household mark $EXIT_HOUSE, store mark $EXIT_STORE): MOONTV_HOUSEHOLD_EXIT did not reach the Swift compiler, so Back on Home would show the hint on the household's TVs." >&2
    fi
    echo "      The app has been moved to $STALE so it cannot be installed by mistake." >&2
    exit 1
  fi
  if [ "$MODE" = "release" ]; then echo "store exit in release binary (MTV-STORE-EXIT-HINT; no private suspend call)."
  else echo "household exit in $MODE binary (MTV-HOUSEHOLD-EXIT; the private suspend call is compiled)."; fi
fi

# TEST REMOTE GATE (best-practices audit 2026-10-11, A-4). The rule "the LAN
# test remote is NEVER in a release" (the owner, 2026-09-19) used to rest on two
# source lines in lib/util/debug_remote_server.dart staying as they are and on
# the release line above passing neither define. This proves the outcome
# against the compiled Dart instead, exactly as the native probe gate does:
# `debugRemoteBinaryMarker` ("moontv/debug_remote") sits inside the remote's
# guarded body, so an AOT build that compiled the remote out has no copy of it
# and a build that kept it has one. Release must have none; profile must have
# it unless MOONTV_NO_TEST_REMOTE=1 asked for a profile build without it.
# Debug is not checked: a debug build runs from kernel_blob.bin, which is not
# tree-shaken by the defines and carries the literal either way.
REMOTE_MARK="moontv/debug_remote"
APP_BIN="$SHADER_APP/Frameworks/App.framework/App"
if [ "$MODE" = "release" ] || [ "$MODE" = "profile" ]; then
  if [ ! -f "$APP_BIN" ]; then
    echo "FAIL: no compiled Dart to check for the test remote (looked for $APP_BIN). Do not install." >&2
    exit 1
  fi
  REMOTE_HITS="$(strings "$APP_BIN" | grep -c -F "$REMOTE_MARK" || true)"
  if [ "${REMOTE_HITS:-0}" -gt 0 ]; then REMOTE_PRESENT=1; else REMOTE_PRESENT=0; fi
  REMOTE_WANT=0
  if [ "$MODE" = "profile" ] && [ "${MOONTV_NO_TEST_REMOTE:-0}" != "1" ]; then REMOTE_WANT=1; fi
  if [ "$REMOTE_PRESENT" != "$REMOTE_WANT" ]; then
    STALE="${SHADER_APP%.app}.remote-gate-failed.app"
    rm -rf "$STALE"
    mv "$SHADER_APP" "$STALE"
    echo >&2
    if [ "$REMOTE_WANT" = "1" ]; then
      echo "FAIL: this profile build carries NO test remote: '$REMOTE_MARK' is not in $APP_BIN." >&2
      echo "      MOONFIN_DEBUG_REMOTE did not reach the Dart compiler (or the marker moved)." >&2
    else
      echo "FAIL: this $MODE build CARRIES THE TEST REMOTE: '$REMOTE_MARK' is in $APP_BIN." >&2
      echo "      Release must never. A define leaked into the release line, or kReleaseMode" >&2
      echo "      no longer guards lib/util/debug_remote_server.dart." >&2
    fi
    echo "      The app has been moved to $STALE so it cannot be installed by mistake." >&2
    exit 1
  fi
  if [ "$REMOTE_WANT" = "1" ]; then
    echo "test remote present in profile binary ('$REMOTE_MARK' found): the LAN button-pusher is in this build, diagnostic use only."
  else
    echo "test remote absent from $MODE binary, as required."
  fi
fi

# DIAGNOSTIC GRID GATE (multi-picture Phase 0). The native grid engines must be in exactly the
# builds that carry the test remote and in no other: the channel name is a literal in the Runner
# binary when AppleTvDiagGridChannel was compiled in.
GRID_MARK="moonfin/diag_grid"
RUNNER_BIN="$SHADER_APP/Runner"
if [ "$MODE" = "release" ] || [ "$MODE" = "profile" ]; then
  if [ ! -f "$RUNNER_BIN" ]; then
    echo "FAIL: no Runner binary to check for the diagnostic grid (looked for $RUNNER_BIN). Do not install." >&2
    exit 1
  fi
  GRID_HITS="$(strings "$RUNNER_BIN" | grep -c -F "$GRID_MARK" || true)"
  if [ "${GRID_HITS:-0}" -gt 0 ]; then GRID_PRESENT=1; else GRID_PRESENT=0; fi
  if [ "$GRID_PRESENT" != "$REMOTE_WANT" ]; then
    STALE="${SHADER_APP%.app}.grid-gate-failed.app"
    rm -rf "$STALE"
    mv "$SHADER_APP" "$STALE"
    echo "FAIL: diagnostic grid present=$GRID_PRESENT but test remote wanted=$REMOTE_WANT in this $MODE build." >&2
    echo "      The app has been moved to $STALE so it cannot be installed by mistake." >&2
    exit 1
  fi
  if [ "$GRID_PRESENT" = "1" ]; then
    echo "diagnostic grid present in profile binary ('$GRID_MARK' found): diagnostic use only."
  else
    echo "diagnostic grid absent from $MODE binary, as required."
  fi
fi

# SIRI GATE (2026-11-17). App Intents metadata (Runner.app/Metadata.appintents,
# written by Xcode's App Intents step from the compiled intents) must be in
# exactly the Siri profile builds: present there and naming the App
# Shortcuts provider, absent from release (the App Store's) and from a
# MOONTV_NO_SIRI=1 profile. Phase B's play intent (MoonTvPlayContentIntent)
# must be absent unless MOONTV_SIRI_VIDEO=1 asked for it.
if [ "$MODE" = "release" ] || [ "$MODE" = "profile" ]; then
  SIRI_META="$SHADER_APP/Metadata.appintents"
  if [ -d "$SIRI_META" ]; then SIRI_PRESENT=1; else SIRI_PRESENT=0; fi
  SIRI_FAIL=""
  if [ "$SIRI_PRESENT" != "$SIRI_WANT" ]; then
    SIRI_FAIL="App Intents metadata present=$SIRI_PRESENT but wanted=$SIRI_WANT in this $MODE build"
  elif [ "$SIRI_PRESENT" = "1" ]; then
    SHORTCUT_HITS="$(cat "$SIRI_META"/* 2>/dev/null | grep -c -F MoonTvShortcuts || true)"
    VIDEO_HITS="$(cat "$SIRI_META"/* 2>/dev/null | grep -c -F MoonTvPlayContentIntent || true)"
    VIDEO_WANT=0; [ "${MOONTV_SIRI_VIDEO:-0}" = "1" ] && VIDEO_WANT=1
    if [ "${SHORTCUT_HITS:-0}" -eq 0 ]; then
      SIRI_FAIL="the App Intents metadata names no MoonTvShortcuts (no App Shortcuts)"
    elif [ "$VIDEO_WANT" = "0" ] && [ "${VIDEO_HITS:-0}" -gt 0 ]; then
      SIRI_FAIL="Phase B (MoonTvPlayContentIntent) is in the metadata but MOONTV_SIRI_VIDEO was not asked for"
    elif [ "$VIDEO_WANT" = "1" ] && [ "${VIDEO_HITS:-0}" -eq 0 ]; then
      SIRI_FAIL="MOONTV_SIRI_VIDEO=1 but MoonTvPlayContentIntent is not in the metadata"
    fi
  fi
  if [ -n "$SIRI_FAIL" ]; then
    STALE="${SHADER_APP%.app}.siri-gate-failed.app"
    rm -rf "$STALE"
    mv "$SHADER_APP" "$STALE"
    echo "FAIL: $SIRI_FAIL." >&2
    echo "      The app has been moved to $STALE so it cannot be installed by mistake." >&2
    exit 1
  fi
  if [ "$SIRI_PRESENT" = "1" ]; then
    echo "Siri present in profile binary (App Intents metadata with the App Shortcuts): household use only."
  else
    echo "Siri absent from $MODE build (no App Intents metadata), as required."
  fi
fi

echo
echo "==> done. Output under $REPO_ROOT/build/tvos/"
ls -la "$REPO_ROOT/build/tvos/" 2>/dev/null || true
cat <<'MSG'

To put it on the Apple TV: open tvos/Runner.xcworkspace in Xcode, pick your Apple TV as
the destination, set a signing team on the Runner target, and Run. There are no signing
identities on this Mac yet, so the first device install has to go through Xcode.
MSG
