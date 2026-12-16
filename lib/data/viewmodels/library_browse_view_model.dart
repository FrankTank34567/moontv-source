import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:server_core/server_core.dart' hide ImageType;

import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../../util/network_errors.dart';
import '../../util/parental_rating_severity.dart';
import '../../util/title_match.dart';
import '../models/aggregated_item.dart';
import '../repositories/mdblist_repository.dart';
import '../services/arrival_marks.dart';
import '../services/plugin_sync_service.dart';
import '../services/user_ratings_api.dart';
import '../utils/alphabet_bucket.dart';
import '../utils/bounded_concurrency.dart';
import '../utils/genre_browse_utils.dart';
import '../utils/genre_canonical.dart';
import '../utils/playlist_utils.dart';

enum LibraryBrowseState { loading, ready, error }

/// A page whose load was overtaken by a newer one. Never shown.
class _OvertakenLoad implements Exception {
  const _OvertakenLoad();
}

class LibraryBrowseViewModel extends ChangeNotifier {
  final MediaServerClient _client;
  final UserPreferences _prefs;
  final MdbListRepository _mdbListRepository;
  final String libraryId;
  final String? genreId;
  final String? studioName;
  final String? overrideName;
  final List<String>? includeItemTypes;

  /// Pins the browse to favorites for routes that only ever show those. The
  /// filter stays out of the saved preference so it cannot follow the user back
  /// to the ordinary browse of the same library.
  final bool favoritesOnly;

  static const _pageSize = 48;
  static const _firstPageSize = 75;
  // Name and CollectionType come back as default fields, so the library lookup
  // needs none. Asking for the full set makes the server recursively count the
  // whole library before the first item can render.
  static const _libraryMetaFields = '';

  static const _browseFields =
      'PrimaryImageAspectRatio,SortName,Type,IsFolder,UserData,CommunityRating,OfficialRating,RunTimeTicks,ProductionYear,ProviderIds,ImageTags,BackdropImageTags,ParentBackdropItemId,ParentBackdropImageTags,ParentThumbItemId,ParentThumbImageTag,SeriesId,SeriesPrimaryImageTag,Album,AlbumId,AlbumArtist,Artists,Genres,Studios';
  // Cap image tags to one per type (server returns all by default)
  static const _imageTypes = 'Primary,Backdrop,Thumb,Banner';
  static const _imageTypeLimit = 1;

  LibraryBrowseState _state = LibraryBrowseState.loading;
  LibraryBrowseState get state => _state;

  List<AggregatedItem> _items = const [];

  // The grid reads this from its item builders, so a search would otherwise
  // rescan and reallocate the whole library several times a frame.
  List<AggregatedItem>? _searchResults;
  List<AggregatedItem>? _searchResultsSource;
  String _searchResultsQuery = '';

  List<AggregatedItem> get items {
    final query = titleSearchKey(_searchQuery);
    if (query.isEmpty) return _items;
    if (_searchResults != null &&
        _searchResultsQuery == query &&
        identical(_searchResultsSource, _items)) {
      return _searchResults!;
    }
    final matches = [
      for (final item in _items)
        // The name as well as the sort name: Jellyfin's sort name drops
        // "the" wherever it stands, the punctuation and pads the numbers
        // (lib/util/title_match.dart), so on its own it misses what was typed.
        if (titleMatchesQuery(_searchQuery, [
          item.name,
          item.sortName,
          item.rawData['OriginalTitle'] as String?,
        ]))
          item,
    ];
    _searchResults = matches;
    _searchResultsSource = _items;
    _searchResultsQuery = query;
    return matches;
  }

  int _totalCount = 0;
  int get totalCount => _totalCount;

  int _filteredOutCount = 0;

  /// Rows the server has handed back so far, which is where the next page
  /// starts. The rendered count drifts below this whenever a row is dropped,
  /// and paging from the rendered count would ask for a window already read.
  int _fetchedCount = 0;

  /// Ids already on screen. A random sort reshuffles server side on every
  /// request, so consecutive pages are windows into different orderings and
  /// the same item comes back on several of them.
  final Set<String> _renderedItemIds = <String>{};

  bool _totalCountKnown = true;
  bool _hasMoreFromPageSize = false;

  bool get hasMore =>
      _totalCountKnown ? _items.length < _totalCount : _hasMoreFromPageSize;

  String _libraryName = '';
  String get libraryName => _libraryName;

  String? _collectionType;
  bool _initialLibraryFilterSet = false;
  bool _imageTypeSynced = false;
  bool _libraryMetaResolved = false;

  bool _loadingMore = false;
  bool get loadingMore => _loadingMore;

  late LibrarySortBy _sortBy;
  LibrarySortBy get sortBy => _sortBy;

  late SortDirection _sortDirection;
  SortDirection get sortDirection => _sortDirection;

  late PlayedStatusFilter _playedFilter;
  PlayedStatusFilter get playedFilter => _playedFilter;

  late LikedStatusFilter _likedFilter;
  LikedStatusFilter get likedFilter => _likedFilter;

  /// Whether the My Rating sort can actually be served, which needs the
  /// Moonfin plugin on the server.
  bool get supportsMyRatingSort =>
      GetIt.instance.isRegistered<PluginSyncService>() &&
      GetIt.instance<PluginSyncService>().pluginAvailable;

  late SeriesStatusFilter _seriesFilter;
  SeriesStatusFilter get seriesFilter => _seriesFilter;

  late bool _favoriteFilter;
  bool get favoriteFilter => _favoriteFilter;

  late Set<LibraryFeatureFilter> _featureFilters;
  Set<LibraryFeatureFilter> get featureFilters => _featureFilters;

  late Set<LibraryVideoQualityFilter> _videoQualityFilters;
  Set<LibraryVideoQualityFilter> get videoQualityFilters =>
      _videoQualityFilters;

  late Set<LibraryVideoSourceFilter> _videoSourceFilters;
  Set<LibraryVideoSourceFilter> get videoSourceFilters => _videoSourceFilters;

  late Set<String> _genreFilters;
  Set<String> get genreFilters => _genreFilters;

  late Set<String> _officialRatingFilters;
  Set<String> get officialRatingFilters => _officialRatingFilters;

  late Set<String> _tagFilters;
  Set<String> get tagFilters => _tagFilters;

  late Set<String> _yearFilters;
  Set<String> get yearFilters => _yearFilters;

  late Set<String> _audioLanguageFilters;
  Set<String> get audioLanguageFilters => _audioLanguageFilters;

  late Set<String> _subtitleLanguageFilters;
  Set<String> get subtitleLanguageFilters => _subtitleLanguageFilters;

  QueryFilterValues _facetValues = QueryFilterValues.empty;

  /// What the library actually holds for the facet filters. Empty until the
  /// first read finishes, and empty for good on a server that does not answer.
  QueryFilterValues get facetValues => _facetValues;

  bool _facetsRequested = false;

  late String _letterFilter;
  String get letterFilter => _letterFilter;

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  Timer? _searchDebounceTimer;
  static const _searchLoadDelay = Duration(milliseconds: 300);

  /// Matching happens against the items already loaded, so a query that reaches
  /// past the first page needs the rest pulled in. Typing a word would abandon
  /// and restart that walk on every letter, so it waits for a pause first.
  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
    _searchDebounceTimer?.cancel();
    if (_searchQuery.trim().isEmpty || !hasMore) return;
    _searchDebounceTimer = Timer(_searchLoadDelay, () {
      if (_disposed) return;
      unawaited(ensureAllItemsLoaded());
    });
  }

  String? _libraryFilter;
  String? get libraryFilter => _libraryFilter;

  List<Map<String, dynamic>> _libraries = const [];
  List<Map<String, dynamic>> get libraries => _libraries;

  bool get isGenreBrowse => genreId != null;
  bool get isStudioBrowse => studioName != null;
  bool get isFilterBrowse => isGenreBrowse || isStudioBrowse;

  late ImageType _imageType;
  ImageType get imageType => _imageType;

  late PosterSize _posterSize;
  PosterSize get posterSize => _posterSize;

  late LibraryScrollDirection _scrollDirection;
  LibraryScrollDirection get scrollDirection => _scrollDirection;

  late LibraryGroupBy _groupBy;
  LibraryGroupBy get groupBy => _groupBy;

  String? _selectedCategoryTab;
  String? get selectedCategoryTab => _selectedCategoryTab;

  int _pageWalkGeneration = 0;
  bool _disposed = false;

  /// Genre name, lower-cased, to the Genre entity's id. Empty until
  /// [ensureGenreIdsLoaded] has answered.
  Map<String, String> _genreIds = const {};

  /// A genre row's heading to every raw spelling the items folded into it.
  ///
  /// Rebuilt alongside [groupedCategories], because that is where the fold
  /// happens and the two must never disagree about which spellings a heading
  /// stands for. Empty until the first grouped build, which is why
  /// [genreIdsForCategory] falls back to the heading itself.
  Map<String, List<String>> _genreSourceNames = const {};
  bool _genreIdsRequested = false;

  // Grouping walks every item and sorts the keys, and the grid asks for it
  // more than once per build.
  Map<String, List<AggregatedItem>>? _groupedCategoriesCache;
  List<AggregatedItem>? _groupedCategoriesSource;
  LibraryGroupBy? _groupedCategoriesGroupBy;

  static const _catchAllCategories = {'Other', 'Unknown', 'Unrated'};

  String? _errorMessage;
  String? get errorMessage => _errorMessage;
  bool _isNetworkError = false;
  bool get isNetworkError => _isNetworkError;

  bool? _lastGroupCollectionsValue;

  /// What [UserPreferences.genreRowsMode] was when this library's
  /// arrangement was last worked out, so a change to it while the screen is
  /// open is noticed rather than waiting for the next cold open.
  GenreRowsMode? _lastGenreRowsMode;

  AggregatedItem? _focusedItem;
  AggregatedItem? get focusedItem => _focusedItem;

  Map<String, double> _focusedRatings = const {};
  Map<String, double> get focusedRatings => _focusedRatings;

  ImageApi get imageApi => _client.imageApi;

  late bool _groupByType;
  bool get groupByType => _groupByType;

  final Set<String> _playlistTypeFilters = {
    'Video',
    'Audio',
    'AudioBook',
    'Book',
    'Photo',
    'Mixed',
  };
  Set<String> get playlistTypeFilters => _playlistTypeFilters;

  static const _playlistCategoryConcurrency = 6;

  final Map<String, String> _playlistCategoryMap = {};

  String categoryForPlaylist(AggregatedItem item) {
    return _playlistCategoryMap[item.id] ?? 'Mixed';
  }

  /// The loaded playlists the type checkboxes let through. Filtering here rather
  /// than while paging keeps ticking a box a repaint instead of a fresh load.
  List<AggregatedItem> get visiblePlaylists {
    if (!isPlaylistBrowse) return items;
    return items
        .where(
          (item) =>
              item.type != 'Playlist' ||
              _playlistTypeFilters.contains(categoryForPlaylist(item)),
        )
        .toList();
  }

  Map<String, List<AggregatedItem>> get groupedPlaylists {
    final Map<String, List<AggregatedItem>> groups = {
      'Video': [],
      'Audio': [],
      'AudioBook': [],
      'Book': [],
      'Photo': [],
      'Mixed': [],
    };
    for (final item in visiblePlaylists) {
      groups.putIfAbsent(categoryForPlaylist(item), () => []).add(item);
    }
    groups.removeWhere((key, value) => value.isEmpty);
    return groups;
  }

  Future<void> setGroupByType(bool value) async {
    if (_groupByType == value) return;
    _groupByType = value;
    await _prefs.set(UserPreferences.playlistsGroupByType, value);
    notifyListeners();
  }

  void togglePlaylistTypeFilter(String type) {
    if (_playlistTypeFilters.contains(type)) {
      // Clearing the last one would leave the page blank with no way back.
      if (_playlistTypeFilters.length == 1) return;
      _playlistTypeFilters.remove(type);
    } else {
      _playlistTypeFilters.add(type);
    }
    notifyListeners();
  }

  Future<List<AggregatedItem>> _filterLibraryItems(
    List<AggregatedItem> items,
  ) async {
    if (!isPlaylistBrowse) return items;

    // A playlist the summary can't settle costs a request of its own, so keep a
    // lid on how many are in flight at once.
    final categories = await mapBounded<AggregatedItem, String>(
      items,
      _playlistCategoryConcurrency,
      (item) => item.type != 'Playlist'
          ? Future.value(null)
          : resolvePlaylistCategory(
              _client,
              item,
              assumeNonEmptyWhenUnknown: !isMusicBrowse,
            ),
    );

    final kept = <AggregatedItem>[];
    for (var i = 0; i < items.length; i++) {
      final item = items[i];
      final category = categories[i];
      if (category != null) {
        _playlistCategoryMap[item.id] = category;
        // A music library's playlist tab only ever listed audio.
        if (isMusicBrowse && category != 'Audio' && category != 'AudioBook') {
          continue;
        }
      }
      kept.add(item);
    }
    return kept;
  }

  void setFocusedItem(AggregatedItem? item) {
    _focusedItem = item;
    _focusedRatings = const {};
    notifyListeners();
    if (item != null) _loadFocusedRatings(item);
  }

  Future<void> _loadFocusedRatings(AggregatedItem item) async {
    if (!_prefs.get(UserPreferences.enableAdditionalRatings)) return;
    // On by default since 2026-11-21: a fetch that fails leaves the HUD as
    // it is.
    Map<String, double>? ratings;
    try {
      ratings = await _mdbListRepository.getRatingsForItem(
        item,
        episodeRatingsEnabled: _prefs.canFetchEpisodeRatings,
      );
    } catch (_) {
      return;
    }
    if (ratings != null && ratings.isNotEmpty && _focusedItem?.id == item.id) {
      _focusedRatings = ratings;
      notifyListeners();
    }
  }

  LibraryBrowseViewModel({
    required this.libraryId,
    required MediaServerClient client,
    required UserPreferences prefs,
    required MdbListRepository mdbListRepository,
    this.genreId,
    this.studioName,
    this.overrideName,
    this.includeItemTypes,
    this.favoritesOnly = false,
  }) : _client = client,
       _prefs = prefs,
       _mdbListRepository = mdbListRepository {
    _sortBy = _prefs.get(UserPreferences.librarySortBy(_prefKey));
    _sortDirection = _prefs.get(UserPreferences.librarySortDirection(_prefKey));
    _playedFilter = _prefs.get(UserPreferences.libraryPlayedFilter(_prefKey));
    _likedFilter = _prefs.get(UserPreferences.libraryLikedFilter(_prefKey));
    _seriesFilter = _prefs.get(UserPreferences.librarySeriesFilter(_prefKey));
    _favoriteFilter =
        favoritesOnly ||
        _prefs.get(UserPreferences.libraryFavoriteFilter(_prefKey));
    _featureFilters = _readEnumSet(
      UserPreferences.libraryFeatureFilters(_prefKey),
      LibraryFeatureFilter.values,
    );
    _videoQualityFilters = _readEnumSet(
      UserPreferences.libraryVideoQualityFilters(_prefKey),
      LibraryVideoQualityFilter.values,
    );
    _videoSourceFilters = _readEnumSet(
      UserPreferences.libraryVideoSourceFilters(_prefKey),
      LibraryVideoSourceFilter.values,
    );
    _genreFilters = _prefs
        .get(UserPreferences.libraryGenreFilters(_prefKey))
        .toSet();
    _officialRatingFilters = _prefs
        .get(UserPreferences.libraryOfficialRatingFilters(_prefKey))
        .toSet();
    _tagFilters = _prefs
        .get(UserPreferences.libraryTagFilters(_prefKey))
        .toSet();
    _yearFilters = _prefs
        .get(UserPreferences.libraryYearFilters(_prefKey))
        .toSet();
    _audioLanguageFilters = _prefs
        .get(UserPreferences.libraryAudioLanguageFilters(_prefKey))
        .toSet();
    _subtitleLanguageFilters = _prefs
        .get(UserPreferences.librarySubtitleLanguageFilters(_prefKey))
        .toSet();
    _letterFilter = '';
    _groupByType = _prefs.get(UserPreferences.playlistsGroupByType);
    _imageType = _prefs.get(UserPreferences.libraryImageType(_imagePrefKey));
    _posterSize = _readScopedPosterSize();
    _lastGroupCollectionsValue = _prefs.get(UserPreferences.groupItemsIntoCollections);
    _lastGenreRowsMode = _prefs.get(UserPreferences.genreRowsMode);
    _scrollDirection = _prefs.get(
      UserPreferences.libraryScrollDirection(_imagePrefKey),
    );
    _groupBy = _prefs.get(
      UserPreferences.libraryGroupBy(_imagePrefKey),
    );
    _prefs.addListener(_onPrefsChanged);
  }

  void _onPrefsChanged() {
    final newValue = _prefs.get(UserPreferences.groupItemsIntoCollections);
    if (_lastGroupCollectionsValue != newValue) {
      _lastGroupCollectionsValue = newValue;
      load();
    }
    final newMode = _prefs.get(UserPreferences.genreRowsMode);
    if (_lastGenreRowsMode != newMode) {
      _lastGenreRowsMode = newMode;
      _reapplyGenreRowSetting();
    }
  }

  /// The setting changed while this library was open.
  ///
  /// Re-reads the stored arrangement first, because
  /// [UserPreferences.setGenreRowsMode] has just cleared the per-library
  /// keys, and then derives the pair again. No refetch: the items are the
  /// same items, only laid out differently, and a household flipping this
  /// back and forth should not be made to wait for the library each time.
  void _reapplyGenreRowSetting() {
    if (_disposed || !isMovieOrSeriesLibrary || isFilterBrowse) return;
    final beforeGroupBy = _groupBy;
    final beforeDirection = _scrollDirection;
    _scrollDirection = _prefs.get(
      UserPreferences.libraryScrollDirection(_imagePrefKey),
    );
    _groupBy = _prefs.get(UserPreferences.libraryGroupBy(_imagePrefKey));
    _applyGenreRowSetting();
    if (_groupBy == beforeGroupBy && _scrollDirection == beforeDirection) {
      return;
    }
    _selectedCategoryTab = null;
    notifyListeners();
    if (isGrouping) unawaited(ensureAllItemsLoaded());
    if (_groupBy == LibraryGroupBy.genres) unawaited(ensureGenreIdsLoaded());
  }

  String get _prefKey {
    final baseKey = genreId ?? studioName ?? libraryId;
    if (includeItemTypes != null && includeItemTypes!.isNotEmpty) {
      return '${baseKey}_${includeItemTypes!.join("_")}';
    }
    return baseKey;
  }

  String get _imagePrefKey {
    if (genreId != null && libraryId.isNotEmpty) {
      return libraryId;
    }
    return _prefKey;
  }

  PosterSize _readScopedPosterSize() => isPlaylistBrowse
      ? _prefs.resolvePlaylistPosterSize()
      : _prefs.resolveLibraryPosterSize();

  void _refreshPosterSizeFromScope() {
    _posterSize = _readScopedPosterSize();
  }

  /// Counts [load]s. A filter or sort change starts a new load while the
  /// last one's request may still be out; an answer for an older load must
  /// not touch the list (it dropped the titles both answers shared, or put
  /// the old filter's list under the new filter's chips).
  int _loadGeneration = 0;

  Future<void> load() async {
    final generation = ++_loadGeneration;
    // Any page walk still running belongs to the list we are about to drop.
    _pageWalkGeneration++;
    _state = LibraryBrowseState.loading;
    _items = const [];
    _totalCount = 0;
    _filteredOutCount = 0;
    _fetchedCount = 0;
    _renderedItemIds.clear();
    _playlistCategoryMap.clear();
    _totalCountKnown = true;
    _hasMoreFromPageSize = false;
    notifyListeners();

    try {
      // Independent of the library lookup, so let it run alongside instead of
      // adding a third round trip before the first item can render.
      final imageTypeSync = _imageTypeSynced
          ? Future<void>.value()
          : _syncImageTypeFromServer().then((_) => _imageTypeSynced = true);

      if (isFilterBrowse) {
        _libraryName = overrideName ?? '';
        if (!_initialLibraryFilterSet) {
          _libraryFilter = libraryId.isEmpty ? null : libraryId;
          _initialLibraryFilterSet = true;
        }
        if (_libraries.isEmpty) _loadLibraries();
        if (libraryId.isNotEmpty) {
          try {
            final parentData = await _client.itemsApi
                .getItem(libraryId, fields: _libraryMetaFields);
            _collectionType = (parentData['CollectionType'] as String?)
                ?.toLowerCase();
          } catch (_) {}
        }
      }
      if (!isFilterBrowse && !_libraryMetaResolved && libraryId.isNotEmpty) {
        try {
          final parentData = await _client.itemsApi
              .getItem(libraryId, fields: _libraryMetaFields);
          _libraryName = parentData['Name'] as String? ?? '';
          _collectionType = (parentData['CollectionType'] as String?)
              ?.toLowerCase();
          _libraryMetaResolved = true;
        } catch (_) {}
      }

      if (_collectionType == null || _collectionType!.isEmpty) {
        if (includeItemTypes != null && includeItemTypes!.isNotEmpty) {
          if (includeItemTypes!.contains('Series')) {
            _collectionType = 'tvshows';
          } else if (includeItemTypes!.contains('Movie')) {
            _collectionType = 'movies';
          } else if (includeItemTypes!.contains('MusicVideo')) {
            _collectionType = 'musicvideos';
          } else if (includeItemTypes!.contains('Book')) {
            _collectionType = 'books';
          }
        }
      }

      // The collection type is only known now, so this is the first point at
      // which a movie or series library can be told apart from the rest.
      _applyGenreRowSetting();

      if (isHomeVideosLibrary || isMixedContentLibrary) {
        if (_sortBy != LibrarySortBy.name &&
            _sortBy != LibrarySortBy.dateAdded &&
            _sortBy != LibrarySortBy.random) {
          _sortBy = LibrarySortBy.name;
          await _prefs.set(
            UserPreferences.librarySortBy(_prefKey),
            LibrarySortBy.name,
          );
        }
      }

      _refreshPosterSizeFromScope();

      await imageTypeSync;
      if (generation != _loadGeneration || _disposed) return;
      await _fetchPage(0, generation: generation);
      _state = LibraryBrowseState.ready;
    } on _OvertakenLoad {
      // A newer load owns the list and will say when it is ready.
      return;
    } catch (e) {
      if (generation != _loadGeneration || _disposed) return;
      _errorMessage = e.toString();
      _isNetworkError = isNetworkException(e);
      _state = LibraryBrowseState.error;
    }
    notifyListeners();
    if (isGrouping || _prefs.get(UserPreferences.showAlphabeticalFilters)) {
      unawaited(ensureAllItemsLoaded());
    }
    if (_groupBy == LibraryGroupBy.genres) unawaited(ensureGenreIdsLoaded());
  }

  /// Every Genre entity id a grouped row's heading has to open, in the order
  /// the spellings were first seen. Empty when the server reports no such
  /// genre for this library, which is the signal to leave the heading
  /// unfocusable rather than offer a link to nowhere.
  ///
  /// More than one id is the whole point. "Sci-Fi" and "Science Fiction" fold
  /// into one heading, and the server holds a separate Genre entity for each
  /// spelling, with its own id: measured on the household's box 2026-09-19,
  /// 148 items under one and 18 under the other. Opening only the first id
  /// would draw a row of 166 and then show 148 of them, which is a worse
  /// defect than the two rows this fold removes.
  ///
  /// Named for the category rather than [genreIdFor] so the two-argument
  /// helper in genre_browse_utils.dart stays callable from inside the class.
  List<String> genreIdsForCategory(String name) {
    final sources = _genreSourceNames[name] ?? <String>[name];
    final ids = <String>[];
    for (final source in sources) {
      final id = genreIdFor(_genreIds, source);
      if (id != null && !ids.contains(id)) ids.add(id);
    }
    return ids;
  }

  /// [genreIdsForCategory] as the one `genreId` route parameter carries it, or
  /// null when there is nothing to open.
  ///
  /// Comma separated because that is what the other end reads: [_genreIdFilter]
  /// splits it straight back apart, and Jellyfin's own `GenreIds` is a comma
  /// separated list, so a browse opened with two ids asks one question.
  String? genreIdForCategory(String name) {
    final ids = genreIdsForCategory(name);
    return ids.isEmpty ? null : ids.join(',');
  }

  /// The `genreId` this browse was opened with, split back into the list the
  /// items query wants. Null when this is not a genre browse.
  ///
  /// A single id, which is what every other caller passes, comes back as a
  /// one-element list and behaves exactly as it did before.
  List<String>? get _genreIdFilter {
    final raw = genreId;
    if (raw == null) return null;
    final ids = raw
        .split(',')
        .map((id) => id.trim())
        .where((id) => id.isNotEmpty)
        .toList(growable: false);
    return ids.isEmpty ? null : ids;
  }

  /// Fetches the name-to-id index the genre row headings need, once.
  ///
  /// [includeItemTypes] is load bearing and was measured, not guessed. Asked
  /// without it on 2026-09-19, the household's Shows library answers 34
  /// genres; 20 of those exist only on EPISODES the recorder tagged, and a
  /// heading for any of them would open a browse with nothing in it --
  /// `GenreIds=<id>&IncludeItemTypes=Series` returns TotalRecordCount 0 for
  /// each, against 346 with no type filter at all. With the filter the server
  /// answers the same 14 genres the items themselves carry, which is the set
  /// the grouped rows are keyed on.
  Future<void> ensureGenreIdsLoaded() async {
    if (_genreIdsRequested || _disposed) return;
    _genreIdsRequested = true;
    try {
      final response = await _client.itemsApi.getGenres(
        parentId: _effectiveParentId,
        userId: _client.userId,
        recursive: true,
        includeItemTypes: isSeriesLibrary
            ? const ['Series']
            : const ['Movie'],
      );
      final items = (response['Items'] as List?) ?? const [];
      _genreIds = genreIdIndex(items.whereType<Map<String, dynamic>>());
    } catch (_) {
      // A heading with no id simply stays unfocusable, which is a better
      // failure than a link to nowhere.
      _genreIds = const {};
    }
    if (!_disposed) notifyListeners();
  }

  /// Genre rows are what a movie or series library opens as, unless this
  /// household has already chosen otherwise for this library.
  ///
  /// The ask behind it was bigger, selectable, scrollable horizontal lists
  /// with every genre shown. The control that turns those on is an unlabelled
  /// 30 logical px circle carrying a 20 px glyph, the third of four identical
  /// round glyphs in the toolbar, which on the real Apple TV panel is about
  /// 29 device px. The households will not find it, so the answer
  /// ships in front of that button rather than behind it. One press of the
  /// same button stores a choice, and a stored choice wins from then on.
  ///
  /// A genre-scoped browse is excluded: it shares the library's preference
  /// key, and grouping a single genre's results back into genre rows would
  /// draw the viewer a row of the genre they are already standing in.
  ///
  /// This reads [UserPreferences.genreRowsMode] and never writes it, and it
  /// never writes a per-library key either. A household that has already
  /// chosen an arrangement for this library through the glyph keeps it.
  void _applyGenreRowSetting() {
    if (!isMovieOrSeriesLibrary || isFilterBrowse) return;
    if (!_prefs.containsPreference(
      UserPreferences.libraryGroupBy(_imagePrefKey),
    )) {
      _groupBy = _prefs.genreRowsOnLibraries
          ? LibraryGroupBy.genres
          : LibraryGroupBy.none;
    }
    _pairScrollDirectionWithGrouping();
  }

  /// Grouping and horizontal scrolling are one arrangement, not two settings.
  ///
  /// _buildGroupedHorizontalRows is only reachable through
  /// _buildHorizontalGrid, so a grouping left with a vertical scroll
  /// direction draws a category tab bar over a flat grid, one genre at a
  /// time. Nobody asked for that, and it is what a stored vertical direction
  /// on a library with no stored grouping used to produce. So whenever a
  /// grouping is on, the direction is horizontal, whatever is stored.
  ///
  /// The other way round is left alone on purpose: a flat library scrolled
  /// horizontally is a shipped arrangement of its own, and turning grouping
  /// off must not also undo it.
  void _pairScrollDirectionWithGrouping() {
    if (_groupBy != LibraryGroupBy.none && isMovieOrSeriesLibrary) {
      _scrollDirection = LibraryScrollDirection.horizontal;
    }
  }

  Future<void> ensureAllItemsLoaded() async {
    final generation = ++_pageWalkGeneration;
    bool stillWanted() =>
        !_disposed && _pageWalkGeneration == generation;

    if (!stillWanted()) return;
    while (hasMore) {
      final beforeCount = _items.length;
      await loadMore(pageSizeOverride: 300);
      if (!stillWanted()) return;
      if (_items.length == beforeCount) break;
    }
  }

  /// Pages until an item starting with [letter] is loaded, and reports whether
  /// one ever turned up.
  Future<bool> ensureItemsLoadedForPrefix(String letter) async {
    if (letter.isEmpty || letter == 'ALL') return true;
    bool hasPrefix() =>
        _items.any((item) => matchesAlphabetBucket(item, letter));

    if (hasPrefix()) return true;

    // Take over the page walk so a background ensureAllItemsLoaded stops
    // competing for loadMore while the jump is filling in.
    final generation = ++_pageWalkGeneration;
    bool stillWanted() => !_disposed && _pageWalkGeneration == generation;

    try {
      while (!hasPrefix() && hasMore) {
        if (!stillWanted()) return false;
        // A scroll triggered page may be in flight, and calling loadMore now
        // would return without loading and end the walk early.
        while (_loadingMore) {
          await Future.delayed(const Duration(milliseconds: 30));
          if (!stillWanted()) return false;
        }
        final beforeCount = _items.length;
        await loadMore(pageSizeOverride: 300, notify: false);
        if (_items.length == beforeCount) break;
      }
    } finally {
      // The walk suppressed per page notifications, so send the one that
      // shows everything it loaded.
      if (!_disposed) notifyListeners();
    }
    return hasPrefix();
  }

  Future<void> loadMore({int? pageSizeOverride, bool notify = true}) async {
    if (_loadingMore || !hasMore) return;
    _loadingMore = true;
    if (notify) notifyListeners();

    final previouslyFetched = _fetchedCount;
    try {
      await _fetchPage(_fetchedCount, pageSizeOverride: pageSizeOverride);
      // Stop on a page the server had nothing left for, not on one that only
      // repeated what is already shown, which a random sort does by chance.
      if (_fetchedCount <= previouslyFetched) {
        _totalCount = _items.length;
        _hasMoreFromPageSize = false;
      }
    } catch (_) {}

    _loadingMore = false;
    if (notify) notifyListeners();
  }

  /// The played and liked choices as the server's `Filters` words.
  List<String> _statusFilters() {
    final filters = <String>[];
    if (_playedFilter == PlayedStatusFilter.watched) {
      filters.add('IsPlayed');
    } else if (_playedFilter == PlayedStatusFilter.unwatched) {
      filters.add('IsUnplayed');
    } else if (_playedFilter == PlayedStatusFilter.inProgress) {
      filters.add('IsResumable');
    }
    if (_likedFilter == LikedStatusFilter.liked) {
      filters.add('Likes');
    } else if (_likedFilter == LikedStatusFilter.disliked) {
      filters.add('Dislikes');
    }
    return filters;
  }

  /// Up to [limit] songs in random order, from the same set the songs list
  /// is showing: every filter the viewer chose (genres, years, played,
  /// liked, favourites and the rest) and the same fields, Genres and Studios
  /// included. It used to be its own request in the screen with a copied
  /// field list that had drifted, so Shuffle played the whole library.
  Future<List<AggregatedItem>> fetchShuffledSongs({int limit = 300}) async {
    final filters = _statusFilters();
    final response = await _getFilteredItems(
      parentId: _effectiveParentId,
      genreIds: _genreIdFilter,
      studios: studioName != null ? [studioName!] : null,
      includeItemTypes: const ['Audio'],
      recursive: true,
      sortBy: 'Random',
      limit: limit,
      fields: _browseFields,
      filters: filters.isEmpty ? null : filters,
      isFavorite: _favoriteFilter ? true : null,
    );
    final mapped = ((response['Items'] as List?) ?? const [])
        .whereType<Map>()
        .map((raw) => raw.cast<String, dynamic>())
        .where((raw) => (raw['Id']?.toString() ?? '').isNotEmpty)
        .map((raw) => AggregatedItem(
              id: raw['Id'].toString(),
              serverId: _client.baseUrl,
              rawData: raw,
            ))
        .toList();
    return mapped;
  }

  /// Throws [_OvertakenLoad] when a newer [load] began while this page was
  /// out, before anything of the list is touched.
  Future<void> _fetchPage(
    int startIndex, {
    int? pageSizeOverride,
    int? generation,
  }) async {
    final loadGeneration = generation ?? _loadGeneration;
    void stillCurrent() {
      if (loadGeneration != _loadGeneration || _disposed) {
        throw const _OvertakenLoad();
      }
    }

    final pageSize = pageSizeOverride ?? (startIndex == 0 ? _firstPageSize : _pageSize);
    final filters = _statusFilters();

    final seriesStatus = <String>[];
    if (_seriesFilter == SeriesStatusFilter.continuing) {
      seriesStatus.add('Continuing');
    } else if (_seriesFilter == SeriesStatusFilter.ended) {
      seriesStatus.add('Ended');
    } else if (_seriesFilter == SeriesStatusFilter.unreleased) {
      seriesStatus.add('Unreleased');
    }

    List<String>? includeTypes;
    List<String>? excludeTypes;
    bool? collapseBoxSets;
    bool recursive = true;
    String sortBy = _sortBy.apiValue;
    final isAlbumArtistBrowse =
        includeItemTypes != null &&
        includeItemTypes!.length == 1 &&
        includeItemTypes!.first == 'AlbumArtist';
    final isArtistBrowse =
        includeItemTypes != null &&
        includeItemTypes!.length == 1 &&
        includeItemTypes!.first == 'MusicArtist';
    final groupCollections = _prefs.get(UserPreferences.groupItemsIntoCollections);
    if (includeItemTypes != null) {
      includeTypes = List<String>.from(includeItemTypes!);
      if (groupCollections &&
          (includeTypes.contains('Movie') ||
              includeTypes.contains('Series'))) {
        collapseBoxSets = true;
        if (!includeTypes.contains('BoxSet')) {
          includeTypes.add('BoxSet');
        }
      }
    } else {
      switch (_collectionType) {
        case 'movies':
          if (groupCollections) {
            includeTypes = ['Movie', 'BoxSet'];
            excludeTypes = null;
            collapseBoxSets = true;
          } else {
            includeTypes = ['Movie'];
            excludeTypes = ['BoxSet'];
            collapseBoxSets = false;
          }
          break;
        case 'tvshows':
          if (groupCollections) {
            includeTypes = ['Series', 'BoxSet'];
            collapseBoxSets = true;
          } else {
            includeTypes = ['Series'];
            collapseBoxSets = false;
          }
          break;
        case 'playlists':
          includeTypes = ['Playlist'];
          break;
        case 'boxsets':
          includeTypes = ['BoxSet'];
          recursive = true;
          break;
        default:
          collapseBoxSets = false;
          break;
      }
    }

    if (isBookLibrary) {
      recursive = true;
      includeTypes = ['Book', 'Audio', 'AudioBook'];
      sortBy = 'SortName';
    } else if (isHomeVideosLibrary || isMixedContentLibrary) {
      recursive = false;
      sortBy = 'IsFolder,$sortBy';
    }

    if (genreId != null &&
        _collectionType == 'music' &&
        includeItemTypes == null) {
      includeTypes = ['MusicAlbum'];
    }

    if (isStudioBrowse && includeItemTypes == null) {
      if (groupCollections) {
        includeTypes = ['Movie', 'Series', 'BoxSet'];
        collapseBoxSets = true;
      } else {
        includeTypes = ['Movie', 'Series'];
        collapseBoxSets = false;
      }
      excludeTypes = ['Playlist', 'Episode', 'Season'];
    }

    if (isFilterBrowse && includeItemTypes == null) {
      final currentExclude = excludeTypes ?? const <String>[];
      if (!currentExclude.contains('Episode')) {
        excludeTypes = [...currentExclude, 'Episode'];
      }
    }

    if (isAlbumArtistBrowse || isArtistBrowse) {
      includeTypes = null;
      excludeTypes = null;
      collapseBoxSets = null;
      recursive = true;
      sortBy = 'SortName';
    }

    // Everything the user rated loads as one page, since the plugin serves
    // ids and scores rather than a paged, sorted stream. With the endpoint
    // unreachable this stays null and the browse falls back to the normal
    // name sort instead of presenting an empty library.
    Map<String, dynamic>? myRatingResponse;
    if (_sortBy == LibrarySortBy.myRating &&
        !isAlbumArtistBrowse &&
        !isArtistBrowse) {
      myRatingResponse = startIndex == 0
          ? await _fetchAllByMyRating(
              includeItemTypes: includeTypes,
              excludeItemTypes: excludeTypes,
              filters: filters,
              fields: _browseFields,
            )
          : <String, dynamic>{
              'Items': const <dynamic>[],
              'TotalRecordCount': _items.length,
            };
    }

    final Map<String, dynamic> response;
    if (myRatingResponse != null) {
      response = myRatingResponse;
    } else if (isAlbumArtistBrowse) {
      response = await _client.itemsApi.getAlbumArtists(
        parentId: _effectiveParentId,
        userId: _client.userId,
        sortBy: sortBy,
        sortOrder: _sortDirection == SortDirection.ascending
            ? 'Ascending'
            : 'Descending',
        startIndex: startIndex,
        limit: pageSize,
        recursive: recursive,
        fields: 'PrimaryImageAspectRatio,SortName',
        isFavorite: _favoriteFilter ? true : null,
      );
    } else if (isArtistBrowse) {
      response = await _client.itemsApi.getArtists(
        parentId: _effectiveParentId,
        userId: _client.userId,
        sortBy: sortBy,
        sortOrder: _sortDirection == SortDirection.ascending
            ? 'Ascending'
            : 'Descending',
        startIndex: startIndex,
        limit: pageSize,
        recursive: recursive,
        fields: 'PrimaryImageAspectRatio,SortName',
        isFavorite: _favoriteFilter ? true : null,
      );
    } else {
      response = await _fetchItemsWithFallback(
        parentId: _effectiveParentId,
        genreIds: _genreIdFilter,
        studios: studioName != null ? [studioName!] : null,
        includeItemTypes: includeTypes,
        excludeItemTypes: excludeTypes,
        collapseBoxSetItems: collapseBoxSets,
        sortBy: sortBy,
        sortOrder: _sortDirection == SortDirection.ascending
            ? 'Ascending'
            : 'Descending',
        startIndex: startIndex,
        limit: pageSize,
        recursive: recursive,
        fields: _browseFields,
        filters: filters.isEmpty ? null : filters,
        seriesStatus: seriesStatus.isEmpty ? null : seriesStatus,
        isFavorite: _favoriteFilter ? true : null,
      );
    }

    stillCurrent();
    final rawItems = (response['Items'] as List?) ?? [];
    var mapped = rawItems
        .whereType<Map>()
        .map((raw) => raw.cast<String, dynamic>())
        .map((raw) {
          final id = raw['Id']?.toString();
          if (id == null || id.isEmpty) return null;
          return AggregatedItem(
            id: id,
            serverId: _client.baseUrl,
            rawData: raw,
          );
        })
        .whereType<AggregatedItem>()
        .toList();

    var filtered = await _filterLibraryItems(mapped);
    stillCurrent();

    if (isPlaylistBrowse) {
      final filteredOutInBatch = mapped.length - filtered.length;
      _filteredOutCount += filteredOutInBatch;
    }

    // A playlist is free to list the same item more than once, so only the
    // library browses drop repeats. A repeat means the server reshuffled
    // rather than the library holding fewer items, so the total stays as
    // reported and the dropped rows turn up on a later window.
    if (!isPlaylistBrowse) {
      filtered = filtered
          .where((item) => !_renderedItemIds.contains(item.id))
          .toList();
      _renderedItemIds.addAll(filtered.map((item) => item.id));
    }

    _fetchedCount = startIndex + rawItems.length;

    final totalFromServer = response['TotalRecordCount'] as int?;
    _totalCountKnown = totalFromServer != null;
    if (_totalCountKnown) {
      _totalCount = totalFromServer! - _filteredOutCount;
      _hasMoreFromPageSize = _items.length + filtered.length < _totalCount;
    } else {
      _hasMoreFromPageSize = rawItems.length == pageSize;
      final loadedCount = _items.length + filtered.length;
      _totalCount = loadedCount + (_hasMoreFromPageSize ? 1 : 0);
    }

    if (startIndex == 0) {
      if (myRatingResponse == null && !isAlbumArtistBrowse && !isArtistBrowse) {
        final pinned = await _arrivalsFirst(
          includeTypes: includeTypes,
          excludeTypes: excludeTypes,
          filters: filters,
        );
        stillCurrent();
        if (pinned.isNotEmpty) {
          final pinnedIds = {for (final item in pinned) item.id};
          filtered = [
            ...pinned,
            ...filtered.where((item) => !pinnedIds.contains(item.id)),
          ];
        }
      }
      _items = filtered;
    } else {
      _items = [..._items, ...filtered];
    }
  }

  /// Newest first means what arrived last, first. A title delivered to this
  /// house keeps its file's own date at the source, which is Jellyfin's Date
  /// Added (Daydream: 2010; Night of the Long Fog: 2022), so on a
  /// "Date Added, newest first" sort it sat years down the list (the owner,
  /// 2026-10-17: "It is buried in the library"). The titles that arrived in
  /// the last fortnight ([ArrivalMarks]) that this browse would show, with
  /// its own filters, go first, latest arrival first, and are not shown
  /// again on the page the server puts them on, now or later. Nothing
  /// changes for any other sort.
  Future<List<AggregatedItem>> _arrivalsFirst({
    List<String>? includeTypes,
    List<String>? excludeTypes,
    List<String>? filters,
  }) async {
    if (_sortBy != LibrarySortBy.dateAdded ||
        _sortDirection != SortDirection.descending ||
        isPlaylistBrowse) {
      return const [];
    }
    try {
      final marks = ArrivalMarks.instance;
      final arrivals = await marks.refresh(_client);
      if (arrivals.isEmpty) return const [];
      final response = await _getFilteredItems(
        ids: [for (final a in arrivals) a.itemId],
        parentId: _effectiveParentId,
        genreIds: _genreIdFilter,
        studios: studioName != null ? [studioName!] : null,
        recursive: true,
        includeItemTypes: includeTypes,
        excludeItemTypes: excludeTypes,
        filters: (filters?.isEmpty ?? true) ? null : filters,
        isFavorite: _favoriteFilter ? true : null,
        fields: _browseFields,
      );
      final mapped = [
        for (final raw in (response['Items'] as List?) ?? const [])
          if (raw is Map && (raw['Id']?.toString() ?? '').isNotEmpty)
            AggregatedItem(
              id: raw['Id'].toString(),
              serverId: _client.baseUrl,
              rawData: raw.cast<String, dynamic>(),
            ),
      ];
      final kept = (await _filterLibraryItems(mapped)).toList()
        ..sort((a, b) {
          final at = marks.arrivedAt(a.id);
          final bt = marks.arrivedAt(b.id);
          if (at == null || bt == null) return 0;
          return bt.compareTo(at);
        });
      _renderedItemIds.addAll(kept.map((item) => item.id));
      return kept;
    } catch (_) {
      // The list is still the server's own; only the pin is missing.
      return const [];
    }
  }

  /// Loads every item the user rated, ordered by their score, through the
  /// plugin's ratings endpoint plus id lookups. The id fetches keep the
  /// parent, type and filter constraints so the result stays scoped to the
  /// library being browsed. Null when the endpoint is unreachable, which the
  /// caller treats as the sort being unavailable.
  Future<Map<String, dynamic>?> _fetchAllByMyRating({
    required String fields,
    List<String>? includeItemTypes,
    List<String>? excludeItemTypes,
    List<String>? filters,
  }) async {
    final ratings = await fetchMyUserRatings(_client);
    if (ratings == null) return null;
    if (ratings.isEmpty) {
      return {'Items': const <dynamic>[], 'TotalRecordCount': 0};
    }

    final ascending = _sortDirection == SortDirection.ascending;
    final entries = ratings.entries.toList()
      ..sort((a, b) {
        final byRating = ascending
            ? a.value.compareTo(b.value)
            : b.value.compareTo(a.value);
        // Ties settle on the id so the order survives a reload.
        return byRating != 0 ? byRating : a.key.compareTo(b.key);
      });

    final byId = <String, Map<String, dynamic>>{};
    const chunkSize = 100;
    for (var i = 0; i < entries.length; i += chunkSize) {
      final chunk = [
        for (final entry in entries.skip(i).take(chunkSize)) entry.key,
      ];
      final response = await _getFilteredItems(
        ids: chunk,
        parentId: _effectiveParentId,
        genreIds: _genreIdFilter,
        studios: studioName != null ? [studioName!] : null,
        recursive: true,
        includeItemTypes: includeItemTypes,
        excludeItemTypes: excludeItemTypes,
        filters: (filters?.isEmpty ?? true) ? null : filters,
        isFavorite: _favoriteFilter ? true : null,
        fields: fields,
      );
      for (final raw in (response['Items'] as List?) ?? const []) {
        if (raw is! Map) continue;
        final id = raw['Id']?.toString();
        if (id != null && id.isNotEmpty) {
          byId[id] = raw.cast<String, dynamic>();
        }
      }
    }

    final ordered = [
      for (final entry in entries)
        if (byId.containsKey(entry.key)) byId[entry.key]!,
    ];
    return {'Items': ordered, 'TotalRecordCount': ordered.length};
  }

  Future<Map<String, dynamic>> _fetchItemsWithFallback({
    String? parentId,
    List<String>? genreIds,
    List<String>? studios,
    List<String>? includeItemTypes,
    List<String>? excludeItemTypes,
    bool? collapseBoxSetItems,
    required String sortBy,
    required String sortOrder,
    required int startIndex,
    required int limit,
    required bool recursive,
    required String fields,
    List<String>? filters,
    List<String>? seriesStatus,
    bool? isFavorite,
  }) async {
    try {
      return await _getFilteredItems(
        parentId: parentId,
        genreIds: genreIds,
        studios: studios,
        includeItemTypes: includeItemTypes,
        excludeItemTypes: excludeItemTypes,
        collapseBoxSetItems: collapseBoxSetItems,
        sortBy: sortBy,
        sortOrder: sortOrder,
        startIndex: startIndex,
        limit: limit,
        recursive: recursive,
        fields: fields,
        enableImageTypes: _imageTypes,
        imageTypeLimit: _imageTypeLimit,
        filters: filters,
        seriesStatus: seriesStatus,
        isFavorite: isFavorite,
      );
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode ?? 0;
      final isServerError = statusCode >= 500;
      if (!isServerError) {
        rethrow;
      }

      final fallbackSort = sortBy.toLowerCase().contains('isfolder')
          ? 'SortName'
          : sortBy;

      return _getFilteredItems(
        parentId: parentId,
        genreIds: genreIds,
        studios: studios,
        includeItemTypes: includeItemTypes,
        excludeItemTypes: excludeItemTypes,
        collapseBoxSetItems: collapseBoxSetItems,
        sortBy: fallbackSort,
        sortOrder: sortOrder,
        startIndex: startIndex,
        limit: limit,
        recursive: recursive,
        fields: fields,
        enableImageTypes: _imageTypes,
        imageTypeLimit: _imageTypeLimit,
        filters: filters,
        seriesStatus: seriesStatus,
        isFavorite: isFavorite,
        enableTotalRecordCount: false,
      );
    }
  }

  String? get _effectiveParentId {
    if (isFilterBrowse) return _libraryFilter;
    return libraryId.isEmpty ? null : libraryId;
  }

  Future<void> _loadLibraries() async {
    try {
      final response = await _client.userViewsApi.getUserViews();
      final items = (response['Items'] as List?) ?? [];
      _libraries = items.cast<Map<String, dynamic>>().where((lib) {
        final type = lib['CollectionType'] as String?;
        return type == 'movies' || type == 'tvshows' || type == null;
      }).toList();
      notifyListeners();
    } catch (_) {}
  }

  Future<void> setLibraryFilter(String? value) async {
    if (_libraryFilter == value) return;
    _libraryFilter = value;
    _collectionType = null;
    if (value != null) {
      try {
        final parentData = await _client.itemsApi
            .getItem(value, fields: _libraryMetaFields);
        _collectionType = (parentData['CollectionType'] as String?)
            ?.toLowerCase();
      } catch (_) {}
    }
    await load();
  }

  Future<void> setSortBy(LibrarySortBy value) async {
    if (_sortBy == value) return;
    _sortBy = value;
    await _prefs.set(UserPreferences.librarySortBy(_prefKey), value);
    await load();
  }

  Future<void> setSortDirection(SortDirection value) async {
    if (_sortDirection == value) return;
    _sortDirection = value;
    await _prefs.set(UserPreferences.librarySortDirection(_prefKey), value);
    await load();
  }

  Future<void> toggleSortDirection() => setSortDirection(
    _sortDirection == SortDirection.ascending
        ? SortDirection.descending
        : SortDirection.ascending,
  );

  Future<void> setPlayedFilter(PlayedStatusFilter value) async {
    if (_playedFilter == value) return;
    _playedFilter = value;
    await _prefs.set(UserPreferences.libraryPlayedFilter(_prefKey), value);
    await load();
  }

  Future<void> setLikedFilter(LikedStatusFilter value) async {
    if (_likedFilter == value) return;
    _likedFilter = value;
    await _prefs.set(UserPreferences.libraryLikedFilter(_prefKey), value);
    await load();
  }

  Future<void> setSeriesFilter(SeriesStatusFilter value) async {
    if (_seriesFilter == value) return;
    _seriesFilter = value;
    await _prefs.set(UserPreferences.librarySeriesFilter(_prefKey), value);
    await load();
  }

  Future<void> setFavoriteFilter(bool value) async {
    if (favoritesOnly || _favoriteFilter == value) return;
    _favoriteFilter = value;
    await _prefs.set(UserPreferences.libraryFavoriteFilter(_prefKey), value);
    await load();
  }

  void setLetterFilter(String value) {
    if (_letterFilter == value) return;
    _letterFilter = value;
    notifyListeners();
  }

  Set<T> _readEnumSet<T extends Enum>(
    Preference<List<String>> preference,
    List<T> values,
  ) {
    final stored = _prefs.get(preference).toSet();
    return values.where((v) => stored.contains(v.name)).toSet();
  }

  Future<void> _toggleEnumFilter<T extends Enum>(
    Set<T> current,
    T value,
    Preference<List<String>> preference,
  ) async {
    if (!current.remove(value)) current.add(value);
    await _prefs.set(preference, current.map((e) => e.name).toList());
    await load();
  }

  Future<void> _toggleValueFilter(
    Set<String> current,
    String value,
    Preference<List<String>> preference,
  ) async {
    if (!current.remove(value)) current.add(value);
    await _prefs.set(preference, current.toList());
    await load();
  }

  Future<void> toggleFeatureFilter(LibraryFeatureFilter value) =>
      _toggleEnumFilter(
        _featureFilters,
        value,
        UserPreferences.libraryFeatureFilters(_prefKey),
      );

  Future<void> toggleVideoQualityFilter(LibraryVideoQualityFilter value) =>
      _toggleEnumFilter(
        _videoQualityFilters,
        value,
        UserPreferences.libraryVideoQualityFilters(_prefKey),
      );

  Future<void> toggleVideoSourceFilter(LibraryVideoSourceFilter value) =>
      _toggleEnumFilter(
        _videoSourceFilters,
        value,
        UserPreferences.libraryVideoSourceFilters(_prefKey),
      );

  Future<void> toggleGenreFilter(String value) => _toggleValueFilter(
    _genreFilters,
    value,
    UserPreferences.libraryGenreFilters(_prefKey),
  );

  Future<void> toggleOfficialRatingFilter(String value) => _toggleValueFilter(
    _officialRatingFilters,
    value,
    UserPreferences.libraryOfficialRatingFilters(_prefKey),
  );

  Future<void> toggleTagFilter(String value) => _toggleValueFilter(
    _tagFilters,
    value,
    UserPreferences.libraryTagFilters(_prefKey),
  );

  Future<void> toggleYearFilter(String value) => _toggleValueFilter(
    _yearFilters,
    value,
    UserPreferences.libraryYearFilters(_prefKey),
  );

  Future<void> toggleAudioLanguageFilter(String value) => _toggleValueFilter(
    _audioLanguageFilters,
    value,
    UserPreferences.libraryAudioLanguageFilters(_prefKey),
  );

  Future<void> toggleSubtitleLanguageFilter(String value) => _toggleValueFilter(
    _subtitleLanguageFilters,
    value,
    UserPreferences.librarySubtitleLanguageFilters(_prefKey),
  );

  /// Clears every filter at once, which is the only way out of a combination
  /// that matches nothing.
  Future<void> clearFilters() async {
    _playedFilter = PlayedStatusFilter.all;
    _likedFilter = LikedStatusFilter.all;
    _seriesFilter = SeriesStatusFilter.all;
    if (!favoritesOnly) _favoriteFilter = false;
    _featureFilters.clear();
    _videoQualityFilters.clear();
    _videoSourceFilters.clear();
    _genreFilters.clear();
    _officialRatingFilters.clear();
    _tagFilters.clear();
    _yearFilters.clear();
    _audioLanguageFilters.clear();
    _subtitleLanguageFilters.clear();

    await Future.wait([
      _prefs.set(
        UserPreferences.libraryPlayedFilter(_prefKey),
        PlayedStatusFilter.all,
      ),
      _prefs.set(
        UserPreferences.libraryLikedFilter(_prefKey),
        LikedStatusFilter.all,
      ),
      _prefs.set(
        UserPreferences.librarySeriesFilter(_prefKey),
        SeriesStatusFilter.all,
      ),
      if (!favoritesOnly)
        _prefs.set(UserPreferences.libraryFavoriteFilter(_prefKey), false),
      _prefs.set(
        UserPreferences.libraryFeatureFilters(_prefKey),
        const <String>[],
      ),
      _prefs.set(
        UserPreferences.libraryVideoQualityFilters(_prefKey),
        const <String>[],
      ),
      _prefs.set(
        UserPreferences.libraryVideoSourceFilters(_prefKey),
        const <String>[],
      ),
      _prefs.set(
        UserPreferences.libraryGenreFilters(_prefKey),
        const <String>[],
      ),
      _prefs.set(
        UserPreferences.libraryOfficialRatingFilters(_prefKey),
        const <String>[],
      ),
      _prefs.set(UserPreferences.libraryTagFilters(_prefKey), const <String>[]),
      _prefs.set(
        UserPreferences.libraryYearFilters(_prefKey),
        const <String>[],
      ),
      _prefs.set(
        UserPreferences.libraryAudioLanguageFilters(_prefKey),
        const <String>[],
      ),
      _prefs.set(
        UserPreferences.librarySubtitleLanguageFilters(_prefKey),
        const <String>[],
      ),
    ]);
    await load();
  }

  bool get hasActiveFilters =>
      _playedFilter != PlayedStatusFilter.all ||
      _likedFilter != LikedStatusFilter.all ||
      _seriesFilter != SeriesStatusFilter.all ||
      (_favoriteFilter && !favoritesOnly) ||
      _featureFilters.isNotEmpty ||
      _videoQualityFilters.isNotEmpty ||
      _videoSourceFilters.isNotEmpty ||
      _genreFilters.isNotEmpty ||
      _officialRatingFilters.isNotEmpty ||
      _tagFilters.isNotEmpty ||
      _yearFilters.isNotEmpty ||
      _audioLanguageFilters.isNotEmpty ||
      _subtitleLanguageFilters.isNotEmpty;

  /// Reads the values the library holds once per browse, so opening the filter
  /// picker does not wait on the network every time.
  Future<void> ensureFacetValuesLoaded() async {
    if (_facetsRequested) return;
    _facetsRequested = true;
    try {
      final values = await _client.itemsApi.getQueryFilters(
        parentId: _effectiveParentId,
        includeItemTypes: includeItemTypes,
      );
      if (_disposed) return;
      _facetValues = values;
      notifyListeners();
    } catch (_) {
      // A server without the endpoint just leaves the facet sections hidden.
    }
  }

  /// Every items query this browse makes goes through here, so the filter
  /// arguments are stated once instead of at each call.
  Future<Map<String, dynamic>> _getFilteredItems({
    List<String>? ids,
    String? parentId,
    List<String>? genreIds,
    List<String>? studios,
    List<String>? includeItemTypes,
    List<String>? excludeItemTypes,
    bool? collapseBoxSetItems,
    String? sortBy,
    String? sortOrder,
    int? startIndex,
    int? limit,
    bool? recursive,
    String? fields,
    String? enableImageTypes,
    int? imageTypeLimit,
    List<String>? filters,
    List<String>? seriesStatus,
    bool? isFavorite,
    bool? enableTotalRecordCount,
  }) => _client.itemsApi.getItems(
    ids: ids,
    parentId: parentId,
    genreIds: genreIds,
    studios: studios,
    includeItemTypes: includeItemTypes,
    excludeItemTypes: excludeItemTypes,
    collapseBoxSetItems: collapseBoxSetItems,
    sortBy: sortBy,
    sortOrder: sortOrder,
    startIndex: startIndex,
    limit: limit,
    recursive: recursive,
    fields: fields,
    enableImageTypes: enableImageTypes,
    imageTypeLimit: imageTypeLimit,
    filters: filters,
    seriesStatus: seriesStatus,
    isFavorite: isFavorite,
    enableTotalRecordCount: enableTotalRecordCount,
    genres: _genreNamesFilter,
    officialRatings: _officialRatingsFilter,
    tags: _tagsFilter,
    years: _yearsFilter,
    videoTypes: _videoTypesFilter,
    audioLanguages: _audioLanguagesFilter,
    subtitleLanguages: _subtitleLanguagesFilter,
    hasSubtitles: _hasSubtitlesFilter,
    hasTrailer: _hasTrailerFilter,
    hasSpecialFeature: _hasSpecialFeatureFilter,
    hasThemeSong: _hasThemeSongFilter,
    hasThemeVideo: _hasThemeVideoFilter,
    isHd: _isHdFilter,
    is4K: _is4KFilter,
    is3D: _is3DFilter,
  );

  bool? _feature(LibraryFeatureFilter value) =>
      _featureFilters.contains(value) ? true : null;

  bool? get _hasSubtitlesFilter => _feature(LibraryFeatureFilter.subtitles);
  bool? get _hasTrailerFilter => _feature(LibraryFeatureFilter.trailer);
  bool? get _hasSpecialFeatureFilter => _feature(LibraryFeatureFilter.extras);
  bool? get _hasThemeSongFilter => _feature(LibraryFeatureFilter.themeSong);
  bool? get _hasThemeVideoFilter => _feature(LibraryFeatureFilter.themeVideo);

  /// One flag serves both standard and high definition, so asking for both is
  /// the same as asking for neither.
  bool? get _isHdFilter {
    final wantsHd = _videoQualityFilters.contains(LibraryVideoQualityFilter.hd);
    final wantsSd = _videoQualityFilters.contains(LibraryVideoQualityFilter.sd);
    if (wantsHd == wantsSd) return null;
    return wantsHd;
  }

  bool? get _is4KFilter =>
      _videoQualityFilters.contains(LibraryVideoQualityFilter.uhd)
      ? true
      : null;

  bool? get _is3DFilter =>
      _videoQualityFilters.contains(LibraryVideoQualityFilter.threeD)
      ? true
      : null;

  List<String>? get _videoTypesFilter => _videoSourceFilters.isEmpty
      ? null
      : _videoSourceFilters.map((e) => e.apiValue).toList();

  List<int>? get _yearsFilter => _yearFilters.isEmpty
      ? null
      : _yearFilters.map(int.tryParse).whereType<int>().toList();

  List<String>? get _officialRatingsFilter =>
      _officialRatingFilters.isEmpty ? null : _officialRatingFilters.toList();

  List<String>? get _tagsFilter =>
      _tagFilters.isEmpty ? null : _tagFilters.toList();

  List<String>? get _genreNamesFilter =>
      _genreFilters.isEmpty ? null : _genreFilters.toList();

  List<String>? get _audioLanguagesFilter =>
      _audioLanguageFilters.isEmpty ? null : _audioLanguageFilters.toList();

  List<String>? get _subtitleLanguagesFilter => _subtitleLanguageFilters.isEmpty
      ? null
      : _subtitleLanguageFilters.toList();

  Future<void> setImageType(ImageType value) async {
    if (_imageType == value) return;
    _imageType = value;
    await _prefs.set(UserPreferences.libraryImageType(_imagePrefKey), value);
    notifyListeners();
    _syncImageTypeToServer(value);
  }

  Future<void> _syncImageTypeFromServer() async {
    if (_imagePrefKey.isEmpty) return;
    try {
      final dp = await _client.displayPreferencesApi.getDisplayPreferences(
        _imagePrefKey,
        client: 'moonfin',
      );
      final serverType = dp.customPrefs['imageType'];
      if (serverType != null) {
        final match = ImageType.values.where(
          (t) => t.name.toLowerCase() == serverType.toLowerCase(),
        );
        if (match.isNotEmpty && match.first != _imageType) {
          _imageType = match.first;
          await _prefs.set(
            UserPreferences.libraryImageType(_imagePrefKey),
            _imageType,
          );
        }
      }
    } catch (_) {}
  }

  Future<void> _syncImageTypeToServer(ImageType value) async {
    if (_imagePrefKey.isEmpty) return;
    try {
      final dp = await _client.displayPreferencesApi.getDisplayPreferences(
        _imagePrefKey,
        client: 'moonfin',
      );
      final updated = DisplayPreferences(
        id: dp.id,
        sortBy: dp.sortBy,
        sortOrder: dp.sortOrder,
        viewType: dp.viewType,
        customPrefs: {...dp.customPrefs, 'imageType': value.name},
      );
      await _client.displayPreferencesApi.saveDisplayPreferences(
        _imagePrefKey,
        updated,
        client: 'moonfin',
      );
    } catch (_) {}
  }

  Future<void> setPosterSize(PosterSize value) async {
    if (_posterSize == value) return;
    _posterSize = value;
    if (isPlaylistBrowse) {
      await _prefs.set(UserPreferences.playlistPosterSize, value);
    } else {
      await _prefs.set(UserPreferences.libraryPosterSize, value);
    }
    notifyListeners();
  }

  /// THE THIRD WAY IN, and the one that was missed.
  ///
  /// _applyGenreRowSetting and [setGroupBy] both pair the direction to the
  /// grouping; this used to write whatever it was handed. The Display dialog
  /// behind the gear drew a Scroll Direction pair for every library, grouped
  /// or not, so on the shipped default a household opened a movie library,
  /// pressed the gear, pressed Vertical, and watched the genre rows become a
  /// category tab bar over a flat grid, one genre at a time. Measured on the
  /// 1324x744.5 canvas: two genre headers and three cards became no headers
  /// and one card. Nothing but a cold open or pressing Horizontal again got
  /// it back.
  ///
  /// The dialog no longer offers the pair while a library is grouped, which
  /// is the real fix, because a radio that springs back is still a control
  /// that does nothing. The pairing is repeated here all the same: the
  /// invariant belongs to the arrangement and not to one dialog, and this is
  /// the third caller to have to be told about it. It is deliberately a
  /// guard nothing can reach rather than a control anybody is offered.
  Future<void> setScrollDirection(LibraryScrollDirection value) async {
    if (_scrollDirection == value) return;
    _scrollDirection = value;
    _pairScrollDirectionWithGrouping();
    await _prefs.set(
      UserPreferences.libraryScrollDirection(_imagePrefKey),
      _scrollDirection,
    );
    notifyListeners();
  }

  Future<void> setGroupBy(LibraryGroupBy value) async {
    if (_groupBy == value) return;
    _groupBy = value;
    _selectedCategoryTab = null;
    await _prefs.set(
      UserPreferences.libraryGroupBy(_imagePrefKey),
      value,
    );
    // The glyph in the toolbar is the per-library override, so the pair it
    // stores has to be as whole as the one the setting derives. Picking a
    // grouping on a library stored as vertical used to leave it grouped and
    // vertical, which is the tab bar over a flat grid.
    final before = _scrollDirection;
    _pairScrollDirectionWithGrouping();
    if (_scrollDirection != before) {
      await _prefs.set(
        UserPreferences.libraryScrollDirection(_imagePrefKey),
        _scrollDirection,
      );
    }
    notifyListeners();
    if (isGrouping) unawaited(ensureAllItemsLoaded());
    if (_groupBy == LibraryGroupBy.genres) unawaited(ensureGenreIdsLoaded());
  }

  void setSelectedCategoryTab(String category) {
    if (_selectedCategoryTab == category) return;
    _selectedCategoryTab = category;
    notifyListeners();
  }

  bool get isMovieOrSeriesLibrary =>
      _collectionType == 'movies' ||
      _collectionType == 'tvshows' ||
      (includeItemTypes != null &&
          includeItemTypes!.any((t) => t == 'Movie' || t == 'Series'));

  /// Only movies and series carry the metadata the groupings read.
  bool get isGrouping =>
      _groupBy != LibraryGroupBy.none && isMovieOrSeriesLibrary;

  bool get isSongsBrowse =>
      includeItemTypes != null && includeItemTypes!.contains('Audio');

  /// Libraries that list folders beside their items, where the metadata the
  /// richer sorts read is mostly absent.
  bool get isFolderyLibrary => isHomeVideosLibrary || isMixedContentLibrary;

  /// Only video holds a picture quality or a disc source worth filtering on.
  bool get supportsVideoFilters =>
      !isMusicBrowse && !isBookLibrary && !isPlaylistBrowse;

  /// Emby's items query takes no 4K flag and its series status holds only
  /// continuing and ended, so those two options stay out of the picker rather
  /// than sitting there doing nothing.
  bool get supportsUhdFilter => _client.serverType == ServerType.jellyfin;

  bool get supportsUnreleasedSeriesFilter =>
      _client.serverType == ServerType.jellyfin;

  List<LibrarySortBy> get sortOptions => LibrarySortBy.optionsFor(
    isSongsBrowse: isSongsBrowse,
    isMusicBrowse: isMusicBrowse,
    isSeriesLibrary: isSeriesLibrary,
    isBookLibrary: isBookLibrary,
    isFolderyLibrary: isFolderyLibrary,
    isMovieOrSeriesLibrary: isMovieOrSeriesLibrary,
    supportsMyRating: supportsMyRatingSort,
  );

  Map<String, List<AggregatedItem>> get groupedCategories {
    if (!isGrouping) return const {};

    // Group what the search left, so it narrows the categories the same way it
    // narrows a plain grid.
    final source = items;

    // Neither the fetched list nor the search results are edited in place, so
    // identity is enough to tell a fresh list from the one the cache was built
    // against.
    final cached = _groupedCategoriesCache;
    if (cached != null &&
        _groupedCategoriesGroupBy == _groupBy &&
        identical(_groupedCategoriesSource, source)) {
      return cached;
    }

    final map = <String, List<AggregatedItem>>{};
    final sourceNames = <String, List<String>>{};
    for (final item in source) {
      switch (_groupBy) {
        case LibraryGroupBy.genres:
          // An item lands in every genre it carries, so the counts add up to
          // more than the library holds.
          final genres = item.genres;
          if (genres.isEmpty) {
            (map['Other'] ??= []).add(item);
          } else {
            // Folded, so the two spellings of one genre are one row. Both
            // spellings are remembered against the heading, because the
            // browse that heading opens has to ask for both of the server's
            // genre ids or it shows half the row.
            final seen = <String>{};
            for (final genre in genres) {
              final heading = canonicalGenreName(genre);
              if (heading.isEmpty) continue;
              final spellings = sourceNames.putIfAbsent(
                heading,
                () => <String>[],
              );
              final trimmed = genre.trim();
              if (!spellings.contains(trimmed)) spellings.add(trimmed);
              // One item carrying both "Sci-Fi" and "Science Fiction" is one
              // item in the folded row, not two.
              if (!seen.add(heading)) continue;
              (map[heading] ??= []).add(item);
            }
          }
        case LibraryGroupBy.parentalRatings:
          final rating = item.officialRating?.trim() ?? '';
          (map[rating.isEmpty ? 'Unrated' : rating] ??= []).add(item);
        case LibraryGroupBy.decade:
          final year = item.productionYear;
          final decade = year != null ? '${(year ~/ 10) * 10}s' : 'Unknown';
          (map[decade] ??= []).add(item);
        case LibraryGroupBy.studio:
          final studios = item.studios;
          if (studios.isEmpty) {
            (map['Unknown'] ??= []).add(item);
          } else {
            for (final studio in studios) {
              final name = studio['Name'] as String?;
              if (name != null && name.isNotEmpty) {
                (map[name] ??= []).add(item);
              }
            }
          }
        case LibraryGroupBy.none:
          break;
      }
    }

    final severities = _groupBy == LibraryGroupBy.parentalRatings
        ? {for (final key in map.keys) key: parentalRatingSeverity(key)}
        : const <String, int>{};

    final sortedKeys = map.keys.toList();
    sortedKeys.sort((a, b) {
      final aIsCatchAll = _catchAllCategories.contains(a);
      final bIsCatchAll = _catchAllCategories.contains(b);
      if (aIsCatchAll != bIsCatchAll) return aIsCatchAll ? 1 : -1;
      return switch (_groupBy) {
        // Newest decade first.
        LibraryGroupBy.decade => b.compareTo(a),
        LibraryGroupBy.parentalRatings when severities[a] != severities[b] =>
          severities[a]!.compareTo(severities[b]!),
        _ => a.compareTo(b),
      };
    });

    final sortedMap = <String, List<AggregatedItem>>{};
    for (final key in sortedKeys) {
      sortedMap[key] = map[key]!;
    }

    _groupedCategoriesCache = sortedMap;
    _genreSourceNames = sourceNames;
    _groupedCategoriesSource = source;
    _groupedCategoriesGroupBy = _groupBy;
    return sortedMap;
  }

  List<AggregatedItem> get currentCategoryItems {
    if (!isGrouping) return items;
    final categories = groupedCategories;
    if (categories.isEmpty) return items;
    // A filter can retire the selected category. Falling back to every item
    // would mix in the other categories, so fall back to the first instead.
    final selected = _selectedCategoryTab ?? categories.keys.first;
    return categories[selected] ?? categories.values.first;
  }

  bool get isSeriesLibrary =>
      _collectionType == 'tvshows' ||
      (includeItemTypes != null && includeItemTypes!.contains('Series'));

  bool get isMusicBrowse =>
      _collectionType == 'music' ||
      (includeItemTypes != null &&
          includeItemTypes!.any(
            (t) =>
                t == 'MusicAlbum' ||
                t == 'MusicArtist' ||
                t == 'AlbumArtist' ||
                t == 'Audio',
          ));

  bool get isPlaylistBrowse =>
      _collectionType == 'playlists' ||
      (includeItemTypes != null && includeItemTypes!.contains('Playlist'));

  bool get isBookLibrary =>
      _collectionType == 'books' ||
      (includeItemTypes != null && includeItemTypes!.contains('Book'));

  bool get isHomeVideosLibrary =>
      !isFilterBrowse &&
      includeItemTypes == null &&
      _collectionType == 'homevideos';

  bool get isMixedContentLibrary =>
      !isFilterBrowse &&
      includeItemTypes == null &&
      (_collectionType == null ||
          _collectionType!.isEmpty ||
          _collectionType == 'mixed');

  bool isNavigableFolder(AggregatedItem item) {
    final type = item.type;
    if (type == 'Series' ||
        type == 'BoxSet' ||
        type == 'Playlist' ||
        type == 'MusicArtist' ||
        type == 'MusicAlbum' ||
        type == 'AlbumArtist') {
      return false;
    }

    final isFolder = item.rawData['IsFolder'] as bool? ?? false;
    if (isFolder) return true;

    return switch (type) {
      'Folder' || 'CollectionFolder' || 'UserView' => true,
      _ => false,
    };
  }

  String get statusText {
    final parts = <String>[];
    if (_favoriteFilter) parts.add('Favorites');
    if (_playedFilter == PlayedStatusFilter.watched) {
      parts.add(isBookLibrary ? 'Read' : 'Watched');
    }
    if (_playedFilter == PlayedStatusFilter.unwatched) {
      parts.add(isBookLibrary ? 'Unread' : 'Unwatched');
    }
    if (_playedFilter == PlayedStatusFilter.inProgress) {
      parts.add('In Progress');
    }
    if (_likedFilter == LikedStatusFilter.liked) parts.add('Liked');
    if (_likedFilter == LikedStatusFilter.disliked) parts.add('Disliked');
    if (_seriesFilter == SeriesStatusFilter.continuing) parts.add('Continuing');
    if (_seriesFilter == SeriesStatusFilter.ended) parts.add('Ended');
    if (_seriesFilter == SeriesStatusFilter.unreleased) parts.add('Unreleased');
    for (final feature in _featureFilters) {
      parts.add(switch (feature) {
        LibraryFeatureFilter.subtitles => 'With Subtitles',
        LibraryFeatureFilter.trailer => 'With Trailer',
        LibraryFeatureFilter.extras => 'With Extras',
        LibraryFeatureFilter.themeSong => 'With Theme Song',
        LibraryFeatureFilter.themeVideo => 'With Theme Video',
      });
    }
    for (final quality in _videoQualityFilters) {
      parts.add(switch (quality) {
        LibraryVideoQualityFilter.sd => 'SD',
        LibraryVideoQualityFilter.hd => 'HD',
        LibraryVideoQualityFilter.uhd => '4K',
        LibraryVideoQualityFilter.threeD => '3D',
      });
    }
    for (final source in _videoSourceFilters) {
      parts.add(source.displayName);
    }
    parts.addAll(_genreFilters);
    parts.addAll(_officialRatingFilters);
    parts.addAll(_tagFilters);
    parts.addAll(_yearFilters);
    if (_letterFilter.isNotEmpty) parts.add('Starting with $_letterFilter');
    final filterDesc = parts.isEmpty ? 'All items' : parts.join(' ');
    return "Showing $filterDesc from '$_libraryName' sorted by ${_sortBy.displayName}";
  }

  String get counterText => '${_items.length} | $_totalCount';

  // Fetches keep landing after the screen is popped, and notifying then throws.
  // Dropping it here saves every async path from carrying its own guard.
  @override
  void notifyListeners() {
    if (_disposed) return;
    super.notifyListeners();
  }

  @override
  void dispose() {
    // Also stops an in-flight page walk from fetching what nobody will see.
    _disposed = true;
    _searchDebounceTimer?.cancel();
    _pageWalkGeneration++;
    _prefs.removeListener(_onPrefsChanged);
    super.dispose();
  }
}
