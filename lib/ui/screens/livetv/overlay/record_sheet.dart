import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../util/focus/dpad_keys.dart';
import '../../../../util/focus/key_event_utils.dart';
import '../../../widgets/adaptive/adaptive_glass.dart';
import '../../../widgets/focus/focus_lift.dart';
import 'live_overlay_constants.dart';
import 'live_program_info.dart';
import 'live_sound_cues.dart';
import 'viewer_focus_color.dart';
import 'record_sheet_options.dart';
import '../../../../util/focus/named_focus_node.dart';

/// The record sheet (spec §5.2): a panel that rises from the control row over
/// video that keeps playing at full size. Focus starts on row 1, Menu cancels
/// with nothing sent. It is a floating layer inside the player's own Stack --
/// never a route change, so the player widget is never rebuilt.
///
/// The panel is exactly as tall as its rows. It used to be a height computed
/// from the row count and an assumed line height of 1.3 em, which is a
/// guess about the font: the app ships three faces and the viewer picks the
/// theme, so the guess was wrong by 15 px on the owner's television
/// (2026-09-13, "the record button has an overflow") and the sheet drew the
/// hatching. Nothing here measures type any more; the Column sizes itself and
/// the host animates whatever size it reports.
///
/// The host owns the double-press guard via [lockedRows] / [busy] (spec §5.4).
class RecordSheet extends StatefulWidget {
  final LiveProgramInfo program;
  final List<RecordSheetOption> options;
  final bool busy;
  final Set<RecordSheetRow> lockedRows;
  final ValueChanged<RecordSheetOption> onSelect;
  final VoidCallback onCancel;

  /// Index of the row to focus first: 0 for the Record control, the "Watch
  /// For anywhere" row when opened from block E (spec §4.3).
  final int initialFocusIndex;

  /// False while the host is taking the sheet away. On the Liquid Glass look
  /// it then melts back into the bar it rose from ([GlassMorph], decision
  /// D4) instead of being cut out, and for that moment its rows can neither
  /// hold the ring nor take a tap. Under Reduce Motion, and on the other
  /// looks, it is gone at once, as before. The host keeps it mounted for
  /// [meltDuration] after it closes.
  final bool visible;

  const RecordSheet({
    super.key,
    required this.program,
    required this.options,
    required this.onSelect,
    required this.onCancel,
    this.busy = false,
    this.lockedRows = const {},
    this.initialFocusIndex = 0,
    this.visible = true,
  });

  /// How long a closing sheet must stay mounted for its melt to finish:
  /// the morph's own length on the Liquid Glass look, nothing otherwise.
  static Duration get meltDuration =>
      GlassSettings.liquidLook ? GlassSettings.morphDuration : Duration.zero;

  /// Vertical padding inside the panel, above the heading and below the last
  /// row.
  static const double _topPadding = 20;
  static const double _bottomPadding = 16;

  /// Padding inside the pane at the sides, as in the guide's action list.
  static const double _innerSide = 24;

  /// Room above the pane for its shadow, inside the host's clip.
  static const double _outerTop = 12;

  /// The pane ends at Apple's 60 pt bottom safe area on Apple TV (42 px on
  /// the 1.45x canvas: the bar's own lift plus its bottom padding), and a
  /// little off the edge elsewhere.
  static const double _outerBottom =
      LiveOverlayConstants.statusBarSafeAreaLift +
              LiveOverlayConstants.stage1BottomPadding >
          16
      ? LiveOverlayConstants.statusBarSafeAreaLift +
            LiveOverlayConstants.stage1BottomPadding
      : 16;

  /// The pane's corner radius: a panel's, as the guide's action list.
  static const double cornerRadius = AppRadius.panel;
  static const double _headingGap = 12;
  static const double _rowMargin = 8;

  @override
  State<RecordSheet> createState() => _RecordSheetState();
}

class _RecordSheetState extends State<RecordSheet> {
  final List<FocusNode> _nodes = [];

  @override
  void initState() {
    super.initState();
    _syncNodes();
    _focusInitialRow();
  }

  void _focusInitialRow() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _nodes.isEmpty || !widget.visible) return;
      final index = widget.initialFocusIndex.clamp(0, _nodes.length - 1);
      _nodes[index].requestFocus();
    });
  }

  @override
  void didUpdateWidget(covariant RecordSheet oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.options.length != widget.options.length) _syncNodes();
    // Reopened while it was melting: the same sheet forms again, and its
    // rows take the ring as they do on a fresh open (initState has run
    // already, so it is asked for here).
    if (!oldWidget.visible && widget.visible) _focusInitialRow();
  }

  void _syncNodes() {
    while (_nodes.length < widget.options.length) {
      _nodes.add(NamedFocusNode(debugLabel: 'RecordSheet:${_nodes.length}'));
    }
    while (_nodes.length > widget.options.length) {
      _nodes.removeLast().dispose();
    }
  }

  @override
  void dispose() {
    for (final n in _nodes) {
      n.dispose();
    }
    super.dispose();
  }

  bool _isLocked(RecordSheetOption option) =>
      widget.busy || widget.lockedRows.contains(option.row);

  KeyEventResult _rowKey(int index, KeyEvent event) {
    if (event.logicalKey.isBackKey) {
      if (event is KeyDownEvent) {
        LiveSoundCues.back();
        widget.onCancel();
      }
      return KeyEventResult.handled;
    }
    final option = widget.options[index];
    final selected = handleOneShotSelect(event, () {
      if (_isLocked(option)) return;
      LiveSoundCues.select();
      widget.onSelect(option);
    });
    if (selected != KeyEventResult.ignored) return selected;
    if (!event.isActionable) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key.isUpKey) {
      if (index > 0) {
        _nodes[index - 1].requestFocus();
      } else if (event is KeyDownEvent) {
        // Up from the top row leaves the sheet, which lands focus back on
        // the Record control it came from. Before, Up here did nothing and
        // Menu was the sheet's only exit.
        LiveSoundCues.back();
        widget.onCancel();
      }
      return KeyEventResult.handled;
    }
    if (key.isDownKey) {
      if (index < _nodes.length - 1) {
        _nodes[index + 1].requestFocus();
      } else {
        LiveSoundCues.edge();
      }
      return KeyEventResult.handled;
    }
    // Left/Right have no meaning on a single-column sheet; swallow them so
    // they never leak to the control row underneath.
    if (key.isLeftKey || key.isRightKey) return KeyEventResult.handled;
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final program = widget.program;
    // THE SAME GROUND AS THE GUIDE'S ACTION LIST. This sheet was a black
    // gradient with no glass, while the same choices reached from the guide
    // ([ProgramActionList]) sit on the reinforced sheen pane at radius 14,
    // so one picture wore three different panels (UI consistency audit
    // 2026-09-26, P2 item 11). It is now that pane: `adaptiveGlass(overVideo:
    // true)`, which stays blur free over the live picture (decision R3),
    // goes near-opaque under Reduce Transparency and takes the high contrast
    // scrim under Increase Contrast. It floats inside the bar's side margins
    // and ends at Apple's 60 pt bottom safe area instead of at the edge.
    // It rises out of the bar it was opened from (decision D4): on the
    // Liquid Glass look the pane condenses upward from its lower edge
    // instead of popping in, and melts back down into it when the host
    // closes it ([visible]); a cut under Reduce Motion, a plain show and
    // hide on the other looks.
    //
    // While it melts it is not a place the ring can be: ExcludeFocus takes
    // the ring off a row that still holds it in the same build the host
    // closes the sheet in, which is the moment the old code removed the
    // rows outright, and the bar's own post-frame hand-back then puts it on
    // the control row exactly as before.
    // Never taller than the screen: the host gives the sheet all the height
    // above the bottom edge, so a sheet taller than that ran off the top. A
    // game's team rows say the team and its sport (the owner 2026-11-10) and wrap
    // to a second line at the larger text sizes; past the screen's height the
    // rows scroll inside the pane, and a row that takes focus is brought into
    // view ([_SheetRowState]).
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height),
      child: GlassMorph(
        visible: widget.visible,
        alignment: Alignment.bottomCenter,
        child: ExcludeFocus(
          excluding: !widget.visible,
          child: IgnorePointer(
            ignoring: !widget.visible,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                LiveOverlayConstants.sideMargin,
                RecordSheet._outerTop,
                LiveOverlayConstants.sideMargin,
                RecordSheet._outerBottom,
              ),
              child: adaptiveGlass(
                context: context,
                overVideo: true,
                reinforced: true,
                shadow: true,
                cornerRadius: AppColorScheme.isPixel
                    ? 0
                    : RecordSheet.cornerRadius,
                fallbackColor: AppColorScheme.surface.withValues(
                  alpha: GlassSettings.reduceTransparency ? 1 : 0.96,
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    RecordSheet._innerSide,
                    RecordSheet._topPadding,
                    RecordSheet._innerSide,
                    RecordSheet._bottomPadding,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    // The panel is its rows and nothing more: no reserved height to
                    // overflow, at any text size and in any of the app's faces.
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Record "${recordSheetHeading(program.name)}"',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: AppColorScheme.onSurface,
                                // The dialog title size, as the guide's action list.
                                fontSize: AppTypography.fontSizeXl,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Text(
                            'on ${program.channelLabel}',
                            style: TextStyle(
                              color: AppColorScheme.onSurface.withValues(
                                alpha: 0.75,
                              ),
                              fontSize: LiveOverlayConstants.bodyFontSize,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: RecordSheet._headingGap),
                      for (var i = 0; i < widget.options.length; i++)
                        _SheetRow(
                          focusNode: _nodes[i],
                          option: widget.options[i],
                          locked: _isLocked(widget.options[i]),
                          onKeyEvent: (e) => _rowKey(i, e),
                          onTap: () {
                            if (_isLocked(widget.options[i])) return;
                            widget.onSelect(widget.options[i]);
                          },
                        ),
                    ],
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

class _SheetRow extends StatefulWidget {
  final FocusNode focusNode;
  final RecordSheetOption option;
  final bool locked;
  final KeyEventResult Function(KeyEvent) onKeyEvent;
  final VoidCallback onTap;

  const _SheetRow({
    required this.focusNode,
    required this.option,
    required this.locked,
    required this.onKeyEvent,
    required this.onTap,
  });

  @override
  State<_SheetRow> createState() => _SheetRowState();
}

class _SheetRowState extends State<_SheetRow> {
  bool _focused = false;

  static const double _radius = AppRadius.control;

  /// How far a focused row may grow past its own edge: inside the 8 px gap to
  /// the next row and the sheet's side margin.
  static const double _liftRoom = 8;

  @override
  Widget build(BuildContext context) {
    final option = widget.option;
    final labelColor = option.isDestructive
        ? AppColorScheme.statusError
        : AppColorScheme.onSurface;
    // The same row as the guide's action list and the pointer player's record
    // sheet: a flat resting fill, and focus is [FocusLift] (lift and light,
    // the ring only when the viewer asked for one, no growth when Focus
    // Expansion is off, at once under Reduce Motion). It was an accent fill
    // at 30% and a ring on every focus over a fixed 140 ms, with a triangle
    // marker, a bare character that may not be in the tvOS font (UI
    // consistency audit 2026-09-26, P1 item 1).
    return Focus(
      focusNode: widget.focusNode,
      onKeyEvent: (_, e) => widget.onKeyEvent(e),
      onFocusChange: (f) {
        if (_focused != f && mounted) setState(() => _focused = f);
        // Brought into view when the sheet is taller than the screen and its
        // rows scroll.
        if (f && mounted) {
          Scrollable.ensureVisible(
            context,
            alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
          );
          Scrollable.ensureVisible(
            context,
            alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtStart,
          );
        }
      },
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.only(bottom: RecordSheet._rowMargin),
          child: FocusLift(
            focused: _focused,
            radius: _radius,
            maxGrowth: viewerFocusExpansion() ? _liftRoom : 0,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: LiveOverlayConstants.sheetRowVerticalPadding,
              ),
              // A flat fill inside the glass pane, not a second pane: glass
              // on glass is the one thing Apple says not to do.
              decoration: BoxDecoration(
                color: AppColorScheme.onSurface.withValues(alpha: 0.06),
                borderRadius: AppRadius.circular(_radius),
              ),
              child: Opacity(
                opacity: widget.locked ? 0.45 : 1,
                child: Row(
                  children: [
                    Expanded(
                      flex: 5,
                      // Two lines before a cut: a game's team rows say the
                      // team and its sport (the owner 2026-11-10), and "Watch for
                      // every Mississippi State Bulldogs women's basketball
                      // game" takes two at the larger text sizes. The sheet
                      // is as tall as its rows, so a second line only makes
                      // it taller.
                      child: Text(
                        option.label,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: labelColor,
                          fontSize: LiveOverlayConstants.bodyFontSize + 2,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 4,
                      child: Text(
                        option.subLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          color: AppColorScheme.onSurface.withValues(
                            alpha: 0.7,
                          ),
                          fontSize: LiveOverlayConstants.bodyFontSize,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
