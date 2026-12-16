import 'dart:async';

import 'package:server_core/server_core.dart';

import '../../../../data/utils/series_skip_reason.dart';
import 'live_program_info.dart';

/// Says why [info] will not record when a series rule covers it and nothing
/// booked it (`LiveProgramInfo.isSkippedBySeries`), for the status bar's and
/// the info panel's block D.
///
/// Returns [info] with its [LiveProgramInfo.skipReason] filled when the
/// rule's bookings have already been read ([SeriesSkipCache]), so the
/// once-a-minute re-read of the programme does not drop the line. Otherwise
/// returns [info] as it is, reads the bookings once, and hands the sentence
/// to [onReason]; the caller checks the programme on screen is still this
/// one before using it. Nothing is read for a showing that is booked or has
/// no rule.
LiveProgramInfo fillSeriesSkipReason(
  LiveProgramInfo info, {
  required MediaServerClient client,
  required String Function(DateTime) formatTime,
  required void Function(String programId, String reason) onReason,
}) {
  final subject = info.seriesSkipSubject;
  if (subject == null || !info.isSkippedBySeries) return info;
  final cache = SeriesSkipCache.instance;
  String? say(SeriesRuleBookings b) => b.books(subject.programId)
      ? null
      : b.explain(subject).sentence(
            nowLocal: DateTime.now(),
            formatTime: formatTime,
          );
  final known = cache.peek(client, subject.seriesTimerId);
  if (known != null) {
    final reason = say(known);
    return reason == null ? info : info.copyWith(skipReason: reason);
  }
  unawaited(cache.get(client, subject.seriesTimerId).then((bookings) {
    if (bookings == null) return;
    final reason = say(bookings);
    if (reason != null) onReason(subject.programId, reason);
  }));
  return info;
}
