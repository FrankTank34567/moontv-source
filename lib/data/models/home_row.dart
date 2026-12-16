import 'aggregated_item.dart';

/// Stamped on a "Worth a Look" card's rawData by RowDataSource: the Unified
/// Search plugin's own account of the score it gave the programme
/// (TasteProfileEngine.ScoreProgram, e.g. "Starport Harbor (show): 12 up /
/// 0 down ..."). Home turns it into "Because you watch Starport Harbor"
/// (lib/ui/screens/home/home_reason.dart). Survives the row cache.
const String kOnNowPickReasonKey = 'MoonPickReason';

/// The "Because you watched" row's id (RowDataSource, 2026-10-24).
const String kBecauseYouWatchedRowId = 'becauseYouWatched';

/// Stamped on a "Because you watched" card's rawData by RowDataSource: the
/// server's own sentence for why it is there ("Because you watched Starport
/// Harbor"), shown as it is (home_reason.dart). Survives the row cache.
const String kBecauseYouWatchedReasonKey = 'MoonBecauseReason';

enum HomeRowType {
  /// The merged "Start Watching" row. Its items are ordinary [AggregatedItem]s
  /// stamped with a `StartWatchingKind`, so the row caches and reloads like any
  /// other; only its cards are its own.
  startWatching,

  /// Live sports on now or starting within the next few hours, at the top
  /// of Home (the owner, 2026-10-17). Not a section: it shows whenever a game is
  /// on or coming and is gone when none is. See
  /// lib/data/services/live_sports.dart.
  liveSports,
  resume,
  resumeAudio,
  nextUp,
  latestMedia,
  recentlyReleased,
  favorites,
  collections,
  genres,
  studios,
  libraryTiles,
  libraryTilesSmall,
  playlists,
  audioArtists,
  audioAlbums,
  audioPlaylists,
  liveTv,
  liveTvOnNow,
  activeRecordings,

  /// "New for you" (the owner, 2026-11-23): the box's recordings and what arrived
  /// or was added to the libraries, in one row, newest first. Each card is
  /// stamped with where it came from; see
  /// lib/ui/screens/home/new_for_you_row.dart.
  newForYou,
  mediaBar,
  pluginDynamic,
  liveTvFavorites,
}

class HomeRow {
  final String id;
  final String title;
  final List<AggregatedItem> items;
  final HomeRowType rowType;
  final bool isLoading;
  final int totalCount;
  final bool isAudio;

  const HomeRow({
    required this.id,
    required this.title,
    this.items = const [],
    required this.rowType,
    this.isLoading = false,
    this.totalCount = 0,
    this.isAudio = false,
  });

  HomeRow copyWith({
    String? id,
    String? title,
    List<AggregatedItem>? items,
    HomeRowType? rowType,
    bool? isLoading,
    int? totalCount,
    bool? isAudio,
  }) =>
      HomeRow(
        id: id ?? this.id,
        title: title ?? this.title,
        items: items ?? this.items,
        rowType: rowType ?? this.rowType,
        isLoading: isLoading ?? this.isLoading,
        totalCount: totalCount ?? this.totalCount,
        isAudio: isAudio ?? this.isAudio,
      );

  bool get isEmpty => items.isEmpty && !isLoading;
  bool get hasMore => items.length < totalCount;
}
