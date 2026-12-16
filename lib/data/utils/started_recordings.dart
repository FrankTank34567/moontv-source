/// A recording still being written, in Continue Watching.
///
/// the owner, 2026-11-14, watching the Spartans game while it recorded: "It also
/// fell off of continue watching". Jellyfin cannot know how long a capture
/// still being written will run (`RunTimeTicks` null), and when it does not
/// know an item's running time it takes any report on it as the end:
/// `UserDataManager.UpdatePlayState` sets Played and puts the position back to
/// 0 on every progress report and on the stop. Measured on the remote site that
/// evening: the Big Ten Network recording read `Played: true`,
/// `PlaybackPositionTicks: 0` seconds after a television
/// started it, and the server's resume list (which leaves out anything
/// played) dropped it on every device.
///
/// Two halves fix it. The player writes the real place back after each report
/// (`PlaySessionService`, playback_jellyfin), so the position is right. And
/// while the recording is still being written its played mark is not taken to
/// mean anything ([playedMarkMeansWatched]): a recording the signed-in person
/// has started is put into Continue Watching whatever the server's resume
/// list says ([withStartedRecordings]). Once it finishes and the server knows
/// its length, the ordinary rules apply again.
library;

import '../../playback/in_progress_recording.dart';
import '../models/aggregated_item.dart';

Map? _userData(Map<String, dynamic> raw) =>
    raw['UserData'] is Map ? raw['UserData'] as Map : null;

/// Whether [raw]'s played mark says it was watched: it is marked played and
/// it is no longer being recorded. While a capture is still being written the
/// server marks it played on the first report from anyone's player, so the
/// mark says nothing then.
bool playedMarkMeansWatched(Map<String, dynamic> raw, DateTime now) =>
    _userData(raw)?['Played'] == true &&
    !InProgressRecording.isRecordingNow(raw, now: now);

/// Whether the signed-in person has started [raw]: played it at all (the
/// server counts every start, and stamps when), or holds a place in it.
bool startedByViewer(Map<String, dynamic> raw) {
  final data = _userData(raw);
  if (data == null) return false;
  final count = data['PlayCount'];
  final ticks = data['PlaybackPositionTicks'];
  final last = data['LastPlayedDate'];
  return (count is num && count > 0) ||
      (ticks is num && ticks > 0) ||
      (last is String && last.isNotEmpty);
}

/// The recordings in [recordings] that are still being written and that the
/// signed-in person has started, each with the played mark the server put on
/// it taken off (it is not watched; it is not even finished), so a card draws
/// it as under way.
List<AggregatedItem> startedRecordingsBeingWritten(
  List<AggregatedItem> recordings, {
  required DateTime now,
}) => <AggregatedItem>[
  for (final r in recordings)
    if (r.id.isNotEmpty &&
        InProgressRecording.isRecordingNow(r.rawData, now: now) &&
        startedByViewer(r.rawData))
      AggregatedItem(
        id: r.id,
        serverId: r.serverId,
        rawData: {
          ...r.rawData,
          'UserData': {
            ...?_userData(r.rawData)?.cast<String, dynamic>(),
            'Played': false,
          }..remove('PlayedPercentage'),
        },
      ),
];

DateTime? _lastPlayed(AggregatedItem item) {
  final v = _userData(item.rawData)?['LastPlayedDate'];
  return v is String ? DateTime.tryParse(v) : null;
}

/// [resume] (the server's resume list, in its order: last played first) with
/// every recording of [recordings] still being written that the signed-in
/// person started ([startedRecordingsBeingWritten]) put where its last play
/// puts it. A recording the list already holds keeps the list's copy, with
/// its played mark taken off the same way. Nothing else moves.
List<AggregatedItem> withStartedRecordings(
  List<AggregatedItem> resume,
  List<AggregatedItem> recordings, {
  required DateTime now,
}) {
  final started = startedRecordingsBeingWritten(recordings, now: now);
  if (started.isEmpty) return resume;
  final byId = {for (final s in started) s.id: s};
  final out = <AggregatedItem>[
    for (final item in resume) byId.remove(item.id) ?? item,
  ];
  for (final s in byId.values) {
    final at = _lastPlayed(s);
    var index = out.length;
    if (at != null) {
      for (var i = 0; i < out.length; i++) {
        final other = _lastPlayed(out[i]);
        if (other == null || other.isBefore(at)) {
          index = i;
          break;
        }
      }
    }
    out.insert(index, s);
  }
  return out;
}
