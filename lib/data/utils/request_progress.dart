import 'package:server_core/server_core.dart';

/// Where a request stands, for the Recording Manager's progress bar and for
/// clearing arrived requests out of it (the owner, 2026-10-17: "Shouldn't these
/// clear out when done?" and "There should also be some sort of
/// download/transfer progress indication.").
///
/// The server says it two ways and this file reads both:
///
///  * **Structured** (Unified Search 2026-10-17 requests-ux and later):
///    `Stage`, `Progress` (0..1, measured, or absent) and `PauseReason` on
///    each request row (`ShelfStatus.Describe` in the plugin).
///  * **The sentence only** (every older server): the plugin's own status
///    sentence, whose wording is fixed by the hub-and-spoke design (3.3):
///    "Here now.", "Almost here: 62 percent", "Almost here. Waiting for the
///    internet allowance.", "Requested. On its way." and the rest. Matched
///    whole, never guessed at: a sentence this file does not know is
///    [RequestStage.requested] with no progress, so nothing is invented.
///
/// The sentence the viewer reads is always the server's (`status`), shown
/// once. This file decides only the bar and which group the row sits in.
enum RequestStage {
  /// In the library at this house.
  here,

  /// Some of it is here (a series with episodes still to come).
  partial,

  /// Waiting for someone to approve it.
  approval,

  /// Being fetched for this house ("Requested. On its way.").
  fetching,

  /// On its way into this house ("Almost here").
  sending,

  /// On its way in, and waiting (the allowance, the delivery hours, the
  /// disk, a recording).
  paused,

  /// Nothing at this house can fetch it yet.
  cannotFetch,

  /// On its way, but the connection to the library is down.
  linkDown,

  /// Turned down, failed, cannot be requested, or removed.
  stopped,

  /// Requested, and nothing more is known.
  requested,
}

/// The parsed state of one request row.
class RequestProgress {
  final RequestStage stage;

  /// 0..1 when there is a measured number to draw, else null.
  final double? progress;

  /// The pause reason key (budget, disk, window, recording, person, daily)
  /// while [stage] is [RequestStage.paused]; may be empty.
  final String? pauseReason;

  const RequestProgress(this.stage, {this.progress, this.pauseReason});

  /// Whether the row draws a progress bar: a request on its way with a
  /// number to show. A paused delivery keeps its bar, dimmed, where it
  /// stopped.
  bool get showsBar =>
      progress != null &&
      (stage == RequestStage.fetching ||
          stage == RequestStage.sending ||
          stage == RequestStage.paused);

  /// The number beside the bar, as a whole percent.
  int? get percent =>
      progress == null ? null : (progress! * 100).floor().clamp(0, 100);

  bool get isHere => stage == RequestStage.here;

  @override
  String toString() =>
      'RequestProgress(${stage.name}, $progress, $pauseReason)';
}

RequestStage? _stageFromToken(String? token) => switch (token?.trim()) {
      'here' => RequestStage.here,
      'partial' => RequestStage.partial,
      'approval' => RequestStage.approval,
      'fetching' => RequestStage.fetching,
      'sending' => RequestStage.sending,
      'paused' => RequestStage.paused,
      'cannot-fetch' => RequestStage.cannotFetch,
      'link-down' => RequestStage.linkDown,
      'declined' ||
      'failed' ||
      'unavailable' ||
      'removed' =>
        RequestStage.stopped,
      'requested' => RequestStage.requested,
      _ => null,
    };

final RegExp _percent = RegExp(r'^(Almost here|Requested\. On its way): (\d{1,3}) percent\.?$');

/// The paused sentences, by the reason key the server would have sent.
const Map<String, String> _pausedSentences = <String, String>{
  'Almost here. Waiting for the internet allowance.': 'budget',
  'Almost here. Waiting for room on the disk.': 'disk',
  'Almost here. It comes in the delivery hours.': 'window',
  'Almost here. Waiting for a recording to finish.': 'recording',
  'Almost here. Paused for now.': '',
};

/// Reads [status], the server's sentence, for a server that sends nothing
/// else.
RequestProgress requestProgressFromSentence(String status) {
  final s = status.trim();
  if (s == 'Here now.' || s == 'Here.') {
    return const RequestProgress(RequestStage.here, progress: 1);
  }
  final m = _percent.firstMatch(s);
  if (m != null) {
    final n = int.parse(m.group(2)!).clamp(0, 100);
    return RequestProgress(
      m.group(1) == 'Almost here'
          ? RequestStage.sending
          : RequestStage.fetching,
      progress: n / 100,
    );
  }
  // "Almost here." alone is a delivery at nothing received yet; the server
  // drops the number at zero (ShelfStatus.Label).
  if (s == 'Almost here.') {
    return const RequestProgress(RequestStage.sending, progress: 0);
  }
  final reason = _pausedSentences[s];
  if (reason != null) {
    return RequestProgress(RequestStage.paused, pauseReason: reason);
  }
  if (s.startsWith('Almost here. Waiting for the internet allowance')) {
    return const RequestProgress(RequestStage.paused, pauseReason: 'budget');
  }
  return switch (s) {
    'Requested. On its way.' => const RequestProgress(RequestStage.fetching),
    'Requested. Waiting to be approved.' =>
      const RequestProgress(RequestStage.approval),
    'Requested. Some of it is here.' =>
      const RequestProgress(RequestStage.partial),
    'Requested. This house has no way to fetch it yet.' =>
      const RequestProgress(RequestStage.cannotFetch),
    'Requested. On its way, but the connection to the library is down.' =>
      const RequestProgress(RequestStage.linkDown),
    'Request turned down.' ||
    'The request did not go through. Request it again.' ||
    'This one cannot be requested.' ||
    'Requested. It was here and has been removed.' =>
      const RequestProgress(RequestStage.stopped),
    _ => const RequestProgress(RequestStage.requested),
  };
}

/// The state of [request]: the structured fields when the server sent them,
/// else its sentence.
RequestProgress requestProgressOf(UnifiedRuleOrRequest request) {
  final stage = _stageFromToken(request.stage);
  if (stage == null) return requestProgressFromSentence(request.status);
  return RequestProgress(
    stage,
    progress: request.progress?.clamp(0.0, 1.0).toDouble() ??
        (stage == RequestStage.here ? 1 : null),
    pauseReason: stage == RequestStage.paused ? (request.pauseReason ?? '') : null,
  );
}

/// The request's ONE clear stage (the owner, 2026-10-23: "The recording manager
/// should be clearer about what is happening with requested titles ... It
/// currently repeats the same info and is not helpful"). Every request is in
/// exactly one of these, and the card says it once, in the server's words.
enum RequestStep {
  /// Not found yet, not out yet, or waiting to be approved: nothing is
  /// moving, and the sentence says when it will be tried again.
  waiting,

  /// Being downloaded at the main library: a bar and a percentage.
  downloading,

  /// Downloaded; being imported or made ready at the main library.
  preparing,

  /// On its way into this house: a bar and a percentage.
  coming,

  /// Here, ready to watch.
  here,

  /// Turned down, failed, or cannot be fetched: said in plain words.
  failed,
}

RequestStep? _stepFromToken(String? token) => switch (token?.trim()) {
      'waiting' => RequestStep.waiting,
      'downloading' => RequestStep.downloading,
      'preparing' => RequestStep.preparing,
      'coming' => RequestStep.coming,
      'here' => RequestStep.here,
      'failed' => RequestStep.failed,
      _ => null,
    };

/// One request card's state: its stage, whether it waits, whether part of it
/// is here, and the bar to draw.
class RequestCardState {
  final RequestStep step;
  final bool paused;
  final bool partlyHere;

  /// 0..1 for the bar, or null when there is no measured number.
  final double? progress;

  /// Whether the server's own sentence already says the percentage (an older
  /// plugin's "Almost here: 62 percent"): then the bar draws no number of its
  /// own, so the number is never said twice.
  final bool sentenceHasPercent;

  const RequestCardState({
    required this.step,
    this.paused = false,
    this.partlyHere = false,
    this.progress,
    this.sentenceHasPercent = false,
  });

  /// A bar is drawn only for something moving (or paused mid-way) with a
  /// measured number: downloading at the main library, or coming here.
  bool get showsBar =>
      progress != null &&
      (step == RequestStep.downloading || step == RequestStep.coming);

  /// The whole percent beside the bar.
  int? get percent =>
      progress == null ? null : (progress! * 100).floor().clamp(0, 100);

  /// Whether there is something here to play.
  bool get canPlay => step == RequestStep.here || partlyHere;

  /// Whether the card's numbers move, so the list is worth re-reading soon.
  bool get isMoving =>
      !paused &&
      (step == RequestStep.downloading ||
          step == RequestStep.coming ||
          step == RequestStep.preparing);
}

final RegExp _saysPercent = RegExp(r'\d{1,3}\s*(percent|%)');

/// The card state of [request]: the server's `Step` when it sent one, else
/// derived from the older `Stage` token or sentence ([requestProgressOf]).
RequestCardState requestCardStateOf(UnifiedRuleOrRequest request) {
  final track = request.track;
  final older = requestProgressOf(request);
  final sentenceHasPercent = _saysPercent.hasMatch(request.status);
  final step = _stepFromToken(track.step);
  if (step != null) {
    return RequestCardState(
      step: step,
      paused: track.paused ?? (older.stage == RequestStage.paused),
      partlyHere: track.partlyHere ?? (older.stage == RequestStage.partial),
      progress: request.progress?.clamp(0.0, 1.0).toDouble() ??
          (step == RequestStep.here ? 1 : null),
      sentenceHasPercent: sentenceHasPercent,
    );
  }
  final derived = switch (older.stage) {
    RequestStage.here || RequestStage.partial => RequestStep.here,
    RequestStage.fetching => (older.progress ?? 0) > 0
        ? RequestStep.downloading
        : RequestStep.waiting,
    RequestStage.sending || RequestStage.paused => RequestStep.coming,
    RequestStage.cannotFetch || RequestStage.stopped => RequestStep.failed,
    RequestStage.approval ||
    RequestStage.requested ||
    RequestStage.linkDown =>
      RequestStep.waiting,
  };
  return RequestCardState(
    step: derived,
    paused: older.stage == RequestStage.paused,
    partlyHere: older.stage == RequestStage.partial,
    progress: older.progress,
    sentenceHasPercent: sentenceHasPercent,
  );
}

/// The freshness line under a request card (the owner, 2026-10-24: "how often do
/// the progress bars and percentages update?"), from the row's `CheckedAt`
/// (UTC, when the facts behind the sentence were measured) and
/// `NextCheckIn` (seconds until they are measured again).
///
///  * **Moving** (downloading, being made ready, coming here, or paused on
///    its way): "Updated 20 seconds ago · next update in about a minute".
///  * **Waiting** (not found yet, not out yet, waiting to be approved):
///    "Checked at 12:15 · next search about 12:45", the next search from
///    `RetryUtc` when the server sent one (the main library's own next
///    look), else `CheckedAt` + `NextCheckIn`.
///  * Here or failed, or a server that sends no `CheckedAt`: null, no line.
///
/// [now] is the box's time; [formatTime] writes a clock time in the
/// viewer's own format (12- or 24-hour). Pure.
// TODO(l10n)
String? requestFreshnessLine(
  UnifiedRuleOrRequest request, {
  required DateTime now,
  required String Function(DateTime local) formatTime,
}) {
  final checked = request.checkedAt;
  if (checked == null) return null;
  final card = requestCardStateOf(request);
  final next = request.nextCheckIn;
  final nextAt =
      next == null ? null : checked.add(Duration(seconds: next < 0 ? 0 : next));
  switch (card.step) {
    case RequestStep.here:
    case RequestStep.failed:
      return null;
    case RequestStep.waiting:
      final search = request.track.retryUtc ?? nextAt;
      final first = 'Checked at ${formatTime(checked.toLocal())}';
      if (search == null) return first;
      if (!search.isAfter(now)) return '$first · next search soon';
      return '$first · next search about ${formatTime(search.toLocal())}';
    case RequestStep.downloading:
    case RequestStep.preparing:
    case RequestStep.coming:
      final first = _updatedAgo(now.difference(checked), checked, formatTime);
      if (nextAt == null) return first;
      return '$first · ${_nextUpdate(nextAt.difference(now), nextAt, formatTime)}';
  }
}

String _updatedAgo(
  Duration ago,
  DateTime checked,
  String Function(DateTime local) formatTime,
) {
  final s = ago.inSeconds < 0 ? 0 : ago.inSeconds;
  if (s < 10) return 'Updated just now';
  if (s < 60) return 'Updated ${(s ~/ 10) * 10} seconds ago';
  if (s < 120) return 'Updated a minute ago';
  if (s < 3600) return 'Updated ${s ~/ 60} minutes ago';
  return 'Updated at ${formatTime(checked.toLocal())}';
}

String _nextUpdate(
  Duration left,
  DateTime at,
  String Function(DateTime local) formatTime,
) {
  final s = left.inSeconds;
  if (s <= 15) return 'next update in a moment';
  if (s <= 90) return 'next update in about a minute';
  if (s < 3600) return 'next update in about ${(s / 60).round()} minutes';
  return 'next update about ${formatTime(at.toLocal())}';
}

/// "Asked for by the owner" under a request, from the row's `AskedBy` (D27, the owner
/// 2026-10-24: name who asked on each request). Null when the server does
/// not know (an older request, a script, a title on its way that no request
/// names), so nothing is guessed.
// TODO(l10n)
String? requestAskedByLine(UnifiedRuleOrRequest request) {
  final name = request.askedBy?.trim() ?? '';
  if (name.isEmpty || request.isDelivery) return null;
  return 'Asked for by $name';
}
