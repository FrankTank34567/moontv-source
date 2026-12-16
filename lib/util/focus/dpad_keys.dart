import 'package:flutter/services.dart';

extension KeyEventActionable on KeyEvent {
  bool get isActionable => this is KeyDownEvent || this is KeyRepeatEvent;
}

bool isActivateKey(KeyEvent event) =>
    event is KeyDownEvent && selectKeySet.contains(event.logicalKey);

/// Every key that activates the focused thing. Public so `RemoteButtonMap`
/// can state the remote mapping without a second copy of the sets.
final Set<LogicalKeyboardKey> selectKeySet = <LogicalKeyboardKey>{
  LogicalKeyboardKey.select,
  LogicalKeyboardKey.enter,
  LogicalKeyboardKey.numpadEnter,
  LogicalKeyboardKey.gameButtonA,
  LogicalKeyboardKey.accept,
  LogicalKeyboardKey.space,
};

/// Every key that means "go back one step".
final Set<LogicalKeyboardKey> backKeySet = <LogicalKeyboardKey>{
  LogicalKeyboardKey.escape,
  LogicalKeyboardKey.goBack,
  LogicalKeyboardKey.browserBack,
  LogicalKeyboardKey.gameButtonB,
  LogicalKeyboardKey.backspace,
};

/// Every key that opens a context menu for the focused thing.
final Set<LogicalKeyboardKey> contextMenuKeySet = <LogicalKeyboardKey>{
  LogicalKeyboardKey.contextMenu,
  LogicalKeyboardKey.gameButtonX,
};

extension DpadKeyExtension on LogicalKeyboardKey {
  bool get isUpKey => this == LogicalKeyboardKey.arrowUp;
  bool get isDownKey => this == LogicalKeyboardKey.arrowDown;
  bool get isLeftKey => this == LogicalKeyboardKey.arrowLeft;
  bool get isRightKey => this == LogicalKeyboardKey.arrowRight;
  bool get isSelectKey => selectKeySet.contains(this);
  bool get isBackKey => backKeySet.contains(this);
  bool get isContextMenuKey => contextMenuKeySet.contains(this);
  bool get isDirectional => isUpKey || isDownKey || isLeftKey || isRightKey;
}
