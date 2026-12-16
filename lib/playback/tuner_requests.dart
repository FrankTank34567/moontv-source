import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';

/// A recording is about to start, every antenna tuner will be busy, and the
/// one this television is watching on is the tuner it can have.
///
/// the owner, 2026-10-05, asked whether live viewing should yield to a recording
/// when tuners are short: *"Match TiVo"*. A TiVo that needs the tuner you are
/// watching asks about a minute ahead, on the screen ("Tivo needs to switch
/// stations in 1 minute in order to record ..."), with switching as the
/// default, and switches when nobody answers. It never cuts you without
/// asking. The server's aerial watchdog (server-aerial-recwatch.py, rung (d))
/// works out that this is needed and hands the question to this television
/// over its own session websocket, as a SendString command whose text starts
/// with [mark] and carries JSON. The live host asks the question
/// (tuner_request_question.dart) and acts on the answer: it is the television
/// that leaves the channel, never the server that takes it away.
@immutable
class TunerRequest {
  const TunerRequest({
    required this.id,
    required this.timerId,
    required this.programme,
    required this.channelName,
    required this.channelNumber,
    required this.watchingNumber,
    required this.secondsLeft,
    this.episode = '',
  });

  /// What every tuner question's text starts with. Anything else a SendString
  /// carries is not one, and is left alone.
  static const String mark = 'moontv-tuner-request:';

  /// The longest countdown believed. The server asks at most two minutes
  /// ahead; a bigger number is a fault, not a reason to hold a question up
  /// for an hour.
  static const int maxSeconds = 180;

  /// The same for every hand-over of one question, so a question the server
  /// repeats (for a websocket that missed it) is asked once.
  final String id;

  /// The booking a "Keep watching" cancels.
  final String timerId;

  /// The programme about to record, as the guide names it ("Trivia!").
  final String programme;
  final String episode;

  /// The channel it records from: the station name and its number.
  final String channelName;
  final String channelNumber;

  /// The channel the server saw this television watching. Only the host
  /// still on that channel asks; one that has moved on has already given the
  /// tuner back.
  final String watchingNumber;

  /// How long the television has to answer, counted from when this arrived.
  final int secondsLeft;

  /// The same question with [seconds] left to answer it (counted from now).
  TunerRequest withSecondsLeft(int seconds) => TunerRequest(
        id: id,
        timerId: timerId,
        programme: programme,
        episode: episode,
        channelName: channelName,
        channelNumber: channelNumber,
        watchingNumber: watchingNumber,
        secondsLeft: seconds.clamp(0, maxSeconds),
      );

  /// The text of a SendString, or null when it is not a tuner question (or
  /// is a withdrawal, see [parseWithdrawal]).
  static TunerRequest? parse(String raw) {
    final json = _json(raw);
    if (json == null || json['withdrawn'] == true) return null;
    final id = _str(json['id']);
    final timerId = _str(json['timerId']);
    final programme = _str(json['program']);
    final channelNumber = _str(json['channelNumber']);
    final watching = _str(json['watchingNumber']);
    final seconds = json['secondsLeft'];
    if (id.isEmpty ||
        timerId.isEmpty ||
        programme.isEmpty ||
        channelNumber.isEmpty ||
        watching.isEmpty ||
        seconds is! num) {
      return null;
    }
    return TunerRequest(
      id: id,
      timerId: timerId,
      programme: programme,
      episode: _str(json['episode']),
      channelName: _str(json['channelName']),
      channelNumber: channelNumber,
      watchingNumber: watching,
      secondsLeft: seconds.toInt().clamp(0, maxSeconds),
    );
  }

  /// The id of a question the server takes back (the recording found a tuner
  /// some other way), or null.
  static String? parseWithdrawal(String raw) {
    final json = _json(raw);
    if (json == null || json['withdrawn'] != true) return null;
    final id = _str(json['id']);
    return id.isEmpty ? null : id;
  }

  static Map<String, dynamic>? _json(String raw) {
    if (!raw.startsWith(mark)) return null;
    try {
      final decoded = jsonDecode(raw.substring(mark.length));
      return decoded is Map<String, dynamic> ? decoded : null;
    } catch (_) {
      return null;
    }
  }

  static String _str(Object? v) => v == null ? '' : v.toString().trim();

  @override
  String toString() => 'TunerRequest($programme on $channelNumber for the '
      'tuner on $watchingNumber, ${secondsLeft}s, id $id)';
}

/// The one way in for tuner questions, from the session websocket to the
/// live host that is mounted (the same shape as [LiveChannelRequests]).
///
/// [receive] is fed every SendString; it answers true when the text was a
/// tuner question or a withdrawal. A question already asked, or settled, is
/// not handed on again, however often the server repeats it.
class TunerRequests {
  TunerRequests._();

  /// The newest question not yet settled.
  static final ValueNotifier<TunerRequest?> latest =
      ValueNotifier<TunerRequest?>(null);

  /// The id of the newest question the server took back.
  static final ValueNotifier<String?> withdrawn = ValueNotifier<String?>(null);

  static final Set<String> _settled = <String>{};

  static bool receive(String raw) {
    final gone = TunerRequest.parseWithdrawal(raw);
    if (gone != null) {
      _settled.add(gone);
      if (latest.value?.id == gone) latest.value = null;
      withdrawn.value = gone;
      return true;
    }
    final req = TunerRequest.parse(raw);
    if (req == null) return raw.startsWith(TunerRequest.mark);
    if (_settled.contains(req.id) || latest.value?.id == req.id) return true;
    latest.value = req;
    return true;
  }

  /// Answered, timed out, taken back, or not this television's to answer:
  /// a repeat of it is not asked.
  static void settle(String id) {
    _settled.add(id);
    if (latest.value?.id == id) latest.value = null;
  }

  static bool isSettled(String id) => _settled.contains(id);

  /// Closes the question [id] if it is on screen, from here rather than the
  /// server (the screen asking it is going). After the current frame's work,
  /// because the caller may be in the middle of taking widgets down.
  static void closeQuestion(String id) {
    _settled.add(id);
    scheduleMicrotask(() => withdrawn.value = id);
  }

  @visibleForTesting
  static void debugReset() {
    _settled.clear();
    latest.value = null;
    withdrawn.value = null;
  }
}
