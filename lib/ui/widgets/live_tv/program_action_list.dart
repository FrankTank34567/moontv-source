import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../l10n/app_localizations.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/key_event_utils.dart';
import '../../screens/livetv/overlay/live_overlay_constants.dart';
import '../../screens/livetv/overlay/live_sound_cues.dart';
import '../../../util/platform_detection.dart';
import '../../sound/app_sounds.dart';
import '../adaptive/adaptive_glass.dart';
import '../adaptive/tv_dialog_width.dart';
import '../focus/focus_lift.dart';
import '../overlay_sheet.dart';
import 'program_action_model.dart';
import 'recording_status_mark.dart';
import '../../../util/focus/named_focus_node.dart';

export 'program_action_model.dart';

/// ONE PROGRAM MENU AT A TIME, from the moment a press or hold is answered
/// until the menu it opened has closed.
///
/// the owner, 2026-10-04: *"Press and hold from the tv guide brings up the context
/// menu, but back doesn't get rid of it and it stays front and center."*
/// Between the hold and the menu the guide asks the server things (whether
/// "Stop" is safe on a show set to record every episode, a game's teams),
/// and the cell keeps focus for all of it. A viewer whose first hold seems to
/// do nothing holds again, and the second hold opened a second, identical
/// menu under the first. Back closed the top one and left the other on
/// screen. The press-and-hold menu elsewhere had the same fault and the same
/// cure (`showContextMenu`, 2026-09-25). Now a second press while one is on
/// its way or open does nothing, and the one menu arrives.
///
/// [open] does the asking AND shows the menu, and resolves with the row
/// chosen (null for Back). The gate opens again as soon as it resolves, so
/// whatever the chosen row does next (a record call, a second sheet) is not
/// held behind it. test/livetv/guide_hold_menu_back_test.dart.
class ProgramMenuGate {
  ProgramMenuGate._();

  static bool _busy = false;

  /// Whether a program menu is being fetched for or is open.
  static bool get isBusy => _busy;

  /// Runs [open] unless a program menu is already on its way or open, in
  /// which case it resolves null at once and [open] is never called.
  static Future<T?> run<T>(Future<T?> Function() open) async {
    if (_busy) return null;
    _busy = true;
    try {
      return await open();
    } finally {
      _busy = false;
    }
  }

  @visibleForTesting
  static void debugReset() => _busy = false;
}

/// Opens the canonical action list for a program (spec §8) as an overlay
/// sheet and resolves with the chosen row, or null when Menu closed it with
/// nothing sent. Row 1 (Watch) is pre-focused, so Select-Select always
/// watches -- the same two presses everywhere.
Future<ProgramActionItem?> showProgramActionList(
  BuildContext context, {
  required String title,
  required List<ProgramActionItem> items,
  String? subtitle,
  String? note,
}) {
  if (items.isEmpty) return Future<ProgramActionItem?>.value();
  // The rising tone on opening comes from the sheet itself now
  // (OverlaySheetController.show), once per press, as for every menu.
  return OverlaySheetController.show<ProgramActionItem>(
    context,
    barrierColor: AppColorScheme.scrim.withValues(alpha: 0.55),
    builder: (sheetContext) => ProgramActionList(
      title: title,
      subtitle: subtitle,
      note: note,
      items: items,
      onSelected: (item) => OverlaySheetController.closeAdaptive<ProgramActionItem>(
        sheetContext,
        result: item,
      ),
    ),
    // The falling tone only when Back closed it: a row chosen has already
    // made the rising one, and one press makes one sound.
  ).whenComplete(AppSounds.closedByBack);
}

/// The two-item rating sheet (Plan §3.2): "More like this" / "Less like
/// this". Resolves +1, -1, or null.
Future<int?> showRatingSheet(BuildContext context, {required String title}) {
  final l10n = AppLocalizations.of(context);
  return OverlaySheetController.show<int>(
    context,
    barrierColor: AppColorScheme.scrim.withValues(alpha: 0.55),
    builder: (sheetContext) => ProgramActionList(
      title: title,
      items: [
        ProgramActionItem(
          kind: ProgramActionKind.rate,
          label: l10n.liveControlMoreLikeThis,
        ),
        ProgramActionItem(
          kind: ProgramActionKind.rate,
          label: l10n.liveControlLessLikeThis,
        ),
      ],
      onSelected: (item) => OverlaySheetController.closeAdaptive<int>(
        sheetContext,
        result: item.label == l10n.liveControlMoreLikeThis ? 1 : -1,
      ),
    ),
  );
}

/// One vertical column of large-type rows, one unmistakably focused (Design
/// Principles §5). Used by the guide, search results, On Now rows and the record
/// sheet's parent so the order is identical everywhere.
///
/// The panel is the zero-blur sheen pane (G0 in the Glass audit,
/// `adaptiveGlass(overVideo: true)`): the guide opens it over the live
/// picture, and a real blur over the video is on hold until the device check
/// (decision R3). Sheen is also what Reduce Transparency asks for, it takes
/// the high contrast scrim under Increase Contrast, and where the glass look
/// is off it is the flat `surface` it always was. The barrier is the scrim
/// recipe, applied by [OverlaySheetController.show].
///
/// A focused row lifts and lights ([FocusLift]) with the ring only when the
/// viewer asked for one, in their own colour, in one frame under Reduce
/// Motion. It used to be an accent tint with a ring on every focus over a
/// fixed 140 ms. Words are the theme's, at least 16 on Apple TV.
class ProgramActionList extends StatefulWidget {
  final String title;
  final String? subtitle;

  /// A line under [subtitle] beside the empty recording ring: why a showing
  /// its series rule covers will not record ("Not recording this one:
  /// recording every episode is set to new episodes only"). The guide cell
  /// has no
  /// mark for such a showing, so this is where the viewer learns why.
  final String? note;
  final List<ProgramActionItem> items;
  final ValueChanged<ProgramActionItem> onSelected;

  const ProgramActionList({
    super.key,
    required this.title,
    this.subtitle,
    this.note,
    required this.items,
    required this.onSelected,
  });

  /// The [note] line.
  static const Key noteKey = ValueKey('program-action-list-note');

  @override
  State<ProgramActionList> createState() => _ProgramActionListState();
}

class _ProgramActionListState extends State<ProgramActionList> {
  final List<FocusNode> _nodes = [];

  @override
  void initState() {
    super.initState();
    for (var i = 0; i < widget.items.length; i++) {
      _nodes.add(NamedFocusNode(debugLabel: 'ProgramAction:$i'));
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _nodes.isNotEmpty) _nodes.first.requestFocus();
    });
  }

  @override
  void dispose() {
    for (final n in _nodes) {
      n.dispose();
    }
    super.dispose();
  }

  KeyEventResult _rowKey(int index, KeyEvent event) {
    final selected = handleOneShotSelect(event, () {
      LiveSoundCues.select();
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
        // 760 at the design text size. On a television it is the dialog cap,
        // which is 760 there too and grows with Larger Text, so at 1.6 the
        // rows keep the words they had at 1.0 (the owner, 2026-09-24, Q20).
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
          // A panel's corner, the same as every dialog and sheet
          // (AppRadius, UI consistency audit 2026-09-26, P2 item 17).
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
                    // The dialog title size, as every other question box
                    // and sheet (UI consistency audit 2026-09-26, item 16).
                    fontSize: AppTypography.fontSizeXl,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (widget.subtitle != null && widget.subtitle!.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    widget.subtitle!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                      fontSize: _atLeastFloor(
                        LiveOverlayConstants.bodyFontSize - 2,
                      ),
                    ),
                  ),
                ],
                if (widget.note != null && widget.note!.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text.rich(
                    TextSpan(children: [
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: RecordingStatusMark(
                          RecordingMark.notRecording,
                          textSize: _atLeastFloor(
                            LiveOverlayConstants.bodyFontSize - 2,
                          ),
                        ),
                      ),
                      TextSpan(text: ' ${widget.note!}'),
                    ]),
                    key: ProgramActionList.noteKey,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                      fontSize: _atLeastFloor(
                        LiveOverlayConstants.bodyFontSize - 2,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                // The rows scroll inside whatever height the sheet has left,
                // instead of overflowing it. On the Apple TV canvas (1324x745)
                // the full list with a two-line subtitle ran past the bottom by
                // 19, 48 and 77 px (one figure per subtitle line count) and drew
                // the hatching over the owner's screen, 2026-09-12.
                Flexible(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var i = 0; i < widget.items.length; i++)
                          _ActionRow(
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

/// The TV type floor for the words on a row. [LiveOverlayConstants] sizes
/// are the overlay family's own ladder, and two steps down from its body size
/// is 14 on Apple TV.
double _atLeastFloor(double size) =>
    size < AppTypography.fontSizeSm ? AppTypography.fontSizeSm : size;

class _ActionRow extends StatefulWidget {
  final FocusNode focusNode;
  final ProgramActionItem item;
  final KeyEventResult Function(KeyEvent) onKeyEvent;
  final VoidCallback onTap;

  const _ActionRow({
    required this.focusNode,
    required this.item,
    required this.onKeyEvent,
    required this.onTap,
  });

  @override
  State<_ActionRow> createState() => _ActionRowState();
}

class _ActionRowState extends State<_ActionRow> {
  bool _focused = false;

  /// How far a focused row may grow past its own edge: the panel's 24 pt
  /// inset leaves room for this and no more.
  static const double _liftRoom = 8;

  static const double _radius = AppRadius.control;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    return Focus(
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
            radius: _radius,
            maxGrowth: _liftRoom,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              // A flat fill inside the glass pane, not a second pane: glass
              // on glass is the one thing Apple says not to do.
              decoration: BoxDecoration(
                color: AppColorScheme.onSurface.withValues(alpha: 0.06),
                borderRadius: AppRadius.circular(_radius),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      item.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: item.isDestructive
                            ? AppColorScheme.statusError
                            : AppColorScheme.onSurface,
                        fontSize: LiveOverlayConstants.bodyFontSize,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (item.subLabel != null && item.subLabel!.isNotEmpty) ...[
                    const SizedBox(width: 16),
                    Text(
                      item.subLabel!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColorScheme.onSurface.withValues(alpha: 0.6),
                        fontSize: _atLeastFloor(
                          LiveOverlayConstants.bodyFontSize - 4,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
