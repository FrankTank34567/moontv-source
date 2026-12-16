import 'package:server_core/server_core.dart';

import '../data/models/aggregated_item.dart';
import 'in_progress_recording.dart';
import 'live_recording_join.dart';
import 'live_recording_source.dart';

/// How the viewer asked to watch a recording that is still being made.
///
/// the owner, 2026-09-27 22:30 local time: "up next / continue watching for things that
/// are recording should show a visible red circle on the card, then offer to
/// start from beginning or join live. start from beginning as default". And
/// on the saved place: "Adding resume works, I like that".
enum RecordingStartChoice {
  /// From the recording's first frame.
  beginning,

  /// From the place filed for it (`RecordingResumeStore`). Offered only when
  /// there is one ([InProgressRecordingOpen.resumeOffer]).
  resume,

  /// At the recording's live point, with everything before it still
  /// reachable by Rewind.
  live,
}

/// Opening a recording that is still being written in the live host, the
/// same way from every door (Home, the item page, a channel tune).
///
/// WHY THIS EXISTS (the owner, 2026-09-27 ~22:27 local time): "night desk is recording
/// right now, but doesnt act like it when i click it on continue now, i cant
/// rewind into the recording". The TV's report:
///
/// ```
/// Recording ring opens at 1641s of the recording (resume=0s recorded=3355s)
/// [AetherPlayerWrapper] recording source: window=5460s budget=1853440000
///   offset=1776253168 readAhead=off
/// ```
///
/// A recording opened from Home or the item page was built with no read-ahead
/// bound, so the engine's reader ran from the byte it opened at to the
/// file's end, and the ring had to hold all of that. The ring's byte budget
/// on the TV is a quarter of the free space on its temporary volume
/// (`AetherPlayerWrapper.recordingByteBudgetBytes`: 1.85 GB of about 7.4 GB
/// free), NOT memory: the ring lives on disk. The file was 3.63 GB, so
/// `LiveRecordingSource.initialByteOffset` opened it at `size - budget`,
/// byte 1,776,253,168, which at the file's average rate is 27 min 21 s in,
/// and nothing before it could be reached. Resume was 0; the beginning was
/// asked for and the cut overruled it.
///
/// A channel tune that joins the same recording (`LiveRecordingJoin`) had
/// already stopped doing that on 2026-09-25: its reader is held
/// [LiveRecordingJoin.readAhead] ahead of the viewer, so the ring only ever
/// holds what they watched plus three minutes, the file opens wherever they
/// ask, and a seek outside the ring reopens the file there by byte range
/// (`RecordingReach`). This gives every other door the same source, so the
/// whole recording is reachable from its first frame to live whatever room
/// the TV has, and the thicker underlay covers all of it.
abstract final class InProgressRecordingOpen {
  /// The answer that holds focus when the viewer is asked, and the first one
  /// in the list: Resume when a saved place is offered ([hasResume], see
  /// [resumeOffer]), otherwise Start from the beginning. the owner chose both;
  /// change them here and nowhere else.
  ///
  /// the owner, 2026-09-27: "start from beginning as default", then, once Resume
  /// was offered: "Resume should be the default if you've already started
  /// watching a recording."
  static RecordingStartChoice defaultChoiceFor({required bool hasResume}) =>
      hasResume ? RecordingStartChoice.resume : RecordingStartChoice.beginning;

  /// A saved place closer to the start than this is not offered as Resume:
  /// "Resume from 0:09" is the beginning with a longer name. A judgement, not
  /// a measured figure.
  static const Duration resumeFloor = Duration(minutes: 1);

  /// The answers to offer, in the order they are shown: [defaultChoiceFor]
  /// first, so the answer with focus is the one on the left, then the rest in
  /// their natural order. [hasResume] adds Resume.
  static List<RecordingStartChoice> choices({required bool hasResume}) {
    final all = <RecordingStartChoice>[
      RecordingStartChoice.beginning,
      if (hasResume) RecordingStartChoice.resume,
      RecordingStartChoice.live,
    ];
    final defaultChoice = defaultChoiceFor(hasResume: hasResume);
    if (!all.contains(defaultChoice)) return all;
    return <RecordingStartChoice>[
      defaultChoice,
      for (final c in all)
        if (c != defaultChoice) c,
    ];
  }

  /// The saved place worth offering as Resume, or null. Under the rule the
  /// item page already follows (`InProgressRecording.startPosition`): a place
  /// past what has been recorded can only be wrong and is dropped, and so is
  /// one inside [resumeFloor] of the start.
  static Duration? resumeOffer({
    required Duration? filed,
    required Duration? recorded,
  }) {
    final place = InProgressRecording.startPosition(
      resumeFrom: filed,
      recorded: recorded,
    );
    if (place < resumeFloor) return null;
    return place;
  }

  /// Where the reader is aimed for [choice], on the recording's own axis:
  /// null for the beginning, the saved place, or what has been recorded so
  /// far for live.
  static Duration? resumeFromFor(
    RecordingStartChoice choice, {
    required Map<String, dynamic> rawData,
    Duration? resumeAt,
    DateTime? now,
  }) {
    switch (choice) {
      case RecordingStartChoice.beginning:
        return null;
      case RecordingStartChoice.resume:
        return resumeAt;
      case RecordingStartChoice.live:
        return InProgressRecording.recordedSoFar(rawData, now: now);
    }
  }

  /// The live host's source for [item], held [LiveRecordingJoin.readAhead]
  /// ahead of the viewer and opened [LiveRecordingJoin.joinLead] before
  /// [resumeFrom] (null is the first byte). Null with the reason in plain
  /// words when the recording's file cannot be used; see
  /// [LiveRecordingSource.resolveWithReason]. [probe] defaults to the join's
  /// own ([LiveRecordingJoin.rangeProbe]), which tests replace.
  static Future<({LiveRecordingSource? source, String why})> resolve({
    required MediaServerClient client,
    required AggregatedItem item,
    required int? byteBudgetBytes,
    Duration? resumeFrom,
    RecordingRangeProbe? probe,
    DateTime? now,
  }) => LiveRecordingSource.resolveWithReason(
    client: client,
    item: item,
    byteBudgetBytes: byteBudgetBytes,
    resumeFrom: resumeFrom,
    resumeLeadCap: LiveRecordingJoin.joinLead,
    readAhead: LiveRecordingJoin.readAhead,
    probe: probe ?? LiveRecordingJoin.rangeProbe,
    now: now,
  );
}
