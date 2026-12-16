/// The remote over the multi-picture grid (design 8), asked by the host's
/// root key handler over clean video before anything else of its own:
///
///  * The arrows move the highlight, wrapping nowhere. In 1 + 2 and 1 + 3,
///    Right from the big picture goes to the top small one. The sound follows
///    after the highlight rests three seconds (the controller's dwell).
///  * Up from the top row lets go: the host opens its top menu, as Up
///    always has. Down from the bottom row opens the control row. Left or
///    Right at an edge is the edge click.
///  * Select: that picture becomes the big one, with the sound, and the
///    others stay (the owner 2026-11-22, the one rule of every multi-picture mode;
///    [GridController.selectPicture]). Where it cannot (a card, a picture
///    still starting) Select opens its menu. The add tile: the guide, to
///    pick. Holding Select: the picture's menu, which has Full screen and
///    Close this picture.
///  * With the highlight's edge faded (a minute with no press, for the OLED),
///    the first press only shows it again.
///  * The control row: Left and Right move along it, Select chooses, Up or
///    Back closes it.
///
/// Back is the host's (it opens the guide over the grid; the owner's rule, it
/// never closes a picture), except that it closes the control row first.
/// Key-ups and repeats of a press taken here are swallowed too, so a held
/// arrow never starts a scan behind the viewer's back.
library;

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../../../playback/grid/grid_controller.dart';
import '../../../../playback/grid/grid_policy.dart';
import '../../../../util/focus/dpad_keys.dart';
import '../../../../util/focus/key_event_utils.dart';

class GridRemote {
  GridRemote({
    required this.controller,
    required this.openMenu,
    required this.refused,
    required this.announce,
  });

  final GridController controller;

  /// Opens the press-and-hold menu for a tile.
  final void Function(int tile) openMenu;

  /// The edge click.
  final VoidCallback refused;

  /// One line for VoiceOver.
  final void Function(String line) announce;

  final LongPressSelectKeyHandler _select = LongPressSelectKeyHandler();
  LogicalKeyboardKey? _ownedUntilRelease;

  void dispose() => _select.dispose();

  bool handleKey(KeyEvent event) {
    final c = controller;
    final key = event.logicalKey;
    final owned = _ownedUntilRelease;
    if (owned != null && key == owned && event is! KeyDownEvent) {
      if (event is KeyUpEvent) _ownedUntilRelease = null;
      return true;
    }
    if (!c.isUp || c.isCovered) return false;

    if (c.controlRowOpen) return _rowKey(event);

    if (key.isSelectKey || key.isContextMenuKey) {
      if (event is KeyDownEvent && c.noteRemoteActivity()) {
        // The edge was hidden: this press shows which picture it is on.
        _own(key);
        return true;
      }
      final result = _select.handleKeyEvent(
        event,
        onTap: _tap,
        onLongPress: _hold,
      );
      return result != KeyEventResult.ignored;
    }

    if (!key.isDirectional) return false;
    if (event is! KeyDownEvent) return true;
    if (c.noteRemoteActivity()) {
      _own(key);
      return true;
    }
    final direction = key.isUpKey
        ? AxisDirection.up
        : key.isDownKey
            ? AxisDirection.down
            : key.isLeftKey
                ? AxisDirection.left
                : AxisDirection.right;
    final moved = c.moveHighlight(direction);
    if (moved != null) {
      announce(_spoken(moved));
      _own(key);
      return true;
    }
    switch (direction) {
      case AxisDirection.up:
        // The host's top menu, as always.
        return false;
      case AxisDirection.down:
        c.openControlRow();
        final controls = c.controls;
        if (controls.isNotEmpty) announce(controls.first.label);
        _own(key);
        return true;
      case AxisDirection.left:
      case AxisDirection.right:
        refused();
        _own(key);
        return true;
    }
  }

  /// Back: closes the control row. False otherwise (the host opens the
  /// guide).
  bool back() {
    if (!controller.controlRowOpen) return false;
    controller.closeControlRow();
    return true;
  }

  bool _rowKey(KeyEvent event) {
    final c = controller;
    final key = event.logicalKey;
    c.noteRemoteActivity();
    if (key.isSelectKey) {
      if (event is KeyDownEvent) {
        unawaited(c.selectControl());
        _own(key);
      }
      return true;
    }
    if (!key.isDirectional) {
      if (event is KeyDownEvent) c.closeControlRow();
      return false;
    }
    if (event is KeyDownEvent) {
      if (key.isUpKey) {
        c.closeControlRow();
      } else if (key.isLeftKey || key.isRightKey) {
        if (c.moveControl(key.isRightKey ? 1 : -1)) {
          announce(c.controls[c.controlIndex].label);
        } else {
          refused();
        }
      } else {
        refused();
      }
      _own(key);
    }
    return true;
  }

  String _spoken(int tile) {
    final c = controller;
    if (tile == c.addTileIndex) return GridWords.addTileSpoken;
    return GridWords.spoken(
      // Read in the order on screen ("Make this the big picture" swaps).
      position: c.squareOf(tile) + 1,
      count: c.pictureCount,
      channel: c.channelAt(tile)?.label ?? '',
      programme: c.programmeAt(tile)?.title,
      heard: c.isHeard(tile),
      card: c.slotAt(tile)?.isCard ?? false,
    );
  }

  void _tap() {
    final c = controller;
    final tile = c.highlight;
    if (tile == c.addTileIndex) {
      c.beginAddPick();
      return;
    }
    unawaited(() async {
      if (!await c.selectPicture(tile)) openMenu(tile);
    }());
  }

  void _hold() {
    final c = controller;
    final tile = c.highlight;
    if (tile == c.addTileIndex) {
      c.beginAddPick();
      return;
    }
    openMenu(tile);
  }

  void _own(LogicalKeyboardKey key) => _ownedUntilRelease = key;
}
