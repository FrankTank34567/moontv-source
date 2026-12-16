// The key-message entry is deprecated against RawKeyEvent's removal but is
// still the only public way to stand in front of the focus tree and to reach
// it with a key event (GamepadKeySynthesizer uses it the same way).
// ignore_for_file: deprecated_member_use
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../ui/screens/livetv/guide/guide_scroll_accelerator.dart';
import '../platform_detection.dart';
import 'dpad_keys.dart';
import 'key_message_chain.dart';

/// Holding an arrow speeds up in every list on the television, exactly as it
/// does in the guide (the owner, 2026-10-17: "scroll in increasing speed throughout
/// the app, just like the guide", then: "Holding an arrow should universally
/// scroll lists progressively faster always").
///
/// ONE MECHANISM, mounted once above every route (`lib/app.dart`), and the
/// guide's own engine: [GuideScrollAccelerator], with its tier table
/// ([GuideScrollConstants]): one step on the press; after 350 ms held, a step
/// every 125 ms; after 1.5 s every 60 ms; after 2.5 s every 33 ms; left and
/// right after 2 s move four at a time.
///
/// UNIVERSAL BECAUSE EACH STEP IS A PRESS. The first step is the real press,
/// which reaches the screen exactly as it always did. Every later step is one
/// more press of the same arrow (a key-down and key-up on a key of its own,
/// [syntheticPhysicalFor]), sent through the same pipeline a real press takes:
/// the keyboard handlers, then the focus tree. So whatever a screen does with
/// an arrow (its own key handler, a virtual index like the Home rows, a
/// focus-traversal override, or the framework's directional focus) it does
/// again on every step, and a screen needs no code of its own to speed up.
/// The audit of every handler this reaches is
/// `.spec/HELD-ARROW-ACCELERATION-2026-10-17.md`.
///
/// PREDICTABLE, held by these rules:
///  * A hold starts only with focus in a list along the arrow's axis: a
///    scrollable that scrolls that way, or a [HeldArrowList] (a row that keeps
///    one focus node and moves an index, such as the Home shelves). Never in a
///    text field, never under [NoHeldArrowAcceleration] (the guide, which keeps
///    its own engine and readout, and the on-screen keyboard), and never on a
///    stop the d-pad skips (the Recording Manager's Move handle).
///  * The press may cross into the next thing on screen, as a press always
///    could. The steps after it never do: the hold belongs to the list the
///    press landed in; a [HeldArrowList] that says it is at its end gets no
///    more presses (so its edge callback never fires mid-hold), and a step that
///    takes focus out of the list is put back and ends the hold. After a
///    release the next press can cross.
///  * It ends at once on release (seen by the keyboard itself, so a screen
///    that swallows the key-up cannot leave it running), on any other key, and
///    after 60 s at most. The list then eases to rest under the focus with the
///    app's one focus glide ([FocusGlide]); nothing is queued.
///  * The system's own repeat of the held arrow is swallowed while a hold
///    runs, so the two can never double up (the guide's rule, spec §11 #3).
///  * A swipe on the Siri Remote's pad is a press and release per step, so it
///    behaves as it did; only a held click speeds up.
class HeldArrowNavigation extends StatefulWidget {
  final Widget child;

  /// Television only by default: a keyboard on a desktop or an iPad keeps
  /// its own repeat.
  final bool? enabled;

  @visibleForTesting
  final GuideScrollTimerFactory? timerFactory;

  @visibleForTesting
  final GuideScrollClock? clock;

  const HeldArrowNavigation({
    super.key,
    required this.child,
    this.enabled,
    this.timerFactory,
    this.clock,
  });

  /// The key each later step is pressed on: a private-use key per arrow,
  /// apart from the remote's own and the game pad's
  /// (`GamepadKeySynthesizer`), so the keyboard's record of the real held
  /// arrow is never disturbed.
  static PhysicalKeyboardKey syntheticPhysicalFor(LogicalKeyboardKey logical) {
    final offset = switch (logical) {
      LogicalKeyboardKey.arrowUp => 0,
      LogicalKeyboardKey.arrowDown => 1,
      LogicalKeyboardKey.arrowLeft => 2,
      _ => 3,
    };
    return PhysicalKeyboardKey(_syntheticBase + offset);
  }

  static const int _syntheticBase = 0x0FF00101;

  /// True while a hold's own step (a press after the first) is being
  /// delivered. A screen that drops a second press arriving too soon after
  /// the last (Home's vertical 140 ms guard) lets a step through: the step's
  /// pace is the hold's tier table, not a bouncing finger.
  static bool get isDispatchingStep => _stepsInFlight > 0;
  static int _stepsInFlight = 0;

  /// Whether [key] is one of this mechanism's own presses.
  static bool isSyntheticStep(PhysicalKeyboardKey key) =>
      key.usbHidUsage >= _syntheticBase && key.usbHidUsage < _syntheticBase + 4;

  @override
  State<HeldArrowNavigation> createState() => _HeldArrowNavigationState();
}

/// A list that moves focus by an index of its own rather than between focus
/// nodes (the Home shelves, `LockedFocusRow`). It tells a hold along [axis]
/// whether one more press in a direction would run off its end, so the hold
/// stops there instead of pressing into its edge callback.
class HeldArrowList extends StatelessWidget {
  final Axis axis;

  /// True when one more press in [direction] would leave this list.
  final bool Function(TraversalDirection direction) atEnd;
  final Widget child;

  const HeldArrowList({
    super.key,
    required this.axis,
    required this.atEnd,
    required this.child,
  });

  @override
  Widget build(BuildContext context) => child;
}

/// A region a held arrow never speeds up in: the guide (its own engine) and
/// the on-screen keyboard.
class NoHeldArrowAcceleration extends StatelessWidget {
  final Widget child;

  const NoHeldArrowAcceleration({super.key, required this.child});

  @override
  Widget build(BuildContext context) => child;
}

class _HeldArrowNavigationState extends State<HeldArrowNavigation> {
  late final GuideScrollAccelerator _accelerator = GuideScrollAccelerator(
    onStep: _onStep,
    onHoldEnded: _onHoldEnded,
    timerFactory: widget.timerFactory ?? _realTimer,
    clock: widget.clock ?? DateTime.now,
  );

  static Timer _realTimer(Duration d, void Function() cb) => Timer(d, cb);

  final Stopwatch _stamp = Stopwatch()..start();

  LogicalKeyboardKey? _heldKey;

  /// The list the hold belongs to: the element of a [HeldArrowList] or of a
  /// scrollable. Set at the first step after the press, from where the press
  /// left focus.
  Element? _origin;
  HeldArrowList? _originList;

  /// True while this sends its own press, so its own handler lets it by.
  bool _dispatching = false;

  bool get _enabled => widget.enabled ?? PlatformDetection.isTV;

  /// In front of the focus tree's own key entry ([KeyMessageChain]), to drop
  /// the system's repeat of a held arrow (a keyboard handler cannot: its
  /// answer does not stop the focus tree from getting the event).
  late final KeyMessageFilter _messageFilter = _filterMessage;

  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_onHardwareKey);
    KeyMessageChain.add(_messageFilter);
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_onHardwareKey);
    KeyMessageChain.remove(_messageFilter);
    _accelerator.dispose();
    super.dispose();
  }

  /// While a hold runs, the system's repeat of the held arrow reaches no
  /// screen: the hold's own presses are its steps (the guide's rule, spec
  /// §11 #3). Everything else goes on as it came.
  bool _filterMessage(KeyMessage message, KeyMessageHandler next) {
    final held = _heldKey;
    if (!_dispatching &&
        held != null &&
        _accelerator.isHolding &&
        message.events.isNotEmpty &&
        message.events.every(
            (e) => e is KeyRepeatEvent && e.logicalKey == held)) {
      return true;
    }
    return next(message);
  }

  static GuideScrollDirection? _directionOf(LogicalKeyboardKey key) {
    if (key.isUpKey) return GuideScrollDirection.up;
    if (key.isDownKey) return GuideScrollDirection.down;
    if (key.isLeftKey) return GuideScrollDirection.left;
    if (key.isRightKey) return GuideScrollDirection.right;
    return null;
  }

  static TraversalDirection _traversal(GuideScrollDirection d) => switch (d) {
        GuideScrollDirection.up => TraversalDirection.up,
        GuideScrollDirection.down => TraversalDirection.down,
        GuideScrollDirection.left => TraversalDirection.left,
        GuideScrollDirection.right => TraversalDirection.right,
      };

  /// Every key, before any screen: starts a hold on an arrow pressed in a
  /// list, swallows the system's repeat of the held arrow, ends the hold on
  /// its release or on any other key. Consumes nothing else.
  bool _onHardwareKey(KeyEvent event) {
    if (_dispatching || !_enabled) return false;
    final holding = _accelerator.isHolding;
    final held = _heldKey;
    // The system's repeat is dropped before the focus tree ([_filterMessage]).
    if (event is KeyRepeatEvent) return false;
    if (event is KeyUpEvent) {
      if (holding && event.logicalKey == held) {
        final direction = _accelerator.heldDirection;
        if (direction != null) _accelerator.keyUp(direction);
      }
      return false;
    }
    if (event is! KeyDownEvent) return false;
    if (holding) {
      if (event.logicalKey != held) _accelerator.cancel();
      return false;
    }
    final direction = _directionOf(event.logicalKey);
    if (direction == null) return false;
    if (!_mayHoldHere(direction)) return false;
    _heldKey = event.logicalKey;
    _origin = null;
    _originList = null;
    // The press itself is the screen's, untouched; the engine's first step
    // is that press (see [_onStep]).
    _accelerator.keyDown(direction);
    return false;
  }

  /// Whether focus is somewhere a hold along [direction] may run.
  bool _mayHoldHere(GuideScrollDirection direction) {
    if (!_focusAllows()) return false;
    final focus = FocusManager.instance.primaryFocus!;
    if (focus.skipTraversal) return false;
    return _listAround(focus.context! as Element, _axisOf(direction)) != null;
  }

  static Axis _axisOf(GuideScrollDirection d) =>
      d.isVertical ? Axis.vertical : Axis.horizontal;

  /// The nearest list along [axis] holding [element]: a [HeldArrowList] or a
  /// scrollable, whichever is nearer.
  static (Element, HeldArrowList?)? _listAround(Element element, Axis axis) {
    (Element, HeldArrowList?)? found;
    void check(Element e) {
      final w = e.widget;
      if (w is HeldArrowList && w.axis == axis) {
        found = (e, w);
      } else if (e is StatefulElement &&
          e.state is ScrollableState &&
          (e.state as ScrollableState).position.axis == axis) {
        found = (e, null);
      }
    }

    check(element);
    if (found != null) return found;
    element.visitAncestorElements((e) {
      check(e);
      return found == null;
    });
    return found;
  }

  static bool _inside(Element element, Element origin) {
    if (identical(element, origin)) return true;
    var inside = false;
    element.visitAncestorElements((e) {
      if (identical(e, origin)) inside = true;
      return !inside;
    });
    return inside;
  }

  /// Never in a text field, the guide or the on-screen keyboard.
  bool _focusAllows() {
    final focus = FocusManager.instance.primaryFocus;
    final context = focus?.context;
    if (focus == null || context == null || !context.mounted) return false;
    if (context.widget is EditableText ||
        context.findAncestorStateOfType<EditableTextState>() != null) {
      return false;
    }
    if (context.findAncestorWidgetOfExactType<NoHeldArrowAcceleration>() !=
        null) {
      return false;
    }
    return true;
  }

  /// One step of the hold: [GuideScrollStep.units] presses of the held arrow.
  bool _onStep(GuideScrollStep step) {
    // Tier 0 is the real press, which the screen is handling right now.
    if (step.tier == 0) return true;
    final held = _heldKey;
    if (held == null) return false;
    // A key-up that never reached anyone: the keyboard says it is up.
    if (!HardwareKeyboard.instance.logicalKeysPressed.contains(held)) {
      return false;
    }
    if (!_focusAllows()) return false;
    final direction = _traversal(step.direction);
    var origin = _origin;
    if (origin == null || !origin.mounted) {
      // The first step after the press: the hold belongs to the list the
      // press left focus in.
      final element =
          FocusManager.instance.primaryFocus!.context! as Element;
      final list = _listAround(element, _axisOf(step.direction));
      if (list == null) return false;
      _origin = origin = list.$1;
      _originList = list.$2;
    }
    for (var i = 0; i < step.units; i++) {
      final list = _originList;
      if (list != null && list.atEnd(direction)) return false;
      final before = FocusManager.instance.primaryFocus;
      if (before == null) return false;
      _press(held);
      FocusManager.instance.applyFocusChangesIfNeeded();
      final after = FocusManager.instance.primaryFocus;
      final afterContext = after?.context;
      if (after == null ||
          afterContext == null ||
          !_inside(afterContext as Element, origin)) {
        // Out of the list the hold belongs to: put focus back, stop here.
        if (before.context != null && before.canRequestFocus) {
          before.requestFocus();
          FocusManager.instance.applyFocusChangesIfNeeded();
        }
        return false;
      }
      // Nothing moved and no list of its own to ask: the end of the list.
      if (list == null && identical(after, before)) return false;
    }
    return true;
  }

  /// One press of [logical], the way a real one travels: the keyboard
  /// handlers first, the focus tree only if none of them took it.
  void _press(LogicalKeyboardKey logical) {
    final physical = HeldArrowNavigation.syntheticPhysicalFor(logical);
    _dispatching = true;
    HeldArrowNavigation._stepsInFlight++;
    try {
      for (final event in <KeyEvent>[
        KeyDownEvent(
          physicalKey: physical,
          logicalKey: logical,
          timeStamp: _stamp.elapsed,
        ),
        KeyUpEvent(
          physicalKey: physical,
          logicalKey: logical,
          timeStamp: _stamp.elapsed,
        ),
      ]) {
        if (HardwareKeyboard.instance.handleKeyEvent(event)) continue;
        // The one public way into the focus tree for a key event (as
        // GamepadKeySynthesizer does): the whole chain, which this filter's
        // own step passes through ([_dispatching]).
        ServicesBinding.instance.keyEventManager.keyMessageHandler?.call(
          KeyMessage([event], null),
        );
      }
    } finally {
      _dispatching = false;
      HeldArrowNavigation._stepsInFlight--;
    }
  }

  void _onHoldEnded(int tierReached, GuideScrollStopReason reason) {
    _heldKey = null;
    _origin = null;
    _originList = null;
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
