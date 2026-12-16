import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart' hide ImageType;

import '../../../data/models/aggregated_item.dart';
import '../../../auth/repositories/user_repository.dart';
import '../../../data/services/background_service.dart';
import '../../../data/services/log_service.dart';
import '../../../data/utils/genre_browse_utils.dart';
import '../../../data/utils/genre_canonical.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/platform_detection.dart';
import '../../navigation/destinations.dart';
import '../../navigation/panel_over_picture.dart';
import '../../theme/app_theme.dart' as app_theme;
import '../../widgets/focus/focusable_toolbar_button.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/fullscreen_backdrop_switcher.dart';
import '../../widgets/genre_grid_card.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/poster_size_settings_dialog.dart';
import '../../widgets/focus/context_menu_sheet.dart';
import '../../widgets/quick_return_wrapper.dart';
import '../../widgets/screen_header.dart';
import '../../widgets/top_menu_surface.dart';
import '../../../l10n/app_localizations.dart';

Color get _navyBackground => AppColorScheme.background;
const _horizontalPadding = 60.0;
const _kCompactBreakpoint = 600.0;
const _genresPageSize = 200;
const _initialArtworkBatch = 12;
const _backgroundArtworkConcurrency = 4;

/// Whether the server has artwork of its own for this Genre entity, as
/// opposed to the tile borrowing a poster from one of the genre's items.
bool _hasCustomArtwork(Map<String, dynamic> data) {
  final primaryTag = data['PrimaryImageTag'] as String?;
  final primaryAr = data['PrimaryImageAspectRatio'] as num?;
  final customThumb = (data['ImageTags'] as Map?)?['Thumb'] as String?;
  return (primaryTag != null && primaryAr != null && primaryAr < 1.0) ||
      (customThumb != null && customThumb.isNotEmpty);
}

bool _isCompact(BuildContext context) =>
    !PlatformDetection.isTV &&
    (PlatformDetection.useMobileUi ||
        MediaQuery.sizeOf(context).width < _kCompactBreakpoint);

class AllGenresScreen extends StatefulWidget {
  const AllGenresScreen({super.key});

  @override
  State<AllGenresScreen> createState() => _AllGenresScreenState();
}

class _AllGenresScreenState extends State<AllGenresScreen> {
  final _client = GetIt.instance<MediaServerClient>();
  final _backgroundService = GetIt.instance<BackgroundService>();
  final _prefs = GetIt.instance<UserPreferences>();
  final _scrollController = ScrollController();
  StreamSubscription<String?>? _backgroundSub;
  String? _backdropUrl;
  bool _disposed = false;

  ImageType get _imageType => _prefs.get(UserPreferences.allGenresImageType);

  PosterSize get _posterSize => _prefs.resolveLibraryPosterSize();

  List<GenreCardData> _genres = [];

  /// A tile's heading to every Genre entity id folded under it. The server
  /// keeps one entity per spelling, so the "Sci-Fi" tile stands for the
  /// "Sci-Fi" entity and the "Science Fiction" entity both.
  Map<String, List<String>> _genreEntityIds = const {};

  bool _isLoading = true;

  /// The genres could not be read (as opposed to: there are none).
  bool _loadFailed = false;

  void _onChanged() {
    if (mounted) setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _backgroundSub = _backgroundService.backgroundStream.listen((url) {
      if (mounted) setState(() => _backdropUrl = url);
    });
    _backdropUrl = _backgroundService.currentUrl;
    _prefs.addListener(_onChanged);
    _load();
  }

  @override
  void dispose() {
    _disposed = true;
    _backgroundSub?.cancel();
    _prefs.removeListener(_onChanged);
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final items = <dynamic>[];
      var startIndex = 0;
      int? total;

      while (true) {
        final response = await _client.itemsApi.getGenres(
          sortBy: 'SortName',
          sortOrder: 'Ascending',
          recursive: true,
          startIndex: startIndex,
          limit: _genresPageSize,
          fields: 'ItemCounts,PrimaryImageTag,ImageTags,BackdropImageTags,PrimaryImageAspectRatio',
          includeItemTypes: kBrowsableGenreItemTypes,
        );

        total ??= response['TotalRecordCount'] as int?;
        final pageItems = (response['Items'] as List?) ?? const [];
        if (pageItems.isEmpty) break;
        items.addAll(pageItems);

        startIndex += pageItems.length;
        if (pageItems.length < _genresPageSize) break;
        if (total != null && startIndex >= total) break;
      }

      final temp = items
          .map((g) {
            final data = g as Map<String, dynamic>;
            final itemCount = browsableGenreCount(
              data,
              normalizedItemTypes: kBrowsableGenreItemTypes,
            );
            return (
              data: data,
              itemCount: itemCount,
            );
          })
          .where((x) => x.itemCount > 0)
          .toList();

      // One tile per genre, not one per spelling. Two of the server's genres
      // that are the same word ("Sci-Fi", "Science Fiction") fold onto one
      // tile, and every id behind it is kept so the tile can open all of them.
      final groups = groupByCanonicalGenre(
        temp,
        (entry) => entry.data['Name'] as String? ?? '',
      );
      final entityIds = <String, List<String>>{};

      _genres = groups.map((group) {
        final entries = group.entities;
        entityIds[group.name] = <String>[
          for (final entry in entries)
            if ((entry.data['Id']?.toString() ?? '').isNotEmpty)
              entry.data['Id'].toString(),
        ];
        // The tile's picture comes from the first folded entity that has one
        // of its own, so folding can only ever add artwork, never take the
        // tile's existing picture away.
        final data = (entries.firstWhere(
          (entry) => _hasCustomArtwork(entry.data),
          orElse: () => entries.first,
        )).data;
        final foldedCount = entries.fold<int>(
          0,
          (sum, entry) => sum + entry.itemCount,
        );
        final primaryTag = data['PrimaryImageTag'] as String?;
        final imageTags = data['ImageTags'] as Map?;
        final backdropTags = data['BackdropImageTags'] as List?;

        final customThumb = imageTags?['Thumb'] as String?;
        final hasCustomArtwork = _hasCustomArtwork(data);

        String? imageUrl;
        String? backdropUrl;

        if (hasCustomArtwork) {
          if (customThumb != null && customThumb.isNotEmpty) {
            imageUrl = _client.imageApi.getThumbImageUrl(
              data['Id']?.toString() ?? '',
              tag: customThumb,
              maxWidth: _genreCardRequestMaxWidth(),
            );
          } else if (primaryTag != null) {
            imageUrl = _client.imageApi.getPrimaryImageUrl(
              data['Id']?.toString() ?? '',
              tag: primaryTag,
              maxWidth: _genreCardRequestMaxWidth(),
            );
          }

          if (backdropTags != null && backdropTags.isNotEmpty) {
            backdropUrl = _client.imageApi.getBackdropImageUrl(
              data['Id']?.toString() ?? '',
              tag: backdropTags.first.toString(),
              maxWidth: 960,
            );
          }
        }

        return GenreCardData(
          id: data['Id']?.toString() ?? '',
          name: group.name,
          itemCount: foldedCount,
          imageUrl: imageUrl,
          backdropUrl: backdropUrl,
          isGenreFallback: !hasCustomArtwork,
        );
      }).toList();
      _genreEntityIds = entityIds;
    } catch (e) {
      // A refused load is not "no genres here": the screen says the load
      // failed (Fable review 2026-11-29, R-L7), and the reason goes to the
      // log.
      _loadFailed = true;
      if (GetIt.instance.isRegistered<LogService>()) {
        GetIt.instance<LogService>().log(
          LogCategory.network,
          'Loading genres failed',
          level: LogLevel.warning,
          error: e,
        );
      }
    }

    _isLoading = false;
    if (!_disposed && mounted) setState(() {});

    _loadGenreArtwork();
  }

  Future<void> _loadGenreArtwork() async {
    final toLoad = _genres.take(_initialArtworkBatch).toList();
    await Future.wait(toLoad.map(_loadGenreItems));

    if (!_disposed && _genres.length > _initialArtworkBatch) {
      unawaited(
        _loadGenreArtworkAsync(_genres.skip(_initialArtworkBatch).toList()),
      );
    }
  }

  Future<void> _loadGenreArtworkAsync(List<GenreCardData> remaining) async {
    for (
      var i = 0;
      i < remaining.length && !_disposed;
      i += _backgroundArtworkConcurrency
    ) {
      final batch = remaining.skip(i).take(_backgroundArtworkConcurrency);
      await Future.wait(batch.map(_loadGenreItems));
    }
  }

  Future<void> _loadGenreItems(GenreCardData genre) async {
    if (_disposed) return;
    try {
      final response = await _client.itemsApi.getItems(
        genreIds: _entityIdsFor(genre),
        includeItemTypes: kBrowsableGenreItemTypes,
        excludeItemTypes: ['Episode'],
        sortBy: 'Random',
        sortOrder: 'Ascending',
        recursive: true,
        limit: 4,
        fields: 'PrimaryImageTag,ImageTags,BackdropImageTags,PrimaryImageAspectRatio',
        enableImageTypes: 'Primary,Backdrop,Thumb',
        imageTypeLimit: 1,
      );

      final items = (response['Items'] as List?) ?? [];
      final rawTotalCount = response['TotalRecordCount'];
      final totalCount = rawTotalCount is num
          ? rawTotalCount.toInt()
          : items.length;
      if (totalCount <= 0 || items.isEmpty) {
        if (_genres.remove(genre) && !_disposed && mounted) {
          setState(() {});
        }
        return;
      }

      genre.itemCount = totalCount;

      if (genre.isGenreFallback) {
        final maps = List<Map<String, dynamic>>.from(
          items.whereType<Map>().map((item) => item.cast<String, dynamic>()),
        );
        maps.shuffle();

        final (imageUrl, backdropUrl) = resolveGenreFallbackArtwork(
          items: maps,
          imageApi: _client.imageApi,
          maxWidth: _genreCardRequestMaxWidth(),
        );

        genre.imageUrl = imageUrl;
        genre.backdropUrl = backdropUrl;
      }

      if (!_disposed && mounted) setState(() {});
    } catch (_) {}
  }

  /// Every Genre entity id [genre]'s tile stands for, falling back to the
  /// tile's own id so a tile built before the fold still opens.
  List<String> _entityIdsFor(GenreCardData genre) =>
      _genreEntityIds[genre.name] ?? <String>[genre.id];

  int _genreCardRequestMaxWidth() {
    final requestScale = MediaQuery.devicePixelRatioOf(context).clamp(1.0, 2.0);
    final widthPx = (_cardWidth() * requestScale).round();
    if (widthPx < 160) return 160;
    if (widthPx > 720) return 720;
    return widthPx;
  }

  double _cardWidth() {
    final posterSize = _posterSize;
    final baseWidth = switch (_imageType) {
      ImageType.thumb => posterSize.landscapeHeight * (16 / 9),
      ImageType.banner => kBannerCardHeight * kBannerAspectRatio,
      ImageType.poster => posterSize.portraitHeight * (2 / 3),
    };
    return baseWidth * _desktopUiScaleFactor();
  }

  double _cardAspectRatio() {
    return switch (_imageType) {
      ImageType.thumb => 16 / 9,
      ImageType.banner => kBannerAspectRatio,
      ImageType.poster => 2 / 3,
    };
  }

  double _desktopUiScaleFactor() {
    return _prefs.get(UserPreferences.desktopUiScale).scaleFactor;
  }

  Future<void> _showSettingsDialog() async {
    final previousPosterSize = _posterSize;
    final previousImageType = _imageType;
    await showFocusRestoringDialog(
      context: context,
      builder: (_) => PosterSizeSettingsDialog(
        prefs: _prefs,
        imageTypePreference: UserPreferences.allGenresImageType,
        posterSizePreference: UserPreferences.libraryPosterSize,
      ),
    );

    if (!mounted) {
      return;
    }

    if (previousImageType != _imageType) {
      for (final genre in _genres) {
        genre.imageUrl = null;
      }
      await _loadGenreArtwork();
      // The artwork is a round trip per genre; Back during it disposes the
      // screen, and a setState after that throws.
      if (!mounted) return;
    }

    if (previousPosterSize != _posterSize || previousImageType != _imageType) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) => RequestInitialFocus(
    child: QuickReturnWrapper(
      scrollController: _scrollController,
      // THE MAIN MENU. the owner, 2026-09-25: every library screen gets the home
      // bar at the top in place of its exit control. On the television the
      // pill is drawn at rest by the [TopMenuBar] above the header row, where
      // the home glyph used to lead it; elsewhere it is the pull-down on a
      // dead-end Up, which this screen had no answer to before.
      child: TopMenuSurface(
        docked: TopMenuSurface.docksOnThisDevice,
        // Genres are collected out of libraries, so there is at least one.
        knownHasLibraries: true,
        child: _buildContent(context),
      ),
    ),
  );

  Widget _buildContent(BuildContext context) {
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScaleFactor();
    final hideBackdrops = _prefs.get(UserPreferences.hideBackdropsInLibraries);
    final hasBackdrop = !isMobile && !hideBackdrops && _backdropUrl != null;
    // A panel over a paused programme: the panel's one scrim is the ground
    // (panel_over_picture.dart).
    final panel = PanelOverPicture.isPanel(context);
    return Scaffold(
      backgroundColor: panel ? Colors.transparent : _navyBackground,
      body: Stack(
        children: [
          if (hasBackdrop && !panel)
            Positioned.fill(
              child: FullscreenBackdropSwitcher(
                imageUrl: _backdropUrl!,
                duration: BackgroundService.transitionDuration,
              ),
            ),
          // The floor (S): solid under Reduce Transparency, deeper under
          // Increase Contrast.
          if (!panel)
            Positioned.fill(
              child: ColoredBox(
                color: app_theme.AppTheme.modalBarrierColor(
                  scrim: _navyBackground.withAlpha(hasBackdrop ? 140 : 191),
                ),
              ),
            ),
          Column(
            children: [
              // On the television the app's one screen header (UI
              // consistency audit item 21): the home bar, then the title on
              // the header's gutter with this screen's one control at the
              // end of the same row.
              if (ScreenHeader.appliesHere)
                ScreenHeader(
                  title: AppLocalizations.of(context).allGenres,
                  trailing: [
                    FocusableToolbarButton(
                      icon: Icons.settings,
                      size: 42 * desktopScale,
                      iconSize: 24 * desktopScale,
                      tooltip: AppLocalizations.of(context).displaySettings,
                      onTap: _showSettingsDialog,
                    ),
                  ],
                )
              else ...[
                // The home bar first, at the very top, so its pill sits where
                // the home screen's does. It draws nothing off a docked surface.
                const TopMenuBar(),
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    isMobile ? 16.0 : _horizontalPadding,
                    isMobile ? MediaQuery.of(context).padding.top + 8 : 20.0,
                    isMobile ? 16.0 : _horizontalPadding,
                    8,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // No home glyph on the television: the home bar above is
                      // the way out (see the surface in the screen's build).
                      if (!PlatformDetection.isTV) ...[
                        FocusableToolbarButton(
                          icon: Icons.home,
                          size: 42 * desktopScale,
                          iconSize: 24 * desktopScale,
                          tooltip: AppLocalizations.of(context).home,
                          onTap: () => context.go(Destinations.home),
                        ),
                        SizedBox(width: 4 * desktopScale),
                      ],
                      FocusableToolbarButton(
                        icon: Icons.settings,
                        size: 42 * desktopScale,
                        iconSize: 24 * desktopScale,
                        tooltip: AppLocalizations.of(context).displaySettings,
                        onTap: _showSettingsDialog,
                      ),
                      SizedBox(width: 12 * desktopScale),
                      Text(
                        AppLocalizations.of(context).allGenres,
                        style: TextStyle(
                          fontSize: 26 * desktopScale,
                          fontWeight: FontWeight.w300,
                          color: AppColorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              Expanded(child: _buildBody()),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return Center(
        child: CircularProgressIndicator(color: AppColorScheme.accent),
      );
    }

    if (_genres.isEmpty) {
      return Center(
        child: Text(
          _loadFailed
              ? AppLocalizations.of(context).watchForSomethingWrong
              : AppLocalizations.of(context).noGenresFound,
          style: TextStyle(
            color: AppColorScheme.onSurface.withValues(alpha: 0.7),
            fontSize: AppTypography.fontSizeMd,
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = _isCompact(context);
        final desktopScale = _desktopUiScaleFactor();
        final hPad = isMobile ? 16.0 : _horizontalPadding * desktopScale;
        final spacing = 16.0 * desktopScale;
        final minColumns = _imageType == ImageType.banner
            ? (constraints.maxWidth < 600 ? 1 : 2)
            : (isMobile ? 1 : 2);
        final maxColumns = isMobile ? 4 : 8;
        final crossAxisCount =
            ((constraints.maxWidth - hPad * 2 + spacing) /
                    (_cardWidth() + spacing))
                .floor()
                .clamp(minColumns, maxColumns);

        return GridView.builder(
          controller: _scrollController,
          padding: EdgeInsets.fromLTRB(hPad, 20, hPad, 32),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: spacing,
            crossAxisSpacing: spacing,
            childAspectRatio: _cardAspectRatio(),
          ),
          itemCount: _genres.length,
          itemBuilder: (context, index) {
            final genre = _genres[index];
            return GenreGridCard(
              genre: genre,
              cardFocusExpansion: _prefs.get(
                UserPreferences.cardFocusExpansion,
              ),
              onTap: () => context.push(
                Destinations.genre(
                  genre.name,
                  genreId: _entityIdsFor(genre).join(','),
                ),
              ),
              onLongPress: () {
                final serverId = GetIt.instance<UserRepository>().currentUser?.serverId ?? '';
                final aggregatedItem = AggregatedItem(
                  id: genre.id,
                  serverId: serverId,
                  rawData: {
                    'Type': 'Genre',
                    'Name': genre.name,
                    'Id': genre.id,
                  },
                );
                showContextMenu(context, aggregatedItem, onChanged: () => setState(() {}));
              },
              onHover: isMobile
                  ? null
                  : (hovering) {
                      final backgroundUrl = genre.backdropUrl ?? genre.imageUrl;
                      if (hovering && backgroundUrl != null) {
                        _backgroundService.setBackgroundUrl(backgroundUrl);
                      }
                    },
            );
          },
        );
      },
    );
  }
}
