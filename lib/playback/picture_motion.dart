/// ONE MOTION for every change between picture layouts (the owner 2026-11-01:
/// "every layout change smooth"): the multi-picture grid
/// (lib/playback/grid/grid_policy.dart, [GridPolicy.transitionDuration]) and
/// "Two pictures" (the small picture coming in, moving, changing size, going
/// side by side and going away; lib/ui/screens/playback/two_pictures/
/// two_pictures_layer.dart) share these numbers and the ease-in-out curve,
/// so a layout change reads the same wherever it happens.
library;

/// The shared durations. Reduce Motion (the system's, or Dart's read of it):
/// no moves at all, places taken at once, only fades of [crossfade].
abstract final class PictureMotion {
  /// Every move, grow, shrink and fade between layouts (UIKit's and
  /// Flutter's ease-in-out).
  static const Duration duration = Duration(milliseconds: 400);

  /// Under Reduce Motion: no motion, only a fade this short.
  static const Duration crossfade = Duration(milliseconds: 150);

  /// A picture is shown only once it draws, or after this long (then as its
  /// "Starting" card): never a black square in the middle of a motion.
  static const Duration firstFrameWait = Duration(milliseconds: 4500);
}
