import 'package:flutter/foundation.dart' show Uint8List;
import 'package:flutter/material.dart';

import '../../../playback/scan_picture.dart';
import '../../../playback/scrub_still_source.dart';
import '../../../preference/user_preferences.dart';
import 'trickplay.dart';

/// The two scan-picture preferences, resolved once by the host and handed to
/// whatever draws.
///
/// Shaped after `ScrubPreviewShape`, including its `defaults`, and for the
/// same reason: the overlay and this widget do not reach for preferences
/// themselves, the host reads and they draw. Host-agnostic on purpose, so the
/// live TV host can adopt it against the anchors it already has without a
/// second copy of these rules.
///
/// [movingScan] DOMINATES. Off means no still is asked for at all, whatever
/// [picture] says, so turning the feature off is one decision and not two
/// that can disagree with each other.
@immutable
class ScanPictureSettings {
  const ScanPictureSettings({required this.movingScan, required this.picture});

  /// What a host with no preferences registered uses. Matches the shipped
  /// defaults of both preferences, so a widget test that registers nothing
  /// still builds and still behaves the way the household's boxes do.
  static const ScanPictureSettings defaults = ScanPictureSettings(
    movingScan: true,
    picture: ScanPicture.tile,
  );

  factory ScanPictureSettings.fromPreferences(UserPreferences prefs) =>
      ScanPictureSettings(
        movingScan: prefs.get(UserPreferences.liveTvMovingScan),
        picture: prefs.get(UserPreferences.scanPicture),
      );

  final bool movingScan;
  final ScanPicture picture;

  /// Whether to ask the player for stills at all. False is the back-out: the
  /// held frame stays frozen and the engine is asked for nothing.
  bool get wantsStills => movingScan;

  /// Whether the still covers the picture instead of riding the timeline.
  bool get wantsFullScreen =>
      movingScan && picture == ScanPicture.fullScreen;

  /// How wide a still to ask for. A tile blown up to the whole screen is a 12x
  /// upscale on the television (1324.14 logical px at an effective ratio of
  /// 2.9 is 3840 device px across), so the full-screen case asks for more
  /// pixels; see [kScanStillFullScreenWidth] for where those numbers come
  /// from, for the 8.3x figure that stood here until 2026-09-14 and was low by
  /// exactly the 1.45x FittedBox, and for what has NOT been measured about the
  /// 960 itself.
  int get stillMaxWidth =>
      wantsFullScreen ? kScanStillFullScreenWidth : kScanStillTileWidth;

  @override
  bool operator ==(Object other) =>
      other is ScanPictureSettings &&
      other.movingScan == movingScan &&
      other.picture == picture;

  @override
  int get hashCode => Object.hash(movingScan, picture);

  @override
  String toString() =>
      'ScanPictureSettings(movingScan: $movingScan, picture: ${picture.name})';
}

/// The full-screen scan picture: the still, over the whole frame, on black.
///
/// Goes into the host's [Stack] between the video surface and the status bar,
/// so it covers the engine's platform view and a raised bar covers it.
///
/// NOTHING is drawn when there are no bytes -- no placeholder, no spinner, no
/// grey box. A gap in the buffer is an ordinary state on this household's own
/// channels, and the held picture underneath is a better answer than an
/// invented frame. That rule is already pinned for the timeline tile by
/// `test/livetv/live_overlay_scrub_preview_test.dart`, and it holds here.
///
/// Draws through [Trickplay] with `fillFrame` rather than through a new box,
/// because `video_player_screen.dart` already covers its video with exactly
/// that construct for `TrickplayMode.full`. Two players covering their
/// pictures with one widget cannot drift apart; two widgets doing the same
/// job will.
class ScanPictureOverlay extends StatelessWidget {
  const ScanPictureOverlay({super.key, required this.still});

  /// The still to draw, or null when the picture is not held or the viewer
  /// asked for the timeline tile instead.
  final ScrubStill? still;

  /// The drawn picture, for tests that measure what "full screen" actually
  /// came out as rather than asserting the word.
  static const Key pictureKey = Key('scan-picture-overlay-image');

  @override
  Widget build(BuildContext context) {
    final bytes = still?.bytes;
    if (bytes == null) return const SizedBox.shrink();
    return Positioned.fill(
      child: Trickplay(
        key: pictureKey,
        fillFrame: true,
        // The previous still stays up while the next one decodes, so a scan
        // never blinks between pictures (ScanStillImage is gapless).
        content: (_) => ScanStillImage(bytes: bytes, fit: BoxFit.contain),
      ),
    );
  }
}

/// One scan or scrub still, drawn from encoded [bytes], that takes its
/// picture out of the image cache when it is replaced or taken down.
///
/// Fix F6 of `.spec/APP-MEMORY-LIMITS-AUDIT-2026-09-24.md` (row I8). An
/// `Image.memory` is cached under a key made from its byte list, and every
/// still is a new byte list, so every still was a new cache entry: at 960
/// wide about 2 MB each, one held scan filled the whole 96 MB image cache
/// with frames never shown again, and they stayed for the rest of the
/// programme, pushing out the artwork the viewer goes back to.
///
/// Evicting does not take the picture off the screen. The cache lets go of
/// it, the [Image] below keeps its own hold until the next still has
/// decoded (gapless, so the scan never blinks), and the memory goes when
/// both have let go. Used by the full-screen scan picture here and by the
/// timeline tile in `live_playback_overlay.dart`.
class ScanStillImage extends StatefulWidget {
  const ScanStillImage({
    super.key,
    required this.bytes,
    this.fit = BoxFit.contain,
  });

  final Uint8List bytes;
  final BoxFit fit;

  @override
  State<ScanStillImage> createState() => _ScanStillImageState();
}

class _ScanStillImageState extends State<ScanStillImage> {
  @override
  void didUpdateWidget(ScanStillImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.bytes, widget.bytes)) _evict(oldWidget.bytes);
  }

  @override
  void dispose() {
    _evict(widget.bytes);
    super.dispose();
  }

  // `Image.memory` with no cache size resolves to `MemoryImage(bytes)` at
  // scale 1, and MemoryImage is its own cache key.
  static void _evict(Uint8List bytes) {
    PaintingBinding.instance.imageCache.evict(MemoryImage(bytes));
  }

  @override
  Widget build(BuildContext context) => Image.memory(
    widget.bytes,
    gaplessPlayback: true,
    fit: widget.fit,
    filterQuality: FilterQuality.medium,
  );
}
