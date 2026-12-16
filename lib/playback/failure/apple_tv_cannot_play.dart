import 'package:flutter/foundation.dart';

/// The Apple TV itself refusing to play (spec agreed with the owner 2026-11-02).
///
/// On 2026-11-02 evening nothing played on the television, library or
/// antenna: every item reached readyToPlay and then AVPlayer failed it at
/// the first frame with CoreMediaErrorDomain 1852797029 ('nope'), on the
/// engine's local HLS and on the server's HLS alike; the server was fine.
/// The retry loop reopened for minutes (each reopen reused a live stream the
/// server had already closed, HTTP 404 every time) and the screen said the
/// usual "couldn't be played", which sent the viewer looking at the wrong
/// end of the house. Restarting the Apple TV and the receiver fixed it.
///
/// THE RULE. Only that one code counts, and only when it ends a play before
/// its first frame; two such plays in a row trip this. Tripped, every host
/// stands its failure loop down and shows the one notice in household
/// words: this Apple TV cannot play video right now; restart it (hold Back
/// and TV), then turn the TV and the receiver off and on. A first frame on
/// any later play clears it. Any other failure keeps today's behaviour.
///
/// WHERE THE CODE COMES FROM. The engine publishes the failure's domain and
/// code beside its message (`PlaybackErrorInfo`), and the native wrapper
/// copies them into the player error event as `domain` and `code`. AVPlayer
/// can fire failedToPlayToEndTime with the item still readyToPlay and no
/// `item.error` at all, so the engine also remembers that notification's own
/// error and the wrapper sends it as `deathDomain` and `deathCode` with
/// whatever failure is published next for the same load; either pair
/// matches here.
class AppleTvCannotPlay extends ChangeNotifier {
  AppleTvCannotPlay();

  static final AppleTvCannotPlay instance = AppleTvCannotPlay();

  /// `CoreMediaErrorDomain` 1852797029 is the four-character code 'nope'.
  static const String domain = 'CoreMediaErrorDomain';
  static const int code = 1852797029;

  /// How many plays in a row must die this way before the notice stands.
  static const int playsInARow = 2;

  int _strikes = 0;
  bool _tripped = false;

  /// Plays in a row that died at the first frame with the code.
  int get strikes => _strikes;

  /// Whether the notice stands.
  bool get tripped => _tripped;

  /// Whether [event] (a `playerError` map) carries the one code, as the
  /// failure's own domain and code or as the item death remembered for it.
  static bool isNope(Map<dynamic, dynamic> event) =>
      _pairMatches(event['domain'], event['code']) ||
      _pairMatches(event['deathDomain'], event['deathCode']);

  static bool _pairMatches(Object? domainValue, Object? codeValue) {
    if (domainValue?.toString() != domain) return false;
    final parsed = codeValue is num
        ? codeValue.toInt()
        : int.tryParse(codeValue?.toString() ?? '');
    return parsed == code;
  }

  /// A player error for a play on which [firstFrameSeen] says whether a
  /// frame had been shown. Returns true when the notice stands after it.
  bool noteError(Map<dynamic, dynamic> event, {required bool firstFrameSeen}) {
    if (firstFrameSeen || !isNope(event)) {
      // Any other failure keeps today's behaviour, and does not count
      // towards this one: two 'nope' plays IN A ROW, nothing in between.
      if (!firstFrameSeen) _strikes = 0;
      return _tripped;
    }
    _strikes++;
    if (_strikes >= playsInARow && !_tripped) {
      _tripped = true;
      notifyListeners();
    }
    return _tripped;
  }

  /// The television's refusal seen another way: the picture froze on its
  /// first frame with the engine at rate 1 and sound queued (the failure
  /// controller's FROZEN rule, the owner 2026-11-06 19:46 local time on the software
  /// route, where no AVPlayer error ever comes). The notice stands at once.
  void trip(String why) {
    _strikes = playsInARow;
    if (_tripped) return;
    _tripped = true;
    notifyListeners();
  }

  /// A play showed a frame: the television can play again.
  void noteFirstFrame() {
    _strikes = 0;
    if (!_tripped) return;
    _tripped = false;
    notifyListeners();
  }

  @visibleForTesting
  void debugReset() {
    _strikes = 0;
    _tripped = false;
  }
}
