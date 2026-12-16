/// The pictures of the brand that the app draws, all rendered from the cold
/// open's own cartoon set by tools/make-brand-art.py (the owner, 2026-11-08: the
/// old 2D mark and the old photographic lockup go everywhere a viewer sees
/// them). One file so the paths live in one place and the test that checks
/// the files are in the bundle reads the same constants the widgets do.
library;

import 'dart:ui' show Brightness, Color;

/// The mark as a picture: the set cut out on transparency with its contact
/// shadow, 1024 square. Drawn by the player loading overlay and the
/// trickplay settings preview where the SVG mark used to be. Both sit on
/// black, so there is one of it.
const String moonTvMarkAsset = 'assets/images/brand/moontv_mark.png';

/// The lockup for dark surfaces: the set and "Moon TV" in cream and the
/// crescent's cyan, on transparency. Drawn by [BrandMark].
const String moonTvLockupAsset = 'assets/images/logo_and_text.png';

/// The lockup for light surfaces: the same set with a lighter, navy-tinted
/// contact shadow (a black one reads as a smudge on white) and "Moon TV" in
/// the app's dark navy and a deepened crescent violet. the owner, 2026-11-08: "Do
/// the light theme version too, so it's always adaptive to what theme the
/// device is using."
const String moonTvLockupLightAsset = 'assets/images/logo_and_text_light.png';

/// The lockup for a surface of [brightness].
String moonTvLockupFor(Brightness brightness) => switch (brightness) {
      Brightness.dark => moonTvLockupAsset,
      Brightness.light => moonTvLockupLightAsset,
    };

/// The wordmark colours each lockup was lettered in, so a test can hold
/// them to WCAG AA against the surfaces they sit on. The same hex values
/// are in tools/make-brand-art.py; change both or the test lies.
const Color moonTvWordDark = Color(0xFFEADCC6); // "Moon", cream
const Color moonTvWordDarkAccent = Color(0xFF10F2F3); // "TV", the crescent's cyan
const Color moonTvWordLight = Color(0xFF0F182A); // "Moon", the app's navy
const Color moonTvWordLightAccent = Color(0xFF6A2FD1); // "TV", the violet, deepened
