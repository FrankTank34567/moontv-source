/// The house's space and what a request will cost (2026-10-17, requests-ux):
/// the Recording Manager's storage bar and the request sheet's
/// "Send the full-quality copy" switch with its size lines.
///
/// Its own interface, as [PairingApi] is, so no other implementer of
/// [UnifiedSearchApi] has to grow these. A server without the routes answers
/// null from every method and the app shows nothing for them.
abstract class HouseSpaceApi {
  /// `GET /UnifiedSearch/Storage`, or null when the server has no such route
  /// or cannot read its disks.
  Future<HouseStorage?> houseStorage();

  /// `GET /UnifiedSearch/Request/Options?mediaType=&tmdbId=`, or null when the
  /// server has no such route (a plugin before 2026-10-17 masters).
  Future<TitleRequestOptions?> requestOptions({
    required String mediaType,
    int? tmdbId,
  });

  /// `POST /UnifiedSearch/Request {TmdbId, MediaType, FullQuality, Fitness}`.
  /// Answers whether the full-quality copy was asked for, and the server's
  /// note when it was not honoured.
  ///
  /// [fitness] (2026-10-24) is sent as `Fitness` only when it is not null,
  /// that is only when the sheet offered the choice; null leaves the body as
  /// it always was. A house without a Fitness folder refuses `Fitness: true`
  /// with a 409 and its own sentence, and nothing is requested.
  Future<RequestPlaced> requestWithQuality({
    required int tmdbId,
    required String mediaType,
    required bool fullQuality,
    bool? fitness,
  });
}

int? _int(Object? v) => v is num ? v.toInt() : null;
double? _double(Object? v) => v is num ? v.toDouble() : null;
String? _str(Object? v) =>
    v is String && v.trim().isNotEmpty ? v.trim() : null;

/// The house's media disk(s), measured by the server.
class HouseStorage {
  final int totalBytes;
  final int freeBytes;
  final int usedPercent;

  /// Below this much free, deleted recordings are cleared and old ones may
  /// go to make room (the trash's floor, 600 GB at both sites).
  final int? floorBytes;

  /// ok | getting-full | full.
  final String state;

  /// "Media storage: 62% used · 1.4 TB free of 3.7 TB".
  final String label;

  /// Said under the bar when it matters.
  final String? note;

  /// Free space above the line the house keeps for recordings and cleanup
  /// (the server's roomBytes, 2026-10-29); null when no line is known. A
  /// request fits only in this, so the sheet measures against it.
  final int? roomBytes;

  /// That line, in bytes; null when none is known.
  final int? roomLineBytes;

  const HouseStorage({
    required this.totalBytes,
    required this.freeBytes,
    required this.usedPercent,
    this.floorBytes,
    this.state = 'ok',
    required this.label,
    this.note,
    this.roomBytes,
    this.roomLineBytes,
  });

  bool get gettingFull => state == 'getting-full' || state == 'full';

  static HouseStorage? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final json = raw.cast<String, dynamic>();
    final total = _int(json['totalBytes']);
    final free = _int(json['freeBytes']);
    if (total == null || total <= 0 || free == null) return null;
    final used = _int(json['usedPercent']) ??
        (100 * (total - free) / total).round();
    return HouseStorage(
      totalBytes: total,
      freeBytes: free.clamp(0, total),
      usedPercent: used.clamp(0, 100),
      floorBytes: _int(json['floorBytes']),
      state: _str(json['state']) ?? 'ok',
      label: _str(json['label']) ?? '',
      note: _str(json['note']),
      roomBytes: _int(json['roomBytes'])?.clamp(0, total),
      roomLineBytes: _int(json['roomLineBytes']),
    );
  }
}

/// The month's internet allowance, when the house has one set. Decimal GB,
/// as the meter and the provider count them.
class HouseAllowance {
  final double limitGb;
  final double leftGb;
  final double? percent;
  final String step;

  const HouseAllowance({
    required this.limitGb,
    required this.leftGb,
    this.percent,
    this.step = '',
  });

  static HouseAllowance? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final json = raw.cast<String, dynamic>();
    final limit = _double(json['limitGb']);
    final left = _double(json['leftGb']);
    if (limit == null || limit <= 0 || left == null) return null;
    return HouseAllowance(
      limitGb: limit,
      leftGb: left < 0 ? 0 : left,
      percent: _double(json['percent']),
      step: _str(json['step']) ?? '',
    );
  }
}

/// What the request sheet may offer for one title.
class TitleRequestOptions {
  /// This house can be sent the full-quality copy of this kind of title.
  final bool fullQualityAvailable;

  /// This profile may ask for it.
  final bool fullQualityAllowed;
  final String? fullQualityNote;

  /// Estimates for this title, or null when not known.
  final int? standardBytes;
  final int? fullQualityLowBytes;
  final int? fullQualityHighBytes;
  final int? episodes;

  final HouseStorage? storage;
  final HouseAllowance? allowance;

  /// One sentence worth saying about the full-quality copy, or null.
  final String? fullQualityWarning;

  /// The same for the standard copy (plugin 840e8f69, 2026-10-29), or null.
  final String? standardWarning;

  /// At a spoke: one line about where the bytes land ("It downloads at the
  /// main library, then comes here, ..."); null at the main library.
  final String? whereNote;

  /// This house can put the title in its Fitness library (2026-10-24, the owner
  /// 2026-10-23: workout programmes go into Fitness, not Movies or Shows).
  /// False from a server that sends no `fitness` answer.
  final bool fitnessAvailable;

  /// The title looks like a workout programme. Only a suggestion: it is the
  /// sheet's default, and the viewer decides.
  final bool fitnessSuggested;

  const TitleRequestOptions({
    this.fullQualityAvailable = false,
    this.fullQualityAllowed = false,
    this.fullQualityNote,
    this.standardBytes,
    this.fullQualityLowBytes,
    this.fullQualityHighBytes,
    this.episodes,
    this.storage,
    this.allowance,
    this.fullQualityWarning,
    this.standardWarning,
    this.whereNote,
    this.fitnessAvailable = false,
    this.fitnessSuggested = false,
  });

  /// Whether the sheet has a full-quality switch to show at all.
  bool get offersFullQuality => fullQualityAllowed;

  /// Whether the sheet has a Fitness switch to show.
  bool get offersFitness => fitnessAvailable;

  factory TitleRequestOptions.fromJson(Map<String, dynamic> json) {
    final sizes = (json['sizes'] as Map?)?.cast<String, dynamic>() ??
        const <String, dynamic>{};
    // `reasons` (what the server found) is diagnostic and never shown.
    final fitness = (json['fitness'] as Map?)?.cast<String, dynamic>() ??
        const <String, dynamic>{};
    return TitleRequestOptions(
      fullQualityAvailable: json['fullQualityAvailable'] == true,
      fullQualityAllowed: json['fullQualityAllowed'] == true,
      fullQualityNote: _str(json['fullQualityNote']),
      standardBytes: _int(sizes['standardBytes']),
      fullQualityLowBytes: _int(sizes['fullQualityLowBytes']),
      fullQualityHighBytes: _int(sizes['fullQualityHighBytes']),
      episodes: _int(sizes['episodes']),
      storage: HouseStorage.fromJson(json['storage']),
      allowance: HouseAllowance.fromJson(json['allowance']),
      fullQualityWarning: _str(json['fullQualityWarning']),
      standardWarning: _str(json['standardWarning']),
      whereNote: _str(json['whereNote']),
      fitnessAvailable: fitness['available'] == true,
      fitnessSuggested: fitness['suggested'] == true,
    );
  }
}

/// The answer to a request.
class RequestPlaced {
  final bool fullQuality;
  final String? note;

  /// The request went to this house's Fitness library.
  final bool fitness;

  const RequestPlaced({this.fullQuality = false, this.note, this.fitness = false});

  factory RequestPlaced.fromJson(Object? raw) {
    if (raw is! Map) return const RequestPlaced();
    final json = raw.cast<String, dynamic>();
    return RequestPlaced(
      fullQuality: json['fullQuality'] == true,
      note: _str(json['note']),
      fitness: json['fitness'] == true,
    );
  }
}
