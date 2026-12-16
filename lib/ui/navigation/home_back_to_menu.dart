import '../../util/mtv_probe.dart';

/// Back on the home screen takes the ring to the main-menu pill.
///
/// the owner, 2026-10-17 (the Apple TV, build 1d2b47636): "Got locked on the
/// homescreen and couldn't get focus to the top menu pill without force quit
/// and restarting the tv app." Whatever strands the ring in the rows, the two
/// keys a viewer reaches for are Up and Back, and both must end on the pill:
/// Up from the top row already did; Back at the app's first screen went to
/// tvOS instead (the owner, 2026-09-26: "Exit straight no hold back sheet"), so a
/// viewer whose Up had stopped working had no way to the menu at all.
///
/// So on a television, Back on Home with the ring anywhere but the pill spends
/// itself moving the ring to the pill; Back on the pill still leaves the app as
/// before, and Home opened as a panel (over a paused programme, or over the
/// channel playing behind it at launch, launch-home-1017) still closes to the
/// picture (panel_over_picture.dart): the handler stands aside in a panel.
/// Up from a stranded ring reaches the pill in a panel too (home_screen.dart,
/// `_ringIsStrayForUp`). The home screen installs the
/// decision here while it is up; the app's two Back doors (the system pop and
/// the Back key, lib/app.dart) and the test harness ask it first.
class HomeBackToMenu {
  HomeBackToMenu._();

  static bool Function()? _handler;

  /// Installed by the home screen: returns true when it spent the press.
  static void install(bool Function() handler) => _handler = handler;

  /// Only the screen that installed can take it away, so a home screen being
  /// disposed after its replacement installed cannot unregister the
  /// replacement.
  static void uninstall(bool Function() handler) {
    // `==`, not identical: a method tear-off is a new closure each time, equal
    // to another tear-off of the same method on the same object.
    if (_handler == handler) _handler = null;
  }

  /// True when Back was spent taking the ring to the main-menu pill.
  static bool handle() {
    final handler = _handler;
    if (handler == null) return false;
    try {
      return handler();
    } catch (e) {
      mtvProbe('MTV-INFO HomeBackToMenu failed: $e');
      return false;
    }
  }

  static bool get isInstalled => _handler != null;
}
