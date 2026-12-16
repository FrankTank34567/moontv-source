#!/bin/bash
# Privacy check of a BUILT Moon TV bundle (privacy audit 2026-11-15; the owner:
# "nothing should betray the users privacy ... there should be no tracking
# behavior").
#
#   tool/privacy/check_app_bundle.sh <Runner.app> [--list]
#
# Reads only. Every Mach-O in the bundle (the app, its frameworks, its
# extensions) and the bundled text assets are searched with `strings`, so
# what native libraries compiled in is checked too, not only the Dart and
# Swift source. Exit 0 when the bundle passes, 1 when it fails, 2 on misuse.
#
# Fails on:
#   1. a tracking, analytics, advertising or crash-reporting SDK linked in:
#      a framework of that name, or its marker symbols in any binary;
#   2. the advertising identifier, App Tracking Transparency, AdServices
#      attribution or SKAdNetwork in any binary;
#   3. an Info.plist key that only tracking needs (NSUserTrackingUsageDescription,
#      SKAdNetworkItems) or a Firebase / Google Analytics key, in the app or
#      any extension;
#   4. a privacy manifest that declares tracking or tracking domains;
#   5. an outside hostname that tool/privacy/allowed_hosts.txt does not list,
#      or one it lists under a class other than fetch/account/link/text/doc/
#      example.
#
# Warns on (prints, does not fail): the identifierForVendor symbol. Since
# 2026-11-15 (e) the app reads the device name through its own channel and
# nothing in the app calls device_info_plus iosInfo, the one path that reads
# it (test/privacy/no_device_identifier_reads_test.dart holds that at the
# source). What can remain is the symbol LINKED, not called: device_info_plus's
# native iOS plugin in Runner (its handler runs only if Dart asks for iosInfo,
# which nothing does), and, if the Dart tree shaker keeps IosDeviceInfo, the
# map key in App.framework. Each is named in the warning.
#
# --list prints every hostname found with its class and the binary it came
# from, for the audit table.

set -u

app="${1:-}"
mode="${2:-}"
if [ -z "$app" ] || [ ! -d "$app" ]; then
  echo "usage: $0 <Runner.app> [--list]" >&2
  exit 2
fi
here="$(cd "$(dirname "$0")" && pwd)"
allow="$here/allowed_hosts.txt"
[ -f "$allow" ] || { echo "missing $allow" >&2; exit 2; }

failures=0
fail() { echo "FAIL: $*"; failures=$((failures + 1)); }
warn() { echo "warn: $*"; }

work="$(mktemp -d "${TMPDIR:-/tmp}/moontv-privacy.XXXXXX")"
trap 'rm -rf "$work"' EXIT

# Mach-O files, by content rather than name or mode: a framework binary
# need not be executable (App.framework/App in an iOS build is not).
find "$app" -type f \( -perm -u+x -o -name '*.dylib' -o ! -name '*.*' \) 2>/dev/null |
  while IFS= read -r f; do
    if file -b "$f" | grep -q 'Mach-O'; then printf '%s\n' "$f"; fi
  done > "$work/machos"
if [ ! -s "$work/machos" ]; then
  echo "no Mach-O files in $app" >&2
  exit 2
fi

# 1. Frameworks named for a tracking SDK.
deny_framework='firebase|googleappmeasurement|googleanalytics|googlemobileads|googleutilities|googledatatransport|crashlytics|sentry|bugsnag|datadog|newrelic|mixpanel|amplitude|posthog|appsflyer|adjust|branch|onesignal|instabug|appcenter|countly|flurry|facebook|fbsdk|fbaudience|plcrashreporter|kscrash|embrace|braze|clevertap|appmetrica|applovin|ironsource|unityads|chartboost|vungle|kochava|singular|tenjin|smartlook|uxcam|logrocket|fullstory|heap|statsig|launchdarkly|optimizely|googlecast'
find "$app" -type d \( -name '*.framework' -o -name '*.bundle' \) 2>/dev/null |
  while IFS= read -r d; do
    n="$(basename "$d")"
    if printf '%s' "$n" | tr 'A-Z' 'a-z' | grep -Eq "$deny_framework"; then
      echo "$n"
    fi
  done > "$work/bad_frameworks"
while IFS= read -r n; do
  [ -n "$n" ] && fail "tracking SDK framework linked: $n"
done < "$work/bad_frameworks"

# 2. Marker symbols and endpoints, in every binary.
deny_strings='advertisingIdentifier|ASIdentifierManager|ATTrackingManager|requestTrackingAuthorization|AAAttribution|attributionToken|SKAdNetwork|updatePostbackConversionValue|GoogleAppMeasurement|FIRApp|FIRAnalytics|FIRCrashlytics|FirebaseCore|Crashlytics|SentrySDK|SentryClient|BugsnagClient|Bugsnag\.|DDLogs|DatadogCore|NewRelicAgent|Mixpanel|AmplitudeSwift|PostHogSDK|AppsFlyerLib|AdjustSdk|OneSignal|Instabug|MSAppCenter|PLCrashReporter|KSCrashInstallation|app-measurement\.com|firebaseinstallations|firebaselogging|crashlyticsreports|sentry\.io|bugsnag\.com|api\.mixpanel|api2\.amplitude|graph\.facebook\.com|googleadservices|doubleclick\.net|google-analytics\.com|googletagmanager|appsflyer\.com|adjust\.com|branch\.io|onesignal\.com|datadoghq|nr-data\.net|instabug\.com|posthog\.com'
while IFS= read -r f; do
  strings -a "$f" 2>/dev/null > "$work/s"
  rel="${f#"$app"/}"
  grep -Eo "$deny_strings" "$work/s" | sort -u | while IFS= read -r hit; do
    echo "$rel: $hit"
  done >> "$work/bad_strings"
  if grep -q 'identifierForVendor' "$work/s"; then
    echo "$rel" >> "$work/idfv"
  fi
  grep -Eo 'https?://[A-Za-z0-9][A-Za-z0-9.-]*\.[A-Za-z]{2,}' "$work/s" |
    sed -E 's#^https?://##' | tr 'A-Z' 'a-z' | sort -u |
    sed "s#\$#	$rel#" >> "$work/hosts"
done < "$work/machos"
if [ -s "$work/bad_strings" ]; then
  while IFS= read -r l; do fail "tracking marker in binary: $l"; done < "$work/bad_strings"
fi
if [ -s "$work/idfv" ]; then
  while IFS= read -r l; do
    case "$l" in
      Frameworks/App.framework/*)
        warn "identifierForVendor named in $l: device_info_plus's Dart IosDeviceInfo map key, linked, not called (the app does not use iosInfo)" ;;
      *)
        warn "identifierForVendor linked into $l: device_info_plus's native iOS handler, never invoked (the app does not use iosInfo)" ;;
    esac
  done < "$work/idfv"
fi

# Bundled text assets (demo catalogue, web assets), not licence texts.
find "$app" -type f \( -name '*.json' -o -name '*.html' -o -name '*.js' -o -name '*.m3u' -o -name '*.m3u8' \) \
  -not -path '*/licenses/*' -not -name 'NOTICES*' -not -name '*.xcprivacy' 2>/dev/null |
  while IFS= read -r f; do
    rel="${f#"$app"/}"
    grep -Eo 'https?://[A-Za-z0-9][A-Za-z0-9.-]*\.[A-Za-z]{2,}' "$f" 2>/dev/null |
      sed -E 's#^https?://##' | tr 'A-Z' 'a-z' | sort -u | sed "s#\$#	$rel#"
  done >> "$work/hosts"

# 3. Info.plist keys, in the app and each extension.
find "$app" -name Info.plist -not -path '*/Frameworks/*' 2>/dev/null |
  while IFS= read -r p; do
    rel="${p#"$app"/}"
    plutil -convert xml1 -o - "$p" 2>/dev/null |
      grep -Eo '<key>(NSUserTrackingUsageDescription|SKAdNetworkItems|Firebase[A-Za-z]*|FIREBASE_[A-Z_]*|GOOGLE_ANALYTICS_[A-Z_]*|GADApplicationIdentifier|FacebookAppID|AppsFlyer[A-Za-z]*)</key>' |
      sed -E 's#</?key>##g' | sed "s#^#$rel: #"
  done > "$work/bad_keys"
while IFS= read -r l; do
  [ -n "$l" ] && fail "tracking Info.plist key: $l"
done < "$work/bad_keys"

# 4. Privacy manifests.
find "$app" -name 'PrivacyInfo.xcprivacy' 2>/dev/null | while IFS= read -r p; do
  rel="${p#"$app"/}"
  tracking="$(plutil -extract NSPrivacyTracking raw -o - "$p" 2>/dev/null || echo false)"
  domains="$(plutil -extract NSPrivacyTrackingDomains raw -o - "$p" 2>/dev/null || echo 0)"
  if [ "$tracking" = "true" ]; then echo "$rel declares NSPrivacyTracking true"; fi
  if [ "$domains" != "0" ] && [ -n "$domains" ]; then echo "$rel lists $domains tracking domains"; fi
done > "$work/bad_manifests"
while IFS= read -r l; do
  [ -n "$l" ] && fail "privacy manifest: $l"
done < "$work/bad_manifests"

# 5. Hostnames against the allow-list.
#    Dart's AOT string table runs strings together, so a host can come out
#    with the next string's first letter on it ("example.comr"); a host is
#    accepted if it, or it less one trailing letter, is listed.
classify() {
  awk -v h="$1" '
    /^[[:space:]]*#/ || NF < 2 { next }
    {
      pat = $1; cls = $2
      if (pat == h) { print cls; exit }
      if (substr(pat, 1, 2) == "*.") {
        suf = substr(pat, 2)
        if (length(h) > length(suf) && substr(h, length(h) - length(suf) + 1) == suf) {
          print cls; exit
        }
      }
    }' "$allow"
}
sort -u "$work/hosts" | awk -F '\t' '{ seen[$1] = seen[$1] (seen[$1] ? ", " : "") $2 } END { for (h in seen) print h "\t" seen[h] }' |
  sort > "$work/hosts_by"
while IFS="$(printf '\t')" read -r host where; do
  case "$host" in
    localhost|127.0.0.1|*.local|*.test|*.invalid) continue ;;
  esac
  cls="$(classify "$host")"
  if [ -z "$cls" ]; then
    trimmed="${host%?}"
    case "$host" in *[a-z]) cls="$(classify "$trimmed")" ;; esac
  fi
  case "$cls" in
    fetch|account|link|text|doc|example)
      [ "$mode" = "--list" ] && printf '%-34s %-8s %s\n' "$host" "$cls" "$where" ;;
    "")
      fail "hostname not in tool/privacy/allowed_hosts.txt: $host (in $where)" ;;
    *)
      fail "hostname classed '$cls' (not allowed): $host (in $where)" ;;
  esac
done < "$work/hosts_by"

n_bin="$(wc -l < "$work/machos" | tr -d ' ')"
n_host="$(wc -l < "$work/hosts_by" | tr -d ' ')"
if [ "$failures" -gt 0 ]; then
  echo "privacy check FAILED: $failures problem(s) in $(basename "$app") ($n_bin binaries, $n_host hostnames)"
  exit 1
fi
echo "privacy check passed: $(basename "$app") ($n_bin binaries, $n_host hostnames, all accounted for)"
exit 0
