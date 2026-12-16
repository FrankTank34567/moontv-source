import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/models/recording_rule_options.dart';
import '../../screens/livetv/widgets/recording_manager_theme.dart';
import 'rule_matches_model.dart';

/// "What this matches" -- the panel that answers the owner's requirement that there
/// be a way to know what is going on, before a rule is armed and every time it
/// is looked at again.
///
/// Shape follows TIVO-DESIGN-PRINCIPLES.md §5: one vertical column read from
/// the couch, with status carried by a tiny fixed vocabulary of coloured dots
/// in one glyph position rather than by words. Three states only:
///
///   * green  -- this is what the rule is for
///   * amber  -- this records too, and probably was not meant
///   * hollow -- the sport qualifier holds this back
///
/// Nothing here is focusable. It is a statement about the rule, not a control,
/// so a D-pad walks straight past it to the next real option (§1: don't add
/// presses to a task).
///
/// **It is drawn to the app's shell, not to the Live TV video overlay's.**
/// the owner, 2026-09-11: *"the UI in the recording manager still doesnt match the
/// rest of the app."* This panel is the largest block on the recording options
/// screen and it was the last thing on it still wired to the overlay: every
/// colour was a literal `Colors.white` and every size came from
/// `LiveOverlayConstants.bodyFontSize`, which is 26pt because it is drawn over
/// full-bleed 1920x1080 video. Beside option rows set in [AppTypography] that
/// made the panel render bigger, whiter and in a different family from the
/// screen holding it. Both of those imports are gone: the panel now reads
/// [AppColorScheme] and [AppTypography], so the viewer's theme and their
/// font-size setting reach it the same way they reach every other screen.
class RuleMatchesPanel extends StatelessWidget {
  final RuleMatchPreview? preview;

  /// True while the search is in flight. Distinct from a null [preview], which
  /// means nothing has been asked yet.
  final bool loading;

  /// The rule's sport qualifier, for the "not football" wording.
  final SportFilter sport;

  /// What the qualifier actually does -- [RecordingRuleOptions.sportCaveat].
  /// Shown directly under the headline, because a viewer reading "Football"
  /// on the row above has just been told something the recorder cannot yet do.
  final String? caveat;

  final String Function(DateTime) formatTime;
  final DateTime nowLocal;

  const RuleMatchesPanel({
    super.key,
    required this.preview,
    required this.sport,
    required this.formatTime,
    required this.nowLocal,
    this.loading = false,
    this.caveat,
  });

  /// The panel's own two text styles.
  ///
  /// Getters, not `static final` fields. A `static final TextStyle` is built
  /// once when the class is first touched and keeps whatever colour the theme
  /// happened to have at that moment, so changing theme in Settings would
  /// leave this panel painted in the old one until the app restarted.
  static TextStyle get _headlineStyle => TextStyle(
        color: AppColorScheme.onSurface.withValues(alpha: 0.92),
        fontSize: AppTypography.fontSizeMd,
        fontWeight: FontWeight.w600,
        height: 1.3,
      );

  static TextStyle get _noteStyle => TextStyle(
        color: AppColorScheme.onSurface.withValues(alpha: 0.7),
        fontSize: AppTypography.fontSizeXs,
        height: 1.35,
      );

  @override
  Widget build(BuildContext context) {
    final p = preview;
    // One pane for the whole panel, so the viewer's glass theme reaches it
    // without a blur per listed airing.
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: SizedBox(
        width: double.infinity,
        child: recordingSurface(
          context,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  // TODO(l10n)
                  'What this matches',
                  style: TextStyle(
                    color: AppColorScheme.onSurface.withValues(alpha: 0.6),
                    fontSize: AppTypography.fontSizeXs,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 6),
                if (loading || p == null)
                  Text(
                    // TODO(l10n) -- never "loading", which reads as a spinner
                    // failure on a TV. This is a sentence about the rule.
                    loading ? 'Looking through the guide…' : 'Not checked yet.',
                    style: _headlineStyle,
                  )
                else ...[
                  Text(p.headline(), style: _headlineStyle),
                  if (caveat != null) ...[
                    const SizedBox(height: 6),
                    Text(caveat!, style: _noteStyle),
                  ],
                  if (p.wanted.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    for (final m in p.wanted)
                      _MatchRow(
                        match: m,
                        dotColor: AppColorScheme.recordingScheduled,
                        formatTime: formatTime,
                        nowLocal: nowLocal,
                        sport: sport,
                      ),
                    if (p.moreWanted > 0) _MoreLine(count: p.moreWanted),
                  ],
                  if (p.warningLine() != null) ...[
                    const SizedBox(height: 12),
                    // The whole reason this panel exists. Given its own tinted
                    // block so it can never read as more of the same list.
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(14, 10, 14, 4),
                      decoration: BoxDecoration(
                        color:
                            AppColorScheme.statusPending.withValues(alpha: 0.14),
                        borderRadius: AppRadius.circular(8),
                        border: Border(
                          left: BorderSide(
                            color: AppColorScheme.statusPending,
                            width: 4,
                          ),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            p.warningLine()!,
                            style: _headlineStyle.copyWith(
                              color: AppColorScheme.statusPending,
                            ),
                          ),
                          const SizedBox(height: 8),
                          for (final m in p.unintended)
                            _MatchRow(
                              match: m,
                              dotColor: AppColorScheme.statusPending,
                              formatTime: formatTime,
                              nowLocal: nowLocal,
                              sport: sport,
                              showReason: true,
                            ),
                          if (p.moreUnintended > 0)
                            _MoreLine(count: p.moreUnintended),
                        ],
                      ),
                    ),
                  ],
                  if (p.excludedLine(sport) != null) ...[
                    const SizedBox(height: 12),
                    Text(p.excludedLine(sport)!, style: _noteStyle),
                    const SizedBox(height: 6),
                    for (final m in p.excluded)
                      _MatchRow(
                        match: m,
                        dotColor: null,
                        formatTime: formatTime,
                        nowLocal: nowLocal,
                        sport: sport,
                        dimmed: true,
                      ),
                    if (p.moreExcluded > 0) _MoreLine(count: p.moreExcluded),
                  ],
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// "and 12 more" -- the display cap made visible, so a trimmed list never reads
/// as the whole answer.
class _MoreLine extends StatelessWidget {
  final int count;
  const _MoreLine({required this.count});

  @override
  Widget build(BuildContext context) => Padding(
        // The indent lines up under the titles rather than under the dots, and
        // it grows with them so the column stays a column at any text size.
        padding: EdgeInsets.only(
          left: scaledForText(context, 22),
          bottom: 8,
        ),
        child: Text(
          // TODO(l10n)
          'and $count more',
          style: TextStyle(
            color: AppColorScheme.onSurface.withValues(alpha: 0.6),
            fontSize: AppTypography.fontSizeXs,
          ),
        ),
      );
}

/// One airing: dot, then title, matchup, and when/where. Two lines, because a
/// guide row read from a sofa is a title and a time, not a paragraph.
class _MatchRow extends StatelessWidget {
  final RuleMatch match;
  final Color? dotColor;
  final String Function(DateTime) formatTime;
  final DateTime nowLocal;
  final SportFilter sport;
  final bool showReason;
  final bool dimmed;

  const _MatchRow({
    required this.match,
    required this.dotColor,
    required this.formatTime,
    required this.nowLocal,
    required this.sport,
    this.showReason = false,
    this.dimmed = false,
  });

  @override
  Widget build(BuildContext context) {
    final alpha = dimmed ? 0.55 : 1.0;
    final when = describeMatchWhen(match.startLocal, nowLocal, formatTime);
    final channel = match.channelLabel;
    // TODO(l10n)
    final second = channel == null ? when : '$when · $channel';
    final reason = showReason ? match.reason(sport) : null;
    final onSurface = AppColorScheme.onSurface;
    // The dot is a glyph in a text column, so it is sized like one: it grows
    // with the viewer's text size instead of shrinking away beside it.
    final dot = scaledForText(context, 10);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: scaledForText(context, 6), right: 12),
            child: Container(
              width: dot,
              height: dot,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: dotColor?.withValues(alpha: alpha),
                border: dotColor == null
                    ? Border.all(
                        color: onSurface.withValues(alpha: 0.45),
                        width: 2,
                      )
                    : null,
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  // The matchup is the part a viewer recognises ("the home state
                  // State at Ohio State"), so it leads when there is one and
                  // the generic sport title becomes the qualifier.
                  match.subtitle ?? match.title,
                  // Two lines rather than one: at a larger font size the
                  // programme's name is the thing that must survive, so the
                  // row grows and the title wraps instead of being ellipsed
                  // down to nothing.
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: onSurface.withValues(alpha: 0.95 * alpha),
                    fontSize: AppTypography.fontSizeSm,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  match.subtitle == null ? second : '${match.title} · $second',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: onSurface.withValues(alpha: 0.62 * alpha),
                    fontSize: AppTypography.fontSizeXs,
                  ),
                ),
                if (reason != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      reason,
                      style: TextStyle(
                        color: onSurface.withValues(alpha: 0.8),
                        fontSize: AppTypography.fontSizeXs,
                        height: 1.3,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
