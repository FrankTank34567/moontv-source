import 'dart:async';

import 'package:flutter/widgets.dart' show WidgetsBinding;

import '../../../data/models/media_segment.dart';
import '../../../data/services/media_segment_service.dart';
import '../../../data/utils/media_segment_wording.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/mtv_probe.dart';

/// The queue facts the controller needs to make one decision. The host builds
/// a fresh snapshot per call so every decision reads the live queue.
class AppleTvQueueSnapshot {
  const AppleTvQueueSnapshot({
    required this.currentIndex,
    required this.length,
    required this.hasNext,
    this.currentId,
    this.nextId,
    this.nextExists = false,
    this.nextEligible = false,
    this.currentIsPreroll = false,
    this.nextTitle = '',
    this.nextEpisodeInfo = '',
    this.nextImageUrl = '',
  });

  final int currentIndex;
  final int length;
  final bool hasNext;
  final String? currentId;
  final String? nextId;
  final bool nextExists;
  final bool nextEligible;
  final bool currentIsPreroll;
  final String nextTitle;
  final String nextEpisodeInfo;
  final String nextImageUrl;
}

/// Side effects the controller can request. The host wires these to the
/// backend channel, the playback manager, and the exit flow, which keeps the
/// controller itself free of channels and DI so it unit-tests anywhere.
abstract class AppleTvPromptCommands {
  Future<void> showNextUp({
    required String title,
    required String episodeInfo,
    required String imageUrl,
    required bool isMinimal,
    required String countdownStyle,
    required int timeoutMs,
  });

  Future<void> hideNextUp();

  /// Presents the native Still Watching modal. Returns false when the modal
  /// couldn't be presented so the controller can fail open instead of
  /// waiting forever for an answer that can never come.
  Future<bool> showStillWatching();

  /// Offers to skip. [skipLabel] is what the card reads, already in the
  /// viewer's words ("Skip the adverts"); the server's own type name never
  /// reaches a screen. The bounds let the card render the countdown ring and
  /// timer off its own playback position.
  Future<void> showSkipSegment(
    String skipLabel, {
    required String countdownStyle,
    required int segmentStartMs,
    required int segmentEndMs,
  });

  Future<void> hideSkipSegment();

  /// Says, after the fact, what an automatic skip just did.
  ///
  /// Only the automatic mode uses this. A viewer who pressed the card knows
  /// why the picture moved; a viewer who set a kind to skip on its own did
  /// not ask for this particular jump and, in this audience, reads an
  /// unexplained jump as the television going wrong. Spec section 5.3's
  /// result slot is where this player already answers in plain words, so
  /// nothing new is invented for it.
  Future<void> announceAutoSkip(String message);

  Future<void> seekTo(Duration position);

  void pause();

  void resume();

  /// Advances via the playback manager, which re-reads the live queue. The
  /// controller never captures a target item, matching the Flutter player.
  Future<void> advanceNext();

  Future<void> exitPlayback();

  void setSuppressAutoNext(bool value);

  void markPlayed(String itemId);
}

/// Drives the native tvOS Next Up card, skip segment button, and Still
/// Watching prompt with the same logic the Flutter video player uses, so the
/// two players behave identically. The native side only renders.
class AppleTvPlaybackPromptController {
  AppleTvPlaybackPromptController({
    required UserPreferences prefs,
    required AppleTvPromptCommands commands,
    required AppleTvQueueSnapshot Function() queueSnapshot,
    required MediaSegmentService? Function() segmentService,
    bool Function(MediaSegment segment)? startCalmBreak,
    DateTime Function()? now,
    bool Function()? screenReaderRunning,
  }) : _prefs = prefs,
       _commands = commands,
       _queueSnapshot = queueSnapshot,
       _segmentService = segmentService,
       _startCalmBreak = startCalmBreak,
       _now = now ?? DateTime.now,
       _screenReaderRunning = screenReaderRunning ?? _accessibleNavigation;

  /// VoiceOver or Switch Control, read where the embedder reports it.
  static bool _accessibleNavigation() => WidgetsBinding
      .instance.platformDispatcher.accessibilityFeatures.accessibleNavigation;

  /// Whether a screen reader is running now. While it is, Next Up has no
  /// countdown: it waits for an answer, as Still Watching does (HIG audit
  /// H20; HIG Accessibility, "Minimize use of time-boxed interface
  /// elements ... Prefer dismissing views with an explicit action"). A
  /// countdown VoiceOver is still reading out is one the viewer loses.
  final bool Function() _screenReaderRunning;

  static const _seekPromptSuppressionDuration = Duration(milliseconds: 1200);

  final UserPreferences _prefs;
  final AppleTvPromptCommands _commands;
  final AppleTvQueueSnapshot Function() _queueSnapshot;
  final MediaSegmentService? Function() _segmentService;

  /// Fills one advert break with something calm instead, returning whether
  /// it took the break. Null on a host that has no Calm to offer, and on
  /// every unit test that is not about Calm, so nothing here changes shape
  /// for the sake of a feature it is not exercising.
  final bool Function(MediaSegment segment)? _startCalmBreak;

  final DateTime Function() _now;

  bool _showNextUp = false;
  bool _nextUpDismissed = false;
  bool _isNextUpAdvancing = false;
  int consecutiveEpisodes = 0;
  DateTime? _suppressSeekPromptsUntil;
  Timer? _nextUpTimer;
  Timer? _skipSegmentAutoHideTimer;
  bool _skipSegmentVisible = false;
  Duration? _skipTo;
  MediaSegmentType? _skipSegmentType;

  /// An offer that arrived while seek prompts were suppressed, kept until the
  /// suppression lifts. See the long note in [_checkSegments].
  SegmentCheckResult? _pendingSkip;

  /// Last MTV-SEG ctl probe text. The check runs every 250 ms; unchanged lines
  /// are not repeated, or they fill the report ring in about four minutes.
  String _lastCtlProbe = '';

  /// Segments already offered during this visit, so a held-over offer cannot
  /// re-ask for one the viewer has dismissed. Cleared on leaving every segment.
  final Set<String> _promptedSegmentIds = <String>{};

  /// Breaks Calm has already been asked about, by id, against the start of
  /// each, until playback is seen at or before that start again.
  ///
  /// The rule is [MediaSegmentService]'s own `_autoSkipped` rule, and it is
  /// here for a sharper version of the same reason. Filling a break ends
  /// with the playhead put back at the break's end, and the note on
  /// `_autoSkipped` records that most players land a FRAME SHORT of a seek
  /// target, which is still inside the segment. "Outside every segment" is
  /// therefore not safe to re-arm on: a landing forty milliseconds short
  /// would read as a fresh entry and start a second interlude, then a
  /// third, and the household would never see the programme again. Only a
  /// real rewind to at or before the break's start arms it a second time.
  final Map<String, Duration> _calmAskedBreaks = <String, Duration>{};
  Completer<bool>? _stillWatchingCompleter;
  bool _disposed = false;

  /// Seeks this controller asked for that have not been reported back yet.
  ///
  /// Every seek on this host goes down one path, the one Back 10 uses, and
  /// the end of that path tells this controller a seek happened. A skip is a
  /// seek, so a skip's own seek comes back here as though the viewer had
  /// moved the playhead. That would undo the very thing the skip just did:
  /// skipping an outro seeks and then raises Next Up, and the report landing
  /// a moment later took Next Up down again. Counted, not a flag, so two in
  /// flight cannot leave it stuck on.
  int _selfSeeks = 0;

  /// Asks for a seek and remembers that this controller is the one asking.
  void _seek(Duration to) {
    _selfSeeks++;
    unawaited(
      _commands.seekTo(to).whenComplete(() {
        // The host reports at the end of its seek, before this runs, so by
        // now [onUserSeeked] has normally taken the count back down itself.
        // This is the other case: a host that could not seek at all and will
        // never report, whose count would otherwise swallow the viewer's
        // next real seek.
        if (_selfSeeks > 0) _selfSeeks--;
      }),
    );
  }

  void onPositionTick(Duration position, Duration duration) {
    if (_disposed) return;
    _checkSegments(position);
    _checkNextUp(position, duration);
  }

  void _checkNextUp(Duration position, Duration duration) {
    if (!_shouldShowNextUp()) return;

    final behavior = _prefs.get(UserPreferences.nextUpBehavior);
    if (duration <= Duration.zero) return;

    final remaining = duration - position;
    final threshold = behavior == NextUpBehavior.extended
        ? const Duration(seconds: 1)
        : const Duration(milliseconds: 500);

    final activeSegment = _segmentService()?.activeSegment;
    final inOutro = activeSegment?.type == MediaSegmentType.outro;
    if (inOutro && remaining > threshold) {
      return;
    }

    if (remaining <= threshold) {
      _presentNextUp();
    }
  }

  bool _shouldShowNextUp() {
    final behavior = _prefs.get(UserPreferences.nextUpBehavior);
    if (_areSeekPromptsSuppressed() ||
        behavior == NextUpBehavior.disabled ||
        _nextUpDismissed ||
        _showNextUp) {
      return false;
    }

    final snapshot = _queueSnapshot();
    if (snapshot.currentIsPreroll) {
      return false;
    }

    return _hasDistinctNext(snapshot);
  }

  bool _hasDistinctNext(AppleTvQueueSnapshot snapshot) {
    if (!snapshot.hasNext) {
      return false;
    }

    // Repeat-all wraparound counts as no real next episode for Next Up.
    if (snapshot.currentIndex < 0 ||
        snapshot.currentIndex >= snapshot.length - 1) {
      return false;
    }

    if (!snapshot.nextExists) {
      return false;
    }

    if (!snapshot.nextEligible) {
      return false;
    }

    final currentId = snapshot.currentId;
    final nextId = snapshot.nextId;
    if (currentId != null && nextId != null && currentId == nextId) {
      return false;
    }

    return true;
  }

  void _presentNextUp() {
    if (!_shouldShowNextUp()) return;

    final snapshot = _queueSnapshot();
    if (!_hasDistinctNext(snapshot)) return;

    final behavior = _prefs.get(UserPreferences.nextUpBehavior);
    final isMinimal = behavior == NextUpBehavior.minimal;
    // No clock under VoiceOver or Switch Control: the card waits for an
    // answer ([_screenReaderRunning]). Zero is the card's own "no countdown".
    final held = _screenReaderRunning();
    final timeoutMs = held ? 0 : _prefs.get(UserPreferences.nextUpTimeout);
    if (held) mtvProbe('MTV-NEXTUP no-countdown reason=screen-reader');

    _commands.setSuppressAutoNext(true);
    _showNextUp = true;
    _clearSkipSegment();
    unawaited(
      _commands.showNextUp(
        title: snapshot.nextTitle,
        episodeInfo: snapshot.nextEpisodeInfo,
        imageUrl: isMinimal ? '' : snapshot.nextImageUrl,
        isMinimal: isMinimal,
        countdownStyle: _prefs.get(UserPreferences.mediaSegmentCountdown).name,
        timeoutMs: timeoutMs,
      ),
    );

    _nextUpTimer?.cancel();
    if (timeoutMs > 0) {
      _nextUpTimer = Timer(Duration(milliseconds: timeoutMs), () {
        if (_disposed || !_showNextUp) return;
        if (_prefs.get(UserPreferences.autoplayNextEpisode)) {
          unawaited(handleNextUpPlay());
        } else {
          handleNextUpCancel();
        }
      });
    }
  }

  Future<void> handleNextUpPlay() async {
    if (_isNextUpAdvancing || _disposed) return;
    if (!_hasDistinctNext(_queueSnapshot())) {
      handleNextUpCancel();
      return;
    }
    _isNextUpAdvancing = true;
    _nextUpTimer?.cancel();
    _showNextUp = false;
    unawaited(_commands.hideNextUp());
    try {
      final proceed = await _checkStillWatching();
      if (!proceed || _disposed) return;
      await _commands.advanceNext();
    } finally {
      _isNextUpAdvancing = false;
    }
  }

  void handleNextUpDismiss() {
    if (_disposed) return;
    _commands.setSuppressAutoNext(false);
    _nextUpTimer?.cancel();
    _showNextUp = false;
    _nextUpDismissed = true;
    unawaited(_commands.hideNextUp());
  }

  void handleNextUpCancel() {
    if (_disposed) return;
    _nextUpTimer?.cancel();
    _showNextUp = false;
    _nextUpDismissed = true;
    unawaited(_commands.hideNextUp());
    unawaited(_commands.exitPlayback());
  }

  /// Returns true when the advance may proceed. Playback is paused before the
  /// prompt shows and the queue never advances until the user answers, so the
  /// next episode can never start playing under the modal.
  Future<bool> _checkStillWatching() async {
    final behavior = _prefs.get(UserPreferences.stillWatchingBehavior);
    if (behavior == StillWatchingBehavior.disabled) return true;
    if (consecutiveEpisodes < behavior.episodes) return true;

    _commands.pause();
    final presented = await _commands.showStillWatching();
    if (_disposed) return false;
    if (!presented) {
      // The modal couldn't present (something else was on screen). Fail
      // open: keep playing and keep the counter so the prompt retries after
      // the next episode.
      _commands.resume();
      return true;
    }

    final completer = Completer<bool>();
    _stillWatchingCompleter = completer;
    final shouldContinue = await completer.future;
    _stillWatchingCompleter = null;
    if (_disposed) return false;

    if (shouldContinue) {
      consecutiveEpisodes = 0;
      _commands.resume();
      return true;
    }
    unawaited(_commands.exitPlayback());
    return false;
  }

  /// Resolves a pending Still Watching prompt from the native button events.
  void resolveStillWatching({required bool shouldContinue}) {
    final completer = _stillWatchingCompleter;
    if (completer != null && !completer.isCompleted) {
      completer.complete(shouldContinue);
    }
  }

  void onQueueChanged() {
    if (_disposed) return;
    _commands.setSuppressAutoNext(false);
    consecutiveEpisodes++;
    _nextUpDismissed = false;
    _nextUpTimer?.cancel();
    _showNextUp = false;
    unawaited(_commands.hideNextUp());
    _clearSkipSegment();
    // A different programme's breaks are not this programme's breaks.
    _calmAskedBreaks.clear();
  }

  /// Offers this break to Calm. True when Calm took it, and then nothing
  /// else about the break happens at all.
  ///
  /// READ OFF THE SERVICE, NOT OFF THE RESULT, and that is load bearing. A
  /// break whose adverts row is Off produces `SegmentCheckResult.none`, and
  /// Off plus Calm is exactly the case the owner asked for: "no" on the adverts
  /// row does not remove the break, so there are still three minutes of
  /// adverts there for Calm to replace. `activeSegment` is set whatever the
  /// action says, so it is the only reading that sees every break.
  bool _maybeFillWithCalm(MediaSegmentService service, Duration position) {
    final start = _startCalmBreak;
    if (start == null) return false;

    _calmAskedBreaks.removeWhere((_, breakStart) => position <= breakStart);

    final segment = service.activeSegment;
    if (segment == null) return false;
    if (segment.type != MediaSegmentType.commercial) return false;
    if (_calmAskedBreaks.containsKey(segment.id)) return false;

    // Recorded BEFORE the answer, so a refusal is remembered too. This runs
    // four times a second for the length of a break; a break Calm declined
    // at its first tick will decline at every other tick for the same
    // reason, and asking again two hundred times is waste, not caution.
    _calmAskedBreaks[segment.id] = segment.start;

    if (!start(segment)) return false;

    // Nothing else may be on screen over a vista, and a skip card offered
    // a moment ago for this same break is exactly what would be.
    _clearSkipSegment();
    _pendingSkip = null;
    return true;
  }

  void _checkSegments(Duration position) {
    final service = _segmentService();
    if (service == null) return;

    final result = service.checkPosition(position);

    // CALM GETS FIRST REFUSAL ON AN ADVERT BREAK, ahead of every rule below.
    //
    // It has to be first because the owner's "Yes, always" OVERRIDES the adverts
    // row (`resolveCalmBreakPlan`), and the row's strongest setting is Skip
    // automatically, which is handled a few lines down by seeking the break
    // away. Asked second, Calm would find the break already gone.
    if (_maybeFillWithCalm(service, position)) return;

    final replaceSkipOutroWithNextUp = _prefs.get(
      UserPreferences.replaceSkipOutroWithNextUp,
    );

    if (result.shouldSkip && result.skipTo != null) {
      final isOutro = result.segment?.type == MediaSegmentType.outro;
      if (replaceSkipOutroWithNextUp && isOutro && _showNextUp) {
        return;
      }
      if (replaceSkipOutroWithNextUp && isOutro && _shouldShowNextUp()) {
        _seek(result.skipTo!);
        _presentNextUp();
        return;
      }
      if (isOutro && !_hasDistinctNext(_queueSnapshot())) {
        unawaited(_commands.exitPlayback());
        return;
      }
      _seek(result.skipTo!);
      final skipped = result.segment;
      if (skipped != null) {
        unawaited(_commands.announceAutoSkip(autoSkipMessage(skipped.type)));
      }
      _clearSkipSegment();
      return;
    }

    // Left every segment: forget what was held over and what was offered, so
    // coming back to one later starts clean.
    if (result.isNone) {
      _pendingSkip = null;
      _promptedSegmentIds.clear();
    }

    if (_areSeekPromptsSuppressed()) {
      if (_skipSegmentVisible) {
        _clearSkipSegment();
      }
      // HOLD IT, do not drop it. This is the bug the owner reported as *"i dont see
      // any advert skip buttons... or skip buttons at all."*
      //
      // [MediaSegmentService] marks a segment as seen the first time the
      // playhead is inside it and every result after that carries
      // `isNew: false`. Suppression used to return here, which meant that when
      // the viewer arrived in a break BY SEEKING - the ordinary way anyone
      // arrives in one - the single `isNew: true` result landed inside the
      // suppression window opened by that very seek, was thrown away, and no
      // later tick could ever offer again.
      //
      // Measured 2026-09-14 on Handy House S04E23, whose three commercial
      // segments the server reports and the client loads correctly:
      //
      //   12.488  inside seg=96-276s pos=105s active=false   <- the only chance
      //   12.706  inside seg=96-276s pos=105s active=true    <- isNew false now
      //   13.206  inside ...                                    and forever
      //
      // The suppression itself is right: a prompt must not pop while the
      // viewer is still moving. What was wrong was letting it consume the
      // offer. Holding it costs nothing and it is re-checked below against the
      // position the viewer actually settled on.
      if (result.shouldAsk && result.segment != null) {
        _pendingSkip = result;
      }
      return;
    }

    // Suppression has lifted. If a prompt was held over and the viewer is
    // still inside that same segment, it is owed to them now. The service will
    // only ever say `isNew: false` from here on, so this rebuilds the offer
    // rather than waiting for one that cannot come.
    var offer = result;
    final pending = _pendingSkip;
    final liftedLine =
        'MTV-SEG ctl lifted ask=${result.shouldAsk} new=${result.isNew} '
        'seg=${result.segment?.id} pending=${pending?.segment?.id} '
        'prompted=$_promptedSegmentIds visible=$_skipSegmentVisible';
    if (pending != null) {
      _pendingSkip = null;
      final stillHere = result.segment != null &&
          pending.segment != null &&
          result.segment!.id == pending.segment!.id;
      if (stillHere && !_promptedSegmentIds.contains(result.segment!.id)) {
        offer = SegmentCheckResult(
          action: pending.action,
          segment: result.segment,
          skipTo: result.skipTo ?? pending.skipTo,
          isNew: true,
        );
      }
    }

    final ctlLine = '$liftedLine\nMTV-SEG ctl offer? ask=${offer.shouldAsk} '
        'new=${offer.isNew} seg=${offer.segment?.id}';
    if (ctlLine != _lastCtlProbe) {
      _lastCtlProbe = ctlLine;
      for (final line in ctlLine.split('\n')) {
        mtvProbe(line);
      }
    }
    if (offer.shouldAsk && offer.isNew && offer.segment != null) {
      final result = offer;
      final isOutro = result.segment!.type == MediaSegmentType.outro;
      if (replaceSkipOutroWithNextUp && isOutro && _shouldShowNextUp()) {
        _presentNextUp();
        return;
      }
      _skipSegmentVisible = true;
      _skipTo = result.skipTo;
      _skipSegmentType = result.segment!.type;
      // Offered once per visit. Without this a viewer who dismissed the prompt
      // and then nudged the playhead inside the same break would be asked
      // again, because the held-over offer above would rebuild it.
      _promptedSegmentIds.add(result.segment!.id);
      // The far end of the MTV-SEG chain: loaded, decided, offered. Emitted
      // here rather than in the host's command implementation because this is
      // where the decision is actually made; the host end turned out not to be
      // the implementation this route uses, which cost a build to discover.
      mtvProbe(
        'MTV-SEG offer type=${result.segment!.type.name} '
        'seg=${result.segment!.start.inSeconds}-${result.segment!.end.inSeconds}s '
        'skipTo=${result.skipTo?.inSeconds}s',
      );
      unawaited(
        _commands.showSkipSegment(
          skipPromptLabel(result.segment!.type),
          countdownStyle: _prefs
              .get(UserPreferences.mediaSegmentCountdown)
              .name,
          segmentStartMs: result.segment!.start.inMilliseconds,
          segmentEndMs: result.segment!.end.inMilliseconds,
        ),
      );
      final autoHide = _prefs.get(UserPreferences.mediaSegmentAutoHide);
      // A new offer gets its own full wait. Without this cancel, an offer
      // made while an earlier one's timer was still running (two segments
      // back to back, an intro straight into a recap) was taken away when
      // the EARLIER timer fired, short of "Take the offer away after".
      _skipSegmentAutoHideTimer?.cancel();
      _skipSegmentAutoHideTimer = null;
      if (autoHide.seconds > 0) {
        _skipSegmentAutoHideTimer = Timer(
          Duration(seconds: autoHide.seconds),
          () {
            if (_disposed || !_skipSegmentVisible) return;
            _clearSkipSegment();
          },
        );
      }
    } else if (result.isNone && _skipSegmentVisible) {
      _clearSkipSegment();
    }
  }

  void handleSkipSegment() {
    if (_disposed) return;

    final replaceSkipOutroWithNextUp = _prefs.get(
      UserPreferences.replaceSkipOutroWithNextUp,
    );
    final isOutro =
        _skipSegmentType == MediaSegmentType.outro ||
        _segmentService()?.activeSegment?.type == MediaSegmentType.outro;

    if (isOutro) {
      final currentId = _queueSnapshot().currentId;
      if (currentId != null && currentId.isNotEmpty) {
        _commands.markPlayed(currentId);
      }
    }

    if (replaceSkipOutroWithNextUp && isOutro && _shouldShowNextUp()) {
      final skipTo = _skipTo;
      if (skipTo != null) {
        _seek(skipTo);
      }
      _presentNextUp();
      return;
    }

    if (isOutro && !_hasDistinctNext(_queueSnapshot())) {
      unawaited(_commands.exitPlayback());
      return;
    }

    final skipTo = _skipTo;
    if (skipTo != null) {
      _seek(skipTo);
    }
    _clearSkipSegment();
  }

  /// Called after any user initiated seek, native or Dart driven, so a jump
  /// through a segment doesn't pop stale prompts.
  void onUserSeeked() {
    if (_disposed) return;

    // A skip's own seek, coming back around. The skip has already put the
    // screen where it wants it.
    if (_selfSeeks > 0) {
      _selfSeeks--;
      return;
    }

    final until = _now().add(_seekPromptSuppressionDuration);
    final currentUntil = _suppressSeekPromptsUntil;
    if (currentUntil == null || until.isAfter(currentUntil)) {
      _suppressSeekPromptsUntil = until;
    }

    final hadSkipPrompt = _skipSegmentVisible;
    final hadNextUpPrompt = _showNextUp;
    if (!hadSkipPrompt && !hadNextUpPrompt) return;

    if (hadSkipPrompt) {
      _clearSkipSegment();
    }
    if (hadNextUpPrompt) {
      _nextUpTimer?.cancel();
      _showNextUp = false;
      unawaited(_commands.hideNextUp());
      _commands.setSuppressAutoNext(false);
    }
  }

  bool _areSeekPromptsSuppressed() {
    final until = _suppressSeekPromptsUntil;
    if (until == null) return false;
    return _now().isBefore(until);
  }

  void _clearSkipSegmentState() {
    _pendingSkip = null;
    _skipSegmentAutoHideTimer?.cancel();
    _skipSegmentAutoHideTimer = null;
    _skipSegmentVisible = false;
    _skipTo = null;
    _skipSegmentType = null;
  }

  void _clearSkipSegment() {
    _clearSkipSegmentState();
    unawaited(_commands.hideSkipSegment());
  }

  void dispose() {
    if (_disposed) return;
    _disposed = true;
    _nextUpTimer?.cancel();
    _nextUpTimer = null;
    _skipSegmentAutoHideTimer?.cancel();
    _skipSegmentAutoHideTimer = null;
    final completer = _stillWatchingCompleter;
    if (completer != null && !completer.isCompleted) {
      // The awaiting code checks the disposed flag after this resolves, so
      // this neither resumes nor advances anything.
      completer.complete(false);
    }
    _stillWatchingCompleter = null;
  }
}
