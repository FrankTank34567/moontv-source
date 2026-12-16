#!/bin/bash
# Archives Moon TV for App Store Connect (TestFlight, then App Review) and
# exports the signed .ipa. UPLOADS NOTHING: the upload is its own step, done
# only when the owner says so (the server scripts the release notes).
#
#   tool/app_store/archive.sh tvos|ios [build number]
#   EXPORT_ARCHIVE=<.xcarchive> tool/app_store/archive.sh tvos|ios <build number>
#     (export only, of an archive this script already built, fixed and checked)
#
# Output: build/app-store/<platform>/MoonTV-<platform>-<build>.xcarchive and
# build/app-store/<platform>/export/*.ipa.
#
# Build number: one number for both platforms, rising with every upload
# (App Store Connect refuses a build number it has seen for the version).
# Default: the UTC hour, YYYYMMDDHH (2026103104), which is above pubspec's
# 30000149 and needs no file edited. The version (2.5.1) is pubspec's.
#
# Signing: team <team ID>, automatic. The first run makes the Apple
# Distribution certificate and the App Store profiles itself.
#
# tvOS is a RELEASE build (build-tvos.sh release: native probes and the LAN
# test remote are proved absent from the binaries), then an Xcode archive of
# the same tree. A DEBUG build runs first, as in every gate: it is what writes
# tvos/Flutter/flutter_assets, which the "Copy flutter_assets" phase puts in
# the app; a profile or release build alone leaves the app with NO
# flutter_assets (found 2026-10-31: no fonts, images or shaders). The debug
# build is expected to stop at its probe guard after writing them. build-tvos.sh's Metal shader fix-up patches the built app,
# while an archive copies flutter_assets from tvos/Flutter/flutter_assets, so
# the fixed shaders are copied there before archiving and checked after.
#
# iOS signs with Runner/RunnerPush.entitlements (RunnerFreeTeam plus
# aps-environment, 2026-11-18; PUSH=0: RunnerFreeTeam, no push), no
# multicast/CarPlay until Apple grants those managed capabilities:
# ENTITLEMENTS= to change. The export must leave aps-environment
# "production" in the app (check_ipa refuses anything else).
# CARPLAY=audio|video is the one switch for CarPlay and HomeView, once Apple
# has granted that entitlement (the server scripts docs/HOMEVIEW-ON-APPROVAL.md):
# it signs with Runner/RunnerCarPlayAudio.entitlements or
# Runner/RunnerCarPlayVideo.entitlements (exactly one CarPlay key each) and
# sets MOONTV_CARPLAY_CATEGORY, which tells the app which tabs it may show.
# Unset (the default): no CarPlay, as before.
# DART_DEFINES="--dart-define=..." adds defines (e.g. the phone tunnel);
# never the YouTube streams, the test remote or MOONTV_HOUSEHOLD_BUILD.
#
# FROM A COMMIT, IN A NEUTRAL FOLDER (2026-11-15). The build never runs in the
# checkout: REF (default HEAD) is `git archive`d to MOONTV_STORE_DIR (default
# /private/tmp/moontv-store/app), the engine is cloned there at the gitlink's
# commit (from ENGINE_SRC, else this checkout's engine/AetherEngine, else any
# worktree's), the pub cache is reached through a link in that folder, and
# Xcode's DerivedData lives there too. So the archive matches a commit whatever
# the working tree holds, and the paths compiled into the app (the Dart
# snapshot keeps a file:// URI for every library under lib/, 1,275 of them in a
# profile build of the household tree) name /private/tmp/moontv-store, not the
# Mac's folders. The results come back to build/app-store/<platform>/ here, and
# the neutral folder is deleted (KEEP_STORE_DIR=1 keeps it).
#
# BEFORE EXPORT, every archive gets (tool/app_store/):
#   release_info_plist.py: the Dart VM service Bonjour types out of Info.plist;
#     with CARPLAY unset, the CarPlay scene and MoonTVCarPlayCategory out too.
#     Its check (on the archive and on the exported app) also fails any bundle
#     whose binaries reference a privacy-guarded class (CLLocationManager,
#     AVCaptureDevice, PHPhotoLibrary, ...) without the usage string Apple
#     wants for it (ITMS-90683 on 2026111604: DKCamera's CLLocationManager),
#     and any binary that names requestAlwaysAuthorization without
#     NSLocationAlwaysAndWhenInUseUsageDescription (ITMS-90683 on 2026111606:
#     permission_handler's location strategy, compiled in because Info.plist
#     gained the When In Use string). iOS builds source
#     ios/scripts/permission_handler_defines.sh, so permission_handler
#     compiles the microphone only, whatever Info.plist holds; check_app
#     fails a Runner that still has its location strategy.
#   privacy_manifests.py fix also removes an empty NSPrivacyAccessedAPITypes
#     array from every manifest in the app (TN3181 calls it invalid; most were
#     the plugins' own, in their SwiftPM resource bundles).
#   privacy_manifests.py fix: a PrivacyInfo.xcprivacy in each embedded framework
#     that imports a required-reason API and ships none (FFmpeg's AetherLibavformat,
#     AetherLibavutil, AetherLibzvbi (FFmpegBuild 3.10.2 ships its own); PDFium, libretro_host on iOS (LzmaSDK_ObjC until 2026-11-17, UnrarKit
#     until 2026-11-16, when it left the iOS app);
#     the four *_tvos plugin forks), from tool/app_store/privacy/<name>.xcprivacy.
#   framework_minos.py fix: every embedded framework's binary at or below the
#     app's MinimumOSVersion and its Info.plist saying the binary's minos. Xcode
#     embeds libass-build's static frameworks as empty stubs linked for 100.0
#     (their plist's), which it lowers to the app's; FFmpegBuild's plists say
#     26.0 over binaries built for 16.0, which it rewrites to 16.0. A framework
#     with code above the app's minimum stops the archive.
#   Any embedded framework whose binary names a folder of this Mac only in its
#     debug symbol table (CocoaPods frameworks keep their source paths there:
#     the tvOS plugin forks build from the pub cache, /path/to/projects/...) is
#     stripped of debug symbols (strip -S; the archive's dSYMs keep them).
#   The changed bundles and the app are re-signed with the archive's identity.
#
# SIGNING FOR EXPORT (since 2026-11-16, SIGNING=manual, the default): no Apple
# Account and no cloud signing. A local Apple Distribution certificate (made
# with the App Store Connect API, private key never on disk outside a keychain)
# lives in a keychain of its own, $SIGNING_DIR/moontv-signing.keychain-db, whose
# random password is in moontv-signing.keychain.password next to it; the App
# Store profiles for every bundle (made with the API too) are in
# $SIGNING_DIR/profiles. For the export only, the script unlocks that keychain,
# adds it to the user keychain search list, copies in the profiles Xcode does
# not already have, and exports with signingStyle manual; a trap puts the
# search list back, removes the copied profiles and locks the keychain again,
# also on failure. The profile for each bundle is picked from the profiles
# folder by application identifier and platform. Renewal (certificate and
# profiles end 2027-11-17): .spec/APP-STORE-READINESS-2026-11-16.md.
# SIGNING=cloud is the old way (cloud-managed Apple Distribution): it needs an
# Apple Account signed in to Xcode (Settings > Accounts) that xcodebuild can
# see, or an App Store Connect API key whose role may use cloud-managed
# certificates (Admin; an App Manager key fails "Cloud signing permission
# error"): ASC_KEY_PATH=<.p8> ASC_KEY_ID=<key id> ASC_KEY_ISSUER=<issuer id>,
# passed to xcodebuild as -authenticationKey*. With neither, the export fails
# with "No Accounts" (2026-11-15), so the script refuses before building.
# ARCHIVE_ONLY=1 builds, fixes and checks the archive and stops before export.
# AFTER EXPORT, the .ipa's app is unpacked and checked: Apple Distribution, no
# get-task-allow, every manifest (privacy_manifests.py check), the plist, no
# test remote, no native probes, and no personal path (household, /path/to/projects,
# /Users/<user>) in any file.
# PREFLIGHT (since 2026-11-17): tool/app_store/preflight.sh runs on the archive
# before export and on the .ipa after it: every check App Store Connect runs on
# an upload that can be run here (preflight.py, purpose_strings.py, the
# manifests, the notices, the privacy scan) and, on the .ipa, Apple's own
# `xcrun altool --validate-app`. Any FAIL stops the script. Before "Add for
# Review", tool/app_store/preflight-metadata.sh checks the store record.
set -euo pipefail
PLATFORM="${1:?usage: $0 tvos|ios [build number]}"
BN="${2:-$(date -u +%Y%m%d%H)}"
TEAM="${TEAM:-<team ID>}"
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
OPTS="$ROOT/tool/app_store/ExportOptions-AppStoreConnect.plist"
OUT="$ROOT/build/app-store/$PLATFORM"
ARCHIVE="$OUT/MoonTV-$PLATFORM-$BN.xcarchive"
# the owner's Mac keeps the tools in /path/to/toolchains, out of his home folder (it syncs to his other
# computers; 2026-11-14): toolchains/env.sh sets MOONTV_TOOLCHAINS and the cache locations. Elsewhere, $HOME as before.
[ -f /path/to/toolchains/env.sh ] && . /path/to/toolchains/env.sh
TC="${MOONTV_TOOLCHAINS:-$HOME}"
export PATH="${GEM_HOME:-$HOME/.gem/ruby/2.6.0}/bin:$TC/flutter/bin:$PATH"
export RUBYOPT="${RUBYOPT:--rlogger}"
# The defines no App Store build may carry, refused before anything else
# (test/util/household_build_gate_test.dart runs this from a copy).
case " ${DART_DEFINES:-} " in
  *MOONTV_YOUTUBE_STREAMS*|*MOONFIN_DEBUG_REMOTE*|*MOONTV_HOUSEHOLD_BUILD*)
    echo "FAIL: DART_DEFINES asks for in-app YouTube streams, the test remote or a household build; never in an App Store build" >&2; exit 2 ;;
esac
case "$BN" in ''|*[!0-9]*) echo "build number must be digits: $BN" >&2; exit 2 ;; esac
# The in-app tunnel (iPhone/iPad) is in a store build only when the defines ask
# for it; otherwise its WireGuard is compiled and linked out (MOONTV_NO_APP_TUNNEL,
# ios/Runner/AppTunnelChannel.swift) and check_app proves it absent.
TUNNEL=0
case " ${DART_DEFINES:-} " in *MOONFIN_APP_TUNNEL=true*) TUNNEL=1 ;; esac
[ "$PLATFORM" = ios ] || TUNNEL=0
CARPLAY="${CARPLAY:-}"
case "$CARPLAY" in
  '') CARPLAY_ENTITLEMENTS=Runner/RunnerFreeTeam.entitlements ;;
  audio) CARPLAY_ENTITLEMENTS=Runner/RunnerCarPlayAudio.entitlements ;;
  video) CARPLAY_ENTITLEMENTS=Runner/RunnerCarPlayVideo.entitlements ;;
  *) echo "CARPLAY must be audio, video or unset: $CARPLAY" >&2; exit 2 ;;
esac
# PUSH (2026-11-18): with CARPLAY unset the app signs with
# Runner/RunnerPush.entitlements, RunnerFreeTeam plus aps-environment, for the
# household's emergency alert notifications (the server scripts
# docs/EMERGENCY-ALERTS-API.md 7). PUSH=0 signs with RunnerFreeTeam as before
# (no notifications on that build). The CarPlay files carry no push yet.
if [ -z "$CARPLAY" ] && [ "${PUSH:-1}" != 0 ]; then CARPLAY_ENTITLEMENTS=Runner/RunnerPush.entitlements; fi
if [ -n "$CARPLAY" ] && [ -n "${ENTITLEMENTS:-}" ] && [ "$ENTITLEMENTS" != "$CARPLAY_ENTITLEMENTS" ]; then
  echo "CARPLAY=$CARPLAY signs with $CARPLAY_ENTITLEMENTS; ENTITLEMENTS=$ENTITLEMENTS says otherwise" >&2; exit 2
fi
cd "$ROOT"

# Signing for export (see SIGNING FOR EXPORT above).
SIGNING="${SIGNING:-manual}"
case "$SIGNING" in manual|cloud) ;; *) echo "SIGNING must be manual or cloud: $SIGNING" >&2; exit 2 ;; esac
SIGNING_DIR="${SIGNING_DIR:-/path/to/signing}"
SIGN_KC="$SIGNING_DIR/moontv-signing.keychain-db"
SIGN_KC_PW="$SIGNING_DIR/moontv-signing.keychain.password"
SIGN_PROFILES="$SIGNING_DIR/profiles"
XCODE_PROFILES="$HOME/Library/Developer/Xcode/UserData/Provisioning Profiles"

# Manual signing is ready: the keychain, its password, a valid Apple
# Distribution identity in it, and at least one profile. Prints why not.
manual_signing_ready() {
  [ -f "$SIGN_KC" ] && [ -r "$SIGN_KC_PW" ] || { echo "no signing keychain or password in $SIGNING_DIR"; return 1; }
  security find-identity -v -p codesigning "$SIGN_KC" 2>/dev/null | grep -q '"Apple Distribution: ' \
    || { echo "no valid Apple Distribution identity in $SIGN_KC (expired or revoked?)"; return 1; }
  ls "$SIGN_PROFILES"/*.mobileprovision >/dev/null 2>&1 || { echo "no profiles in $SIGN_PROFILES"; return 1; }
}

if [ -z "${MOONTV_STORE_INNER:-}" ] && [ -z "${EXPORT_ARCHIVE:-}" ]; then
  # Outer run: make the neutral tree from the commit and run this script there.
  REF="${REF:-HEAD}"
  COMMIT="$(git rev-parse --verify --quiet "$REF^{commit}" 2>/dev/null)" \
    || { echo "no commit $REF here, so no engine/AetherEngine gitlink: nothing to archive" >&2; exit 2; }
  SHORT="$(git rev-parse --short "$COMMIT")"
  STORE="${MOONTV_STORE_DIR:-/private/tmp/moontv-store}"
  case "$STORE" in /Users/*|"$HOME"*) echo "MOONTV_STORE_DIR must be outside /Users (its path is compiled into the app): $STORE" >&2; exit 2 ;; esac
  case "$(basename "$STORE")" in *moontv*) ;; *) echo "MOONTV_STORE_DIR must be a folder of its own named *moontv* (it is deleted): $STORE" >&2; exit 2 ;; esac
  want="$(git rev-parse --quiet --verify "$COMMIT:engine/AetherEngine" 2>/dev/null)" \
    || { echo "$SHORT has no engine/AetherEngine gitlink" >&2; exit 2; }
  # Paths here have spaces ("My Projects"), so one per line.
  ENGINE_FROM="$({ [ -n "${ENGINE_SRC:-}" ] && echo "$ENGINE_SRC"; echo "$ROOT/engine/AetherEngine"
      git worktree list --porcelain | sed -n 's/^worktree //p' | sed 's|$|/engine/AetherEngine|'; } |
    while IFS= read -r c; do
      [ -e "$c/.git" ] && git -C "$c" cat-file -e "$want^{commit}" 2>/dev/null && { echo "$c"; break; }
    done || true)"
  [ -n "$ENGINE_FROM" ] || { echo "no engine/AetherEngine checkout has $want (set ENGINE_SRC)" >&2; exit 2; }
  if [ -n "$(git status --porcelain --untracked-files=no)" ]; then
    echo "note: the working tree has changes; the archive is built from $SHORT and does not include them"
  fi
  if [ "${ARCHIVE_ONLY:-0}" != 1 ] && [ "$SIGNING" = manual ] && ! why="$(manual_signing_ready)"; then
    echo "FAIL: SIGNING=manual cannot sign the export: $why." >&2
    echo "  Renew as in .spec/APP-STORE-READINESS-2026-11-16.md, or SIGNING=cloud, or ARCHIVE_ONLY=1." >&2
    exit 2
  fi
  if [ "${ARCHIVE_ONLY:-0}" != 1 ] && [ "$SIGNING" = cloud ] && [ -z "${ASC_KEY_PATH:-}" ] \
     && ! defaults read com.apple.dt.Xcode DVTDeveloperAccountManagerAppleIDLists 2>/dev/null | grep -qE '@|identifier = '; then   # Xcode 27 lists accounts by id, not email (2026-11-15)
    echo "FAIL: no Apple Account in Xcode (Settings > Accounts) and no ASC_KEY_PATH/ASC_KEY_ID/ASC_KEY_ISSUER:" >&2
    echo "  the export cannot sign for distribution (\"No Accounts\"). Sign in, set the key, or ARCHIVE_ONLY=1." >&2
    echo "  (The key signs only if its role may use cloud-managed certificates: an App Manager key cannot.)" >&2
    exit 2
  fi
  rm -rf "$STORE"; mkdir -p "$STORE/app"
  git archive "$COMMIT" | tar -x -C "$STORE/app"
  rmdir "$STORE/app/engine/AetherEngine" 2>/dev/null || true
  git clone -q --shared "$ENGINE_FROM" "$STORE/app/engine/AetherEngine"
  git -C "$STORE/app/engine/AetherEngine" checkout -q "$want"
  REAL_PUB="${PUB_CACHE:-$HOME/.pub-cache}"
  ln -s "$REAL_PUB" "$STORE/pub-cache"
  echo "==> $PLATFORM from $SHORT ($COMMIT), engine ${want:0:9} from $ENGINE_FROM, in $STORE/app"
  rc=0
  MOONTV_STORE_INNER=1 MOONTV_STORE_PUB_CACHE="$STORE/pub-cache" MOONTV_STORE_DD="$STORE/DerivedData" \
    MOONTV_RELEASE="${MOONTV_RELEASE:-$SHORT}" MOONTV_STORE_COMMIT="$COMMIT" \
    bash "$STORE/app/tool/app_store/archive.sh" "$PLATFORM" "$BN" || rc=$?
  if [ "$rc" = 0 ]; then
    rm -rf "$OUT"; mkdir -p "$OUT"
    mv "$STORE/app/build/app-store/$PLATFORM"/*.xcarchive "$OUT/"
    [ -d "$STORE/app/build/app-store/$PLATFORM/export" ] && mv "$STORE/app/build/app-store/$PLATFORM/export" "$OUT/export"
    echo "$COMMIT" > "$OUT/COMMIT"
    echo "==> kept: $(ls -d "$OUT"/*.xcarchive) $(ls "$OUT"/export/*.ipa 2>/dev/null || echo '(no export: ARCHIVE_ONLY)')"
  else
    echo "FAIL: the $PLATFORM archive stopped (rc=$rc); the neutral tree is kept at $STORE for a look" >&2
    exit "$rc"
  fi
  if [ "${KEEP_STORE_DIR:-0}" != 1 ]; then
    rm -rf "$STORE"
    # build-tvos.sh's own builds use Xcode's default DerivedData (1 to 2 GB per tree).
    for d in "$HOME"/Library/Developer/Xcode/DerivedData/Runner-*; do
      case "$(plutil -extract WorkspacePath raw "$d/info.plist" 2>/dev/null)" in
        "$STORE"/*|"${STORE#/private}"/*) rm -rf "$d" ;;
      esac
    done
  fi
  exit 0
fi

# Inner run, in the neutral tree.
AUTH=()
if [ -n "${ASC_KEY_PATH:-}" ]; then
  AUTH=(-authenticationKeyPath "$ASC_KEY_PATH" -authenticationKeyID "${ASC_KEY_ID:?ASC_KEY_ID}" \
        -authenticationKeyIssuerID "${ASC_KEY_ISSUER:?ASC_KEY_ISSUER}")
fi
[ -n "${MOONTV_STORE_PUB_CACHE:-}" ] && export PUB_CACHE="$MOONTV_STORE_PUB_CACHE"
if [ -n "${EXPORT_ARCHIVE:-}" ]; then
  # Export only: the archive stays where it is (often inside $OUT), only the old export goes.
  [ -d "$EXPORT_ARCHIVE/Products/Applications/Runner.app" ] || { echo "not an archive: $EXPORT_ARCHIVE" >&2; exit 2; }
  case "$PLATFORM:$(/usr/libexec/PlistBuddy -c 'Print DTPlatformName' "$EXPORT_ARCHIVE/Products/Applications/Runner.app/Info.plist")" in
    tvos:appletvos|ios:iphoneos) ;;
    *) echo "FAIL: $EXPORT_ARCHIVE is not a $PLATFORM archive" >&2; exit 2 ;;
  esac
  [ "${2:-}" = "$BN" ] || { echo "EXPORT_ARCHIVE needs the archive's build number as the second argument" >&2; exit 2; }
  [ "$SIGNING" = cloud ] || why="$(manual_signing_ready)" || { echo "FAIL: SIGNING=manual cannot sign the export: $why" >&2; exit 2; }
  DD=""
  mkdir -p "$OUT"; rm -rf "$OUT/export"
else
  DD="${MOONTV_STORE_DD:?inner run without MOONTV_STORE_DD}"
  [ -f engine/AetherEngine/Package.swift ] || { echo "engine/AetherEngine is empty" >&2; exit 2; }
  rm -rf "$OUT"; mkdir -p "$OUT"
fi

# What must not appear in any file of the app: this Mac's folders and names.
PERSONAL='your-site-name|/Users/your-user'

# The gate every App Store binary must pass, whatever the platform.
check_app() {  # $1 = .app
  local app="$1" dart="$1/Frameworks/App.framework/App"
  [ -f "$dart" ] || { echo "FAIL: no compiled Dart in $app" >&2; exit 1; }
  [ -f "$app/flutter_assets/AssetManifest.bin" ] || [ -f "$app/Frameworks/App.framework/flutter_assets/AssetManifest.bin" ] \
    || { echo "FAIL: no flutter_assets in $app" >&2; exit 1; }
  for junk in aot kernel_blob.bin isolate_snapshot_data vm_snapshot_data; do
    [ ! -e "$app/flutter_assets/$junk" ] || { echo "FAIL: build leftover flutter_assets/$junk in $app" >&2; exit 1; }
  done
  if [ "$(strings "$dart" | grep -c -F moontv/debug_remote || true)" != 0 ]; then
    echo "FAIL: the LAN test remote is in $app. Never in a release." >&2; exit 1; fi
  if [ "$(strings "$app/Runner" | grep -c -F moontv/native_probe || true)" != 0 ]; then
    echo "FAIL: native probes are in $app. Release must not carry them." >&2; exit 1; fi
  local v; v="$(/usr/libexec/PlistBuddy -c 'Print CFBundleVersion' "$app/Info.plist")"
  [ "$v" = "$BN" ] || { echo "FAIL: CFBundleVersion $v, wanted $BN" >&2; exit 1; }
  for x in "$app"/PlugIns/*.appex; do
    [ -d "$x" ] || continue
    [ "$(/usr/libexec/PlistBuddy -c 'Print CFBundleVersion' "$x/Info.plist")" = "$BN" ] \
      || { echo "FAIL: $(basename "$x") has another build number" >&2; exit 1; }
  done
  [ "$(/usr/libexec/PlistBuddy -c 'Print ITSAppUsesNonExemptEncryption' "$app/Info.plist" 2>/dev/null)" != "" ] \
    || { echo "FAIL: ITSAppUsesNonExemptEncryption missing from Info.plist" >&2; exit 1; }
  # Export compliance (security review 2026-11-17): ITSAppUsesNonExemptEncryption
  # NO holds only while the app's encryption is HTTPS/TLS and the system's.
  # The in-app tunnel's WireGuard (wireguard-go: ChaCha20-Poly1305, Curve25519,
  # in the app, not iOS) is not that, so a store build without the tunnel must
  # carry none of it, and one with it must say YES and answer Apple's questions.
  local itsenc; itsenc="$(/usr/libexec/PlistBuddy -c 'Print ITSAppUsesNonExemptEncryption' "$app/Info.plist" 2>/dev/null)"
  local wg; wg="$( (LC_ALL=C grep -a -c -E 'MtvTunnelStart|golang\.org/x/crypto/chacha20poly1305|wireguard' "$app/Runner" 2>/dev/null) || true)"
  if [ "$TUNNEL" = 1 ]; then
    [ "$itsenc" = true ] || { echo "FAIL: this build carries the in-app tunnel (WireGuard); ITSAppUsesNonExemptEncryption must be YES and the export questions answered" >&2; exit 1; }
  else
    [ "${wg:-0}" = 0 ] || { echo "FAIL: WireGuard code is in $app/Runner ($wg hits) without the tunnel asked for; MOONTV_NO_APP_TUNNEL did not reach the Swift compiler" >&2; exit 1; }
    [ "$itsenc" = false ] || { echo "FAIL: ITSAppUsesNonExemptEncryption is $itsenc; without the tunnel it is NO" >&2; exit 1; }
  fi
  if [ "$PLATFORM" = ios ]; then
    check_carplay "$app"
    # The permission_handler defines took (ios/scripts/permission_handler_defines.sh):
    # its location strategy, the one that calls requestAlwaysAuthorization, is
    # not in the Runner (it was in 2026111606). Its own error text marks it.
    if LC_ALL=C grep -a -q -F 'To always use location from iOS8' "$app/Runner"; then
      echo "FAIL: permission_handler's location strategy is in $app/Runner: the PERMISSION_* defines did not reach its Package.swift (stale DerivedData?)" >&2
      exit 1
    fi
  fi
  python3 -I "$ROOT/tool/app_store/release_info_plist.py" check "$app" "$CARPLAY"
  echo "gate ok: $app (build $BN, no test remote, no probes)"
}

# CarPlay (iOS only): never both CarPlay keys (Apple: they cannot be
# combined, and App Review refuses an app that has both); with CARPLAY set,
# exactly its key and the matching Info.plist category; unset, none.
check_carplay() {  # $1 = .app
  local app="$1" ents audio video category
  ents="$(codesign -d --entitlements :- "$app" 2>/dev/null || true)"
  audio="$(grep -c -F com.apple.developer.carplay-audio <<<"$ents" || true)"
  video="$(grep -c -F com.apple.developer.carplay-video <<<"$ents" || true)"
  category="$(/usr/libexec/PlistBuddy -c 'Print MoonTVCarPlayCategory' "$app/Info.plist" 2>/dev/null || true)"
  if [ "$audio" != 0 ] && [ "$video" != 0 ]; then
    echo "FAIL: both CarPlay entitlements in $app. Never both." >&2; exit 1; fi
  case "$CARPLAY" in
    audio) [ "$audio" != 0 ] && [ "$category" = audio ] \
      || { echo "FAIL: CARPLAY=audio but carplay-audio=$audio, category=$category" >&2; exit 1; } ;;
    video) [ "$video" != 0 ] && [ "$category" = video ] \
      || { echo "FAIL: CARPLAY=video but carplay-video=$video, category=$category" >&2; exit 1; } ;;
    '') if { [ "$ENTITLEMENTS" = Runner/RunnerFreeTeam.entitlements ] || [ "$ENTITLEMENTS" = Runner/RunnerPush.entitlements ]; } \
          && { [ "$audio" != 0 ] || [ "$video" != 0 ]; }; then
          echo "FAIL: a CarPlay entitlement in $app although CARPLAY is unset" >&2; exit 1; fi ;;
  esac
  echo "carplay ok: ${CARPLAY:-none} (audio key $audio, video key $video, category '${category}')"
}

# Info.plist hygiene and the frameworks' privacy manifests, in the archive,
# before export; then the touched bundles and the app are re-signed with the
# identity the archive was signed with, so the archive stays valid (the export
# re-signs everything for distribution anyway).
store_fixups() {  # $1 = .app inside the .xcarchive
  local app="$1" tmp id changed
  tmp="$(mktemp -d)"
  python3 -I "$ROOT/tool/app_store/release_info_plist.py" fix "$app" "$CARPLAY"
  python3 -I "$ROOT/tool/app_store/privacy_manifests.py" fix "$app"
  # Every framework's minimum OS at or below the app's, and its plist the binary's (ITMS-90208; libass-build's
  # stubs at 100.0, FFmpegBuild's plists at 26.0). Appends what it changed to the re-sign list below.
  python3 -I "$ROOT/tool/app_store/framework_minos.py" fix "$app" \
    || { echo "FAIL: a framework needs a newer OS than the app (framework_minos.py)" >&2; exit 1; }
  changed="$(dirname "$app")/.privacy-manifests-changed"
  local f exe
  for f in "$app"/Frameworks/*.framework "$app"/PlugIns/*.appex/Frameworks/*.framework; do
    [ -d "$f" ] || continue
    exe="$f/$(/usr/libexec/PlistBuddy -c 'Print CFBundleExecutable' "$f/Info.plist" 2>/dev/null)" || continue
    [ -f "$exe" ] || continue
    LC_ALL=C grep -a -q -E "$PERSONAL" "$exe" || continue
    xcrun strip -S "$exe" 2>/dev/null
    if LC_ALL=C grep -a -q -E "$PERSONAL" "$exe"; then
      echo "FAIL: $(basename "$f") names a folder of this Mac outside its debug symbols" >&2
      LC_ALL=C strings -a "$exe" | grep -E "$PERSONAL" | head -3 >&2; exit 1
    fi
    grep -qxF "$f" "$changed" 2>/dev/null || echo "$f" >> "$changed"
    echo "debug symbols stripped (personal paths): $(basename "$f")"
  done
  codesign -d --extract-certificates="$tmp/cert" "$app" 2>/dev/null
  id="$(openssl x509 -inform DER -in "$tmp/cert0" -noout -fingerprint -sha1 | sed 's/.*=//; s/://g')"
  [ -n "$id" ] || { echo "FAIL: cannot read the archive's signing identity" >&2; exit 1; }
  while IFS= read -r b; do
    [ -n "$b" ] || continue
    # An extension keeps its entitlements (the Top Shelf's App Group); a framework has none.
    case "$b" in
      *.appex) codesign --force --sign "$id" --preserve-metadata=identifier,entitlements,flags,runtime --timestamp=none "$b" ;;
      *) codesign --force --sign "$id" --preserve-metadata=identifier,flags,runtime --timestamp=none "$b" ;;
    esac
  done < "$changed"
  rm -f "$changed"
  codesign --force --sign "$id" --preserve-metadata=identifier,entitlements,flags,runtime --timestamp=none "$app"
  codesign --verify --deep --strict "$app" || { echo "FAIL: the re-signed app does not verify" >&2; exit 1; }
  rm -rf "$tmp"
  echo "fixups ok: re-signed with $id"
}

# No folder of this Mac in any file (the neutral tree is /private/tmp/moontv-store).
check_paths() {  # $1 = .app
  local app="$1" hits
  hits="$(LC_ALL=C grep -r -a -l -E "$PERSONAL" "$app" || true)"
  if [ -n "$hits" ]; then
    echo "FAIL: personal paths in:" >&2; echo "$hits" | sed "s|$app/||" >&2
    exit 1
  fi
  echo "paths ok: no your site name or /Users/your-user in any file of $(basename "$app")"
}

# The exported .ipa, unpacked: what App Store Connect will receive.
check_ipa() {  # $1 = .ipa
  local ipa="$1" dir app hits
  dir="$OUT/ipa-check"; rm -rf "$dir"; mkdir -p "$dir"
  ditto -x -k "$ipa" "$dir"
  app="$(ls -d "$dir"/Payload/*.app)"
  check_app "$app"
  codesign --verify --deep --strict "$app" || { echo "FAIL: the exported app does not verify" >&2; exit 1; }
  # Read the whole signature first: `codesign | grep -q` under pipefail fails when grep exits early (SIGPIPE),
  # which refused correctly signed exports on 2026-11-15.
  sig="$(codesign -dvv "$app" 2>&1 || true)"
  printf '%s\n' "$sig" | grep -q '^Authority=Apple Distribution' \
    || { echo "FAIL: the exported app is not signed by Apple Distribution" >&2; exit 1; }
  for b in "$app" "$app"/PlugIns/*.appex; do
    [ -d "$b" ] || continue
    # Parse the entitlements as a plist: the tvOS export prints them on ONE line, so a grep -A1 for the key
    # matched another key's <true/> (beta-reports-active) and refused a correct export (2026-11-15).
    gta="$(codesign -d --entitlements :- "$b" 2>/dev/null | plutil -extract get-task-allow raw -o - - 2>/dev/null || true)"
    if [ "$gta" = true ]; then
      echo "FAIL: get-task-allow is on in $(basename "$b")" >&2; exit 1; fi
  done
  echo "entitlements ok: no get-task-allow"
  # Push (2026-11-18): the household's alert notifications. The app's file
  # says "development"; the export must have replaced it with the App Store
  # profile's "production", or no push would ever reach a store install.
  # Never in an extension (they never register).
  local aps
  aps="$(codesign -d --entitlements :- "$app" 2>/dev/null | plutil -extract aps-environment raw -o - - 2>/dev/null || true)"
  if [ -n "$aps" ] && [ "$aps" != production ]; then
    echo "FAIL: aps-environment is '$aps' in the exported app; an App Store build must say production" >&2; exit 1; fi
  for b in "$app"/PlugIns/*.appex; do
    [ -d "$b" ] || continue
    if codesign -d --entitlements :- "$b" 2>/dev/null | plutil -extract aps-environment raw -o - - >/dev/null 2>&1; then
      echo "FAIL: aps-environment in $(basename "$b"); only the app registers for pushes" >&2; exit 1; fi
  done
  echo "push ok: aps-environment '${aps:-none}' in the app, none in the extensions"
  # Every bundle carries an App Store profile: no device list, not all devices (that is ad hoc or enterprise).
  local pp kind
  for b in "$app" "$app"/PlugIns/*.appex; do
    [ -d "$b" ] || continue
    pp="$(security cms -D -i "$b/embedded.mobileprovision" 2>/dev/null)" \
      || { echo "FAIL: no readable embedded.mobileprovision in $(basename "$b")" >&2; exit 1; }
    kind="devices=$(plutil -extract ProvisionedDevices raw -o - - <<<"$pp" 2>/dev/null || echo none)"
    kind="$kind all=$(plutil -extract ProvisionsAllDevices raw -o - - <<<"$pp" 2>/dev/null || echo none)"
    [ "$kind" = "devices=none all=none" ] \
      || { echo "FAIL: $(basename "$b") carries a profile that is not App Store ($kind)" >&2; exit 1; }
    echo "profile ok: $(basename "$b"): $(plutil -extract Name raw -o - - <<<"$pp") (App Store)"
  done
  python3 -I "$ROOT/tool/app_store/privacy_manifests.py" check "$app" | grep -v '^  none'
  # No folder of this Mac in any file (the neutral tree is /private/tmp/moontv-store).
  hits="$(LC_ALL=C grep -r -a -l -E "$PERSONAL" "$app" || true)"
  if [ -n "$hits" ]; then
    echo "FAIL: personal paths in:" >&2; echo "$hits" | sed "s|$app/||" >&2
    LC_ALL=C grep -r -a -o -h -E ".{0,40}($PERSONAL).{0,40}" "$app" | sort | uniq -c | sort -rn | head -10 >&2
    exit 1
  fi
  echo "paths ok: no your site name or /Users/your-user in any file"
  echo "other /Users/ paths (third-party prebuilt binaries; informational):"
  LC_ALL=C grep -r -a -o -h -E '/Users/[A-Za-z0-9._-]+/' "$app" | sort | uniq -c | sort -rn | head -5 || true
  rm -rf "$dir"
}

# Manual signing for the export: the dedicated keychain and the App Store
# profiles are visible to xcodebuild only between signing_begin and
# signing_end, which the EXIT trap also runs (failure or Ctrl-C).
SIGN_ACTIVE=0
SIGN_ORIG_KCS=()
SIGN_COPIED=()
SIGN_OPTS=""
signing_end() {
  [ "$SIGN_ACTIVE" = 1 ] || return 0
  SIGN_ACTIVE=0
  security list-keychains -d user -s ${SIGN_ORIG_KCS[@]+"${SIGN_ORIG_KCS[@]}"} \
    || echo "WARN: could not restore the keychain search list; remove $SIGN_KC from it by hand" >&2
  local p
  for p in ${SIGN_COPIED[@]+"${SIGN_COPIED[@]}"}; do rm -f "$p"; done
  [ -z "$SIGN_OPTS" ] || rm -f "$SIGN_OPTS"
  security lock-keychain "$SIGN_KC" 2>/dev/null || true
  echo "signing: search list restored, ${#SIGN_COPIED[@]} copied profile(s) removed, $(basename "$SIGN_KC") locked"
}
signing_begin() {  # $1 = .app in the archive; sets SIGN_OPTS, the export options to use
  local app="$1" line kc id want b bid f pp now uuid name found i sha
  while IFS= read -r line; do
    kc="$(printf '%s' "$line" | sed 's/^[[:space:]]*"//; s/"[[:space:]]*$//')"
    [ -n "$kc" ] && [ "$kc" != "$SIGN_KC" ] && SIGN_ORIG_KCS+=("$kc")
  done < <(security list-keychains -d user)
  [ ${#SIGN_ORIG_KCS[@]} -gt 0 ] || { echo "FAIL: cannot read the user keychain search list" >&2; exit 1; }
  id="$(security find-identity -v -p codesigning "$SIGN_KC" | awk '/"Apple Distribution: /{print $2; exit}')"
  [ -n "$id" ] || { echo "FAIL: no valid Apple Distribution identity in $SIGN_KC" >&2; exit 1; }
  SIGN_ACTIVE=1
  trap signing_end EXIT
  trap 'exit 130' INT TERM HUP
  security unlock-keychain -p "$(cat "$SIGN_KC_PW")" "$SIGN_KC"
  security list-keychains -d user -s "${SIGN_ORIG_KCS[@]}" "$SIGN_KC"
  SIGN_OPTS="$(mktemp "${TMPDIR:-/tmp}/moontv-export-options.XXXXXX")"
  cp "$OPTS" "$SIGN_OPTS"
  /usr/libexec/PlistBuddy -c 'Set :signingStyle manual' -c "Add :signingCertificate string $id" \
    -c 'Add :provisioningProfiles dict' "$SIGN_OPTS"
  case "$PLATFORM" in tvos) want=tvOS ;; *) want=iOS ;; esac
  now="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  for b in "$app" "$app"/PlugIns/*.appex; do
    [ -d "$b" ] || continue
    bid="$(/usr/libexec/PlistBuddy -c 'Print CFBundleIdentifier' "$b/Info.plist")"
    found=""
    for f in "$SIGN_PROFILES"/*.mobileprovision; do
      pp="$(security cms -D -i "$f" 2>/dev/null)" || continue
      [ "$(plutil -extract Entitlements.application-identifier raw -o - - <<<"$pp")" = "$TEAM.$bid" ] || continue
      plutil -extract Platform json -o - - <<<"$pp" | grep -q "\"$want\"" || continue
      [[ "$(plutil -extract ExpirationDate raw -o - - <<<"$pp")" > "$now" ]] || continue
      ! plutil -extract ProvisionedDevices raw -o - - <<<"$pp" >/dev/null 2>&1 || continue
      i=0; sha=""
      while plutil -extract "DeveloperCertificates.$i" raw -o - - <<<"$pp" >/dev/null 2>&1; do
        sha="$(plutil -extract "DeveloperCertificates.$i" raw -o - - <<<"$pp" | base64 -D \
          | openssl x509 -inform DER -noout -fingerprint -sha1 | sed 's/.*=//; s/://g')"
        [ "$sha" = "$id" ] && break
        i=$((i + 1)); sha=""
      done
      [ -n "$sha" ] || continue
      found="$f"; break
    done
    [ -n "$found" ] || { echo "FAIL: no App Store profile for $bid ($want) with the keychain's certificate in $SIGN_PROFILES" >&2; exit 1; }
    pp="$(security cms -D -i "$found")"
    uuid="$(plutil -extract UUID raw -o - - <<<"$pp")"; name="$(plutil -extract Name raw -o - - <<<"$pp")"
    if [ ! -e "$XCODE_PROFILES/$uuid.mobileprovision" ]; then
      [ -d "$XCODE_PROFILES" ] || { echo "FAIL: no $XCODE_PROFILES (Xcode makes it)" >&2; exit 1; }
      cp "$found" "$XCODE_PROFILES/$uuid.mobileprovision"
      SIGN_COPIED+=("$XCODE_PROFILES/$uuid.mobileprovision")
    fi
    /usr/libexec/PlistBuddy -c "Add :provisioningProfiles:$bid string $uuid" "$SIGN_OPTS"
    echo "signing: $bid with \"$name\" ($uuid)"
  done
}

if [ -n "${EXPORT_ARCHIVE:-}" ]; then
  ARCHIVE="$EXPORT_ARCHIVE"
  AAPP="$ARCHIVE/Products/Applications/Runner.app"
  [ "$PLATFORM" = ios ] && ENTITLEMENTS="${ENTITLEMENTS:-$CARPLAY_ENTITLEMENTS}"
  echo "==> export only, of $ARCHIVE (fixed and checked when it was archived; checked again now)"
elif [ "$PLATFORM" = tvos ]; then
  flutter pub get >/dev/null
  python3 tvos/scripts/restore_tvos_plugins.py
  rm -rf tvos/Flutter/flutter_assets
  bash ./build-tvos.sh debug || true
  [ -f tvos/Flutter/flutter_assets/AssetManifest.bin ] \
    || { echo "FAIL: the debug build wrote no tvos/Flutter/flutter_assets" >&2; exit 1; }
  MOONTV_RELEASE="${MOONTV_RELEASE:-}" bash ./build-tvos.sh release
  APP="$ROOT/build/tvos/Release-appletvos/Runner.app"
  SH_BUILT="$APP/flutter_assets/packages/liquid_glass_widgets/shaders"
  SH_SRC="$ROOT/tvos/Flutter/flutter_assets/packages/liquid_glass_widgets/shaders"
  [ -d "$SH_BUILT" ] && [ -d "$SH_SRC" ] && [ -n "$(ls "$SH_BUILT"/*.frag 2>/dev/null)" ] \
    || { echo "FAIL: no glass shaders to carry into the archive (did the Metal fix-up run?)" >&2; exit 1; }
  cp "$SH_BUILT"/*.frag "$SH_SRC"/
  # flutter-tvos mirrors all of build/tvos into flutter_assets, so the debug
  # step's JIT kernel and snapshots and the AOT step's intermediates (aot/,
  # 310 MB, with a Mach-O .o that makes the App Store export's codesign fail:
  # "operation inapplicable", 2026-10-31) ride along. An AOT app runs from
  # App.framework and needs none of them; a stock iOS release has none.
  rm -rf "$ROOT/tvos/Flutter/flutter_assets/aot" "$ROOT/tvos/Flutter/flutter_assets/kernel_blob.bin" \
    "$ROOT/tvos/Flutter/flutter_assets/isolate_snapshot_data" "$ROOT/tvos/Flutter/flutter_assets/vm_snapshot_data"
  ( cd tvos && xcodebuild -workspace Runner.xcworkspace -scheme Runner -configuration Release \
      -sdk appletvos -destination generic/platform=tvOS -archivePath "$ARCHIVE" -derivedDataPath "$DD" \
      ARCHS=arm64 COMPILER_INDEX_STORE_ENABLE=NO DEVELOPMENT_TEAM="$TEAM" \
      FLUTTER_BUILD_NUMBER="$BN" CURRENT_PROJECT_VERSION="$BN" \
      -allowProvisioningUpdates ${AUTH[@]+"${AUTH[@]}"} archive )
  AAPP="$ARCHIVE/Products/Applications/Runner.app"
  if ! cmp -s "$SH_BUILT/$(ls "$SH_BUILT" | head -1)" \
       "$AAPP/flutter_assets/packages/liquid_glass_widgets/shaders/$(ls "$SH_BUILT" | head -1)"; then
    echo "FAIL: the archive's glass shaders are not the Metal fix-up's" >&2; exit 1
  fi
  rm -rf "$ROOT/build/tvos"   # 5+ GB of intermediates; the archive has what ships
elif [ "$PLATFORM" = ios ]; then
  ENTITLEMENTS="${ENTITLEMENTS:-$CARPLAY_ENTITLEMENTS}"
  NO_TUNNEL_CONDITION=()
  [ "$TUNNEL" = 1 ] || NO_TUNNEL_CONDITION=("SWIFT_ACTIVE_COMPILATION_CONDITIONS=\$(inherited) MOONTV_NO_APP_TUNNEL")
  RELEASE_DEFINE=""
  [ -n "${MOONTV_RELEASE:-}" ] && RELEASE_DEFINE="--dart-define=MOONTV_RELEASE=$(printf '%s' "$MOONTV_RELEASE" | tr -cd 'A-Za-z0-9._/-' | cut -c1-40)"
  # config-only writes Generated.xcconfig (release mode, build number, defines)
  # and runs pod install; the archive itself is xcodebuild's, as on tvOS, so
  # DerivedData can live in the neutral folder (flutter build ipa has no way
  # to move it, and its default is under the home folder).
  # permission_handler compiles only the permissions the app asks for, not the
  # ones Info.plist has a usage string for (build 2026111606's ITMS-90683): the
  # manifest reads these from the environment. DerivedData ($DD) is new for
  # every archive, so the manifest is evaluated afresh and sees them.
  # shellcheck source=../../ios/scripts/permission_handler_defines.sh
  . "$ROOT/ios/scripts/permission_handler_defines.sh"
  # shellcheck disable=SC2086
  flutter build ios --release --config-only --build-number="$BN" $RELEASE_DEFINE ${DART_DEFINES:-}
  ( cd ios && xcodebuild -workspace Runner.xcworkspace -scheme Runner -configuration Release \
      -sdk iphoneos -destination generic/platform=iOS -archivePath "$ARCHIVE" -derivedDataPath "$DD" \
      COMPILER_INDEX_STORE_ENABLE=NO DEVELOPMENT_TEAM="$TEAM" CODE_SIGN_STYLE=Automatic \
      MOONTV_RUNNER_ENTITLEMENTS="$ENTITLEMENTS" MOONTV_CARPLAY_CATEGORY="$CARPLAY" \
      ${NO_TUNNEL_CONDITION[@]+"${NO_TUNNEL_CONDITION[@]}"} \
      FLUTTER_BUILD_NUMBER="$BN" CURRENT_PROJECT_VERSION="$BN" \
      -allowProvisioningUpdates ${AUTH[@]+"${AUTH[@]}"} archive )
  AAPP="$ARCHIVE/Products/Applications/Runner.app"
else
  echo "usage: $0 tvos|ios [build number]" >&2; exit 2
fi
[ -n "${EXPORT_ARCHIVE:-}" ] || store_fixups "$AAPP"
check_app "$AAPP"
check_paths "$AAPP"
# Every check App Store Connect runs that can be run on the archive (tool/app_store/preflight.sh).
bash "$ROOT/tool/app_store/preflight.sh" "$AAPP" "$BN" || { echo "FAIL: the archive's preflight" >&2; exit 1; }
if [ "${ARCHIVE_ONLY:-0}" = 1 ] && [ -z "${EXPORT_ARCHIVE:-}" ]; then
  rm -rf "$DD"
  echo "ARCHIVE_ONLY: $ARCHIVE built, fixed and checked; not exported (from ${MOONTV_STORE_COMMIT:-unknown commit})"
  exit 0
fi
if [ "$SIGNING" = manual ]; then
  signing_begin "$AAPP"
  EXPORT_OPTS="$SIGN_OPTS"; EXPORT_FLAGS=()   # nothing to provision, no account, no key
else
  EXPORT_OPTS="$OPTS"; EXPORT_FLAGS=(-allowProvisioningUpdates ${AUTH[@]+"${AUTH[@]}"})
fi
xcodebuild -exportArchive -archivePath "$ARCHIVE" -exportOptionsPlist "$EXPORT_OPTS" \
  -exportPath "$OUT/export" ${EXPORT_FLAGS[@]+"${EXPORT_FLAGS[@]}"}
signing_end
IPA="$(ls "$OUT"/export/*.ipa)"
check_ipa "$IPA"
# The same preflight on the .ipa App Store Connect would receive, with Apple's own validate-app
# (xcrun altool --validate-app: uploads nothing; the asc.env key, never printed).
bash "$ROOT/tool/app_store/preflight.sh" "$IPA" "$BN" || { echo "FAIL: the export's preflight (not uploaded)" >&2; exit 1; }
if [ -n "$DD" ]; then rm -rf "$DD"; fi
echo "ipa: $IPA (from ${MOONTV_STORE_COMMIT:-$(cat "$OUT/COMMIT" 2>/dev/null || echo unknown commit)})"
echo "signed by: $(codesign -dvv "$AAPP" 2>&1 | grep -m1 Authority=) (archive); Apple Distribution (export, $SIGNING signing)"
echo "NOT uploaded. To upload (only on the owner's go): Transporter, or"
echo "  xcrun altool --upload-app -f \"$IPA\" -t $( [ "$PLATFORM" = tvos ] && echo appletvos || echo ios ) --apiKey <KEY ID> --apiIssuer <ISSUER ID>"
