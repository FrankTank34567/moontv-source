import 'dart:async';

import 'package:server_core/server_core.dart';

import '../../util/calendar_days.dart';

/// WHY A SHOWING A SERIES RULE COVERS WILL NOT RECORD.
///
/// the owner, 2026-11-21: *"The guide has an orange clock over every episode of
/// shows set to record always. Shouldn't it only be over episodes getting
/// recorded?"* Jellyfin puts `SeriesTimerId` on EVERY programme of a series
/// that has a rule, the ones the rule turns down included, and `TimerId`
/// only on the ones it booked (measured on the remote site 2026-11-21: of 121
/// showings with a rule over two days, 6 carried a `TimerId`; 73 more were
/// on a channel their rule does not use, 11 were repeats under a new-only
/// rule, 31 were bookings the rule had stood down). So a mark is drawn only
/// on a showing with a `TimerId`, and a showing with a rule but no booking
/// gets no mark and, where it is asked about, one of these sentences.
///
/// The reasons are Jellyfin's own, in the order it applies them when it
/// decides whether a rule's booking stands (EmbyTV
/// `ShouldCancelTimerForSeriesTimer`): not the rule's time of day, a repeat
/// under a new-only rule, not the rule's channel, already in the library.
/// The last one leaves a cancelled booking behind and so does a person
/// cancelling a single showing, and the server says nothing about which it
/// was (no field on the timer and none on the Unified Search plugin; the
/// household's sweeps record no reason either). That case is said as both,
/// never guessed at.
enum SeriesSkipKind {
  /// The rule records on one channel and this is another.
  otherChannel,

  /// The rule records at one time of day and this is another.
  otherTime,

  /// The rule records new episodes only and this is a repeat.
  newOnly,

  /// The rule has booked another showing of this same episode.
  otherShowing,

  /// The booking was stood down, and the rule skips episodes the library
  /// already has: one of the two, and the server does not say which.
  heldOrCancelled,

  /// The booking was cancelled.
  cancelled,

  /// Nothing the app can read says why.
  unknown,
}

/// One answer: the reason and what the sentence names.
class SeriesSkip {
  const SeriesSkip(
    this.kind, {
    this.ruleChannelName,
    this.ruleStartLocal,
    this.otherStartLocal,
    this.otherChannelName,
  });

  final SeriesSkipKind kind;

  /// The channel the rule records on, for [SeriesSkipKind.otherChannel].
  final String? ruleChannelName;

  /// The rule's time of day, for [SeriesSkipKind.otherTime].
  final DateTime? ruleStartLocal;

  /// The showing booked instead, for [SeriesSkipKind.otherShowing].
  final DateTime? otherStartLocal;
  final String? otherChannelName;

  /// The neutral line when nothing better can be said.
  static const String plain = 'Not recording this one';

  /// The line a details panel shows, in plain words and without dashes; the
  /// times through [formatTime] so they follow the viewer's 12/24-hour
  /// setting.
  String sentence({
    required DateTime nowLocal,
    required String Function(DateTime) formatTime,
  }) {
    switch (kind) {
      case SeriesSkipKind.otherChannel:
        final ch = ruleChannelName?.trim();
        return ch == null || ch.isEmpty
            ? '$plain: recording every episode is set to another channel only'
            : '$plain: recording every episode is set to $ch only';
      case SeriesSkipKind.otherTime:
        final at = ruleStartLocal;
        return at == null
            ? '$plain: recording every episode is set to another time only'
            : '$plain: recording every episode is set to the '
                '${formatTime(at)} showing only';
      case SeriesSkipKind.newOnly:
        return '$plain: recording every episode is set to new episodes only';
      case SeriesSkipKind.otherShowing:
        final at = otherStartLocal;
        if (at == null) return '$plain: another showing of it records instead';
        final ch = otherChannelName?.trim();
        final on = ch == null || ch.isEmpty ? '' : ' on $ch';
        return '$plain: this episode records '
            '${_dayWord(at, nowLocal)} ${formatTime(at)}$on instead';
      case SeriesSkipKind.heldOrCancelled:
        return '$plain: already in your library, or the showing was cancelled';
      case SeriesSkipKind.cancelled:
        return '$plain: the showing was cancelled';
      case SeriesSkipKind.unknown:
        return plain;
    }
  }

  static const _weekdays = <String>[
    'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun', //
  ];

  static String _dayWord(DateTime at, DateTime nowLocal) {
    // Calendar days: two local midnights are 23 hours apart on the day the
    // clocks go forward, and tomorrow's showing was called today's.
    final days = calendarDaysBetween(nowLocal, at);
    if (days == 0) return 'today';
    if (days == 1) return 'tomorrow';
    return _weekdays[at.weekday - 1];
  }
}

/// A showing as the explanation needs it: who it is and when.
class SeriesSkipSubject {
  const SeriesSkipSubject({
    required this.programId,
    required this.seriesTimerId,
    required this.channelId,
    required this.startUtc,
    this.isRepeat = false,
    this.episodeTitle,
    this.seasonNumber,
    this.episodeNumber,
  });

  final String programId;
  final String seriesTimerId;
  final String channelId;
  final DateTime startUtc;
  final bool isRepeat;
  final String? episodeTitle;
  final int? seasonNumber;
  final int? episodeNumber;
}

/// One series rule and the bookings it has made, cancelled ones included:
/// `/LiveTv/SeriesTimers` (the rule) and `/LiveTv/Timers?SeriesTimerId=`.
class SeriesRuleBookings {
  SeriesRuleBookings({
    required this.rule,
    required List<Map<String, dynamic>> timers,
  }) : _timers = timers;

  /// The rule, or null when the server no longer lists it.
  final Map<String, dynamic>? rule;
  final List<Map<String, dynamic>> _timers;

  /// Jellyfin's statuses for a booking that will not record.
  static bool _stoodDown(Map<String, dynamic> t) {
    final s = t['Status']?.toString();
    return s == 'Cancelled' || s == 'Aborted';
  }

  /// Whether the rule holds a booking for [programId] that will record: a
  /// timer the app knows of, for a programme whose own row has not caught
  /// up yet.
  bool books(String programId) => _timers.any(
        (t) => t['ProgramId']?.toString() == programId && !_stoodDown(t),
      );

  /// Why [s] will not record. Each test reads only what the rule or its
  /// bookings say, so a reason is never invented: when none of them holds,
  /// the answer is [SeriesSkipKind.unknown] and the line is the plain one.
  SeriesSkip explain(SeriesSkipSubject s) {
    final r = rule;
    if (r != null) {
      final ruleChannel = r['ChannelId']?.toString() ?? '';
      if (r['RecordAnyChannel'] != true &&
          ruleChannel.isNotEmpty &&
          ruleChannel != s.channelId) {
        return SeriesSkip(
          SeriesSkipKind.otherChannel,
          ruleChannelName: r['ChannelName']?.toString(),
        );
      }
      if (r['RecordAnyTime'] != true) {
        final ruleStart = DateTime.tryParse(r['StartDate']?.toString() ?? '');
        // Jellyfin compares the time of day in UTC and allows ten minutes.
        if (ruleStart != null &&
            _minutesApart(ruleStart.toUtc(), s.startUtc.toUtc()) >= 10) {
          return SeriesSkip(
            SeriesSkipKind.otherTime,
            ruleStartLocal: ruleStart.toLocal(),
          );
        }
      }
      if (r['RecordNewOnly'] == true && s.isRepeat) {
        return const SeriesSkip(SeriesSkipKind.newOnly);
      }
    }
    final other = _otherShowingOfSameEpisode(s);
    if (other != null) {
      return SeriesSkip(
        SeriesSkipKind.otherShowing,
        otherStartLocal:
            DateTime.tryParse(other['StartDate']?.toString() ?? '')?.toLocal(),
        otherChannelName: other['ChannelName']?.toString(),
      );
    }
    final own = _timers.where((t) => t['ProgramId']?.toString() == s.programId);
    if (own.any(_stoodDown)) {
      return SeriesSkip(
        r?['SkipEpisodesInLibrary'] == true
            ? SeriesSkipKind.heldOrCancelled
            : SeriesSkipKind.cancelled,
      );
    }
    return const SeriesSkip(SeriesSkipKind.unknown);
  }

  Map<String, dynamic>? _otherShowingOfSameEpisode(SeriesSkipSubject s) {
    final title = s.episodeTitle?.trim().toLowerCase() ?? '';
    final season = s.seasonNumber;
    final episode = s.episodeNumber;
    if (title.isEmpty && (season == null || episode == null)) return null;
    for (final t in _timers) {
      if (_stoodDown(t)) continue;
      if (t['ProgramId']?.toString() == s.programId) continue;
      final p = (t['ProgramInfo'] as Map?)?.cast<String, dynamic>() ?? t;
      final otherTitle =
          p['EpisodeTitle']?.toString().trim().toLowerCase() ?? '';
      final sameTitle = title.isNotEmpty && otherTitle == title;
      final sameNumber = season != null &&
          episode != null &&
          (p['ParentIndexNumber'] as num?)?.toInt() == season &&
          (p['IndexNumber'] as num?)?.toInt() == episode;
      if (sameTitle || sameNumber) return t;
    }
    return null;
  }

  static int _minutesApart(DateTime a, DateTime b) {
    final am = a.hour * 60 + a.minute;
    final bm = b.hour * 60 + b.minute;
    final d = (am - bm).abs();
    return d > 720 ? 1440 - d : d;
  }
}

/// The bookings of the series rules the viewer has asked about, read once
/// and kept, so moving through the guide or watching a showing for an hour
/// costs one pair of small requests per rule, not one per cell or per
/// minute. Emptied whenever the guide loads or refreshes and after any
/// record action ([invalidate]), so what it says never outlives the
/// bookings it was read from by more than [maxAge].
class SeriesSkipCache {
  SeriesSkipCache._();

  static final SeriesSkipCache instance = SeriesSkipCache._();

  static const Duration maxAge = Duration(minutes: 10);

  final Map<String, _Entry> _entries = {};
  Object? _owner;
  int _generation = 0;

  /// Forgets every rule's bookings.
  void invalidate() {
    _entries.clear();
    _generation++;
  }

  /// The bookings already read for [seriesTimerId] by [client], or null.
  SeriesRuleBookings? peek(MediaServerClient client, String seriesTimerId) {
    if (!identical(_owner, client)) return null;
    final e = _entries[seriesTimerId];
    if (e == null || e.value == null) return null;
    if (DateTime.now().difference(e.at) > maxAge) return null;
    return e.value;
  }

  /// The bookings for [seriesTimerId], read from the server at most once per
  /// [maxAge] (one request in flight per rule). Null when the server could
  /// not be asked: the caller then says the plain line.
  Future<SeriesRuleBookings?> get(
    MediaServerClient client,
    String seriesTimerId,
  ) {
    if (!identical(_owner, client)) {
      _owner = client;
      invalidate();
    }
    final e = _entries[seriesTimerId];
    if (e != null && DateTime.now().difference(e.at) <= maxAge) {
      return e.pending ?? Future.value(e.value);
    }
    final generation = _generation;
    final entry = _Entry(DateTime.now());
    entry.pending = _read(client, seriesTimerId).then((value) {
      if (generation == _generation &&
          identical(_entries[seriesTimerId], entry)) {
        entry.value = value;
        entry.pending = null;
        // A failed read is not kept: the next ask tries again.
        if (value == null) _entries.remove(seriesTimerId);
      }
      return value;
    });
    _entries[seriesTimerId] = entry;
    return entry.pending!;
  }

  static Future<SeriesRuleBookings?> _read(
    MediaServerClient client,
    String seriesTimerId,
  ) async {
    try {
      final answers = await Future.wait([
        client.liveTvApi.getSeriesTimers(),
        client.liveTvApi.getTimersForSeries(seriesTimerId),
      ]);
      Map<String, dynamic>? rule;
      for (final r in ((answers[0]['Items'] as List?) ?? const [])
          .whereType<Map>()) {
        if (r['Id']?.toString() == seriesTimerId) {
          rule = r.cast<String, dynamic>();
          break;
        }
      }
      final timers = [
        for (final t in ((answers[1]['Items'] as List?) ?? const [])
            .whereType<Map>())
          // A server that ignores the filter sends every booking: keep this
          // rule's only.
          if (t['SeriesTimerId']?.toString() == seriesTimerId)
            t.cast<String, dynamic>(),
      ];
      return SeriesRuleBookings(rule: rule, timers: timers);
    } catch (_) {
      return null;
    }
  }
}

class _Entry {
  _Entry(this.at);
  final DateTime at;
  SeriesRuleBookings? value;
  Future<SeriesRuleBookings?>? pending;
}
