/// "Delete everything and stop getting it" (the owner 2026-11-02, round 14): the
/// third choice of a series' or film's Delete, answered by the Unified Search
/// plugin (`GET/POST /UnifiedSearch/HouseDelete/{itemId}`).
///
/// The server decides everything: what goes (files, requests, downloads,
/// bookings, rules), who may ask (a profile that may not delete is refused
/// with the server's own sentence), and the "deleted by the house" mark that
/// keeps the title from coming back. The app only shows the list and asks.
library;

int _int(Object? v) => v is num ? v.toInt() : int.tryParse('${v ?? ''}') ?? 0;
int? _intOrNull(Object? v) =>
    v == null ? null : (v is num ? v.toInt() : int.tryParse('$v'));
String _str(Object? v) => v?.toString().trim() ?? '';
List<Map<String, dynamic>> _rows(Object? v) => v is List
    ? [
        for (final r in v)
          if (r is Map) r.cast<String, dynamic>(),
      ]
    : const [];
Object? _key(Map<String, dynamic> json, String key) =>
    json[key] ?? json[key[0].toLowerCase() + key.substring(1)];

/// One file that would go: the library copy, a recording of the title, or a
/// copy the main library delivered here.
class HouseDeleteFile {
  final String itemId;
  final String name;

  /// "library", "recording" or "shelf".
  final String kind;
  final int sizeBytes;

  const HouseDeleteFile({
    required this.itemId,
    required this.name,
    required this.kind,
    this.sizeBytes = 0,
  });

  factory HouseDeleteFile.fromJson(Map<String, dynamic> json) =>
      HouseDeleteFile(
        itemId: _str(_key(json, 'ItemId')),
        name: _str(_key(json, 'Name')),
        kind: _str(_key(json, 'Kind')).toLowerCase(),
        sizeBytes: _int(_key(json, 'SizeBytes')),
      );
}

/// A named thing that would be stopped: a request, a download on its way, a
/// booked recording, or a rule (a series recording or a Watch for phrase).
class HouseDeleteEntry {
  final String id;
  final String title;

  /// The request's or download's state, a rule's kind ("Series", "Phrase"),
  /// or a booking's start; whatever the server sent to describe it.
  final String detail;

  const HouseDeleteEntry({
    required this.id,
    required this.title,
    this.detail = '',
  });
}

class HouseDeletePreview {
  final bool canDelete;

  /// The server's own sentence when [canDelete] is false.
  final String? refusal;
  final String title;

  /// "tv" or "movie".
  final String kind;
  final int? tvdbId;
  final int? tmdbId;
  final List<HouseDeleteFile> files;
  final int totalBytes;
  final List<HouseDeleteEntry> requests;
  final List<HouseDeleteEntry> downloads;
  final List<HouseDeleteEntry> recordings;
  final List<HouseDeleteEntry> rules;

  const HouseDeletePreview({
    required this.canDelete,
    required this.title,
    required this.kind,
    this.refusal,
    this.tvdbId,
    this.tmdbId,
    this.files = const [],
    this.totalBytes = 0,
    this.requests = const [],
    this.downloads = const [],
    this.recordings = const [],
    this.rules = const [],
  });

  /// Nothing at all to remove or stop.
  bool get isEmpty =>
      files.isEmpty &&
      requests.isEmpty &&
      downloads.isEmpty &&
      recordings.isEmpty &&
      rules.isEmpty;

  factory HouseDeletePreview.fromJson(Map<String, dynamic> json) {
    final files = [
      for (final r in _rows(_key(json, 'Files'))) HouseDeleteFile.fromJson(r),
    ];
    final total = _key(json, 'TotalBytes');
    final refusal = _str(_key(json, 'Refusal'));
    return HouseDeletePreview(
      canDelete: _key(json, 'CanDelete') == true,
      refusal: refusal.isEmpty ? null : refusal,
      title: _str(_key(json, 'Title')),
      kind: _str(_key(json, 'Kind')).toLowerCase(),
      tvdbId: _intOrNull(_key(json, 'TvdbId')),
      tmdbId: _intOrNull(_key(json, 'TmdbId')),
      files: files,
      totalBytes: total == null
          ? files.fold<int>(0, (a, f) => a + f.sizeBytes)
          : _int(total),
      requests: [
        for (final r in _rows(_key(json, 'Requests')))
          HouseDeleteEntry(
            id: _str(_key(r, 'Id')),
            title: _str(_key(r, 'Title')),
            detail: _str(_key(r, 'Status')),
          ),
      ],
      downloads: [
        for (final r in _rows(_key(json, 'Downloads')))
          HouseDeleteEntry(
            id: _str(_key(r, 'Id')),
            title: _str(_key(r, 'Title')),
            detail: _str(_key(r, 'Status')),
          ),
      ],
      recordings: [
        for (final r in _rows(_key(json, 'Recordings')))
          HouseDeleteEntry(
            id: _str(_key(r, 'TimerId')),
            title: _str(_key(r, 'Name')),
            detail: _str(_key(r, 'StartUtc')),
          ),
      ],
      rules: [
        for (final r in _rows(_key(json, 'Rules')))
          HouseDeleteEntry(
            id: _str(_key(r, 'Id')),
            title: _str(_key(r, 'Title')),
            detail: _str(_key(r, 'Kind')),
          ),
      ],
    );
  }
}

/// One watched episode that would go (round 15, 2026-11-06, "Delete what's
/// been watched, keep getting new episodes"; `GET/POST
/// /UnifiedSearch/HouseDelete/{itemId}/Watched`).
class HouseDeleteWatchedEpisode {
  final String itemId;
  final String name;
  final int? season;
  final int? episode;

  /// "library", "recording" or "shelf".
  final String kind;
  final int sizeBytes;

  const HouseDeleteWatchedEpisode({
    required this.itemId,
    required this.name,
    this.season,
    this.episode,
    this.kind = 'library',
    this.sizeBytes = 0,
  });

  factory HouseDeleteWatchedEpisode.fromJson(Map<String, dynamic> json) =>
      HouseDeleteWatchedEpisode(
        itemId: _str(_key(json, 'ItemId')),
        name: _str(_key(json, 'Name')),
        season: _intOrNull(_key(json, 'Season')),
        episode: _intOrNull(_key(json, 'Episode')),
        kind: _str(_key(json, 'Kind')).toLowerCase(),
        sizeBytes: _int(_key(json, 'SizeBytes')),
      );
}

/// An episode that stays, with the server's reason in household words.
class HouseDeleteKept {
  final String name;
  final int? season;
  final int? episode;
  final String reason;

  const HouseDeleteKept({
    required this.name,
    this.season,
    this.episode,
    this.reason = '',
  });
}

/// Another profile and how many of the going episodes it has not watched
/// (2026-11-08). Said before anyone presses; never a reason to keep.
class HouseDeleteNotWatchedBy {
  final String name;
  final int count;

  const HouseDeleteNotWatchedBy({required this.name, required this.count});
}

/// The server's answer to "which watched episodes would go": the list, its
/// size, what stays and why, and whether this profile may ask at all. The
/// server decides: since 2026-11-08 (the owner: "Delete should allow the user to
/// get rid of something regardless of if other people have watched it") an
/// episode goes when the profile asking has watched it; the app only shows
/// the list and asks.
class HouseDeleteWatchedPreview {
  final bool canDelete;

  /// The server's own sentence when [canDelete] is false.
  final String? refusal;
  final String title;
  final int? tvdbId;
  final int? tmdbId;
  final List<HouseDeleteWatchedEpisode> episodes;
  final int totalBytes;
  final List<HouseDeleteKept> kept;
  final int keptCount;

  /// Episodes this house already let go of before (still kept out).
  final int letGoBefore;

  /// The server's note when nothing could be listed (what was watched could
  /// not be read), or null.
  final String? note;

  /// Other profiles that can see the going episodes and have not watched
  /// some of them, as the server names them (never the profile asking or the
  /// house's hidden account). Empty from a server that does not say.
  final List<HouseDeleteNotWatchedBy> othersNotWatched;

  const HouseDeleteWatchedPreview({
    required this.canDelete,
    required this.title,
    this.refusal,
    this.tvdbId,
    this.tmdbId,
    this.episodes = const [],
    this.totalBytes = 0,
    this.kept = const [],
    this.keptCount = 0,
    this.letGoBefore = 0,
    this.note,
    this.othersNotWatched = const [],
  });

  bool get isEmpty => episodes.isEmpty;

  factory HouseDeleteWatchedPreview.fromJson(Map<String, dynamic> json) {
    final episodes = [
      for (final r in _rows(_key(json, 'Episodes')))
        HouseDeleteWatchedEpisode.fromJson(r),
    ];
    final kept = [
      for (final r in _rows(_key(json, 'Kept')))
        HouseDeleteKept(
          name: _str(_key(r, 'Name')),
          season: _intOrNull(_key(r, 'Season')),
          episode: _intOrNull(_key(r, 'Episode')),
          reason: _str(_key(r, 'Reason')),
        ),
    ];
    final others = [
      for (final r in _rows(_key(json, 'OthersNotWatched')))
        if (_str(_key(r, 'Name')).trim().isNotEmpty &&
            _int(_key(r, 'Count')) > 0)
          HouseDeleteNotWatchedBy(
            name: _str(_key(r, 'Name')).trim(),
            count: _int(_key(r, 'Count')),
          ),
    ];
    final total = _key(json, 'TotalBytes');
    final refusal = _str(_key(json, 'Refusal'));
    final note = _str(_key(json, 'Note'));
    return HouseDeleteWatchedPreview(
      canDelete: _key(json, 'CanDelete') == true,
      refusal: refusal.isEmpty ? null : refusal,
      title: _str(_key(json, 'Title')),
      tvdbId: _intOrNull(_key(json, 'TvdbId')),
      tmdbId: _intOrNull(_key(json, 'TmdbId')),
      episodes: episodes,
      totalBytes: total == null
          ? episodes.fold<int>(0, (a, e) => a + e.sizeBytes)
          : _int(total),
      kept: kept,
      keptCount: _intOrNull(_key(json, 'KeptCount')) ?? kept.length,
      letGoBefore: _int(_key(json, 'LetGoBefore')),
      note: note.isEmpty ? null : note,
      othersNotWatched: others,
    );
  }
}

class HouseDeleteOutcome {
  final bool ok;

  /// The server's household sentence.
  final String message;
  final int files;
  final int requests;
  final int downloads;
  final int recordings;
  final int rules;

  /// What could not be done, in the server's words.
  final List<String> failed;

  /// Still under way (2026-11-21, the owner's Ward Nine: 160 episodes outlasted the
  /// TV's 30 s wait and the app said it had failed). The server answers 202
  /// with [jobId] and keeps going; [message] then says it is under way. Also
  /// true for [HouseDeleteOutcome.stillWorking]: the answer did not come in
  /// time, which never means it failed.
  final bool pending;

  /// The server's job doing it (`GET /UnifiedSearch/HouseDelete/Jobs/{id}`).
  final String? jobId;

  /// Pieces the job does (episodes or files; 0 until the server has read
  /// what goes) and how many are done.
  final int total;
  final int processed;

  /// One row per episode asked for, from the end-of-show "Delete all
  /// watched" (2026-12-06): what happened to each. Empty for every other
  /// delete and while under way.
  final List<HouseDeleteItemResult> items;

  const HouseDeleteOutcome({
    required this.ok,
    required this.message,
    this.files = 0,
    this.requests = 0,
    this.downloads = 0,
    this.recordings = 0,
    this.rules = 0,
    this.failed = const [],
    this.pending = false,
    this.jobId,
    this.total = 0,
    this.processed = 0,
    this.items = const [],
  });

  /// The server took the request but its answer did not come in time (or it
  /// no longer follows the job): still working, look again soon. Never shown
  /// as a failure. [message] may carry the server's own sentence.
  const HouseDeleteOutcome.stillWorking({this.message = '', this.jobId})
    : ok = true,
      pending = true,
      files = 0,
      requests = 0,
      downloads = 0,
      recordings = 0,
      rules = 0,
      failed = const [],
      total = 0,
      processed = 0,
      items = const [];

  /// Whether the server is still doing it and can be followed.
  bool get canFollow => pending && (jobId ?? '').isNotEmpty;

  /// The removal is finished and it went: the only answer after which the
  /// title may be dropped from the app's lists. [ok] alone is not that:
  /// [HouseDeleteOutcome.stillWorking] (a call that timed out, a job still
  /// running when the follow-up gave up) is ok and pending, and the home may
  /// yet answer that nothing was removed.
  bool get isDone => ok && !pending;

  factory HouseDeleteOutcome.fromJson(Map<String, dynamic> json) {
    final removed = _key(json, 'Removed');
    final r = removed is Map
        ? removed.cast<String, dynamic>()
        : const <String, dynamic>{};
    final failed = _key(json, 'Failed');
    return HouseDeleteOutcome(
      ok: _key(json, 'Ok') == true,
      message: _str(_key(json, 'Message')),
      files: _int(_key(r, 'Files')),
      requests: _int(_key(r, 'Requests')),
      downloads: _int(_key(r, 'Downloads')),
      recordings: _int(_key(r, 'Recordings')),
      rules: _int(_key(r, 'Rules')),
      failed: failed is List
          ? [
              for (final f in failed)
                if (_str(f).isNotEmpty) _str(f),
            ]
          : const [],
      pending: _key(json, 'Pending') == true,
      jobId: _str(_key(json, 'JobId')).isEmpty
          ? null
          : _str(_key(json, 'JobId')),
      total: _int(_key(json, 'Total')),
      processed: _int(_key(json, 'Processed')),
      items: [
        for (final r in _rows(_key(json, 'Items')))
          if (_str(_key(r, 'ItemId')).isNotEmpty)
            HouseDeleteItemResult.fromJson(r),
      ],
    );
  }
}

/// What happened to one episode named in an end-of-show "Delete all
/// watched" (2026-12-06), as the server says.
class HouseDeleteItemResult {
  final String itemId;
  final String name;
  final int? season;
  final int? episode;

  /// "deleted", "gone" (it was already gone), "kept" (it stays, [reason]
  /// says why) or "failed".
  final String result;
  final String? reason;

  const HouseDeleteItemResult({
    required this.itemId,
    required this.result,
    this.name = '',
    this.season,
    this.episode,
    this.reason,
  });

  /// Gone now, whether this delete did it or it already was.
  bool get isGone => result == 'deleted' || result == 'gone';

  factory HouseDeleteItemResult.fromJson(Map<String, dynamic> json) {
    final reason = _str(_key(json, 'Reason'));
    return HouseDeleteItemResult(
      itemId: _str(_key(json, 'ItemId')),
      name: _str(_key(json, 'Name')),
      season: _intOrNull(_key(json, 'Season')),
      episode: _intOrNull(_key(json, 'Episode')),
      result: _str(_key(json, 'Result')).toLowerCase(),
      reason: reason.isEmpty ? null : reason,
    );
  }
}

/// A watched episode that stays when "Delete all watched" is pressed at the
/// end of an episode, with the server's reason in household words ("Sam
/// hasn't watched it yet.", "It's marked to keep.").
class EndOfShowHeldEpisode {
  final String itemId;
  final String name;
  final int? season;
  final int? episode;
  final int sizeBytes;
  final String reason;

  const EndOfShowHeldEpisode({
    required this.itemId,
    required this.name,
    this.season,
    this.episode,
    this.sizeBytes = 0,
    this.reason = '',
  });
}

/// The server's answer at the end of an episode (2026-12-06; the owner: "the
/// delete it after watching feature should enumerate all episodes watched
/// and offer a delete just this one or all watched buttons";
/// `GET /UnifiedSearch/HouseDelete/Episode/{episodeId}/Watched`).
///
/// [thisEpisode] is the one just watched, with who else has not watched it
/// ([EndOfShowThisEpisode.note]). [episodes] are the other episodes of the
/// show this profile has watched that nobody else at the house still wants:
/// what "Delete all watched" takes. [held] are the rest of what this profile
/// watched, each with why it stays. The server decides all of it.
class EndOfShowWatchedPreview {
  final bool canDelete;
  final String? refusal;
  final String title;

  /// The show, which the delete is sent to (the episode just watched is
  /// deleted first, by the ordinary delete).
  final String seriesId;
  final EndOfShowThisEpisode? thisEpisode;
  final List<HouseDeleteWatchedEpisode> episodes;
  final int totalBytes;
  final List<EndOfShowHeldEpisode> held;

  /// The length of the server's own held list, when it was longer than
  /// [held] may be ([heldTotal]).
  final int? heldSaid;

  /// Why nothing is listed (what was watched could not be read), or null.
  final String? note;

  /// The most episodes one delete may name.
  final int maxBatch;

  const EndOfShowWatchedPreview({
    required this.canDelete,
    required this.title,
    required this.seriesId,
    this.refusal,
    this.thisEpisode,
    this.episodes = const [],
    this.totalBytes = 0,
    this.held = const [],
    this.heldSaid,
    this.note,
    this.maxBatch = 300,
  });

  /// Whether "Delete all watched" has anything to add to this episode.
  bool get offersAll => canDelete && seriesId.isNotEmpty && episodes.isNotEmpty;

  /// The most held episodes read from one answer. The end-of-show sheet
  /// builds a row for every episode it lists, over a player that still holds
  /// its memory, so neither list is as long as the server cares to send:
  /// [maxBatch] is never over 300 either. [heldTotal] is the true count.
  static const int heldCap = 300;

  /// How many episodes the server said are held. [held] lists at most
  /// [heldCap] of them; a heading counts them all.
  int get heldTotal => heldSaid ?? held.length;

  /// The episodes "Delete all watched" names, at most [maxBatch].
  List<HouseDeleteWatchedEpisode> get batch => episodes.length > maxBatch
      ? episodes.sublist(0, maxBatch)
      : episodes;

  factory EndOfShowWatchedPreview.fromJson(Map<String, dynamic> json) {
    final episodes = [
      for (final r in _rows(_key(json, 'Episodes')))
        if (_str(_key(r, 'ItemId')).isNotEmpty)
          HouseDeleteWatchedEpisode.fromJson(r),
    ];
    final thisRaw = _key(json, 'This');
    final thisMap = thisRaw is Map ? thisRaw.cast<String, dynamic>() : null;
    final total = _key(json, 'TotalBytes');
    final refusal = _str(_key(json, 'Refusal'));
    final note = _str(_key(json, 'Note'));
    final max = _int(_key(json, 'MaxBatch'));
    return EndOfShowWatchedPreview(
      canDelete: _key(json, 'CanDelete') == true,
      refusal: refusal.isEmpty ? null : refusal,
      title: _str(_key(json, 'Title')),
      seriesId: _str(_key(json, 'SeriesId')),
      thisEpisode: thisMap == null || _str(_key(thisMap, 'ItemId')).isEmpty
          ? null
          : EndOfShowThisEpisode.fromJson(thisMap),
      episodes: episodes,
      totalBytes: total == null
          ? episodes.fold<int>(0, (a, e) => a + e.sizeBytes)
          : _int(total),
      heldSaid: _rows(_key(json, 'Held')).length,
      held: [
        for (final r in _rows(_key(json, 'Held')).take(heldCap))
          EndOfShowHeldEpisode(
            itemId: _str(_key(r, 'ItemId')),
            name: _str(_key(r, 'Name')),
            season: _intOrNull(_key(r, 'Season')),
            episode: _intOrNull(_key(r, 'Episode')),
            sizeBytes: _int(_key(r, 'SizeBytes')),
            reason: _str(_key(r, 'Reason')),
          ),
      ],
      note: note.isEmpty ? null : note,
      maxBatch: max > 0 && max < 300 ? max : 300,
    );
  }
}

/// The episode just watched, as the end-of-show answer describes it.
class EndOfShowThisEpisode {
  final String itemId;
  final String name;
  final int? season;
  final int? episode;
  final int sizeBytes;

  /// Who else is partway through it, has not watched it, or has it as a
  /// favourite, in the server's words; null when nobody.
  final String? note;

  const EndOfShowThisEpisode({
    required this.itemId,
    this.name = '',
    this.season,
    this.episode,
    this.sizeBytes = 0,
    this.note,
  });

  factory EndOfShowThisEpisode.fromJson(Map<String, dynamic> json) {
    final note = _str(_key(json, 'Note'));
    return EndOfShowThisEpisode(
      itemId: _str(_key(json, 'ItemId')),
      name: _str(_key(json, 'Name')),
      season: _intOrNull(_key(json, 'Season')),
      episode: _intOrNull(_key(json, 'Episode')),
      sizeBytes: _int(_key(json, 'SizeBytes')),
      note: note.isEmpty ? null : note,
    );
  }
}

/// Follows a delete the server answered as still under way ([first] with a
/// job id) until it is done (2026-11-21). [poll] reads the job; each answer
/// that is still under way goes to [onProgress]. A poll that fails (no
/// network for a moment) is tried again at the next turn. When the job is
/// no longer known (404: the server restarted or forgot it) or [limit]
/// passes, the answer is [HouseDeleteOutcome.stillWorking] with the last
/// sentence heard: what went is in Recently Deleted, nothing has failed.
/// [sleep] is the wait between polls (tests pass their own).
Future<HouseDeleteOutcome> followHouseDeleteJob(
  HouseDeleteOutcome first, {
  required Future<HouseDeleteOutcome?> Function(String jobId) poll,
  void Function(HouseDeleteOutcome progress)? onProgress,
  Duration every = const Duration(seconds: 3),
  Duration limit = const Duration(minutes: 30),
  Future<void> Function(Duration)? sleep,
  DateTime Function()? clock,
}) async {
  if (!first.canFollow) return first;
  final now = clock ?? DateTime.now;
  final wait = sleep ?? (d) => Future<void>.delayed(d);
  final until = now().add(limit);
  final id = first.jobId!;
  var last = first;
  while (now().isBefore(until)) {
    await wait(every);
    HouseDeleteOutcome? reading;
    try {
      reading = await poll(id);
    } catch (_) {
      continue; // a moment without the server; the job goes on there
    }
    if (reading == null) {
      // the server no longer follows it
      return HouseDeleteOutcome.stillWorking(message: last.message, jobId: id);
    }
    if (!reading.pending) return reading;
    last = reading;
    onProgress?.call(reading);
  }
  return HouseDeleteOutcome.stillWorking(message: last.message, jobId: id);
}
