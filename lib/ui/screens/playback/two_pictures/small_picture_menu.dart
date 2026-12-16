/// The small picture's press-and-hold menu (the owner, 2026-09-28: "press and hold
/// to bring up a menu that lets me move it/close it/what else?").
///
/// Drawn the way the guide's press-and-hold list is drawn over the picture
/// (`ProgramActionList`: the over-video glass pane, large rows, one clearly
/// lifted, the first one ready), and opened the same way
/// (`OverlaySheetController.show`, so Back closes it and the opening makes
/// the app's menu-opening tone once, rule 1 of lib/ui/sound/app_sounds.dart).
///
/// ROWS, in order, and why:
///  1. **Make this the big picture** (was "Swap"; the grid's words, the owner
///     2026-11-22: Select does it in every multi-picture mode): what Select on
///     the picture already does, first so the menu never hides the obvious
///     thing. Not on a film or a recording (a film cannot go in the small
///     picture). Then **Full screen**: this picture alone, the other closed.
///  2. **Hear this one** / **Hear the big picture**: the sound moves; the
///     engine has always had a volume for the small picture (side by side
///     uses it), so this is a choice, not new machinery.
///  3. **Change channel**: the drawer's "pick the small picture" guide.
///  4. **Move**: picks it up; Up, Down, Left and Right take it to a corner.
///  5. **Make it bigger** / **Make it smaller**: 30 or 40 percent of the
///     screen wide. Only the drawn size: the stream is the same.
///  6. **Side by side**.
///  7. **Picture in Picture**, only where tvOS says the window is possible.
///  8. **Close the small picture**, last and in the warning colour.
///
/// CHOOSING A ROW IS SILENT, as the drawer's picture row is: the picture
/// moving is the feedback, and none of these is on the select-tone
/// allow-list (play/pause, record, delete, keep; the owner, 2026-09-14). Back
/// makes the falling tone (the sheet's own).
///
/// The menu belongs to the picked-out small picture: it closes by itself
/// when the highlight goes (the small picture closed, the memory watch, a
/// failure, a panel or the guide over the host, a CALM! break), and when
/// something else takes the focus ring (a skip card appearing), so a Select
/// meant for that card is never taken here.
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../playback/two_pictures/two_pictures_controller.dart';
import '../../../../util/focus/dpad_keys.dart';
import '../../../../util/focus/key_event_utils.dart';
import '../../../../util/platform_detection.dart';
import '../../../widgets/adaptive/adaptive_glass.dart';
import '../../../widgets/adaptive/tv_dialog_width.dart';
import '../../../widgets/focus/focus_lift.dart';
import '../../../widgets/overlay_sheet.dart';
import '../../livetv/overlay/live_overlay_constants.dart';
import '../../../../util/focus/named_focus_node.dart';

/// One row of the small picture's menu.
@immutable
class SmallPictureMenuItem {
  const SmallPictureMenuItem({
    required this.id,
    required this.label,
    required this.onSelect,
    this.destructive = false,
  });

  /// Stable, for tests and the log.
  final String id;
  final String label;
  final VoidCallback onSelect;
  final bool destructive;

  @override
  String toString() => 'SmallPictureMenuItem($id)';
}

// TODO(l10n): plain English until AppLocalizations is regenerated in a
// change of its own, like the rest of Two pictures.
abstract final class SmallPictureMenuWords {
  static const String subtitle = 'Small picture';
  static const String swap = 'Make this the big picture';
  static const String fullScreen = 'Full screen';
  static const String bigSubtitle = 'Big picture';
  static const String closeThis = 'Close this picture';
  static const String hearThis = 'Hear this one';
  static const String hearBig = 'Hear the big picture';
  static const String changeChannel = 'Change channel';
  static const String move = 'Move';
  static const String bigger = 'Make it bigger';
  static const String smaller = 'Make it smaller';
  static const String sideBySide = 'Side by side';
  static const String pictureInPicture = 'Picture in Picture';
  static const String close = 'Close the small picture';
}

/// The rows for the small picture as it is now.
List<SmallPictureMenuItem> smallPictureMenuItems({
  required bool canSwap,
  required bool soundOnSmall,
  required SmallPictureSize size,
  required bool pictureInPicturePossible,
  required VoidCallback onSwap,
  required VoidCallback onToggleSound,
  required VoidCallback onChangeChannel,
  required VoidCallback onMove,
  required VoidCallback onToggleSize,
  required VoidCallback onSideBySide,
  required VoidCallback onPictureInPicture,
  required VoidCallback onClose,
  VoidCallback? onFullScreen,
}) =>
    [
      if (canSwap)
        SmallPictureMenuItem(
            id: 'swap', label: SmallPictureMenuWords.swap, onSelect: onSwap),
      if (canSwap && onFullScreen != null)
        SmallPictureMenuItem(
          id: 'full',
          label: SmallPictureMenuWords.fullScreen,
          onSelect: onFullScreen,
        ),
      SmallPictureMenuItem(
        id: 'sound',
        label: soundOnSmall
            ? SmallPictureMenuWords.hearBig
            : SmallPictureMenuWords.hearThis,
        onSelect: onToggleSound,
      ),
      SmallPictureMenuItem(
        id: 'channel',
        label: SmallPictureMenuWords.changeChannel,
        onSelect: onChangeChannel,
      ),
      SmallPictureMenuItem(
          id: 'move', label: SmallPictureMenuWords.move, onSelect: onMove),
      SmallPictureMenuItem(
        id: 'size',
        label: size == SmallPictureSize.small
            ? SmallPictureMenuWords.bigger
            : SmallPictureMenuWords.smaller,
        onSelect: onToggleSize,
      ),
      SmallPictureMenuItem(
        id: 'layout',
        label: SmallPictureMenuWords.sideBySide,
        onSelect: onSideBySide,
      ),
      if (pictureInPicturePossible)
        SmallPictureMenuItem(
          id: 'pip',
          label: SmallPictureMenuWords.pictureInPicture,
          onSelect: onPictureInPicture,
        ),
      SmallPictureMenuItem(
        id: 'close',
        label: SmallPictureMenuWords.close,
        onSelect: onClose,
        destructive: true,
      ),
    ];

/// The rows for the BIG picture, side by side, where a hold on it is its menu
/// as a hold on any picture is (the owner, 2026-11-22): Full screen (the small one
/// closes) and, where the small one can be the big one, Close this picture
/// (the small one takes its place, alone).
List<SmallPictureMenuItem> bigPictureMenuItems({
  required bool canSwap,
  required VoidCallback onFullScreen,
  required VoidCallback onClose,
}) =>
    [
      SmallPictureMenuItem(
        id: 'full',
        label: SmallPictureMenuWords.fullScreen,
        onSelect: onFullScreen,
      ),
      if (canSwap)
        SmallPictureMenuItem(
          id: 'close',
          label: SmallPictureMenuWords.closeThis,
          onSelect: onClose,
          destructive: true,
        ),
    ];

/// Opens the menu over the picture. Resolves when it has closed; the chosen
/// row has run by then (after the sheet let go of the focus ring, so a row
/// that moves the ring, "Change channel", is not undone by the close).
Future<void> showSmallPictureMenu(
  BuildContext context, {
  required TwoPicturesController controller,
  required String title,
  required List<SmallPictureMenuItem> Function() items,
  bool Function()? stillAbout,
}) async {
  if (controller.smallMenuOpen) return;
  controller.setSmallMenuOpen(true);
  SmallPictureMenuItem? chosen;
  try {
    chosen = await OverlaySheetController.show<SmallPictureMenuItem>(
      context,
      barrierColor: AppColorScheme.scrim.withValues(alpha: 0.55),
      builder: (sheetContext) => SmallPictureMenu(
        controller: controller,
        stillAbout: stillAbout,
        title: title,
        items: items(),
        onSelected: (item) =>
            OverlaySheetController.closeAdaptive<SmallPictureMenuItem>(
          sheetContext,
          result: item,
        ),
        // The ring goes back to the picture, unless something else already
        // took it (then it stays there).
        onGone: ({required bool ringTaken}) =>
            OverlaySheetController.closeAdaptive<SmallPictureMenuItem>(
          sheetContext,
          restoreFocus: !ringTaken,
        ),
      ),
    );
  } finally {
    controller.setSmallMenuOpen(false);
  }
  chosen?.onSelect();
}

class SmallPictureMenu extends StatefulWidget {
  const SmallPictureMenu({
    super.key,
    required this.controller,
    required this.title,
    required this.items,
    required this.onSelected,
    required this.onGone,
    this.stillAbout,
  });

  final TwoPicturesController controller;

  /// Whether the picture this menu is about is still the one in question.
  /// Null: the small picture is still picked out (big and small). Side by
  /// side passes its own (the two pictures are still side by side).
  final bool Function()? stillAbout;
  final String title;
  final List<SmallPictureMenuItem> items;
  final ValueChanged<SmallPictureMenuItem> onSelected;

  /// The small picture this menu is about is no longer picked out, or the
  /// focus ring went somewhere else ([ringTaken]): close without choosing.
  final void Function({required bool ringTaken}) onGone;

  static Key rowKey(String id) => Key('small-picture-menu-$id');

  @override
  State<SmallPictureMenu> createState() => _SmallPictureMenuState();
}

class _SmallPictureMenuState extends State<SmallPictureMenu> {
  final List<FocusNode> _nodes = [];
  bool _gone = false;
  bool _hadFocus = false;

  @override
  void initState() {
    super.initState();
    for (var i = 0; i < widget.items.length; i++) {
      _nodes.add(NamedFocusNode(debugLabel: 'SmallPictureMenu:${widget.items[i].id}'));
    }
    widget.controller.addListener(_onController);
    FocusManager.instance.addListener(_onFocus);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _nodes.isNotEmpty && !_gone) _nodes.first.requestFocus();
    });
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onController);
    FocusManager.instance.removeListener(_onFocus);
    for (final n in _nodes) {
      n.dispose();
    }
    super.dispose();
  }

  void _leave({required bool ringTaken}) {
    if (_gone) return;
    _gone = true;
    widget.onGone(ringTaken: ringTaken);
  }

  void _onController() {
    final about = widget.stillAbout;
    if (about != null ? about() : widget.controller.smallHighlighted) return;
    // On the next frame, not inside the notification: the controller can say
    // this from a host's dispose, while the tree is being taken down.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _leave(ringTaken: false);
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  /// Once a row has held the ring, the ring leaving every row means
  /// something else took it (the skip card, Next up, CALM!'s control).
  void _onFocus() {
    final inside = _nodes.any((n) => n.hasPrimaryFocus);
    if (inside) {
      _hadFocus = true;
      return;
    }
    if (_hadFocus && FocusManager.instance.primaryFocus != null) {
      _leave(ringTaken: true);
    }
  }

  KeyEventResult _rowKey(int index, KeyEvent event) {
    final selected = handleOneShotSelect(event, () {
      // Silent: see the library comment.
      widget.onSelected(widget.items[index]);
    });
    if (selected != KeyEventResult.ignored) return selected;
    if (!event.isActionable) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key.isUpKey) {
      if (index > 0) _nodes[index - 1].requestFocus();
      return KeyEventResult.handled;
    }
    if (key.isDownKey) {
      if (index < _nodes.length - 1) _nodes[index + 1].requestFocus();
      return KeyEventResult.handled;
    }
    if (key.isLeftKey || key.isRightKey) return KeyEventResult.handled;
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: PlatformDetection.isTV
              ? TvDialogWidth.capOf(context)
              : TvDialogWidth.base,
        ),
        child: adaptiveGlass(
          context: context,
          overVideo: true,
          reinforced: true,
          shadow: true,
          cornerRadius: AppColorScheme.isPixel ? 0 : AppRadius.panel,
          fallbackColor: AppColorScheme.surface.withValues(
            alpha: GlassSettings.reduceTransparency ? 1 : 0.96,
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  widget.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColorScheme.onSurface,
                    fontSize: AppTypography.fontSizeXl,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  SmallPictureMenuWords.subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                    fontSize: LiveOverlayConstants.bodyFontSize - 2 <
                            AppTypography.fontSizeSm
                        ? AppTypography.fontSizeSm
                        : LiveOverlayConstants.bodyFontSize - 2,
                  ),
                ),
                const SizedBox(height: 14),
                Flexible(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var i = 0; i < widget.items.length; i++)
                          _Row(
                            key: SmallPictureMenu.rowKey(widget.items[i].id),
                            focusNode: _nodes[i],
                            item: widget.items[i],
                            onKeyEvent: (e) => _rowKey(i, e),
                            onTap: () => widget.onSelected(widget.items[i]),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Row extends StatefulWidget {
  const _Row({
    super.key,
    required this.focusNode,
    required this.item,
    required this.onKeyEvent,
    required this.onTap,
  });

  final FocusNode focusNode;
  final SmallPictureMenuItem item;
  final KeyEventResult Function(KeyEvent) onKeyEvent;
  final VoidCallback onTap;

  @override
  State<_Row> createState() => _RowState();
}

class _RowState extends State<_Row> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    return Semantics(
      button: true,
      label: item.label,
      child: Focus(
        focusNode: widget.focusNode,
        onKeyEvent: (_, e) => widget.onKeyEvent(e),
        onFocusChange: (f) {
          if (_focused != f && mounted) setState(() => _focused = f);
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: FocusLift(
              focused: _focused,
              radius: AppRadius.control,
              maxGrowth: 8,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                // A flat fill inside the glass pane, not a second pane.
                decoration: BoxDecoration(
                  color: AppColorScheme.onSurface.withValues(alpha: 0.06),
                  borderRadius: AppRadius.circular(AppRadius.control),
                ),
                child: ExcludeSemantics(
                  child: Text(
                    item.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: item.destructive
                          ? AppColorScheme.statusError
                          : AppColorScheme.onSurface,
                      fontSize: LiveOverlayConstants.bodyFontSize,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
