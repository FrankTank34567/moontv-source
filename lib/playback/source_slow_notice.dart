import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart' show SourceHealthReading;

/// Whether the "This internet channel is slow right now." card is up (the owner
/// 2026-11-14, the Spartans game on Big Ten Network: the picture stuttered
/// and froze, then the app's Automatic quality lowered it, which looked awful
/// and could not help, because the slow link was the channel's source feeding
/// the server, not the server to the television).
///
/// [AdaptiveQualityService] raises it when the player has been held up for a
/// moment ([AdaptiveQualityService.slowCardAfter]) on a free internet channel
/// whose source the server says is slow, and in place of a step down for the
/// same reason. It goes when the picture has played on smoothly for
/// [smoothFor], when the viewer pauses (the card's own advice), and at the
/// next start. `PlaybackFailureOverlay` draws it in the failure cards' own
/// style, under any failure card: a failure says more.
class SourceSlowNotice extends ChangeNotifier {
  SourceSlowNotice._();

  /// A separate notice, for tests.
  @visibleForTesting
  SourceSlowNotice.forTest();

  static final SourceSlowNotice instance = SourceSlowNotice._();

  /// Smooth play this long takes the card down.
  static const Duration smoothFor = Duration(seconds: 8);

  bool _showing = false;
  SourceHealthReading? _reading;
  Timer? _hide;

  bool get showing => _showing;

  /// What the server said when the card went up (for the log and tests).
  SourceHealthReading? get reading => _reading;

  void show(SourceHealthReading reading) {
    _reading = reading;
    _hide?.cancel();
    _hide = null;
    if (_showing) return;
    _showing = true;
    notifyListeners();
  }

  /// The player is held up again: a pending take-down is off.
  void stalled() {
    _hide?.cancel();
    _hide = null;
  }

  /// The picture moves again: the card goes after [smoothFor] of it.
  void playing() {
    if (!_showing || _hide != null) return;
    _hide = Timer(smoothFor, clear);
  }

  void clear() {
    _hide?.cancel();
    _hide = null;
    if (!_showing) return;
    _showing = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _hide?.cancel();
    super.dispose();
  }
}
