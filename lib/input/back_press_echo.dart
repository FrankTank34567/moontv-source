/// One Back press on a television, counted once.
///
/// The fluttertv engine may deliver a single Menu/Back press as popRoute on
/// the navigation channel and then, sometimes, an Escape key for the same
/// press. On 2026-09-25 c0c66bdfb made app.dart swallow the popRoute half
/// while a player was on top, trusting the key half to reach the player. On
/// the owner's Apple TV a real Back on live TV arrived as popRoute ONLY (no Escape
/// key in the report, and the live host held no focus), so Back stopped
/// opening the guide. The popRoute half is the one that always arrives, so it
/// acts (through the router and the player's PopScope, as before that commit),
/// and an Escape that follows it within [window] is the same press and is
/// dropped by the player's key handler.
class BackPressEcho {
  BackPressEcho._();

  /// How long after a popRoute an Escape key is taken to be the same press.
  static const Duration window = Duration(milliseconds: 600);

  static DateTime Function() clock = DateTime.now;
  static DateTime? _lastPopRoute;

  /// Called by a player's PopScope when the popRoute half of a press reached it.
  static void markPopRoute() => _lastPopRoute = clock();

  /// True, once, when an Escape key is the echo of a popRoute just handled.
  static bool consumeEcho() {
    final last = _lastPopRoute;
    if (last == null) return false;
    _lastPopRoute = null;
    return clock().difference(last) < window;
  }

  /// Tests only.
  static void reset() {
    _lastPopRoute = null;
    clock = DateTime.now;
  }
}
