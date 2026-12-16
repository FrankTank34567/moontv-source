/// A grid picture's press-and-hold menu (design 8): Full screen, Hear
/// this one, Change channel, Remove this picture. Drawn and opened like the
/// small picture's menu (the over-video glass pane, large rows, the first
/// one ready; `OverlaySheetController.show`, so Back closes it), and it
/// closes by itself when the grid goes or the picture it is about changes.
///
/// ROWS, in order: what Select already does first, so the menu never hides
/// the obvious thing ("Make this the big picture", the owner 2026-11-22: Select
/// does that in every multi-picture mode), then Full screen; closing last,
/// in the warning colour ("Close this picture", the same verb as the small
/// picture's "Close the small picture"). "Make this the big picture" only on
/// a moving picture not in the big square, and on any moving picture in two
/// by two, which then becomes one big and three small
/// ([GridController.canSelectBig]).
/// "Hear this one" only on a moving picture not already heard (a card has
/// no sound).
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../playback/grid/grid_controller.dart';
import '../../../../playback/grid/grid_policy.dart';
import '../../../../util/focus/dpad_keys.dart';
import '../../../../util/focus/key_event_utils.dart';
import '../../../../util/focus/named_focus_node.dart';
import '../../../../util/platform_detection.dart';
import '../../../widgets/adaptive/adaptive_glass.dart';
import '../../../widgets/adaptive/tv_dialog_width.dart';
import '../../../widgets/focus/focus_lift.dart';
import '../../../widgets/overlay_sheet.dart';
import '../../livetv/overlay/live_overlay_constants.dart';

@immutable
class GridMenuItem {
  const GridMenuItem({
    required this.id,
    required this.label,
    required this.onSelect,
    this.destructive = false,
  });

  final String id;
  final String label;
  final VoidCallback onSelect;
  final bool destructive;
}

/// The rows for [tile] as it is now.
List<GridMenuItem> gridMenuItems(GridController c, int tile) {
  final slot = c.slotAt(tile);
  final live = tile == 0 || (slot != null && !slot.isCard);
  return [
    if (c.canSelectBig(tile))
      GridMenuItem(
        id: 'big',
        label: GridWords.menuMakeBig,
        onSelect: () => unawaited(c.selectPicture(tile)),
      ),
    GridMenuItem(
      id: 'full',
      label: GridWords.menuFullScreen,
      onSelect: () => unawaited(c.fullScreen(tile)),
    ),
    if (live && !c.isHeard(tile))
      GridMenuItem(
        id: 'hear',
        label: GridWords.menuHear,
        onSelect: () => unawaited(c.hear(tile)),
      ),
    GridMenuItem(
      id: 'change',
      label: GridWords.menuChange,
      onSelect: () => c.beginChangePick(tile),
    ),
    GridMenuItem(
      id: 'remove',
      label: GridWords.menuRemove,
      onSelect: () => unawaited(c.remove(tile)),
      destructive: true,
    ),
  ];
}

Future<void> showGridPictureMenu(
  BuildContext context, {
  required GridController controller,
  required int tile,
}) async {
  if (controller.menuOpen) return;
  final channel = controller.channelAt(tile);
  if (channel == null) return;
  controller.setMenuOpen(true);
  GridMenuItem? chosen;
  try {
    chosen = await OverlaySheetController.show<GridMenuItem>(
      context,
      barrierColor: AppColorScheme.scrim.withValues(alpha: 0.55),
      builder: (sheetContext) => GridPictureMenu(
        controller: controller,
        tile: tile,
        title: channel.label,
        items: gridMenuItems(controller, tile),
        onSelected: (item) => OverlaySheetController.closeAdaptive<GridMenuItem>(
          sheetContext,
          result: item,
        ),
        onGone: () => OverlaySheetController.closeAdaptive<GridMenuItem>(
          sheetContext,
          restoreFocus: false,
        ),
      ),
    );
  } finally {
    controller.setMenuOpen(false);
  }
  chosen?.onSelect();
}

class GridPictureMenu extends StatefulWidget {
  const GridPictureMenu({
    super.key,
    required this.controller,
    required this.tile,
    required this.title,
    required this.items,
    required this.onSelected,
    required this.onGone,
  });

  final GridController controller;
  final int tile;
  final String title;
  final List<GridMenuItem> items;
  final ValueChanged<GridMenuItem> onSelected;

  /// The picture this menu is about went (the grid closed, its channel
  /// changed): close without choosing.
  final VoidCallback onGone;

  static Key rowKey(String id) => Key('grid-menu-$id');

  @override
  State<GridPictureMenu> createState() => _GridPictureMenuState();
}

class _GridPictureMenuState extends State<GridPictureMenu> {
  final List<FocusNode> _nodes = [];
  late final String? _channelId = widget.controller.channelAt(widget.tile)?.id;
  bool _gone = false;

  @override
  void initState() {
    super.initState();
    for (final item in widget.items) {
      _nodes.add(NamedFocusNode(debugLabel: 'GridPictureMenu:${item.id}'));
    }
    widget.controller.addListener(_onController);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _nodes.isNotEmpty && !_gone) _nodes.first.requestFocus();
    });
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onController);
    for (final n in _nodes) {
      n.dispose();
    }
    super.dispose();
  }

  void _onController() {
    final c = widget.controller;
    if (c.isUp && c.channelAt(widget.tile)?.id == _channelId) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _gone) return;
      _gone = true;
      widget.onGone();
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  KeyEventResult _rowKey(int index, KeyEvent event) {
    final selected = handleOneShotSelect(event, () {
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
    final c = widget.controller;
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
                  GridWords.menuSubtitle(c.squareOf(widget.tile) + 1, c.pictureCount),
                  maxLines: 1,
                  style: TextStyle(
                    color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                    fontSize: LiveOverlayConstants.bodyFontSize - 2,
                  ),
                ),
                const SizedBox(height: 14),
                for (var i = 0; i < widget.items.length; i++)
                  _Row(
                    key: GridPictureMenu.rowKey(widget.items[i].id),
                    focusNode: _nodes[i],
                    item: widget.items[i],
                    onKeyEvent: (e) => _rowKey(i, e),
                    onTap: () => widget.onSelected(widget.items[i]),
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
  final GridMenuItem item;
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
