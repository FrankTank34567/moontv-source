import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../l10n/app_localizations.dart';
import '../../util/focus/input_mode_tracker.dart';
import 'adaptive/glass_dialog_frame.dart';
import 'focus/focus_lift.dart';
import 'focus/viewer_focus_color.dart';
import 'marquee_text.dart';
import 'overlay_sheet.dart';
import '../../util/focus/named_focus_node.dart';

/// The titled list dialog the player, Seerr and a few app screens share.
///
/// Every caller is drawn on the app's one glass dialog shell
/// ([GlassDialogFrame]): near-opaque under Reduce Transparency, the high
/// contrast scrim under Increase Contrast, flat `surface` at 90% where the
/// glass look is off. HIG audit 2026-10-05 H1: the default used to be a
/// hand-built flat box that read neither setting.
///
/// [glassFrame] says the dialog never sits over the picture, so its glass may
/// blur (frost, or Liquid Glass, at the device's tier). Without it the box is
/// taken to be over the moving picture, as the player's Subtitles and Audio
/// lists are, and draws the zero-blur sheen with the dark scrim, because a
/// real blur over the video waits for the on-TV frost check (decision R3,
/// [GlassDialogFrame.overVideo]).
///
/// Words are never under the Apple TV floor (23 pt, `AppTypography`'s 16
/// px): the title at the dialog title size, the subtitle and every row's
/// second line at [AppTypography.fontSizeSm].
Future<T?> showStyledPlayerDialog<T>(
  BuildContext context, {
  required String title,
  String? subtitle,
  required Widget Function(BuildContext ctx) builder,
  bool showCancel = false,
  double maxWidth = 440,
  bool useRootNavigator = true,
  bool barrierDismissible = true,
  bool glassFrame = false,
}) {
  return showFocusRestoringDialog<T>(
    context: context,
    useRootNavigator: useRootNavigator,
    barrierDismissible: barrierDismissible,
    builder: (dialogContext) {
      final mediaQuery = MediaQuery.of(dialogContext);
      final maxDialogHeight = mediaQuery.size.height -
          mediaQuery.padding.vertical -
          mediaQuery.viewInsets.vertical -
          24;
      final inner = Container(
          constraints: BoxConstraints(
            minWidth: 340,
            maxWidth: maxWidth,
            maxHeight: maxDialogHeight,
          ),
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(24, 0, 24, subtitle != null ? 4 : 12),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: GlassDialogTitle(
                    title,
                    style: const TextStyle(
                      fontSize: AppTypography.fontSizeXl,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              if (subtitle != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: AppTypography.fontSizeSm,
                        color: Colors.white.withValues(alpha: 0.54),
                      ),
                    ),
                  ),
                ),
              Container(height: 1, color: Colors.white.withValues(alpha: 0.08)),
              const SizedBox(height: 8),
              Flexible(child: builder(dialogContext)),
              if (showCancel) ...[
                const SizedBox(height: 4),
                Container(height: 1, color: Colors.white.withValues(alpha: 0.08)),
                const SizedBox(height: 4),
                _TrackRow(
                  option: TrackOption(label: AppLocalizations.of(dialogContext).cancel),
                  isSelected: false,
                  onTap: () => Navigator.pop(dialogContext),
                  dimmed: true,
                ),
              ],
            ],
          ),
        );
      return GlassDialogFrame(
        padding: EdgeInsets.zero,
        overVideo: !glassFrame,
        reinforced: !glassFrame,
        child: inner,
      );
    },
  );
}

class TrackOption {
  final String label;
  final String? subtitle;
  final int? labelMaxLines;

  /// Lines the detail line may run to before it is cut short. One is right for
  /// a track's own description; a remote subtitle result carries enough - the
  /// format, the rating, the framerate - that one line loses the end of it.
  final int subtitleMaxLines;

  /// Short labels shown as pills under the detail line. What goes here is what
  /// decides the choice rather than describes it, so it survives however narrow
  /// the row gets instead of being the first thing cut off the end.
  final List<String> badges;
  final bool scrollLabel;
  final bool scrollSubtitle;

  const TrackOption({
    required this.label,
    this.subtitle,
    this.labelMaxLines = 1,
    this.subtitleMaxLines = 1,
    this.badges = const <String>[],
    this.scrollLabel = false,
    this.scrollSubtitle = false,
  });
}

class TrackSelectorDialog {
  TrackSelectorDialog._();

  static Future<int?> show(
    BuildContext context, {
    required String title,
    required List<TrackOption> options,
    int? selectedIndex,
    Widget? footer,
    bool useRootNavigator = true,
  }) {
    return showStyledPlayerDialog<int>(
      context,
      title: title,
      showCancel: true,
      useRootNavigator: useRootNavigator,
      // The question box's width (H33): at the floor's type size a track's
      // detail line ("English - SRT - Default") needs the room, and the
      // Subtitles list is the same width as every other box a viewer is
      // asked something in.
      maxWidth: GlassDialogFrame.questionMaxWidth,
      // The footer rides along as the last row rather than sitting under the
      // list, so a long track list keeps the full height and the footer is
      // something you scroll down to instead of something in the way.
      builder: (dialogCtx) => ListView.builder(
        shrinkWrap: true,
        itemCount: options.length + (footer == null ? 0 : 1),
        itemBuilder: (_, i) => i == options.length
            ? footer!
            : _TrackRow(
                option: options[i],
                isSelected: selectedIndex == i,
                autofocus:
                    selectedIndex == i || (selectedIndex == null && i == 0),
                onTap: () => Navigator.pop(dialogCtx, i),
              ),
      ),
    );
  }
}

class _TrackRow extends StatefulWidget {
  final TrackOption option;
  final bool isSelected;
  final VoidCallback onTap;
  final bool autofocus;
  final bool dimmed;

  const _TrackRow({
    required this.option,
    required this.isSelected,
    required this.onTap,
    this.autofocus = false,
    this.dimmed = false,
  });

  @override
  State<_TrackRow> createState() => _TrackRowState();
}

class _TrackRowState extends State<_TrackRow> {
  final _focusNode = NamedFocusNode(debugLabel: 'track_selector_dialog.focusNode');
  bool _isFocused = false;

  /// How far a focused row may grow past its own edge: inside its side
  /// margin and the gap to the next row, so the list's clip never cuts it.
  static const double liftRoom = 8;

  /// The row's side margin inside the dialog. The words sit where they did
  /// (24 from the edge): 12 of margin and 12 of the row's own padding.
  static const double _margin = 12;

  static const double _radius = AppRadius.control;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      if (mounted && _isFocused != _focusNode.hasFocus) {
        setState(() => _isFocused = _focusNode.hasFocus);
      }
    });
    // The chosen track takes focus when the list opens. `autofocus` alone
    // lost to the dialog's own first-focus pass (`showFocusRestoringDialog`
    // puts focus on the first focusable thing in the box), so the list
    // opened on its first row, "Off" in the Subtitles list, and one press
    // of Select turned captions off. Asked again after that frame, so it is
    // the last request and wins; the first-focus pass then sees the box
    // already holds focus and stands down.
    if (widget.autofocus) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !_focusNode.hasFocus) _focusNode.requestFocus();
      });
    }
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Focus is [FocusLift], the app's one focus state, as on every other
    // question box and the record sheet: the row lifts and lights, and the
    // ring appears only when the viewer asked for one (Increase Contrast,
    // Button Shapes, Differentiate Without Colour, Focus Outline), in the
    // viewer's Focus Border Color. It was a 20% tint of that colour and
    // nothing else, so a viewer who cannot tell the tint from the ground saw
    // no focus at all (HIG audit 2026-10-05 H1; HIG Color, tvOS, "Avoid
    // using only color to indicate focus"). Shown for the remote and the
    // keyboard only, so a phone's tap does not leave a row lit.
    final focusVisible =
        InputModeTracker.showFocusVisuals(context, _isFocused);
    final labelColor = widget.dimmed
      ? Colors.white.withValues(alpha: 0.5)
      : Colors.white.withValues(alpha: focusVisible ? 1.0 : 0.8);
    final subtitleColor = widget.dimmed
      ? Colors.white.withValues(alpha: 0.35)
      : Colors.white.withValues(alpha: focusVisible ? 0.78 : 0.6);
    final labelStyle =
        TextStyle(fontSize: AppTypography.fontSizeMd, color: labelColor);
    final subtitleStyle =
        TextStyle(fontSize: AppTypography.fontSizeSm, color: subtitleColor);

    return Focus(
      focusNode: _focusNode,
      autofocus: widget.autofocus,
      onKeyEvent: (_, event) {
        if (event is KeyDownEvent &&
            (event.logicalKey == LogicalKeyboardKey.select ||
                event.logicalKey == LogicalKeyboardKey.enter)) {
          widget.onTap();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: MergeSemantics(
        child: Semantics(
          button: true,
          selected: widget.isSelected,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: _margin,
                vertical: 2,
              ),
              child: FocusLift(
                focused: focusVisible,
                radius: _radius,
                ringColor: viewerFocusColor(),
                maxGrowth: viewerFocusExpansion() ? liftRoom : 0,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24 - _margin,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: AppRadius.circular(_radius),
                  ),
                  child: Row(
                    children: [
                      if (widget.isSelected)
                        Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: Icon(Icons.check_circle, color: AppColorScheme.accent, size: 20),
                        )
                      else
                        const Padding(
                          padding: EdgeInsets.only(right: 12),
                          child: Icon(Icons.radio_button_unchecked, color: Colors.white38, size: 20),
                        ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (widget.option.scrollLabel)
                              MarqueeText(
                                text: widget.option.label,
                                style: labelStyle,
                              )
                            else
                              Text(
                                widget.option.label,
                                style: labelStyle,
                                maxLines: widget.option.labelMaxLines,
                                overflow:
                                    widget.option.labelMaxLines == 1
                                        ? TextOverflow.ellipsis
                                        : null,
                              ),
                            if (widget.option.subtitle != null)
                              (widget.option.scrollSubtitle
                                  ? MarqueeText(
                                      text: widget.option.subtitle!,
                                      style: subtitleStyle,
                                    )
                                  : Text(
                                      widget.option.subtitle!,
                                      style: subtitleStyle,
                                      maxLines: widget.option.subtitleMaxLines,
                                      overflow: TextOverflow.ellipsis,
                                    )),
                            if (widget.option.badges.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Wrap(
                                  spacing: 6,
                                  runSpacing: 6,
                                  children: widget.option.badges
                                      .map((badge) => _OptionBadge(
                                            label: badge,
                                            dimmed: widget.dimmed,
                                          ))
                                      .toList(growable: false),
                                ),
                              ),
                          ],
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

/// A pill under a track row, in the same shape as the audio quality badge so
/// the two read as the same kind of mark.
class _OptionBadge extends StatelessWidget {
  final String label;
  final bool dimmed;

  const _OptionBadge({required this.label, required this.dimmed});

  @override
  Widget build(BuildContext context) {
    final accent = AppColorScheme.accent;
    final alpha = dimmed ? 0.3 : 0.55;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: AppColorScheme.onSurface.withValues(alpha: 0.10),
        borderRadius: AppRadius.circular(11),
        border: Border.all(color: accent.withValues(alpha: alpha), width: 1),
      ),
      child: Text(
        label,
        // 12 elsewhere, the 16 px floor on Apple TV.
        style: TextStyle(
          fontSize: AppTypography.fontSizeXs,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.3,
          color: Color.alphaBlend(
            accent.withValues(alpha: dimmed ? 0.5 : 0.85),
            Colors.white,
          ),
        ),
      ),
    );
  }
}
