import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'game_cores.dart' show nativeGameBackendSupported;
import 'platform_detection.dart';
import 'source_code.dart';

/// Registers the licences of the NATIVE dependencies into [LicenseRegistry], so
/// they appear on the licences screen beside the Dart packages.
///
/// **Why this has to exist.** Flutter populates `LicenseRegistry` from pub
/// dependencies only. It has no idea about a Swift package, a CocoaPod, a Go
/// archive or a binary `.xcframework`, so until 2026-09-14 every native
/// library in the bundle was unlisted: the playback engine, the six FFmpeg
/// libraries, dav1d, zimg and the rest. `registerGameCoreLicenses` already
/// does exactly this for the emulator cores; this is the same pattern for
/// everything else.
///
/// **The obligation is not decorative.** AetherEngine is LGPL v3, and LGPL
/// section 4 requires prominent notice that the library is used and is covered
/// by the licence, a copy of that licence, and the copyright notice among any
/// shown during execution. The FFmpeg family, libzvbi and FriBidi are LGPL-2.1
/// with the same shape.
///
/// **Where the texts come from.** Every asset in `assets/licenses/native/` is
/// the upstream file at the version the build uses, never a licence written
/// from memory: a notice that states the wrong licence is worse than no
/// notice. Packages whose own licence file covers only their packaging say so
/// (`libass-build`'s LICENSE is MIT for mpvkit's build scripts, LibDovi's says
/// *"(packaging, build scripts)"*), so the libraries inside them have their own
/// entries below, each taken from that library's upstream repository at the
/// tag its build script pins (libass-build 0.17.5's `main.swift`, LibDovi
/// 2.0.0's `build.sh`, FFmpegBuild 3.10.2's `build.sh`). The 2026-11-09 sweep
/// that fetched them is recorded per entry in the comments below.
///
/// **One list, checked.** `assets/licenses/bundled_components.txt` names every
/// framework and statically linked package in the shipped iOS and tvOS apps
/// and the entry here that covers it; `test/legal/bundled_notices_test.dart`
/// holds this file to that list, and `tool/app_store/check_bundle_notices.sh`
/// holds a built `.app` to it. A new framework in the bundle fails the script
/// until it is added there with its notice or an explicit reason it needs none.
void registerNativeLicenses() {
  LicenseRegistry.addLicense(() async* {
    // The app's own NOTICE (repo root): Moon TV is a modified version of
    // Moonfin, when it was forked and that it is GPL-3.0-or-later. Registered
    // under the pubspec name, so the licences screen shows it in the Moon TV
    // entry, ahead of the GPL text (licenses_screen.dart).
    final notice = await _tryLoadAsset(kAppNoticeAsset);
    if (notice != null) {
      yield LicenseEntryWithLineBreaks(const ['moonfin'], notice);
    }
    for (final entry in _entries) {
      if (!entry.presentOnThisPlatform) continue;
      final text = await _tryLoad(entry.asset);
      if (text == null) continue;
      final extras = <String>[];
      for (final name in entry.extraAssets) {
        final extra = await _tryLoad(name);
        if (extra != null) extras.add(extra);
      }
      final divider = '\n\n${'-' * 60}\n\n';
      yield LicenseEntryWithLineBreaks(
        entry.packages,
        [entry.preamble, text, ...extras].join(divider),
      );
    }
  });
}

/// Apple platforms link the engine and its media stack. Android, Linux, Windows
/// and web use media_kit or media3 instead, so claiming these there would be a
/// false statement in the other direction.
bool get _applePlayback =>
    PlatformDetection.isAppleTV ||
    PlatformDetection.isIOS ||
    PlatformDetection.isMacOS;

/// CocoaPods and Swift packages that the iPhone/iPad app links and the macOS
/// app's Podfile.lock / Package.resolved also carry (LzmaSDK-ObjC, OrderedSet,
/// CwlCatchException). Never tvOS: none of them is in the Apple TV bundle.
bool get _iosOrMacOS => PlatformDetection.isIOS || PlatformDetection.isMacOS;

/// PDFium comes from pdfium_flutter, which ships it on Android, iOS, Windows,
/// macOS and Linux (its pubspec, plus the native-assets link hook). The iOS
/// bundle is the one checked; tvOS and web have no PDFium. The isAppleTV
/// guard keeps that true even where isAndroid and friends do not exclude it.
bool get _pdfium =>
    !PlatformDetection.isAppleTV &&
    (PlatformDetection.isIOS ||
    PlatformDetection.isMacOS ||
    PlatformDetection.isAndroid ||
    PlatformDetection.isWindows ||
    PlatformDetection.isLinux);

/// SMBClient is in every Apple Package.resolved because AetherEngine's package
/// declares it, but only the separate `AetherEngineSMB` product depends on it
/// and no Runner links that product (checked in the iOS, tvOS and macOS
/// project files and in both gate binaries' symbol tables, 2026-11-09). Flip
/// this when a target links AetherEngineSMB.
const bool _smbClientLinked = false;

@immutable
class _NativeLicense {
  const _NativeLicense({
    required this.packages,
    required this.asset,
    required this.preamble,
    required this.presentOnThisPlatform,
    this.extraAssets = const [],
  });

  final List<String> packages;

  /// The entry's own licence text. Unique per entry, so
  /// `bundled_components.txt` can name the entry by it.
  final String asset;

  /// Further texts shown after [asset], such as a shared licence the entry is
  /// conveyed under (libzvbi under the LGPL 2.1 the FFmpeg entry also shows).
  final List<String> extraAssets;
  final String preamble;
  final bool presentOnThisPlatform;
}

/// What the licences screen would show here, for the tests in
/// `test/legal/`. Lists every entry, including those not on this platform.
@visibleForTesting
List<({List<String> packages, String asset, List<String> extraAssets,
        String preamble, bool present})>
    get nativeLicenseEntriesForTest => [
          for (final e in _entries)
            (
              packages: e.packages,
              asset: e.asset,
              extraAssets: e.extraAssets,
              preamble: e.preamble,
              present: e.presentOnThisPlatform,
            ),
        ];

List<_NativeLicense> get _entries => <_NativeLicense>[
  _NativeLicense(
    packages: const ['AetherEngine'],
    asset: 'aetherengine.txt',
    presentOnThisPlatform: _applePlayback,
    // LGPL section 4(a) and 4(c), plus the App Store exception's own source
    // condition. The modifications live in this fork's engine checkout, not
    // upstream's repository, so the source named is the public Moon TV source
    // (util/source_code.dart), which carries the engine at the gitlink each
    // store build pins. It is a promise: every store build must be tagged.
    preamble:
        'Moon TV uses AetherEngine for video playback.\n\n'
        'Copyright (C) 2026 Vincent Herbst.\n\n'
        'AetherEngine is licensed under the GNU Lesser General Public License, '
        'version 3, with an App Store / DRM exception. This build uses a '
        'MODIFIED version of AetherEngine. The complete corresponding source '
        "of the modified engine this build uses is published with Moon TV's "
        'own source at $kSourceCodeUrl, tagged $kSourceTagPrefix followed by '
        'the build number. The unmodified engine is at '
        'https://github.com/RadicalMuffinMan/AetherEngine.\n\n'
        'You may obtain that source, study it, modify it, build your own copy, '
        'and distribute your modified version under the same licence. The full '
        'licence text, including the exception, follows.',
  ),
  _NativeLicense(
    packages: const [
      'FFmpeg (libavcodec, libavformat, libavutil, libavfilter, '
          'libswresample, libswscale)',
    ],
    asset: 'lgpl-2.1.txt',
    presentOnThisPlatform: _applePlayback,
    // The relinking requirement is met by construction rather than by promise:
    // FFmpegBuild ships the libraries as dynamic frameworks specifically so a
    // user can replace them, and it patches libzvbi's GPL-2 sources out so this
    // stays an LGPL build rather than becoming a GPL one.
    preamble:
        'Moon TV uses FFmpeg, licensed under the GNU Lesser General Public '
        'License, version 2.1 or later.\n\n'
        'The FFmpeg libraries are shipped as dynamic frameworks inside the '
        'application bundle so they can be replaced, as the licence requires. '
        'This is an LGPL build: no GPL-only components are compiled in.\n\n'
        'This copy of FFmpeg is modified: FFmpegBuild applies a small set of '
        'local patches, each published and explained in its build script and '
        'README.\n\n'
        'Source: https://ffmpeg.org  Build: '
        'https://github.com/superuser404notfound/FFmpegBuild\n\n'
        'The full licence text follows.',
  ),
  // FFmpegBuild 3.10.2 LICENSES/README.md (unchanged in substance from 2.4.3):
  // "LGPL-2.0-or-later (conveyed under LGPL-2.1), ure.c under MIT". Texts: zvbi
  // COPYING.md (the src/*, src/dvb, src/ure and src/strptime sections) and the
  // src/ure.c header; v0.2.44 to v0.2.46 changed only a copyright year in a
  // section not compiled in (checked 2026-11-17). The GPL exclusion was
  // checked against the shipped binary: of the functions defined in
  // packet-830.c, pdc.c and exp-vtx.c only the stubbed
  // vbi_decode_teletext_8302_pdc symbol is present (bc83e2799 tvOS gate).
  _NativeLicense(
    packages: const ['libzvbi'],
    asset: 'libzvbi.txt',
    extraAssets: const ['lgpl-2.1.txt'],
    presentOnThisPlatform: _applePlayback,
    preamble:
        'Moon TV uses libzvbi v0.2.46, which FFmpeg uses to decode DVB '
        'teletext subtitles. It is shipped as the AetherLibzvbi dynamic framework '
        'inside the application bundle so it can be replaced.\n\n'
        "libzvbi's library sources are licensed under the GNU Library General "
        'Public License, version 2 or (at your option) any later version, and '
        'are conveyed here under the GNU Lesser General Public License, '
        'version 2.1. The file src/ure.c is under the MIT licence.\n\n'
        'This copy of libzvbi is modified. The build script of FFmpegBuild '
        '3.10.2 (build.sh, the patch_zvbi step) excludes the three GPL-licensed '
        'files packet-830.c, pdc.c (both GPL-2) and exp-vtx.c (GPL-2 or later) '
        'from the library, and replaces the two packet-830.c functions the '
        'rest of the library calls with LGPL stubs (Copyright (C) 2026 Vincent '
        'Herbst), so no GPL code is compiled in.\n\n'
        'Source: https://github.com/zapping-vbi/zvbi (tag v0.2.46). The '
        'modification: https://github.com/superuser404notfound/FFmpegBuild '
        '(build.sh).\n\n'
        'The copyright notices, the MIT notice of src/ure.c and the full text '
        'of the GNU Lesser General Public License, version 2.1, follow.',
  ),
  _NativeLicense(
    packages: const ['dav1d'],
    asset: 'dav1d.txt',
    presentOnThisPlatform: _applePlayback,
    preamble: 'Moon TV uses dav1d for AV1 decoding, under the BSD 2-Clause '
        'licence. Source: https://code.videolan.org/videolan/dav1d',
  ),
  _NativeLicense(
    packages: const ['zimg'],
    asset: 'zimg.txt',
    presentOnThisPlatform: _applePlayback,
    preamble: 'Moon TV uses zimg for colour and scaling operations. '
        'Source: https://github.com/sekrit-twc/zimg',
  ),
  _NativeLicense(
    packages: const ['SMBClient'],
    asset: 'smbclient.txt',
    presentOnThisPlatform: _smbClientLinked,
    preamble: 'Moon TV uses SMBClient, by Kishikawa Katsumi, under the MIT '
        'licence. Source: https://github.com/kishikawakatsumi/SMBClient',
  ),
  // The subtitle renderer. libass-build 0.17.5 builds these from the tags in
  // its Sources/BuildScripts/XCFrameworkBuild/main.swift: libass 0.17.5,
  // FreeType VER-2-14-3, FriBidi v1.0.16, HarfBuzz 14.2.0, libunibreak
  // libunibreak_6_1. Each text below is that repository's file at that tag.
  _NativeLicense(
    packages: const ['libass-build (packaging)'],
    asset: 'libass-build-packaging.txt',
    presentOnThisPlatform: _applePlayback,
    preamble: 'Moon TV uses subtitle rendering libraries packaged by '
        "libass-build 0.17.5. This notice covers libass-build's build scripts "
        'only. The libraries it builds, libass, FreeType, FriBidi, HarfBuzz '
        'and libunibreak, are listed separately under their own licences. '
        'Source: https://github.com/mpvkit/libass-build',
  ),
  _NativeLicense(
    packages: const ['libass'],
    asset: 'libass.txt',
    presentOnThisPlatform: _applePlayback,
    preamble: 'Moon TV uses libass 0.17.5 to render styled subtitles, under '
        'the ISC licence. Source: https://github.com/libass/libass',
  ),
  _NativeLicense(
    packages: const ['FreeType'],
    asset: 'freetype.txt',
    // src/base/fthash.c is always compiled into FreeType's base module and
    // carries its own MIT-style notice (found by the 2026-11-16 PDFium sweep;
    // the header is the same in 2.14.2 and 2.14.3).
    extraAssets: const ['freetype-fthash.txt'],
    presentOnThisPlatform: _applePlayback,
    // FreeType is dual FTL / GPLv2. The FTL's advertising clause is why the
    // credit sentence is here verbatim: it is the form FTL.TXT asks for, with
    // <year> taken from 2.14.3's own headers ("Copyright (C) 1996-2026").
    preamble: 'Portions of this software are copyright © 2026 The FreeType '
        'Project (https://freetype.org). All rights reserved.\n\n'
        'Moon TV uses FreeType 2.14.3 for font rendering, under the FreeType '
        'License (FTL), one of the two licences FreeType is offered under. '
        'Source: https://gitlab.freedesktop.org/freetype/freetype',
  ),
  _NativeLicense(
    packages: const ['FriBidi'],
    asset: 'fribidi.txt',
    presentOnThisPlatform: _applePlayback,
    // Copyright lines from lib/fribidi.c at v1.0.16. The text is FriBidi's own
    // COPYING, the LGPL 2.1.
    preamble: 'Moon TV uses GNU FriBidi 1.0.16 for bidirectional text in '
        'subtitles. It is shipped as the Libfribidi dynamic framework inside '
        'the application bundle so it can be replaced.\n\n'
        'Copyright (C) 2004 Sharif FarsiWeb, Inc\n'
        'Copyright (C) 2001,2002 Behdad Esfahbod\n'
        'Copyright (C) 1999,2000 Dov Grobgeld\n\n'
        'FriBidi is licensed under the GNU Lesser General Public License, '
        'version 2.1 or (at your option) any later version. Source: '
        'https://github.com/fribidi/fribidi. The full licence text follows.',
  ),
  _NativeLicense(
    packages: const ['HarfBuzz'],
    asset: 'harfbuzz.txt',
    presentOnThisPlatform: _applePlayback,
    preamble: 'Moon TV uses HarfBuzz 14.2.0 for text shaping in subtitles, '
        'under the "Old MIT" licence. The files in its src/ms-use directory '
        'are under the MIT licence of Microsoft Corporation, also below. '
        'Source: '
        'https://github.com/harfbuzz/harfbuzz',
  ),
  _NativeLicense(
    packages: const ['libunibreak'],
    asset: 'libunibreak.txt',
    presentOnThisPlatform: _applePlayback,
    preamble: 'Moon TV uses libunibreak 6.1 for line breaking in subtitles. '
        'Source: https://github.com/adah1972/libunibreak',
  ),
  _NativeLicense(
    packages: const ['LibDovi (packaging)'],
    asset: 'libdovi-packaging.txt',
    presentOnThisPlatform: _applePlayback,
    preamble: 'Moon TV uses Dolby Vision metadata parsing packaged by LibDovi. '
        'THIS NOTICE COVERS THE PACKAGING AND BUILD SCRIPTS ONLY, as its own '
        'licence states. The libdovi library it builds is listed separately. '
        'Source: https://github.com/superuser404notfound/LibDovi',
  ),
  // LibDovi 2.0.0's build.sh pins dovi_tool tag libdovi-3.3.2, whose
  // dolby_vision/Cargo.toml declares license = "MIT"; the text is that tag's
  // LICENSE (identical to dolby_vision/LICENSE). Not yet covered: the Rust
  // standard library and the crates libdovi links (anyhow, bitvec, crc,
  // tinyvec, bitvec_helpers and their dependencies), whose texts need the
  // Cargo.lock at that tag and each crate's licence file.
  _NativeLicense(
    packages: const ['libdovi (dovi_tool)'],
    asset: 'libdovi.txt',
    presentOnThisPlatform: _applePlayback,
    preamble: 'Moon TV uses libdovi, the C interface of the dolby_vision 3.3.2 '
        'library from dovi_tool by quietvoid, to read Dolby Vision metadata, '
        'under the MIT licence. Source: https://github.com/quietvoid/dovi_tool',
  ),
  // The Rust crates and the Rust 1.96.0 standard library linked into
  // libdovi.a (2026-11-16 sweep: `ar -t` on the shipped iOS and tvOS
  // archives, versions from dolby_vision/Cargo.lock at libdovi-3.3.2 and the
  // rustc string in the binary; every text from the crate tarballs and
  // rust-lang/rust at 1.96.0). Sources and judgement calls are recorded in
  // review-1109/notice-research/libdovi-rust-sources.md.
  _NativeLicense(
    packages: const ['Rust standard library and crates (libdovi)'],
    asset: 'libdovi-rust.txt',
    presentOnThisPlatform: _applePlayback,
    preamble: 'libdovi is written in Rust and links the Rust 1.96.0 standard '
        'library and the Rust crates listed below, under the MIT licence '
        'where a choice is offered, and otherwise under the licences that '
        'follow.',
  ),
  // The libretro API header is compiled into the game player on every
  // platform with the native backend (tvos/Runner/Games/libretro.h, and
  // native/libretro_host/libretro.h elsewhere). The two copies' licence
  // headers are identical.
  _NativeLicense(
    packages: const ['libretro API (libretro.h)'],
    asset: 'libretro-api.txt',
    presentOnThisPlatform: nativeGameBackendSupported,
    preamble: "Moon TV's game player implements the libretro API. Its header, "
        'libretro.h, is Copyright (C) 2010-2024 The RetroArch team, under the '
        'MIT licence that follows. The emulator cores are listed separately. '
        'Source: https://github.com/libretro/RetroArch',
  ),
  // pdfium_flutter 0.2.1 (the fork in packages/pdfium_flutter_fork, since
  // 2026-11-17) downloads espresso3389/pdfium-xcframework
  // v158.0.8125.0-20261029-150241 (chromium/8125; bblanchon/pdfium-binaries
  // repackaged). The text is PDFium's LICENSE, byte-identical at
  // refs/heads/chromium/7811 and chromium/8125 on pdfium.googlesource.com. The third-party libraries compiled in are
  // the next entry.
  _NativeLicense(
    packages: const ['PDFium'],
    asset: 'pdfium.txt',
    presentOnThisPlatform: _pdfium,
    preamble: 'Moon TV uses PDFium (chromium/8125) to show PDF documents. Its '
        'licence file, which contains a BSD 3-Clause licence and the Apache '
        'License 2.0, follows. Source: https://pdfium.googlesource.com/pdfium',
  ),
  // What that PDFium binary compiles in (2026-11-16 sweep: gn args of the
  // bblanchon build, DEPS at chromium/7811 and the binary's own symbols):
  // FreeType, ICU, OpenJPEG, libjpeg-turbo, Chromium's zlib, Little CMS,
  // AGG, HarfBuzz, Abseil, fast_float, libc++ and libc++abi. Not compiled
  // in: libpng, libtiff, bigint, simdutf, llvm-libc, V8, Skia. Sources in
  // review-1109/notice-research/pdfium-third-party-sources.md.
  _NativeLicense(
    packages: const ['PDFium third-party libraries'],
    asset: 'pdfium-third-party.txt',
    presentOnThisPlatform: _pdfium,
    preamble: 'The PDFium library in Moon TV contains the third-party '
        'software listed below, each under its own licence.',
  ),
  // Archive support. LzmaSDK-ObjC 2.1.1 and OrderedSet 6.0.3 from
  // ios/Podfile.lock; LICENSE files are the upstream ones at those tags and
  // match ios/Pods byte for byte. UnrarKit 2.10 is macOS only since
  // 2026-11-16: the rar plugin no longer declares iOS (its UnRAR licence is
  // not GPL-compatible), so the iPhone/iPad app does not carry it. The UnRAR
  // licence is UnrarKit 2.10's Libraries/unrar/license.txt (CocoaPods does not
  // copy it into Pods), and the vendored UnRAR is 5.91 per its version.hpp.
  _NativeLicense(
    packages: const ['UnrarKit'],
    asset: 'unrarkit.txt',
    presentOnThisPlatform: PlatformDetection.isMacOS,
    preamble: 'Moon TV uses UnrarKit 2.10, by Dov Frankel, to open RAR '
        'archives. Source: https://github.com/abbeycode/UnrarKit',
  ),
  _NativeLicense(
    packages: const ['UnRAR'],
    asset: 'unrar.txt',
    presentOnThisPlatform: PlatformDetection.isMacOS,
    preamble: 'UnrarKit includes the UnRAR source code (version 5.91) by '
        'Alexander L. Roshal, used under the UnRAR licence that follows.',
  ),
  // LzmaSDK-ObjC is macOS only since 2026-11-17: LZMA SDK 19.00 carries
  // CVE-2023-31102 (Ppmd7, a crafted 7z; fixed in 7-Zip 23.00) and no fixed
  // LzmaSDK-ObjC exists, so the iPhone/iPad app no longer opens 7z comics.
  _NativeLicense(
    packages: const ['LzmaSDK-ObjC'],
    asset: 'lzmasdk-objc.txt',
    presentOnThisPlatform: PlatformDetection.isMacOS,
    preamble: 'Moon TV uses LzmaSDK-ObjC 2.1.1, by Oleh Kulykov, to open 7z '
        'archives, under the MIT licence. It is built on the LZMA SDK by Igor '
        'Pavlov, which is in the public domain. Source: '
        'https://github.com/OlehKulykov/LzmaSDKObjC',
  ),
  _NativeLicense(
    packages: const ['OrderedSet'],
    asset: 'orderedset.txt',
    presentOnThisPlatform: _iosOrMacOS,
    preamble: 'Moon TV uses OrderedSet 6.0.3, by Weebly, as part of its web '
        'view. Its licence file is reproduced exactly as published. Source: '
        'https://github.com/Weebly/OrderedSet',
  ),
  // file_picker's iOS Swift packages, at the versions and revisions in
  // ios/Runner.xcworkspace/.../Package.resolved; texts from the matching
  // SourcePackages checkouts (revisions verified against the pins).
  _NativeLicense(
    packages: const ['SDWebImage'],
    asset: 'sdwebimage.txt',
    presentOnThisPlatform: PlatformDetection.isIOS,
    preamble: 'Moon TV uses SDWebImage 5.21.7 in its file picker, under the '
        'MIT licence. Source: https://github.com/SDWebImage/SDWebImage',
  ),
  _NativeLicense(
    packages: const ['DKImagePickerController'],
    asset: 'dkimagepickercontroller.txt',
    presentOnThisPlatform: PlatformDetection.isIOS,
    preamble: 'Moon TV uses DKImagePickerController 4.3.9 in its file picker, '
        'under the MIT licence. Source: '
        'https://github.com/zhangao0086/DKImagePickerController',
  ),
  _NativeLicense(
    packages: const ['DKPhotoGallery'],
    asset: 'dkphotogallery.txt',
    presentOnThisPlatform: PlatformDetection.isIOS,
    preamble: 'Moon TV uses DKPhotoGallery in its file picker, under the MIT '
        'licence. Source: https://github.com/zhangao0086/DKPhotoGallery',
  ),
  _NativeLicense(
    packages: const ['DKCamera'],
    asset: 'dkcamera.txt',
    presentOnThisPlatform: PlatformDetection.isIOS,
    preamble: 'Moon TV uses DKCamera in its file picker, under the MIT '
        'licence. Source: https://github.com/zhangao0086/DKCamera',
  ),
  _NativeLicense(
    packages: const ['SwiftyGif'],
    asset: 'swiftygif.txt',
    presentOnThisPlatform: PlatformDetection.isIOS,
    preamble: 'Moon TV uses SwiftyGif 5.4.5 in its file picker, under the MIT '
        'licence. Source: https://github.com/kirualex/SwiftyGif',
  ),
  _NativeLicense(
    packages: const ['TOCropViewController'],
    asset: 'tocropviewcontroller.txt',
    presentOnThisPlatform: PlatformDetection.isIOS,
    preamble: 'Moon TV uses TOCropViewController 2.8.0 in its file picker, '
        'under the MIT licence. Source: '
        'https://github.com/TimOliver/TOCropViewController',
  ),
  // speech_to_text's darwin Package.swift depends on it; linked into the iOS
  // Runner (its symbols are in the bc83e2799 binary) and pinned for macOS.
  _NativeLicense(
    packages: const ['CwlCatchException'],
    asset: 'cwlcatchexception.txt',
    presentOnThisPlatform: _iosOrMacOS,
    preamble: 'Moon TV uses CwlCatchException 2.2.1, by Matt Gallagher, in '
        'its voice search, under the ISC licence. Source: '
        'https://github.com/mattgallagher/CwlCatchException',
  ),
  // The iPhone/iPad home tunnel, ios/Frameworks/AppTunnel.xcframework, is a
  // Go c-archive of native/app_tunnel (never linked into tvOS or macOS). The
  // module set is `go list -deps` for GOOS=ios of ./cmd/libapptunnel; texts
  // from the Go 1.27.2 toolchain and the module cache at the go.sum versions.
  // x/crypto, x/net, x/sys and x/time ship the same LICENSE and PATENTS files
  // as Go itself (md5-identical), so one entry covers them.
  _NativeLicense(
    packages: const ['Go (runtime, standard library, golang.org/x)'],
    asset: 'go.txt',
    presentOnThisPlatform: PlatformDetection.isIOS,
    preamble: "Moon TV's iPhone and iPad tunnel is written in Go and includes "
        'the Go 1.27.2 runtime and standard library, and golang.org/x/crypto '
        'v0.37.0, golang.org/x/net v0.39.0, golang.org/x/sys v0.32.0 and '
        'golang.org/x/time v0.7.0, all under the BSD-style licence of The Go '
        "Authors that follows, with Go's patent grant. Source: https://go.dev",
  ),
  _NativeLicense(
    packages: const ['wireguard-go'],
    asset: 'wireguard-go.txt',
    presentOnThisPlatform: PlatformDetection.isIOS,
    preamble: "Moon TV's iPhone and iPad tunnel uses wireguard-go "
        '(golang.zx2c4.com/wireguard, revision 2631ce99a06f), Copyright (C) '
        '2017-2025 WireGuard LLC, under the MIT licence. Source: '
        'https://git.zx2c4.com/wireguard-go',
  ),
  _NativeLicense(
    packages: const ['gVisor'],
    asset: 'gvisor.txt',
    presentOnThisPlatform: PlatformDetection.isIOS,
    preamble: "Moon TV's iPhone and iPad tunnel uses the gVisor network stack "
        '(gvisor.dev/gvisor, version 0.0.0-20250503011706-39ed1f5ac29c), by '
        'Google LLC, under the Apache License 2.0, with some files under the '
        'MIT licence, as its licence file states. Source: '
        'https://github.com/google/gvisor',
  ),
  _NativeLicense(
    packages: const ['btree (github.com/google/btree)'],
    asset: 'btree.txt',
    presentOnThisPlatform: PlatformDetection.isIOS,
    preamble: "Moon TV's iPhone and iPad tunnel uses github.com/google/btree "
        'v1.1.2, Copyright 2014 Google Inc., under the Apache License 2.0. '
        'Source: https://github.com/google/btree',
  ),
  // Every font in assets/fonts and assets/subtitle_fonts is OFL-1.1; the
  // copyright lines are each file's own name-table notice (nameID 0), the
  // licence body is google/fonts' OFL.txt. Bundled on every platform.
  _NativeLicense(
    packages: const [
      'Fonts (Orbitron, Rajdhani, Noto Sans, Noto Sans CJK, Press Start 2P, '
          'Noto subtitle fonts)',
    ],
    asset: 'fonts-ofl.txt',
    presentOnThisPlatform: true,
    preamble: 'Moon TV bundles the fonts below under the SIL Open Font '
        'License, Version 1.1.',
  ),
];

/// The repo-root NOTICE, bundled as an asset (pubspec.yaml).
const String kAppNoticeAsset = 'NOTICE';

Future<String?> _tryLoad(String name) =>
    _tryLoadAsset('assets/licenses/native/$name');

Future<String?> _tryLoadAsset(String key) async {
  try {
    return await rootBundle.loadString(key);
  } catch (_) {
    // A missing licence asset must never stop the app starting. It shows as a
    // gap on the licences screen, which is visible and fixable.
    return null;
  }
}
