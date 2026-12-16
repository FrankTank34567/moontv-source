import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../playback/end_of_show.dart';
import '../../util/download_utils.dart' show formatBytes;
import '../../util/focus/named_focus_node.dart';
import '../screens/livetv/widgets/live_tv_confirm_dialog.dart';
import '../sound/app_sounds.dart';
import 'adaptive/glass_dialog_frame.dart';

/// Every word the end-of-show list puts on the screen (2026-12-06).
///
/// the owner: "the delete it after watching feature should enumerate all episodes
/// watched and offer a delete just this one or all watched buttons", and
/// "There should also be some sort of delete nothing button".
///
/// Plain words, as [EndOfShowWords]; nothing here names a part of the system.
/// TODO(l10n): move to app_en.arb when no other branch is adding ARB keys.
abstract final class EndOfShowListWords {
  /// The deliberate "keep everything" answer: first, and it holds focus.
  /// the owner's own words ("some sort of delete nothing button"), so it reads as
  /// the counterpart of the two Delete answers beside it.
  static const String deleteNothing = 'Delete nothing';
  static const String keepWatching = 'Keep watching';
  static const String deleteThis = 'Delete just this one';

  /// "Delete all watched (4 episodes, 5.2 GB)": the count includes the one
  /// just watched.
  static String deleteAll(int count, int bytes) =>
      'Delete all watched (${episodes(count)}, ${formatBytes(bytes)})';

  static String episodes(int n) => n == 1 ? '1 episode' : '$n episodes';

  static const String ended = 'This episode has ended.';
  static const String nearEnd = 'You are near the end of this episode.';
  static const String kept = 'It is marked to keep until you delete it.';
  static const String question =
      'Delete just this one, all the watched episodes below, or nothing?';

  static const String watchedHeading = "Watched and still here";
  static const String heldHeading = 'Watched, but staying';
  static const String heldExplained =
      'Delete all watched leaves these alone, because somebody else still '
      'wants them or they cannot go right now.';
  static const String thisOne = 'this one';

  /// Where deleted ones go, said before anyone presses.
  static const String whereTheyGo =
      'Deleted episodes go to Recently Deleted. You can get them back from '
      'there until room is needed.';

  static String moreThanOnce(int max, int all) =>
      'Delete all watched takes the first $max of these $all now; the rest '
      'can go next time.';

  // ---- after "Delete all watched" ------------------------------------------

  /// What went, this episode included.
  static String allGone(String title, int n) {
    final what = n == 1 ? '1 watched episode' : '$n watched episodes';
    final name = title.trim().isEmpty ? '' : '"${title.trim()}": ';
    return '$name$what went to Recently Deleted. You can get '
        '${n == 1 ? 'it' : 'them'} back from there until room is needed.';
  }

  static const String stillGoing =
      'The others are still being deleted. That can take a few minutes; what '
      'has gone so far is in Recently Deleted.';

  static String stayed(int n) => n == 1
      ? '1 stayed: somebody started watching it, or it could not go right now.'
      : '$n stayed: somebody started watching them, or they could not go '
            'right now.';

  static String failed(int n) => n == 1
      ? '1 could not be deleted right now.'
      : '$n could not be deleted right now.';

  static const String othersUnreached =
      'The other episodes could not be deleted right now. They are still '
      'here.';

  // ---- the end of a season (library and delivered shows, 2026-12-06) -----

  /// The heading at the end of a season.
  static String seasonFinished(int? season) =>
      season == null ? 'Season finished' : 'Season $season finished';

  static String seasonLine(EndOfShowOffer offer) {
    final show = offer.title.trim();
    final which = offer.season == null
        ? 'this season'
        : 'season ${offer.season}';
    final of = show.isEmpty ? which : '$which of $show';
    return offer.trigger == EndOfShowTrigger.ended
        ? 'That was the last episode of $of here.'
        : 'You are near the end of the last episode of $of here.';
  }

  /// Said when the next episode plays by itself if nobody answers.
  static String autoContinue(Duration after) {
    final s = after.inSeconds;
    return 'If you choose nothing, the next episode starts in '
        '${s == 1 ? '1 second' : '$s seconds'} and nothing is deleted.';
  }

  /// "S1 E3" for the eye.
  static String number(int? season, int? episode) {
    if (season == null && episode == null) return '';
    if (season == null) return 'E$episode';
    if (episode == null) return 'S$season';
    return 'S$season E$episode';
  }

  /// "Season 1, episode 3" for VoiceOver.
  static String spokenNumber(int? season, int? episode) {
    if (season == null && episode == null) return '';
    if (season == null) return 'Episode $episode';
    if (episode == null) return 'Season $season';
    return 'Season $season, episode $episode';
  }

  /// The whole message under the heading, in reading order.
  static String message(EndOfShowOffer offer, EndOfShowWatchedPreview list) => [
    if (offer.seasonEnd)
      seasonLine(offer)
    else
      offer.trigger == EndOfShowTrigger.ended ? ended : nearEnd,
    if (offer.kept) kept,
    if ((list.thisEpisode?.note ?? '').isNotEmpty) list.thisEpisode!.note!,
    question,
  ].join(' ');
}

/// One row of the list, as it is drawn and as VoiceOver reads it.
@immutable
class EndOfShowListRow {
  const EndOfShowListRow({
    required this.itemId,
    required this.name,
    this.season,
    this.episode,
    this.sizeBytes = 0,
    this.isThis = false,
    this.reason,
  });

  final String itemId;
  final String name;
  final int? season;
  final int? episode;
  final int sizeBytes;
  final bool isThis;

  /// Why it stays (held rows only).
  final String? reason;

  String get spoken => [
    EndOfShowListWords.spokenNumber(season, episode),
    if (name.isNotEmpty) name,
    if (sizeBytes > 0) formatBytes(sizeBytes),
    if (isThis) EndOfShowListWords.thisOne,
    if ((reason ?? '').isNotEmpty) reason!,
  ].where((s) => s.isNotEmpty).join(', ');
}

/// The rows "Delete all watched" takes (the one just watched first) and the
/// watched ones that stay.
({List<EndOfShowListRow> going, List<EndOfShowListRow> held}) endOfShowRows(
  EndOfShowWatchedPreview list,
) {
  final t = list.thisEpisode;
  final going = <EndOfShowListRow>[
    if (t != null)
      EndOfShowListRow(
        itemId: t.itemId,
        name: t.name,
        season: t.season,
        episode: t.episode,
        sizeBytes: t.sizeBytes,
        isThis: true,
      ),
    for (final e in list.batch)
      EndOfShowListRow(
        itemId: e.itemId,
        name: e.name,
        season: e.season,
        episode: e.episode,
        sizeBytes: e.sizeBytes,
      ),
  ];
  final held = [
    for (final h in list.held)
      EndOfShowListRow(
        itemId: h.itemId,
        name: h.name,
        season: h.season,
        episode: h.episode,
        sizeBytes: h.sizeBytes,
        reason: h.reason,
      ),
  ];
  return (going: going, held: held);
}

/// How many episodes "Delete all watched" deletes, and their size: the one
/// just watched and the batch.
({int count, int bytes}) endOfShowAllSize(EndOfShowWatchedPreview list) {
  final t = list.thisEpisode;
  final batch = list.batch;
  return (
    count: batch.length + (t == null ? 0 : 1),
    bytes: batch.fold<int>(0, (a, e) => a + e.sizeBytes) + (t?.sizeBytes ?? 0),
  );
}

/// The end-of-show question with the list (2026-12-06).
///
/// Answers, in this order: **Delete nothing** (it holds focus), Keep
/// watching (after a Back press only), **Delete just this one**, **Delete all
/// watched (N episodes, X GB)** (only when there is more than this one to
/// take). The safe answer comes first and holds focus, as every question box
/// of the app does ([LiveTvConfirmDialog]; the owner 2026-12-04 on the Look sheet:
/// "Stay on Cancel"), which is also where Apple's Human Interface Guidelines
/// put it in a row of buttons ("Cancel buttons are typically on the leading
/// side of a row", Alerts). Back, or a press off the box, answers null, which
/// the caller reads as Delete nothing.
///
/// The list is the episodes of the show this profile has watched that are
/// still here: first what "Delete all watched" takes (the one just watched,
/// marked "this one"), then what it leaves, each with why. Every row takes
/// focus, so the remote can move through a long list and VoiceOver reads
/// each row whole; Select on a row does nothing.
class EndOfShowWatchedSheet extends StatefulWidget {
  const EndOfShowWatchedSheet({
    super.key,
    required this.offer,
    required this.list,
    required this.onAnswer,
    this.autoAnswerAfter,
  });

  final EndOfShowOffer offer;
  final EndOfShowWatchedPreview list;
  final ValueChanged<EndOfShowChoice> onAnswer;

  /// On the way to the next episode with autoplay on (2026-12-06): with no
  /// answer by then the sheet answers Delete nothing by itself, so playing
  /// on is what autoplay would have done. Any press or touch on the sheet
  /// stops the clock: a viewer reading the list is never hurried. Null
  /// waits for an answer (and always under VoiceOver: the host passes null).
  final Duration? autoAnswerAfter;

  static const double maxWidth = 720;

  @override
  State<EndOfShowWatchedSheet> createState() => _EndOfShowWatchedSheetState();
}

class _EndOfShowWatchedSheetState extends State<EndOfShowWatchedSheet> {
  /// "Delete nothing". Asked for after the dialog's own first-focus grant
  /// (`RequestInitialFocus`, which takes the first thing in reading order:
  /// here a row of the list), so the safe answer, not a row, holds the ring
  /// when the sheet opens.
  final FocusNode _nothing = NamedFocusNode(
    debugLabel: 'end-of-show delete nothing',
  );

  Timer? _clock;

  /// The sheet answers once. The caller pops on an answer, and the sheet
  /// stays mounted through the close animation: without this a second
  /// answer (the clock running out just after a Select, or a second press)
  /// would pop again, and the second pop takes the player with it.
  bool _answered = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _nothing.context != null) _nothing.requestFocus();
    });
    final after = widget.autoAnswerAfter;
    if (after != null && after > Duration.zero) {
      _clock = Timer(after, () {
        _clock = null;
        _answer(EndOfShowChoice.keep);
      });
    }
  }

  /// Every answer comes through here: the clock stops first (an answer
  /// button handles Select itself, so the sheet's own key watcher never sees
  /// it), and only the first answer reaches the caller, and only while the
  /// sheet is still the top route.
  void _answer(EndOfShowChoice choice, [VoidCallback? sound]) {
    _clock?.cancel();
    _clock = null;
    if (_answered || !mounted) return;
    // Already on its way out without an answer (Back, or a press off the
    // box, answers null through the route itself): nothing more to say.
    if (ModalRoute.of(context)?.isCurrent == false) return;
    _answered = true;
    sound?.call();
    widget.onAnswer(choice);
  }

  /// The viewer is here: the clock stops and its line goes.
  void _stopClock() {
    if (_clock == null) return;
    _clock?.cancel();
    _clock = null;
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _clock?.cancel();
    _nothing.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final offer = widget.offer;
    final list = widget.list;
    final rows = endOfShowRows(list);
    final all = endOfShowAllSize(list);
    final ink = AppColorScheme.onSurface;
    final heading = TextStyle(
      color: ink,
      fontSize: AppTypography.fontSizeMd,
      fontWeight: FontWeight.w600,
    );
    final body = TextStyle(
      color: ink.withValues(alpha: 0.85),
      fontSize: AppTypography.fontSizeMd,
      height: 1.4,
    );
    final actions = <LiveTvDialogAction>[
      LiveTvDialogAction(
        label: EndOfShowListWords.deleteNothing,
        onPressed: () => _answer(EndOfShowChoice.keep, AppSounds.back),
      ),
      if (offer.offersKeepWatching)
        LiveTvDialogAction(
          label: EndOfShowListWords.keepWatching,
          onPressed: () =>
              _answer(EndOfShowChoice.keepWatching, AppSounds.back),
        ),
      LiveTvDialogAction(
        label: EndOfShowListWords.deleteThis,
        destructive: true,
        onPressed: () => _answer(EndOfShowChoice.delete, AppSounds.chose),
      ),
      if (list.offersAll)
        LiveTvDialogAction(
          label: EndOfShowListWords.deleteAll(all.count, all.bytes),
          destructive: true,
          onPressed: () =>
              _answer(EndOfShowChoice.deleteAllWatched, AppSounds.chose),
        ),
    ];
    return Focus(
      // any key the sheet's own answers and rows let through, and any touch,
      // stops the clock; nothing is handled here
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: (_, _) {
        _stopClock();
        return KeyEventResult.ignored;
      },
      child: Listener(
        onPointerDown: (_) => _stopClock(),
        child: _frame(
          context,
          actions: actions,
          rows: rows,
          all: all,
          ink: ink,
          heading: heading,
          body: body,
        ),
      ),
    );
  }

  Widget _frame(
    BuildContext context, {
    required List<LiveTvDialogAction> actions,
    required ({List<EndOfShowListRow> going, List<EndOfShowListRow> held}) rows,
    required ({int count, int bytes}) all,
    required Color ink,
    required TextStyle heading,
    required TextStyle body,
  }) {
    final narrow = MediaQuery.sizeOf(context).width < 600;
    return GlassDialogFrame(
      maxWidth: EndOfShowWatchedSheet.maxWidth,
      // a phone: the width goes to the words and the answers
      insetPadding: narrow
          ? const EdgeInsets.symmetric(horizontal: 16, vertical: 24)
          : null,
      padding: narrow
          ? const EdgeInsets.fromLTRB(20, 20, 20, 16)
          : const EdgeInsets.fromLTRB(28, 24, 28, 20),
      child: LayoutBuilder(
        builder: (context, box) => _body(
          context,
          answersMax: box.maxHeight.isFinite
              ? box.maxHeight * 0.6
              : double.infinity,
          ink: ink,
          heading: heading,
          body: body,
          rows: rows,
          all: all,
          actions: actions,
        ),
      ),
    );
  }

  Widget _body(
    BuildContext context, {
    required double answersMax,
    required Color ink,
    required TextStyle heading,
    required TextStyle body,
    required ({List<EndOfShowListRow> going, List<EndOfShowListRow> held}) rows,
    required ({int count, int bytes}) all,
    required List<LiveTvDialogAction> actions,
  }) {
    final offer = widget.offer;
    final list = widget.list;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GlassDialogTitle(
          offer.seasonEnd
              ? EndOfShowListWords.seasonFinished(offer.season)
              : offer.title.isEmpty
              ? (list.title.isEmpty ? 'End of the episode' : list.title)
              : offer.title,
          style: TextStyle(
            color: ink,
            fontSize: AppTypography.fontSizeXl,
            fontWeight: FontWeight.w600,
            height: 1.3,
          ),
        ),
        const SizedBox(height: AppSpacing.spaceMd),
        Flexible(
          child: SingleChildScrollView(
            key: const ValueKey('end-of-show-list'),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(EndOfShowListWords.message(offer, list), style: body),
                const SizedBox(height: AppSpacing.spaceMd),
                Semantics(
                  header: true,
                  child: Text(
                    '${EndOfShowListWords.watchedHeading} '
                    '(${EndOfShowListWords.episodes(all.count)}, '
                    '${formatBytes(all.bytes)})',
                    style: heading,
                  ),
                ),
                for (final r in rows.going) _ListRow(row: r),
                if (list.episodes.length > list.batch.length)
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.spaceSm),
                    child: Text(
                      EndOfShowListWords.moreThanOnce(
                        list.batch.length,
                        list.episodes.length,
                      ),
                      style: body,
                    ),
                  ),
                if (rows.held.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.spaceMd),
                  Semantics(
                    header: true,
                    child: Text(
                      '${EndOfShowListWords.heldHeading} '
                      '(${list.heldTotal})',
                      style: heading,
                    ),
                  ),
                  Text(EndOfShowListWords.heldExplained, style: body),
                  for (final r in rows.held) _ListRow(row: r),
                ],
                const SizedBox(height: AppSpacing.spaceMd),
                Text(EndOfShowListWords.whereTheyGo, style: body),
                if (_clock != null && widget.autoAnswerAfter != null) ...[
                  const SizedBox(height: AppSpacing.spaceSm),
                  Text(
                    EndOfShowListWords.autoContinue(widget.autoAnswerAfter!),
                    key: const ValueKey('end-of-show-auto-continue'),
                    style: body,
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.spaceLg),
        // The answers never push the sheet off a small phone at a large
        // text size: they take what they need up to most of the sheet, and
        // scroll within that only when they cannot fit (the television and
        // a usual phone never do). The list has the rest.
        ConstrainedBox(
          constraints: BoxConstraints(maxHeight: answersMax),
          child: SingleChildScrollView(
            child: Align(
              alignment: Alignment.centerRight,
              child: Wrap(
                alignment: WrapAlignment.end,
                spacing: AppSpacing.spaceMd,
                runSpacing: AppSpacing.spaceSm,
                children: [
                  for (var i = 0; i < actions.length; i++)
                    LiveTvDialogButton(
                      action: actions[i],
                      autofocus: i == 0,
                      focusNode: i == 0 ? _nothing : null,
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// One episode: number, name and size on a line, the reason under it for
/// one that stays. Takes focus (so the remote can move down a long list) and
/// lights when it has it; VoiceOver reads it as one sentence.
class _ListRow extends StatefulWidget {
  const _ListRow({required this.row});

  final EndOfShowListRow row;

  @override
  State<_ListRow> createState() => _ListRowState();
}

class _ListRowState extends State<_ListRow> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final r = widget.row;
    final ink = AppColorScheme.onSurface;
    final number = EndOfShowListWords.number(r.season, r.episode);
    final line = [
      if (number.isNotEmpty) number,
      if (r.name.isNotEmpty) r.name,
      if (r.isThis) '(${EndOfShowListWords.thisOne})',
    ].join('  ');
    return Focus(
      key: ValueKey('end-of-show-row-${r.itemId}'),
      onFocusChange: (f) {
        if (_focused != f && mounted) setState(() => _focused = f);
      },
      // Select on a row is not an answer: only the buttons answer.
      onKeyEvent: (_, event) =>
          event.logicalKey == LogicalKeyboardKey.select ||
              event.logicalKey == LogicalKeyboardKey.enter
          ? KeyEventResult.handled
          : KeyEventResult.ignored,
      child: Semantics(
        label: r.spoken,
        excludeSemantics: true,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          margin: const EdgeInsets.symmetric(vertical: 2),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.spaceSm,
            vertical: AppSpacing.spaceXs,
          ),
          decoration: BoxDecoration(
            borderRadius: AppRadius.circular(AppRadius.control),
            color: _focused ? ink.withValues(alpha: 0.14) : Colors.transparent,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      line,
                      style: TextStyle(
                        color: ink,
                        fontSize: AppTypography.fontSizeMd,
                        fontWeight: r.isThis ? FontWeight.w600 : null,
                      ),
                    ),
                  ),
                  if (r.sizeBytes > 0) ...[
                    const SizedBox(width: AppSpacing.spaceMd),
                    Text(
                      formatBytes(r.sizeBytes),
                      style: TextStyle(
                        color: ink.withValues(alpha: 0.7),
                        fontSize: AppTypography.fontSizeMd,
                      ),
                    ),
                  ],
                ],
              ),
              if ((r.reason ?? '').isNotEmpty)
                Text(
                  r.reason!,
                  style: TextStyle(
                    color: ink.withValues(alpha: 0.7),
                    fontSize: AppTypography.fontSizeSm,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
