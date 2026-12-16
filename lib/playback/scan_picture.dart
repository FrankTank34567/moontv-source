/// What the viewer sees while a scan holds the picture: a small preview on
/// the timeline, or the whole screen.
///
/// **Why this is a preference and not a decision.** The tile came first
/// because it is what a trickplay preview looks like everywhere else, and the
/// three shipped trickplay settings (`trickPlayPreviewScalePercent`,
/// `trickPlayVerticalPositionPercent`, `trickPlayFollowScrubPosition`) size
/// and place it. Those three go on governing the tile, which is why [tile]
/// stays the default: a household that never opens the setting gets exactly
/// what it had. [fullScreen] is for the viewer across the room who cannot
/// read a thumbnail, which is the household this fork is written for.
///
/// Deliberately NOT `TrickplayMode.full`. That one drives
/// `video_player_screen.dart` off Jellyfin's tile pipeline and its own
/// description talks about trickplay tiles; this household's server has
/// fifteen items with tiles and not one of them is a DVR recording (measured
/// 2026-09-13). The Apple TV hosts draw from the engine's own segment cache
/// instead, so the two never apply on the same platform and collapsing them
/// would make Apple TV behaviour hang off a setting that describes something
/// it does not use.
///
/// This file imports nothing so `user_preferences.dart` can import it without
/// a cycle, the way it already imports `audio_capability_profile.dart`.
enum ScanPicture {
  /// The still covers the picture, under the status bar.
  fullScreen,

  /// The still rides the timeline as a thumbnail, sized and placed by the
  /// three trickplay settings.
  tile,
}

/// Width asked of the engine for a timeline tile. 320 is what
/// `AppleTvBackend.scrubStill` has defaulted to since it was written
/// (`appletv_backend.dart:150`, re-read 2026-09-14), so the tile path is byte
/// for byte unchanged by the arrival of [ScanPicture].
///
/// Unchanged is the whole claim, and it is not the same as right. Measured
/// 2026-09-14 on the playback harness, bar up over a latched scan, the tile's
/// own image box is `Rect.fromLTRB(96.0, 342.3, 344.3, 482.0)`: 248.3 x 139.7
/// logical px, which at the television's real 2.9 ratio (see
/// [kScanStillFullScreenWidth]) is 720 x 405 device px. So a 320-wide still
/// goes into a 720-pixel box, a 2.25x upscale, not the 1:1 the sentence above
/// can be read as promising. Raising it would break the byte-for-byte
/// guarantee, which is owner-facing rather than technical, so that is a
/// decision to put to the owner and not an edit to make here.
const int kScanStillTileWidth = 320;

/// Width asked of the engine for a full-screen still.
///
/// ARITHMETIC, NOT A MEASUREMENT, and wrong until 2026-09-14. What stood here
/// was "the tvOS canvas the widget tests pin is 2648x1489 physical, so a
/// 320-wide still blown up to fill it is an 8.3x upscale and 960 is a 2.8x
/// one". 2648x1489 at a ratio of 2 is the widget HARNESS's canvas, and it
/// models the post-FittedBox logical canvas, not the television's pixels: it
/// sits exactly 1.45x below the real framebuffer, so both figures were low by
/// that factor.
///
/// The real denominator, from the repo's own numbers rather than restated
/// bare: `_TvUiScale` (lib/app.dart:1204-1231) lays the app out in
/// 1920 / 1.45 = 1324.14 logical px wide and multiplies the ratio by the same
/// 1.45, giving 2 x 1.45 = 2.9 -- which is the 2.9 that
/// `bounded_network_image.dart:61-62` records seeing inside the FittedBox,
/// against the 3840x2160 framebuffer it names. 1324.14 x 2.9 = 3840 device px.
///
/// So the full-screen still is painted across 3840 device pixels: 320 is a 12x
/// upscale and 960 a 4x one.
///
/// 960 STAYS FOR NOW, and it was chosen against the wrong denominator, so the
/// number is not defended by the arithmetic above -- only priced by it.
/// Raising it to 1280 or 1920 waits on what the wider decode costs
/// `AetherEngine.scrubThumbnail(atSeconds:)` per still at 320, 960 and 1920 on
/// the simulator. Nobody has timed that and nobody should claim they have:
/// that measurement is Swift-side and belongs with whoever owns
/// `AetherEngine+ScrubThumbnail.swift`. The number lives here alone so
/// changing it is one line.
const int kScanStillFullScreenWidth = 960;
