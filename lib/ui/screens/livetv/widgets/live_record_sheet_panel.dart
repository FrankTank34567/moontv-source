import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../util/focus/dpad_keys.dart';
import '../../../../util/focus/key_event_utils.dart';
import '../../../../util/system_motion.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/adaptive/adaptive_glass.dart';
import '../../../widgets/focus/focus_lift.dart';
import '../overlay/live_overlay_constants.dart';
import '../overlay/live_program_info.dart';
import '../overlay/record_sheet_options.dart';
import '../../../../util/focus/named_focus_node.dart';

/// The record sheet for the pointer/keyboard live player (desktop, mobile and
/// the non-unified TV overlay).
///
/// Same three rows, same order and same labels as the tvOS sheet -- both are
/// built from [buildRecordSheetOptions], so the wording can never drift
/// (TVOS-PLAYBACK-AND-GUIDE-SPEC.md §5.2). Only the geometry differs: the tvOS
/// [RecordSheet] is a fixed 380 px panel with 96 px side margins on a 1920x1080
/// canvas, which does not fit a resizable desktop window.
///
/// It is a floating layer inside the player's own Stack -- never a route push,
/// so the video surface is never rebuilt and playback is not interrupted
/// (spec §5.2).
///
/// Glass: the zero-blur sheen pane (G0), `adaptiveGlass(overVideo: true)`. It
/// sits over the live picture, and a real blur over the video waits for the
/// device check (decision R3, `.spec/GLASS-AUDIT-PART2-2026-09-24.md`). It was
/// a fixed `0xF01A1A1C` slab on every theme. The tap-away veil behind it is
/// the theme's scrim at its old 45%, solid under Reduce Transparency and
/// deeper under Increase Contrast. It rises in one frame under Reduce Motion.
///
/// A focused row lifts and lights ([FocusLift]), with the ring only when the
/// viewer asked for one, in their own colour. It used to be an accent tint
/// and a ring in the theme's colour on every focus, over a fixed 140 ms.
class LiveRecordSheetPanel extends StatefulWidget {
  final LiveProgramInfo program;
  final List<RecordSheetOption> options;

  /// A request is in flight; every row is inert (spec §5.4).
  final bool busy;

  /// Rows held down for [LiveOverlayConstants.doublePressLockout] after a
  /// successful press -- the server has no idempotency and a second press
  /// creates a second rule (spec §5.4).
  final Set<RecordSheetRow> lockedRows;

  final ValueChanged<RecordSheetOption> onSelect;
  final VoidCallback onCancel;

  const LiveRecordSheetPanel({
    super.key,
    required this.program,
    required this.options,
    required this.onSelect,
    required this.onCancel,
    this.busy = false,
    this.lockedRows = const {},
  });

  @override
  State<LiveRecordSheetPanel> createState() => _LiveRecordSheetPanelState();
}

class _LiveRecordSheetPanelState extends State<LiveRecordSheetPanel> {
  final List<FocusNode> _nodes = [];

  @override
  void initState() {
    super.initState();
    _syncNodes();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _nodes.isEmpty) return;
      _nodes.first.requestFocus();
    });
  }

  @override
  void didUpdateWidget(covariant LiveRecordSheetPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.options.length != widget.options.length) _syncNodes();
  }

  void _syncNodes() {
    while (_nodes.length < widget.options.length) {
      _nodes.add(NamedFocusNode(debugLabel: 'LiveRecordSheet:${_nodes.length}'));
    }
    while (_nodes.length > widget.options.length) {
      _nodes.removeLast().dispose();
    }
  }

  @override
  void dispose() {
    for (final node in _nodes) {
      node.dispose();
    }
    super.dispose();
  }

  bool _isLocked(RecordSheetOption option) =>
      widget.busy || widget.lockedRows.contains(option.row);

  void _select(int index) {
    final option = widget.options[index];
    if (_isLocked(option)) return;
    widget.onSelect(option);
  }

  KeyEventResult _rowKey(int index, KeyEvent event) {
    if (event.logicalKey.isBackKey) {
      if (event is KeyDownEvent) widget.onCancel();
      return KeyEventResult.handled;
    }
    final selected = handleOneShotSelect(event, () => _select(index));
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
    // A single column has no left/right; swallow them so they never reach the
    // control row underneath.
    if (key.isLeftKey || key.isRightKey) return KeyEventResult.handled;
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final program = widget.program;
    final insets = MediaQuery.paddingOf(context);
    final bottomInset = insets.bottom;
    return Positioned.fill(
      child: Stack(
        children: [
          // Tapping anywhere off the panel cancels with nothing sent. The scrim
          // stays light: the video keeps playing at full size behind it.
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: widget.onCancel,
              child: ColoredBox(
                color: AppTheme.modalBarrierColor(
                  scrim: AppColorScheme.scrim.withValues(alpha: 0.45),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              // Clear of the sensor housing too: at the largest text sizes
              // the sheet can be as tall as the window.
              padding: EdgeInsets.fromLTRB(
                AppSpacing.spaceLg,
                insets.top + AppSpacing.spaceLg,
                AppSpacing.spaceLg,
                bottomInset + AppSpacing.spaceLg,
              ),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: systemReduceMotion(context)
                    ? Duration.zero
                    : LiveOverlayConstants.sheetRise,
                curve: LiveOverlayConstants.stageCurve,
                builder: (context, t, child) => Opacity(
                  opacity: t.clamp(0.0, 1.0),
                  child: Transform.translate(
                    offset: Offset(0, 24 * (1 - t)),
                    child: child,
                  ),
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: adaptiveGlass(
                    context: context,
                    overVideo: true,
                    reinforced: true,
                    shadow: true,
                    cornerRadius:
                        AppColorScheme.isPixel ? 0 : AppRadius.panel,
                    fallbackColor: AppColorScheme.surface.withValues(
                      alpha: GlassSettings.reduceTransparency ? 1 : 0.94,
                    ),
                    child: Material(
                      type: MaterialType.transparency,
                      // The rows wrap rather than cut their words, so at the
                      // larger text sizes the sheet can be taller than the
                      // window (a game's two team rows say the team and its
                      // sport: "Watch for every Mississippi State Bulldogs
                      // women's basketball game"). It then scrolls, heading
                      // and all, instead of running off the bottom (found
                      // 2026-11-10: a game's sheet ran 26 pt past an upright
                      // iPhone SE at xxxLarge, and 286 at AX1). At the sizes
                      // where it fits it is exactly as tall as before.
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // TODO(l10n): plain English until the record sheet
                            // strings are added to the ARB files.
                            Text(
                              'Record "${program.name}"',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: AppColorScheme.onSurface,
                                // The dialog title size (audit item 16).
                                fontSize: AppTypography.fontSizeXl,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (program.channelLabel.isNotEmpty) ...[
                              const SizedBox(height: 2),
                              Text(
                                // TODO(l10n)
                                'on ${program.channelLabel}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: AppColorScheme.onSurface
                                      .withValues(alpha: 0.7),
                                  fontSize: AppTypography.fontSizeSm,
                                ),
                              ),
                            ],
                            const SizedBox(height: AppSpacing.spaceMd),
                            for (var i = 0; i < widget.options.length; i++)
                              _PanelRow(
                                focusNode: _nodes[i],
                                option: widget.options[i],
                                locked: _isLocked(widget.options[i]),
                                onKeyEvent: (e) => _rowKey(i, e),
                                onTap: () => _select(i),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PanelRow extends StatefulWidget {
  final FocusNode focusNode;
  final RecordSheetOption option;
  final bool locked;
  final KeyEventResult Function(KeyEvent) onKeyEvent;
  final VoidCallback onTap;

  const _PanelRow({
    required this.focusNode,
    required this.option,
    required this.locked,
    required this.onKeyEvent,
    required this.onTap,
  });

  @override
  State<_PanelRow> createState() => _PanelRowState();
}

class _PanelRowState extends State<_PanelRow> {
  bool _focused = false;
  bool _hovered = false;

  static const double _radius = AppRadius.control;

  /// How far a focused row may lift past its own edge, inside the panel's
  /// 20 pt inset.
  static const double _liftRoom = 8;

  @override
  Widget build(BuildContext context) {
    final option = widget.option;
    final highlighted = _focused || _hovered;
    final labelColor = option.isDestructive
        ? AppColorScheme.statusError
        : AppColorScheme.onSurface;
    return Focus(
      focusNode: widget.focusNode,
      onKeyEvent: (_, e) => widget.onKeyEvent(e),
      onFocusChange: (f) {
        if (_focused != f && mounted) setState(() => _focused = f);
        // A row reached with the keyboard is scrolled into view when the
        // sheet is taller than the window.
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
      child: MouseRegion(
        cursor: widget.locked
            ? SystemMouseCursors.basic
            : SystemMouseCursors.click,
        onEnter: (_) {
          if (mounted) setState(() => _hovered = true);
        },
        onExit: (_) {
          if (mounted) setState(() => _hovered = false);
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.locked ? null : widget.onTap,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: FocusLift(
              focused: highlighted,
              radius: _radius,
              maxGrowth: _liftRoom,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                // A flat fill inside the glass pane, never a second pane.
                decoration: BoxDecoration(
                  color: AppColorScheme.onSurface.withValues(alpha: 0.08),
                  borderRadius: AppRadius.circular(_radius),
                ),
                child: Opacity(
                  opacity: widget.locked ? 0.45 : 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Wrapped, never cut: a team row says the team and
                      // its sport (the owner 2026-11-10), and at the accessibility
                      // sizes on an upright iPhone that is several lines. The
                      // sheet scrolls when its rows are taller than the window.
                      Text(
                        option.label,
                        style: TextStyle(
                          color: labelColor,
                          fontSize: AppTypography.fontSizeMd,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        option.subLabel,
                        style: TextStyle(
                          color:
                              AppColorScheme.onSurface.withValues(alpha: 0.7),
                          fontSize: AppTypography.fontSizeSm,
                        ),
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
