import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../../l10n/current_app_localizations.dart';
import '../../util/title_match.dart';
import '../../util/typo_match.dart';
import '../models/aggregated_item.dart';
import '../repositories/search_repository.dart';
import '../repositories/seerr_repository.dart';
import '../services/age_scope_guide.dart';
import '../services/seerr/seerr_api_models.dart';
import '../services/unified_search_presence.dart';

class SearchResultGroup {
  final String title;
  final List<String> itemTypes;
  final List<AggregatedItem> items;

  const SearchResultGroup({
    required this.title,
    required this.itemTypes,
    this.items = const [],
  });

  SearchResultGroup copyWith({List<AggregatedItem>? items}) =>
      SearchResultGroup(title: title, itemTypes: itemTypes, items: items ?? this.items);
}

/// A single retro game that matched the query. Games live behind the Moonbase
/// plugin rather than the normal /Items search, so they carry their owning
/// [libraryId] (which [GameSummary] itself does not expose) for navigation.
class GameSearchResult {
  final String libraryId;
  final GameSummary game;

  const GameSearchResult({required this.libraryId, required this.game});
}

enum SearchState { idle, loading, ready, error }

class SearchViewModel extends ChangeNotifier {
  final SearchRepository _searchRepository;
  final MediaServerClient _client;
  final String? _scopedParentId;
  SeerrRepository? _seerrRepository;
  final bool Function() _guideSearchIsOurs;
  final AgeScopeGuide _ageScope;

  /// [guideSearchIsOurs] says whether this search answers for the guide
  /// itself (see [_programmeMatches]); by default, once the signed-in server
  /// has said it has no household search. [ageScope] is the age limit the
  /// guide's programmes are held to; the app's own by default.
  SearchViewModel(
    this._searchRepository,
    this._client, {
    SeerrRepository? seerrRepository,
    String? scopedParentId,
    bool Function()? guideSearchIsOurs,
    AgeScopeGuide? ageScope,
  }) : _seerrRepository = seerrRepository,
       _scopedParentId =
           (scopedParentId != null && scopedParentId.isNotEmpty)
               ? scopedParentId
               : null,
       _guideSearchIsOurs =
           guideSearchIsOurs ?? (() => _serverHasNoGuideSearch(_client)),
       _ageScope = ageScope ?? AgeScopeGuide.instance;

  /// True once [client]'s server is known to have no household search, so
  /// the "On TV" answer will never come. Unknown counts as having it: the
  /// household's servers keep exactly the search they have always had.
  static bool _serverHasNoGuideSearch(MediaServerClient client) {
    try {
      return UnifiedSearchPresence.known(client) == false;
    } catch (_) {
      return false;
    }
  }

  void setSeerrRepository(SeerrRepository repo) {
    _seerrRepository = repo;
  }

  ImageApi get imageApi => _client.imageApi;

  SearchState _state = SearchState.idle;
  SearchState get state => _state;

  String _query = '';
  String get query => _query;

  List<SearchResultGroup> _results = const [];
  List<SearchResultGroup> get results => _results;

  List<SeerrDiscoverItem> _seerrResults = const [];
  List<SeerrDiscoverItem> get seerrResults => _seerrResults;

  List<GameSearchResult> _gameResults = const [];
  List<GameSearchResult> get gameResults => _gameResults;

  // All games across every game library, fetched once per session and filtered
  // client-side since the plugin exposes no search endpoint.
  Future<List<GameSearchResult>>? _allGamesFuture;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  Timer? _debounceTimer;

  static const _debounceMs = 600;
  static const _resultLimit = 24;
  static const _globalFetchLimit = 240;

  static List<SearchResultGroup> _searchGroups() {
    final l10n = currentAppLocalizations();
    return [
      SearchResultGroup(title: l10n.books, itemTypes: const ['Book']),
      SearchResultGroup(title: l10n.movies, itemTypes: const ['Movie']),
      SearchResultGroup(title: l10n.series, itemTypes: const ['Series']),
      SearchResultGroup(title: l10n.seasons, itemTypes: const ['Season']),
      SearchResultGroup(title: l10n.episodes, itemTypes: const ['Episode']),
      SearchResultGroup(title: l10n.videos, itemTypes: const ['Video']),
      SearchResultGroup(title: l10n.musicVideos, itemTypes: const ['MusicVideo']),
      SearchResultGroup(title: l10n.trailers, itemTypes: const ['Trailer']),
      // Guide programmes. Where the server has the household's search
      // (Unified Search) they are its leading "On TV" tab in
      // search_screen.dart and this group stays empty, so it is never drawn.
      // Elsewhere it is filled by [_programmeMatches]: Jellyfin's mixed
      // /Items search returns at most one airing, so the programmes are
      // asked for on their own.
      SearchResultGroup(
        title: l10n.programs,
        itemTypes: const ['Program', 'LiveTvProgram'],
      ),
      SearchResultGroup(
        title: l10n.channels,
        itemTypes: const ['LiveTvChannel', 'TvChannel'],
      ),
      SearchResultGroup(title: l10n.playlists, itemTypes: const ['Playlist']),
      SearchResultGroup(
        title: l10n.artists,
        itemTypes: const ['MusicArtist', 'AlbumArtist'],
      ),
      SearchResultGroup(title: l10n.albums, itemTypes: const ['MusicAlbum']),
      SearchResultGroup(title: l10n.songs, itemTypes: const ['Audio']),
      SearchResultGroup(title: l10n.photoAlbums, itemTypes: const ['PhotoAlbum']),
      SearchResultGroup(title: l10n.photos, itemTypes: const ['Photo']),
      SearchResultGroup(title: l10n.collections, itemTypes: const ['BoxSet']),
      SearchResultGroup(title: l10n.people, itemTypes: const ['Person']),
      SearchResultGroup(
        title: l10n.folders,
        itemTypes: const ['Folder', 'CollectionFolder', 'UserView'],
      ),
    ];
  }

  void searchDebounced(String query) {
    final trimmed = query.trim();
    if (trimmed == _query) return;
    _query = trimmed;

    _debounceTimer?.cancel();

    if (trimmed.isEmpty) {
      _results = const [];
      _seerrResults = const [];
      _gameResults = const [];
      _state = SearchState.idle;
      notifyListeners();
      return;
    }

    _state = SearchState.loading;
    notifyListeners();

    _debounceTimer = Timer(
      const Duration(milliseconds: _debounceMs),
      () => _executeSearch(trimmed),
    );
  }

  void searchImmediate(String query) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;
    _query = trimmed;
    _debounceTimer?.cancel();
    _state = SearchState.loading;
    notifyListeners();
    _executeSearch(trimmed);
  }

  /// What a search scoped to one library looks for: everything the library
  /// can hold, and none of what lives outside every library (people, the
  /// channel lineup). It used to be books and audiobooks only, because the
  /// book shelf was the one caller; a Movies or Shows library searched that
  /// way found nothing at all (2026-10-17, the library search bars).
  static List<SearchResultGroup> _scopedSearchGroups() => [
    for (final group in _searchGroups())
      if (!group.itemTypes.contains('Person') &&
          !group.itemTypes.contains('LiveTvChannel') &&
          !group.itemTypes.contains('Program'))
        group,
  ];

  Future<void> _executeSearch(String query) async {
    if (query != _query) return;

    try {
      final scoped = _scopedParentId != null;
      final activeGroups = scoped ? _scopedSearchGroups() : _searchGroups();
      final seerrFuture = _fetchSeerrResults(query);
      final gamesFuture = scoped
          ? Future.value(const <GameSearchResult>[])
          : _fetchGameResults(query);

      final groups = await _buildGroupedGlobalResults(query, activeGroups);
      final seerr = await seerrFuture;
      final games = await gamesFuture;

      if (query != _query) return;

      _results = groups.where((g) => g.items.isNotEmpty).toList();
      _seerrResults = seerr;
      _gameResults = games;
      _state = SearchState.ready;
    } catch (e) {
      if (query != _query) return;
      _errorMessage = e.toString();
      _state = SearchState.error;
    }
    notifyListeners();
  }

  Future<List<SearchResultGroup>> _buildGroupedGlobalResults(
    String query,
    List<SearchResultGroup> activeGroups,
  ) async {
    final scoped = _scopedParentId != null;
    final peopleFuture = scoped
        ? Future.value(const <AggregatedItem>[])
        : _searchRepository
              .searchPeople(query, limit: _resultLimit)
              .catchError((_) => <AggregatedItem>[]);
    final channelsFuture = scoped
        ? Future.value(const <AggregatedItem>[])
        : _channelMatches(query);
    final programmesFuture = scoped
        ? Future.value(const <AggregatedItem>[])
        : _programmeMatches(query);
    final titlesFuture = _titleMatches(query);
    final found = await _searchRepository.search(
      query,
      parentId: _scopedParentId,
      limit: _globalFetchLimit,
    );
    final people = await peopleFuture;
    final channels = await channelsFuture;
    final programmes = await programmesFuture;
    // Jellyfin's own answer first, in its order, then what only the title
    // matcher found (the punctuation the television cannot type).
    final foundIds = {for (final item in found) item.id};
    final allItems = [
      ...found,
      for (final item in await titlesFuture)
        if (!foundIds.contains(item.id)) item,
    ];

    final grouped = <SearchResultGroup>[];
    for (final group in activeGroups) {
      if (group.itemTypes.contains('Person')) {
        grouped.add(group.copyWith(items: people.take(_resultLimit).toList()));
        continue;
      }
      if (group.itemTypes.contains('LiveTvChannel')) {
        grouped.add(group.copyWith(items: channels));
        continue;
      }
      // Only [_programmeMatches] fills this group: the stray airing
      // Jellyfin's mixed search can return is never shown on its own.
      if (group.itemTypes.contains('Program')) {
        grouped.add(group.copyWith(items: programmes));
        continue;
      }
      final matched = allItems
          .where((item) => group.itemTypes.contains(item.type))
          .take(_resultLimit)
          .toList();
      grouped.add(group.copyWith(items: matched));
    }

    return grouped;
  }

  // The lineup is fetched once per search session and reused across queries,
  // since /LiveTv/Channels has no search parameter of its own.
  Future<List<AggregatedItem>>? _titlesFuture;

  /// The shortest typed text, letters and digits only, the title matcher is
  /// asked about. Below it nearly every title would match, and Jellyfin's own
  /// search already answers.
  static const _titleMatchMinLength = 3;

  /// Titles in scope whose name, sort name or original title holds what was
  /// typed once spaces and marks are set aside ([titleMatchesQuery]). The
  /// list is read once per search screen, as the viewer.
  Future<List<AggregatedItem>> _titleMatches(String query) async {
    if (query.trim().toLowerCase().startsWith('studio:')) return const [];
    if (titleSearchKey(query).length < _titleMatchMinLength) return const [];
    try {
      final all = await (_titlesFuture ??= _searchRepository.listTitles(
        parentId: _scopedParentId,
      ));
      return [
        for (final item in all)
          if (titleMatchesQuery(query, [
            item.name,
            item.sortName,
            item.rawData['OriginalTitle'] as String?,
          ]))
            item,
      ];
    } catch (_) {
      // Retried on the next query, in case the failure was transient.
      _titlesFuture = null;
      return const [];
    }
  }

  /// Guide programmes whose title holds [query], one per title, its next
  /// airing ([SearchRepository.searchProgrammes]), on a server without the
  /// household's search; nothing on any other server, where that search's
  /// "On TV" tab already answers and must stay the one answer.
  ///
  /// Held to the profile's age limit as Home's On Now row is: the server has
  /// applied its own, and [AgeScopeGuide] adds the app's reading of ratings
  /// the server does not recognise.
  Future<List<AggregatedItem>> _programmeMatches(String query) async {
    if (!_guideSearchIsOurs()) return const [];
    try {
      final found = await _searchRepository.searchProgrammes(
        query,
        limit: _resultLimit,
      );
      final scope = _ageScope;
      if (!scope.filters || found.isEmpty) return found;
      final now = DateTime.now();
      await scope.ensureCovered(now, now.add(AgeScopeGuide.lookAhead));
      return [
        for (final item in found)
          if (scope.allowsProgrammeRow(item.rawData)) item,
      ];
    } catch (_) {
      // A server without Live TV shouldn't break search.
      return const [];
    }
  }

  Future<List<AggregatedItem>>? _channelsFuture;

  Future<List<AggregatedItem>> _channelMatches(String query) async {
    final q = query.trim().toLowerCase();
    if (q.isEmpty || q.startsWith('studio:')) return const [];
    _channelsFuture ??= _searchRepository.fetchLiveTvChannels();
    try {
      final all = await _channelsFuture!;
      return withCloseMatches(
        all,
        q,
        (c) => c.name,
        (c) => c.name.toLowerCase().contains(q),
        limit: _resultLimit,
      );
    } catch (_) {
      // A server without Live TV shouldn't break search. Retry next query in
      // case the failure was transient.
      _channelsFuture = null;
      return const [];
    }
  }

  /// The items [contains] accepts, in their own order, then, when that leaves
  /// room under [limit], the ones whose name matches [query] word by word
  /// allowing a typo ([TypoMatch]), closest first (2026-09-26, audit H1:
  /// "hallmrk" finds Hallmark). A typo match is only ever added after every
  /// item that matched as typed, never in front of one.
  @visibleForTesting
  static List<T> withCloseMatches<T>(
    List<T> all,
    String query,
    String Function(T) nameOf,
    bool Function(T) contains, {
    required int limit,
  }) {
    final hits = all.where(contains).take(limit).toList();
    if (hits.length >= limit) return hits;
    return [
      ...hits,
      ...TypoMatch.closeMatches<T>(
        all,
        query,
        nameOf,
        limit: limit - hits.length,
        exclude: hits.toSet(),
      ),
    ];
  }

  Future<List<SeerrDiscoverItem>> _fetchSeerrResults(String query) async {
    if (_scopedParentId != null) return const [];
    if (query.trim().toLowerCase().startsWith('studio:')) return const [];
    final repo = _seerrRepository;
    if (repo == null) return const [];
    try {
      await repo.ensureInitialized();
      if (!repo.isAvailable) return const [];
      final page = await repo.search(query, limit: _resultLimit);
      return page.results.where((item) => !item.isBlacklisted).toList();
    } catch (_) {
      return const [];
    }
  }

  Future<List<GameSearchResult>> _fetchGameResults(String query) async {
    final q = query.trim().toLowerCase();
    if (q.isEmpty || q.startsWith('studio:')) return const [];
    final gamesApi = _client.gamesApi;
    if (gamesApi == null) return const [];
    try {
      _allGamesFuture ??= _fetchAllGames(gamesApi);
      final all = await _allGamesFuture!;
      return withCloseMatches(
        all,
        q,
        (r) => r.game.title,
        (r) =>
            r.game.title.toLowerCase().contains(q) ||
            r.game.fileName.toLowerCase().contains(q),
        limit: _resultLimit,
      );
    } catch (_) {
      _allGamesFuture = null;
      return const [];
    }
  }

  Future<List<GameSearchResult>> _fetchAllGames(GamesApi gamesApi) async {
    final libraries = await gamesApi.getLibraries();
    final perLibrary = await Future.wait(
      libraries.map((library) async {
        final games = await gamesApi.getGames(library.id);
        return games.map(
          (game) => GameSearchResult(libraryId: library.id, game: game),
        );
      }),
    );
    return perLibrary.expand((results) => results).toList();
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }
}
