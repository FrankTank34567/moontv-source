/// Requests look first, say it, then act (the owner, 2026-12-03, after "Finish the
/// series" and "Better quality" on Star Convoy: "look at how the app
/// server pair handled that and let's fix it"). The plugin's routes
/// (UnifiedSearchPlugin Controllers/UnifiedSearchController.Plan.cs; the
/// server's the design notes):
///
/// - `POST /UnifiedSearch/Request/Look {What, MediaType, TmdbId, Scope?,
///   Specials?}`: the host looks across the whole house (this house's library
///   and recordings, the main library, what is already on its way) and changes
///   nothing. The answer is its plan in plain sentences ([RequestLook]);
/// - `GET /UnifiedSearch/Request/Look?what=&mediaType=&tmdbId=`: the plan as it
///   stands, for a look that is still looking (a better copy's search takes
///   minutes);
/// - `POST /UnifiedSearch/Request/Go {What, MediaType, TmdbId, Token, Over?}`:
///   do the plan that was shown, named by its token; `Over` is the second yes
///   a large copy needs ([RequestGoAnswer]).
///
/// Its own interface, as [SeriesRequestApi] is, so no other implementer of the
/// search API has to grow these.
abstract class RequestLookApi {
  /// [what] is "finish", "better" or "get"; [mediaType] "movie" or "tv".
  /// [start] true asks the host to look (POST); false only reads the plan
  /// again (GET). Null ONLY when the server has no such route (404 or 405: a
  /// plugin before 2026-12-03), which is the one case the caller may ask the
  /// older way. A fault (400, a 5xx, a timeout, no network) is a
  /// [RequestLook.fault]: the route is there and could not answer.
  Future<RequestLook?> requestLook({
    required String what,
    required String mediaType,
    required int tmdbId,
    String? scope,
    bool specials = false,
    String? seriesId,
    bool start = true,
  });

  /// The plain request again with the second yes (`POST /UnifiedSearch/Request
  /// {.., Over: true}`): the server refused it once with `needsConfirm`, or the
  /// look said it would. Throws as the plain request does. The answer's
  /// `note` (what the server says of the request it placed), or null.
  Future<String?> requestMediaOver({
    required int tmdbId,
    required String mediaType,
    bool fullQuality = false,
    bool? fitness,
  });

  /// Cancel a look-then-go job by its row id in the Recording Manager
  /// ("plan:finish:tv:73545"): `DELETE /UnifiedSearch/Rules/{id}`, every
  /// status read ([RequestCancelAnswer]).
  Future<RequestCancelAnswer> cancelJob(String rowId);

  Future<RequestGoAnswer> requestGo({
    required String what,
    required String mediaType,
    required int tmdbId,
    required String token,
    bool over = false,
    String? scope,
    String? seriesId,
  });
}

String? _str(Object? v) =>
    v is String && v.trim().isNotEmpty ? v.trim() : null;
int? _int(Object? v) => v is num ? v.toInt() : null;
Map<String, dynamic> _map(Object? v) =>
    v is Map ? v.cast<String, dynamic>() : const <String, dynamic>{};

/// The host's plan: what it found and what a yes would do, in its own
/// sentences. Nothing here is worked out by the app.
class RequestLook {
  /// False at a house that cannot look (no host to ask): the older request
  /// goes on as before.
  final bool available;

  /// "ready", "looking" (read it again in a few seconds), "failed", or
  /// "stale" (the plan is too old to act on: look again).
  final String status;

  /// The sentences, in order, shown as they stand.
  final List<String> lines;

  /// This house's disk would not take it, in one sentence; or null.
  final String? roomWarning;

  /// The words on the yes button ("Copy here", "Search", "Replace"); null
  /// when there is nothing to do.
  final String? confirm;

  /// A second question the plan needs a separate yes to (a copy over the
  /// house's limit, or one that takes its data budget past its threshold).
  final String? second;

  /// Names the plan that was shown; a go without it is refused.
  final String? token;

  final bool canGo;
  final int? progressDone;
  final int? progressOf;

  /// The refusal the server gave instead of a plan (the profile's age limit,
  /// or a profile that may not ask for a better copy), in its own sentence.
  final String? refusal;

  /// The look could not be made or read (a 400, a 5xx, a timeout, no
  /// network): there is nothing of the server's to show.
  final bool isFault;

  const RequestLook({
    this.available = true,
    this.status = 'failed',
    this.lines = const [],
    this.roomWarning,
    this.confirm,
    this.second,
    this.token,
    this.canGo = false,
    this.progressDone,
    this.progressOf,
    this.refusal,
    this.isFault = false,
  });

  /// The route is there and did not answer.
  static const RequestLook fault = RequestLook(isFault: true);

  bool get isLooking => status == 'looking' && refusal == null;

  /// "Specials are left out." is among the sentences: the sheet may offer to
  /// look again with them.
  bool get specialsLeftOut => lines.contains(specialsLeftOutLine);

  static const String specialsLeftOutLine = 'Specials are left out.';

  factory RequestLook.fromJson(int status, Object? raw) {
    final json = _map(raw);
    if (status == 403 || status == 409) {
      final said = _str(json['message']);
      return RequestLook(
        available: true,
        status: 'failed',
        lines: [?said],
        refusal: said ?? '',
      );
    }
    final lines = <String>[
      if (json['lines'] case final List<dynamic> l)
        for (final e in l) ?_str(e),
    ];
    final token = _str(json['token']);
    final confirm = _str(json['confirm']);
    return RequestLook(
      available: json['available'] != false,
      status: _str(json['status']) ?? 'failed',
      lines: lines,
      roomWarning: _str(json['roomWarning']),
      confirm: confirm,
      second: _str(json['second']),
      token: token,
      canGo: json['canGo'] == true && token != null && confirm != null,
      progressDone: _int(json['progressDone']),
      progressOf: _int(json['progressOf']),
    );
  }
}

/// The server's answer to a go.
class RequestGoAnswer {
  /// Started (200), or asked and not answered yet (202).
  final bool started;

  /// 409: the plan needs the second yes and it was not given.
  final bool needsConfirm;

  /// 409: the plan is not the one that was shown any more. Look again.
  final bool stale;

  /// The server's sentence (a note, or why not), shown as it stands.
  final String? message;

  /// No answer came in time, or the connection failed: the go may or may not
  /// have started, and the Recording Manager is where to look.
  final bool unanswered;

  const RequestGoAnswer({
    this.started = false,
    this.needsConfirm = false,
    this.stale = false,
    this.message,
    this.unanswered = false,
  });

  factory RequestGoAnswer.fromJson(int status, Object? raw) {
    final json = _map(raw);
    final ok = status >= 200 && status < 300;
    final message = _str(json['note']) ?? _str(json['message']);
    return RequestGoAnswer(
      // A plain request that carried the plan out answers `sent` or `done`.
      started: ok && (json['sent'] == true || json['done'] == true),
      needsConfirm: status == 409 && json['needsConfirm'] == true,
      stale: status == 409 && json['stale'] == true,
      message: message,
      // A 5xx with no sentence of the plugin's is not its answer (a proxy's
      // 502 or 504 after the plugin's own wait): the go may be running.
      unanswered: status >= 500 && message == null,
    );
  }
}

/// The server's answer to cancelling a job's row.
class RequestCancelAnswer {
  /// 200 (or 404: it is gone already).
  final bool cancelled;

  /// 404: the job was no longer there (it had finished and left the list).
  final bool alreadyGone;

  /// 202: asked, and the host has not answered yet. It will stop.
  final bool pending;

  /// The server's sentence, shown as it stands (a 409's reason too).
  final String? message;

  const RequestCancelAnswer({
    this.cancelled = false,
    this.pending = false,
    this.message,
    this.alreadyGone = false,
  });

  factory RequestCancelAnswer.fromJson(int status, Object? raw) {
    final json = _map(raw);
    return RequestCancelAnswer(
      cancelled: status == 200 || status == 204 || status == 404,
      alreadyGone: status == 404,
      pending: status == 202,
      message: _str(json['message']) ?? _str(json['Message']),
    );
  }
}
