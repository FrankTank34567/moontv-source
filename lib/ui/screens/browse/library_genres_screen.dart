import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart' hide ImageType;

import '../../../data/models/aggregated_item.dart';
import '../../../auth/repositories/user_repository.dart';
import '../../../data/services/background_service.dart';
import '../../../data/utils/genre_browse_utils.dart';
import '../../../data/utils/genre_canonical.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/platform_detection.dart';
import '../../../util/viewer_failure_log.dart';
import '../../navigation/destinations.dart';
import '../../theme/app_theme.dart' as app_theme;
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/fullscreen_backdrop_switcher.dart';
import '../../widgets/genre_grid_card.dart';
import '../../widgets/focus/context_menu_sheet.dart';
import '../../widgets/focus/focusable_toolbar_button.dart';
import '../../widgets/screen_header.dart';
import '../../widgets/top_menu_surface.dart';
import '../../../l10n/app_localizations.dart';

Color get _navyBackground => AppColorScheme.background;
const _horizontalPadding = 60.0;
const _mobileHorizontalPadding = 16.0;
const _kCompactBreakpoint = 600.0;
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

class LibraryGenresScreen extends StatefulWidget {
  final String libraryId;

  const LibraryGenresScreen({super.key, required this.libraryId});

  @override
  State<LibraryGenresScreen> createState() => _LibraryGenresScreenState();
}

class _LibraryGenresScreenState extends State<LibraryGenresScreen> {
  final _client = GetIt.instance<MediaServerClient>();
  final _prefs = GetIt.instance<UserPreferences>();
  final _backgroundService = GetIt.instance<BackgroundService>();
  StreamSubscription<String?>? _backgroundSub;
  String? _backdropUrl;

  List<GenreCardData> _genres = [];

  /// A tile's heading to every Genre entity id folded under it.
  ///
  /// The server keeps one entity per spelling, so the "Sci-Fi" tile stands for
  /// the "Sci-Fi" entity and the "Science Fiction" entity both. Everything
  /// that asks the server about a tile has to ask about all of them, or the
  /// tile counts 166 and opens 148.
  Map<String, List<String>> _genreEntityIds = const {};

  bool _isLoading = true;

  /// The genres could not be read (as opposed to: there are none).
  bool _loadFailed = false;
  String _libraryName = '';
  String? _collectionType;

  bool _disposed = false;

  ImageType get _imageType =>
      _prefs.get(UserPreferences.libraryImageType(widget.libraryId));

  PosterSize get _posterSize => _prefs.resolveLibraryPosterSize();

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
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final parentData = await _client.itemsApi.getItem(widget.libraryId);
      _libraryName = parentData['Name'] as String? ?? '';
      _collectionType = (parentData['CollectionType'] as String?)
          ?.toLowerCase();

      final response = await _client.itemsApi.getGenres(
        parentId: widget.libraryId,
        userId: _client.userId,
        sortBy: 'SortName',
        sortOrder: 'Ascending',
        recursive: true,
        fields: 'ItemCounts,PrimaryImageTag,ImageTags,BackdropImageTags,PrimaryImageAspectRatio',
      );

      // Count what the tile will actually open, not what the genre touches.
      //
      // The server's ChildCount for a genre counts every item under it,
      // episodes included, while the tile opens a browse restricted to
      // [_includeType]. On the household's Shows library that gap is not
      // cosmetic: measured 2026-09-19, /Genres reports 34 genres there and 20
      // of them have SeriesCount 0 and a ChildCount in the hundreds, because
      // they only ever appear on episodes the recorder tagged. Counting
      // ChildCount put all 34 on screen and 20 of those tiles opened an empty
      // library. browsableGenreCount prefers the per-type counts, so those 20
      // now score 0 and drop out below.
      final browseTypes = normalizeBrowsableGenreItemTypes(
        _includeType != null ? [_includeType!] : null,
      );
      final items = (response['Items'] as List?) ?? [];
      final temp = items.map((g) {
        final data = g as Map<String, dynamic>;
        return (
          data: data,
          itemCount: browsableGenreCount(data, normalizedItemTypes: browseTypes),
        );
      }).where((genre) {
        if (_collectionType == 'music') return true;
        return genre.itemCount > 0;
      }).toList();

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
      // failed, and the reason goes to the log (Fable review 2026-11-29,
      // R-L7).
      _loadFailed = true;
      logViewerFailure('Loading a library\'s genres failed', e);
    }

    _isLoading = false;
    if (!_disposed && mounted) setState(() {});

    _loadArtwork();
  }

  Future<void> _loadArtwork() async {
    final includeType = _includeType;
    final toLoad = _genres.take(_initialArtworkBatch).toList();
    await Future.wait(
      toLoad.map((genre) => _loadGenreArtwork(genre, includeType)),
    );

    if (!_disposed && _genres.length > _initialArtworkBatch) {
      final remaining = _genres.skip(_initialArtworkBatch).toList();
      for (
        var i = 0;
        i < remaining.length && !_disposed;
        i += _backgroundArtworkConcurrency
      ) {
        final batch = remaining.skip(i).take(_backgroundArtworkConcurrency);
        await Future.wait(
          batch.map((genre) => _loadGenreArtwork(genre, includeType)),
        );
      }
    }
  }

  Future<void> _loadGenreArtwork(
    GenreCardData genre,
    String? includeType,
  ) async {
    if (_disposed) return;
    try {
      final response = await _client.itemsApi.getItems(
        parentId: widget.libraryId,
        genreIds: _entityIdsFor(genre),
        includeItemTypes: includeType != null
            ? [includeType]
            : ['Movie', 'Series'],
        excludeItemTypes: includeType == null ? ['Episode'] : null,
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
      final totalCount =
          rawTotalCount is num ? rawTotalCount.toInt() : items.length;
      if (totalCount <= 0 || items.isEmpty) {
        if (_genres.remove(genre) && !_disposed && mounted) {
          setState(() {});
        }
        return;
      }

      genre.itemCount = totalCount;

      if (_collectionType == 'music') {
        for (final raw in items) {
          final item = raw as Map<String, dynamic>;
          final imageTags = item['ImageTags'];
          final hasPrimaryTag =
              item['PrimaryImageTag'] != null ||
              (imageTags is Map && imageTags['Primary'] != null);
          if (hasPrimaryTag) {
            final primaryUrl = _client.imageApi.getPrimaryImageUrl(
              item['Id']?.toString() ?? '',
              maxWidth: _genreCardRequestMaxWidth(),
            );
            genre.imageUrl = primaryUrl;
            genre.backdropUrl ??= primaryUrl;
            if (!_disposed && mounted) setState(() {});
            return;
          }
        }

        if (items.isNotEmpty) {
          final first = items.first as Map<String, dynamic>;
          final primaryUrl = _client.imageApi.getPrimaryImageUrl(
            first['Id']?.toString() ?? '',
            maxWidth: _genreCardRequestMaxWidth(),
          );
          genre.imageUrl = primaryUrl;
          genre.backdropUrl ??= primaryUrl;
          if (!_disposed && mounted) setState(() {});
          return;
        }
      } else {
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
    final desktopScale = _desktopUiScaleFactor();
    if (_collectionType == 'music') {
      return _posterSize.portraitHeight.toDouble() * desktopScale;
    }

    final posterSize = _posterSize;
    final baseWidth = switch (_imageType) {
      ImageType.thumb => posterSize.landscapeHeight * (16 / 9),
      ImageType.banner => kBannerCardHeight * kBannerAspectRatio,
      ImageType.poster => posterSize.portraitHeight * (2 / 3),
    };
    return baseWidth * desktopScale;
  }

  double _cardAspectRatio() {
    if (_collectionType == 'music') {
      return 1.0;
    }

    return switch (_imageType) {
      ImageType.thumb => 16 / 9,
      ImageType.banner => kBannerAspectRatio,
      ImageType.poster => 2 / 3,
    };
  }

  String? get _includeType {
    switch (_collectionType) {
      case 'movies':
        return 'Movie';
      case 'tvshows':
        return 'Series';
      case 'music':
        return 'MusicAlbum';
      default:
        return null;
    }
  }

  double _desktopUiScaleFactor() {
    return _prefs.get(UserPreferences.desktopUiScale).scaleFactor;
  }

  @override
  Widget build(BuildContext context) => RequestInitialFocus(
    // THE MAIN MENU. the owner, 2026-09-25: every library screen gets the home bar
    // at the top in place of its exit control. On the television the pill is
    // drawn at rest by the [TopMenuBar] at the top of [_GenresHeader], where
    // the home glyph used to lead it; elsewhere it is the pull-down on a
    // dead-end Up, which this screen had no answer to before.
    child: TopMenuSurface(
      docked: TopMenuSurface.docksOnThisDevice,
      // A library's genres are inside that library, so the Libraries entry
      // belongs in the menu whatever a cold memo says.
      knownHasLibraries: true,
      child: _buildContent(context),
    ),
  );

  Widget _buildContent(BuildContext context) {
    final isMobile = _isCompact(context);
    final hideBackdrops = _prefs.get(UserPreferences.hideBackdropsInLibraries);
    final hasBackdrop = !isMobile && !hideBackdrops && _backdropUrl != null;
    return Scaffold(
      backgroundColor: _navyBackground,
      body: Stack(
        children: [
          if (hasBackdrop)
            Positioned.fill(
              child: FullscreenBackdropSwitcher(
                imageUrl: _backdropUrl!,
                duration: BackgroundService.transitionDuration,
              ),
            ),
          // The floor (S): solid under Reduce Transparency, deeper under
          // Increase Contrast.
          Positioned.fill(
            child: ColoredBox(
              color: app_theme.AppTheme.modalBarrierColor(
                scrim: _navyBackground.withAlpha(hasBackdrop ? 140 : 191),
              ),
            ),
          ),
          Column(
            children: [
              _GenresHeader(
                libraryName: _libraryName,
                isMusic: _collectionType == 'music',
                onBack: () => PlatformDetection.isWeb
                    ? context.popOrHome()
                    : context.pop(),
              ),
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
        final isMusic = _collectionType == 'music';
        final desktopScale = _desktopUiScaleFactor();
        final horizontalPadding = isMobile
            ? _mobileHorizontalPadding
            : _horizontalPadding * desktopScale;
        final spacing = 16.0 * desktopScale;
        final minColumns = _imageType == ImageType.banner
            ? (constraints.maxWidth < 600 ? 1 : 2)
            : (isMobile ? 1 : 2);
        final maxColumns = isMobile ? 4 : 8;
        final crossAxisCount =
            ((constraints.maxWidth - horizontalPadding * 2 + spacing) /
                    (_cardWidth() + spacing))
                .floor()
                .clamp(minColumns, maxColumns);

        return GridView.builder(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            20,
            horizontalPadding,
            32,
          ),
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
              centerTitle: isMusic,
              onTap: () {
                context.push(
                  Destinations.genre(
                    genre.name,
                    genreId: _entityIdsFor(genre).join(','),
                    parentId: widget.libraryId,
                    includeType: _includeType,
                  ),
                );
              },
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

class _GenresHeader extends StatelessWidget {
  final String libraryName;
  final bool isMusic;
  final VoidCallback onBack;

  const _GenresHeader({
    required this.libraryName,
    this.isMusic = false,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = _isCompact(context);
    final desktopScale = GetIt.instance<UserPreferences>()
        .get(UserPreferences.desktopUiScale)
        .scaleFactor;
    final topPadding = isMobile ? MediaQuery.of(context).padding.top : 8.0;
    final horizontalPadding = isMobile
        ? _mobileHorizontalPadding
        : _horizontalPadding * desktopScale;
    final title = isMusic
        ? AppLocalizations.of(context).genres
        : AppLocalizations.of(context).libraryGenresTitle(libraryName);
    // On the television the title is the app's one screen header (UI
    // consistency audit item 21), and this header row, which held nothing
    // else there, is not drawn.
    if (ScreenHeader.appliesHere) return ScreenHeader(title: title);
    final header = Padding(
      padding: EdgeInsets.fromLTRB(
        horizontalPadding,
        topPadding,
        horizontalPadding,
        8,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // The same header button as All Genres, the library and
          // favourites: lift and light on focus, the ring only when it is
          // wanted. These were Material IconButtons, which showed focus as a
          // grey Material highlight and nothing else.
          //
          // None on the television: the home bar above the header is the way
          // out, and the glyph that used to stand here was a second one.
          if (!PlatformDetection.isTV) ...[
            FocusableToolbarButton(
              icon: Icons.arrow_back,
              size: 42 * desktopScale,
              iconSize: 24 * desktopScale,
              tooltip: AppLocalizations.of(context).back,
              onTap: onBack,
            ),
            SizedBox(width: 12 * desktopScale),
          ],
          Text(
            title,
            style: TextStyle(
              fontSize: 26 * desktopScale,
              fontWeight: FontWeight.w300,
              color: AppColorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
    // The home bar first, at the very top, so its pill sits where the home
    // screen's does. It draws nothing off a docked surface.
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [const TopMenuBar(), header],
    );
  }
}
