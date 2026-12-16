import 'house_space_api.dart';

/// The series page's "Finish the series" and "Better quality" (the owner,
/// 2026-10-23: "Each series page should have a button that allows finishing
/// the series, finding the missing episodes. And another button that looks
/// for better quality."). The plugin's routes (UnifiedSearchPlugin
/// Controllers/UnifiedSearchController.Series.cs, 2026-10-24 seriesfinish):
///
/// - `GET /UnifiedSearch/Request/Series?tmdbId=&seriesId=`: what this house has
///   of the series, what each choice would ask for, and the request sheet's
///   own size and room numbers ([SeriesRequestPlan]);
/// - `POST /UnifiedSearch/Request/Series {TmdbId, Scope, SeriesId}`: ask for
///   the missing episodes ("missing": the gaps in the seasons this house has
///   started) or every episode ("every");
/// - `POST /UnifiedSearch/Request/Quality {TmdbId, Quality, SeriesId}`: ask
///   for the series again at "high", "standard" or "low".
///
/// At a house fed by the hub the request goes to the hub as every request
/// does, and arrives over the shelf. Its own interface, as [HouseSpaceApi] is,
/// so no other implementer of the search API has to grow these.
abstract class SeriesRequestApi {
  /// The plan, or null when the server has no such route (a plugin before
  /// 2026-10-24) or could not read the series.
  Future<SeriesRequestPlan?> seriesRequestPlan({
    required int tmdbId,
    String? seriesId,
  });

  /// [scope] is "missing" or "every".
  Future<SeriesRequestAnswer> requestSeries({
    required int tmdbId,
    required String scope,
    String? seriesId,
  });

  /// [quality] is "high", "standard" or "low".
  Future<SeriesRequestAnswer> requestSeriesQuality({
    required int tmdbId,
    required String quality,
    String? seriesId,
  });

  /// A film's better copy (2026-10-24, plugin e295d084): `POST
  /// /UnifiedSearch/Request/Quality {TmdbId, Quality: "high", MediaType:
  /// "movie"}`. High is the only step a film takes. The house asks its host
  /// for the full-quality copy: 200 "Looking for a better copy now.", 202
  /// while the host has not answered, 409 with the host's plain reason, 503
  /// when the main library could not be asked. [dryRun] runs every check and
  /// asks nothing: 200 with `dryRun` and the exchange key it would use, or
  /// the refusal it would give.
  Future<SeriesRequestAnswer> requestFilmQuality({
    required int tmdbId,
    bool dryRun = false,
  });
}

int? _int(Object? v) => v is num ? v.toInt() : null;
String? _str(Object? v) =>
    v is String && v.trim().isNotEmpty ? v.trim() : null;
List<int> _ints(Object? v) =>
    v is List ? [for (final e in v) if (e is num) e.toInt()] : const [];
Map<String, dynamic> _map(Object? v) =>
    v is Map ? v.cast<String, dynamic>() : const <String, dynamic>{};

/// One season: episodes aired, episodes this house has, and the gap.
class SeriesSeasonCount {
  final int season;
  final int aired;
  final int here;
  final int missing;

  /// Aired episodes this house watched and deleted on purpose (round 15,
  /// 2026-11-06): neither here nor missing, never asked for again.
  final int letGo;

  const SeriesSeasonCount({
    required this.season,
    required this.aired,
    required this.here,
    required this.missing,
    this.letGo = 0,
  });

  static SeriesSeasonCount? fromJson(Object? raw) {
    final json = _map(raw);
    final season = _int(json['season']);
    if (season == null) return null;
    final aired = _int(json['aired']) ?? 0;
    final here = _int(json['here']) ?? 0;
    final letGo = _int(json['letGo']) ?? 0;
    return SeriesSeasonCount(
      season: season,
      aired: aired,
      here: here,
      missing: _int(json['missing']) ??
          (aired - here - letGo).clamp(0, aired),
      letGo: letGo,
    );
  }
}

/// What one choice of "Finish the series" would ask for.
class SeriesScope {
  final int episodes;
  final List<int> seasons;

  /// The usual copy's size for those episodes, or null when not known.
  final int? bytes;

  const SeriesScope({
    this.episodes = 0,
    this.seasons = const [],
    this.bytes,
  });

  bool get isEmpty => episodes <= 0 || seasons.isEmpty;

  factory SeriesScope.fromJson(Object? raw) {
    final json = _map(raw);
    return SeriesScope(
      episodes: _int(json['episodes']) ?? 0,
      seasons: _ints(json['seasons']),
      bytes: _int(json['bytes']),
    );
  }
}

/// One step of "Better quality".
class SeriesQualityChoice {
  /// This house can do it.
  final bool available;

  /// This profile may ask for it (always true for standard and low).
  final bool allowed;

  /// The size for the episodes it covers, or null when not known. For high,
  /// the top of the range ([lowBytes] is its bottom).
  final int? bytes;
  final int? lowBytes;

  /// Why it cannot be chosen, in the server's words, or null.
  final String? note;

  const SeriesQualityChoice({
    this.available = false,
    this.allowed = true,
    this.bytes,
    this.lowBytes,
    this.note,
  });

  bool get canChoose => available && allowed;

  factory SeriesQualityChoice.fromJson(Object? raw) {
    final json = _map(raw);
    return SeriesQualityChoice(
      available: json['available'] == true,
      allowed: json['allowed'] != false,
      bytes: _int(json['bytes']),
      lowBytes: _int(json['lowBytes']),
      note: _str(json['note']),
    );
  }
}

/// "Better quality": what this house has now and the three steps.
class SeriesQuality {
  /// "high", "standard", "low", or null when the house has none of it.
  final String? current;
  final int episodes;
  final List<int> seasons;
  final SeriesQualityChoice high;
  final SeriesQualityChoice standard;
  final SeriesQualityChoice low;

  const SeriesQuality({
    this.current,
    this.episodes = 0,
    this.seasons = const [],
    this.high = const SeriesQualityChoice(),
    this.standard = const SeriesQualityChoice(available: true),
    this.low = const SeriesQualityChoice(),
  });

  factory SeriesQuality.fromJson(Object? raw) {
    final json = _map(raw);
    final current = _str(json['current']);
    return SeriesQuality(
      current: const {'high', 'standard', 'low'}.contains(current)
          ? current
          : null,
      episodes: _int(json['episodes']) ?? 0,
      seasons: _ints(json['seasons']),
      high: SeriesQualityChoice.fromJson(json['high']),
      standard: SeriesQualityChoice.fromJson(json['standard']),
      low: SeriesQualityChoice.fromJson(json['low']),
    );
  }
}

/// GET /UnifiedSearch/Request/Series.
class SeriesRequestPlan {
  final int tmdbId;
  final String? title;

  /// This house can send requests at all.
  final bool canRequest;
  final List<SeriesSeasonCount> seasons;
  final SeriesScope missing;
  final SeriesScope every;
  final SeriesQuality quality;

  /// The request sheet's own numbers (storage, allowance) for the room line.
  final TitleRequestOptions? options;

  const SeriesRequestPlan({
    required this.tmdbId,
    this.title,
    this.canRequest = false,
    this.seasons = const [],
    this.missing = const SeriesScope(),
    this.every = const SeriesScope(),
    this.quality = const SeriesQuality(),
    this.options,
  });

  /// Aired episodes, and how many of them this house has.
  int get airedEpisodes => seasons.fold(0, (n, s) => n + s.aired);
  int get hereEpisodes => seasons.fold(0, (n, s) => n + s.here);

  /// Aired episodes this house watched and deleted on purpose (round 15).
  int get letGoEpisodes => seasons.fold(0, (n, s) => n + s.letGo);

  factory SeriesRequestPlan.fromJson(Map<String, dynamic> json) {
    final options = json['options'];
    return SeriesRequestPlan(
      tmdbId: _int(json['tmdbId']) ?? 0,
      title: _str(json['title']),
      canRequest: json['canRequest'] == true,
      seasons: [
        if (json['seasons'] case final List list)
          for (final raw in list) ?SeriesSeasonCount.fromJson(raw),
      ],
      missing: SeriesScope.fromJson(json['missing']),
      every: SeriesScope.fromJson(json['every']),
      quality: SeriesQuality.fromJson(json['quality']),
      options: options is Map
          ? TitleRequestOptions.fromJson(options.cast<String, dynamic>())
          : null,
    );
  }
}

/// The answer to either POST.
class SeriesRequestAnswer {
  /// A request went to the house's request inbox.
  final bool sent;

  /// Nothing needed sending: nothing is missing, or it was already requested.
  final bool done;

  /// The server refused (age limit, not set up, quota); [message] says why.
  final bool refused;

  /// The sentence to show: the server's note or refusal. Null on a failure
  /// with nothing to say.
  final String? message;

  /// A dry run's answer: allowed, and nothing was asked.
  final bool dryRun;

  /// The exchange key a better copy is asked under (`upgrade/movie/<id>`,
  /// `upgrade/tv/<tvdb>`), from a dry run. Null otherwise.
  final String? key;

  /// 202: asked, and the host has not answered yet.
  final bool pending;

  const SeriesRequestAnswer({
    this.sent = false,
    this.done = false,
    this.refused = false,
    this.message,
    this.dryRun = false,
    this.key,
    this.pending = false,
  });

  /// Neither sent nor done nor refused: the server could not be reached or
  /// answered with an error.
  bool get failed => !sent && !done && !refused;

  factory SeriesRequestAnswer.fromJson(int status, Object? raw) {
    final json = _map(raw);
    final note = _str(json['note']) ?? _str(json['message']);
    if (status >= 200 && status < 300) {
      if (json['dryRun'] == true) {
        return SeriesRequestAnswer(
          dryRun: true,
          key: _str(json['key']),
          message: note,
        );
      }
      return SeriesRequestAnswer(
        sent: json['sent'] == true,
        done: json['sent'] != true,
        pending: status == 202 || json['pending'] == true,
        message: note,
      );
    }
    if (json['refused'] == true || status == 403 || status == 409) {
      return SeriesRequestAnswer(refused: true, message: note);
    }
    // A 503 ("the main library could not be asked") says so in a sentence of
    // its own: the sheet shows it rather than a bare "didn't go through".
    return SeriesRequestAnswer(message: note);
  }
}
