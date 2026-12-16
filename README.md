# Moon TV source code

This is the source code of Moon TV for iPhone, iPad and Apple TV, as sent to the App Store.

Each commit here is one App Store build. Its tag says which: tag `store/<build number>` is the source of the build with that build number. This snapshot is version 2.5.1, build 2026121601 (tag `store/2026121601`).

## What Moon TV is

Moon TV is a media player for your own Jellyfin or Emby server. It plays your films, shows, music, audiobooks and books, and it has a live TV guide with recordings, for servers that have a tuner. It runs on iPhone, iPad and Apple TV.

Moon TV has no tracking, advertising or analytics code. It talks to the server you sign in to, and to the few outside services listed in `tool/privacy/allowed_hosts.txt`, each for the reason given there. What it sends about you goes only to that server: the sign-in and what is watched and, for emergency alerts, the device's notification address and its location rounded to about a kilometer (declared in `ios/Runner/PrivacyInfo.xcprivacy`).

## Based on Moonfin

Moon TV is a modified version of Moonfin, the Jellyfin and Emby client by the Moonfin contributors.

- Moonfin: https://github.com/Moonfin-Client/Moonfin-Core
- The Moonfin project: https://github.com/Moonfin-Client

Thank you to everyone who built Moonfin. Moon TV changes it in many places: a new Apple TV interface, live TV and recordings, a new player for Apple devices, new settings and new screens. The files in this tree are the modified versions. The changes are ongoing, and each tag dates them to the build it matches.

Moon TV plays video with AetherEngine by Vincent Herbst, also modified. The modified copy is in `engine/AetherEngine`, at commit `27d3111ab506` of our fork.

- AetherEngine: https://github.com/superuser404notfound/AetherEngine

Moon TV is not made by or affiliated with the Moonfin, Jellyfin or Emby projects, or with Vincent Herbst.

## Licence

- The app (everything outside `engine/`) is free software under the GNU General Public License, version 3 (GPL-3.0-or-later). See `LICENSE`, and `NOTICE` for where it comes from.
- `engine/AetherEngine` is under the GNU Lesser General Public License, version 3, with the App Store exception its author grants. See `engine/AetherEngine/LICENSE`.
- The third-party parts the app bundles (FFmpeg, fonts, the game cores and others) keep their own licences. Their texts are in `assets/licenses`, and the app shows them on its About screen.

## What is in this copy

This copy has what the iPhone, iPad and Apple TV builds are made from:

- `lib/`, the app's Dart code, and `packages/`, the Dart and native packages it uses;
- `ios/` and `tvos/`, the Xcode projects, the native code, the widgets, the Top Shelf extension and the game host;
- `native/`, the sources of the native libraries (the app tunnel and the game host);
- `assets/`, the images, sounds, fonts and licence texts the app bundles;
- `engine/AetherEngine`, the video engine;
- `third_party/libretro-cores/`, the complete source of the game cores the Apple TV build bundles (fceumm, mGBA and pcsx_rearmed), at the upstream commits the build scripts pin, with their SHA-256 sums;
- `pubspec.yaml`, `pubspec.lock` and the Podfile and Package.resolved lock files, which pin every dependency;
- the build scripts: `build-ios.sh`, `build-tvos.sh` and `tool/app_store/`.

It leaves out what no Apple build uses: the Android, web, Windows, macOS, Linux and Tizen folders, the tests, and the developer tools. Those platforms are upstream Moonfin's, and you can find them there.

`MANIFEST.sha256` lists every file with its SHA-256.

## How to build

You need a Mac with:

- Xcode with the iOS and tvOS SDKs (these builds used Xcode 27.2);
- Flutter 3.44.1;
- for Apple TV, flutter-tvos v3.44.1-tvos.1.2.0 (https://github.com/fluttertv/flutter-tvos), because stock Flutter has no tvOS target;
- CocoaPods 1.16.2 (the version the Podfile.lock files were written with);
- Go, only if you rebuild the app tunnel library (`native/app_tunnel/build-xcframework.sh`).

The built libretro game cores and the app tunnel library are included, so a first build does not need to rebuild them. To rebuild the cores from their pinned upstream commits, run `tvos/scripts/cores/build_cores.sh` (Apple TV) or `ios/game_host/build_cores.sh` (iPhone and iPad).

Then:

```sh
flutter pub get

# iPhone and iPad
./build-ios.sh

# Apple TV
./build-tvos.sh release
```

`tool/app_store/archive.sh tvos|ios <build number>` makes the App Store archive the way the store builds were made, from a commit, in a folder of its own. To sign, set your own team: the scripts and Xcode projects name ours, which only works for us. Pass `TEAM=<your team ID>` to `archive.sh` and choose your team in Xcode.

## Questions

Support and privacy pages: https://franktank34567.github.io

This repository is a published copy, made from a private working tree for each build. Changes are not taken here; please send them to Moonfin upstream where they apply to it.
