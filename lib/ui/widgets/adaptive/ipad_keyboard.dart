import 'package:flutter/services.dart';

import '../../../util/platform_detection.dart';

/// iPad hardware keyboard shortcuts that are the app's, not a screen's.
///
/// `.spec/the design notes` section 4.6. The player's
/// own keys (Space plays and pauses, Left and Right skip 10 s) already live in
/// the players' key handlers, which an iPad keyboard reaches the same way a
/// Mac's does; what was missing is Command-F for Search. iPhone and iPad only:
/// a Mac build keeps whatever Command-F does there.
abstract final class IpadKeyboard {
  /// Command-F, the iPadOS and macOS convention for Find.
  static bool isSearchShortcut(
    KeyEvent event,
    Set<LogicalKeyboardKey> pressed,
  ) {
    if (!PlatformDetection.isIOS) return false;
    if (event is! KeyDownEvent) return false;
    if (event.logicalKey != LogicalKeyboardKey.keyF) return false;
    final command = pressed.contains(LogicalKeyboardKey.metaLeft) ||
        pressed.contains(LogicalKeyboardKey.metaRight);
    final others = pressed.contains(LogicalKeyboardKey.shiftLeft) ||
        pressed.contains(LogicalKeyboardKey.shiftRight) ||
        pressed.contains(LogicalKeyboardKey.altLeft) ||
        pressed.contains(LogicalKeyboardKey.altRight) ||
        pressed.contains(LogicalKeyboardKey.controlLeft) ||
        pressed.contains(LogicalKeyboardKey.controlRight);
    return command && !others;
  }
}
