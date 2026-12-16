import 'dart:convert';

import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import 'playback_exit_beacon.dart';

class PlaySessionService implements PlayerService, HandOffStopReporter {
  final MediaServerClient _client;

  /// Where a session's pending stop is kept between launches (see
  /// [PendingStop]). Null keeps the old behaviour: nothing is kept.
  final PendingStopStore? _pendingStops;
  final DateTime Function() _clock;

  PlaySessionService(
    this._client, {
    PendingStopStore? pendingStops,
    DateTime Function()? clock,
  }) : _pendingStops = pendingStops,
       _clock = clock ?? DateTime.now;

  /// A pending stop older than this is dropped without being sent: the
  /// server's idle sweep has long since stopped the session, and a live
  /// stream id that old may by now name another viewer's stream (an M3U
  /// channel's id is the same every time it is opened).
  static const Duration pendingStopMaxAge = Duration(days: 3);

  /// Records of sessions this process started and has not yet seen answered,
  /// by key. A launch-time flush never touches these, and a progress report
  /// only moves a record that is still here, so one landing after the stop
  /// cannot bring the record back.
  final Map<String, PendingStop> _openRecords = <String, PendingStop>{};

  /// Records already tried in this process, across every instance (a server
  /// switch builds a new service), so each is tried once per launch.
  static final Set<String> _triedThisLaunch = <String>{};

  /// For tests that play a second launch in one process.
  static void debugForgetLaunchAttempts() => _triedThisLaunch.clear();

  Future<PendingStopFlushReport>? _flush;

  /// Where Jellyfin starts and stops keeping a resume position, in percent of
  /// the runtime (`ServerConfiguration.MinResumePct` / `MaxResumePct`, used by
  /// `UserDataManager.UpdatePlayState`). These are Jellyfin's defaults, and
  /// the household server's `/System/Configuration` reads the same, 5 and 90;
  /// a client that is not an administrator cannot read them at run time.
  static const double _minResumePct = 5;
  static const double _maxResumePct = 90;

  /// Sessions that started near the beginning of an item the server had
  /// marked played, by record key: a rewatch. See [_clearPlayedIfRewatching].
  final Map<String, ({String itemId, int runtimeTicks})> _rewatches =
      <String, ({String itemId, int runtimeTicks})>{};

  String get _serverKey => '${_client.baseUrl}|${_client.userId ?? ''}';

  static String _recordKey(dynamic mediaItem, StreamResolutionResult r) {
    final playSessionId = r.playSessionId;
    if (playSessionId != null && playSessionId.isNotEmpty) return playSessionId;
    return 'item:${MediaStreamResolver.extractItemId(mediaItem)}';
  }

  /// Live streams the server has been told this client plays, one entry per
  /// play session (`<PlaySessionId>|<LiveStreamId>`), added when a start or
  /// progress report naming the stream was answered.
  ///
  /// Why it matters. Jellyfin registers a reported LiveStreamId against the
  /// session (`SessionManager.UpdateLiveStreamActiveSessionMappings`, called
  /// from OnPlaybackStart and OnPlaybackProgress), and a Stopped naming a
  /// registered id closes the stream itself (`OnPlaybackStopped` calls
  /// `CloseLiveStreamIfNeededAsync`). A stream that was never registered is
  /// closed by that call only when nobody else registered it either, so for
  /// those the stop leaves the id out and closes the old way, with one
  /// `/LiveStreams/Close`.
  final Set<String> _liveStreamsReported = <String>{};

  /// Play sessions whose live stream this service has already let go, so the
  /// manager's designed second stop for one play session (its answer to a
  /// progress report that landed after the first) closes nothing again.
  /// Every close is a decrement of the server's consumer count
  /// (`MediaSourceManager.CloseLiveStream`), and a second one takes the
  /// stream from whoever else shares it.
  final Set<String> _liveStreamsReleased = <String>{};
  static const int _maxRemembered = 64;

  static String? _liveKey(StreamResolutionResult resolution, String? id) {
    if (id == null || id.isEmpty) return null;
    return '${resolution.playSessionId ?? ''}|$id';
  }

  static void _remember(Set<String> set, String key) {
    set.remove(key);
    set.add(key);
    while (set.length > _maxRemembered) {
      set.remove(set.first);
    }
  }

  @override
  Future<void> onPlaybackStart(
    dynamic mediaItem,
    StreamResolutionResult resolution, {
    int? positionTicks,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
  }) async {
    final held = resolution.heldLiveStreamId;
    final report = PlaybackStartReport(
      itemId: MediaStreamResolver.extractItemId(mediaItem),
      mediaSourceId: resolution.mediaSourceId,
      playSessionId: resolution.playSessionId,
      playMethod: _toPlayMethod(resolution.playMethod),
      positionTicks: positionTicks,
      audioStreamIndex: audioStreamIndex,
      subtitleStreamIndex: subtitleStreamIndex,
      liveStreamId: held,
    );
    _noteRewatch(mediaItem, resolution, positionTicks ?? 0);
    _noteLengthUnknown(mediaItem, resolution);
    // Written before the report goes out: a process that dies while it is
    // in flight has still told the server something.
    await _openPendingStop(mediaItem, resolution, positionTicks ?? 0);
    await _client.playbackApi.reportPlaybackStart(report.toJson());
    _noteLiveStreamReported(resolution, held);
    await _movePendingStop(
      mediaItem,
      resolution,
      positionTicks ?? 0,
      liveStreamReported: held != null,
    );
    _armExitBeacon(mediaItem, resolution, positionTicks ?? 0);
  }

  void _noteLiveStreamReported(StreamResolutionResult resolution, String? held) {
    final key = _liveKey(resolution, held);
    if (key == null || _liveStreamsReleased.contains(key)) return;
    _remember(_liveStreamsReported, key);
  }

  @override
  Future<void> onPlaybackProgress(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool isPaused = false,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
  }) async {
    final held = resolution.heldLiveStreamId;
    final report = PlaybackProgressReport(
      itemId: MediaStreamResolver.extractItemId(mediaItem),
      mediaSourceId: resolution.mediaSourceId,
      playSessionId: resolution.playSessionId,
      positionTicks: position.inMicroseconds * 10,
      isPaused: isPaused,
      audioStreamIndex: audioStreamIndex,
      subtitleStreamIndex: subtitleStreamIndex,
      liveStreamId: held,
    );
    try {
      await _client.playbackApi.reportPlaybackProgress(report.toJson());
    } catch (_) {
      await _movePendingStop(
        mediaItem,
        resolution,
        position.inMicroseconds * 10,
      );
      rethrow;
    }
    _noteLiveStreamReported(resolution, held);
    await _movePendingStop(
      mediaItem,
      resolution,
      position.inMicroseconds * 10,
      liveStreamReported: held != null,
    );
    await _clearPlayedIfRewatching(
      _recordKey(mediaItem, resolution),
      position.inMicroseconds * 10,
    );
    await _keepPlaceIfLengthUnknown(
      _recordKey(mediaItem, resolution),
      position.inMicroseconds * 10,
    );
    _armExitBeacon(mediaItem, resolution, position.inMicroseconds * 10);
  }

  @override
  Future<void> onPlaybackStop(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool failed = false,
  }) async {
    PlaybackExitBeacon.disarm();
    final rewatchKey = _recordKey(mediaItem, resolution);
    await _clearPlayedIfRewatching(rewatchKey, position.inMicroseconds * 10);
    _rewatches.remove(rewatchKey);
    // Which of the two ways this stop lets go of a live stream, if it has one:
    // by naming it in the Stopped (the server registered it for this session,
    // so the server closes it), or by one explicit close afterwards. Never
    // both, and nothing at all when this play session already let it go.
    final liveStreamId = resolution.liveStreamId;
    final liveKey = _liveKey(resolution, liveStreamId);
    // A session played from an upstream URL let its stream go at start
    // (PlaybackManager's close right after the start report): that was this
    // play session's one decrement, so the stop sends none.
    final alreadyReleased =
        liveKey != null &&
        (_liveStreamsReleased.contains(liveKey) ||
            resolution.liveStreamLetGoAtStart);
    final serverCloses = liveKey != null &&
        !alreadyReleased &&
        _liveStreamsReported.contains(liveKey);
    // Claimed NOW, before the first await: a second stop of the same play
    // session racing this one (CALM! over live's return, 2026-11-22: two
    // Stopped 34 ms apart, both naming the live stream) must see it let go
    // and name nothing. Jellyfin took one consumer off for each, closed the
    // shared stream the house's buffer recorder was also reading, and the
    // buffer died.
    if (liveKey != null && !alreadyReleased) {
      _liveStreamsReported.remove(liveKey);
      _remember(_liveStreamsReleased, liveKey);
    }
    final report = _stopReport(
      mediaItem,
      resolution,
      position.inMicroseconds * 10,
      liveStreamId: serverCloses ? liveStreamId : null,
      failed: failed,
    );
    Object? reportError;
    StackTrace? reportStackTrace;
    var stopLanded = false;
    try {
      // Audiobooks get their stop like every other item (handoff spec
      // .spec/HANDOFF-SHARED-STATE-2026-09-25.md, section 3). The stop used
      // to be skipped for them, on the belief that Jellyfin's percentage
      // resume thresholds would wipe a long book's place. Jellyfin measures
      // an AudioBook in minutes instead (UserDataManager.UpdatePlayState:
      // MinAudiobookResume / MaxAudiobookResume, 5 and 5 on the household
      // server), the progress reports already moved PlaybackPositionTicks
      // every 5 s, and the skipped stop only left the session open until the
      // server's 5-minute idle sweep stopped it at the last progress
      // position, a few seconds short of where the listener stopped.
      await _client.playbackApi.reportPlaybackStopped(report.toJson());
      stopLanded = true;
    } catch (error, stackTrace) {
      reportError = error;
      reportStackTrace = stackTrace;
    }

    var released = alreadyReleased;
    if (liveKey != null && !alreadyReleased) {
      released = serverCloses && stopLanded;
      if (!released) {
        try {
          await _client.playbackApi.closeLiveStream(liveStreamId!);
          released = true;
        } catch (_) {}
      }
      if (!released) {
        // Not let go after all: put the claim back so a later stop can.
        _liveStreamsReleased.remove(liveKey);
        if (serverCloses) _remember(_liveStreamsReported, liveKey);
      }
    }

    await _settlePendingStop(
      mediaItem,
      resolution,
      position.inMicroseconds * 10,
      answered: reportError == null,
      liveStreamReleased: released,
    );

    if (stopLanded) {
      await _keepPlaceIfLengthUnknown(
        rewatchKey,
        position.inMicroseconds * 10,
        stopping: true,
      );
    } else {
      _lengthUnknown.remove(rewatchKey);
    }

    if (reportError != null) {
      Error.throwWithStackTrace(reportError, reportStackTrace!);
    }
  }

  @override
  bool get handsOffStops => true;

  /// The session ends and its stream goes on under another picture of this
  /// device (the two-pictures swap, the big picture kept for "Back to N
  /// pictures"; the owner 2026-11-14, "stay connected"). The Stopped names neither
  /// the live stream nor the play session: Jellyfin closes a live stream a
  /// stop names (`SessionManager.OnPlaybackStopped`) and ends every
  /// conversion of the play session a stop names
  /// (`PlaystateController.ReportPlaybackStopped`), and the picture taking
  /// the stream is still reading both. That picture reports its own session
  /// and its release closes the stream, once; nothing here owes a close, and
  /// the kept record for the next launch is settled as answered.
  @override
  Future<void> onPlaybackHandedOff(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position,
  ) async {
    PlaybackExitBeacon.disarm();
    final ticks = position.inMicroseconds * 10;
    final rewatchKey = _recordKey(mediaItem, resolution);
    await _clearPlayedIfRewatching(rewatchKey, ticks);
    _rewatches.remove(rewatchKey);
    final liveKey = _liveKey(resolution, resolution.liveStreamId);
    if (liveKey != null) _liveStreamsReported.remove(liveKey);
    try {
      await _client.playbackApi.reportPlaybackStopped(PlaybackStopReport(
        itemId: MediaStreamResolver.extractItemId(mediaItem),
        mediaSourceId: resolution.mediaSourceId,
        positionTicks: ticks,
      ).toJson());
    } catch (_) {
      // The next start on this device replaces it on the server anyway.
    }
    await _settlePendingStop(
      mediaItem,
      resolution,
      ticks,
      answered: true,
      liveStreamReleased: false,
    );
  }

  /// A session that starts below the resume band of an item the server has
  /// marked played is a rewatch from the beginning (Start over, or Play on a
  /// watched item).
  void _noteRewatch(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    int startTicks,
  ) {
    final key = _recordKey(mediaItem, resolution);
    _rewatches.remove(key);
    final raw = _rawItem(mediaItem);
    if (raw == null) return;
    final userData = raw['UserData'];
    if (userData is! Map || userData['Played'] != true) return;
    final runtime = raw['RunTimeTicks'];
    if (runtime is! num || runtime <= 0) return;
    if (startTicks * 100 >= runtime * _minResumePct) return;
    _rewatches[key] = (
      itemId: MediaStreamResolver.extractItemId(mediaItem),
      runtimeTicks: runtime.toInt(),
    );
  }

  /// A rewatch that reaches the resume band clears the played flag, once.
  ///
  /// Why. Jellyfin never clears Played on its own: a start leaves it alone
  /// for video (`SessionManager.OnPlaybackStart`) and a stop in the middle
  /// only moves the position (`UserDataManager.UpdatePlayState`). So a
  /// watched episode played again from 0 and left at 11:19 read "played" and
  /// "34 percent" at once (audit 2.4, S07E02), which no other device can
  /// read as "in progress". From the point the server keeps a resume
  /// position the row now says what is true: not finished, and where. Before
  /// that point a quick look keeps the tick; past the end of the band the
  /// server marks it played itself. Only the flag goes
  /// ([UserLibraryApi.clearPlayedFlag]), never the play count.
  Future<void> _clearPlayedIfRewatching(String key, int positionTicks) async {
    final rewatch = _rewatches[key];
    if (rewatch == null) return;
    final percent = positionTicks * 100 / rewatch.runtimeTicks;
    if (percent < _minResumePct || percent > _maxResumePct) return;
    _rewatches.remove(key);
    try {
      await _client.userLibraryApi.clearPlayedFlag(rewatch.itemId);
    } catch (_) {
      // The row stays as it was; the session carries on regardless.
    }
  }

  /// Sessions of an item whose running time the server did not know when
  /// they started, by record key: the item id. See [_keepPlaceIfLengthUnknown].
  final Map<String, String> _lengthUnknown = <String, String>{};

  /// What a viewer keeps a place in: video, and a recording still being
  /// written. Never a channel or a programme, which have no length either.
  static const Set<String> _placeKeptTypes = {
    'Recording',
    'Episode',
    'Movie',
    'Video',
    'MusicVideo',
  };

  void _noteLengthUnknown(
    dynamic mediaItem,
    StreamResolutionResult resolution,
  ) {
    final key = _recordKey(mediaItem, resolution);
    _lengthUnknown.remove(key);
    if (resolution.isLocalMedia) return;
    final raw = _rawItem(mediaItem);
    if (raw == null) return;
    if (!_placeKeptTypes.contains(raw['Type']?.toString())) return;
    final runtime = raw['RunTimeTicks'];
    if (runtime is num && runtime > 0) return;
    _lengthUnknown[key] = MediaStreamResolver.extractItemId(mediaItem);
  }

  /// Puts the viewer's real place back on an item whose running time the
  /// server does not know, right after a progress report or the stop landed.
  ///
  /// Why. Jellyfin's `UserDataManager.UpdatePlayState` takes a report on an
  /// item with no known running time as the end: Played, position 0 (its own
  /// comment: "If we don't know the runtime we'll just have to assume it was
  /// fully played"). A recording still being written has none until it
  /// finishes, so the first progress report marked it watched, the server's
  /// resume list dropped it on every device, and the place was lost (the owner,
  /// 2026-11-14, the Spartans game on a television: "It also
  /// fell off of continue watching"). After each report this writes "not
  /// played, at this position" (`PlaceKeepingApi.keepPlace`).
  ///
  /// At the stop the item is read first: one that finished while it was
  /// watched has its running time now, and the server's own rules stand.
  /// A failure changes nothing about the session.
  Future<void> _keepPlaceIfLengthUnknown(
    String key,
    int positionTicks, {
    bool stopping = false,
  }) async {
    final itemId = stopping ? _lengthUnknown.remove(key) : _lengthUnknown[key];
    if (itemId == null || itemId.isEmpty) return;
    final api = _client.userLibraryApi;
    if (api is! PlaceKeepingApi) return;
    try {
      if (stopping) {
        final item = await api.getItem(itemId);
        final runtime = item['RunTimeTicks'];
        if (runtime is num && runtime > 0) return;
      }
      await (api as PlaceKeepingApi).keepPlace(
        itemId,
        positionTicks: positionTicks,
      );
    } catch (_) {
      // The server keeps what it wrote; Home still shows a recording being
      // written that was started (started_recordings.dart in the app).
    }
  }

  static Map? _rawItem(dynamic mediaItem) {
    if (mediaItem is Map) return mediaItem;
    try {
      final raw = mediaItem.rawData;
      if (raw is Map) return raw;
    } catch (_) {}
    return null;
  }

  // Audiobooks included since their stop is sent (see onPlaybackStop).
  bool _keepsPendingStop(dynamic mediaItem, StreamResolutionResult r) =>
      _pendingStops != null && !r.isLocalMedia;

  Future<void> _openPendingStop(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    int positionTicks,
  ) async {
    if (!_keepsPendingStop(mediaItem, resolution)) return;
    final at = _clock();
    final record = PendingStop(
      key: _recordKey(mediaItem, resolution),
      serverKey: _serverKey,
      itemId: MediaStreamResolver.extractItemId(mediaItem),
      mediaSourceId: resolution.mediaSourceId,
      playSessionId: resolution.playSessionId,
      liveStreamId: resolution.heldLiveStreamId,
      positionTicks: positionTicks,
      startedAt: at,
      updatedAt: at,
    );
    _openRecords[record.key] = record;
    await _writePendingStop(record);
  }

  Future<void> _movePendingStop(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    int positionTicks, {
    bool? liveStreamReported,
  }) async {
    if (!_keepsPendingStop(mediaItem, resolution)) return;
    final key = _recordKey(mediaItem, resolution);
    final record = _openRecords[key];
    if (record == null) return;
    final moved = record.copyWith(
      positionTicks: positionTicks,
      updatedAt: _clock(),
      liveStreamReported:
          (liveStreamReported ?? false) || record.liveStreamReported,
    );
    _openRecords[key] = moved;
    await _writePendingStop(moved);
  }

  /// The stop for a session went out. Answered: the record goes. Not
  /// answered: it stays for the next launch, at the stop's position, and
  /// without its live stream when that was let go some other way.
  Future<void> _settlePendingStop(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    int positionTicks, {
    required bool answered,
    required bool liveStreamReleased,
  }) async {
    final store = _pendingStops;
    if (store == null) return;
    final key = _recordKey(mediaItem, resolution);
    final record = _openRecords.remove(key);
    try {
      if (answered) {
        await store.remove(key);
      } else if (record != null) {
        await store.save(
          record.copyWith(
            positionTicks: positionTicks,
            updatedAt: _clock(),
            clearLiveStream: liveStreamReleased,
          ),
        );
      }
    } catch (_) {
      // Keeping the record is a courtesy to the server; it must never be the
      // reason a stop fails.
    }
  }

  Future<void> _writePendingStop(PendingStop record) async {
    try {
      await _pendingStops?.save(record);
    } catch (_) {}
  }

  /// Sends the stop for every session a previous launch left unanswered on
  /// this server, once per launch. The app awaits this before resolving
  /// anything to play: a late stop naming a live stream would otherwise close
  /// a stream the new session had just opened under the same id (an M3U
  /// channel's id never changes), and a late Stopped clears whatever the
  /// server thinks this device is playing now.
  ///
  /// How each record is let go matches [onPlaybackStop]: a live stream the
  /// server had registered for the session is named in the stop and the
  /// server closes it; one it never had is closed with one explicit
  /// `/LiveStreams/Close`. A stop that does not land keeps its record for the
  /// next launch; a record older than [pendingStopMaxAge] is dropped unsent.
  Future<PendingStopFlushReport> flushPendingStops() =>
      _flush ??= _flushPendingStops();

  Future<PendingStopFlushReport> _flushPendingStops() async {
    final store = _pendingStops;
    if (store == null) return const PendingStopFlushReport();
    List<PendingStop> records;
    try {
      records = await store.load();
    } catch (_) {
      return const PendingStopFlushReport();
    }
    final now = _clock();
    var sent = 0, failed = 0, expired = 0, liveClosed = 0, left = 0;
    final ownedIds = <String>[];
    for (final record in records) {
      if (_openRecords.containsKey(record.key)) continue;
      if (record.serverKey != _serverKey ||
          _triedThisLaunch.contains(record.key)) {
        left++;
        continue;
      }
      if (now.difference(record.updatedAt) > pendingStopMaxAge) {
        expired++;
        try {
          await store.remove(record.key);
        } catch (_) {}
        continue;
      }
      _triedThisLaunch.add(record.key);

      final liveStreamId = record.liveStreamId;
      final serverCloses = liveStreamId != null && record.liveStreamReported;
      final report = PlaybackStopReport(
        itemId: record.itemId,
        mediaSourceId: record.mediaSourceId,
        playSessionId: record.playSessionId,
        positionTicks: record.positionTicks,
        liveStreamId: serverCloses ? liveStreamId : null,
      );
      var landed = false;
      try {
        await _client.playbackApi.reportPlaybackStopped(report.toJson());
        landed = true;
      } catch (_) {}

      var released = serverCloses && landed;
      if (liveStreamId != null && !serverCloses) {
        try {
          await _client.playbackApi.closeLiveStream(liveStreamId);
          released = true;
        } catch (_) {}
      }
      if (released) liveClosed++;
      if (liveStreamId != null && (released || !landed)) {
        ownedIds.add(liveStreamId);
      }

      try {
        if (landed) {
          sent++;
          await store.remove(record.key);
        } else {
          failed++;
          if (released) {
            await store.save(record.copyWith(clearLiveStream: true));
          }
        }
      } catch (_) {}
    }
    return PendingStopFlushReport(
      sent: sent,
      failed: failed,
      expired: expired,
      liveClosed: liveClosed,
      left: left,
      ownedLiveStreamIds: ownedIds,
    );
  }

  /// Throws when the close did not land, so the caller (the lease) can owe
  /// it and try again. Swallowing it here recorded every failed close as
  /// done (audit 2026-10-11, A-1). The close inside [onPlaybackStop] keeps
  /// its own guard: that path reports the stop first.
  @override
  Future<void> closeLiveStream(String liveStreamId) async {
    if (liveStreamId.isEmpty) return;
    await _client.playbackApi.closeLiveStream(liveStreamId);
  }

  @override
  Future<void> stopTranscoding(StreamResolutionResult resolution) async {
    final playSessionId = resolution.playSessionId;
    if (playSessionId == null || playSessionId.isEmpty) return;
    try {
      await _client.playbackApi.stopActiveEncodings(
        deviceId: _client.deviceInfo.id,
        playSessionId: playSessionId,
      );
    } catch (_) {}
  }

  void _armExitBeacon(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    int positionTicks,
  ) {
    // Audiobooks included since their stop is sent (see onPlaybackStop).
    if (!PlaybackExitBeacon.supported) {
      return;
    }
    final token = _client.accessToken;
    if (token == null || token.isEmpty) {
      return;
    }
    final report = _stopReport(mediaItem, resolution, positionTicks);
    PlaybackExitBeacon.arm(
      url: '${_client.baseUrl}/Sessions/Playing/Stopped?ApiKey=$token',
      body: jsonEncode(report.toJson()),
    );
  }

  PlaybackStopReport _stopReport(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    int positionTicks, {
    String? liveStreamId,
    bool failed = false,
  }) {
    return PlaybackStopReport(
      itemId: MediaStreamResolver.extractItemId(mediaItem),
      mediaSourceId: resolution.mediaSourceId,
      playSessionId: resolution.playSessionId,
      positionTicks: positionTicks,
      liveStreamId: liveStreamId,
      failed: failed,
    );
  }

  static PlayMethod _toPlayMethod(StreamPlayMethod method) => switch (method) {
    StreamPlayMethod.directPlay => PlayMethod.directPlay,
    StreamPlayMethod.directStream => PlayMethod.directStream,
    StreamPlayMethod.transcode => PlayMethod.transcode,
  };

  @override
  void dispose() {
    PlaybackExitBeacon.disarm();
  }
}
