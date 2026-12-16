// One Back press, one step: the app-wide rule for Back after a surface closes.
//
// THE RULE. A Back press that closed a menu, sheet, dialog, overlay or popover
// does nothing else. Not its other half, not its repeats, not its release.
//
// WHY. the owner, 2026-10-24: "Many of the press and hold menus introduce focus bugs
// where the menu pops up and the cursor isn't on it and back won't make it go
// away." One Menu press on the Siri Remote reaches Dart twice: the fluttertv
// engine sends popRoute on the navigation channel and then the escape key down,
// in that order and in the same turn, and the escape key up at the release
// (test/app/back_closes_menu_first_test.dart; `.spec/REMOTE-BUTTON-MAP.md`).
// Sometimes it is popRoute alone (live TV on the owner's Apple TV, 2026-09-25), and a
// keyboard sends the key alone.
//
// Each half went down lib/app.dart's Back chain on its own. A popRoute that
// closed a dialog left the escape half to find the screen behind: on a pushed
// screen it popped the screen, on Home it moved the ring to the main-menu pill
// (HomeBackToMenu), over a player it reached the player's own Back (the
// player's BackPressEcho only covers a popRoute that reached the PLAYER). A
// sheet closed by popRoute under Reduce Motion is gone before the key half
// arrives, so the key half went on to the screen too. And the release of the
// press went to whatever the ring landed on.
//
// HOW. [noteClosed] is called by whichever layer closed something, with the
// half that did it. Then:
//  * a popRoute that follows a key-half close within [window] is swallowed
//    ([swallowPopRoute], called first thing in `didPopRoute`);
//  * a Back key down that follows a popRoute-half close within [window] is
//    swallowed, and so are that key's repeats and its release;
//  * the repeats and release of a key whose down closed something are
//    swallowed.
// A note is spent by the echo it swallows, so a second, real press is a press.
//
// The key is swallowed twice over, because Flutter delivers it twice: to the
// HardwareKeyboard handlers (lib/app.dart's `_onHardwareKeyEvent` asks
// [shouldSwallowKey] first) and then to the focus tree, which a handler in
// front of it ([FocusManager.addEarlyKeyEventHandler], installed by [install])
// stops. Both ask about the same KeyEvent object and get the same answer.
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../mtv_probe.dart';
import 'dpad_keys.dart';

/// Which half of a Back press closed a surface.
enum BackHalf {
  /// `didPopRoute`: the navigation channel's half (the engine's first).
  popRoute,

  /// The escape (or goBack, gameButtonB...) key down.
  key,
}

class _Close {
  _Close(this.half, this.at);
  final BackHalf half;
  final DateTime at;
}

/// The one Back latch. See the file comment.
class BackPressLatch {
  BackPressLatch._();

  static final BackPressLatch instance = BackPressLatch._();

  /// How long after one half closed something the other half is taken to be
  /// the same press. The engine sends both in one turn; the player's rule for
  /// the same thing uses the same length (lib/input/back_press_echo.dart).
  static const Duration window = Duration(milliseconds: 600);

  /// The clock the window is measured on (tests replace it).
  static DateTime Function() clock = DateTime.now;

  _Close? _pending;

  /// Physical keys whose down closed something (or was the echo of a close):
  /// their repeats and release are swallowed.
  final Set<PhysicalKeyboardKey> _closingKeys = <PhysicalKeyboardKey>{};

  /// The last key event decided, and the answer: the HardwareKeyboard
  /// handler and the focus tree's early handler see the same object.
  KeyEvent? _lastEvent;
  bool _lastAnswer = false;

  FocusManager? _manager;

  /// What was swallowed, newest last, for the tests. Capped.
  @visibleForTesting
  final List<String> debugSwallowed = <String>[];

  /// Puts the latch in front of [manager]'s focus tree (the app's own when
  /// null). Idempotent.
  void install([FocusManager? manager]) {
    // A fresh start: nothing noted before the app's Back chain stood up
    // belongs to a press it will see.
    _pending = null;
    _closingKeys.clear();
    _lastEvent = null;
    final target = manager ?? FocusManager.instance;
    if (identical(_manager, target)) return;
    uninstall();
    _manager = target;
    target.addEarlyKeyEventHandler(_onEarlyKey);
  }

  void uninstall() {
    _manager?.removeEarlyKeyEventHandler(_onEarlyKey);
    _manager = null;
  }

  bool get isInstalled => _manager != null;

  /// A surface closed on Back. [key] is the key event whose down did it, for
  /// a key-half close: its repeats and release are then swallowed, and so is
  /// the down itself on its way to the focus tree, unless [treeClosesIt] (a
  /// popup holding focus closes itself from the focus tree, so the down has
  /// to reach it).
  void noteClosed(BackHalf half, {KeyEvent? key, bool treeClosesIt = false}) {
    _pending = _Close(half, clock());
    if (key is KeyDownEvent) {
      _closingKeys.add(key.physicalKey);
      _lastEvent = key;
      _lastAnswer = !treeClosesIt;
    }
  }

  bool _fresh(_Close? close) =>
      close != null && clock().difference(close.at) < window;

  /// Called first thing for a popRoute: true when it is the other half of a
  /// key press that already closed something. Spends the note.
  bool swallowPopRoute() {
    final pending = _pending;
    if (pending == null || pending.half != BackHalf.key) return false;
    _pending = null;
    if (!_fresh(pending)) return false;
    _record('popRoute after a key close');
    return true;
  }

  /// Whether [event] belongs to a Back press that already closed something.
  /// Asked by lib/app.dart's hardware handler and by the focus tree's early
  /// handler, about the same object; the answer is decided once.
  bool shouldSwallowKey(KeyEvent event) {
    if (identical(event, _lastEvent)) return _lastAnswer;
    final answer = _decide(event);
    _lastEvent = event;
    _lastAnswer = answer;
    return answer;
  }

  bool _decide(KeyEvent event) {
    if (!event.logicalKey.isBackKey) return false;
    final physical = event.physicalKey;
    if (event is KeyDownEvent) {
      // A new press of the same key ends whatever the last one was.
      _closingKeys.remove(physical);
      final pending = _pending;
      if (pending != null && pending.half == BackHalf.popRoute) {
        _pending = null;
        if (_fresh(pending)) {
          _closingKeys.add(physical);
          _record('${event.logicalKey.keyLabel} down after a popRoute close');
          return true;
        }
      }
      return false;
    }
    if (_closingKeys.contains(physical)) {
      if (event is KeyUpEvent) {
        _closingKeys.remove(physical);
        _record('${event.logicalKey.keyLabel} up of a closing press');
      }
      return true;
    }
    return false;
  }

  KeyEventResult _onEarlyKey(KeyEvent event) {
    try {
      return shouldSwallowKey(event)
          ? KeyEventResult.handled
          : KeyEventResult.ignored;
    } catch (e) {
      // Inside the focus manager's dispatch nothing may cost a press.
      mtvProbe('MTV-BACKLATCH could not decide: $e; the key goes through');
      return KeyEventResult.ignored;
    }
  }

  void _record(String what) {
    if (debugSwallowed.length >= 64) debugSwallowed.removeAt(0);
    debugSwallowed.add(what);
    mtvProbe('MTV-BACKLATCH swallowed $what');
  }

  @visibleForTesting
  void debugReset() {
    uninstall();
    _pending = null;
    _closingKeys.clear();
    _lastEvent = null;
    _lastAnswer = false;
    debugSwallowed.clear();
    clock = DateTime.now;
  }
}
