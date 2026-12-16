import 'dart:async';
import 'dart:convert';

import 'package:animated_reorderable_list/animated_reorderable_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:server_core/server_core.dart';

import '../../../data/services/live_sports.dart' show kLiveSportsRowTitle;
import '../home/new_for_you_row.dart'
    show kNewForYouRowTitle, kNewForYouSettingsSubtitle;
import '../home/start_watching_row.dart';
import '../../../data/models/aggregated_item.dart';
import '../../../data/utils/playlist_utils.dart';
import '../../../data/services/discover_access.dart';
import '../../../data/services/plugin_sync_service.dart';
import '../../../preference/home_section_config.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../preference/seerr_preferences.dart';
import '../../../preference/seerr_row_config.dart';
import '../../../util/extensions.dart';
import '../../../util/focus/scroll_utils.dart';
import '../../../util/platform_detection.dart';
import '../../../util/system_motion.dart';
import '../../navigation/route_lifecycle_observer.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/poster_size_settings_dialog.dart';
import '../../widgets/playback/player_loading_overlay.dart';
import '../../widgets/settings/clean_settings_typography.dart';
import '../../widgets/settings/preference_tiles.dart';
import '../../../l10n/app_localizations.dart';
import 'settings_app_bar.dart';
import '../../../util/focus/named_focus_node.dart';
import '../../widgets/app_glass_button.dart';
import '../../../data/services/unified_search_presence.dart';

const double _kHomeSectionTileRadius = 16;
const EdgeInsets _kHomeSectionTileContentPadding = EdgeInsets.symmetric(
  horizontal: 16,
  vertical: 8,
);
const EdgeInsets _kHomeSectionTileOuterPadding = EdgeInsets.fromLTRB(
  12,
  4,
  12,
  4,
);

/// A row's resting look on the touch and pointer list. On a TV a row is drawn
/// by [settingsTileFocusFrame] instead, the same frame every other settings
/// row uses, so it lifts and lights on focus rather than turning into a
/// solid white slab with black text.
BoxDecoration _homeSectionTileDecoration(BuildContext context) {
  final colorScheme = Theme.of(context).colorScheme;
  return BoxDecoration(
    color: colorScheme.surfaceContainerLow.withValues(alpha: 0.82),
    borderRadius: AppRadius.circular(_kHomeSectionTileRadius),
    border: Border.fromBorderSide(
      ThemeRegistry.active.borders.cardBorder.copyWith(
        color: _restingEdgeColor(),
        width: 1.0,
      ),
    ),
  );
}

Color _restingEdgeColor() {
  final baseBorder = ThemeRegistry.active.borders.cardBorder.color;
  return baseBorder.a == 0
      ? AppColorScheme.onSurface.withValues(alpha: 0.16)
      : baseBorder.withValues(alpha: 0.55);
}

/// Row type on this page: the theme's own face ([settingsFontFamily]) and the
/// [AppTypography] ladder, which floors at 16 on Apple TV. The page used to
/// set NotoSans at 14, 12 and 10 by hand, under the floor and over the
/// 8-Bit Hero and Neon Pulse faces.
TextStyle _rowTitleStyle({Color? color}) => TextStyle(
  fontSize: AppTypography.fontSizeSm,
  fontWeight: FontWeight.w600,
  fontFamily: settingsFontFamily(),
  color: color,
);

TextStyle _rowSubtitleStyle() => TextStyle(
  fontSize: AppTypography.fontSizeXs,
  fontFamily: settingsFontFamily(),
  color: AppColorScheme.onSurface.withValues(alpha: 0.7),
);

/// The "Empty" tag on a row with nothing to show, in the theme's error colour.
Widget _emptyBadge(String label) {
  final error = AppColorScheme.statusError;
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
    decoration: BoxDecoration(
      color: error.withValues(alpha: 0.15),
      borderRadius: AppRadius.circular(4),
      border: Border.all(color: error.withValues(alpha: 0.5), width: 0.8),
    ),
    child: Text(
      label,
      style: TextStyle(
        fontSize: AppTypography.fontSize2xs,
        color: error,
        fontWeight: FontWeight.bold,
        fontFamily: settingsFontFamily(),
      ),
    ),
  );
}

/// Scrolls a focused row into view, in one frame under Reduce Motion.
void _scrollRowIntoView(BuildContext context) {
  Scrollable.ensureVisible(
    context,
    duration: systemReduceMotion(context)
        ? Duration.zero
        : const Duration(milliseconds: 120),
    curve: Curves.easeOut,
    alignment: 0.2,
    alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
  );
}

class HomeSectionsScreen extends StatefulWidget {
  final bool showGeneralOptions;

  const HomeSectionsScreen({super.key, this.showGeneralOptions = true});

  /// The preference a Home section is paired with, which Home also reads
  /// before it shows the row (home_view_model.dart, the visibility gates).
  /// Switching the section in this list writes it too, or the row was "on"
  /// here and never appeared (2026-10-17: Studios and both calendars had no
  /// pair, so turning them on in this list did nothing).
  @visibleForTesting
  static Preference<bool>? pairedPreferenceFor(HomeSectionType type) {
    return switch (type) {
      HomeSectionType.tmdbPopularMovies =>
        UserPreferences.tmdbPopularMoviesEnabled,
      HomeSectionType.tmdbTopRatedMovies =>
        UserPreferences.tmdbTopRatedMoviesEnabled,
      HomeSectionType.tmdbNowPlayingMovies =>
        UserPreferences.tmdbNowPlayingMoviesEnabled,
      HomeSectionType.tmdbUpcomingMovies =>
        UserPreferences.tmdbUpcomingMoviesEnabled,
      HomeSectionType.tmdbPopularTv => UserPreferences.tmdbPopularTvEnabled,
      HomeSectionType.tmdbTopRatedTv => UserPreferences.tmdbTopRatedTvEnabled,
      HomeSectionType.tmdbAiringTodayTv =>
        UserPreferences.tmdbAiringTodayTvEnabled,
      HomeSectionType.tmdbOnTheAirTv => UserPreferences.tmdbOnTheAirTvEnabled,
      HomeSectionType.tmdbTrendingMovieDaily =>
        UserPreferences.tmdbTrendingMovieDailyEnabled,
      HomeSectionType.tmdbTrendingMovieWeekly =>
        UserPreferences.tmdbTrendingMovieWeeklyEnabled,
      HomeSectionType.tmdbTrendingTvDaily =>
        UserPreferences.tmdbTrendingTvDailyEnabled,
      HomeSectionType.tmdbTrendingTvWeekly =>
        UserPreferences.tmdbTrendingTvWeeklyEnabled,
      HomeSectionType.tmdbTrendingAllWeekly =>
        UserPreferences.tmdbTrendingAllWeeklyEnabled,
      HomeSectionType.imdbTop250Movies =>
        UserPreferences.imdbTop250MoviesEnabled,
      HomeSectionType.imdbTop250TvShows =>
        UserPreferences.imdbTop250TvShowsEnabled,
      HomeSectionType.imdbMostPopularMovies =>
        UserPreferences.imdbMostPopularMoviesEnabled,
      HomeSectionType.imdbMostPopularTvShows =>
        UserPreferences.imdbMostPopularTvShowsEnabled,
      HomeSectionType.imdbLowestRatedMovies =>
        UserPreferences.imdbLowestRatedMoviesEnabled,
      HomeSectionType.imdbTopEnglishMovies =>
        UserPreferences.imdbTopEnglishMoviesEnabled,
      HomeSectionType.rewatch => UserPreferences.displayRewatchRow,
      HomeSectionType.sinceYouWatched1 =>
        UserPreferences.sinceYouWatched1Enabled,
      HomeSectionType.sinceYouWatched2 =>
        UserPreferences.sinceYouWatched2Enabled,
      HomeSectionType.sinceYouWatched3 =>
        UserPreferences.sinceYouWatched3Enabled,
      HomeSectionType.sinceYouWatched4 =>
        UserPreferences.sinceYouWatched4Enabled,
      HomeSectionType.sinceYouWatched5 =>
        UserPreferences.sinceYouWatched5Enabled,
      HomeSectionType.studios => UserPreferences.displayStudiosRows,
      HomeSectionType.radarrCalendar => UserPreferences.enableRadarrCalendar,
      HomeSectionType.sonarrCalendar => UserPreferences.enableSonarrCalendar,
      _ => null,
    };
  }

  /// Writes each section's paired preference ([pairedPreferenceFor]) to match
  /// whether the section is on.
  @visibleForTesting
  static void syncPairedPreferences(
    UserPreferences prefs,
    Iterable<HomeSectionConfig> sections,
  ) {
    for (final section in sections) {
      if (!section.isBuiltin) continue;
      final prefKey = pairedPreferenceFor(section.type);
      if (prefKey != null && prefs.get(prefKey) != section.enabled) {
        prefs.set(prefKey, section.enabled);
      }
    }
  }

  /// Sections this server cannot fill, kept out of the list rather than
  /// offered as a switch that does nothing (2026-10-17):
  ///  * Resume Books has no Home loader (upstream never had one); a book
  ///    library's own page carries its Continue Reading row.
  ///  * Movies and Shows Coming Soon come through Moonbase's Seerr link
  ///    (/Moonfin/Seerr/Radarr|Sonarr/Calendar, 503 while it is off), so they
  ///    need it the way the Discover rows do.
  ///  * Because you watched and Live sports are the household server's own
  ///    lists (`/UnifiedSearch/BecauseYouWatched`, the followed teams), so a
  ///    server without its plugin ([householdPlugin] false: a plain Jellyfin
  ///    said 404 at sign-in) has nothing to fill them with (2026-11-14, the
  ///    stock-server test).
  @visibleForTesting
  static bool unavailableOnThisServer(
    HomeSectionType type, {
    required bool seerrAvailable,
    bool householdPlugin = true,
  }) {
    if (type == HomeSectionType.resumeBook) return true;
    if (!householdPlugin &&
        (type == HomeSectionType.becauseYouWatched ||
            type == HomeSectionType.liveSports)) {
      return true;
    }
    if (type == HomeSectionType.radarrCalendar ||
        type == HomeSectionType.sonarrCalendar) {
      return !seerrAvailable;
    }
    return false;
  }

  /// Whether the five Discover rows are offered: only once
  /// `GET /UnifiedSearch/Discover` answered 200 for the profile signed in now
  /// (the owner, 2026-10-24: Discover for adults only).
  @visibleForTesting
  static bool offersDiscoverRows() =>
      DiscoverAccess.maybeInstance?.offered ?? false;

  /// Every Discover (Seerr) row, Browse included. Browse was missing, so it
  /// stayed in the list while Seerr was unavailable although Home hides it.
  @visibleForTesting
  static bool isSeerrSectionType(HomeSectionType type) =>
      type.seerrRowType != null;

  @override
  State<HomeSectionsScreen> createState() => _HomeSectionsScreenState();
}

class _HomeSectionsScreenState extends State<HomeSectionsScreen>
    with RouteAware {
  final _prefs = GetIt.instance<UserPreferences>();
  ModalRoute<dynamic>? _observedRoute;
  static const _rowsTypeDescription =
      'Classic keeps per-row image type and info overlay. Modern uses portrait-to-backdrop rows.';
  late List<HomeSectionConfig> _sections;
  HomeSectionConfig? _mediaBarConfig;
  final _focusNodes = <FocusNode>[];
  final Map<String, FocusNode> _focusNodesByStableId = {};
  bool _isLoading = true;
  bool _showOverlay = true;

  final Set<String> _emptySectionIds = {};

  static FavoriteTypeFilter _favoriteFilterForSection(HomeSectionType type) {
    return switch (type) {
      HomeSectionType.favoriteMovies => FavoriteTypeFilter.movie,
      HomeSectionType.favoriteSeries => FavoriteTypeFilter.series,
      HomeSectionType.favoriteEpisodes => FavoriteTypeFilter.episode,
      HomeSectionType.favoritePeople => FavoriteTypeFilter.person,
      HomeSectionType.favoriteArtists => FavoriteTypeFilter.musicArtist,
      HomeSectionType.favoriteMusicVideos => FavoriteTypeFilter.musicVideo,
      HomeSectionType.favoriteAlbums => FavoriteTypeFilter.musicAlbum,
      HomeSectionType.favoriteSongs => FavoriteTypeFilter.audio,
      _ => FavoriteTypeFilter.all,
    };
  }

  Future<void> _checkEmptyStates() async {
    if (!mounted) return;

    final client = GetIt.instance<MediaServerClient>();
    final userId = client.userId;

    final tasks = <Future<void>>[];

    final newEmptyIds = <String>{};
    void setEmpty(String stableId, bool isEmpty) {
      if (isEmpty) {
        newEmptyIds.add(stableId);
      } else {
        newEmptyIds.remove(stableId);
      }
    }

    for (final section in _sections) {
      final stableId = section.stableId;
      if (section.isBuiltin) {
        switch (section.type) {
          case HomeSectionType.resume:
            // Skip Continue Watching as it populates/removes as needed
            break;
          case HomeSectionType.resumeAudio:
            tasks.add(() async {
              try {
                final response = await client.itemsApi.getResumeItems(
                  mediaTypes: 'Audio',
                  limit: 1,
                );
                final items = response['Items'] as List? ?? [];
                setEmpty(stableId, items.isEmpty);
              } catch (_) {}
            }());
            break;
          case HomeSectionType.resumeBook:
            tasks.add(() async {
              try {
                final response = await client.itemsApi.getResumeItems(
                  includeItemTypes: const ['Book'],
                  limit: 1,
                );
                final items = response['Items'] as List? ?? [];
                setEmpty(stableId, items.isEmpty);
              } catch (_) {}
            }());
            break;
          case HomeSectionType.nextUp:
            // Skip Next Up as it's a core empty state fallback/always selectable
            break;
          case HomeSectionType.playlists:
            tasks.add(() async {
              try {
                final response = await client.itemsApi.getItems(
                  includeItemTypes: const ['Playlist'],
                  limit: 1,
                  recursive: true,
                );
                final total = response['TotalRecordCount'] as int? ?? 0;
                setEmpty(stableId, total == 0);
              } catch (_) {}
            }());
            break;
          case HomeSectionType.favoriteMovies:
          case HomeSectionType.favoriteSeries:
          case HomeSectionType.favoriteEpisodes:
          case HomeSectionType.favoritePeople:
          case HomeSectionType.favoriteArtists:
          case HomeSectionType.favoriteMusicVideos:
          case HomeSectionType.favoriteAlbums:
          case HomeSectionType.favoriteSongs:
            final filter = _favoriteFilterForSection(section.type);
            tasks.add(() async {
              try {
                final response = await client.itemsApi.getItems(
                  isFavorite: true,
                  includeItemTypes: filter.itemTypes,
                  limit: 1,
                  recursive: true,
                );
                final total = response['TotalRecordCount'] as int? ?? 0;
                setEmpty(stableId, total == 0);
              } catch (_) {}
            }());
            break;
          case HomeSectionType.collections:
            tasks.add(() async {
              try {
                final response = await client.itemsApi.getItems(
                  includeItemTypes: const ['BoxSet'],
                  limit: 1,
                  recursive: true,
                );
                final total = response['TotalRecordCount'] as int? ?? 0;
                setEmpty(stableId, total == 0);
              } catch (_) {}
            }());
            break;
          case HomeSectionType.genres:
            tasks.add(() async {
              try {
                final includeItemTypes = _prefs
                    .get(UserPreferences.genresRowItemFilter)
                    .includeItemTypes;
                final response = await client.itemsApi.getGenres(
                  userId: userId,
                  recursive: true,
                  limit: 1,
                  includeItemTypes: includeItemTypes,
                );
                final total = response['TotalRecordCount'] as int? ?? 0;
                setEmpty(stableId, total == 0);
              } catch (_) {}
            }());
            break;
          case HomeSectionType.studios:
            tasks.add(() async {
              try {
                final response = await client.itemsApi.getStudios(
                  userId: userId,
                  recursive: true,
                  limit: 1,
                );
                final total = response['TotalRecordCount'] as int? ?? 0;
                setEmpty(stableId, total == 0);
              } catch (_) {}
            }());
            break;
          case HomeSectionType.audioArtists:
            tasks.add(() async {
              try {
                final response = await client.itemsApi.getItems(
                  includeItemTypes: const ['MusicArtist'],
                  limit: 1,
                  recursive: true,
                );
                final total = response['TotalRecordCount'] as int? ?? 0;
                final items = response['Items'] as List? ?? [];
                setEmpty(stableId, total == 0 && items.isEmpty);
              } catch (_) {}
            }());
            break;
          case HomeSectionType.audioAlbums:
            tasks.add(() async {
              try {
                final response = await client.itemsApi.getItems(
                  includeItemTypes: const ['MusicAlbum'],
                  limit: 1,
                  recursive: true,
                );
                final total = response['TotalRecordCount'] as int? ?? 0;
                final items = response['Items'] as List? ?? [];
                setEmpty(stableId, total == 0 && items.isEmpty);
              } catch (_) {}
            }());
            break;
          case HomeSectionType.audioPlaylists:
            tasks.add(() async {
              try {
                final response = await client.itemsApi.getItems(
                  includeItemTypes: const ['Playlist'],
                  recursive: true,
                  fields: 'ChildCount,RecursiveItemCount',
                );
                final rawItems = response['Items'] as List? ?? [];
                final parsedItems = rawItems.map((item) {
                  final data = item as Map<String, dynamic>;
                  return AggregatedItem(
                    id: data['Id']?.toString() ?? '',
                    serverId: '',
                    rawData: data,
                  );
                }).toList();
                final filtered = await filterBrowsablePlaylists(
                  client,
                  parsedItems,
                  mediaType: 'Audio',
                );
                setEmpty(stableId, filtered.isEmpty);
              } catch (_) {}
            }());
            break;
          case HomeSectionType.activeRecordings:
            tasks.add(() async {
              try {
                final response = await client.liveTvApi.getRecordings(limit: 1);
                final items = response['Items'] as List? ?? [];
                setEmpty(stableId, items.isEmpty);
              } catch (_) {}
            }());
            break;
          case HomeSectionType.liveTv:
            tasks.add(() async {
              try {
                final response = await client.liveTvApi.getChannels(
                  userId: userId,
                  limit: 1,
                );
                final items = response['Items'] as List? ?? [];
                setEmpty(stableId, items.isEmpty);
              } catch (_) {}
            }());
            break;
          case HomeSectionType.libraryTilesSmall:
          case HomeSectionType.libraryButtons:
            tasks.add(() async {
              try {
                final response = await client.userViewsApi.getUserViews();
                final items = response['Items'] as List? ?? [];
                setEmpty(stableId, items.isEmpty);
              } catch (_) {}
            }());
            break;
          case HomeSectionType.latestMedia:
          case HomeSectionType.newForYou:
            // Skip Latest Media as it's a core empty state fallback/always selectable
            break;
          case HomeSectionType.recentlyReleased:
            // Skip Recently Released as it's a core empty state fallback/always selectable
            break;
          default:
            break;
        }
      } else if (section.isPluginDynamic) {
        if (section.pluginSource == HomeSectionPluginSource.collections) {
          final collectionId = section.pluginAdditionalData;
          if (collectionId != null && collectionId.isNotEmpty) {
            tasks.add(() async {
              try {
                final response = await client.itemsApi.getItems(
                  parentId: collectionId,
                  limit: 1,
                  recursive: true,
                );
                final total = response['TotalRecordCount'] as int? ?? 0;
                setEmpty(stableId, total == 0);
              } catch (_) {}
            }());
          }
        } else if (section.pluginSource == HomeSectionPluginSource.genres) {
          final genreId = section.pluginAdditionalData;
          if (genreId != null && genreId.isNotEmpty) {
            tasks.add(() async {
              try {
                final includeItemTypes = _prefs
                    .get(UserPreferences.genresRowItemFilter)
                    .includeItemTypes;
                final response = await client.itemsApi.getItems(
                  genreIds: [genreId],
                  limit: 1,
                  recursive: true,
                  includeItemTypes: includeItemTypes,
                  excludeItemTypes: const ['Episode'],
                );
                final total = response['TotalRecordCount'] as int? ?? 0;
                setEmpty(stableId, total == 0);
              } catch (_) {}
            }());
          }
        }
      }
    }

    await Future.wait(tasks);

    if (mounted) {
      setState(() {
        _emptySectionIds
          ..clear()
          ..addAll(newEmptyIds);
      });
    }
  }

  bool _isFavoriteSectionType(HomeSectionType type) {
    return switch (type) {
      HomeSectionType.favoriteMovies ||
      HomeSectionType.favoriteSeries ||
      HomeSectionType.favoriteEpisodes ||
      HomeSectionType.favoritePeople ||
      HomeSectionType.favoriteArtists ||
      HomeSectionType.favoriteMusicVideos ||
      HomeSectionType.favoriteAlbums ||
      HomeSectionType.favoriteSongs => true,
      _ => false,
    };
  }

  bool _isAudioSectionType(HomeSectionType type) {
    return type == HomeSectionType.audioArtists ||
        type == HomeSectionType.audioAlbums ||
        type == HomeSectionType.audioPlaylists;
  }

  bool _isSinceYouWatchedSectionType(HomeSectionType type) {
    return type == HomeSectionType.sinceYouWatched1 ||
        type == HomeSectionType.sinceYouWatched2 ||
        type == HomeSectionType.sinceYouWatched3 ||
        type == HomeSectionType.sinceYouWatched4 ||
        type == HomeSectionType.sinceYouWatched5;
  }

  int _getSinceYouWatchedIndex(HomeSectionType type) {
    switch (type) {
      case HomeSectionType.sinceYouWatched1:
        return 1;
      case HomeSectionType.sinceYouWatched2:
        return 2;
      case HomeSectionType.sinceYouWatched3:
        return 3;
      case HomeSectionType.sinceYouWatched4:
        return 4;
      case HomeSectionType.sinceYouWatched5:
        return 5;
      default:
        return 0;
    }
  }

  bool _isCollectionsSectionType(HomeSectionType type) {
    return type == HomeSectionType.collections;
  }

  bool _isGenresSectionType(HomeSectionType type) {
    return type == HomeSectionType.genres;
  }

  bool _isPlaylistsSectionType(HomeSectionType type) {
    return type == HomeSectionType.playlists;
  }

  bool _isSeerrSectionType(HomeSectionType type) =>
      HomeSectionsScreen.isSeerrSectionType(type);

  int _getSectionCategory(HomeSectionConfig section) {
    if (section.isPluginDynamic) {
      if (section.pluginSource == HomeSectionPluginSource.collections) {
        return 2;
      }
      if (section.pluginSource == HomeSectionPluginSource.genres) {
        return 4;
      }
      if (section.pluginSource == HomeSectionPluginSource.playlists) {
        return 5;
      }
      return 7;
    }
    // is builtin
    if (section.type == HomeSectionType.collections) {
      return 2;
    }
    if (_isFavoriteSectionType(section.type)) {
      return 3;
    }
    if (section.type == HomeSectionType.genres) {
      return 4;
    }
    if (section.type == HomeSectionType.studios) {
      return 4;
    }
    if (section.type == HomeSectionType.playlists) {
      return 5;
    }
    if (_isSeerrSectionType(section.type)) {
      return 6;
    }
    // general builtins (resume, nextUp, etc.)
    return 1;
  }

  void _addSection(HomeSectionConfig cfg) {
    final newCategory = _getSectionCategory(cfg);
    var insertIdx = -1;
    for (var i = 0; i < _sections.length; i++) {
      if (_getSectionCategory(_sections[i]) <= newCategory) {
        insertIdx = i;
      }
    }
    if (insertIdx >= 0) {
      _sections.insert(insertIdx + 1, cfg);
    } else {
      _sections.insert(0, cfg);
    }
  }

  bool _isAnyTmdbSectionEnabled() {
    return _prefs.get(UserPreferences.tmdbPopularMoviesEnabled) ||
        _prefs.get(UserPreferences.tmdbTopRatedMoviesEnabled) ||
        _prefs.get(UserPreferences.tmdbNowPlayingMoviesEnabled) ||
        _prefs.get(UserPreferences.tmdbUpcomingMoviesEnabled) ||
        _prefs.get(UserPreferences.tmdbPopularTvEnabled) ||
        _prefs.get(UserPreferences.tmdbTopRatedTvEnabled) ||
        _prefs.get(UserPreferences.tmdbAiringTodayTvEnabled) ||
        _prefs.get(UserPreferences.tmdbOnTheAirTvEnabled) ||
        _prefs.get(UserPreferences.tmdbTrendingMovieDailyEnabled) ||
        _prefs.get(UserPreferences.tmdbTrendingMovieWeeklyEnabled) ||
        _prefs.get(UserPreferences.tmdbTrendingTvDailyEnabled) ||
        _prefs.get(UserPreferences.tmdbTrendingTvWeeklyEnabled) ||
        _prefs.get(UserPreferences.tmdbTrendingAllWeeklyEnabled);
  }

  bool _isTmdbRowEnabled(HomeSectionType type) {
    final prefKey = switch (type) {
      HomeSectionType.tmdbPopularMovies =>
        UserPreferences.tmdbPopularMoviesEnabled,
      HomeSectionType.tmdbTopRatedMovies =>
        UserPreferences.tmdbTopRatedMoviesEnabled,
      HomeSectionType.tmdbNowPlayingMovies =>
        UserPreferences.tmdbNowPlayingMoviesEnabled,
      HomeSectionType.tmdbUpcomingMovies =>
        UserPreferences.tmdbUpcomingMoviesEnabled,
      HomeSectionType.tmdbPopularTv => UserPreferences.tmdbPopularTvEnabled,
      HomeSectionType.tmdbTopRatedTv => UserPreferences.tmdbTopRatedTvEnabled,
      HomeSectionType.tmdbAiringTodayTv =>
        UserPreferences.tmdbAiringTodayTvEnabled,
      HomeSectionType.tmdbOnTheAirTv => UserPreferences.tmdbOnTheAirTvEnabled,
      HomeSectionType.tmdbTrendingMovieDaily =>
        UserPreferences.tmdbTrendingMovieDailyEnabled,
      HomeSectionType.tmdbTrendingMovieWeekly =>
        UserPreferences.tmdbTrendingMovieWeeklyEnabled,
      HomeSectionType.tmdbTrendingTvDaily =>
        UserPreferences.tmdbTrendingTvDailyEnabled,
      HomeSectionType.tmdbTrendingTvWeekly =>
        UserPreferences.tmdbTrendingTvWeeklyEnabled,
      HomeSectionType.tmdbTrendingAllWeekly =>
        UserPreferences.tmdbTrendingAllWeeklyEnabled,
      _ => null,
    };
    if (prefKey == null) return false;
    return _prefs.get(prefKey);
  }

  void _disableSeerrHomeRow(HomeSectionType type) {
    final seerrType = type.seerrRowType;
    if (seerrType == null) return;
    final seerrPrefs = GetIt.instance<SeerrPreferences>();
    final configs = List<SeerrRowConfig>.from(seerrPrefs.homeRowsConfig);
    final idx = configs.indexWhere((c) => c.type == seerrType);
    if (idx >= 0) {
      configs[idx] = configs[idx].copyWith(enabled: false);
      seerrPrefs.setHomeRowsConfig(configs);
    } else {
      configs.add(
        SeerrRowConfig(type: seerrType, enabled: false, order: configs.length),
      );
      seerrPrefs.setHomeRowsConfig(configs);
    }
  }

  bool _isAnyImdbSectionEnabled() {
    return _prefs.get(UserPreferences.imdbTop250MoviesEnabled) ||
        _prefs.get(UserPreferences.imdbTop250TvShowsEnabled) ||
        _prefs.get(UserPreferences.imdbMostPopularMoviesEnabled) ||
        _prefs.get(UserPreferences.imdbMostPopularTvShowsEnabled) ||
        _prefs.get(UserPreferences.imdbLowestRatedMoviesEnabled) ||
        _prefs.get(UserPreferences.imdbTopEnglishMoviesEnabled);
  }

  bool _isImdbRowEnabled(HomeSectionType type) {
    final prefKey = switch (type) {
      HomeSectionType.imdbTop250Movies =>
        UserPreferences.imdbTop250MoviesEnabled,
      HomeSectionType.imdbTop250TvShows =>
        UserPreferences.imdbTop250TvShowsEnabled,
      HomeSectionType.imdbMostPopularMovies =>
        UserPreferences.imdbMostPopularMoviesEnabled,
      HomeSectionType.imdbMostPopularTvShows =>
        UserPreferences.imdbMostPopularTvShowsEnabled,
      HomeSectionType.imdbLowestRatedMovies =>
        UserPreferences.imdbLowestRatedMoviesEnabled,
      HomeSectionType.imdbTopEnglishMovies =>
        UserPreferences.imdbTopEnglishMoviesEnabled,
      _ => null,
    };
    return prefKey != null ? _prefs.get(prefKey) : false;
  }

  bool _isImdbSectionType(HomeSectionType type) {
    return type == HomeSectionType.imdbTop250Movies ||
        type == HomeSectionType.imdbTop250TvShows ||
        type == HomeSectionType.imdbMostPopularMovies ||
        type == HomeSectionType.imdbMostPopularTvShows ||
        type == HomeSectionType.imdbLowestRatedMovies ||
        type == HomeSectionType.imdbTopEnglishMovies;
  }

  bool _isTmdbSectionType(HomeSectionType type) {
    return type == HomeSectionType.tmdbPopularMovies ||
        type == HomeSectionType.tmdbTopRatedMovies ||
        type == HomeSectionType.tmdbNowPlayingMovies ||
        type == HomeSectionType.tmdbUpcomingMovies ||
        type == HomeSectionType.tmdbPopularTv ||
        type == HomeSectionType.tmdbTopRatedTv ||
        type == HomeSectionType.tmdbAiringTodayTv ||
        type == HomeSectionType.tmdbOnTheAirTv ||
        type == HomeSectionType.tmdbTrendingMovieDaily ||
        type == HomeSectionType.tmdbTrendingMovieWeekly ||
        type == HomeSectionType.tmdbTrendingTvDaily ||
        type == HomeSectionType.tmdbTrendingTvWeekly ||
        type == HomeSectionType.tmdbTrendingAllWeekly;
  }

  bool _isHiddenByRowVisibilityGates(HomeSectionConfig section) {
    final showFavoritesRows = _prefs.get(UserPreferences.displayFavoritesRows);
    final showCollectionsRows = _prefs.get(
      UserPreferences.displayCollectionsRows,
    );
    final showGenresRows = _prefs.get(UserPreferences.displayGenresRows);
    final showPlaylistsRows = _prefs.get(UserPreferences.displayPlaylistsRows);
    final showSeerrRows = GetIt.instance<PluginSyncService>().seerrAvailable;
    final showImdbRows = _isAnyImdbSectionEnabled();
    final showTmdbRows = _isAnyTmdbSectionEnabled();

    final hiddenByFavorites =
        !showFavoritesRows && _isFavoriteSectionType(section.type);
    final hiddenByCollections =
        !showCollectionsRows &&
        ((section.isBuiltin && _isCollectionsSectionType(section.type)) ||
            (section.isPluginDynamic &&
                section.pluginSource == HomeSectionPluginSource.collections));
    final hiddenByGenres =
        !showGenresRows &&
        ((section.isBuiltin && _isGenresSectionType(section.type)) ||
            (section.isPluginDynamic &&
                section.pluginSource == HomeSectionPluginSource.genres));
    final hiddenByPlaylists =
        !showPlaylistsRows &&
        ((section.isBuiltin && _isPlaylistsSectionType(section.type)) ||
            (section.isPluginDynamic &&
                section.pluginSource == HomeSectionPluginSource.playlists));
    // The five Discover lists (2026-10-24) are offered only once the server
    // answered 200 for this profile; Moonbase's other Seerr rows keep the
    // Seerr link's gate, which is off at every house.
    final hiddenBySeerr = _isSeerrSectionType(section.type) &&
        (DiscoverAccess.listForSection(section.type) != null
            ? !HomeSectionsScreen.offersDiscoverRows()
            : (!showSeerrRows ||
                !GetIt.instance<SeerrPreferences>().isSeerrHomeRowEnabled(
                  section.type,
                )));
    final hiddenByImdb =
        _isImdbSectionType(section.type) &&
        (!showImdbRows || !_isImdbRowEnabled(section.type));
    final hiddenByTmdb =
        _isTmdbSectionType(section.type) &&
        (!showTmdbRows || !_isTmdbRowEnabled(section.type));

    final showAudioRows = _prefs.get(UserPreferences.displayAudioRows);
    final hiddenByAudio = !showAudioRows && _isAudioSectionType(section.type);

    final showSinceYouWatched = _prefs.get(
      UserPreferences.displaySinceYouWatchedRows,
    );
    final sinceYouWatchedNum = _prefs
        .get(UserPreferences.sinceYouWatchedNumRows)
        .value;
    final showRewatch = _prefs.get(UserPreferences.displayRewatchRow);

    final hiddenBySinceYouWatched =
        _isSinceYouWatchedSectionType(section.type) &&
        (!showSinceYouWatched ||
            _getSinceYouWatchedIndex(section.type) > sinceYouWatchedNum);

    final hiddenByRewatch =
        section.type == HomeSectionType.rewatch && !showRewatch;

    final unavailable = section.isBuiltin &&
        HomeSectionsScreen.unavailableOnThisServer(
          section.type,
          seerrAvailable: showSeerrRows,
          householdPlugin: UnifiedSearchPresence.activeOffered,
        );

    return unavailable ||
        hiddenByFavorites ||
        hiddenByCollections ||
        hiddenByGenres ||
        hiddenByPlaylists ||
        hiddenBySeerr ||
        hiddenByImdb ||
        hiddenByTmdb ||
        hiddenByAudio ||
        hiddenBySinceYouWatched ||
        hiddenByRewatch;
  }

  List<int> _visibleSectionIndices() {
    final visible = <int>[];
    final mergeEnabled = _prefs.get(
      UserPreferences.mergeContinueWatchingNextUp,
    );
    final mergeCalendarsEnabled = _prefs.get(
      UserPreferences.mergeRadarrSonarrCalendars,
    );
    for (var i = 0; i < _sections.length; i++) {
      if (_isHiddenByRowVisibilityGates(_sections[i])) continue;
      if (mergeEnabled && _sections[i].type == HomeSectionType.nextUp) {
        continue;
      }
      if (mergeCalendarsEnabled &&
          _sections[i].type == HomeSectionType.sonarrCalendar) {
        continue;
      }
      visible.add(i);
    }
    return visible;
  }

  void _onDiscoverAccessChanged() {
    if (mounted) setState(() {});
  }

  @override
  void initState() {
    super.initState();
    final discover = DiscoverAccess.maybeInstance;
    discover?.addListener(_onDiscoverAccessChanged);
    if (discover != null) unawaited(discover.check());
    final all = _prefs.homeSectionsConfig;
    _mediaBarConfig = all
        .where((s) => s.type == HomeSectionType.mediaBar)
        .firstOrNull;
    _sections = all.where((s) => s.type != HomeSectionType.mediaBar).toList()
      ..sort((a, b) => a.order.compareTo(b.order));
    for (var i = 0; i < _sections.length; i++) {
      if (_isImdbSectionType(_sections[i].type)) {
        _sections[i] = _sections[i].copyWith(
          enabled: _isImdbRowEnabled(_sections[i].type),
        );
      }
    }
    final addedBuiltins = _ensureBuiltinSectionsPresent();
    _mergeDiscoveredPluginSections();

    final beforeIds = _sections.map((s) => s.stableId).toList();
    _sortSectionsEnabledAboveDisabled();
    var orderChanged = false;
    for (var i = 0; i < beforeIds.length; i++) {
      if (beforeIds[i] != _sections[i].stableId) {
        orderChanged = true;
        break;
      }
    }

    // _enforceMergeAdjacency reorders _focusNodes in lockstep with _sections,
    // so the nodes must exist before it runs.
    _rebuildFocusNodes();
    _enforceMergeAdjacency();
    if (addedBuiltins || orderChanged) {
      _persistSections(pushSync: false);
    }
    _refreshPluginSections();
    // Empty-state check is driven entirely by _refreshPluginSections;
    // no separate call here avoids a double-spinner flash on open.
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route == null || route == _observedRoute) return;
    if (_observedRoute != null) {
      routeLifecycleObserver.unsubscribe(this);
    }
    _observedRoute = route;
    routeLifecycleObserver.subscribe(this, route);
  }

  @override
  void didPopNext() {
    super.didPopNext();
    // The External Lists sub-screen can toggle IMDb rows while this screen is
    // still on the stack. Those toggles are authoritative in the preference, so
    // pull them back into our snapshot before the user can save a stale value
    // over them.
    if (!mounted) return;
    var changed = false;
    for (var i = 0; i < _sections.length; i++) {
      if (!_isImdbSectionType(_sections[i].type)) continue;
      final enabled = _isImdbRowEnabled(_sections[i].type);
      if (_sections[i].enabled != enabled) {
        _sections[i] = _sections[i].copyWith(enabled: enabled);
        changed = true;
      }
    }
    if (changed) setState(() {});
  }

  bool _ensureBuiltinSectionsPresent() {
    final existingTypes = _sections
        .where((s) => s.isBuiltin)
        .map((s) => s.type)
        .toSet();
    var nextOrder = _sections.length;
    var changed = false;

    for (final type in HomeSectionType.values) {
      if (type == HomeSectionType.none || type == HomeSectionType.mediaBar) {
        continue;
      }
      if (existingTypes.contains(type)) continue;

      _addSection(
        HomeSectionConfig(
          type: type,
          enabled: _isImdbSectionType(type) ? _isImdbRowEnabled(type) : false,
          order: nextOrder++,
        ),
      );
      changed = true;
    }

    return changed;
  }

  /// Probes for newly discovered plugin sections in the background and
  /// re-merges the result into the visible list.
  Future<void> _refreshPluginSections() async {
    setState(() {
      _isLoading = true;
      _showOverlay = true;
    });
    try {
      final collectionsFuture = _fetchCollectionsForHomeSections();
      final genresFuture = _fetchGenresForHomeSections();
      final playlistsFuture = _fetchPlaylistsForHomeSections();
      final discoveredCollections = await collectionsFuture;
      final discoveredGenres = await genresFuture;
      final discoveredPlaylists = await playlistsFuture;
      if (!mounted) return;
      var changed = false;
      setState(() {
        final mergedPluginSections = _mergeDiscoveredPluginSections();
        final mergedCollectionSections = _mergeCollectionSections(
          discoveredCollections,
        );
        final mergedGenreSections = _mergeGenreSections(discoveredGenres);
        final mergedPlaylistSections = _mergePlaylistSections(
          discoveredPlaylists,
        );

        final beforeIds = _sections.map((s) => s.stableId).toList();
        _sortSectionsEnabledAboveDisabled();
        var sortChanged = false;
        for (var i = 0; i < beforeIds.length; i++) {
          if (beforeIds[i] != _sections[i].stableId) {
            sortChanged = true;
            break;
          }
        }

        changed =
            mergedPluginSections ||
            mergedCollectionSections ||
            mergedGenreSections ||
            mergedPlaylistSections ||
            sortChanged;
        _rebuildFocusNodes();
      });
      if (changed) {
        _persistSections(pushSync: false);
      }
      await _checkEmptyStates();
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        if (PlatformDetection.isTV) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            if (FocusManager.instance.primaryFocus?.hasPrimaryFocus ?? false) {
              return;
            }
            final first = _visibleSectionIndices().firstOrNull;
            if (first != null) _focusSectionAndEnsureVisible(first);
          });
        }
      }
    }
  }

  bool _mergeDiscoveredPluginSections() {
    return false;
  }

  Future<List<_DiscoveredCollectionRow>>
  _fetchCollectionsForHomeSections() async {
    final showCollectionsRows = _prefs.get(
      UserPreferences.displayCollectionsRows,
    );
    if (!showCollectionsRows) return const <_DiscoveredCollectionRow>[];

    try {
      final client = GetIt.instance<MediaServerClient>();
      const pageSize = 250;
      var startIndex = 0;
      int? total;
      final all = <_DiscoveredCollectionRow>[];

      while (true) {
        final response = await client.itemsApi.getItems(
          includeItemTypes: const ['BoxSet'],
          sortBy: 'SortName',
          sortOrder: 'Ascending',
          recursive: true,
          startIndex: startIndex,
          limit: pageSize,
        );

        total ??= response['TotalRecordCount'] as int?;
        final items = (response['Items'] as List?) ?? const [];
        if (items.isEmpty) break;

        all.addAll(
          items
              .whereType<Map<String, dynamic>>()
              .where(
                (item) =>
                    (item['Id']?.toString() ?? '').isNotEmpty &&
                    (item['Name']?.toString() ?? '').isNotEmpty,
              )
              .map(
                (item) => _DiscoveredCollectionRow(
                  id: item['Id'].toString(),
                  name: item['Name'].toString(),
                ),
              ),
        );

        startIndex += items.length;
        if (items.length < pageSize) break;
        if (total != null && startIndex >= total) break;
      }

      return all;
    } catch (_) {
      return const <_DiscoveredCollectionRow>[];
    }
  }

  bool _mergeCollectionSections(List<_DiscoveredCollectionRow> discovered) {
    final client = GetIt.instance<MediaServerClient>();
    final serverId = client.baseUrl;
    var changed = false;

    final existing = <String, HomeSectionConfig>{
      for (final cfg in _sections.where(
        (c) =>
            c.isPluginDynamic &&
            c.pluginSource == HomeSectionPluginSource.collections &&
            c.serverId == serverId,
      ))
        cfg.stableId: cfg,
    };

    final freshIds = <String>{};
    var nextOrder = _sections.length;
    for (final collection in discovered) {
      final cfg = HomeSectionConfig.pluginDynamic(
        serverId: serverId,
        pluginSection: 'collection',
        pluginAdditionalData: collection.id,
        pluginDisplayText: collection.name,
        pluginSource: HomeSectionPluginSource.collections,
        enabled:
            existing['pluginDynamic:collections:$serverId:collection:${collection.id}']
                ?.enabled ??
            false,
        order: nextOrder++,
      );
      freshIds.add(cfg.stableId);
      final idx = _sections.indexWhere((s) => s.stableId == cfg.stableId);
      if (idx >= 0) {
        final updated = _sections[idx].copyWith(
          pluginDisplayText: cfg.pluginDisplayText,
        );
        if (_sections[idx].pluginDisplayText != updated.pluginDisplayText) {
          _sections[idx] = updated;
          changed = true;
        }
      } else {
        _addSection(cfg);
        changed = true;
      }
    }

    final before = _sections.length;
    _sections.removeWhere(
      (s) =>
          s.isPluginDynamic &&
          s.pluginSource == HomeSectionPluginSource.collections &&
          s.serverId == serverId &&
          !freshIds.contains(s.stableId),
    );
    if (_sections.length != before) changed = true;

    return changed;
  }

  Future<List<_DiscoveredGenreRow>> _fetchGenresForHomeSections() async {
    final showGenresRows = _prefs.get(UserPreferences.displayGenresRows);
    if (!showGenresRows) return const <_DiscoveredGenreRow>[];

    try {
      final client = GetIt.instance<MediaServerClient>();
      final includeItemTypes = _prefs
          .get(UserPreferences.genresRowItemFilter)
          .includeItemTypes;
      const pageSize = 250;
      var startIndex = 0;
      int? total;
      final all = <_DiscoveredGenreRow>[];

      while (true) {
        final response = await client.itemsApi.getGenres(
          sortBy: 'SortName',
          sortOrder: 'Ascending',
          recursive: true,
          startIndex: startIndex,
          limit: pageSize,
          fields: 'ItemCounts',
          includeItemTypes: includeItemTypes,
        );
        total ??= response['TotalRecordCount'] as int?;
        final items = (response['Items'] as List?) ?? const [];
        if (items.isEmpty) break;

        all.addAll(
          items
              .whereType<Map<String, dynamic>>()
              .where(
                (item) =>
                    (item['Id']?.toString() ?? '').isNotEmpty &&
                    (item['Name']?.toString() ?? '').isNotEmpty,
              )
              .map(
                (item) => _DiscoveredGenreRow(
                  id: item['Id'].toString(),
                  name: item['Name'].toString(),
                ),
              ),
        );

        startIndex += items.length;
        if (items.length < pageSize) break;
        if (total != null && startIndex >= total) break;
      }

      return all;
    } catch (_) {
      return const <_DiscoveredGenreRow>[];
    }
  }

  Future<List<_DiscoveredPlaylistRow>> _fetchPlaylistsForHomeSections() async {
    final showPlaylistsRows = _prefs.get(UserPreferences.displayPlaylistsRows);
    if (!showPlaylistsRows) return const <_DiscoveredPlaylistRow>[];

    try {
      final client = GetIt.instance<MediaServerClient>();
      const pageSize = 250;
      var startIndex = 0;
      int? total;
      final all = <_DiscoveredPlaylistRow>[];

      while (true) {
        final response = await client.itemsApi.getItems(
          includeItemTypes: const ['Playlist'],
          sortBy: 'SortName',
          sortOrder: 'Ascending',
          recursive: true,
          startIndex: startIndex,
          limit: pageSize,
        );

        total ??= response['TotalRecordCount'] as int?;
        final items = (response['Items'] as List?) ?? const [];
        if (items.isEmpty) break;

        all.addAll(
          items
              .whereType<Map<String, dynamic>>()
              .where(
                (item) =>
                    (item['Id']?.toString() ?? '').isNotEmpty &&
                    (item['Name']?.toString() ?? '').isNotEmpty,
              )
              .map(
                (item) => _DiscoveredPlaylistRow(
                  id: item['Id'].toString(),
                  name: item['Name'].toString(),
                ),
              ),
        );

        startIndex += items.length;
        if (items.length < pageSize) break;
        if (total != null && startIndex >= total) break;
      }

      return all;
    } catch (_) {
      return const <_DiscoveredPlaylistRow>[];
    }
  }

  bool _mergePlaylistSections(List<_DiscoveredPlaylistRow> discovered) {
    final client = GetIt.instance<MediaServerClient>();
    final serverId = client.baseUrl;
    var changed = false;

    final existing = <String, HomeSectionConfig>{
      for (final cfg in _sections.where(
        (c) =>
            c.isPluginDynamic &&
            c.pluginSource == HomeSectionPluginSource.playlists &&
            c.serverId == serverId,
      ))
        cfg.stableId: cfg,
    };

    final freshIds = <String>{};
    var nextOrder = _sections.length;
    for (final playlist in discovered) {
      final cfg = HomeSectionConfig.pluginDynamic(
        serverId: serverId,
        pluginSection: 'playlist',
        pluginAdditionalData: playlist.id,
        pluginDisplayText: playlist.name,
        pluginSource: HomeSectionPluginSource.playlists,
        enabled:
            existing['pluginDynamic:playlists:$serverId:playlist:${playlist.id}']
                ?.enabled ??
            false,
        order: nextOrder++,
      );
      freshIds.add(cfg.stableId);
      final idx = _sections.indexWhere((s) => s.stableId == cfg.stableId);
      if (idx >= 0) {
        final updated = _sections[idx].copyWith(
          pluginDisplayText: cfg.pluginDisplayText,
        );
        if (_sections[idx].pluginDisplayText != updated.pluginDisplayText) {
          _sections[idx] = updated;
          changed = true;
        }
      } else {
        _addSection(cfg);
        changed = true;
      }
    }

    final before = _sections.length;
    _sections.removeWhere(
      (s) =>
          s.isPluginDynamic &&
          s.pluginSource == HomeSectionPluginSource.playlists &&
          s.serverId == serverId &&
          !freshIds.contains(s.stableId),
    );
    if (_sections.length != before) changed = true;

    return changed;
  }

  bool _mergeGenreSections(List<_DiscoveredGenreRow> discovered) {
    final client = GetIt.instance<MediaServerClient>();
    final serverId = client.baseUrl;
    var changed = false;

    final existing = <String, HomeSectionConfig>{
      for (final cfg in _sections.where(
        (c) =>
            c.isPluginDynamic &&
            c.pluginSource == HomeSectionPluginSource.genres &&
            c.serverId == serverId,
      ))
        cfg.stableId: cfg,
    };

    final freshIds = <String>{};
    var nextOrder = _sections.length;
    for (final genre in discovered) {
      final cfg = HomeSectionConfig.pluginDynamic(
        serverId: serverId,
        pluginSection: 'genre',
        pluginAdditionalData: genre.id,
        pluginDisplayText: genre.name,
        pluginSource: HomeSectionPluginSource.genres,
        enabled:
            existing['pluginDynamic:genres:$serverId:genre:${genre.id}']
                ?.enabled ??
            false,
        order: nextOrder++,
      );
      freshIds.add(cfg.stableId);
      final idx = _sections.indexWhere((s) => s.stableId == cfg.stableId);
      if (idx >= 0) {
        final updated = _sections[idx].copyWith(
          pluginDisplayText: cfg.pluginDisplayText,
        );
        if (_sections[idx].pluginDisplayText != updated.pluginDisplayText) {
          _sections[idx] = updated;
          changed = true;
        }
      } else {
        _addSection(cfg);
        changed = true;
      }
    }

    final before = _sections.length;
    _sections.removeWhere(
      (s) =>
          s.isPluginDynamic &&
          s.pluginSource == HomeSectionPluginSource.genres &&
          s.serverId == serverId &&
          !freshIds.contains(s.stableId),
    );
    if (_sections.length != before) changed = true;

    return changed;
  }

  void _rebuildFocusNodes() {
    final activeIds = _sections.map((s) => s.stableId).toSet();

    final inactiveIds = _focusNodesByStableId.keys
        .where((id) => !activeIds.contains(id))
        .toList();
    for (final id in inactiveIds) {
      _focusNodesByStableId[id]?.dispose();
      _focusNodesByStableId.remove(id);
    }

    for (final section in _sections) {
      if (!_focusNodesByStableId.containsKey(section.stableId)) {
        _focusNodesByStableId[section.stableId] = NamedFocusNode(
          debugLabel: 'section_${section.stableId}',
        );
      }
    }

    _focusNodes.clear();
    for (final section in _sections) {
      _focusNodes.add(_focusNodesByStableId[section.stableId]!);
    }
  }

  @override
  void dispose() {
    DiscoverAccess.maybeInstance?.removeListener(_onDiscoverAccessChanged);
    routeLifecycleObserver.unsubscribe(this);
    for (final n in _focusNodesByStableId.values) {
      n.dispose();
    }
    _focusNodesByStableId.clear();
    _focusNodes.clear();
    super.dispose();
  }

  void _pushSyncSettings() {
    final syncService = GetIt.instance<PluginSyncService>();
    if (syncService.pluginAvailable) {
      final client = GetIt.instance<MediaServerClient>();
      syncService.pushSettings(client);
    }
  }

  void _setMergeContinueWatchingNextUp(bool value, {bool pushSync = true}) {
    _prefs.set(UserPreferences.mergeContinueWatchingNextUp, value);
    if (pushSync) {
      _pushSyncSettings();
    }
  }

  void _persistSections({required bool pushSync}) {
    for (var i = 0; i < _sections.length; i++) {
      _sections[i] = _sections[i].copyWith(order: i);
    }
    final toSave = [..._sections];
    if (_mediaBarConfig != null) toSave.add(_mediaBarConfig!);
    _prefs.setHomeSectionsConfig(toSave);
    if (pushSync) {
      _pushSyncSettings();
    }
  }

  void _syncIndividualPreferences() {
    HomeSectionsScreen.syncPairedPreferences(_prefs, _sections);
  }

  void _save() {
    _syncIndividualPreferences();
    _persistSections(pushSync: true);
  }

  void _focusSectionAndEnsureVisible(int index) {
    focusItemAndEnsureVisible(
      isMounted: () => mounted,
      focusNodes: _focusNodes,
      index: index,
      duration: systemReduceMotion(context)
          ? Duration.zero
          : const Duration(milliseconds: 140),
    );
  }

  void _sortSectionsEnabledAboveDisabled() {
    _sections = _sections.sortedEnabledAboveDisabled((s) => s.enabled);
  }

  void _toggleSection(int index, bool enabled) {
    if (!enabled && _isSeerrSectionType(_sections[index].type)) {
      _disableSeerrHomeRow(_sections[index].type);
    }
    final visibleIndicesBefore = _visibleSectionIndices();
    final visibleIndex = visibleIndicesBefore.indexOf(index);
    final toggledStableId = _sections[index].stableId;

    final nodeMap = <String, FocusNode>{};
    for (var i = 0; i < _sections.length; i++) {
      nodeMap[_sections[i].stableId] = _focusNodes[i];
    }

    setState(() {
      _sections[index] = _sections[index].copyWith(enabled: enabled);
      _sortSectionsEnabledAboveDisabled();
      _enforceMergeAdjacency();

      final newNodes = <FocusNode>[];
      for (final section in _sections) {
        final node = nodeMap[section.stableId];
        if (node != null) {
          newNodes.add(node);
        } else {
          newNodes.add(NamedFocusNode(debugLabel: 'home_section_new'));
        }
      }
      _focusNodes.clear();
      _focusNodes.addAll(newNodes);
    });

    _save();

    // Keep focus on the neighbor that slid into the toggled row's visible slot
    // so the viewport stays put. If the toggled row didn't vacate its slot (it
    // was the last visible row), step to the previous neighbor instead.
    final visibleIndicesAfter = _visibleSectionIndices();
    if (visibleIndex >= 0 && visibleIndicesAfter.isNotEmpty) {
      var targetVisibleIndex = visibleIndex.clamp(
        0,
        visibleIndicesAfter.length - 1,
      );
      final toggledActualAfter = _sections.indexWhere(
        (s) => s.stableId == toggledStableId,
      );
      final toggledVisibleAfter = visibleIndicesAfter.indexOf(
        toggledActualAfter,
      );
      if (toggledVisibleAfter == targetVisibleIndex && targetVisibleIndex > 0) {
        targetVisibleIndex -= 1;
      }
      final targetActualIndex = visibleIndicesAfter[targetVisibleIndex];
      _focusSectionAndEnsureVisible(targetActualIndex);
    }
  }

  /// Mutates [_sections] and [_focusNodes] in place. Callers own the surrounding
  /// setState and persistence so this can run inside another setState without
  /// re-entrancy or double saving.
  void _enforceMergeAdjacency() {
    final merge = _prefs.get(UserPreferences.mergeContinueWatchingNextUp);
    if (merge) {
      final resumeIdx = _sections.indexWhere(
        (s) => s.type == HomeSectionType.resume,
      );
      final nextUpIdx = _sections.indexWhere(
        (s) => s.type == HomeSectionType.nextUp,
      );
      if (resumeIdx >= 0 &&
          nextUpIdx >= 0 &&
          (resumeIdx - nextUpIdx).abs() != 1) {
        final nextUpItem = _sections.removeAt(nextUpIdx);
        final nextUpNode = _focusNodes.removeAt(nextUpIdx);

        final newResumeIdx = _sections.indexWhere(
          (s) => s.type == HomeSectionType.resume,
        );
        _sections.insert(newResumeIdx + 1, nextUpItem);
        _focusNodes.insert(newResumeIdx + 1, nextUpNode);
      }
    }

    final mergeCalendars = _prefs.get(
      UserPreferences.mergeRadarrSonarrCalendars,
    );
    if (mergeCalendars) {
      final radarrIdx = _sections.indexWhere(
        (s) => s.type == HomeSectionType.radarrCalendar,
      );
      final sonarrIdx = _sections.indexWhere(
        (s) => s.type == HomeSectionType.sonarrCalendar,
      );
      if (radarrIdx >= 0 &&
          sonarrIdx >= 0 &&
          (radarrIdx - sonarrIdx).abs() != 1) {
        final sonarrItem = _sections.removeAt(sonarrIdx);
        final sonarrNode = _focusNodes.removeAt(sonarrIdx);

        final newRadarrIdx = _sections.indexWhere(
          (s) => s.type == HomeSectionType.radarrCalendar,
        );
        _sections.insert(newRadarrIdx + 1, sonarrItem);
        _focusNodes.insert(newRadarrIdx + 1, sonarrNode);
      }
    }
  }

  void _moveSection(int fromIndex, int toIndex) {
    if (fromIndex < 0 || fromIndex >= _sections.length) return;
    if (toIndex < 0 || toIndex > _sections.length) return;
    if (fromIndex == toIndex) return;

    final merge = _prefs.get(UserPreferences.mergeContinueWatchingNextUp);
    final resumeIdx = _sections.indexWhere(
      (s) => s.type == HomeSectionType.resume,
    );
    final nextUpIdx = _sections.indexWhere(
      (s) => s.type == HomeSectionType.nextUp,
    );
    final isMergeActive =
        merge &&
        resumeIdx >= 0 &&
        nextUpIdx >= 0 &&
        (resumeIdx - nextUpIdx).abs() == 1;

    final mergeCalendars = _prefs.get(
      UserPreferences.mergeRadarrSonarrCalendars,
    );
    final radarrIdx = _sections.indexWhere(
      (s) => s.type == HomeSectionType.radarrCalendar,
    );
    final sonarrIdx = _sections.indexWhere(
      (s) => s.type == HomeSectionType.sonarrCalendar,
    );
    final isMergeCalendarsActive =
        mergeCalendars &&
        radarrIdx >= 0 &&
        sonarrIdx >= 0 &&
        (radarrIdx - sonarrIdx).abs() == 1;
    final movedNode = _focusNodes[fromIndex];

    setState(() {
      if (isMergeActive && (fromIndex == resumeIdx || fromIndex == nextUpIdx)) {
        final first = resumeIdx < nextUpIdx ? resumeIdx : nextUpIdx;
        final item1 = _sections.removeAt(first);
        final node1 = _focusNodes.removeAt(first);
        final item2 = _sections.removeAt(first);
        final node2 = _focusNodes.removeAt(first);

        var targetIndex = toIndex;
        if (targetIndex > first) {
          targetIndex -= 1;
        }

        _sections.insert(targetIndex, item1);
        _focusNodes.insert(targetIndex, node1);
        _sections.insert(targetIndex + 1, item2);
        _focusNodes.insert(targetIndex + 1, node2);
      } else if (isMergeCalendarsActive &&
          (fromIndex == radarrIdx || fromIndex == sonarrIdx)) {
        final first = radarrIdx < sonarrIdx ? radarrIdx : sonarrIdx;
        final item1 = _sections.removeAt(first);
        final node1 = _focusNodes.removeAt(first);
        final item2 = _sections.removeAt(first);
        final node2 = _focusNodes.removeAt(first);

        var targetIndex = toIndex;
        if (targetIndex > first) {
          targetIndex -= 1;
        }

        _sections.insert(targetIndex, item1);
        _focusNodes.insert(targetIndex, node1);
        _sections.insert(targetIndex + 1, item2);
        _focusNodes.insert(targetIndex + 1, node2);
      } else {
        var targetIndex = toIndex;
        if (isMergeActive) {
          final first = resumeIdx < nextUpIdx ? resumeIdx : nextUpIdx;
          if (targetIndex == first + 1) {
            targetIndex = first + 2;
          }
        }
        if (isMergeCalendarsActive) {
          final first = radarrIdx < sonarrIdx ? radarrIdx : sonarrIdx;
          if (targetIndex == first + 1) {
            targetIndex = first + 2;
          }
        }

        final item = _sections.removeAt(fromIndex);
        final node = _focusNodes.removeAt(fromIndex);
        _sections.insert(targetIndex, item);
        _focusNodes.insert(targetIndex, node);
        // A row moved down from above a merged pair lands at the pair's
        // second place (the list is one shorter once the row is taken out),
        // which split the pair: the order was saved split and the second
        // row hidden. The pair is put back together, so the row ends below
        // both (Fable review 2026-11-29, F-L2).
        _enforceMergeAdjacency();
      }
    });
    _save();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final movedPair =
          (isMergeActive &&
              (fromIndex == resumeIdx || fromIndex == nextUpIdx)) ||
          (isMergeCalendarsActive &&
              (fromIndex == radarrIdx || fromIndex == sonarrIdx));
      if (!movedPair) {
        // The row itself, wherever the move (and the pair rule) put it.
        final at = _focusNodes.indexOf(movedNode);
        if (at >= 0) _focusSectionAndEnsureVisible(at);
        return;
      }
      var focusIndex = toIndex;
      if (isMergeActive && (fromIndex == resumeIdx || fromIndex == nextUpIdx)) {
        final first = resumeIdx < nextUpIdx ? resumeIdx : nextUpIdx;
        var targetIndex = toIndex;
        if (targetIndex > first) {
          targetIndex -= 1;
        }
        focusIndex = targetIndex;
      } else if (isMergeCalendarsActive &&
          (fromIndex == radarrIdx || fromIndex == sonarrIdx)) {
        final first = radarrIdx < sonarrIdx ? radarrIdx : sonarrIdx;
        var targetIndex = toIndex;
        if (targetIndex > first) {
          targetIndex -= 1;
        }
        focusIndex = targetIndex;
      }
      if (focusIndex < _focusNodes.length) {
        _focusSectionAndEnsureVisible(focusIndex);
      }
    });
  }

  String _labelFor(HomeSectionConfig cfg, AppLocalizations l10n) {
    if (cfg.isPluginDynamic) {
      return cfg.pluginDisplayText?.isNotEmpty == true
          ? cfg.pluginDisplayText!
          : (cfg.pluginSection ?? l10n.none);
    }
    return _labelForType(cfg.type, l10n);
  }

  String _labelForType(HomeSectionType type, AppLocalizations l10n) =>
      switch (type) {
        HomeSectionType.mediaBar => l10n.mediaBar,
        HomeSectionType.latestMedia => l10n.latestMedia,
        HomeSectionType.newForYou => kNewForYouRowTitle,
        HomeSectionType.recentlyReleased => l10n.recentlyReleased,
        HomeSectionType.libraryTilesSmall => l10n.myMedia,
        HomeSectionType.libraryButtons => l10n.myMediaSmall,
        HomeSectionType.resume => l10n.continueWatching,
        HomeSectionType.resumeAudio => l10n.resumeAudio,
        HomeSectionType.resumeBook => l10n.resumeBooks,
        HomeSectionType.activeRecordings => l10n.activeRecordings,
        // TODO(l10n): app_en.arb once a build can regenerate AppLocalizations.
        HomeSectionType.startWatching => startWatchingRowTitle,
        HomeSectionType.liveSports => kLiveSportsRowTitle,
        HomeSectionType.nextUp => l10n.nextUp,
        HomeSectionType.playlists => l10n.playlists,
        HomeSectionType.audioArtists => l10n.artists,
        HomeSectionType.audioAlbums => l10n.albums,
        HomeSectionType.audioPlaylists => l10n.audioPlaylists,
        HomeSectionType.favoriteMovies =>
          'Favorite ${FavoriteTypeFilter.movie.displayName}',
        HomeSectionType.favoriteSeries =>
          'Favorite ${FavoriteTypeFilter.series.displayName}',
        HomeSectionType.favoriteEpisodes =>
          'Favorite ${FavoriteTypeFilter.episode.displayName}',
        HomeSectionType.favoritePeople =>
          'Favorite ${FavoriteTypeFilter.person.displayName}',
        HomeSectionType.favoriteArtists =>
          'Favorite ${FavoriteTypeFilter.musicArtist.displayName}',
        HomeSectionType.favoriteMusicVideos =>
          'Favorite ${FavoriteTypeFilter.musicVideo.displayName}',
        HomeSectionType.favoriteAlbums =>
          'Favorite ${FavoriteTypeFilter.musicAlbum.displayName}',
        HomeSectionType.favoriteSongs =>
          'Favorite ${FavoriteTypeFilter.audio.displayName}',
        HomeSectionType.collections => l10n.collections,
        HomeSectionType.genres => l10n.genres,
        HomeSectionType.studios => l10n.studios,
        HomeSectionType.liveTv => l10n.liveTV,
        HomeSectionType.seerrShortcuts => l10n.seerrShortcutsRow,
        HomeSectionType.seerrRecentRequests => l10n.recentRequests,
        HomeSectionType.seerrWatchlist => l10n.yourWatchlist,
        HomeSectionType.seerrRecentlyAdded => l10n.recentlyAdded,
        // The five Discover rows carry the names Home heads them with.
        HomeSectionType.seerrPopularMovies ||
        HomeSectionType.seerrUpcomingMovies ||
        HomeSectionType.seerrPopularSeries ||
        HomeSectionType.seerrUpcomingSeries ||
        HomeSectionType.seerrTrending =>
          DiscoverAccess.titleOf(DiscoverAccess.listForSection(type)!),
        HomeSectionType.seerrMovieGenres => l10n.movieGenres,
        HomeSectionType.seerrStudios => l10n.studios,
        HomeSectionType.seerrSeriesGenres => l10n.seriesGenres,
        HomeSectionType.seerrNetworks => l10n.networks,
        // The same row must carry the same name everywhere it appears. These
        // two used to read "Upcoming Movies (Radarr)" and "Upcoming TV Shows
        // (Sonarr)" here while the row itself was headed "Movies Coming Soon"
        // and "Shows Coming Soon" on the home screen, so the switch that turns
        // a row on and the row it turns on did not look like the same thing.
        // The home wording wins on both counts: it is the one a viewer meets
        // first, and naming the service that fetched the list is naming a
        // component at somebody who only wants to know what is coming.
        // homeRowTitleFor() in lib/ui/util/home_row_title_localizer.dart is
        // where the home side says it.
        HomeSectionType.radarrCalendar => 'Movies Coming Soon',
        HomeSectionType.sonarrCalendar => 'Shows Coming Soon',
        HomeSectionType.imdbTop250Movies => l10n.imdbTop250Movies,
        HomeSectionType.imdbTop250TvShows => l10n.imdbTop250TvShows,
        HomeSectionType.imdbMostPopularMovies => l10n.imdbMostPopularMovies,
        HomeSectionType.imdbMostPopularTvShows => l10n.imdbMostPopularTvShows,
        HomeSectionType.imdbLowestRatedMovies => l10n.imdbLowestRatedMovies,
        HomeSectionType.imdbTopEnglishMovies => l10n.imdbTopEnglishMovies,
        HomeSectionType.tmdbPopularMovies => 'Popular Movies',
        HomeSectionType.tmdbTopRatedMovies => 'Top Rated Movies',
        HomeSectionType.tmdbNowPlayingMovies => 'Now Playing Movies',
        HomeSectionType.tmdbUpcomingMovies => 'Upcoming Movies',
        HomeSectionType.tmdbPopularTv => 'Popular TV',
        HomeSectionType.tmdbTopRatedTv => 'Top Rated TV',
        HomeSectionType.tmdbAiringTodayTv => 'Airing Today TV',
        HomeSectionType.tmdbOnTheAirTv => 'On The Air TV',
        HomeSectionType.tmdbTrendingMovieDaily => 'Trending Movies (Daily)',
        HomeSectionType.tmdbTrendingMovieWeekly => 'Trending Movies (Weekly)',
        HomeSectionType.tmdbTrendingTvDaily => 'Trending TV (Daily)',
        HomeSectionType.tmdbTrendingTvWeekly => 'Trending TV (Weekly)',
        HomeSectionType.tmdbTrendingAllWeekly => 'Trending All (Weekly)',
        HomeSectionType.sinceYouWatched1 => 'Since You Watched Row 1',
        HomeSectionType.sinceYouWatched2 => 'Since You Watched Row 2',
        HomeSectionType.sinceYouWatched3 => 'Since You Watched Row 3',
        HomeSectionType.sinceYouWatched4 => 'Since You Watched Row 4',
        HomeSectionType.sinceYouWatched5 => 'Since You Watched Row 5',
        HomeSectionType.rewatch => 'Rewatch',
        // TODO(l10n)
        HomeSectionType.becauseYouWatched => 'Because you watched',
        HomeSectionType.none => l10n.none,
      };

  String _posterSizeLabel(PosterSize size, AppLocalizations l10n) =>
      switch (size) {
        PosterSize.small => l10n.small,
        PosterSize.medium => l10n.medium,
        PosterSize.large => l10n.large,
        PosterSize.extraLarge => l10n.extraLarge,
      };

  String _rowsStyleLabel(HomeRowsStyle style) => switch (style) {
    HomeRowsStyle.v1 => 'Classic',
    HomeRowsStyle.v2 => 'Modern',
  };

  Future<void> _showPosterSizeDialog() async {
    await showFocusRestoringDialog<void>(
      context: context,
      builder: (ctx) => withCleanSettingsTypography(
        ctx,
        PosterSizeSettingsDialog(
          prefs: _prefs,
          onChanged: () => setState(() {}),
        ),
      ),
    );
  }

  Widget _buildLoadingOverlay(BuildContext context) {
    final theme = Theme.of(context);
    return Positioned.fill(
      child: AnimatedOpacity(
        opacity: _isLoading ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        onEnd: () {
          if (!_isLoading && mounted) {
            setState(() {
              _showOverlay = false;
            });
          }
        },
        child: Container(
          color: theme.colorScheme.surface,
          alignment: Alignment.center,
          child: const PlayerLoadingOverlay(logoSize: 80, labelSpacing: 20),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return withCleanSettingsTypography(
      context,
      Scaffold(
        appBar: buildSettingsAppBar(
          context,
          Text(l10n.homeSections),
          actions: [
            AppGlassButton.icon(
              icon: Icons.restore,
              label: l10n.resetToDefaults,
              onPressed: () {
                setState(() {
                  _sections = HomeSectionConfig.defaults();
                  _sortSectionsEnabledAboveDisabled();
                  _rebuildFocusNodes();
                  _setMergeContinueWatchingNextUp(
                    UserPreferences.mergeContinueWatchingNextUp.defaultValue,
                    pushSync: false,
                  );
                });
                _save();
              },
            ),
          ],
        ),
        body: ExcludeFocus(
          excluding: _isLoading,
          child: IgnorePointer(
            ignoring: _isLoading,
            child: Stack(
              children: [
                PlatformDetection.isTV
                    ? _buildTvList(l10n)
                    : _buildReorderableList(l10n),
                // Under Reduce Motion the loading cover is simply gone once
                // the rows are in, instead of fading away over 300 ms.
                if (_showOverlay &&
                    (_isLoading || !systemReduceMotion(context)))
                  _buildLoadingOverlay(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(AppLocalizations l10n) {
    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.photo_size_select_large),
          title: Text(l10n.cardSize),
          subtitle: Text(
            _posterSizeLabel(_prefs.get(UserPreferences.posterSize), l10n),
          ),
          trailing: const Icon(Icons.chevron_right),
          onTap: _showPosterSizeDialog,
        ),
        const Divider(),
        EnumPreferenceTile<HomeRowsStyle>(
          preference: UserPreferences.homeRowsStyle,
          title: l10n.rowsType,
          icon: Icons.view_carousel,
          description: _rowsTypeDescription,
          labelOf: _rowsStyleLabel,
          onChanged: () {
            setState(() {});
            _pushSyncSettings();
          },
        ),
        const Divider(),
        SwitchListTile.adaptive(
          secondary: const Icon(Icons.merge_type),
          title: Text(l10n.mergeContinueWatchingAndNextUp),
          subtitle: Text(l10n.combineBothRows),
          value: _prefs.get(UserPreferences.mergeContinueWatchingNextUp),
          onChanged: (value) {
            _setMergeContinueWatchingNextUp(value);
            if (value) {
              setState(_enforceMergeAdjacency);
              _save();
            } else {
              setState(() {});
            }
          },
        ),
      ],
    );
  }

  Widget _buildReorderableList(AppLocalizations l10n) {
    final visibleIndices = _visibleSectionIndices();
    final items = [for (final i in visibleIndices) _sections[i]];
    return CustomScrollView(
      slivers: [
        if (widget.showGeneralOptions)
          SliverToBoxAdapter(child: _buildHeader(l10n)),
        ReorderableAnimatedListImpl<HomeSectionConfig>(
          items: items,
          dragStartDelay: PlatformDetection.useMobileUi
              ? const Duration(milliseconds: 500)
              : Duration.zero,
          scrollDirection: Axis.vertical,
          buildDefaultDragHandles: true,
          // Comparing the enabled state and turning off swap detection makes a
          // toggled row read as a removal from its old slot and an insert at
          // its sorted slot, so it animates instead of jumping.
          isSameItem: (a, b) =>
              a.stableId == b.stableId && a.enabled == b.enabled,
          enableSwap: true,
          enterTransition: [FadeIn(), SizeAnimation()],
          exitTransition: [FadeIn(), SizeAnimation()],
          onReorder: (oldIndex, newIndex) {
            // The list reports newIndex as the final target position, so it
            // does not need an index shift.
            if (oldIndex < 0 || oldIndex >= visibleIndices.length) return;
            if (newIndex < 0 || newIndex > visibleIndices.length) return;

            final fromActual = visibleIndices[oldIndex];
            var toActual = newIndex >= visibleIndices.length
                ? _sections.length
                : visibleIndices[newIndex];

            if (toActual > fromActual) {
              toActual--;
            }

            if (toActual == fromActual) return;

            _moveSection(fromActual, toActual);
          },
          itemBuilder: (context, index) {
            final sectionIndex = visibleIndices[index];
            final section = _sections[sectionIndex];
            final isEmpty = _emptySectionIds.contains(section.stableId);

            final mergeEnabled = _prefs.get(
              UserPreferences.mergeContinueWatchingNextUp,
            );
            final isMergedResume =
                mergeEnabled && section.type == HomeSectionType.resume;

            if (isMergedResume) {
              final nextUpIndex = _sections.indexWhere(
                (s) => s.type == HomeSectionType.nextUp,
              );
              if (nextUpIndex >= 0) {
                final nextUpSection = _sections[nextUpIndex];
                final isNextUpEmpty = _emptySectionIds.contains(
                  nextUpSection.stableId,
                );

                return Padding(
                  key: const ValueKey('merged_resume_nextup'),
                  padding: _kHomeSectionTileOuterPadding,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(
                        context,
                      ).colorScheme.surfaceContainerLow.withValues(alpha: 0.82),
                      borderRadius: AppRadius.circular(_kHomeSectionTileRadius),
                      border: Border.all(
                        color: AppColorScheme.accent,
                        width: 1.5,
                      ),
                    ),
                    // Its own Material, so a tap's highlight is drawn over the
                    // tile's ground rather than under it (round 11 sweep).
                    child: Material(
                      type: MaterialType.transparency,
                      borderRadius:
                          AppRadius.circular(_kHomeSectionTileRadius),
                      clipBehavior: Clip.antiAlias,
                      child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // 1. Continue Watching Tile
                              Opacity(
                                opacity: isEmpty ? 0.45 : 1.0,
                                child: ListTile(
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  contentPadding: const EdgeInsets.only(
                                    left: 16,
                                    right: 8,
                                    top: 4,
                                    bottom: 4,
                                  ),
                                  minLeadingWidth: 44,
                                  horizontalTitleGap: 14,
                                  leading: buildSettingsLeadingIconShell(
                                    context,
                                    icon: Icon(
                                      (section.enabled && !isEmpty)
                                          ? Icons.check_box
                                          : Icons.check_box_outline_blank,
                                    ),
                                    focused: false,
                                    iconColor: AppColorScheme.onSurface
                                        .withValues(alpha: 0.78),
                                  ),
                                  title: Text(
                                    _labelFor(section, l10n),
                                    style: _rowTitleStyle(),
                                  ),
                                  onTap: isEmpty
                                      ? null
                                      : () => _toggleSection(
                                          sectionIndex,
                                          !section.enabled,
                                        ),
                                ),
                              ),
                              Divider(
                                height: 1,
                                color: AppColorScheme.accent,
                                indent: 16,
                                endIndent: 16,
                              ),
                              // 2. Next Up Tile
                              Opacity(
                                opacity: isNextUpEmpty ? 0.45 : 1.0,
                                child: ListTile(
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  contentPadding: const EdgeInsets.only(
                                    left: 16,
                                    right: 8,
                                    top: 4,
                                    bottom: 4,
                                  ),
                                  minLeadingWidth: 44,
                                  horizontalTitleGap: 14,
                                  leading: buildSettingsLeadingIconShell(
                                    context,
                                    icon: Icon(
                                      (nextUpSection.enabled && !isNextUpEmpty)
                                          ? Icons.check_box
                                          : Icons.check_box_outline_blank,
                                    ),
                                    focused: false,
                                    iconColor: AppColorScheme.onSurface
                                        .withValues(alpha: 0.78),
                                  ),
                                  title: Text(
                                    _labelFor(nextUpSection, l10n),
                                    style: _rowTitleStyle(),
                                  ),
                                  onTap: isNextUpEmpty
                                      ? null
                                      : () => _toggleSection(
                                          nextUpIndex,
                                          !nextUpSection.enabled,
                                        ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Centered unified drag handle
                        Padding(
                          padding: const EdgeInsets.only(right: 16),
                          child: ReorderableDragStartListener(
                            index: index,
                            child: Icon(
                              Icons.drag_handle,
                              color: AppColorScheme.accent,
                            ),
                          ),
                        ),
                      ],
                    ),
                    ),
                  ),
                );
              }
            }

            final mergeCalendarsEnabled = _prefs.get(
              UserPreferences.mergeRadarrSonarrCalendars,
            );
            final isMergedCalendars =
                mergeCalendarsEnabled &&
                section.type == HomeSectionType.radarrCalendar;

            if (isMergedCalendars) {
              final sonarrIndex = _sections.indexWhere(
                (s) => s.type == HomeSectionType.sonarrCalendar,
              );
              if (sonarrIndex >= 0) {
                final sonarrSection = _sections[sonarrIndex];
                final isSonarrEmpty = _emptySectionIds.contains(
                  sonarrSection.stableId,
                );

                return Padding(
                  key: const ValueKey('merged_radarr_sonarr_calendars'),
                  padding: _kHomeSectionTileOuterPadding,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(
                        context,
                      ).colorScheme.surfaceContainerLow.withValues(alpha: 0.82),
                      borderRadius: AppRadius.circular(_kHomeSectionTileRadius),
                      border: Border.all(
                        color: AppColorScheme.accent,
                        width: 1.5,
                      ),
                    ),
                    // Its own Material, so a tap's highlight is drawn over the
                    // tile's ground rather than under it (round 11 sweep).
                    child: Material(
                      type: MaterialType.transparency,
                      borderRadius:
                          AppRadius.circular(_kHomeSectionTileRadius),
                      clipBehavior: Clip.antiAlias,
                      child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // 1. Radarr Calendar Tile
                              Opacity(
                                opacity: isEmpty ? 0.45 : 1.0,
                                child: ListTile(
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  contentPadding: const EdgeInsets.only(
                                    left: 16,
                                    right: 8,
                                    top: 4,
                                    bottom: 4,
                                  ),
                                  minLeadingWidth: 44,
                                  horizontalTitleGap: 14,
                                  leading: buildSettingsLeadingIconShell(
                                    context,
                                    icon: Icon(
                                      (section.enabled && !isEmpty)
                                          ? Icons.check_box
                                          : Icons.check_box_outline_blank,
                                    ),
                                    focused: false,
                                    iconColor: AppColorScheme.onSurface
                                        .withValues(alpha: 0.78),
                                  ),
                                  title: Text(
                                    _labelFor(section, l10n),
                                    style: _rowTitleStyle(),
                                  ),
                                  onTap: isEmpty
                                      ? null
                                      : () => _toggleSection(
                                          sectionIndex,
                                          !section.enabled,
                                        ),
                                ),
                              ),
                              Divider(
                                height: 1,
                                color: AppColorScheme.accent,
                                indent: 16,
                                endIndent: 16,
                              ),
                              // 2. Sonarr Calendar Tile
                              Opacity(
                                opacity: isSonarrEmpty ? 0.45 : 1.0,
                                child: ListTile(
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  contentPadding: const EdgeInsets.only(
                                    left: 16,
                                    right: 8,
                                    top: 4,
                                    bottom: 4,
                                  ),
                                  minLeadingWidth: 44,
                                  horizontalTitleGap: 14,
                                  leading: buildSettingsLeadingIconShell(
                                    context,
                                    icon: Icon(
                                      (sonarrSection.enabled && !isSonarrEmpty)
                                          ? Icons.check_box
                                          : Icons.check_box_outline_blank,
                                    ),
                                    focused: false,
                                    iconColor: AppColorScheme.onSurface
                                        .withValues(alpha: 0.78),
                                  ),
                                  title: Text(
                                    _labelFor(sonarrSection, l10n),
                                    style: _rowTitleStyle(),
                                  ),
                                  onTap: isSonarrEmpty
                                      ? null
                                      : () => _toggleSection(
                                          sonarrIndex,
                                          !sonarrSection.enabled,
                                        ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Centered unified drag handle
                        Padding(
                          padding: const EdgeInsets.only(right: 16),
                          child: ReorderableDragStartListener(
                            index: index,
                            child: Icon(
                              Icons.drag_handle,
                              color: AppColorScheme.accent,
                            ),
                          ),
                        ),
                      ],
                    ),
                    ),
                  ),
                );
              }
            }

            return Padding(
              key: ValueKey('${section.stableId}:${section.enabled}'),
              padding: _kHomeSectionTileOuterPadding,
              child: Opacity(
                opacity: isEmpty ? 0.45 : 1.0,
                child: Container(
                  decoration: _homeSectionTileDecoration(context),
                  // Its own Material, so a tap's highlight is drawn over the
                  // tile's ground rather than under it (round 11 sweep).
                  child: Material(
                    type: MaterialType.transparency,
                    borderRadius: AppRadius.circular(_kHomeSectionTileRadius),
                    clipBehavior: Clip.antiAlias,
                    child: ListTile(
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    contentPadding: _kHomeSectionTileContentPadding,
                    minLeadingWidth: 44,
                    horizontalTitleGap: 14,
                    leading: buildSettingsLeadingIconShell(
                      context,
                      icon: Icon(
                        (section.enabled && !isEmpty)
                            ? Icons.check_box
                            : Icons.check_box_outline_blank,
                      ),
                      focused: false,
                      iconColor: AppColorScheme.onSurface.withValues(
                        alpha: 0.78,
                      ),
                    ),
                    title: Row(
                      children: [
                        // Flexible, as in the TV's row: at AX5 a long name
                        // ran 69 px past the tile on a 13-inch iPad (round
                        // 11 sweep).
                        Flexible(
                          child: Text(
                            _labelFor(section, l10n),
                            style: _rowTitleStyle(),
                          ),
                        ),
                        if (isEmpty) ...[
                          const SizedBox(width: 8),
                          _emptyBadge(l10n.empty),
                        ],
                      ],
                    ),
                    subtitle: _sectionSubtitle(section) == null
                        ? null
                        : Text(
                            _sectionSubtitle(section)!,
                            style: _rowSubtitleStyle(),
                          ),
                    onTap: isEmpty
                        ? null
                        : () => _toggleSection(sectionIndex, !section.enabled),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ReorderableDragStartListener(
                          index: index,
                          child: Icon(
                            Icons.drag_handle,
                            color: AppColorScheme.onSurface.withValues(
                              alpha: 0.7,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildTvList(AppLocalizations l10n) {
    final visibleIndices = _visibleSectionIndices();
    final items = [for (final i in visibleIndices) _sections[i]];
    return CustomScrollView(
      cacheExtent: 3000.0,
      slivers: [
        if (widget.showGeneralOptions)
          SliverToBoxAdapter(child: _buildHeader(l10n)),
        ReorderableAnimatedListImpl<HomeSectionConfig>(
          items: items,
          scrollDirection: Axis.vertical,
          // Comparing the enabled state and turning off swap detection makes a
          // toggled row read as a removal from its old slot and an insert at
          // its sorted slot, so it animates instead of jumping.
          isSameItem: (a, b) =>
              a.stableId == b.stableId && a.enabled == b.enabled,
          enableSwap: true,
          enterTransition: [FadeIn(), SizeAnimation()],
          exitTransition: [FadeIn(), SizeAnimation()],
          itemBuilder: (context, index) {
            final visibleIndex = index;
            final sectionIndex = visibleIndices[visibleIndex];
            final section = _sections[sectionIndex];
            final isEmpty = _emptySectionIds.contains(section.stableId);
            final mergeEnabled = _prefs.get(
              UserPreferences.mergeContinueWatchingNextUp,
            );
            final mergeCalendarsEnabled = _prefs.get(
              UserPreferences.mergeRadarrSonarrCalendars,
            );

            if (mergeEnabled && section.type == HomeSectionType.resume) {
              final nextUpIndex = _sections.indexWhere(
                (s) => s.type == HomeSectionType.nextUp,
              );
              if (nextUpIndex >= 0) {
                return _buildMergedTvTile(
                  context,
                  sectionIndex,
                  nextUpIndex,
                  l10n,
                  visibleIndex == 0,
                  visibleIndex == visibleIndices.length - 1,
                );
              }
            }

            if (mergeCalendarsEnabled &&
                section.type == HomeSectionType.radarrCalendar) {
              final sonarrIndex = _sections.indexWhere(
                (s) => s.type == HomeSectionType.sonarrCalendar,
              );
              if (sonarrIndex >= 0) {
                return _buildMergedTvTile(
                  context,
                  sectionIndex,
                  sonarrIndex,
                  l10n,
                  visibleIndex == 0,
                  visibleIndex == visibleIndices.length - 1,
                );
              }
            }

            return _HomeSectionTile(
              key: ValueKey('${section.stableId}:${section.enabled}'),
              focusNode: _focusNodes[sectionIndex],
              type: section.type,
              autofocus: visibleIndex == 0,
              label: _labelFor(section, l10n),
              subtitle: _sectionSubtitle(section),
              enabled: section.enabled,
              isFirst: visibleIndex == 0,
              isLast: visibleIndex == visibleIndices.length - 1,
              isEmpty: isEmpty,
              onToggle: (enabled) => _toggleSection(sectionIndex, enabled),
              onMoveUp: () {
                if (visibleIndex == 0) return;
                _moveSection(sectionIndex, visibleIndices[visibleIndex - 1]);
              },
              onMoveDown: () {
                if (visibleIndex >= visibleIndices.length - 1) return;
                _moveSection(sectionIndex, visibleIndices[visibleIndex + 1]);
              },
            );
          },
        ),
      ],
    );
  }

  Widget _buildMergedTvTile(
    BuildContext context,
    int resumeSectionIndex,
    int nextUpSectionIndex,
    AppLocalizations l10n,
    bool isFirst,
    bool isLast,
  ) {
    final resumeSection = _sections[resumeSectionIndex];
    final nextUpSection = _sections[nextUpSectionIndex];
    final isResumeEmpty = _emptySectionIds.contains(resumeSection.stableId);
    final isNextUpEmpty = _emptySectionIds.contains(nextUpSection.stableId);

    final resumeNode = _focusNodes[resumeSectionIndex];
    final nextUpNode = _focusNodes[nextUpSectionIndex];

    return AnimatedBuilder(
      key: ValueKey('${resumeSection.stableId}:${resumeSection.enabled}'),
      animation: Listenable.merge([resumeNode, nextUpNode]),
      builder: (context, _) {
        final resumeFocused = resumeNode.hasFocus;
        final nextUpFocused = nextUpNode.hasFocus;

        // The pair keeps its resting frame whichever half is focused; the
        // focused half lifts and lights inside it (see _buildTvTileInner).
        // The frame used to swap to an accent edge and glow drawn whether or
        // not the viewer wanted a ring.
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: Container(
            decoration: _homeSectionTileDecoration(context),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildTvTileInner(
                  context,
                  focusNode: resumeNode,
                  section: resumeSection,
                  label: _labelFor(resumeSection, l10n),
                  focused: resumeFocused,
                  isEmpty: isResumeEmpty,
                  isFirst: isFirst,
                  isLast: isLast,
                  autofocus: isFirst,
                  showArrows:
                      resumeFocused || (!resumeFocused && !nextUpFocused),
                  onToggle: (enabled) =>
                      _toggleSection(resumeSectionIndex, enabled),
                  onMoveUp: () {
                    if (isFirst) return;
                    final visibleIndices = _visibleSectionIndices();
                    final currentIdx = visibleIndices.indexOf(
                      resumeSectionIndex,
                    );
                    _moveSection(
                      resumeSectionIndex,
                      visibleIndices[currentIdx - 1],
                    );
                  },
                  onMoveDown: () {
                    if (isLast) return;
                    final visibleIndices = _visibleSectionIndices();
                    final currentIdx = visibleIndices.indexOf(
                      resumeSectionIndex,
                    );
                    if (currentIdx >= visibleIndices.length - 1) return;
                    _moveSection(
                      resumeSectionIndex,
                      visibleIndices[currentIdx + 1],
                    );
                  },
                ),
                Divider(
                  height: 1,
                  color: AppColorScheme.accent.withValues(alpha: 0.4),
                  indent: 16,
                  endIndent: 16,
                ),
                _buildTvTileInner(
                  context,
                  focusNode: nextUpNode,
                  section: nextUpSection,
                  label: _labelFor(nextUpSection, l10n),
                  focused: nextUpFocused,
                  isEmpty: isNextUpEmpty,
                  isFirst: isFirst,
                  isLast: isLast,
                  showArrows: nextUpFocused,
                  onToggle: (enabled) =>
                      _toggleSection(nextUpSectionIndex, enabled),
                  onMoveUp: () {
                    if (isFirst) return;
                    final visibleIndices = _visibleSectionIndices();
                    final currentIdx = visibleIndices.indexOf(
                      resumeSectionIndex,
                    );
                    _moveSection(
                      resumeSectionIndex,
                      visibleIndices[currentIdx - 1],
                    );
                  },
                  onMoveDown: () {
                    if (isLast) return;
                    final visibleIndices = _visibleSectionIndices();
                    final currentIdx = visibleIndices.indexOf(
                      resumeSectionIndex,
                    );
                    if (currentIdx >= visibleIndices.length - 1) return;
                    _moveSection(
                      resumeSectionIndex,
                      visibleIndices[currentIdx + 1],
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTvTileInner(
    BuildContext context, {
    required FocusNode focusNode,
    required HomeSectionConfig section,
    required String label,
    required bool focused,
    required bool isEmpty,
    required bool isFirst,
    required bool isLast,
    required VoidCallback onMoveUp,
    required VoidCallback onMoveDown,
    required ValueChanged<bool> onToggle,
    bool autofocus = false,
    bool showArrows = true,
  }) {
    return Focus(
      focusNode: focusNode,
      autofocus: autofocus,
      canRequestFocus: true,
      onFocusChange: (f) {
        if (f) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!focusNode.hasFocus || !context.mounted) return;
            _scrollRowIntoView(context);
          });
        }
      },
      onKeyEvent: (node, event) {
        if (event is! KeyDownEvent) return KeyEventResult.ignored;
        if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
          onMoveUp();
          return KeyEventResult.handled;
        }
        if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
          onMoveDown();
          return KeyEventResult.handled;
        }
        if (event.logicalKey == LogicalKeyboardKey.select ||
            event.logicalKey == LogicalKeyboardKey.enter) {
          if (!isEmpty) {
            onToggle(!section.enabled);
          }
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: Opacity(
        opacity: isEmpty ? 0.45 : 1.0,
        // One half of a merged pair: it lifts and lights inside the pair's
        // frame, with the viewer's ring only when one is wanted. It used to
        // fill solid white and turn its text black.
        child: FocusLift(
          focused: focused,
          radius: 12,
          maxGrowth: 12,
          child: Material(
            type: MaterialType.transparency,
            child: _HomeSectionRowContent(
              label: label,
              subtitle: _sectionSubtitle(section),
              enabled: section.enabled,
              isEmpty: isEmpty,
              focused: focused,
              showLeftArrow: showArrows && !isFirst,
              showRightArrow: showArrows && !isLast,
            ),
          ),
        ),
      ),
    );
  }

  /// The second line under a row's name, or null for a row that needs none.
  String? _sectionSubtitle(HomeSectionConfig section) {
    if (section.isPluginDynamic) return _pluginSubtitle(section);
    if (section.type == HomeSectionType.newForYou) {
      return kNewForYouSettingsSubtitle;
    }
    if (_isAudioSectionType(section.type)) return 'Audio row';
    // Rule 13 (plain-words pass 2026-09-25): the row is named for what it
    // shows, not for the service behind it. It used to read "Seerr Discovery Rows".
    if (_isSeerrSectionType(section.type)) return 'Discover row';
    if (_isImdbSectionType(section.type)) return 'IMDb List';
    if (_isTmdbSectionType(section.type)) return 'TMDB Lists';
    return null;
  }

  String _pluginSubtitle(HomeSectionConfig section) {
    return switch (section.pluginSource) {
      HomeSectionPluginSource.collections => 'Collections row',
      HomeSectionPluginSource.genres => 'Genres row',
      HomeSectionPluginSource.playlists => 'Playlists row',
      HomeSectionPluginSource.custom => (() {
        Map<String, dynamic> rowConfig = {};
        try {
          rowConfig =
              jsonDecode(section.pluginAdditionalData ?? '{}')
                  as Map<String, dynamic>;
        } catch (_) {}
        final source = rowConfig['source'] as String? ?? 'imdb';
        final type = rowConfig['type'] as String? ?? 'user_list';
        final sourceLabel = switch (source) {
          'imdb' => 'IMDb',
          'tmdb' => 'TMDB',
          'letterboxd' => 'Letterboxd',
          'mdblist' => 'MDBList',
          _ => source.toUpperCase(),
        };
        final typeLabel = switch (type) {
          'user_list' => 'Custom List',
          'watchlist' => 'Watchlist',
          'films' => 'Films',
          'awards_events' => 'Awards/Events',
          'movie_collection' => 'Movie Collection',
          _ => type,
        };
        return '$sourceLabel $typeLabel';
      })(),
    };
  }
}

class _DiscoveredCollectionRow {
  final String id;
  final String name;

  const _DiscoveredCollectionRow({required this.id, required this.name});
}

class _DiscoveredGenreRow {
  final String id;
  final String name;

  const _DiscoveredGenreRow({required this.id, required this.name});
}

class _DiscoveredPlaylistRow {
  final String id;
  final String name;

  const _DiscoveredPlaylistRow({required this.id, required this.name});
}

class _HomeSectionTile extends StatefulWidget {
  final FocusNode focusNode;
  final HomeSectionType type;
  final String label;
  final String? subtitle;
  final bool enabled;
  final bool isFirst;
  final bool isLast;
  final bool autofocus;
  final bool isEmpty;
  final ValueChanged<bool> onToggle;
  final VoidCallback onMoveUp;
  final VoidCallback onMoveDown;

  const _HomeSectionTile({
    super.key,
    required this.focusNode,
    required this.type,
    required this.label,
    this.subtitle,
    required this.enabled,
    required this.isFirst,
    required this.isLast,
    this.autofocus = false,
    this.isEmpty = false,
    required this.onToggle,
    required this.onMoveUp,
    required this.onMoveDown,
  });

  @override
  State<_HomeSectionTile> createState() => _HomeSectionTileState();
}

class _HomeSectionTileState extends State<_HomeSectionTile> {
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _focused = widget.focusNode.hasFocus;
  }

  @override
  void didUpdateWidget(covariant _HomeSectionTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    final hasFocus = widget.focusNode.hasFocus;
    if (_focused != hasFocus) {
      _focused = hasFocus;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: widget.focusNode,
      autofocus: widget.autofocus,
      canRequestFocus: true,
      onFocusChange: (f) {
        if (_focused != f && mounted) {
          setState(() => _focused = f);
        }
        if (f) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted || !_focused) return;
            _scrollRowIntoView(context);
          });
        }
      },
      onKeyEvent: (node, event) {
        if (event is! KeyDownEvent) return KeyEventResult.ignored;
        if (event.logicalKey == LogicalKeyboardKey.arrowLeft &&
            !widget.isFirst) {
          widget.onMoveUp();
          return KeyEventResult.handled;
        }
        if (event.logicalKey == LogicalKeyboardKey.arrowRight &&
            !widget.isLast) {
          widget.onMoveDown();
          return KeyEventResult.handled;
        }
        if (event.logicalKey == LogicalKeyboardKey.select ||
            event.logicalKey == LogicalKeyboardKey.enter) {
          if (!widget.isEmpty) {
            widget.onToggle(!widget.enabled);
          }
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: Padding(
        padding: _kHomeSectionTileOuterPadding,
        child: Opacity(
          opacity: widget.isEmpty ? 0.45 : 1.0,
          // The frame every settings row uses: lift, illumination, the lift
          // shadow and the viewer's ring only when one is wanted. This row
          // used to fill solid white with black text and an accent edge and
          // glow drawn whether or not a ring was wanted.
          child: settingsTileFocusFrame(
            context,
            focused: _focused,
            maxGrowth: _kHomeSectionTileOuterPadding.left,
            child: Material(
              type: MaterialType.transparency,
              child: _HomeSectionRowContent(
                label: widget.label,
                subtitle: widget.subtitle,
                enabled: widget.enabled,
                isEmpty: widget.isEmpty,
                focused: _focused,
                showLeftArrow: !widget.isFirst,
                showRightArrow: !widget.isLast,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// What a home row shows on a TV: its check box, name, "Empty" tag, second
/// line and the left and right arrows that move it. Light on every state; the
/// frame around it carries focus.
class _HomeSectionRowContent extends StatelessWidget {
  const _HomeSectionRowContent({
    required this.label,
    required this.subtitle,
    required this.enabled,
    required this.isEmpty,
    required this.focused,
    required this.showLeftArrow,
    required this.showRightArrow,
  });

  final String label;
  final String? subtitle;
  final bool enabled;
  final bool isEmpty;
  final bool focused;
  final bool showLeftArrow;
  final bool showRightArrow;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final arrowColor = AppColorScheme.onSurface.withValues(alpha: 0.7);
    return ListTile(
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      contentPadding: _kHomeSectionTileContentPadding,
      minLeadingWidth: 44,
      horizontalTitleGap: 14,
      leading: buildSettingsLeadingIconShell(
        context,
        icon: Icon(
          (enabled && !isEmpty)
              ? Icons.check_box
              : Icons.check_box_outline_blank,
        ),
        focused: focused,
        iconColor: AppColorScheme.onSurface.withValues(alpha: 0.78),
      ),
      title: Row(
        children: [
          // Flexible, or a long row name pushes past the tile at the panel
          // widths a TV gives this list (measured: 31 px over at normal text,
          // 60 px at the largest size).
          Flexible(
            child: Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: _rowTitleStyle(color: AppColorScheme.onSurface),
            ),
          ),
          if (isEmpty) ...[const SizedBox(width: 8), _emptyBadge(l10n.empty)],
        ],
      ),
      subtitle: subtitle == null
          ? null
          : Text(subtitle!, style: _rowSubtitleStyle()),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showLeftArrow)
            Icon(Icons.arrow_left, size: 18, color: arrowColor),
          if (showRightArrow)
            Icon(Icons.arrow_right, size: 18, color: arrowColor),
        ],
      ),
    );
  }
}
