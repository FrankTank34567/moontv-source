import 'package:flutter/foundation.dart';

/// Whether the paused picture on screen right now is a Flutter texture (the
/// still frame the native side captured, see `appletv_still_frame.dart`)
/// rather than the video platform view.
///
/// The one fact the glass primitive needs to decide whether a pane marked
/// `pictureStill` may blur and lens: a Flutter backdrop filter can sample a
/// texture and cannot sample a platform view (`adaptive_glass.dart`,
/// `kLiquidOverStill`). Set by `StillFrameLayer` while it has a frame
/// in the tree, and only then, so a capture that failed or a frame let go
/// under memory pressure honestly reads as "not backed" and the pane draws
/// sheen over the platform view as before.
///
/// Kept apart from the playback code so the glass primitive can read it
/// without importing the player.
abstract final class StillFrameBacked {
  /// True while a still-frame texture is drawn over the paused picture.
  static final ValueNotifier<bool> value = ValueNotifier<bool>(false);

  /// Convenience for a synchronous read.
  static bool get isBacked => value.value;
}

/// How many panels are open over a paused picture right now
/// (`PanelOverPictureGround`, .spec/PANELS-OVER-PAUSED-PICTURE-2026-09-26.md).
///
/// While one is, every pane that does not already say it is over video is
/// over the picture: it may draw the full tier while [StillFrameBacked] (the
/// still is a texture a blur can sample), and draws the sheen tier once the
/// picture moves again (a long pause resumed behind the panel), because a
/// Flutter blur over the moving platform view is what R3 keeps off.
///
/// A count, not a flag, and kept here beside [StillFrameBacked] for the same
/// reason: the glass primitive reads it without importing navigation.
abstract final class PanelOverPictureOpen {
  static int _count = 0;

  /// Whether any panel is open over a paused picture.
  static bool get isOpen => _count > 0;

  static void opened() => _count++;

  static void closed() {
    if (_count > 0) _count--;
  }

  /// Test seam.
  @visibleForTesting
  static void debugReset() => _count = 0;
}
