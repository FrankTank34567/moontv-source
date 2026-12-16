/// Away viewing with smooth quality changes (the owner 2026-11-08: "Can the step
/// up happen without the screen going black? Other apps step up and down in
/// quality without pausing playback."). The server half is the Unified
/// Search plugin's `UnifiedSearch/AwayLive` routes in front of
/// server-away-live.py; the contract is the server scripts
/// the design notes section 6.
///
/// A SEPARATE interface for the reason `DataBudgetApi` is one: a new member
/// on `UnifiedSearchApi` stops every test fake that `implements` it from
/// compiling. Callers ask `is AwayLiveApi` first.
abstract class AwayLiveApi {
  /// `GET /UnifiedSearch/AwayLive/Status`. Throws when the server could not
  /// be reached or the route is missing (an older plugin).
  Future<AwayLiveStatus> awayLiveStatus();

  /// `GET /UnifiedSearch/AwayLive/{channelId}/master.m3u8?ApiKey=<token>`.
  /// Every answer the contract names (200, 503, 403, 401) comes back as an
  /// [AwayLiveMasterAnswer]; throws only when the server could not be
  /// reached or answered something else. A cold start can take about 25 s,
  /// so the implementation waits longer than an ordinary call.
  Future<AwayLiveMasterAnswer> awayLiveMaster(
    String channelId, {
    required String token,
  });

  /// `POST /UnifiedSearch/AwayLive/{channelId}/Stop?ApiKey=<token>`: this
  /// viewer left the channel. Throws when it could not be delivered.
  Future<void> awayLiveStop(String channelId, {required String token});
}

/// What `Status` said: whether this site serves smooth quality changes.
class AwayLiveStatus {
  final bool available;
  final String? message;

  const AwayLiveStatus({required this.available, this.message});

  factory AwayLiveStatus.fromJson(Map<String, dynamic> json) {
    final message = (json['message'] ?? json['Message'])?.toString().trim();
    return AwayLiveStatus(
      available: (json['available'] ?? json['Available']) == true,
      message: message == null || message.isEmpty ? null : message,
    );
  }
}

/// Which of the contract's answers the master request got.
enum AwayLiveMasterKind {
  /// 200: the master playlist; hand its URL to the player.
  ok,

  /// 503: not now; use the usual path (unless [AwayLiveMasterAnswer.reason]
  /// is `recording`).
  notNow,

  /// 403: this profile may not watch this; show the message, no fallback.
  refused,

  /// 401: sign in again.
  signIn,
}

/// One answer to the master request.
class AwayLiveMasterAnswer {
  final AwayLiveMasterKind kind;

  /// The 503's reason (`busy`, `load-unknown`, `off`, `full`, `budget`,
  /// `source`, `behind`, `recording`, `failed`, `guide`), or null.
  final String? reason;

  /// The server's own sentence for the viewer, or null.
  final String? message;

  /// The 503's `retryAfterS`, or null.
  final int? retryAfterSeconds;

  /// The 200's playlist text, or null.
  final String? playlist;

  const AwayLiveMasterAnswer({
    required this.kind,
    this.reason,
    this.message,
    this.retryAfterSeconds,
    this.playlist,
  });

  /// The reasons that forbid the usual path too (contract section 6): the
  /// tuner is wanted for a recording; or internet TV has stopped at 100
  /// percent of the data budget (the owner 2026-11-09), where the usual path
  /// passes the same meter and is refused as well, so the meter's sentence
  /// is said instead of a start that cannot play.
  static const String reasonRecording = 'recording';
  static const String reasonBudget = 'budget';

  bool get forbidsUsualPath =>
      kind == AwayLiveMasterKind.notNow &&
      (reason == reasonRecording || reason == reasonBudget);

  /// How many qualities the master offers (`#EXT-X-STREAM-INF` lines), 0
  /// when there is no playlist.
  int get qualityCount {
    final text = playlist;
    if (text == null) return 0;
    var n = 0;
    for (final line in text.split('\n')) {
      if (line.trimLeft().startsWith('#EXT-X-STREAM-INF')) n++;
    }
    return n;
  }

  /// Builds the answer from a status code and a body (a playlist's text for
  /// 200, JSON for the rest). Null for any other status.
  static AwayLiveMasterAnswer? fromResponse(int status, Object? body) {
    Map<String, dynamic> json() =>
        body is Map ? body.cast<String, dynamic>() : const <String, dynamic>{};
    String? text(Object? v) {
      final s = v?.toString().trim();
      return s == null || s.isEmpty ? null : s;
    }

    switch (status) {
      case 200:
        final playlist = body is String ? body : body?.toString();
        if (playlist == null || !playlist.contains('#EXTM3U')) return null;
        return AwayLiveMasterAnswer(
          kind: AwayLiveMasterKind.ok,
          playlist: playlist,
        );
      case 503:
        final j = json();
        final retry = j['retryAfterS'];
        return AwayLiveMasterAnswer(
          kind: AwayLiveMasterKind.notNow,
          reason: text(j['reason']),
          message: text(j['message']),
          retryAfterSeconds: retry is num ? retry.toInt() : null,
        );
      case 403:
        return AwayLiveMasterAnswer(
          kind: AwayLiveMasterKind.refused,
          message: text(json()['message']),
        );
      case 401:
        return AwayLiveMasterAnswer(
          kind: AwayLiveMasterKind.signIn,
          message: text(json()['message']),
        );
    }
    return null;
  }
}
