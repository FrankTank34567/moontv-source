import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../input/remote_play.dart';
import '../../l10n/app_localizations.dart';
import '../../util/focus/key_event_utils.dart';
import '../../util/platform_detection.dart';
import '../mixins/focus_state_mixin.dart';
import 'focus/focus_lift.dart';
import 'item_status_dot.dart';

/// One row of the card-free LIST view (the owner, 2026-10-05: "a card-free LIST
/// option for Shows, Movies and Recordings that makes the big groupings easy
/// to read, on iPhone/iPad AND tvOS").
///
/// Words only: the title in a large weight, one line under it, and at the
/// end what a card would say in a badge (the status glyph, how many are new,
/// a tick when watched). The same row on the television (it takes focus,
/// lifts like every other focusable box, Select opens, a held Select or Play
/// does what the card's would) and on a phone or tablet (a tap opens, a
/// touch and hold opens the menu, and a visible chevron says it goes
/// somewhere).
///
/// Every row of a list is [extentFor] tall, so a long list can be a fixed
/// extent list (a letter jump lands on the line it means) and the row grows
/// with the viewer's text size rather than clipping.
class TitleListRow extends StatefulWidget {
  const TitleListRow({
    super.key,
    required this.title,
    required this.onTap,
    this.subtitle,
    this.status,
    this.statusLabel,
    this.countLabel,
    this.played = false,
    this.onLongPress,
    this.onFocus,
    this.onPlay,
    this.focusNode,
    this.onKeyEvent,
    this.autofocus = false,
  });

  final String title;
  final String? subtitle;

  /// The one status glyph a card would carry, and the server's words for it
  /// where it gave them (said by VoiceOver instead of the glyph's own).
  final ItemStatus? status;
  final String? statusLabel;

  /// A short count at the end ("12", "3 new"), or null.
  final String? countLabel;

  /// Watched: a tick at the end.
  final bool played;

  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final VoidCallback? onFocus;

  /// What the remote's Play button does on this row, or null for nothing.
  final VoidCallback? onPlay;

  final FocusNode? focusNode;
  final KeyEventResult Function(FocusNode node, KeyEvent event)? onKeyEvent;
  final bool autofocus;

  /// The title is held to two lines on a phone or tablet, one on the
  /// television (a row there is the width of the screen, and two reserved
  /// lines left four rows to a screen); a longer one ends in an ellipsis and
  /// is whole on the item's own page.
  static int get titleLines => PlatformDetection.isTV ? 1 : 2;

  static double _vPad() => PlatformDetection.isTV ? 12 : 10;
  static double _hPad() => PlatformDetection.isTV ? 24 : 16;

  static TextStyle titleStyleOf(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final base = (PlatformDetection.isTV ? theme.titleLarge : theme.titleMedium) ??
        const TextStyle(fontSize: 17);
    return base.copyWith(
      fontWeight: FontWeight.w600,
      color: AppColorScheme.onSurface,
      height: 1.25,
    );
  }

  static TextStyle subtitleStyleOf(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final base = theme.bodyMedium ?? const TextStyle(fontSize: 15);
    return base.copyWith(
      // 0.78 on the ground the lists sit on is above 4.5:1 for body text.
      color: AppColorScheme.onSurface.withValues(alpha: 0.78),
      height: 1.25,
    );
  }

  /// How tall every row of a list is at this text size: two title lines and
  /// one subtitle line, with the row's padding. Never under the 44 pt touch
  /// target, or 64 on the television.
  static double extentFor(BuildContext context, {bool hasSubtitle = true}) {
    final scaler = MediaQuery.textScalerOf(context);
    double line(TextStyle s) =>
        scaler.scale(s.fontSize ?? 15) * (s.height ?? 1.25) + 1;
    final titleBlock = line(titleStyleOf(context)) * titleLines;
    final sub = hasSubtitle ? 2 + line(subtitleStyleOf(context)) : 0.0;
    final content = titleBlock + sub + _vPad() * 2;
    return math.max(PlatformDetection.isTV ? 64.0 : 44.0, content);
  }

  /// The gap between two rows.
  static const double gap = 6;

  /// What VoiceOver says for a row.
  static String semanticLabelFor({
    required String title,
    String? subtitle,
    String? status,
    String? count,
    bool played = false,
    String? playedWord,
  }) =>
      [
        title,
        if (subtitle != null && subtitle.trim().isNotEmpty) subtitle.trim(),
        if (count != null && count.trim().isNotEmpty) count.trim(),
        if (status != null && status.trim().isNotEmpty) status.trim(),
        if (played && playedWord != null) playedWord,
      ].join(', ');

  @override
  State<TitleListRow> createState() => _TitleListRowState();
}

class _TitleListRowState extends State<TitleListRow> with FocusStateMixin {
  final _select = LongPressSelectKeyHandler();

  @override
  void dispose() {
    _select.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final titleStyle = TitleListRow.titleStyleOf(context);
    final subtitleStyle = TitleListRow.subtitleStyleOf(context);
    final status = widget.status;
    final statusWords = status == null
        ? null
        : (widget.statusLabel ?? ItemStatusDot.labelFor(context, status));
    final label = TitleListRow.semanticLabelFor(
      title: widget.title,
      subtitle: widget.subtitle,
      status: statusWords,
      count: widget.countLabel,
      played: widget.played,
      playedWord: AppLocalizations.of(context).watched,
    );
    final touch = !PlatformDetection.isTV;
    final row = Padding(
      padding: EdgeInsets.symmetric(
        horizontal: TitleListRow._hPad(),
        vertical: TitleListRow._vPad(),
      ),
      child: Row(
        children: [
          if (status != null) ...[
            ItemStatusDot(status: status, semanticLabel: widget.statusLabel),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  maxLines: TitleListRow.titleLines,
                  overflow: TextOverflow.ellipsis,
                  style: titleStyle,
                ),
                if (widget.subtitle != null && widget.subtitle!.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    widget.subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: subtitleStyle,
                  ),
                ],
              ],
            ),
          ),
          if (widget.countLabel != null && widget.countLabel!.isNotEmpty) ...[
            const SizedBox(width: 12),
            Text(widget.countLabel!, style: subtitleStyle),
          ],
          if (widget.played) ...[
            const SizedBox(width: 12),
            Icon(
              Icons.check_circle,
              size: subtitleStyle.fontSize! * 1.2,
              color: AppColorScheme.accent,
            ),
          ],
          if (touch) ...[
            const SizedBox(width: 8),
            Icon(
              Icons.chevron_right,
              color: AppColorScheme.onSurface.withValues(alpha: 0.5),
            ),
          ],
        ],
      ),
    );
    return RemotePlayTarget(
      onPlay: widget.onPlay,
      child: Semantics(
        button: true,
        label: label,
        excludeSemantics: true,
        onTap: widget.onTap,
        onLongPress: widget.onLongPress,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) => setHovered(true),
          onExit: (_) => setHovered(false),
          child: Focus(
            focusNode: widget.focusNode,
            autofocus: widget.autofocus,
            onFocusChange: (has) {
              setFocused(has);
              if (has) widget.onFocus?.call();
            },
            onKeyEvent: (node, event) {
              final own = widget.onKeyEvent?.call(node, event);
              if (own != null && own != KeyEventResult.ignored) return own;
              return _select.handleKeyEvent(
                event,
                onTap: widget.onTap,
                onLongPress: widget.onLongPress ?? () {},
                stillHeld: () => mounted && node.hasFocus,
              );
            },
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: widget.onTap,
              onLongPress: widget.onLongPress,
              onSecondaryTap: widget.onLongPress,
              child: FocusLift(
                focused: showFocusBorder && PlatformDetection.isTV,
                card: true,
                radius: 12,
                maxGrowth: 6,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColorScheme.onSurface.withValues(
                      alpha: showFocusBorder ? 0.12 : 0.06,
                    ),
                    borderRadius: AppRadius.circular(12),
                  ),
                  child: row,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The heading over one grouping of a list (a genre, "TV Series", "Sports"):
/// larger and heavier than a row's title, with how many are in it, so the
/// groupings are what the eye finds first.
class TitleListSectionHeader extends StatelessWidget {
  const TitleListSectionHeader({
    super.key,
    required this.title,
    this.count,
    this.note,
    this.padding = EdgeInsets.zero,
  });

  final String title;
  final int? count;
  final String? note;
  final EdgeInsetsGeometry padding;

  static TextStyle styleOf(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final base = (PlatformDetection.isTV ? theme.headlineSmall : theme.titleLarge) ??
        const TextStyle(fontSize: 22);
    return base.copyWith(
      fontWeight: FontWeight.w700,
      color: AppColorScheme.onSurface,
      height: 1.2,
    );
  }

  @override
  Widget build(BuildContext context) {
    final style = styleOf(context);
    final countStyle = TitleListRow.subtitleStyleOf(context);
    return Padding(
      padding: padding,
      child: Semantics(
        header: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.end,
              spacing: 10,
              children: [
                Text(title, style: style),
                if (count != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: Text('$count', style: countStyle),
                  ),
              ],
            ),
            if (note != null && note!.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(note!, style: countStyle),
            ],
          ],
        ),
      ),
    );
  }
}

/// The words of the Grid/List switch. TODO(l10n): literals until the next
/// gen-l10n pass, as RecentlyDeletedWords.
abstract final class ViewModeWords {
  static const String showAsList = 'Show as list';
  static const String showAsGrid = 'Show as grid';
  static const String list = 'List';
  static const String grid = 'Grid';
}
