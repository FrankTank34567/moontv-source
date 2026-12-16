import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../focus/focus_lift.dart';

/// Keeps the media bar's focus node attached while the bar shows a
/// placeholder (loading spinner or error panel). The home screen still
/// treats those states as part of the bar, so focus handoffs from the rows
/// and toolbar target this node. Without it attached they would silently
/// fail and strand focus below the navbar. Arrow keys route back out through
/// the navigate callbacks and select triggers [onSelect], which lets the
/// error state retry.
class MediaBarStatusFocus extends StatelessWidget {
  final FocusNode? focusNode;
  final bool skipTraversal;
  final VoidCallback? onNavigateUp;
  final Future<void> Function()? onNavigateDown;
  final VoidCallback? onNavigateLeft;
  final VoidCallback? onSelect;
  final Widget child;

  /// How far the placeholder may grow past its edge on each side when it
  /// lifts: the side margin the status card keeps inside the bar.
  static const double statusLiftRoom = 16;

  const MediaBarStatusFocus({
    super.key,
    required this.child,
    this.focusNode,
    this.skipTraversal = false,
    this.onNavigateUp,
    this.onNavigateDown,
    this.onNavigateLeft,
    this.onSelect,
  });

  KeyEventResult _onKeyEvent(KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (onSelect != null &&
        (key == LogicalKeyboardKey.select || key == LogicalKeyboardKey.enter)) {
      onSelect!();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowUp) {
      onNavigateUp?.call();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowDown) {
      unawaited(onNavigateDown?.call());
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowLeft) {
      onNavigateLeft?.call();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowRight) {
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: focusNode,
      skipTraversal: skipTraversal,
      onKeyEvent: (node, event) => _onKeyEvent(event),
      child: Builder(
        builder: (context) {
          final focused = Focus.of(context).hasFocus;
          // Lift and light, with the ring only when FocusTheme.showOutline
          // wants one and then in the viewer's Focus Border Color. It was a
          // ring in the theme's accent, a fixed 180 ms and a shadow, with no
          // light. The placeholder is as wide as the bar, so it lifts only as
          // far as the card's own side margin.
          return FocusLift(
            focused: focused,
            radius: 16,
            maxGrowth: statusLiftRoom,
            child: child,
          );
        },
      ),
    );
  }
}
