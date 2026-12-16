import 'dart:async';

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../data/repositories/unified_search_repository.dart';
import '../../data/utils/request_look_words.dart';
import '../../l10n/app_localizations.dart';
import '../../util/focus/named_focus_node.dart';
import '../../util/platform_detection.dart';
import '../../util/screen_reader_announce.dart';
import '../screens/livetv/widgets/live_tv_confirm_dialog.dart';
import '../sound/app_sounds.dart';
import 'adaptive/glass_dialog_frame.dart';
import 'overlay_sheet.dart';
import 'request_sheet_gate.dart';

/// The request sheet that looks first (the owner, 2026-12-03, after "Finish the
/// series" and "Better quality" on Star Convoy asked for a search of
/// a series the main library already held, then pulled 301 GB of the same
/// resolution, with nothing said first: "look at how the app server pair
/// handled that and let's fix it").
///
/// One sheet for both buttons, in four states:
///
/// 1. **Looking.** The server is asked to look ([UnifiedSearchRepository
///    .requestLook]); nothing is changed by it. A better copy's search takes
///    minutes, so the plan is read again every [RequestLookSheet.pollEvery]
///    until it is ready, for [RequestLookSheet.lookFor] at most.
/// 2. **The plan.** The server's own sentences, as they stand: what the whole
///    house holds, what a yes would copy or search for, how big it is, what
///    it does to the data budget, what happens to recordings of it, which
///    copy a better one replaces and how long that copy is kept. Then the yes
///    button in the server's words ("Copy here", "Search", "Replace") and
///    Cancel. With nothing to do there is only OK.
/// 3. **The second question**, when the plan has one (a copy over the house's
///    limit, or one that takes the data budget past its threshold): its
///    sentence, "Yes, start it" and Cancel. Cancel holds the ring.
/// 4. **The answer**: the server's sentence and OK.
///
/// A plan that is no longer the one shown (the server says stale) says the
/// server's sentence and offers "Look again". Back closes the sheet from any
/// state; nothing has been asked for until a yes.
///
/// The independent review, 2026-12-04:
///
/// - The sheet there was before opens ONLY when the server has no look at all
///   (a null look: 404 or 405, an older plugin). A house that cannot look
///   says the server's sentence; a look that could not be made (400, 5xx, a
///   timeout) says so plainly. A new build never ends at "Update Moon TV".
/// - While a yes is on its way the sheet says "Sending…" and offers only
///   Close, which holds the ring (the yes button it was on is gone); closing
///   does not take the yes back, and the sheet says so. A second press of a
///   yes sends nothing more.
/// - A yes that got no answer in time says to look in the Recording Manager.
/// - The sheet scrolls inside its frame, so a phone on its side or a large
///   text size never overflows.
/// - VoiceOver is told each change it cannot see: looking, the plan, the
///   second question, the progress of a search, the answer.
///
/// The Fable review, 2026-12-04: the ring moves by itself three times, each
/// time onto an answer that was not on screen a moment before. While the
/// server looks (minutes, for a better copy) Cancel holds the ring; when the
/// plan lands the ring goes to the yes ("Replace"), so a press meant for
/// Cancel in that instant started the job. After a yes the ring goes to
/// Close, so the second press of a double press closed the sheet, and a
/// press as the answer landed dismissed it unread. A press on an answer the
/// ring has only just moved to is therefore ignored for
/// [RequestLookSheet.settle]: the viewer has to have seen it. Cancel and
/// Back are never held back.
///
/// the owner, 2026-12-04, on that: "Stay on Cancel". When the plan lands the ring
/// STAYS on Cancel, for every action; the viewer moves to the yes on
/// purpose, so the yes needs no hold. The hold is kept where the ring still
/// moves by itself: Close while a yes is on its way, and OK on an answer.
Future<void> showRequestLookSheet(
  BuildContext context, {
  required String what,
  required String mediaType,
  required int tmdbId,
  required String title,
  required UnifiedSearchRepository repository,
  String? scope,
  String? seriesId,
  Future<void> Function()? onNoLook,
}) async {
  var noLook = false;
  await RequestSheetGate.run<void>(
    context,
    () => showFocusRestoringDialog<void>(
      context: context,
      builder: (dialogContext) => RequestLookSheet(
        title: title,
        look: ({required bool start, bool specials = false}) =>
            repository.requestLook(
              what: what,
              mediaType: mediaType,
              tmdbId: tmdbId,
              scope: scope,
              specials: specials,
              seriesId: seriesId,
              start: start,
            ),
        go: ({required String token, required bool over}) =>
            repository.requestGo(
              what: what,
              mediaType: mediaType,
              tmdbId: tmdbId,
              token: token,
              over: over,
              scope: scope,
              seriesId: seriesId,
            ),
        // The sheet pops only ITSELF: once the viewer has backed out and the
        // route is on its way off, a look that answers then must not pop the
        // page beneath, nor open the older sheet over it (the Fable review).
        onNoLook: () {
          if (ModalRoute.of(dialogContext)?.isCurrent != true) return;
          noLook = true;
          Navigator.of(dialogContext).pop();
        },
        onClose: () {
          if (ModalRoute.of(dialogContext)?.isCurrent != true) return;
          Navigator.of(dialogContext).pop();
        },
      ),
    ),
  );
  if (noLook && onNoLook != null && context.mounted) await onNoLook();
}

typedef RequestLooker =
    Future<RequestLook?> Function({required bool start, bool specials});
typedef RequestGoer =
    Future<RequestGoAnswer> Function({required String token, required bool over});

class RequestLookSheet extends StatefulWidget {
  const RequestLookSheet({
    super.key,
    required this.title,
    required this.look,
    required this.go,
    required this.onClose,
    this.onNoLook,
    this.pollEvery = const Duration(seconds: 3),
    this.lookFor = const Duration(minutes: 6),
    this.settle = const Duration(milliseconds: 700),
  });

  static const Key sheetKey = ValueKey<String>('request-look-sheet');
  static const Key linesKey = ValueKey<String>('request-look-lines');
  static const Key confirmKey = ValueKey<String>('request-look-confirm');
  static const Key secondKey = ValueKey<String>('request-look-second');
  static const Key secondYesKey = ValueKey<String>('request-look-second-yes');
  static const Key cancelKey = ValueKey<String>('request-look-cancel');
  static const Key okKey = ValueKey<String>('request-look-ok');
  static const Key againKey = ValueKey<String>('request-look-again');
  static const Key specialsKey = ValueKey<String>('request-look-specials');
  static const Key answerKey = ValueKey<String>('request-look-answer');
  static const Key sendingKey = ValueKey<String>('request-look-sending');
  static const Key closeKey = ValueKey<String>('request-look-close');
  static const Key staleKey = ValueKey<String>('request-look-stale');

  final String title;
  final RequestLooker look;
  final RequestGoer go;
  final VoidCallback onClose;

  /// The server has no look: close and let the caller ask the old way.
  final VoidCallback? onNoLook;

  final Duration pollEvery;
  final Duration lookFor;

  /// How long a yes, Close or OK the ring has just moved to by itself takes
  /// no press (zero: at once).
  final Duration settle;

  @override
  State<RequestLookSheet> createState() => _RequestLookSheetState();
}

enum _Stage { looking, plan, second, sending, answer }

class _RequestLookSheetState extends State<RequestLookSheet> {
  final FocusNode _confirm = NamedFocusNode(debugLabel: 'request-look:confirm');
  final FocusNode _cancel = NamedFocusNode(debugLabel: 'request-look:cancel');
  final FocusNode _ok = NamedFocusNode(debugLabel: 'request-look:ok');

  _Stage _stage = _Stage.looking;
  RequestLook? _look;
  String? _answer;
  bool _specials = false;
  bool _stale = false;
  String? _staleSaid;
  String? _secondSaid;
  String? _announcedProgress;
  final ScrollController _scroll = ScrollController();
  Timer? _poll;
  Timer? _settling;
  bool _settled = true;
  DateTime _lookedAt = DateTime.now();

  /// The waits between reads, added up: the limit holds by this count as
  /// well as by the clock (a clock that steps back must not make it endless).
  Duration _waited = Duration.zero;
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_startLook());
  }

  @override
  void dispose() {
    _poll?.cancel();
    _settling?.cancel();
    _scroll.dispose();
    _confirm.dispose();
    _cancel.dispose();
    _ok.dispose();
    super.dispose();
  }

  Future<void> _startLook() async {
    final mine = ++_generation;
    _poll?.cancel();
    _lookedAt = DateTime.now();
    _waited = Duration.zero;
    setState(() {
      _stage = _Stage.looking;
      _look = null;
      _stale = false;
      _staleSaid = null;
      _announcedProgress = null;
    });
    _focus(_cancel);
    _announce(RequestLookWords.looking);
    final look = await widget.look(start: true, specials: _specials);
    if (!mounted || mine != _generation) return;
    if (look == null) {
      // The server has no look at all (404/405, a plugin from before it): the
      // one case the sheet there was before is opened.
      if (widget.onNoLook != null) {
        widget.onNoLook!();
      } else {
        _say(RequestLookWords.couldNotLook);
      }
      return;
    }
    _take(look, mine);
  }

  /// The ring is about to move by itself onto an answer: that answer takes
  /// no press until it has been on screen for [RequestLookSheet.settle].
  void _holdPresses() {
    _settling?.cancel();
    if (widget.settle <= Duration.zero) {
      _settled = true;
      return;
    }
    _settled = false;
    _settling = Timer(widget.settle, () => _settled = true);
  }

  void _announce(String sentence) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) announceToScreenReader(context, sentence);
    });
  }

  void _take(RequestLook look, int mine) {
    if (!mounted || mine != _generation) return;
    if (look.isFault || (look.lines.isEmpty && !look.isLooking)) {
      // The route is there and could not answer (400, 5xx, a timeout), or it
      // answered with nothing to say: plainly, and never the older sheet.
      _say(RequestLookWords.couldNotLook);
      return;
    }
    if (look.isLooking) {
      if (DateTime.now().difference(_lookedAt) > widget.lookFor ||
          _waited > widget.lookFor) {
        _say(RequestLookWords.couldNotLook);
        return;
      }
      setState(() => _look = look);
      final progress = RequestLookWords.progress(
        look.progressDone,
        look.progressOf,
      );
      if (progress != null && progress != _announcedProgress) {
        _announcedProgress = progress;
        _announce(progress);
      }
      _poll?.cancel();
      _poll = Timer(widget.pollEvery, () async {
        _waited += widget.pollEvery;
        final next = await widget.look(start: false, specials: _specials);
        if (!mounted || mine != _generation) return;
        // A read that failed is not an answer: keep waiting, to the limit.
        _take(next == null || next.isFault ? look : next, mine);
      });
      return;
    }
    _holdPresses();
    setState(() {
      _look = look;
      _stale = look.status == 'stale';
      _stage = _Stage.plan;
    });
    // the owner, 2026-12-04: "Stay on Cancel". A plan with a yes (or "Look
    // again") leaves the ring where it was; one with nothing to do has only
    // OK, which takes it.
    _focus(look.canGo || _stale ? _cancel : _ok);
    // VoiceOver hears what the sheet shows: the plan and, with it, the
    // warning that this house's disk would not take it.
    _announce([...look.lines, ?look.roomWarning].join(' '));
  }

  void _say(String sentence) {
    _poll?.cancel();
    _holdPresses();
    setState(() {
      _answer = sentence;
      _stage = _Stage.answer;
    });
    _focus(_ok);
    _announce(sentence);
  }

  void _focus(FocusNode node) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final at = node.context;
      if (!mounted || at == null) return;
      node.requestFocus();
      // On the TV the ring is the only way to scroll: the answer that took
      // it is brought into view. On a phone the sheet stays at its first
      // sentence (what, and how big) and a finger scrolls it; scrolled to
      // the answers it opened past the very sentences to be read.
      if (PlatformDetection.isTV) {
        unawaited(Scrollable.ensureVisible(at, alignment: 1.0));
      } else if (_scroll.hasClients && _scroll.offset != 0) {
        // What the sheet says has just changed (the plan, the second
        // question, the answer): a finger that had scrolled down to the yes
        // would otherwise be left in the middle of the new sentence.
        _scroll.jumpTo(0);
      }
    });
  }

  void _pressConfirm() {
    final look = _look;
    if (look == null || !look.canGo || _stage != _Stage.plan) return;
    AppSounds.chose();
    if (look.second != null) {
      // Never silently: a large copy is asked about a second time, and the
      // answer that changes nothing holds the ring.
      _askSecond(look);
      return;
    }
    unawaited(_go(over: false));
  }

  void _askSecond(RequestLook look, {String? said}) {
    setState(() {
      _secondSaid = look.second ?? said;
      _stage = _Stage.second;
    });
    _focus(_cancel);
    _announce(_secondSaid ?? '');
  }

  void _pressSecondYes() {
    // A second press of the yes, while the first is on its way, sends nothing.
    if (_stage != _Stage.second) return;
    AppSounds.chose();
    unawaited(_go(over: true));
  }

  Future<void> _go({required bool over}) async {
    final look = _look;
    final token = look?.token;
    if (look == null || token == null || _stage == _Stage.sending) return;
    // Set before anything is awaited: this is the guard against a double go.
    _holdPresses();
    setState(() => _stage = _Stage.sending);
    // The yes button is gone: the ring goes to Close, which is drawn.
    _focus(_ok);
    _announce('${RequestLookWords.sending} ${RequestLookWords.sendingGoesOn}');
    final answer = await widget.go(token: token, over: over);
    if (!mounted) return;
    if (answer.stale) {
      setState(() {
        _stale = true;
        // Never the old plan with only its button changed: with no sentence
        // of the server's, the sheet's own.
        _staleSaid = answer.message ?? RequestLookWords.planChanged;
        _stage = _Stage.plan;
      });
      _focus(_cancel);
      _announce(answer.message ?? RequestLookWords.planChanged);
      return;
    }
    if (answer.needsConfirm &&
        !over &&
        (look.second != null || answer.message != null)) {
      // The server wants the second yes, whether or not the look said it
      // would: asked with a real yes, in the server's sentence.
      _askSecond(look, said: answer.message);
      return;
    }
    if (answer.unanswered) {
      // It may have started: never "it did not start".
      _say(RequestLookWords.noAnswerYet);
      return;
    }
    // 200 and 202 are both "started": the server's sentence says which, and
    // a start with no sentence is still a start.
    _say(
      answer.message ??
          (answer.started
              ? RequestLookWords.started
              : RequestLookWords.didNotStart),
    );
  }

  void _close() {
    AppSounds.back();
    widget.onClose();
  }

  /// Close and OK, which the ring moves to by itself: the second press of a
  /// double press on a yes must not close the sheet, nor a press as the
  /// answer lands dismiss it unread.
  void _closeSettled() {
    if (!_settled) return;
    widget.onClose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final small = TextStyle(
      color: AppColorScheme.onSurface.withValues(alpha: 0.75),
      fontSize: AppTypography.fontSizeSm,
      height: 1.35,
    );
    final body = TextStyle(
      color: AppColorScheme.onSurface,
      fontSize: AppTypography.fontSizeMd,
      height: 1.35,
    );
    final look = _look;
    final lines = look?.lines ?? const <String>[];
    return GlassDialogFrame(
      key: RequestLookSheet.sheetKey,
      maxWidth: 760,
      padding: const EdgeInsets.fromLTRB(28, 24, 28, 20),
      // The whole sheet scrolls inside the frame, the title and the answers
      // with it: on a phone on its side at the largest text size the title and
      // three answers alone are taller than the screen, so a fixed row of
      // answers under a scrolling body (as LiveTvConfirmDialog has, for one
      // sentence) would still overflow. An answer that takes the ring is
      // scrolled into view by the focus itself.
      child: SingleChildScrollView(
        controller: _scroll,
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
            const SizedBox(height: AppSpacing.spaceSm),
            _body(look, lines, body, small),
            const SizedBox(height: AppSpacing.spaceLg),
            Align(
              alignment: Alignment.centerRight,
              child: Wrap(
                alignment: WrapAlignment.end,
                spacing: AppSpacing.spaceMd,
                runSpacing: AppSpacing.spaceSm,
                children: _buttons(l10n, look),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _body(
    RequestLook? look,
    List<String> lines,
    TextStyle body,
    TextStyle small,
  ) {
    switch (_stage) {
      case _Stage.answer:
        return Text(
          _answer ?? '',
          key: RequestLookSheet.answerKey,
          style: body,
        );
      case _Stage.second:
        return Text(
          _secondSaid ?? look?.second ?? '',
          key: RequestLookSheet.secondKey,
          style: body,
        );
      case _Stage.sending:
        return Column(
          key: RequestLookSheet.sendingKey,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(RequestLookWords.sending, style: body),
            const SizedBox(height: 4),
            Text(RequestLookWords.sendingGoesOn, style: small),
          ],
        );
      case _Stage.looking:
      case _Stage.plan:
        return Column(
          key: RequestLookSheet.linesKey,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (lines.isEmpty)
              Text(RequestLookWords.looking, style: body)
            else
              for (var i = 0; i < lines.length; i++) ...[
                if (i > 0) const SizedBox(height: 4),
                Text(lines[i], style: i == 0 ? body : small),
              ],
            if (_stage == _Stage.looking)
              if (RequestLookWords.progress(
                    look?.progressDone,
                    look?.progressOf,
                  )
                  case final p?) ...[
                const SizedBox(height: 4),
                Text(p, style: small),
              ],
            if (_stage == _Stage.plan)
              if (look?.roomWarning case final room?) ...[
                const SizedBox(height: 4),
                Text(room, style: small),
              ],
            if (_stage == _Stage.plan && _stale)
              if (_staleSaid case final said?) ...[
                const SizedBox(height: AppSpacing.spaceSm),
                // The server's own sentence for a plan that changed.
                Text(said, key: RequestLookSheet.staleKey, style: body),
              ],
          ],
        );
    }
  }

  List<Widget> _buttons(AppLocalizations l10n, RequestLook? look) {
    Widget cancel() => LiveTvDialogButton(
      key: RequestLookSheet.cancelKey,
      focusNode: _cancel,
      action: LiveTvDialogAction(label: l10n.cancel, onPressed: _close),
    );
    Widget ok() => LiveTvDialogButton(
      key: RequestLookSheet.okKey,
      focusNode: _ok,
      action: LiveTvDialogAction(label: l10n.ok, onPressed: _closeSettled),
    );
    switch (_stage) {
      case _Stage.looking:
        return [cancel()];
      case _Stage.sending:
        // No Cancel here: the yes is on its way and closing does not take it
        // back (the line above says so). Close holds the ring.
        return [
          LiveTvDialogButton(
            key: RequestLookSheet.closeKey,
            focusNode: _ok,
            action: LiveTvDialogAction(
              label: RequestLookWords.close,
              onPressed: _closeSettled,
            ),
          ),
        ];
      case _Stage.answer:
        return [ok()];
      case _Stage.second:
        return [
          cancel(),
          LiveTvDialogButton(
            key: RequestLookSheet.secondYesKey,
            action: LiveTvDialogAction(
              label: RequestLookWords.yesStartIt,
              onPressed: _pressSecondYes,
            ),
          ),
        ];
      case _Stage.plan:
        if (_stale) {
          return [
            cancel(),
            LiveTvDialogButton(
              key: RequestLookSheet.againKey,
              focusNode: _confirm,
              action: LiveTvDialogAction(
                label: RequestLookWords.lookAgain,
                onPressed: () => unawaited(_startLook()),
              ),
            ),
          ];
        }
        if (look == null || !look.canGo) return [ok()];
        return [
          cancel(),
          if (look.specialsLeftOut && !_specials)
            LiveTvDialogButton(
              key: RequestLookSheet.specialsKey,
              action: LiveTvDialogAction(
                label: RequestLookWords.includeSpecials,
                onPressed: () {
                  AppSounds.chose();
                  _specials = true;
                  unawaited(_startLook());
                },
              ),
            ),
          LiveTvDialogButton(
            key: RequestLookSheet.confirmKey,
            focusNode: _confirm,
            action: LiveTvDialogAction(
              label: look.confirm ?? l10n.ok,
              onPressed: _pressConfirm,
            ),
          ),
        ];
    }
  }
}
