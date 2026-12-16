/// Answers from the server's age-scope routes (Unified Search plugin,
/// 2026-09-28): what a profile with an age limit may not watch in the guide,
/// and which outside titles it may be shown.
library;

/// One guide slot the signed-in profile may not watch: which channel, which
/// programme, when. Never the title: the server keeps that to itself.
class WithheldGuideSlot {
  final String channelId;
  final String? programId;
  final DateTime startUtc;
  final DateTime endUtc;

  /// "above" (rated above the profile's limit) or "unrated" (no rating, and
  /// the profile's policy blocks unrated programmes).
  final String reason;

  const WithheldGuideSlot({
    required this.channelId,
    required this.startUtc,
    required this.endUtc,
    this.programId,
    this.reason = 'above',
  });

  bool covers(DateTime at) {
    final u = at.toUtc();
    return !u.isBefore(startUtc) && u.isBefore(endUtc);
  }

  /// Null when the row is not a usable slot (no channel, unreadable times).
  static WithheldGuideSlot? fromJson(Map<String, dynamic> json) {
    Object? pick(String camel) =>
        json[camel] ?? json[camel[0].toUpperCase() + camel.substring(1)];
    final channelId = pick('channelId')?.toString();
    final start = DateTime.tryParse(pick('startUtc')?.toString() ?? '');
    final end = DateTime.tryParse(pick('endUtc')?.toString() ?? '');
    if (channelId == null || channelId.isEmpty || start == null || end == null) {
      return null;
    }
    final programId = pick('programId')?.toString();
    return WithheldGuideSlot(
      channelId: channelId,
      programId: programId == null || programId.isEmpty ? null : programId,
      startUtc: start.toUtc(),
      endUtc: end.toUtc(),
      reason: pick('reason')?.toString() ?? 'above',
    );
  }
}

/// `GET /UnifiedSearch/AgeScope/Guide`: the withheld slots in a window.
class AgeScopeGuideReading {
  /// The profile has an age limit at all. False: nothing is ever withheld.
  final bool limited;

  /// The profile's policy blocks unrated guide programmes.
  final bool blockUnrated;
  final DateTime startUtc;
  final DateTime endUtc;
  final List<WithheldGuideSlot> withheld;

  const AgeScopeGuideReading({
    required this.limited,
    required this.startUtc,
    required this.endUtc,
    this.blockUnrated = false,
    this.withheld = const [],
  });

  factory AgeScopeGuideReading.fromJson(
    Map<String, dynamic> json, {
    required DateTime askedStartUtc,
    required DateTime askedEndUtc,
  }) {
    Object? pick(String camel) =>
        json[camel] ?? json[camel[0].toUpperCase() + camel.substring(1)];
    final rows = pick('withheld');
    return AgeScopeGuideReading(
      limited: pick('limited') == true,
      blockUnrated: pick('blockUnrated') == true,
      startUtc: DateTime.tryParse(pick('startUtc')?.toString() ?? '')?.toUtc() ??
          askedStartUtc.toUtc(),
      endUtc: DateTime.tryParse(pick('endUtc')?.toString() ?? '')?.toUtc() ??
          askedEndUtc.toUtc(),
      withheld: [
        if (rows is List)
          for (final r in rows.whereType<Map>())
            ?WithheldGuideSlot.fromJson(r.cast<String, dynamic>()),
      ],
    );
  }
}

/// One outside title (TMDb id and "movie" or "tv") for
/// `POST /UnifiedSearch/AgeScope/Titles`.
class AgeScopeTitle {
  final int tmdbId;
  final String mediaType;

  const AgeScopeTitle(this.tmdbId, this.mediaType);

  /// "movie:603", "tv:1396": what the allowed set holds.
  String get key => '${mediaType == 'tv' ? 'tv' : 'movie'}:$tmdbId';

  Map<String, dynamic> toJson() =>
      {'TmdbId': tmdbId, 'MediaType': mediaType == 'tv' ? 'tv' : 'movie'};
}
