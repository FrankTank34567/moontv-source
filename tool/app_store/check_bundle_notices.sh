#!/bin/bash
# Holds a built Runner.app to assets/licenses/bundled_components.txt, the list
# of every component the iOS and tvOS apps ship and the licence notice that
# covers it (test/legal/bundled_notices_test.dart holds the notices to the same
# list).
#
#   tool/app_store/check_bundle_notices.sh path/to/Runner.app
#
# Fails, naming each one, for any Frameworks/*.framework or PlugIns/*.appex in
# the bundle that the list does not name for this platform: a new framework
# cannot reach the App Store without a notice or an explicit reason it needs
# none. Warns (without failing) for any framework the list expects on this
# platform that the bundle does not carry, since a notice for something absent
# is a claim the licences screen should not make either.
#
# Read only: it lists the bundle and reads its Info.plist, nothing else.
set -euo pipefail

if [[ $# -ne 1 || ! -d "$1" ]]; then
  echo "usage: $0 path/to/Runner.app" >&2
  exit 2
fi
APP="${1%/}"
HERE="$(cd "$(dirname "$0")" && pwd)"
LIST="$HERE/../../assets/licenses/bundled_components.txt"
[[ -f "$LIST" ]] || { echo "missing $LIST" >&2; exit 2; }

PLATFORM_RAW="$(/usr/libexec/PlistBuddy -c 'Print :CFBundleSupportedPlatforms:0' "$APP/Info.plist" 2>/dev/null || true)"
case "$PLATFORM_RAW" in
  AppleTVOS | AppleTVSimulator) PLATFORM=tvos ;;
  iPhoneOS | iPhoneSimulator) PLATFORM=ios ;;
  *) echo "cannot tell the platform of $APP (CFBundleSupportedPlatforms: '${PLATFORM_RAW}')" >&2; exit 2 ;;
esac

# kind|name|platforms lines, trimmed, comments and blanks dropped.
ENTRIES="$(awk -F'|' '
  /^[[:space:]]*(#|$)/ { next }
  {
    for (i = 1; i <= 3; i++) { gsub(/^[[:space:]]+|[[:space:]]+$/, "", $i) }
    print $1 "|" $2 "|" $3
  }' "$LIST")"

# listed KIND NAME -> 0 when the list names it for $PLATFORM, 1 when it names
# it only for another platform, 2 when it does not name it at all.
listed() {
  local kind="$1" name="$2" line platforms found=2
  while IFS= read -r line; do
    [[ "${line%%|*}" == "$kind" ]] || continue
    local rest="${line#*|}"
    [[ "${rest%%|*}" == "$name" ]] || continue
    platforms=",${rest#*|},"
    [[ "$platforms" == *",$PLATFORM,"* ]] && return 0
    found=1
  done <<< "$ENTRIES"
  return $found
}

echo "Checking $APP ($PLATFORM) against ${LIST#"$HERE/../../"}"
failures=0
check_dir() { # dir kind extension
  local dir="$1" kind="$2" ext="$3" path name status
  [[ -d "$APP/$dir" ]] || return 0
  for path in "$APP/$dir"/*."$ext"; do
    [[ -e "$path" ]] || continue
    name="$(basename "$path" ".$ext")"
    status=0
    listed "$kind" "$name" || status=$?
    case $status in
      0) echo "  ok    $dir/$name.$ext" ;;
      1) echo "  FAIL  $dir/$name.$ext is listed, but not for $PLATFORM"; failures=$((failures + 1)) ;;
      *) echo "  FAIL  $dir/$name.$ext is not in the list: add it with its notice, or none: and why"; failures=$((failures + 1)) ;;
    esac
  done
}
check_dir Frameworks framework framework
check_dir PlugIns appex appex

warnings=0
while IFS='|' read -r kind name platforms; do
  [[ "$kind" == framework || "$kind" == appex ]] || continue
  [[ ",$platforms," == *",$PLATFORM,"* ]] || continue
  if [[ "$kind" == framework ]]; then rel="Frameworks/$name.framework"; else rel="PlugIns/$name.appex"; fi
  if [[ ! -d "$APP/$rel" ]]; then
    echo "  WARN  $rel is listed for $PLATFORM but not in this bundle"
    warnings=$((warnings + 1))
  fi
done <<< "$ENTRIES"

if (( failures > 0 )); then
  echo "FAILED: $failures bundled component(s) without a listed notice ($warnings warning(s))"
  exit 1
fi
echo "PASSED: every bundled framework and extension is listed ($warnings warning(s))"
