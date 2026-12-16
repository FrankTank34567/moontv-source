/// The remote over clean video in big and small, for the small picture
/// (the owner, 2026-09-28, after the first two-pictures test on the A12: "how do I
/// interact with it? I should be able to highlight it, select it to swap, or
/// press and hold to bring up a menu").
///
/// With the small picture up and nothing on screen over the video:
///
///  * Up picks the small picture out: its edge in the viewer's focus colour,
///    4 px, the same edge side by side uses. VoiceOver: "Small picture: N.1
///    WBBB, highlighted. Select swaps. Hold for options."
///  * A second Up lets go and opens the top menu, as Up always has.
///  * Down lets go. Back lets go (the host's Back asks [back] first).
///  * Left or Right lets go and does nothing else: no skip. The press is the
///    viewer's hand on a picture they are not pointing at, so a skip of the
///    big picture would be a surprise, and a press must never be silent, so
///    the edge going away is the answer. The rest of that press (its repeats
///    and its release) is swallowed so a held arrow cannot start a scan.
///    With nothing picked out, Left and Right keep their skips (the owner,
///    2026-09-13).
///  * Select makes it the big one, with the sound, and the other stays (the
///    drawer's Swap; the owner 2026-11-22, the one rule of every multi-picture
///    mode). Where the big picture cannot go small (a film, a recording)
///    Select opens the menu instead.
///  * Holding Select opens the small picture's menu, which has Full screen
///    and Close the small picture.
///
/// SIDE BY SIDE (also here since 2026-11-22): Select on the highlighted
/// picture makes it the big one, with the sound (big and small again), and
/// holding Select opens that picture's menu, the big picture's included.
/// Left and Right are the controller's ([TwoPicturesController.handleCleanKey]).
///
/// Moving (the menu's "Move"): Up, Down, Left and Right take the picture to
/// the corner that way (the edge click where there is none), and Select or
/// Back puts it down, still picked out.
///
/// Every other press lets go and is left to the host. SILENT throughout:
/// picking out and moving are where the highlight is, not a change of
/// state (the owner's 2026-09-14 select-tone allow-list); the picture moving is
/// the feedback. The one sound is the refusal click at a corner with nowhere
/// to go.
library;

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../../../playback/two_pictures/two_pictures_controller.dart';
import '../../../../util/focus/dpad_keys.dart';
import '../../../../util/focus/key_event_utils.dart';
import 'two_pictures_layer.dart';

class SmallPictureRemote {
  SmallPictureRemote({
    required this.controller,
    required this.openMenu,
    required this.refused,
    required this.announce,
    this.openSideBySideMenu,
  });

  final TwoPicturesController controller;

  /// Side by side, a hold: the menu of the highlighted picture.
  final void Function(PictureSlot slot)? openSideBySideMenu;

  /// Opens the small picture's press-and-hold menu.
  final VoidCallback openMenu;

  /// The edge click: heard, and nothing can happen.
  final VoidCallback refused;

  /// One line for VoiceOver.
  final void Function(String line) announce;

  final LongPressSelectKeyHandler _select = LongPressSelectKeyHandler();

  /// A key whose press this took: its repeats and its release are this
  /// press's too.
  LogicalKeyboardKey? _ownedUntilRelease;

  void dispose() => _select.dispose();

  /// Over clean video in big and small. True when the press was taken.
  bool handleKey(KeyEvent event) {
    final c = controller;
    final key = event.logicalKey;
    final owned = _ownedUntilRelease;
    if (owned != null && key == owned && event is! KeyDownEvent) {
      if (event is KeyUpEvent) _ownedUntilRelease = null;
      return true;
    }
    if (c.isUp &&
        c.layout == TwoPicturesLayout.sideBySide &&
        !c.isCovered &&
        (key.isSelectKey || key.isContextMenuKey)) {
      final result = _select.handleKeyEvent(
        event,
        onTap: () => unawaited(c.makeHighlightedBig()),
        onLongPress: () => openSideBySideMenu?.call(c.highlight),
      );
      return result != KeyEventResult.ignored;
    }

    if (!c.canHighlightSmall) return false;

    if (c.movingSmall) return _moveKey(event);

    if (!c.smallHighlighted) {
      if (key.isUpKey && event is KeyDownEvent) {
        if (!c.highlightSmall()) return false;
        announce(TwoPicturesLabels.highlightedHint(
          c.smallChannel?.label ?? '',
          canSwap: c.canSwap,
        ));
        _own(key);
        return true;
      }
      return false;
    }

    // Picked out.
    if (key.isSelectKey || key.isContextMenuKey) {
      c.noteRemoteActivity();
      final result = _select.handleKeyEvent(
        event,
        onTap: _tap,
        onLongPress: _hold,
      );
      return result != KeyEventResult.ignored;
    }
    if (event is! KeyDownEvent) return false;
    if (key.isUpKey) {
      // The second Up: let go, and the host opens the top menu as always.
      c.clearSmallHighlight(reason: 'up');
      return false;
    }
    if (key.isDownKey || key.isLeftKey || key.isRightKey) {
      c.clearSmallHighlight(reason: key.isDownKey ? 'down' : 'arrow');
      _own(key);
      return true;
    }
    // Anything else (Play/Pause is the host's before this is asked): let go,
    // and the host does what that press always did.
    c.clearSmallHighlight(reason: 'other-key');
    return false;
  }

  /// Back while the small picture is picked out or moving: put it down, or
  /// let go. True when Back was taken (the host then does nothing else).
  bool back() {
    final c = controller;
    if (c.movingSmall) {
      c.endMove();
      announce(TwoPicturesLabels.movedTo(c.corner));
      return true;
    }
    if (c.smallHighlighted) {
      c.clearSmallHighlight(reason: 'back');
      return true;
    }
    return false;
  }

  bool _moveKey(KeyEvent event) {
    final c = controller;
    final key = event.logicalKey;
    if (key.isSelectKey) {
      if (event is KeyDownEvent) {
        c.endMove();
        announce(TwoPicturesLabels.movedTo(c.corner));
        _own(key);
      }
      return true;
    }
    if (key.isDirectional) {
      if (event is KeyDownEvent) {
        final direction = key.isUpKey
            ? AxisDirection.up
            : key.isDownKey
                ? AxisDirection.down
                : key.isLeftKey
                    ? AxisDirection.left
                    : AxisDirection.right;
        if (c.moveSmallToward(direction)) {
          announce(TwoPicturesLabels.movedTo(c.corner));
        } else {
          refused();
        }
        _own(key);
      }
      return true;
    }
    if (event is KeyDownEvent) {
      // Put it down where it is, and let the host have the press.
      c.endMove();
      c.clearSmallHighlight(reason: 'other-key');
    }
    return false;
  }

  void _tap() {
    final c = controller;
    if (!c.smallHighlighted) return;
    if (c.canSwap) {
      c.clearSmallHighlight(reason: 'swap');
      unawaited(c.swap());
      return;
    }
    openMenu();
  }

  void _hold() {
    if (!controller.smallHighlighted) return;
    openMenu();
  }

  void _own(LogicalKeyboardKey key) => _ownedUntilRelease = key;
}
