#!/bin/bash
# Builds AppTunnel.xcframework (static) for the iPhone/iPad Runner from the Go
# package in this directory: iOS device arm64 and iOS simulator arm64.
# Never linked into the Apple TV target (tvos/ is a separate Xcode project).
#
# Needs Go (GO=... or go on PATH; the Mac's toolchain is ~/sdk/go1.27.2) and
# Xcode. Output: ios/Frameworks/AppTunnel.xcframework, committed so a plain
# `flutter build ios` does not need Go.
set -euo pipefail
cd "$(dirname "$0")"
GO="${GO:-$(command -v go || echo "$HOME/sdk/go1.27.2/bin/go")}"
OUT="../../ios/Frameworks/AppTunnel.xcframework"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
MIN=16.0

# Known-vulnerability gate (audit 2026-10-11 N-7). wireguard-go, gVisor and
# x/crypto are compiled into the phone app; a build is refused while any
# symbol it reaches has an entry in the Go vulnerability database. Needs the
# network for the database (vuln.go.dev); there is no switch to skip it, an
# offline build fails here and says so.
echo "==> govulncheck"
GOFLAGS=-mod=mod "$GO" run golang.org/x/vuln/cmd/govulncheck@latest ./...

build() { # sdk target-triple outdir
  local sdk="$1" triple="$2" dir="$WORK/$3"
  mkdir -p "$dir"
  local sysroot cc
  sysroot="$(xcrun --sdk "$sdk" --show-sdk-path)"
  cc="$(xcrun --sdk "$sdk" --find clang)"
  CGO_ENABLED=1 GOOS=ios GOARCH=arm64 \
    CC="$cc" CXX="$(xcrun --sdk "$sdk" --find clang++)" \
    CGO_CFLAGS="-isysroot $sysroot -target $triple -fembed-bitcode=off" \
    CGO_LDFLAGS="-isysroot $sysroot -target $triple" \
    "$GO" build -trimpath -ldflags="-s -w" -buildmode=c-archive \
      -o "$dir/libapptunnel.a" ./cmd/libapptunnel
  # Headers in a folder named after the module: a static xcframework's headers
  # are copied into the shared include/ directory, where a bare
  # module.modulemap collides with other targets' (Xcode: "Multiple commands
  # produce include/module.modulemap"). Clang finds include/AppTunnel/.
  mkdir -p "$dir/include/AppTunnel"
  mv "$dir/libapptunnel.h" "$dir/include/AppTunnel/AppTunnel.h"
  cat > "$dir/include/AppTunnel/module.modulemap" <<'EOF'
module AppTunnel {
  header "AppTunnel.h"
  export *
}
EOF
}

build iphoneos "arm64-apple-ios$MIN" device
build iphonesimulator "arm64-apple-ios$MIN-simulator" sim

rm -rf "$OUT"
mkdir -p "$(dirname "$OUT")"
xcodebuild -create-xcframework \
  -library "$WORK/device/libapptunnel.a" -headers "$WORK/device/include" \
  -library "$WORK/sim/libapptunnel.a" -headers "$WORK/sim/include" \
  -output "$OUT" >/dev/null
du -sh "$OUT"/*/libapptunnel.a
echo "built $OUT"
