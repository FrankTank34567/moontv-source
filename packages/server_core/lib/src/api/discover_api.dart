/// Discover for adults (the owner, 2026-10-23: "Yes, discovery for adults";
/// the server scripts UnifiedSearchPlugin CHANGELOG "discover"): trending,
/// popular and coming-soon titles from this house's request service, through
/// `GET /UnifiedSearch/Discover`.
///
/// The server decides who may see it, from the caller's own profile: an adult
/// gets 200, anyone else (Kids, Guest, a caller with no user) 403
/// `{Refused, Message, Items: []}` before anything is read. Moonbase's own
/// Seerr link stays off at every house because it has no such gate.
///
/// A SEPARATE interface for the reason [ArrivalsApi] is one: test fakes
/// `implements UnifiedSearchApi` directly. Callers ask `is DiscoverApi`.
abstract class DiscoverApi {
  /// `GET /UnifiedSearch/Discover?list=&page=`.
  ///
  /// Answers a [DiscoverPage] for 200 (its [DiscoverPage.available] false when
  /// the server could not read its request service), [DiscoverRefused] for
  /// 403, and [DiscoverNotOffered] when the server has no such route (a plugin
  /// from before 2026-10-23). Anything else (a 5xx, no connection) throws.
  Future<DiscoverAnswer> discover(DiscoverList list, {int page = 1});
}

/// The five lists the route takes, in the order the app shows them.
enum DiscoverList {
  trending('trending'),
  popularMovies('popular-movies'),
  popularSeries('popular-series'),
  upcomingMovies('upcoming-movies'),
  upcomingSeries('upcoming-series');

  const DiscoverList(this.wire);

  /// The `list=` value.
  final String wire;

  /// The server's last page (`Discover.MaxPage`).
  static const maxPage = 20;
}

sealed class DiscoverAnswer {
  const DiscoverAnswer();
}

/// 403: this profile may not see Discover. Nothing is drawn for it.
class DiscoverRefused extends DiscoverAnswer {
  const DiscoverRefused([this.message]);

  /// The server's sentence. Never shown: a refused profile sees no Discover.
  final String? message;
}

/// 404/405: the server has no Discover route. Nothing is drawn.
class DiscoverNotOffered extends DiscoverAnswer {
  const DiscoverNotOffered();
}

/// 200: one page of one list.
class DiscoverPage extends DiscoverAnswer {
  const DiscoverPage({
    required this.list,
    required this.page,
    required this.totalPages,
    required this.available,
    required this.items,
  });

  final DiscoverList list;
  final int page;
  final int totalPages;

  /// False when the server could not read its request service; [items] is
  /// then empty.
  final bool available;
  final List<DiscoverTitle> items;

  bool get hasMore =>
      available && page < totalPages && page < DiscoverList.maxPage;

  factory DiscoverPage.fromJson(DiscoverList list, Map<String, dynamic> json) {
    final raw = json['Items'];
    final page = _int(json['Page']) ?? 1;
    return DiscoverPage(
      list: list,
      page: page,
      totalPages: _int(json['TotalPages']) ?? page,
      available: json['Available'] == true,
      items: [
        if (raw is List)
          for (final r in raw) ?DiscoverTitle.fromJson(r),
      ],
    );
  }
}

/// One title on a Discover list, as the server says it for this viewer.
class DiscoverTitle {
  const DiscoverTitle({
    required this.tmdbId,
    required this.mediaType,
    required this.title,
    this.year,
    this.imageUrl,
    this.overview,
    this.inLibrary = false,
    this.libraryItemId,
    this.requestStatus,
    this.requestAgain = false,
    this.availableActions = const [],
  });

  final int tmdbId;

  /// "movie" or "tv".
  final String mediaType;
  final String title;
  final int? year;

  /// A path on this server (`/UnifiedSearch/Poster/movie/603`), fetched with
  /// the ordinary sign-in.
  final String? imageUrl;
  final String? overview;

  /// This house's library has it.
  final bool inLibrary;

  /// The library item to open, when [inLibrary].
  final String? libraryItemId;

  /// The newest live request's sentence ("On its way."), or null.
  final String? requestStatus;

  /// Its earlier request failed or was removed, and it may be asked for again.
  final bool requestAgain;

  /// What the viewer may do: "request".
  final List<String> availableActions;

  bool get isSeries => mediaType == 'tv';

  /// The press asks for it (POST /UnifiedSearch/Request).
  bool get canRequest => !inLibrary && availableActions.contains('request');

  /// Null for a row without an id, a kind or a name.
  static DiscoverTitle? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final id = _int(raw['TmdbId']);
    final type = _str(raw['MediaType']);
    final name = _str(raw['Title']);
    if (id == null || id <= 0 || (type != 'movie' && type != 'tv') || name == null) {
      return null;
    }
    final actions = raw['AvailableActions'];
    final inLibrary = raw['InLibrary'] == true;
    return DiscoverTitle(
      tmdbId: id,
      mediaType: type!,
      title: name,
      year: _int(raw['Year']),
      imageUrl: _str(raw['ImageUrl']),
      overview: _str(raw['Overview']),
      inLibrary: inLibrary,
      libraryItemId: inLibrary ? _str(raw['LibraryItemId']) : null,
      requestStatus: _str(raw['RequestStatus']),
      requestAgain: raw['RequestAgain'] == true,
      availableActions: [
        if (actions is List)
          for (final a in actions)
            if (a is String) a,
      ],
    );
  }

  Map<String, dynamic> toJson() => {
        'TmdbId': tmdbId,
        'MediaType': mediaType,
        'Title': title,
        'Year': year,
        'ImageUrl': imageUrl,
        'Overview': overview,
        'InLibrary': inLibrary,
        'LibraryItemId': libraryItemId,
        'RequestStatus': requestStatus,
        'RequestAgain': requestAgain,
        'AvailableActions': availableActions,
      };
}

int? _int(Object? v) => v is num ? v.toInt() : null;
String? _str(Object? v) =>
    v is String && v.trim().isNotEmpty ? v.trim() : null;
