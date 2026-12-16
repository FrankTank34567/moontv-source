// DIAGNOSTIC ONLY. NEVER IN A RELEASE.
//
// The test remote's silent mode: `/mute?on=1|0` on the LAN test remote
// (debug_remote_server.dart), or MOONTV_TEST_MUTE=1 in the launch environment
// of a diagnostic build (so the cold open's sting is silent too). Added
// 2026-11-15 for the overnight TV proofs, which run while the house sleeps:
// the app's sound must be at zero for the whole run.
//
// WHAT IT HOLDS. Every player's OUTPUT: the big picture (AppleTvBackend), the
// small picture (SecondPictureNative), every grid tile (GridNative), the
// preview players (Home, trailers, the media bar) and theme music are sent a
// volume of 0 while it is on, and the interface's sound cues do not play.
// Nothing ELSE moves: the controllers keep the levels they asked for, so a
// hear or a sound change still moves which picture is "heard" (the badge, the
// session's muted flag, the MTV-GRID / MTV-2PIC lines) exactly as without it,
// and only the number that reaches the native side is 0. Turning it off sends
// each wire's last asked level again.
//
// WHY IT IS NEVER ON IN A REAL BUILD. [set] is the only way to turn it on,
// and its only caller is the test remote's body after the compile-time
// MOONFIN_DEBUG_REMOTE guard (pinned by test/util/debug_output_mute_test.dart),
// which the real build (a profile build with MOONTV_NO_TEST_REMOTE=1, so
// without that define) and any release compile away; so [set] is tree-shaken
// there and [on] stays false. In a release [on] is also folded to false by
// kReleaseMode, and [set] and [addWire] refuse there.
import 'package:flutter/foundation.dart';

abstract final class DebugOutputMute {
  static bool _on = false;
  static final List<VoidCallback> _wires = <VoidCallback>[];

  /// True while every player's output is held at 0. Always false in a release.
  static bool get on => !kReleaseMode && _on;

  /// The level to send to a native player for an asked [volume].
  static double volume(double volume) => on ? 0 : volume;

  /// Turns the hold on or off and has every live wire send its level again.
  /// The test remote's alone (and tests').
  static void set(bool value) {
    if (kReleaseMode) return;
    if (_on == value) return;
    _on = value;
    for (final resend in List<VoidCallback>.of(_wires)) {
      try {
        resend();
      } catch (_) {}
    }
  }

  /// [resend] sends this wire's last asked level again (through [volume]).
  /// A no-op in a release, so nothing is ever registered there.
  static void addWire(VoidCallback resend) {
    if (kReleaseMode) return;
    _wires.add(resend);
  }

  static void removeWire(VoidCallback resend) {
    if (kReleaseMode) return;
    _wires.remove(resend);
  }

  @visibleForTesting
  static void debugReset() {
    _on = false;
    _wires.clear();
  }
}
