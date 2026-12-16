import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../util/focus/dpad_keys.dart';
import '../navigation/player_route_observer.dart';
import '../screens/livetv/overlay/live_sound_cues.dart';

/// WHEN MOON TV MAKES A SOUND, app-wide (the owner, 2026-09-26: "App wide, but not
/// for everything, sounds will become meaningless if they play everywhere").
///
/// The sounds are the player's own family ([LiveSoundCues]): a short rising
/// tone (select), the same two notes falling (back), and the platform click
/// for a refusal (edge). Until 2026-09-26 they stopped at the edge of the
/// player; now they reach the whole app, for these moments and no others:
///
///  1. OPENING a panel or a dialog, when the viewer asked for it or it came
///     up on its own: the rising tone. A context menu, a question box, a
///     picker, the program action list.
///  2. CHOOSING something that does something: the rising tone. Confirming a
///     question (Delete, Cancel this recording), a row of the press-and-hold
///     menu, the detail screen's buttons (Play, Resume, Start over, Record,
///     Request, Delete), the search card's one control, "Watch for this".
///  3. GOING BACK or CLOSING: the falling tone. Back that closes a dialog, a
///     menu or a screen, and the answer that changes nothing ("Keep it",
///     "Keep recording"), which is a way of going back.
///  4. A REFUSAL: the edge click, where a press was heard but nothing can
///     happen (the end of a list that does not wrap, a row that cannot move).
///
/// And never:
///  * on a focus move, between cards, rows, tabs or keys;
///  * on scrolling;
///  * on typing, or on the keyboard coming and going;
///  * on screens changing by themselves, or on a plain page push (Back from
///    that page is the sound: the viewer hears that they went back);
///  * twice for one press. A button that opens a dialog makes one sound, not
///    one for the press and another for the dialog; a Back the screen already
///    answered with its own tone is not answered again by the route closing.
///
/// Inside the players the hosts keep their own, finer grammar (the scan
/// ladder, play and pause, the bar's silent coming and going); the player
/// routes themselves are left alone here.
///
/// The one switch is Settings > Personalization > Sounds
/// ([UserPreferences.soundCues]), on by default. It kept the Live TV
/// switch's stored key, so a household that turned the old one off still has
/// sounds off.
abstract final class AppSounds {
  /// How long after a press a sound still belongs to that press.
  static const Duration pressWindow = Duration(milliseconds: 1500);

  /// When the viewer last pressed anything, and whether it was Back.
  static DateTime? _pressedAt;
  static bool _pressWasBack = false;

  /// [LiveSoundCues.played] at that press: a larger number now means the
  /// press has already been answered with a sound.
  static int _playedAtPress = 0;

  /// Test seam: the clock the press window is measured on.
  @visibleForTesting
  static DateTime Function() debugNow = DateTime.now;

  /// Test seam: forget the last press.
  @visibleForTesting
  static void debugReset() {
    _pressedAt = null;
    _pressWasBack = false;
    _playedAtPress = LiveSoundCues.played;
    debugNow = DateTime.now;
  }

  /// A key went down. Called for every key, ahead of anything that acts on
  /// it (see [install]), and for the Back that arrives as the system's pop
  /// with no key at all (`didPopRoute` in `app.dart`). It makes no sound.
  static void notePress({required bool back}) {
    _pressedAt = debugNow();
    _pressWasBack = back;
    _playedAtPress = LiveSoundCues.played;
  }

  static bool get _pressIsRecent {
    final at = _pressedAt;
    return at != null && debugNow().difference(at) <= pressWindow;
  }

  static bool get _pressAnswered => LiveSoundCues.played != _playedAtPress;

  static bool _onKey(KeyEvent event) {
    if (event is KeyDownEvent) notePress(back: event.logicalKey.isBackKey);
    return false;
  }

  static bool _installed = false;

  /// Starts noting presses. Idempotent. The handler observes and never
  /// handles a key.
  static void install() {
    if (_installed) return;
    _installed = true;
    HardwareKeyboard.instance.addHandler(_onKey);
  }

  static void uninstall() {
    if (!_installed) return;
    _installed = false;
    HardwareKeyboard.instance.removeHandler(_onKey);
  }

  /// Rule 2: the viewer chose something that does something.
  static void chose() => LiveSoundCues.select();

  /// Rule 3, said by a control: the answer that changes nothing.
  static void back() => LiveSoundCues.back();

  /// Rule 4: heard, and nothing can happen.
  static void refused() => LiveSoundCues.edge();

  /// Rule 1: a panel or a dialog opened. Silent when the press that opened
  /// it has already made its sound.
  static void opened() {
    if (_pressIsRecent && _pressAnswered) return;
    LiveSoundCues.select();
  }

  /// Rule 3, said by the thing closing: sounds only when Back is what closed
  /// it, and only when nothing has answered that Back yet. A dialog closed by
  /// its confirming answer has already made the rising tone.
  static void closedByBack() {
    if (!_pressWasBack || !_pressIsRecent || _pressAnswered) return;
    LiveSoundCues.back();
  }
}

/// Rules 1 and 3 for routes: a popup (dialog, sheet, menu, picker) opening,
/// and Back closing a popup or a page. One instance per navigator.
///
/// A player route is the player's own business either way; see
/// [PlayerRouteObserver], whose test for one this shares.
class AppSoundsRouteObserver extends NavigatorObserver {
  static bool _isPlayer(Route<dynamic> route) =>
      PlayerRouteObserver.isPlayerRoute(route);

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (route is PopupRoute && !_isPlayer(route)) AppSounds.opened();
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (_isPlayer(route)) return;
    AppSounds.closedByBack();
  }
}
