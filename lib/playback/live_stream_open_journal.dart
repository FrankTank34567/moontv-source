import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A written record of every live stream this client opens, made BEFORE the
/// open's request goes out, so a process that is killed with N pictures up
/// leaves N closes behind for the next launch instead of N streams nobody
/// will ever close (multi-picture design 2026-10-30, section 9: "a
/// prerequisite, not polish").
///
/// Why the owed closes and the pending stops were not enough. The owed-close
/// store keeps only closes that were SENT and failed. The pending-stop record
/// is written when a play session's start report goes out, and only the
/// big picture reports one: the small picture, the guide's corner preview
/// and every picture of a grid open a stream and never report a session. A
/// kill took those streams with it: an antenna stream holds its tuner until
/// Jellyfin's idle sweep (about ten minutes, measured 2026-09-24), an IPTV
/// stream is never reaped (CALM! TV copied to disk for five hours).
///
/// The life of an entry:
///  1. [begin], awaited before the request: the channel, the server, the
///     time, no id yet (the server makes the id up in its answer).
///  2. [opened] the moment the answer is in: the id is written.
///  3. [closed] when the close lands, or when another path has taken the
///     close over (a stop report that names the stream, whose own record
///     survives a kill): the entry goes.
/// What a launch finds left over ([takeLeftovers]) is closed then, before
/// anything is resolved to play: an M3U channel's id is the same on every
/// open, so a late close would end the stream the new launch just opened.
///
/// One gap is left, and named: a kill that lands while the open's request is
/// still in flight leaves an entry with no id. The server cannot be asked
/// which streams are open (Jellyfin has no such list), so such an entry is
/// reported in the log and dropped. It is one stream at most per picture that
/// was starting at the moment of the kill, never the pictures already up.
class LiveStreamOpenJournal {
  LiveStreamOpenJournal({
    required LiveStreamJournalStore store,
    String Function()? serverKey,
    DateTime Function()? clock,
    void Function(String message)? log,
  }) : _store = store,
       _serverKey = serverKey ?? (() => ''),
       _clock = clock ?? DateTime.now,
       _log = log ?? _defaultLog {
    _loaded = _load();
  }

  static void _defaultLog(String message) =>
      debugPrint('LiveStreamOpenJournal: $message');

  final LiveStreamJournalStore _store;
  final String Function() _serverKey;
  final DateTime Function() _clock;
  final void Function(String message) _log;

  /// A live stream id names nothing once the server has restarted, and an
  /// M3U id that old may by now be another viewer's stream (the same id on
  /// every open): such an entry is dropped unsent.
  static const Duration maxAge = Duration(hours: 12);

  /// Far more than any screen opens at once (a grid tops out at the tuner
  /// count plus a few internet pictures); the oldest go first past it.
  static const int maxEntries = 32;

  late final Future<void> _loaded;

  /// This launch's entries, by ticket.
  final Map<int, LiveStreamJournalEntry> _entries =
      <int, LiveStreamJournalEntry>{};

  /// What the previous launch left, until [takeLeftovers] hands it over.
  final List<LiveStreamJournalEntry> _leftovers = <LiveStreamJournalEntry>[];

  /// The servers whose leftovers have been handed over this launch. Per
  /// server, not once for the process: a switch to the other household's
  /// server in the same launch (or a sign-out and back in) must still get
  /// its own leftovers, and the same server must never get them twice (each
  /// is one close, and a second close of a shared stream takes it from
  /// whoever else shares it).
  final Set<String> _leftoversTakenFor = <String>{};

  int _nextTicket = 1;

  /// Writes are chained so a slow one can never land after a newer one.
  Future<void> _writes = Future<void>.value();

  Future<void> _load() async {
    try {
      final now = _clock();
      for (final entry in await _store.load()) {
        if (now.difference(entry.openedAt) > maxAge) continue;
        _leftovers.add(entry);
      }
    } catch (e) {
      _log('could not read the journal ($e)');
    }
  }

  /// Records that a live stream on [channelId] is about to be opened.
  /// Awaited by the caller BEFORE the request goes out; that is the point.
  Future<int> begin({
    required String channelId,
    String channelName = '',
  }) async {
    await _loaded;
    final ticket = _nextTicket++;
    _entries[ticket] = LiveStreamJournalEntry(
      channelId: channelId,
      channelName: channelName,
      serverKey: _serverKey(),
      openedAt: _clock(),
    );
    await _persist();
    return ticket;
  }

  /// The open answered. [liveStreamId] null or empty: it opened no managed
  /// stream (a recording, a file), and there is nothing to close later.
  ///
  /// A second open answered with an id already written down is a second
  /// entry: the server shared its stream and counted a second consumer, and
  /// one close is owed per consumer (a grid picture and the big picture
  /// tuned to its channel, 2026-10-31 23:30 local time). Until 2026-11-01 such an
  /// open was dropped as "joined", one close for two consumers: a kill
  /// mid-swap left a tuner held.
  Future<void> opened(int ticket, String? liveStreamId) async {
    final entry = _entries[ticket];
    if (entry == null) return;
    if (liveStreamId == null || liveStreamId.isEmpty) {
      _entries.remove(ticket);
    } else {
      _entries[ticket] = entry.withId(liveStreamId);
    }
    await _persist();
  }

  /// The open's request failed. Nothing the client can name was opened.
  Future<void> abandoned(int ticket) async {
    if (_entries.remove(ticket) == null) return;
    await _persist();
  }

  /// One consumer of the stream is closed, or its close is now another
  /// record's job: ONE entry with that id goes (a leftover first, then the
  /// oldest of this launch's), the rest stay owed. Unknown ids are ignored.
  Future<void> closed(String? liveStreamId) async {
    if (liveStreamId == null || liveStreamId.isEmpty) return;
    await _loaded;
    final leftover = _leftovers.indexWhere((e) => e.liveStreamId == liveStreamId);
    if (leftover >= 0) {
      _leftovers.removeAt(leftover);
      await _persist();
      return;
    }
    for (final ticket in _entries.keys) {
      if (_entries[ticket]!.liveStreamId == liveStreamId) {
        _entries.remove(ticket);
        await _persist();
        return;
      }
    }
  }

  /// Hands over, once, what the previous launch left for [serverKey]:
  /// entries with an id to close, and the opens that were still in flight
  /// (no id; reported, not closable). Another server's entries stay until
  /// that server is signed in again or they expire.
  Future<LiveStreamJournalLeftovers> takeLeftovers(String serverKey) async {
    await _loaded;
    if (!_leftoversTakenFor.add(serverKey)) {
      return const LiveStreamJournalLeftovers();
    }
    final mine = _leftovers.where((e) => e.serverKey == serverKey).toList();
    final closable = <LiveStreamJournalEntry>[];
    final inFlight = <LiveStreamJournalEntry>[];
    for (final entry in mine) {
      (entry.liveStreamId == null ? inFlight : closable).add(entry);
    }
    // The in-flight ones are reported and go now. The closable ones stay
    // written down until their close lands ([closed]): a kill during the
    // launch-time close must not lose them.
    _leftovers.removeWhere((e) => inFlight.contains(e));
    if (inFlight.isNotEmpty) await _persist();
    return LiveStreamJournalLeftovers(closable: closable, inFlight: inFlight);
  }

  /// Everything written down right now (this launch and leftovers), oldest
  /// first. For diagnostics and tests.
  List<LiveStreamJournalEntry> get entries => <LiveStreamJournalEntry>[
    ..._leftovers,
    ..._entries.values,
  ];

  Future<void> _persist() {
    final snapshot = entries;
    final kept = snapshot.length > maxEntries
        ? snapshot.sublist(snapshot.length - maxEntries)
        : snapshot;
    final next = _writes.then((_) async {
      try {
        await _store.save(kept);
      } catch (e) {
        _log('could not write the journal ($e)');
      }
    });
    _writes = next;
    return next;
  }
}

@immutable
class LiveStreamJournalEntry {
  const LiveStreamJournalEntry({
    required this.channelId,
    required this.serverKey,
    required this.openedAt,
    this.channelName = '',
    this.liveStreamId,
  });

  final String channelId;
  final String channelName;

  /// `<baseUrl>|<userId>`, the same key the pending stops use, so a close is
  /// only ever sent to the server the stream was opened on.
  final String serverKey;
  final DateTime openedAt;

  /// Null until the open answered.
  final String? liveStreamId;

  LiveStreamJournalEntry withId(String id) => LiveStreamJournalEntry(
    channelId: channelId,
    channelName: channelName,
    serverKey: serverKey,
    openedAt: openedAt,
    liveStreamId: id,
  );

  String get label => channelName.isEmpty ? channelId : channelName;

  Map<String, Object?> toJson() => <String, Object?>{
    'channelId': channelId,
    if (channelName.isNotEmpty) 'channelName': channelName,
    'serverKey': serverKey,
    'openedAt': openedAt.toUtc().toIso8601String(),
    if (liveStreamId != null) 'liveStreamId': liveStreamId,
  };

  /// Null for anything that is not a whole entry, so one damaged entry
  /// cannot stop the rest being closed.
  static LiveStreamJournalEntry? fromJson(Object? json) {
    if (json is! Map) return null;
    final channelId = json['channelId'];
    final serverKey = json['serverKey'];
    final openedAt = DateTime.tryParse('${json['openedAt']}');
    if (channelId is! String || channelId.isEmpty) return null;
    if (serverKey is! String || openedAt == null) return null;
    final id = json['liveStreamId'];
    final name = json['channelName'];
    return LiveStreamJournalEntry(
      channelId: channelId,
      channelName: name is String ? name : '',
      serverKey: serverKey,
      openedAt: openedAt,
      liveStreamId: id is String && id.isNotEmpty ? id : null,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is LiveStreamJournalEntry &&
      other.channelId == channelId &&
      other.serverKey == serverKey &&
      other.openedAt == openedAt &&
      other.liveStreamId == liveStreamId;

  @override
  int get hashCode => Object.hash(channelId, serverKey, openedAt, liveStreamId);

  @override
  String toString() =>
      'LiveStreamJournalEntry($label id=${liveStreamId ?? '-'})';
}

@immutable
class LiveStreamJournalLeftovers {
  const LiveStreamJournalLeftovers({
    this.closable = const <LiveStreamJournalEntry>[],
    this.inFlight = const <LiveStreamJournalEntry>[],
  });

  final List<LiveStreamJournalEntry> closable;
  final List<LiveStreamJournalEntry> inFlight;

  bool get isEmpty => closable.isEmpty && inFlight.isEmpty;
}

/// Where the journal lives between launches. The app keeps it in the
/// device's preferences; tests keep it in memory.
abstract class LiveStreamJournalStore {
  Future<List<LiveStreamJournalEntry>> load();
  Future<void> save(List<LiveStreamJournalEntry> entries);
}

class SharedPreferencesLiveStreamJournalStore
    implements LiveStreamJournalStore {
  SharedPreferencesLiveStreamJournalStore({
    Future<SharedPreferences> Function()? prefs,
  }) : _prefs = prefs ?? SharedPreferences.getInstance;

  final Future<SharedPreferences> Function() _prefs;

  static const String storageKey = 'moontv_live_stream_open_journal';

  @override
  Future<List<LiveStreamJournalEntry>> load() async {
    final prefs = await _prefs();
    final text = prefs.getString(storageKey);
    if (text == null || text.isEmpty) return const [];
    Object? decoded;
    try {
      decoded = jsonDecode(text);
    } catch (_) {
      return const [];
    }
    if (decoded is! List) return const [];
    return <LiveStreamJournalEntry>[
      for (final raw in decoded) ?LiveStreamJournalEntry.fromJson(raw),
    ];
  }

  @override
  Future<void> save(List<LiveStreamJournalEntry> entries) async {
    final prefs = await _prefs();
    if (entries.isEmpty) {
      await prefs.remove(storageKey);
      return;
    }
    await prefs.setString(
      storageKey,
      jsonEncode([for (final e in entries) e.toJson()]),
    );
  }
}

/// In memory, for tests and for a process that has nowhere to write.
class MemoryLiveStreamJournalStore implements LiveStreamJournalStore {
  List<LiveStreamJournalEntry> saved = <LiveStreamJournalEntry>[];
  int saves = 0;

  @override
  Future<List<LiveStreamJournalEntry>> load() async =>
      List<LiveStreamJournalEntry>.of(saved);

  @override
  Future<void> save(List<LiveStreamJournalEntry> entries) async {
    saves++;
    saved = List<LiveStreamJournalEntry>.of(entries);
  }
}
