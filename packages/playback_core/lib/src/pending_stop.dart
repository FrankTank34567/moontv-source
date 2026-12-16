/// A play session the server has been told started and has not yet been told
/// stopped, kept on the device so the stop can still be sent after the app
/// was killed.
///
/// Why. A process that dies (force quit, crash, tvOS reclaiming a suspended
/// app) sends nothing, and the server then learns of the stop only through
/// its own idle sweep five to ten minutes later, at the last position it was
/// told, with no live stream closed (measured 2026-09-24: a CALM! TV stream
/// left copying to disk for five hours). The record is written when the
/// session starts, moved on with every progress report, and removed when the
/// server answers the stop. One that survives into the next launch is sent
/// then, before anything else plays.
class PendingStop {
  const PendingStop({
    required this.key,
    required this.serverKey,
    required this.itemId,
    required this.positionTicks,
    required this.startedAt,
    required this.updatedAt,
    this.mediaSourceId,
    this.playSessionId,
    this.liveStreamId,
    this.liveStreamReported = false,
  });

  /// One record per play session: the PlaySessionId, or the item id for a
  /// session that has none.
  final String key;

  /// Which server and user the session belongs to (`<baseUrl>|<userId>`), so
  /// a stop is only ever sent where the session was.
  final String serverKey;

  final String itemId;
  final String? mediaSourceId;
  final String? playSessionId;

  /// The server live stream the session held, or null. Cleared once the
  /// stream is known to be closed even though the stop itself did not land.
  final String? liveStreamId;

  /// Whether a start or progress report naming [liveStreamId] was answered,
  /// so the server has the stream registered against this session and closes
  /// it when a stop names it. When false, a stop naming it is not enough and
  /// one explicit close is sent instead.
  final bool liveStreamReported;

  /// Last position the server was, or was about to be, told.
  final int positionTicks;

  final DateTime startedAt;
  final DateTime updatedAt;

  PendingStop copyWith({
    int? positionTicks,
    DateTime? updatedAt,
    bool? liveStreamReported,
    bool clearLiveStream = false,
  }) => PendingStop(
    key: key,
    serverKey: serverKey,
    itemId: itemId,
    mediaSourceId: mediaSourceId,
    playSessionId: playSessionId,
    liveStreamId: clearLiveStream ? null : liveStreamId,
    liveStreamReported: clearLiveStream
        ? false
        : (liveStreamReported ?? this.liveStreamReported),
    positionTicks: positionTicks ?? this.positionTicks,
    startedAt: startedAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );

  Map<String, dynamic> toJson() => <String, dynamic>{
    'key': key,
    'serverKey': serverKey,
    'itemId': itemId,
    'mediaSourceId': ?mediaSourceId,
    'playSessionId': ?playSessionId,
    'liveStreamId': ?liveStreamId,
    'liveStreamReported': liveStreamReported,
    'positionTicks': positionTicks,
    'startedAt': startedAt.toUtc().toIso8601String(),
    'updatedAt': updatedAt.toUtc().toIso8601String(),
  };

  /// Null for anything that is not a whole record, so one damaged entry
  /// cannot stop the rest being sent.
  static PendingStop? fromJson(Object? json) {
    if (json is! Map) return null;
    final key = json['key'];
    final serverKey = json['serverKey'];
    final itemId = json['itemId'];
    final startedAt = DateTime.tryParse('${json['startedAt']}');
    final updatedAt = DateTime.tryParse('${json['updatedAt']}');
    if (key is! String || key.isEmpty) return null;
    if (serverKey is! String || itemId is! String || itemId.isEmpty) {
      return null;
    }
    if (startedAt == null || updatedAt == null) return null;
    String? text(Object? value) =>
        (value is String && value.isNotEmpty) ? value : null;
    return PendingStop(
      key: key,
      serverKey: serverKey,
      itemId: itemId,
      mediaSourceId: text(json['mediaSourceId']),
      playSessionId: text(json['playSessionId']),
      liveStreamId: text(json['liveStreamId']),
      liveStreamReported: json['liveStreamReported'] == true,
      positionTicks: (json['positionTicks'] as num?)?.toInt() ?? 0,
      startedAt: startedAt,
      updatedAt: updatedAt,
    );
  }
}

/// Where [PendingStop] records live between launches. The app keeps them in
/// the device's preferences; tests keep them in memory.
abstract class PendingStopStore {
  Future<List<PendingStop>> load();

  /// Adds [stop], or replaces the record with the same key.
  Future<void> save(PendingStop stop);

  Future<void> remove(String key);
}

/// What one launch-time flush did, for the log.
class PendingStopFlushReport {
  const PendingStopFlushReport({
    this.sent = 0,
    this.failed = 0,
    this.expired = 0,
    this.liveClosed = 0,
    this.left = 0,
    this.ownedLiveStreamIds = const <String>[],
  });

  /// Stops the server answered.
  final int sent;

  /// Stops that did not land; their records stay for the next launch.
  final int failed;

  /// Records past their age limit, dropped without being sent.
  final int expired;

  /// Live streams let go, by a stop naming them or by an explicit close.
  final int liveClosed;

  /// Records left alone: another server's, or already tried this launch.
  final int left;

  /// The live streams this flush let go ([liveClosed]) or still owns (a stop
  /// that did not land keeps its record, live stream included, for the next
  /// launch), so the launch's other close, the lease's journal of opens,
  /// leaves them alone: every close is one decrement of the server's
  /// consumer count, and two closes of one stream take it from whoever else
  /// shares it. A stream whose stop landed but whose close did not is NOT
  /// here: no record holds it any more, so the journal's close is the one.
  final List<String> ownedLiveStreamIds;

  @override
  String toString() =>
      'sent=$sent failed=$failed expired=$expired liveClosed=$liveClosed '
      'left=$left';
}
