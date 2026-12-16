/// The Row Toggles switches and the Home sections they stand for.
///
/// Settings audit 2026-11-21 (B #3, #4). Home shows a section only when its
/// section is on AND its switch is on (home_view_model.dart, the visible
/// filter), but the switches for Favorites, Collections, Genres, Playlists
/// and Audio wrote only themselves, so turning one on added nothing to Home;
/// and Rewatch and Since You Watched start on while their sections start
/// off, so the switch said on and Home showed nothing.
///
/// Two rules fix both, the same way the Studios switch already worked:
///  * turning a switch on with none of its sections on turns its sections
///    on (adding any the saved layout does not have yet, at the end);
///  * a switch that is on while none of its sections is on is put off when
///    the page opens, because that is what Home already shows. Nothing on
///    Home changes either way.
library;

import 'home_section_config.dart';
import 'preference_constants.dart';
import 'user_preferences.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';

/// The switches on the Row Toggles page that stand for Home sections.
/// Studios keeps its own handler (one section, always written).
enum HomeRowToggle {
  favorites,
  collections,
  genres,
  playlists,
  audio,
  rewatch,
  sinceYouWatched,
}

const _favorites = {
  HomeSectionType.favoriteMovies,
  HomeSectionType.favoriteSeries,
  HomeSectionType.favoriteEpisodes,
  HomeSectionType.favoritePeople,
  HomeSectionType.favoriteArtists,
  HomeSectionType.favoriteMusicVideos,
  HomeSectionType.favoriteAlbums,
  HomeSectionType.favoriteSongs,
};

const _sinceYouWatched = [
  HomeSectionType.sinceYouWatched1,
  HomeSectionType.sinceYouWatched2,
  HomeSectionType.sinceYouWatched3,
  HomeSectionType.sinceYouWatched4,
  HomeSectionType.sinceYouWatched5,
];

extension HomeRowToggleSections on HomeRowToggle {
  Preference<bool> get preference => switch (this) {
    HomeRowToggle.favorites => UserPreferences.displayFavoritesRows,
    HomeRowToggle.collections => UserPreferences.displayCollectionsRows,
    HomeRowToggle.genres => UserPreferences.displayGenresRows,
    HomeRowToggle.playlists => UserPreferences.displayPlaylistsRows,
    HomeRowToggle.audio => UserPreferences.displayAudioRows,
    HomeRowToggle.rewatch => UserPreferences.displayRewatchRow,
    HomeRowToggle.sinceYouWatched => UserPreferences.displaySinceYouWatchedRows,
  };

  /// Every built-in section the switch governs (Home's own filter).
  Set<HomeSectionType> get sections => switch (this) {
    HomeRowToggle.favorites => _favorites,
    HomeRowToggle.collections => const {HomeSectionType.collections},
    HomeRowToggle.genres => const {HomeSectionType.genres},
    HomeRowToggle.playlists => const {HomeSectionType.playlists},
    HomeRowToggle.audio => const {
      HomeSectionType.audioArtists,
      HomeSectionType.audioAlbums,
      HomeSectionType.audioPlaylists,
    },
    HomeRowToggle.rewatch => const {HomeSectionType.rewatch},
    HomeRowToggle.sinceYouWatched => _sinceYouWatched.toSet(),
  };

  /// The plugin rows the switch governs too, if any.
  HomeSectionPluginSource? get pluginSource => switch (this) {
    HomeRowToggle.collections => HomeSectionPluginSource.collections,
    HomeRowToggle.genres => HomeSectionPluginSource.genres,
    HomeRowToggle.playlists => HomeSectionPluginSource.playlists,
    _ => null,
  };

  /// What turning the switch on with none of its sections on turns on.
  /// Favorites: films and shows, the two every library has (eight rows at
  /// once would bury Home). Since You Watched: as many as its number of
  /// rows.
  List<HomeSectionType> sectionsToStart({int sinceYouWatchedRows = 1}) =>
      switch (this) {
        HomeRowToggle.favorites => const [
          HomeSectionType.favoriteMovies,
          HomeSectionType.favoriteSeries,
        ],
        HomeRowToggle.sinceYouWatched =>
          _sinceYouWatched.take(sinceYouWatchedRows.clamp(1, 5)).toList(),
        _ => sections.toList(),
      };
}

/// Whether any section [toggle] governs is on in [configs].
bool homeRowToggleHasSection(
  HomeRowToggle toggle,
  List<HomeSectionConfig> configs,
) {
  final source = toggle.pluginSource;
  return configs.any(
    (c) =>
        c.enabled &&
        ((c.isBuiltin && toggle.sections.contains(c.type)) ||
            (source != null &&
                c.isPluginDynamic &&
                c.pluginSource == source)),
  );
}

/// [configs] with [toggle]'s starting sections on, when none of its
/// sections is on; null when there is nothing to change.
List<HomeSectionConfig>? homeSectionsForToggleOn(
  HomeRowToggle toggle,
  List<HomeSectionConfig> configs, {
  int sinceYouWatchedRows = 1,
}) {
  if (homeRowToggleHasSection(toggle, configs)) return null;
  final next = List<HomeSectionConfig>.of(configs);
  var order = next.fold<int>(-1, (m, c) => c.order > m ? c.order : m) + 1;
  for (final type in toggle.sectionsToStart(
    sinceYouWatchedRows: sinceYouWatchedRows,
  )) {
    final at = next.indexWhere((c) => c.isBuiltin && c.type == type);
    if (at >= 0) {
      next[at] = next[at].copyWith(enabled: true);
    } else {
      next.add(HomeSectionConfig(type: type, enabled: true, order: order++));
    }
  }
  return next;
}

/// Puts off every switch that is on while none of its sections is on (see
/// the library note). Returns the switches it put off.
Future<List<HomeRowToggle>> reconcileHomeRowToggles(
  UserPreferences prefs,
) async {
  final configs = prefs.homeSectionsConfig;
  final changed = <HomeRowToggle>[];
  for (final toggle in HomeRowToggle.values) {
    if (prefs.get(toggle.preference) &&
        !homeRowToggleHasSection(toggle, configs)) {
      await prefs.set(toggle.preference, false);
      changed.add(toggle);
    }
  }
  return changed;
}
