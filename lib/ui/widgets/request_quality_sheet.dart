import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../data/repositories/unified_search_repository.dart';
import '../../data/utils/house_space_words.dart';
import '../../data/utils/request_look_words.dart';
import '../../l10n/app_localizations.dart';
import '../screens/livetv/widgets/live_tv_confirm_dialog.dart';
import '../sound/app_sounds.dart';
import 'adaptive/glass_dialog_frame.dart';
import 'focus/focusable_wrapper.dart';
import 'overlay_sheet.dart';
import 'request_sheet_gate.dart';
import '../../util/focus/named_focus_node.dart';

/// The request sheet's one switch, "Send the full-quality copy"
/// (HUB-SPOKE-DESIGN N.3), with what it costs this house (the owner, 2026-10-17:
/// "advise the target users the tradeoffs, space vs quality. Dynamic info
/// about storage space would be helpful. But stay concise.").
///
/// Since 2026-10-24 it also has "Put it in Fitness" (the owner, 2026-10-23: workout
/// programmes go into the household's Fitness library, not Movies or Shows),
/// where the house can put the title there. It is on by default when the
/// title looks like a workout programme, off otherwise; the viewer decides.
///
/// THE ONE PRESS STAYS ONE PRESS where there is nothing to choose: a house
/// whose server offers neither choice, or a profile that may not ask for the
/// full-quality copy at a house without Fitness, never sees this sheet;
/// [chooseRequestQuality] answers [RequestChoice.standard] at once and the
/// request goes as it always did.
///
/// Answers null when the viewer backed out (nothing is requested), else the
/// viewer's [RequestChoice].
///
/// [alwaysAsk] (Discover, 2026-10-24): the press that opened this was on a
/// poster, not on a "Request it" button, so the sheet always asks before
/// anything is requested; with no choice to offer, it is the title, the sizes
/// the server sent, Cancel and [actionLabel].
///
/// One sheet at a time (RequestSheetGate, 2026-11-28): a second press while
/// the server is asked, or while the sheet is open, answers null at once and
/// opens nothing (the owner saw two sheets stacked on his iPhone).
Future<RequestChoice?> chooseRequestQuality(
  BuildContext context, {
  required int tmdbId,
  required String mediaType,
  required String title,
  UnifiedSearchRepository? repository,
  bool alwaysAsk = false,
  String? actionLabel,
}) => RequestSheetGate.run<RequestChoice>(
  context,
  () => _chooseRequestQuality(
    context,
    tmdbId: tmdbId,
    mediaType: mediaType,
    title: title,
    repository: repository,
    alwaysAsk: alwaysAsk,
    actionLabel: actionLabel,
  ),
);

Future<RequestChoice?> _chooseRequestQuality(
  BuildContext context, {
  required int tmdbId,
  required String mediaType,
  required String title,
  UnifiedSearchRepository? repository,
  required bool alwaysAsk,
  String? actionLabel,
}) async {
  final repo =
      repository ??
      (GetIt.instance.isRegistered<MediaServerClient>()
          ? UnifiedSearchRepository(GetIt.instance<MediaServerClient>())
          : null);
  final options = await repo?.requestOptions(
    mediaType: mediaType,
    tmdbId: tmdbId,
  );
  final offersChoice =
      options != null && (options.offersFullQuality || options.offersFitness);
  RequestChoice? choice = RequestChoice.standard;
  if (offersChoice || alwaysAsk) {
    if (!context.mounted) return null;
    choice = await showFocusRestoringDialog<RequestChoice>(
      context: context,
      builder: (dialogContext) => RequestQualitySheet(
        title: title,
        options: options ?? const TitleRequestOptions(),
        actionLabel: actionLabel,
        onDone: (choice) => Navigator.of(dialogContext).pop(choice),
        onCancel: () => Navigator.of(dialogContext).pop(),
      ),
    );
    if (choice == null) return null;
  }
  if (repo == null || !context.mounted) return choice;
  return await _secondYes(
        context,
        repo,
        tmdbId: tmdbId,
        mediaType: mediaType,
        title: title,
      )
      ? choice
      : null;
}

/// The plain request looks first too (2026-12-03): when the main library
/// already holds the title, the server knows the copy's real size, and a copy
/// over the house's limit (or one that takes its data budget past its
/// threshold) is asked about a second time, in the server's sentences, before
/// anything is requested. True to go on. A server without the look, a look
/// that does not answer in [_lookWait], or a plan with no second question
/// goes on at once; the server asks the same question itself if it must.
const Duration _lookWait = Duration(seconds: 8);

Future<bool> _secondYes(
  BuildContext context,
  UnifiedSearchRepository repo, {
  required int tmdbId,
  required String mediaType,
  required String title,
}) async {
  // A server whose API has no look: nothing to wait for, nothing to show.
  if (!repo.looksFirst) return true;
  // The look takes a moment (8 s at most): the viewer is told it is being
  // checked, and may back out of it (the review, 2026-12-04: nothing was on
  // screen while it looked).
  final checked = await showFocusRestoringDialog<_Checked>(
    context: context,
    builder: (dialogContext) => RequestCheckingDialog(
      title: title,
      look: () => repo
          .requestLook(what: 'get', mediaType: mediaType, tmdbId: tmdbId)
          .timeout(_lookWait, onTimeout: () => null),
      // The dialog pops only ITSELF: after the viewer backed out, a look
      // that answers while the route is on its way off must not pop the
      // page beneath (the Fable review).
      onDone: (look) {
        if (ModalRoute.of(dialogContext)?.isCurrent != true) return;
        Navigator.of(dialogContext).pop(_Checked(look));
      },
      onCancel: () {
        if (ModalRoute.of(dialogContext)?.isCurrent != true) return;
        Navigator.of(dialogContext).pop();
      },
    ),
  );
  // Backed out of the check: nothing is requested.
  if (checked == null) return false;
  final look = checked.look;
  final second = look?.second;
  if (look == null || second == null || look.status != 'ready') return true;
  if (!context.mounted) return false;
  return _askSecondYes(
    context,
    title: title,
    message: [...look.lines, second].join(' '),
    mediaType: mediaType,
    tmdbId: tmdbId,
  );
}

class _Checked {
  const _Checked(this.look);
  final RequestLook? look;
}

Future<bool> _askSecondYes(
  BuildContext context, {
  required String title,
  required String message,
  required String mediaType,
  required int tmdbId,
}) async {
  final yes = await showLiveTvConfirmDialog(
    context,
    title: title,
    message: message,
    keepLabel: AppLocalizations.of(context).cancel,
    confirmLabel: RequestLookWords.requestAnyway,
    confirmDestructive: false,
  );
  if (yes != true) return false;
  UnifiedSearchRepository.rememberSecondYes(mediaType, tmdbId);
  return true;
}

/// After a plain request FAILED: when the server refused it for want of the
/// second yes (409 `needsConfirm`: its own look found a large copy the
/// sheet's look did not, or the sheet's look timed out), the viewer is asked
/// with a real yes, in the server's sentence, instead of being shown a
/// refusal with OK alone (the review, 2026-12-04). True: the yes was given
/// and is remembered; send the request again. False: the viewer was asked
/// and said no, so there is nothing more to show (the re-review: the
/// server's refusal was shown after a Cancel). Null: it was no such refusal;
/// show what the server said.
Future<bool?> confirmRefusedRequest(
  BuildContext context, {
  required int tmdbId,
  required String mediaType,
  required String title,
}) async {
  final said = UnifiedSearchRepository.takeNeedsConfirm(mediaType, tmdbId);
  if (said == null) return null;
  if (!context.mounted) return false;
  return _askSecondYes(
    context,
    title: title,
    message: said,
    mediaType: mediaType,
    tmdbId: tmdbId,
  );
}

/// "Checking what the house already has…" while the plain request's look is
/// made: the title, the sentence, Cancel. Closes itself with the look.
class RequestCheckingDialog extends StatefulWidget {
  const RequestCheckingDialog({
    super.key,
    required this.title,
    required this.look,
    required this.onDone,
    required this.onCancel,
  });

  static const Key dialogKey = ValueKey<String>('request-checking');

  /// How long Cancel, which opens with the ring, takes no press: the second
  /// press of a double press on "Request" (a bounce, a slow Apple TV) landed
  /// on it and dropped the request with nothing said (the Fable review).
  /// Back always leaves.
  static Duration settle = const Duration(milliseconds: 600);

  final String title;
  final Future<RequestLook?> Function() look;
  final ValueChanged<RequestLook?> onDone;
  final VoidCallback onCancel;

  @override
  State<RequestCheckingDialog> createState() => _RequestCheckingDialogState();
}

class _RequestCheckingDialogState extends State<RequestCheckingDialog> {
  bool _left = false;
  bool _settled = RequestCheckingDialog.settle <= Duration.zero;
  Timer? _settling;

  @override
  void dispose() {
    _settling?.cancel();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    if (!_settled) {
      _settling = Timer(RequestCheckingDialog.settle, () => _settled = true);
    }
    unawaited(() async {
      RequestLook? look;
      try {
        look = await widget.look();
      } catch (_) {
        look = null;
      }
      if (!mounted || _left) return;
      _left = true;
      widget.onDone(look);
    }());
  }

  @override
  Widget build(BuildContext context) {
    return GlassDialogFrame(
      key: RequestCheckingDialog.dialogKey,
      maxWidth: LiveTvConfirmDialog.maxWidth,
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
          const SizedBox(height: AppSpacing.spaceMd),
          Flexible(
            child: SingleChildScrollView(
              child: Semantics(
                liveRegion: true,
                child: Text(
                  RequestLookWords.checking,
                  style: TextStyle(
                    color: AppColorScheme.onSurface.withValues(alpha: 0.85),
                    fontSize: AppTypography.fontSizeMd,
                    height: 1.4,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.spaceLg),
          Align(
            alignment: Alignment.centerRight,
            child: LiveTvDialogButton(
              autofocus: true,
              action: LiveTvDialogAction(
                label: AppLocalizations.of(context).cancel,
                onPressed: () {
                  if (_left || !_settled) return;
                  _left = true;
                  AppSounds.back();
                  widget.onCancel();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// What the viewer chose on the request sheet.
@immutable
class RequestChoice {
  const RequestChoice({this.fullQuality = false, this.fitness});

  /// The request as it always went: the standard copy, nothing about Fitness.
  static const RequestChoice standard = RequestChoice();

  /// Ask for the full-quality copy.
  final bool fullQuality;

  /// Put it in Fitness: true or false when the sheet offered the choice,
  /// null when it did not (a server without the option is sent nothing new).
  final bool? fitness;

  @override
  bool operator ==(Object other) =>
      other is RequestChoice &&
      other.fullQuality == fullQuality &&
      other.fitness == fitness;

  @override
  int get hashCode => Object.hash(fullQuality, fitness);

  @override
  String toString() =>
      'RequestChoice(fullQuality: $fullQuality, fitness: $fitness)';
}

class RequestQualitySheet extends StatefulWidget {
  const RequestQualitySheet({
    super.key,
    required this.title,
    required this.options,
    required this.onDone,
    required this.onCancel,
    this.actionLabel,
  });

  /// The request button's words; "Request" when null (Discover passes its
  /// own, 2026-10-24).
  final String? actionLabel;

  final String title;
  final TitleRequestOptions options;
  final ValueChanged<RequestChoice> onDone;
  final VoidCallback onCancel;

  @override
  State<RequestQualitySheet> createState() => _RequestQualitySheetState();
}

class _RequestQualitySheetState extends State<RequestQualitySheet> {
  /// Off by default (N.3).
  bool _full = false;

  /// On by default only when the title looks like a workout programme.
  late bool _fitness = widget.options.fitnessSuggested;

  /// Request takes focus when the sheet opens, so the plain press of Select
  /// asks for the standard copy, as the one-press request always did.
  final FocusNode _request = NamedFocusNode(
    debugLabel: 'request-quality:request',
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _request.context != null) _request.requestFocus();
    });
  }

  @override
  void dispose() {
    _request.dispose();
    super.dispose();
  }

  TitleRequestOptions get _o => widget.options;

  @override
  Widget build(BuildContext context) {
    final small = TextStyle(
      color: AppColorScheme.onSurface.withValues(alpha: 0.75),
      fontSize: AppTypography.fontSizeSm,
      height: 1.35,
    );
    // The full-quality half (switch, sizes, room, warning) only where this
    // profile may ask for it: the sheet can now open for Fitness alone.
    final offersFull = _o.offersFullQuality;
    final available = offersFull && _o.fullQualityAvailable;
    final warning = _o.fullQualityWarning;
    final offersFitness = _o.offersFitness;
    return GlassDialogFrame(
      maxWidth: 680,
      padding: const EdgeInsets.fromLTRB(28, 24, 28, 20),
      // The words scroll when they are taller than the screen: on an iPhone
      // at the accessibility text sizes the sizes, room, warning and switch
      // lines ran 3,493 points past the bottom (App round 8). Apple: content
      // must stay reachable at every Dynamic Type size (HIG, Typography).
      // A TV's sheet fits and never scrolls; a focused row is revealed by
      // the scroll view as focus moves.
      child: SingleChildScrollView(
        primary: false,
        child: _content(
          context,
          small,
          offersFull,
          available,
          warning,
          offersFitness,
        ),
      ),
    );
  }

  Widget _content(
    BuildContext context,
    TextStyle small,
    bool offersFull,
    bool available,
    String? warning,
    bool offersFitness,
  ) {
    final l10n = AppLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GlassDialogTitle(
          l10n.requestQualityTitle(widget.title),
          style: TextStyle(
            color: AppColorScheme.onSurface,
            fontSize: AppTypography.fontSizeXl,
            fontWeight: FontWeight.w600,
            height: 1.3,
          ),
        ),
        // Only the lines with something to say (the owner, 2026-10-17: no "not
        // known yet" placeholders).
        if (requestSizesLine(_o) case final sizes? when offersFull) ...[
          const SizedBox(height: AppSpacing.spaceMd),
          Text(sizes, style: small),
        ],
        if (requestRoomLine(_o) case final room? when offersFull) ...[
          const SizedBox(height: 4),
          Text(room, style: small),
        ],
        if (_o.standardWarning case final standard?
            when !(_full && available)) ...[
          const SizedBox(height: 4),
          Text(
            standard,
            key: const ValueKey<String>('request-standard-warning'),
            style: small.copyWith(
              color: AppColorScheme.statusError,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
        if (_o.whereNote case final where?) ...[
          const SizedBox(height: 4),
          Text(
            where,
            key: const ValueKey<String>('request-where-note'),
            style: small,
          ),
        ],
        if (warning != null && available) ...[
          const SizedBox(height: 4),
          Text(
            warning,
            key: const ValueKey<String>('request-quality-warning'),
            style: small.copyWith(
              color: AppColorScheme.statusError,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
        if (offersFull) ...[
          const SizedBox(height: AppSpacing.spaceMd),
          _SwitchRow(
            label: l10n.requestQualityFullCopy,
            switchKey: const ValueKey<String>('request-quality-switch'),
            value: _full,
            enabled: available,
            onChanged: (v) => setState(() => _full = v),
          ),
          if (!available)
            Padding(
              padding: const EdgeInsets.only(top: 4, left: 4),
              child: Text(
                l10n.requestQualityNotSetUp,
                style: small,
              ),
            ),
        ],
        if (offersFitness) ...[
          SizedBox(height: offersFull ? 4 : AppSpacing.spaceMd),
          _SwitchRow(
            label: l10n.requestQualityFitness,
            switchKey: const ValueKey<String>('request-fitness-switch'),
            value: _fitness,
            enabled: true,
            onChanged: (v) => setState(() => _fitness = v),
          ),
          if (_fitness)
            Padding(
              padding: const EdgeInsets.only(top: 4, left: 4),
              child: Text(
                l10n.requestQualityFitnessNote,
                key: const ValueKey<String>('request-fitness-note'),
                style: small,
              ),
            ),
        ],
        const SizedBox(height: AppSpacing.spaceLg),
        Align(
          alignment: Alignment.centerRight,
          child: Wrap(
            alignment: WrapAlignment.end,
            spacing: AppSpacing.spaceMd,
            runSpacing: AppSpacing.spaceSm,
            children: [
              LiveTvDialogButton(
                action: LiveTvDialogAction(
                  label: l10n.cancel,
                  onPressed: () {
                    AppSounds.back();
                    widget.onCancel();
                  },
                ),
              ),
              LiveTvDialogButton(
                autofocus: true,
                focusNode: _request,
                action: LiveTvDialogAction(
                  label: widget.actionLabel ?? l10n.request,
                  onPressed: () {
                    AppSounds.chose();
                    widget.onDone(
                      RequestChoice(
                        fullQuality: _full && available,
                        fitness: offersFitness ? _fitness : null,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SwitchRow extends StatelessWidget {
  const _SwitchRow({
    required this.label,
    required this.switchKey,
    required this.value,
    required this.enabled,
    required this.onChanged,
  });

  final String label;
  final Key switchKey;
  final bool value;
  final bool enabled;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final ink = AppColorScheme.onSurface.withValues(alpha: enabled ? 1 : 0.45);
    return FocusableWrapper(
      disableScale: true,
      borderRadius: 10,
      semanticLabel: label,
      semanticSelected: value,
      onSelect: enabled ? () => onChanged(!value) : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  color: ink,
                  fontSize: AppTypography.fontSizeMd,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Drawn, not a Material Switch: it is the row that takes focus
            // and Select, as every other row in a TV sheet does.
            Container(
              key: switchKey,
              width: 52,
              height: 30,
              padding: const EdgeInsets.all(3),
              alignment: value ? Alignment.centerRight : Alignment.centerLeft,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: value && enabled
                    ? AppColorScheme.accent
                    : AppColorScheme.onSurface.withValues(alpha: 0.2),
              ),
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColorScheme.onSurface.withValues(
                    alpha: enabled ? 0.95 : 0.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
