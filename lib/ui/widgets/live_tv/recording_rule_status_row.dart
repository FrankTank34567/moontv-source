import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/recording_rule_options.dart';
import '../../../data/viewmodels/series_rule_controller.dart';
import '../../../util/focus/key_event_utils.dart';
import '../../mixins/focus_state_mixin.dart';
import '../../screens/livetv/recording_options_screen.dart';
import '../focus/focus_lift.dart';
import '../../../data/services/unified_search_presence.dart';

/// The single status line a show page carries so the viewer can answer "is it
/// recording, which episodes, from where?" without pressing anything
/// (TIVO-DESIGN-PRINCIPLES.md §4 -- build the screen that shows what it did),
/// and act on the answer with one press either way.
///
/// One glyph in a fixed position from the existing status vocabulary
/// (`ProgramRecordingStatus`): the half-filled circle = a standing rule covers
/// every episode, the empty circle = nothing is recording it. Shape first,
/// colour never the only signal (§5). Icons, not the two bare circle
/// characters they used to be: a bare character reaches a screen reader as
/// that character with no name, and neither is promised to exist in the tvOS
/// system font (the same change `recording_rule_row.dart` made).
///
/// Focus is lift and illumination ([FocusLift]), with the ring only when the
/// viewer asked for one, in their own colour, arriving in one frame under
/// Reduce Motion. It used to be an accent tint with a ring on every focus over
/// a fixed 140 ms.
///
/// **Selecting it does the obvious thing.** When a rule exists it opens
/// [RecordingOptionsScreen], the same one editor every other door leads to.
/// When none exists it MAKES one, on the defaults, without putting a
/// configuration screen in front of anyone. the owner, 2026-09-11: *"a show page
/// overview page should have a spot to request a (standing rule for the show)
/// or enter the recording manager entry for the show button."* The word he
/// used for the first half is a product name, so it is not repeated here and
/// it never reaches the screen.
///
/// Before this the row was hard-wired to `options: null`, so every series
/// claimed it was not recording, and `onTap` was null unless it WAS recording,
/// which is the one case where a press had nothing to add.
///
/// Strings are plain English literals for now (TODO(l10n)).
class RecordingRuleStatusRow extends StatefulWidget {
  /// The show's title. It is both what the editor is titled with and the key
  /// the standing rule is found by.
  final String title;

  /// Supplies the rule. Left null the row builds its own from the app's one
  /// client, which is what the show pages do: they render this as a single
  /// additive line and have no rule of their own to hand down.
  final SeriesRuleController? controller;

  const RecordingRuleStatusRow({
    super.key,
    required this.title,
    this.controller,
  });

  @override
  State<RecordingRuleStatusRow> createState() => _RecordingRuleStatusRowState();
}

class _RecordingRuleStatusRowState extends State<RecordingRuleStatusRow>
    with FocusStateMixin {
  late final SeriesRuleController _rule;
  late final bool _ownsController;
  Timer? _messageTimer;

  @override
  void initState() {
    super.initState();
    final supplied = widget.controller;
    _ownsController = supplied == null;
    _rule = supplied ??
        SeriesRuleController(
          GetIt.instance<MediaServerClient>(),
          widget.title,
        );
    _rule.addListener(_onChanged);
    if (_ownsController) unawaited(_rule.load());
  }

  void _onChanged() {
    if (!mounted) return;
    setState(() {});
    if (_rule.message != null) {
      _messageTimer?.cancel();
      _messageTimer = Timer(const Duration(seconds: 6), () {
        if (mounted) _rule.clearMessage();
      });
    }
  }

  @override
  void dispose() {
    _messageTimer?.cancel();
    _rule.removeListener(_onChanged);
    if (_ownsController) _rule.dispose();
    super.dispose();
  }

  /// One press. Which of the two things it does depends only on whether there
  /// is a rule, and both of them are real.
  Future<void> _press() async {
    if (_rule.isBusy) return;
    switch (_rule.state) {
      case SeriesRuleState.loading:
      case SeriesRuleState.creating:
      case SeriesRuleState.unavailable:
        return;
      case SeriesRuleState.none:
        await _rule.create();
      case SeriesRuleState.found:
        await _openEditor();
    }
  }

  Future<void> _openEditor() async {
    var current = _rule.options;
    if (current == null) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => RecordingOptionsScreen(
          title: widget.title,
          options: current!,
          onChanged: (updated) {
            final previous = current!;
            current = updated;
            unawaited(_rule.applyOptions(previous, updated));
          },
          // The editor runs its own confirmation before this fires, so there
          // is no second dialog here: one question, asked once.
          onStopRecording: () => unawaited(_rule.stopRecording()),
        ),
      ),
    );
    // Re-read rather than trusting the writes, and it also picks up a delete.
    if (mounted) await _rule.load();
  }

  /// The line, which always says what is true right now and never what a press
  /// is about to make true.
  // TODO(l10n)
  String get _line {
    final message = _rule.message;
    if (message != null) return message;
    switch (_rule.state) {
      case SeriesRuleState.loading:
        return 'Checking…';
      case SeriesRuleState.creating:
        return 'Setting that up…';
      case SeriesRuleState.unavailable:
        return _rule.blockedReason ??
            "Recording a show by name isn't set up here yet.";
      case SeriesRuleState.none:
        return '${RecordingRuleOptions.notRecordingLine}. Select to record '
            'every episode.';
      case SeriesRuleState.found:
        return _rule.options?.summaryLine(subject: widget.title) ??
            RecordingRuleOptions.notRecordingLine;
    }
  }

  bool get _actionable =>
      _rule.state == SeriesRuleState.none ||
      _rule.state == SeriesRuleState.found;

  static const double _radius = 8;

  /// How far the line may lift past its own edge. It is one line of text on
  /// a show page, as wide as its sentence, with the page's other rows close
  /// above and below; the full control lift on a long sentence would paint
  /// over them. With Card Focus Expansion off it lights without growing.
  static const double _liftRoom = 8;

  @override
  Widget build(BuildContext context) {
    final recording = _rule.state == SeriesRuleState.found;
    final glyph = recording ? Icons.contrast_rounded : Icons.circle_outlined;
    final glyphLabel = recording
        // TODO(l10n)
        ? 'Recording every episode'
        : 'Not recording';
    final textTheme = Theme.of(context).textTheme;
    final lineStyle = textTheme.bodyMedium ?? const TextStyle();

    return Focus(
      // Always a traversal stop. A row that draws the same chrome as its
      // pressable twin but refuses focus is a dead end: the highlight skips
      // it and the viewer cannot tell why. Select simply does nothing while
      // the row is checking or setting up.
      canRequestFocus: true,
      onFocusChange: setFocused,
      // Select from a remote, not just a click. The row used to have no key
      // handling at all, so on a TV it was a line of text that focus could
      // land on and nothing more.
      onKeyEvent: (_, event) => _actionable
          ? handleOneShotSelect(event, () => unawaited(_press()))
          : KeyEventResult.ignored,
      child: MouseRegion(
        onEnter: (_) => setHovered(true),
        onExit: (_) => setHovered(false),
        cursor: _actionable ? SystemMouseCursors.click : MouseCursor.defer,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _actionable ? () => unawaited(_press()) : null,
          child: FocusLift(
            focused: showFocusBorder,
            radius: _radius,
            maxGrowth: cardFocusExpansion ? _liftRoom : 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Opacity(
                opacity: _rule.isBusy ? 0.5 : 1,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      glyph,
                      semanticLabel: glyphLabel,
                      size: MediaQuery.textScalerOf(context).scale(
                        (lineStyle.fontSize ?? AppTypography.fontSizeMd) + 2,
                      ),
                      color: recording
                          ? AppColorScheme.recordingScheduled
                          : AppColorScheme.onBackground.withValues(alpha: 0.55),
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Text(
                        _line,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: lineStyle.copyWith(
                          color: AppColorScheme.onBackground
                              .withValues(alpha: recording ? 0.95 : 0.65),
                          fontWeight:
                              recording ? FontWeight.w600 : FontWeight.w400,
                          // At least the TV floor, whatever the theme's body
                          // style says.
                          fontSize: _atLeastFloor(lineStyle.fontSize),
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

  static double _atLeastFloor(double? size) {
    final s = size ?? AppTypography.fontSizeMd;
    return s < AppTypography.fontSizeSm ? AppTypography.fontSizeSm : s;
  }
}

/// Detail-screen wrapper: the status row for a series, and literally nothing
/// for anything that cannot carry a standing rule. Kept separate so a show
/// page's build is a single additive line.
class SeriesRecordingStatusRow extends StatelessWidget {
  /// The Jellyfin item type (`'Series'`, `'Season'`, `'Movie'`, ...).
  final String? itemType;
  final String title;

  /// Supplied only by a caller that already has one (tests). The show pages
  /// leave it null and the row builds its own.
  final SeriesRuleController? controller;

  const SeriesRecordingStatusRow({
    super.key,
    required this.itemType,
    required this.title,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    if (itemType != 'Series') return const SizedBox.shrink();
    // Recording a show by name is the household server's: a plain Jellyfin
    // has no such thing, and the row could only say "isn't set up here" on
    // every show page, so it is not drawn there (2026-11-14, the stock-server
    // test). Until the server has answered, and on every household server,
    // it is drawn as before.
    if (controller == null && !UnifiedSearchPresence.activeOffered) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      // Keyed by title so navigating from one show to another rebuilds the row
      // against the new show instead of leaving the previous one's answer on
      // screen while it reloads.
      child: RecordingRuleStatusRow(
        key: ValueKey<String>('seriesRule:$title'),
        title: title,
        controller: controller,
      ),
    );
  }
}
