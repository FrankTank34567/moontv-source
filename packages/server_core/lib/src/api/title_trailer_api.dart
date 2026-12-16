/// A title's trailer for the title card detail of something the house does
/// not have (the owner, 2026-12-03: "the pop ups for the discovery cards for shows
/// and movies that we don't have should also have a watch trailer button in
/// addition to the summary").
///
/// Discover, search and Home's external lists come from the Unified Search
/// plugin, which reads this house's request service (Seerr). Seerr's title
/// detail (`GET /api/v1/movie/{id}`, `/api/v1/tv/{id}`) carries TMDb's videos
/// as `relatedVideos` (`site`, `key`, `type`, `name`, `url`); the app never
/// talks to Seerr itself (Moonbase's Seerr link is off at every house), so
/// the plugin hands them over:
///
///   `GET /UnifiedSearch/Trailer?mediaType=movie|tv&tmdbId=N`
///   200 `{"Videos": [{"Site", "Key", "Type", "Name", "Official"?}]}`
///       (Seerr's `relatedVideos` as they are; camelCase is read too, and
///       `relatedVideos` in place of `Videos`)
///   403 the title is above this profile's age limit: no trailer
///   404/405 a plugin without the route: no trailer
///
/// The app picks the one to offer ([TitleTrailer.pick]): YouTube only, the
/// official trailer first, then any trailer, then a teaser. Nothing else (a
/// clip, a featurette) is a trailer, and no pick means no button: no data
/// beats bad data.
///
/// Its own interface, as [HouseSpaceApi] is, so no other implementer of
/// `UnifiedSearchApi` has to grow it. Callers ask `is TitleTrailerApi`.
abstract class TitleTrailerApi {
  /// The videos the house knows for one title, or null when the server has
  /// no such route, refuses this profile the title, or knows none.
  Future<List<TitleVideo>?> titleVideos({
    required String mediaType,
    required int tmdbId,
  });
}

/// One of a title's videos, as TMDb lists it through Seerr.
class TitleVideo {
  const TitleVideo({
    required this.site,
    required this.key,
    required this.type,
    this.name,
    this.official,
  });

  /// "YouTube", "Vimeo".
  final String site;

  /// The site's own id for the video (YouTube's 11-character video id).
  final String key;

  /// "Trailer", "Teaser", "Clip", "Featurette", ...
  final String type;
  final String? name;

  /// TMDb's own flag, when the server passes it (Seerr's mapping drops it).
  final bool? official;

  bool get isYouTube => site.toLowerCase() == 'youtube';

  /// Null for an entry without a site, a key or a type.
  static TitleVideo? fromJson(Object? raw) {
    if (raw is! Map) return null;
    String? field(String pascal) {
      final camel = pascal[0].toLowerCase() + pascal.substring(1);
      final v = raw[pascal] ?? raw[camel];
      return v is String && v.trim().isNotEmpty ? v.trim() : null;
    }

    final site = field('Site');
    final key = field('Key');
    final type = field('Type');
    if (site == null || key == null || type == null) return null;
    final official = raw['Official'] ?? raw['official'];
    return TitleVideo(
      site: site,
      key: key,
      type: type,
      name: field('Name'),
      official: official is bool ? official : null,
    );
  }

  /// The videos in a 200 body: `Videos`, or Seerr's own `relatedVideos`.
  static List<TitleVideo> listFromJson(Object? body) {
    if (body is! Map) return const [];
    final raw = body['Videos'] ??
        body['videos'] ??
        body['RelatedVideos'] ??
        body['relatedVideos'];
    if (raw is! List) return const [];
    return [
      for (final r in raw) ?TitleVideo.fromJson(r),
    ];
  }
}

/// The one trailer a title card offers: a YouTube video id.
class TitleTrailer {
  const TitleTrailer({required this.youTubeId, this.name});

  /// YouTube's 11-character video id, checked ([isYouTubeId]), so it can go
  /// into `youtube://watch/<id>` and `https://www.youtube.com/watch?v=<id>`
  /// as it is.
  final String youTubeId;
  final String? name;

  /// YouTube's video ids: 11 characters of letters, digits, `-` and `_`.
  /// Anything else is not handed to another app.
  static bool isYouTubeId(String key) =>
      RegExp(r'^[A-Za-z0-9_-]{11}$').hasMatch(key);

  /// The trailer to offer from [videos], or null when there is none:
  ///
  ///  1. an official YouTube trailer (TMDb's flag, else "official" in its
  ///     name, as TMDb's own uploads are named);
  ///  2. any YouTube trailer;
  ///  3. an official YouTube teaser, then any YouTube teaser.
  ///
  /// The first of each kind in the server's order wins. Only YouTube: it is
  /// the one site the Apple TV and the iPhone hand off to an app for.
  static TitleTrailer? pick(List<TitleVideo> videos) {
    final usable = [
      for (final v in videos)
        if (v.isYouTube && isYouTubeId(v.key)) v,
    ];
    bool isType(TitleVideo v, String type) => v.type.toLowerCase() == type;
    bool isOfficial(TitleVideo v) =>
        v.official ?? (v.name ?? '').toLowerCase().contains('official');

    TitleVideo? first(bool Function(TitleVideo) test) {
      for (final v in usable) {
        if (test(v)) return v;
      }
      return null;
    }

    final chosen = first((v) => isType(v, 'trailer') && isOfficial(v)) ??
        first((v) => isType(v, 'trailer')) ??
        first((v) => isType(v, 'teaser') && isOfficial(v)) ??
        first((v) => isType(v, 'teaser'));
    if (chosen == null) return null;
    return TitleTrailer(youTubeId: chosen.key, name: chosen.name);
  }
}
