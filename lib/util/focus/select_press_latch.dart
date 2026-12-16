// One press, one target: the app-wide rule for Select.
//
// THE RULE. A Select (the Siri Remote's click, Enter, a game controller's A)
// counts only if it started and ended on the same focus target, with no page
// arriving or leaving in between. That is how the tvOS focus engine treats a
// press: a UIControl fires its primary action when the press ENDS on it, and a
// press that began somewhere else ends on nothing.
//
// WHY IT HAD TO BE ONE RULE. the owner, 2026-09-27: "Pressing the home button in
// the top pill during playback always lands on what seems to me is a random
// show series or movie card instead of home". The device log of that press
// (report-2026-09-27-homepanel.log, Apple TV clock):
//
//   22:15:02.387659 MTV-CMD src=key name=enter phase=down
//   22:15:02.389815 MTV-PANEL open entry=home route=/home
//   22:15:02.404471 MTV-NAV push /home over /live-tv/player
//   22:15:02.582345 MTV-CMD src=key name=enter phase=up
//   22:15:02.767240 MTV-NAV push /item/:itemId over /home
//
// The top menu acts on the key-DOWN and opens Home. The release of the same
// press then arrived at whatever Home had focused, the hero, which acts on
// the key-UP and opened the slide it was showing. the owner's hero is the Banner
// (`mediaBarMode: banner`, `mediaBarSourceType: random`, read from his
// synced settings on the server), which had no guard at all, so the card was
// a random film or series every time. The standard hero had a 350 ms guard
// timed from its own focus, which a slow press outlasts.
//
// Twenty-odd widgets act on a Select key-up. Each one guarding itself is how
// this bug happened: one of them forgot. So the release is checked once, in
// front of the focus tree, for every one of them.
//
// HOW. [FocusManager.addEarlyKeyEventHandler] runs before any node in the
// focus tree sees a key, and a handler there that answers
// [KeyEventResult.handled] stops the key reaching the tree at all. A
// HardwareKeyboard handler cannot do this: `KeyEventManager` hands every key
// to the focus tree whatever the HardwareKeyboard handlers return (see the
// note on Back in `lib/app.dart`). The test remote's injected keys reach the
// same place, because `deliverSyntheticKey` calls the focus manager's
// message handler just as a real press does.
//
// At the key-down the latch notes where focus stood, and two counters: one
// moved by every change of primary focus ([FocusManager]'s own listeners),
// and one moved by every route pushed, popped, removed or replaced
// ([SelectPressLatchRouteObserver] on the app router). At the matching
// key-up, and at any repeat in between, the key is swallowed unless focus is
// still on the same node and neither counter has moved. A key-up with no
// key-down on record (the down went to the cold open, or arrived with no
// focus anywhere) is swallowed too: the press started nowhere.
//
// WHAT IT KEEPS.
//  * A plain press on one control: untouched.
//  * A long press on one control (the hero's hold-to-play, a card's hold
//    that opens its menu on a timer): the repeats and the release reach the
//    control that took the down, as long as focus has not moved. When the
//    hold opened a menu, focus HAS moved, so the release (and any repeat)
//    is swallowed and the menu's first entry is not chosen.
//  * Every key that is not Select: untouched. Arrows, Back, Play.
//
// Play/Pause is not latched. It acts on its key-down everywhere
// (`RemotePlay.handleKey`), and nothing acts on its release except the
// scan end of a held Fast Forward or Rewind, which must reach the player
// however focus moved during the hold.
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../mtv_probe.dart';
import 'describe_focus.dart';
import 'dpad_keys.dart';

/// Why a release (or a repeat) was not delivered.
enum SelectLatchSwallow {
  /// Primary focus is on another node, or moved away and back.
  focus,

  /// A route arrived or left since the key-down.
  route,

  /// No key-down on record for this key.
  noDown,
}

class _Press {
  _Press({
    required this.focus,
    required this.focusEpoch,
    required this.routeEpoch,
  });

  final FocusNode? focus;
  final int focusEpoch;
  final int routeEpoch;
}

/// The one Select latch. See the file comment.
class SelectPressLatch {
  SelectPressLatch._();

  static final SelectPressLatch instance = SelectPressLatch._();

  FocusManager? _manager;
  int _focusEpoch = 0;
  int _routeEpoch = 0;
  final Map<PhysicalKeyboardKey, _Press> _presses = {};

  /// Every swallow, newest last, for the tests. Capped.
  @visibleForTesting
  final List<SelectLatchSwallow> debugSwallowed = <SelectLatchSwallow>[];

  /// Whether the latch stands in front of a focus manager's tree.
  bool get isInstalled => _manager != null;

  /// Puts the latch in front of [manager]'s focus tree (the app's own when
  /// null). Idempotent; moving to another manager leaves the first one.
  void install([FocusManager? manager]) {
    final target = manager ?? FocusManager.instance;
    if (identical(_manager, target)) return;
    uninstall();
    _manager = target;
    _presses.clear();
    target.addEarlyKeyEventHandler(_onKey);
    target.addListener(_onFocusChanged);
  }

  /// Takes the latch away again.
  void uninstall() {
    final manager = _manager;
    if (manager == null) return;
    manager.removeEarlyKeyEventHandler(_onKey);
    manager.removeListener(_onFocusChanged);
    _manager = null;
    _presses.clear();
  }

  /// A route arrived or left. Called by [SelectPressLatchRouteObserver].
  void noteRouteChanged() => _routeEpoch++;

  void _onFocusChanged() => _focusEpoch++;

  KeyEventResult _onKey(KeyEvent event) {
    if (!event.logicalKey.isSelectKey) return KeyEventResult.ignored;
    // An early key handler runs inside the focus manager's dispatch: whatever
    // it throws is reported as an uncaught error and the key is lost (the
    // Apple TV, 2026-10-17 14:23:35 local time, through describeFocusNode on a
    // dialog button that had already been unmounted). Nothing in here may
    // cost a press: a latch that cannot decide lets the key through.
    try {
      return _decide(event);
    } catch (e) {
      mtvProbe('MTV-LATCH could not decide ${event.logicalKey.keyLabel} '
          '${event.runtimeType}: $e; the key goes through');
      _presses.remove(event.physicalKey);
      return KeyEventResult.ignored;
    }
  }

  KeyEventResult _decide(KeyEvent event) {
    final physical = event.physicalKey;
    final focus = _manager?.primaryFocus;

    if (event is KeyDownEvent) {
      _presses[physical] = _Press(
        focus: focus,
        focusEpoch: _focusEpoch,
        routeEpoch: _routeEpoch,
      );
      return KeyEventResult.ignored;
    }

    final press = _presses[physical];
    if (event is KeyUpEvent) _presses.remove(physical);

    final SelectLatchSwallow? why;
    if (press == null) {
      why = SelectLatchSwallow.noDown;
    } else if (press.routeEpoch != _routeEpoch) {
      why = SelectLatchSwallow.route;
    } else if (!identical(press.focus, focus) ||
        press.focusEpoch != _focusEpoch) {
      why = SelectLatchSwallow.focus;
    } else {
      why = null;
    }
    if (why == null) return KeyEventResult.ignored;

    if (debugSwallowed.length >= 64) debugSwallowed.removeAt(0);
    debugSwallowed.add(why);
    // A repeat can arrive every 100 ms of a hold; one line for the release.
    if (event is KeyUpEvent) {
      mtvProbe('MTV-LATCH swallowed ${event.logicalKey.keyLabel} up '
          'why=${why.name} '
          'from=${describeFocusNode(press?.focus)} '
          'to=${describeFocusNode(focus)}');
    }
    return KeyEventResult.handled;
  }

  @visibleForTesting
  void debugReset() {
    uninstall();
    _focusEpoch = 0;
    _routeEpoch = 0;
    debugSwallowed.clear();
  }
}

/// Tells [SelectPressLatch] when a route arrives or leaves. On the app
/// router's navigator; a nested navigator's page change moves focus, which
/// the latch sees anyway.
class SelectPressLatchRouteObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      SelectPressLatch.instance.noteRouteChanged();

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      SelectPressLatch.instance.noteRouteChanged();

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      SelectPressLatch.instance.noteRouteChanged();

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) =>
      SelectPressLatch.instance.noteRouteChanged();
}
