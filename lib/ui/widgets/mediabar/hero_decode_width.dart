import '../../../util/platform_detection.dart';

/// The widest a hero backdrop is decoded on Apple TV: a 4K television's
/// width. One picture this wide is 3840x2160x4 bytes, about 33 MB.
const int kMediaBarHeroFullDecodeWidth = 3840;

/// The widest on an iPhone or iPad: past the 13-inch iPad's 2752 pixels and a
/// Pro Max held sideways (2868).
const int kMediaBarHeroMobileMaxDecodeWidth = 2880;

/// The widest anywhere else, as it always was.
const int kMediaBarHeroOtherMaxDecodeWidth = 1280;

/// The narrowest a hero backdrop is decoded.
const int kMediaBarHeroMinDecodeWidth = 640;

/// The width a hero backdrop is decoded at: the display's own pixel width.
///
/// the owner, 2026-10-11 (audit P-1): "the home banner picture resizes
/// automatically to the display size (decode at the screen's real width, not
/// a fixed 3840 px)". The hero is drawn full bleed, so its pixel width is the
/// screen's: [screenWidth] (MediaQuery, logical) times [devicePixelRatio], the
/// display's real ratio, not the 2.0 clamp other artwork uses. A 1080p
/// television decodes 1920 instead of up to 3840, an iPad its own 2048 to
/// 2752 instead of 1280, a 4K television 3840 as before. Capped per platform
/// ([kMediaBarHeroFullDecodeWidth], [kMediaBarHeroMobileMaxDecodeWidth],
/// [kMediaBarHeroOtherMaxDecodeWidth]).
///
/// While [constrained] (the ten minutes after a memory warning,
/// [MemoryPressure.isConstrained]) it is half that, a quarter of the pixels:
/// the owner, 2026-09-24, "If there's a memory shortage then drop quality". The 4K
/// television keeps its 1920 there, as before.
int mediaBarHeroDecodeWidth({
  required double screenWidth,
  required double devicePixelRatio,
  bool appleTv = PlatformDetection.isAppleTV,
  bool mobile = false,
  required bool constrained,
}) {
  final ceiling = appleTv
      ? kMediaBarHeroFullDecodeWidth
      : mobile
          ? kMediaBarHeroMobileMaxDecodeWidth
          : kMediaBarHeroOtherMaxDecodeWidth;
  final real = (screenWidth * devicePixelRatio).ceil();
  final full = real.clamp(kMediaBarHeroMinDecodeWidth, ceiling);
  if (!constrained) return full;
  return (full / 2).ceil().clamp(kMediaBarHeroMinDecodeWidth, ceiling);
}

/// The image cache's byte budget for a display: at least [standardBytes],
/// and always room for two hero pictures at [heroWidth] (the one on screen
/// and the one fading in or prefetched; 16:9, four bytes a pixel) plus 72 MB
/// for every other picture on Home, so the two heroes stay under half of it
/// (the audit's test).
///
/// Audit P-1: at 3840 two heroes were 66 of the Apple TV's 96 MB, so a slide
/// change evicted the posters and they re-decoded on scroll. On a 4K
/// television this is about 138 MB; on a 1080p one, and on every phone and
/// iPad, the standard budget already holds it and is unchanged. The ten
/// minutes after a memory warning still cap and clear the cache
/// (MemoryPressure.constrainedImageCacheBytes).
int imageCacheBytesForHero(int standardBytes, int heroWidth) {
  final heroBytes = heroWidth * (heroWidth * 9 / 16).ceil() * 4;
  final needed = 2 * heroBytes + (72 << 20);
  return needed > standardBytes ? needed : standardBytes;
}

