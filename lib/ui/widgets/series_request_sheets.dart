import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../data/repositories/unified_search_repository.dart';
import '../../data/utils/house_space_words.dart';
import '../../l10n/app_localizations.dart';
import '../../l10n/current_app_localizations.dart';
import '../screens/livetv/widgets/live_tv_confirm_dialog.dart';
import '../sound/app_sounds.dart';
import 'adaptive/glass_dialog_frame.dart';
import 'focus/focusable_wrapper.dart';
import 'overlay_sheet.dart';
import 'request_look_sheet.dart';
import 'request_sheet_gate.dart';
import '../../util/focus/named_focus_node.dart';

// The sheets' own words are in the ARB (round 13 literal sweep, 2026-11-19);
// the quality and size lines are house_space_words.dart's.

/// The series page's two request sheets (the owner, 2026-10-23: "Each series page
/// should have a button that allows finishing the series, finding the missing
/// episodes. And another button that looks for better quality.").
///
/// "Finish the series": "Get the episodes I'm missing" (the gaps in the
/// seasons this house has started) or "Get every episode". "Better quality":
/// High, Standard or Low, each in the request sheet's own words with this
/// series' size, and the same room line.
///
/// Both open over the page as a dialog (showFocusRestoringDialog): the first
/// choice that can be chosen takes the ring as the sheet opens, Back closes
/// it and the ring goes back to the button that opened it. Choosing asks the
/// server and the sheet then says the server's own sentence, with OK.

/// One choice on a sheet.
class SeriesSheetChoice {
  const SeriesSheetChoice({
    required this.id,
    required this.label,
    this.detail,
    this.enabled = true,
    this.note,
  });

  /// What is sent: "missing"/"every", or "high"/"standard"/"low".
  final String id;
  final String label;
  final String? detail;
  final bool enabled;

  /// Why it cannot be chosen, said under it.
  final String? note;
}

/// "Finish the series" for [plan].
Future<void> showFinishSeriesSheet(
  BuildContext context, {
  required SeriesRequestPlan plan,
  required String title,
  String? seriesId,
  UnifiedSearchRepository? repository,
  bool lookFirst = true,
}) {
  final repo = repository ?? _repository();
  // 2026-12-03: the server looks first and the sheet says what it found
  // before anything is asked for ([showRequestLookSheet]). A server without
  // the look opens the sheet below, as before.
  if (lookFirst && repo != null) {
    return showRequestLookSheet(
      context,
      what: 'finish',
      mediaType: 'tv',
      tmdbId: plan.tmdbId,
      title: AppLocalizations.of(context).seriesRequestFinishTitle(title),
      repository: repo,
      scope: 'every',
      seriesId: seriesId,
      onNoLook: () => showFinishSeriesSheet(
        context,
        plan: plan,
        title: title,
        seriesId: seriesId,
        repository: repo,
        lookFirst: false,
      ),
    );
  }
  // One request sheet at a time (RequestSheetGate, 2026-11-28).
  return RequestSheetGate.run<void>(
    context,
    () => showFocusRestoringDialog<void>(
      context: context,
      builder: (dialogContext) => SeriesRequestSheet(
        sheetKey: SeriesRequestSheet.finishKey,
        title: AppLocalizations.of(context).seriesRequestFinishTitle(title),
        lines: [
          ?seriesHaveLine(plan),
          if (plan.options case final o?) ?requestRoomLine(o),
        ],
        choices: finishSeriesChoices(plan, AppLocalizations.of(context)),
        onChoose: (id) => repo == null
            ? Future.value(const SeriesRequestAnswer())
            : repo.requestSeries(
                tmdbId: plan.tmdbId,
                scope: id,
                seriesId: seriesId,
              ),
        onClose: () => Navigator.of(dialogContext).pop(),
      ),
    ),
  );
}

/// "Better quality" for [plan].
Future<void> showBetterQualitySheet(
  BuildContext context, {
  required SeriesRequestPlan plan,
  required String title,
  String? seriesId,
  UnifiedSearchRepository? repository,
  bool lookFirst = true,
}) {
  final repo = repository ?? _repository();
  // 2026-12-03: look first ([showRequestLookSheet]); only a real improvement
  // is ever offered, with the copy it replaces named.
  if (lookFirst && repo != null) {
    return showRequestLookSheet(
      context,
      what: 'better',
      mediaType: 'tv',
      tmdbId: plan.tmdbId,
      title: AppLocalizations.of(context).seriesRequestBetterQualityTitle(title),
      repository: repo,
      seriesId: seriesId,
      onNoLook: () => showBetterQualitySheet(
        context,
        plan: plan,
        title: title,
        seriesId: seriesId,
        repository: repo,
        lookFirst: false,
      ),
    );
  }
  final q = plan.quality;
  final episodes = q.episodes;
  final choices = betterQualityChoices(plan);
  // One request sheet at a time (RequestSheetGate, 2026-11-28).
  return RequestSheetGate.run<void>(
    context,
    () => showFocusRestoringDialog<void>(
      context: context,
      builder: (dialogContext) => SeriesRequestSheet(
        sheetKey: SeriesRequestSheet.qualityKey,
        title: AppLocalizations.of(
          context,
        ).seriesRequestBetterQualityTitle(title),
        lines: [
          ?seriesCurrentQualityLine(q),
          if (episodes > 1)
            AppLocalizations.of(context).seriesRequestForAllEpisodes(episodes),
          if (plan.options case final o?) ?requestRoomLine(o),
        ],
        choices: choices,
        initialChoiceId: qualityFocusStep(q.current, choices),
        onChoose: (id) => repo == null
            ? Future.value(const SeriesRequestAnswer())
            : repo.requestSeriesQuality(
                tmdbId: plan.tmdbId,
                quality: id,
                seriesId: seriesId,
              ),
        onClose: () => Navigator.of(dialogContext).pop(),
      ),
    ),
  );
}

/// "Better quality" on a FILM's page (2026-10-24, like the series page's;
/// plugin e295d084 takes `MediaType: "movie"`). A film takes one step only,
/// High: the house asks its host for the full-quality copy, and the copy it
/// has is replaced when the better one arrives. So the sheet offers High alone
/// (Standard and Low are not steps a film can be asked at), with the size the
/// request sheet's own numbers give and the room line. The page shows the
/// button only where the server's dry run said the request would be asked
/// ([UnifiedSearchRepository.filmQualityOffered]).
///
/// The answer is the server's sentence: "Looking for a better copy now." (200),
/// the host's word while it has not answered (202), its plain reason (409), or
/// that the main library could not be asked (503).
Future<void> showFilmBetterQualitySheet(
  BuildContext context, {
  required int tmdbId,
  required String title,
  TitleRequestOptions? options,
  String? current,
  UnifiedSearchRepository? repository,
  bool lookFirst = true,
}) {
  final repo = repository ?? _repository();
  // 2026-12-03: look first ([showRequestLookSheet]), a film as a series.
  if (lookFirst && repo != null) {
    return showRequestLookSheet(
      context,
      what: 'better',
      mediaType: 'movie',
      tmdbId: tmdbId,
      title: AppLocalizations.of(context).seriesRequestBetterQualityTitle(title),
      repository: repo,
      onNoLook: () => showFilmBetterQualitySheet(
        context,
        tmdbId: tmdbId,
        title: title,
        options: options,
        current: current,
        repository: repo,
        lookFirst: false,
      ),
    );
  }
  final choices = filmQualityChoices(options);
  // One request sheet at a time (RequestSheetGate, 2026-11-28).
  return RequestSheetGate.run<void>(
    context,
    () => showFocusRestoringDialog<void>(
      context: context,
      builder: (dialogContext) => SeriesRequestSheet(
        sheetKey: SeriesRequestSheet.filmQualityKey,
        title: AppLocalizations.of(
          context,
        ).seriesRequestBetterQualityTitle(title),
        lines: [if (options case final o?) ?requestRoomLine(o)],
        choices: choices,
        initialChoiceId: qualityFocusStep(current, choices),
        onChoose: (_) => repo == null
            ? Future.value(const SeriesRequestAnswer())
            : repo.requestFilmQuality(tmdbId: tmdbId),
        onClose: () => Navigator.of(dialogContext).pop(),
      ),
    ),
  );
}

/// A film's one step, High, with its size when the server sent one.
List<SeriesSheetChoice> filmQualityChoices(TitleRequestOptions? options) => [
      SeriesSheetChoice(
        id: 'high',
        label: seriesQualityLabels['high']!,
        detail: seriesQualityLine(
          'high',
          SeriesQualityChoice(
            available: true,
            bytes: options?.fullQualityHighBytes,
            lowBytes: options?.fullQualityLowBytes,
          ),
        ),
      ),
    ];

/// The two choices of "Finish the series". One with nothing to ask for is
/// shown, but cannot be chosen, and says so. [l10n] defaults to the app's
/// language ([currentAppLocalizations]).
List<SeriesSheetChoice> finishSeriesChoices(
  SeriesRequestPlan plan, [
  AppLocalizations? l10n,
]) {
  final words = l10n ?? currentAppLocalizations();
  return [
    SeriesSheetChoice(
      id: 'missing',
      label: words.seriesRequestGetMissing,
      detail: plan.missing.isEmpty ? null : seriesScopeLine(plan.missing),
      enabled: !plan.missing.isEmpty,
      note: plan.missing.isEmpty ? words.seriesRequestNothingMissing : null,
    ),
    SeriesSheetChoice(
      id: 'every',
      label: words.seriesRequestGetEvery,
      detail: plan.every.isEmpty ? null : seriesScopeLine(plan.every),
      enabled: !plan.every.isEmpty,
      note: plan.every.isEmpty ? words.seriesRequestHasEvery : null,
    ),
  ];
}

/// High, Standard and Low. A step this house cannot do, or this profile may
/// not ask for, is shown with the server's reason and cannot be chosen;
/// except Low, which is left out when the server says this house has no Low
/// (coordinator, 2026-10-24: hide it rather than show it refused).
List<SeriesSheetChoice> betterQualityChoices(SeriesRequestPlan plan) {
  final q = plan.quality;
  SeriesSheetChoice step(String id, SeriesQualityChoice c) => SeriesSheetChoice(
        id: id,
        label: seriesQualityLabels[id]!,
        detail: seriesQualityLine(id, c),
        enabled: c.canChoose,
        note: c.canChoose ? null : c.note,
      );
  return [
    step('high', q.high),
    step('standard', q.standard),
    if (q.low.available) step('low', q.low),
  ];
}

/// Where the ring starts on a "Better quality" sheet (the owner, 2026-10-24): on
/// the step ONE ABOVE what this house has ([current], the server's
/// `quality.current`), not always on High. Low here: Standard. Standard
/// here: High. When that step cannot be chosen, the next one up that can;
/// when there is none above (the house has High, or nothing at all), null,
/// and the sheet keeps its rule of the first choice that can be chosen.
/// The same rule for films and series; a film offers High alone today, so
/// on a film it lands on High either way.
String? qualityFocusStep(String? current, List<SeriesSheetChoice> choices) {
  const ladder = ['low', 'standard', 'high'];
  final at = current == null ? -1 : ladder.indexOf(current);
  if (at < 0) return null;
  for (var i = at + 1; i < ladder.length; i++) {
    for (final c in choices) {
      if (c.id == ladder[i] && c.enabled) return c.id;
    }
  }
  return null;
}

UnifiedSearchRepository? _repository() =>
    GetIt.instance.isRegistered<MediaServerClient>()
        ? UnifiedSearchRepository(GetIt.instance<MediaServerClient>())
        : null;

/// The sheet itself: a title, a few lines, the choices, Cancel; then, once a
/// choice was made, the server's sentence and OK.
class SeriesRequestSheet extends StatefulWidget {
  const SeriesRequestSheet({
    super.key,
    required this.sheetKey,
    required this.title,
    required this.lines,
    required this.choices,
    required this.onChoose,
    required this.onClose,
    this.initialChoiceId,
  });

  static const Key finishKey = ValueKey<String>('series-finish-sheet');
  static const Key qualityKey = ValueKey<String>('series-quality-sheet');
  static const Key filmQualityKey = ValueKey<String>('film-quality-sheet');

  /// Keyed so a test finds the sheet and its choices.
  static Key choiceKey(String id) => ValueKey<String>('series-choice-$id');
  static const Key okKey = ValueKey<String>('series-sheet-ok');
  static const Key answerKey = ValueKey<String>('series-sheet-answer');

  final Key sheetKey;
  final String title;
  final List<String> lines;
  final List<SeriesSheetChoice> choices;

  /// The choice the ring starts on when it can be chosen
  /// ([qualityFocusStep]); null, or one that cannot be chosen, is the first
  /// choice that can.
  final String? initialChoiceId;
  final Future<SeriesRequestAnswer> Function(String id) onChoose;
  final VoidCallback onClose;

  @override
  State<SeriesRequestSheet> createState() => _SeriesRequestSheetState();
}

class _SeriesRequestSheetState extends State<SeriesRequestSheet> {
  late final List<FocusNode> _nodes = [
    for (final c in widget.choices)
      NamedFocusNode(debugLabel: 'series-sheet:${c.id}'),
  ];
  final FocusNode _cancel = NamedFocusNode(debugLabel: 'series-sheet:cancel');
  final FocusNode _ok = NamedFocusNode(debugLabel: 'series-sheet:ok');

  bool _sending = false;
  String? _answer;

  @override
  void initState() {
    super.initState();
    // The sheet takes the ring as it opens: the choice it was told to start
    // on ([SeriesRequestSheet.initialChoiceId]), else the first choice that
    // can be chosen, else Cancel.
    WidgetsBinding.instance.addPostFrameCallback((_) => _focusFirst());
  }

  void _focusFirst() {
    if (!mounted) return;
    final wanted = widget.initialChoiceId;
    if (wanted != null) {
      for (var i = 0; i < widget.choices.length; i++) {
        final c = widget.choices[i];
        if (c.id == wanted && c.enabled && _nodes[i].context != null) {
          _nodes[i].requestFocus();
          return;
        }
      }
    }
    for (var i = 0; i < widget.choices.length; i++) {
      if (widget.choices[i].enabled && _nodes[i].context != null) {
        _nodes[i].requestFocus();
        return;
      }
    }
    if (_cancel.context != null) _cancel.requestFocus();
  }

  @override
  void dispose() {
    for (final n in _nodes) {
      n.dispose();
    }
    _cancel.dispose();
    _ok.dispose();
    super.dispose();
  }

  Future<void> _choose(SeriesSheetChoice choice) async {
    if (_sending || _answer != null) return;
    AppSounds.chose();
    setState(() => _sending = true);
    final answer = await widget.onChoose(choice.id);
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    setState(() {
      _sending = false;
      _answer = answer.message ??
          (answer.sent
              ? l10n.seriesRequestRequested
              : answer.done
                  ? l10n.seriesRequestNothingMore
                  : l10n.seriesRequestDidNotGoThrough);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _ok.context != null) _ok.requestFocus();
    });
  }

  @override
  Widget build(BuildContext context) {
    final small = TextStyle(
      color: AppColorScheme.onSurface.withValues(alpha: 0.75),
      fontSize: AppTypography.fontSizeSm,
      height: 1.35,
    );
    final answer = _answer;
    return GlassDialogFrame(
      key: widget.sheetKey,
      maxWidth: 720,
      padding: const EdgeInsets.fromLTRB(28, 24, 28, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GlassDialogTitle(
            widget.title,
            style: TextStyle(
              color: AppColorScheme.onSurface,
              fontSize: AppTypography.fontSizeXl,
              fontWeight: FontWeight.w600,
              height: 1.3,
            ),
          ),
          if (answer == null) ...[
            for (final line in widget.lines) ...[
              const SizedBox(height: 4),
              Text(line, style: small),
            ],
            const SizedBox(height: AppSpacing.spaceMd),
            for (var i = 0; i < widget.choices.length; i++)
              _ChoiceRow(
                key: SeriesRequestSheet.choiceKey(widget.choices[i].id),
                choice: widget.choices[i],
                focusNode: _nodes[i],
                busy: _sending,
                small: small,
                onSelect: () => _choose(widget.choices[i]),
              ),
            const SizedBox(height: AppSpacing.spaceLg),
            Align(
              alignment: Alignment.centerRight,
              child: LiveTvDialogButton(
                focusNode: _cancel,
                action: LiveTvDialogAction(
                  label: AppLocalizations.of(context).cancel,
                  onPressed: () {
                    AppSounds.back();
                    widget.onClose();
                  },
                ),
              ),
            ),
          ] else ...[
            const SizedBox(height: AppSpacing.spaceMd),
            Text(
              answer,
              key: SeriesRequestSheet.answerKey,
              style: TextStyle(
                color: AppColorScheme.onSurface,
                fontSize: AppTypography.fontSizeMd,
                height: 1.35,
              ),
            ),
            const SizedBox(height: AppSpacing.spaceLg),
            Align(
              alignment: Alignment.centerRight,
              child: LiveTvDialogButton(
                key: SeriesRequestSheet.okKey,
                focusNode: _ok,
                autofocus: true,
                action: LiveTvDialogAction(
                  label: AppLocalizations.of(context).ok,
                  onPressed: widget.onClose,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ChoiceRow extends StatelessWidget {
  const _ChoiceRow({
    super.key,
    required this.choice,
    required this.focusNode,
    required this.busy,
    required this.small,
    required this.onSelect,
  });

  final SeriesSheetChoice choice;
  final FocusNode focusNode;
  final bool busy;
  final TextStyle small;
  final VoidCallback onSelect;

  @override
  Widget build(BuildContext context) {
    final enabled = choice.enabled;
    final ink = AppColorScheme.onSurface.withValues(alpha: enabled ? 1 : 0.45);
    final body = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            choice.label,
            style: TextStyle(
              color: ink,
              fontSize: AppTypography.fontSizeMd,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (choice.detail case final d?) ...[
            const SizedBox(height: 2),
            Text(d, style: small.copyWith(color: small.color?.withValues(
                alpha: enabled ? 0.75 : 0.4))),
          ],
          if (choice.note case final n?) ...[
            const SizedBox(height: 2),
            Text(n, style: small),
          ],
        ],
      ),
    );
    // A choice that cannot be chosen is read, never landed on: the ring
    // only stops where Select does something.
    if (!enabled) return ExcludeFocus(child: body);
    return FocusableWrapper(
      focusNode: focusNode,
      disableScale: true,
      borderRadius: 10,
      semanticLabel: [choice.label, ?choice.detail].join('. '),
      onSelect: busy ? null : onSelect,
      child: SizedBox(width: double.infinity, child: body),
    );
  }
}
