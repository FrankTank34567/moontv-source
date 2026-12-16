#!/bin/bash
# Everything App Store Connect checks on an upload, checked here first (the owner 2026-11-17: "make sure
# we're checking those things prior to App Store submission"). Builds 2026111604 and 2026111606 passed
# archive.sh's checks of their day and still drew ITMS-90683 mails; this runs every check the
# inventory lists (.spec/APP-STORE-READINESS-2026-11-16.md, "Preflight").
#
#   tool/app_store/preflight.sh <.ipa | .xcarchive | Runner.app> [build number]
#
# Runs, reporting every finding (nothing stops at the first):
#   1. preflight.py: bundle id, versions, extensions, SDK and Xcode minimums, platform, Info.plist
#      rules (export compliance, UIScene, launch screen, iPad multitasking, background modes, local
#      network), icons and Top Shelf images, architectures, simulator slices, bitcode, bundle
#      structure, frameworks' Info.plists and minimum OS, private frameworks, UIWebView, size, signing,
#      profiles, entitlements against the profile, push, the no-Siri rule for store builds, and
#      Apple's third-party SDK list (manifests, signatures);
#   2. release_info_plist.py check: the debug Bonjour types, CarPlay, and purpose_strings.py, the
#      usage string for every protected API the binaries reference (ITMS-90683);
#   3. privacy_manifests.py check: required-reason APIs against each bundle's PrivacyInfo.xcprivacy
#      (ITMS-91053);
#   4. check_bundle_notices.sh and tool/privacy/check_app_bundle.sh;
#   5. for an .ipa, Apple's own validation: xcrun altool --validate-app with the App Store Connect API
#      key in $ASC_ENV (default /path/to/secrets/asc.env; never printed). Uploads
#      nothing. Every error FAILs, every warning is printed. A build number App Store Connect already
#      has fails here as it would on upload. PREFLIGHT_VALIDATE=0 skips it (an archive always skips it).
#
# An .xcarchive is development-signed (the export re-signs it), so its signing checks are the
# entitlements-against-profile ones only. Exit 0 when nothing FAILs, 1 otherwise, 2 on misuse.
# WARN lines are rules Apple documents but did not enforce on 2026111604-07: decide each one.
# Purpose strings are strict by default since 2026-11-17 (every WARN of 2026111607 got its string in
# ios/Runner/Info.plist), so a new protected-API reference without its string FAILs here;
# PURPOSE_STRICT=0 turns those back into WARNs.
# CARPLAY (''|audio|video) as for archive.sh. Unpacks into a temporary folder it deletes.
set -uo pipefail
export PURPOSE_STRICT="${PURPOSE_STRICT:-1}"
IN="${1:?usage: $0 <.ipa|.xcarchive|Runner.app> [build number]}"
IN="${IN%/}"
BN="${2:-}"
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/../.." && pwd)"
ASC_ENV="${ASC_ENV:-/path/to/secrets/asc.env}"
WORK="$(mktemp -d "${TMPDIR:-/tmp}/moontv-preflight.XXXXXX")"
trap 'rm -rf "$WORK"' EXIT

IPA_ROOT=""; SIGNING=distribution; KIND=""
case "$IN" in
  *.ipa)
    [ -f "$IN" ] || { echo "no such .ipa: $IN" >&2; exit 2; }
    ditto -x -k "$IN" "$WORK/ipa" || { echo "FAIL: cannot unpack $IN" >&2; exit 1; }
    IPA_ROOT="$WORK/ipa"; KIND=ipa
    n="$(find "$WORK/ipa/Payload" -maxdepth 1 -name '*.app' | wc -l | tr -d ' ')"
    [ "$n" = 1 ] || { echo "FAIL: Payload/ holds $n apps, wanted exactly one (ITMS-90171)" >&2; exit 1; }
    APP="$(find "$WORK/ipa/Payload" -maxdepth 1 -name '*.app')" ;;
  *.xcarchive)
    APP="$(find "$IN/Products/Applications" -maxdepth 1 -name '*.app' | head -1)"
    [ -n "$APP" ] || { echo "not an archive with an app: $IN" >&2; exit 2; }
    SIGNING=any; KIND=archive ;;
  *.app)
    [ -d "$IN" ] || { echo "no such app: $IN" >&2; exit 2; }
    APP="$IN"; KIND=app
    case "$(codesign -dvv "$APP" 2>&1 | grep -m1 '^Authority=')" in *"Apple Distribution"*) ;; *) SIGNING=any ;; esac ;;
  *) echo "usage: $0 <.ipa|.xcarchive|Runner.app> [build number]" >&2; exit 2 ;;
esac
PLAT_RAW="$(/usr/libexec/PlistBuddy -c 'Print :CFBundleSupportedPlatforms:0' "$APP/Info.plist" 2>/dev/null)"
case "$PLAT_RAW" in
  iPhoneOS) ALTOOL_T=ios ;;
  AppleTVOS) ALTOOL_T=appletvos ;;
  *) echo "FAIL: $APP is not a device build (CFBundleSupportedPlatforms $PLAT_RAW)" >&2; exit 1 ;;
esac

failed=()
step() {  # name, command...: runs it, keeps going, remembers a failure
  local name="$1"; shift
  echo; echo "==> $name"
  if "$@"; then echo "--> $name: passed"; else echo "--> $name: FAILED"; failed+=("$name"); fi
}

echo "preflight of $IN ($KIND, $ALTOOL_T)"
step "structure, signing, icons, SDKs, Siri (preflight.py)" \
  python3 -I "$HERE/preflight.py" "$APP" ${IPA_ROOT:+--ipa-root "$IPA_ROOT"} ${BN:+--build "$BN"} --signing "$SIGNING"
step "purpose strings and Info.plist hygiene (release_info_plist.py, purpose_strings.py)" \
  python3 -I "$HERE/release_info_plist.py" check "$APP" "${CARPLAY:-}"
step "required-reason APIs (privacy_manifests.py)" \
  python3 -I "$HERE/privacy_manifests.py" check "$APP"
step "bundled notices (check_bundle_notices.sh)" bash "$HERE/check_bundle_notices.sh" "$APP"
step "privacy scan (tool/privacy/check_app_bundle.sh)" bash "$ROOT/tool/privacy/check_app_bundle.sh" "$APP"

# Apple's own validation: altool 27 still has --validate-app (Xcode 27.2's altool 27.10.4); it
# uploads nothing. It answers in JSON: product-errors fail, warnings are printed.
validate() {
  [ -r "$ASC_ENV" ] || { echo "FAIL: no $ASC_ENV for the App Store Connect key (PREFLIGHT_VALIDATE=0 to skip)"; return 1; }
  local id iss key
  id="$(sed -n 's/^ASC_KEY_ID=//p' "$ASC_ENV")"; iss="$(sed -n 's/^ASC_KEY_ISSUER=//p' "$ASC_ENV")"
  key="$(sed -n 's/^ASC_KEY_PATH=//p' "$ASC_ENV")"
  [ -n "$id" ] && [ -n "$iss" ] && [ -r "$key" ] || { echo "FAIL: $ASC_ENV lacks ASC_KEY_ID, ASC_KEY_ISSUER or a readable ASC_KEY_PATH"; return 1; }
  xcrun altool --validate-app -f "$IN" -t "$ALTOOL_T" --api-key "$id" --api-issuer "$iss" \
    --p8-file-path "$key" --output-format json > "$WORK/validate.json" 2> "$WORK/validate.err"
  local rc=$?
  python3 -I - "$WORK/validate.json" "$rc" <<'PY'
import json, sys
path, rc = sys.argv[1], int(sys.argv[2])
try:
    d = json.load(open(path))
except (OSError, ValueError):
    d = {}
def msgs(key):
    out = []
    for e in d.get(key) or []:
        ui = e.get('user-info') or {}
        why = ui.get('NSLocalizedFailureReason') or ''
        out.append(f"{e.get('message', '')} {why}".strip() + (f" [{ui.get('iris-code')}]" if ui.get('iris-code') else ''))
    return out
errs = msgs('product-errors')
warns = [m for k in d if 'warning' in k.lower() for m in msgs(k)]
for w in warns:
    print(f'WARN validate-app: {w}')
for e in errs:
    print(f'FAIL validate-app: {e}')
if rc and not errs:
    print(f'FAIL validate-app: altool exit {rc} with no product-errors (see its stderr above)')
if not rc and not errs:
    print(f"ok   validate-app: {d.get('success-message') or 'No errors validating archive'} ({len(warns)} warning(s))")
sys.exit(1 if rc or errs else 0)
PY
  local prc=$?
  [ "$prc" = 0 ] || grep -E 'ERROR|WARN' "$WORK/validate.err" | grep -v -E 'apiKey|api-key|p8' | head -20
  return $prc
}
if [ "$KIND" = ipa ] && [ "${PREFLIGHT_VALIDATE:-1}" != 0 ]; then
  step "Apple's validation (xcrun altool --validate-app, uploads nothing)" validate
elif [ "$KIND" = ipa ]; then
  echo; echo "==> Apple's validation: SKIPPED (PREFLIGHT_VALIDATE=0)"
else
  echo; echo "==> Apple's validation: not for an $KIND (validate the exported .ipa)"
fi

echo
if [ ${#failed[@]} -gt 0 ]; then
  echo "PREFLIGHT FAILED: ${#failed[@]} step(s): $(printf '%s; ' "${failed[@]}")"
  exit 1
fi
echo "PREFLIGHT PASSED: $IN"
exit 0
