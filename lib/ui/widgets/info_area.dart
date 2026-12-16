import 'dart:math' as math;

import 'offline_aware_image.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../data/models/aggregated_item.dart';
import '../../data/repositories/mdblist_repository.dart';
import '../../data/services/media_server_client_factory.dart';
import '../../l10n/app_localizations.dart';
import '../../l10n/current_app_localizations.dart';
import '../../preference/user_preferences.dart';
import '../../util/overview_text.dart';
import '../../util/platform_detection.dart';
import '../screens/home/dense_home.dart';
import '../../util/system_motion.dart';
import 'rating_display.dart';
import 'simple_info_row.dart';

final _textShadows = [
  Shadow(blurRadius: 4, color: AppColors.black.withValues(alpha: 0.54)),
];
const _myMediaSummarySeparator = ' \u2022 ';
const _myMediaSummaryMaxParts = 3;

/// The count line under a library tile ("128 Movies"), kept per profile and
/// for [_myMediaSummaryFreshFor] only: one profile must not read another's
/// counts, a film added today must show without a relaunch, and a count the
/// server did not answer is never kept (Fable review 2026-11-29, M-L2).
final Map<String, ({String summary, DateTime at})> _myMediaSummaryCache = {};
const Duration _myMediaSummaryFreshFor = Duration(minutes: 10);
const int _myMediaSummaryKept = 64;

/// For tests: forget every kept count line.
@visibleForTesting
void debugClearMyMediaSummaryCache() {
  _myMediaSummaryCache.clear();
  _myMediaSummaryRequests.clear();
}
final Map<String, Future<String?>> _myMediaSummaryRequests = {};

class _MyMediaSummaryTypeQuery {
  final List<String>? itemTypes;
  final _MyMediaSummaryLabel label;

  const _MyMediaSummaryTypeQuery({
    required this.itemTypes,
    required this.label,
  });
}

enum _MyMediaSummaryLabel {
  movie,
  collection,
  series,
  season,
  episode,
  album,
  track,
  video,
  playlist,
  book,
  audiobook,
  folder,
  channel,
}

class InfoArea extends StatelessWidget {
  final AggregatedItem? item;
  final double headerLeftInset;

  /// Why [item] is on Home, in one plain line ("Because you follow the
  /// Riverside Red Wings"; lib/ui/screens/home/home_reason.dart), or null.
  ///
  /// It takes the first of the description's three lines, so the band keeps
  /// its height: the line is the description's own size, and the
  /// description gets the other two. With the description hidden there is
  /// no room for it in the band, and it is not drawn.
  final String? reason;

  /// The key of the reason line, for tests.
  static const reasonKey = ValueKey<String>('info-area-reason');

  const InfoArea({
    super.key,
    this.item,
    this.headerLeftInset = 0,
    this.reason,
  });

  /// The band the home screen reserves for this area, and the height it
  /// draws at.
  ///
  /// It was a fixed 212 (184 on a phone), set when the title, the metadata
  /// line, the ratings and three lines of overview were Material's sizes at
  /// the default text size. With the Apple TV text floor those lines are 16
  /// and the overview's third line already ran short; at a larger text size
  /// the band cut the overview off mid-line. The old figure, times the
  /// desktop UI scale, stays as a floor so nothing moves where it still
  /// holds, and with a [context] the band grows to [measuredHeight].
  /// The dense TV Home's band (lib/ui/screens/home/dense_home.dart): a
  /// smaller logo, the rating on the metadata line instead of a ratings row,
  /// and no 212-point floor.
  static bool get compact =>
      GetIt.instance.isRegistered<UserPreferences>() &&
      isDenseTvLayout(GetIt.instance<UserPreferences>());

  static double fixedHeight({
    required bool isMobile,
    double desktopScale = 1.0,
    BuildContext? context,
  }) {
    final floor = (isMobile ? 184.0 : 212.0) * desktopScale;
    if (context == null) return floor;
    final measured = measuredHeight(context, isMobile: isMobile);
    // The dense TV Home's band is exactly what it draws (dense_home.dart).
    if (compact) return measured;
    return measured > floor ? measured : floor;
  }

  /// What the area draws, top to bottom, at the live theme and text size:
  /// the logo or title line, the metadata line, the ratings row with the gap
  /// the overview keeps below it, and three lines of overview (none when the
  /// viewer hid the description). The ratings are reserved whether or not an
  /// item has any, because the band is one height for every item.
  ///
  /// Reads the text scaler, which already carries the desktop UI scale.
  static double measuredHeight(BuildContext context, {required bool isMobile}) {
    final prefs = GetIt.instance<UserPreferences>();
    final layout = _InfoAreaLayout.of(context, isMobile: isMobile, compact: compact);
    // Dense TV Home: the rating rides on the metadata line, so no ratings row.
    final ratings = compact
        ? 0.0
        : RatingsRow.heightFor(
            context,
            showLabels: prefs.get(UserPreferences.showRatingLabels),
            showBadges: prefs.get(UserPreferences.showRatingBadges),
          );
    final overview = prefs.get(UserPreferences.hideHomeMediaDescription)
        ? 0.0
        : layout.overviewTopSpacing(showRatings: !compact) +
              layout.overviewHeight(context);
    return layout.headerHeight +
        layout.titleToMetaSpacing +
        layout.infoRowHeight +
        layout.spacing +
        ratings +
        overview;
  }

  @override
  Widget build(BuildContext context) {
    final item = this.item;
    final isMobile = PlatformDetection.useMobileUi;
    final desktopScale = GetIt.instance<UserPreferences>()
        .get(UserPreferences.desktopUiScale)
        .scaleFactor;
    final fixedHeight = InfoArea.fixedHeight(
      isMobile: isMobile,
      desktopScale: desktopScale,
      context: context,
    );

    if (item == null) {
      return SizedBox(width: double.infinity, height: fixedHeight);
    }

    return SizedBox(
      width: double.infinity,
      height: fixedHeight,
      child: AnimatedSwitcher(
        // A cut under Reduce Motion.
        duration: systemReduceMotion(context)
            ? Duration.zero
            : const Duration(milliseconds: 300),
        layoutBuilder: (currentChild, previousChildren) => Stack(
          alignment: Alignment.topLeft,
          children: [...previousChildren, ?currentChild],
        ),
        child: _InfoAreaContent(
          key: ValueKey('${item.serverId}:${item.id}:${reason ?? ''}'),
          item: item,
          headerLeftInset: headerLeftInset,
          reason: reason,
        ),
      ),
    );
  }
}

class _InfoAreaContent extends StatefulWidget {
  final AggregatedItem item;
  final double headerLeftInset;
  final String? reason;

  const _InfoAreaContent({
    super.key,
    required this.item,
    this.headerLeftInset = 0,
    this.reason,
  });

  @override
  State<_InfoAreaContent> createState() => _InfoAreaContentState();
}

class _InfoAreaContentState extends State<_InfoAreaContent> {
  final _prefs = GetIt.instance<UserPreferences>();
  Map<String, double> _ratings = const {};
  String? _metadataSummary;
  String? _summaryLocaleName;

  @override
  void initState() {
    super.initState();
    _prefs.addListener(_onPrefsChanged);
    _loadRatings();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final localeName = currentAppLocalizations().localeName;
    if (_summaryLocaleName == localeName) return;
    _summaryLocaleName = localeName;
    _metadataSummary = null;
    _loadMyMediaSummary();
  }

  @override
  void dispose() {
    _prefs.removeListener(_onPrefsChanged);
    super.dispose();
  }

  void _onPrefsChanged() {
    if (mounted) setState(() {});
  }

  Future<void> _loadRatings() async {
    if (!_prefs.get(UserPreferences.enableAdditionalRatings)) return;

    // On by default since 2026-11-21: a fetch that cannot be made, or fails,
    // leaves the area as it is.
    Map<String, double>? result;
    try {
      final clientFactory = GetIt.instance<MediaServerClientFactory>();
      final resolveClient =
          clientFactory.getClientIfExists(widget.item.serverId) ??
          clientFactory.getActiveClient();
      result = await GetIt.instance<MdbListRepository>().getRatingsForItem(
        widget.item,
        resolveClient: resolveClient,
        episodeRatingsEnabled: _prefs.canFetchEpisodeRatings,
      );
    } catch (_) {
      return;
    }
    final found = result;
    if (mounted && found != null && found.isNotEmpty) {
      setState(() => _ratings = found);
    }
  }

  bool _isMyMediaLibraryItem(AggregatedItem item) {
    final collectionType = item.rawData['CollectionType'] as String?;
    return collectionType != null && collectionType.isNotEmpty;
  }

  String _summaryCacheKey(
    AggregatedItem item,
    String localeName,
    String? userId,
  ) => '$localeName:${item.serverId}:${userId ?? ''}:${item.id}';

  List<_MyMediaSummaryTypeQuery> _summaryTypeQueries(String? collectionType) {
    switch (collectionType?.toLowerCase()) {
      case 'movies':
        return const [
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Movie'],
            label: _MyMediaSummaryLabel.movie,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['BoxSet'],
            label: _MyMediaSummaryLabel.collection,
          ),
        ];
      case 'tvshows':
        return const [
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Series'],
            label: _MyMediaSummaryLabel.series,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Season'],
            label: _MyMediaSummaryLabel.season,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Episode'],
            label: _MyMediaSummaryLabel.episode,
          ),
        ];
      case 'music':
        return const [
          _MyMediaSummaryTypeQuery(
            itemTypes: ['MusicAlbum'],
            label: _MyMediaSummaryLabel.album,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Audio'],
            label: _MyMediaSummaryLabel.track,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Playlist'],
            label: _MyMediaSummaryLabel.playlist,
          ),
        ];
      case 'photos':
        return const [
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Folder', 'CollectionFolder', 'UserView'],
            label: _MyMediaSummaryLabel.folder,
          ),
        ];
      case 'homevideos':
        return const [
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Folder', 'CollectionFolder', 'UserView'],
            label: _MyMediaSummaryLabel.folder,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Video'],
            label: _MyMediaSummaryLabel.video,
          ),
        ];
      case 'boxsets':
        return const [
          _MyMediaSummaryTypeQuery(
            itemTypes: ['BoxSet'],
            label: _MyMediaSummaryLabel.collection,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Movie'],
            label: _MyMediaSummaryLabel.movie,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Series'],
            label: _MyMediaSummaryLabel.series,
          ),
        ];
      case 'playlists':
        return const [
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Playlist'],
            label: _MyMediaSummaryLabel.playlist,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Audio'],
            label: _MyMediaSummaryLabel.track,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Movie'],
            label: _MyMediaSummaryLabel.movie,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Episode'],
            label: _MyMediaSummaryLabel.episode,
          ),
        ];
      case 'books':
        return const [
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Book'],
            label: _MyMediaSummaryLabel.book,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['AudioBook'],
            label: _MyMediaSummaryLabel.audiobook,
          ),
        ];
      case 'livetv':
        return const [
          _MyMediaSummaryTypeQuery(
            itemTypes: ['LiveTvChannel'],
            label: _MyMediaSummaryLabel.channel,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Folder', 'CollectionFolder', 'UserView'],
            label: _MyMediaSummaryLabel.folder,
          ),
        ];
      case 'folders':
        return const [
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Folder', 'CollectionFolder', 'UserView'],
            label: _MyMediaSummaryLabel.folder,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Movie'],
            label: _MyMediaSummaryLabel.movie,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Series'],
            label: _MyMediaSummaryLabel.series,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Playlist'],
            label: _MyMediaSummaryLabel.playlist,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Audio'],
            label: _MyMediaSummaryLabel.track,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Book'],
            label: _MyMediaSummaryLabel.book,
          ),
        ];
      default:
        return const [
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Movie'],
            label: _MyMediaSummaryLabel.movie,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Series'],
            label: _MyMediaSummaryLabel.series,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['MusicAlbum'],
            label: _MyMediaSummaryLabel.album,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Audio'],
            label: _MyMediaSummaryLabel.track,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Playlist'],
            label: _MyMediaSummaryLabel.playlist,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Book'],
            label: _MyMediaSummaryLabel.book,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['BoxSet'],
            label: _MyMediaSummaryLabel.collection,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['Folder', 'CollectionFolder', 'UserView'],
            label: _MyMediaSummaryLabel.folder,
          ),
          _MyMediaSummaryTypeQuery(
            itemTypes: ['LiveTvChannel'],
            label: _MyMediaSummaryLabel.channel,
          ),
        ];
    }
  }

  Future<void> _loadMyMediaSummary() async {
    final summary = await _resolveMyMediaSummary(widget.item);
    if (!mounted || summary == null || summary.isEmpty) {
      return;
    }
    setState(() => _metadataSummary = summary);
  }

  Future<String?> _resolveMyMediaSummary(AggregatedItem item) async {
    if (!_isMyMediaLibraryItem(item)) return null;

    final l10n = currentAppLocalizations();
    final clientFactory = GetIt.instance<MediaServerClientFactory>();
    final client =
        clientFactory.getClientIfExists(item.serverId) ??
        clientFactory.getActiveClient();
    final cacheKey = _summaryCacheKey(item, l10n.localeName, client.userId);

    final kept = _myMediaSummaryCache[cacheKey];
    if (kept != null) {
      if (DateTime.now().difference(kept.at) < _myMediaSummaryFreshFor) {
        return kept.summary;
      }
      _myMediaSummaryCache.remove(cacheKey);
    }

    final inFlightRequest = _myMediaSummaryRequests[cacheKey];
    if (inFlightRequest != null) {
      return inFlightRequest;
    }

    final request = _buildMyMediaSummary(item, l10n, client)
        .then((built) {
          final summary = built.summary;
          if (built.complete && summary != null && summary.isNotEmpty) {
            if (_myMediaSummaryCache.length >= _myMediaSummaryKept) {
              _myMediaSummaryCache.remove(_myMediaSummaryCache.keys.first);
            }
            _myMediaSummaryCache[cacheKey] = (
              summary: summary,
              at: DateTime.now(),
            );
          }
          return summary;
        })
        .whenComplete(() {
          _myMediaSummaryRequests.remove(cacheKey);
        });
    _myMediaSummaryRequests[cacheKey] = request;
    return request;
  }

  /// The line, and whether every count behind it was answered. A line with
  /// an unanswered count is shown as far as it goes and asked again.
  Future<({String? summary, bool complete})> _buildMyMediaSummary(
    AggregatedItem item,
    AppLocalizations l10n,
    MediaServerClient client,
  ) async {
    final collectionType = item.rawData['CollectionType'] as String?;
    final queries = _summaryTypeQueries(collectionType);

    final parts = <String>[];
    var complete = true;
    for (final query in queries) {
      final count = await _countItems(
        client: client,
        parentId: item.id,
        itemTypes: query.itemTypes,
      );
      if (count == null) {
        complete = false;
        continue;
      }
      final part = _summaryPartForCount(
        l10n: l10n,
        count: count,
        label: query.label,
      );
      if (part != null && part.isNotEmpty) {
        parts.add(part);
        if (parts.length >= _myMediaSummaryMaxParts) {
          break;
        }
      }
    }

    if (parts.isEmpty) {
      return (summary: null, complete: complete);
    }
    return (
      summary: parts.join(_myMediaSummarySeparator),
      complete: complete,
    );
  }

  /// The count, or null when the server did not answer.
  Future<int?> _countItems({
    required MediaServerClient client,
    required String parentId,
    required List<String>? itemTypes,
  }) async {
    try {
      final response = await client.itemsApi.getItems(
        parentId: parentId,
        recursive: true,
        includeItemTypes: itemTypes,
        startIndex: 0,
        limit: 1,
        enableTotalRecordCount: true,
      );
      return (response['TotalRecordCount'] as num?)?.toInt() ?? 0;
    } catch (_) {
      return null;
    }
  }

  String? _summaryPartForCount({
    required AppLocalizations l10n,
    required int count,
    required _MyMediaSummaryLabel label,
  }) {
    if (count <= 0) return null;
    switch (label) {
      case _MyMediaSummaryLabel.movie:
        return '$count ${count == 1 ? l10n.movie : l10n.movies}';
      case _MyMediaSummaryLabel.collection:
        return '$count ${count == 1 ? l10n.collection : l10n.collections}';
      case _MyMediaSummaryLabel.series:
        return '$count ${l10n.series}';
      case _MyMediaSummaryLabel.season:
        return '$count ${count == 1 ? l10n.season : l10n.seasons}';
      case _MyMediaSummaryLabel.episode:
        return l10n.episodeCount(count);
      case _MyMediaSummaryLabel.album:
        return '$count ${count == 1 ? l10n.album : l10n.albums}';
      case _MyMediaSummaryLabel.track:
        return l10n.trackCount(count);
      case _MyMediaSummaryLabel.video:
        return '$count ${l10n.video}';
      case _MyMediaSummaryLabel.playlist:
        return '$count ${count == 1 ? l10n.playlist : l10n.playlists}';
      case _MyMediaSummaryLabel.book:
        return l10n.booksCount(count);
      case _MyMediaSummaryLabel.audiobook:
        return l10n.audiobookCountLabel(count);
      case _MyMediaSummaryLabel.folder:
        return '$count ${count == 1 ? l10n.folder : l10n.folders}';
      case _MyMediaSummaryLabel.channel:
        return '$count ${l10n.channels}';
    }
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final isMobile = PlatformDetection.useMobileUi;
    final reason = widget.reason;
    final hasReason = reason != null && reason.isNotEmpty;

    final compact = InfoArea.compact;
    final showRatings = !compact &&
        (_ratings.isNotEmpty ||
            item.communityRating != null ||
            item.criticRating != null);

    final title = item.type == 'Episode'
        ? [
            item.seriesName,
            item.name,
          ].where((s) => s != null && s.isNotEmpty).join(' - ')
        : item.displayTitle;

    final layout = _InfoAreaLayout.of(context, isMobile: isMobile, compact: compact);
    final overviewStyle = layout.overviewStyle;
    final titleStyle = layout.titleStyle;
    // At least the old fixed line, and never less than one whole run of the
    // row: its text and badges follow the theme, which is 16 on Apple TV, and
    // the viewer's text size. The same figure the band reserves.
    final infoRowHeight = math.max(
      isMobile ? 22.0 : 24.0,
      SimpleInfoRow.lineHeightFor(context),
    );
    final spacing = layout.spacing;
    final overviewTopSpacing = layout.overviewTopSpacing(
      showRatings: showRatings,
    );
    final titleToMetaSpacing = layout.titleToMetaSpacing;
    final logoHeight = layout.logoHeight;

    final clientFactory = GetIt.instance<MediaServerClientFactory>();
    final imageApi =
        clientFactory.getClientIfExists(item.serverId)?.imageApi ??
        clientFactory.getActiveClient().imageApi;

    final String? logoItemId;
    final String? logoTag;
    if (item.type == 'Episode') {
      logoItemId =
          item.rawData['ParentLogoItemId']?.toString() ?? item.seriesId;
      logoTag = item.rawData['ParentLogoImageTag'] as String?;
    } else {
      logoItemId = item.logoImageTag != null ? item.id : null;
      logoTag = item.logoImageTag;
    }
    final hasLogo = logoItemId != null && logoTag != null;

    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: [
          SizedBox(
            height: layout.headerHeight,
            child: Padding(
              padding: EdgeInsets.only(left: widget.headerLeftInset),
              child: hasLogo
                  ? Image(
                      image: offlineAwareImageProvider(
                        imageApi.getLogoImageUrl(
                          logoItemId,
                          maxWidth: isMobile ? 300 : 400,
                          tag: logoTag,
                        ),
                      ),
                      fit: BoxFit.contain,
                      height: logoHeight,
                      alignment: Alignment.centerLeft,
                      errorBuilder: (_, _, _) => Text(
                        title,
                        style: titleStyle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    )
                  : Text(
                      title,
                      style: titleStyle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
            ),
          ),
          SizedBox(height: titleToMetaSpacing),
          SizedBox(
            height: infoRowHeight,
            child: ClipRect(
              child: SimpleInfoRow(
                item: item,
                showRating: !showRatings,
                metadataSummary: _metadataSummary,
              ),
            ),
          ),
          SizedBox(height: spacing),
          if (showRatings)
            RatingsRow(
              ratings: _ratings,
              communityRating: item.communityRating,
              criticRating: item.criticRating,
              enableAdditionalRatings: _prefs.get(
                UserPreferences.enableAdditionalRatings,
              ),
              enabledRatings: _prefs.get(UserPreferences.enabledRatings),
              showLabels: _prefs.get(UserPreferences.showRatingLabels),
              showBadges: _prefs.get(UserPreferences.showRatingBadges),
            ),
          if (!_prefs.get(UserPreferences.hideHomeMediaDescription)) ...[
            SizedBox(height: overviewTopSpacing),
            Expanded(
              child: Align(
                alignment: Alignment.topLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (reason case final why? when why.isNotEmpty)
                      Text(
                        why,
                        key: InfoArea.reasonKey,
                        // The description's own size, so its line height
                        // and the band's three-line budget are unchanged.
                        style: overviewStyle?.copyWith(
                          color: AppColorScheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    Text(
                      cleanOverview(item.overview),
                      style: overviewStyle,
                      maxLines: hasReason ? 2 : 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// The sizes the info area draws at, shared by its build and by
/// [InfoArea.measuredHeight] so the band and what is drawn in it cannot
/// drift apart.
class _InfoAreaLayout {
  _InfoAreaLayout._({
    required this.isMobile,
    this.compact = false,
    required this.titleStyle,
    required this.overviewStyle,
    required this.headerHeight,
    required this.infoRowHeight,
  });

  factory _InfoAreaLayout.of(
    BuildContext context, {
    required bool isMobile,
    bool compact = false,
  }) {
    final theme = Theme.of(context);
    // The theme's own colours rather than a fixed white, so a light theme's
    // text and the theme's ink reach this area as they reach the rows.
    final overviewStyle =
        (isMobile ? theme.textTheme.bodySmall : theme.textTheme.bodyMedium)
            ?.copyWith(
              color: AppColorScheme.onSurface.withValues(alpha: 0.9),
              shadows: _textShadows,
            );
    final titleStyle =
        (isMobile ? theme.textTheme.titleLarge : theme.textTheme.headlineSmall)
            ?.copyWith(
              color: AppColorScheme.onSurface,
              fontWeight: FontWeight.bold,
              shadows: _textShadows,
            );
    final logoHeight = (isMobile || compact) ? 40.0 : 50.0;
    // The logo's slot, or the title's one line where there is no logo, at
    // the live text size: whichever is taller, so the title is never cut.
    final titleLine = _linesHeight(context, titleStyle, 1);
    return _InfoAreaLayout._(
      isMobile: isMobile,
      compact: compact,
      titleStyle: titleStyle,
      overviewStyle: overviewStyle,
      headerHeight: titleLine > logoHeight ? titleLine : logoHeight,
      // The metadata line, as the build draws it.
      infoRowHeight: math.max(
        isMobile ? 22.0 : 24.0,
        SimpleInfoRow.lineHeightFor(context),
      ),
    );
  }

  final bool isMobile;
  final bool compact;
  final TextStyle? titleStyle;
  final TextStyle? overviewStyle;

  /// The logo's or the title's slot.
  final double headerHeight;
  final double infoRowHeight;

  double get logoHeight => (isMobile || compact) ? 40.0 : 50.0;
  double get spacing => isMobile ? 6.0 : 8.0;
  double get titleToMetaSpacing => isMobile ? 4.0 : 6.0;

  double overviewTopSpacing({required bool showRatings}) =>
      showRatings ? (isMobile ? 12.0 : 14.0) : spacing;

  /// Three lines of overview.
  double overviewHeight(BuildContext context) =>
      _linesHeight(context, overviewStyle, 3);
}

/// The height [lines] lines of [style] take at the live text size.
double _linesHeight(BuildContext context, TextStyle? style, int lines) {
  final painter = TextPainter(
    text: TextSpan(text: List.filled(lines, 'Hg').join('\n'), style: style),
    textDirection: TextDirection.ltr,
    textScaler: MediaQuery.textScalerOf(context),
    maxLines: lines,
  )..layout();
  final height = painter.height;
  painter.dispose();
  return height;
}
