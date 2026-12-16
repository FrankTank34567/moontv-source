import 'dart:convert';
import 'preference_constants.dart';

/// Categorizes a [HomeSectionConfig].
///
/// `builtin` entries map to a [HomeSectionType] handled natively by the app.
/// `pluginDynamic` entries are dynamic rows discovered from a third-party
/// Jellyfin plugin and are scoped to a specific server. The originating
/// plugin is identified by [HomeSectionPluginSource].
enum HomeSectionKind {
  builtin('builtin'),
  pluginDynamic('pluginDynamic');

  const HomeSectionKind(this.serializedName);
  final String serializedName;

  static HomeSectionKind fromSerialized(String? value) {
    for (final v in HomeSectionKind.values) {
      if (v.serializedName == value) return v;
    }
    return HomeSectionKind.builtin;
  }
}

/// Identifies which third-party plugin produced a `pluginDynamic` entry so
/// row loading can dispatch to the correct backend.
enum HomeSectionPluginSource {
  collections('collections'),

  genres('genres'),

  playlists('playlists'),

  custom('custom');

  const HomeSectionPluginSource(this.serializedName);
  final String serializedName;

  static HomeSectionPluginSource fromSerialized(String? value) {
    for (final v in HomeSectionPluginSource.values) {
      if (v.serializedName == value) return v;
    }
    return HomeSectionPluginSource.collections;
  }
}

class HomeSectionConfig {
  final HomeSectionKind kind;
  final HomeSectionType type;
  final bool enabled;
  final int order;

  // pluginDynamic-only fields. Always null for builtin entries.
  final String? serverId;
  final String? pluginSection;
  final String? pluginAdditionalData;
  final String? pluginDisplayText;
  final HomeSectionPluginSource pluginSource;

  const HomeSectionConfig({
    this.kind = HomeSectionKind.builtin,
    this.type = HomeSectionType.none,
    this.enabled = true,
    this.order = 0,
    this.serverId,
    this.pluginSection,
    this.pluginAdditionalData,
    this.pluginDisplayText,
    this.pluginSource = HomeSectionPluginSource.collections,
  });

  factory HomeSectionConfig.pluginDynamic({
    required String serverId,
    required String pluginSection,
    String? pluginAdditionalData,
    String? pluginDisplayText,
    bool enabled = true,
    int order = 0,
    HomeSectionPluginSource pluginSource = HomeSectionPluginSource.collections,
  }) => HomeSectionConfig(
    kind: HomeSectionKind.pluginDynamic,
    type: HomeSectionType.none,
    enabled: enabled,
    order: order,
    serverId: serverId,
    pluginSection: pluginSection,
    pluginAdditionalData: pluginAdditionalData,
    pluginDisplayText: pluginDisplayText,
    pluginSource: pluginSource,
  );

  /// Reads one section. A field of the wrong type is treated as absent
  /// rather than thrown on: this runs on layouts pushed from the server as
  /// well as on the local store, and one odd row must not take the whole
  /// layout down with it.
  factory HomeSectionConfig.fromJson(Map<String, dynamic> json) {
    String? str(String key) {
      final v = json[key];
      return v is String ? v : null;
    }

    final kindRaw = str('kind');
    final kind = kindRaw == null
        ? HomeSectionKind.builtin
        : HomeSectionKind.fromSerialized(kindRaw);
    final typeName = str('type') ?? 'none';
    final pluginSource = HomeSectionPluginSource.fromSerialized(
      str('pluginSource'),
    );
    final enabled = json['enabled'];
    final order = json['order'];
    return HomeSectionConfig(
      kind: kind,
      type: HomeSectionType.fromSerialized(typeName),
      enabled: enabled is bool ? enabled : true,
      order: order is int ? order : (order is num ? order.toInt() : 0),
      serverId: _normalizedServerId(json['serverId']?.toString(), pluginSource),
      pluginSection: str('pluginSection'),
      pluginAdditionalData: str('pluginAdditionalData'),
      pluginDisplayText: str('pluginDisplayText'),
      pluginSource: pluginSource,
    );
  }

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{
      'type': type.serializedName,
      'enabled': enabled,
      'order': order,
    };
    if (kind != HomeSectionKind.builtin) {
      json['kind'] = kind.serializedName;
      json['pluginSource'] = pluginSource.serializedName;
      if (serverId != null) json['serverId'] = serverId;
      if (pluginSection != null) json['pluginSection'] = pluginSection;
      if (pluginAdditionalData != null) {
        json['pluginAdditionalData'] = pluginAdditionalData;
      }
      if (pluginDisplayText != null) {
        json['pluginDisplayText'] = pluginDisplayText;
      }
    }
    return json;
  }

  HomeSectionConfig copyWith({
    HomeSectionKind? kind,
    HomeSectionType? type,
    bool? enabled,
    int? order,
    String? serverId,
    String? pluginSection,
    String? pluginAdditionalData,
    String? pluginDisplayText,
    HomeSectionPluginSource? pluginSource,
  }) => HomeSectionConfig(
    kind: kind ?? this.kind,
    type: type ?? this.type,
    enabled: enabled ?? this.enabled,
    order: order ?? this.order,
    serverId: serverId ?? this.serverId,
    pluginSection: pluginSection ?? this.pluginSection,
    pluginAdditionalData: pluginAdditionalData ?? this.pluginAdditionalData,
    pluginDisplayText: pluginDisplayText ?? this.pluginDisplayText,
    pluginSource: pluginSource ?? this.pluginSource,
  );

  /// Custom rows belong to no server, and an empty serverId coming back from a saved
  /// layout would give the same row a second identity, so both ends use this placeholder.
  static String? _normalizedServerId(
    String? serverId,
    HomeSectionPluginSource source,
  ) =>
      (serverId == null || serverId.isEmpty) &&
              source == HomeSectionPluginSource.custom
          ? 'custom'
          : serverId;

  /// Stable identifier suitable for use as a row id / list key. Plugin
  /// entries combine the originating plugin, server, section and additional
  /// data so multiple instances of the same section can coexist.
  String get stableId {
    if (kind == HomeSectionKind.pluginDynamic) {
      final effectiveServerId =
          _normalizedServerId(serverId, pluginSource) ?? '';
      return 'pluginDynamic:${pluginSource.serializedName}:$effectiveServerId:${pluginSection ?? ''}:${pluginAdditionalData ?? ''}';
    }
    return 'builtin:${type.serializedName}';
  }

  bool get isBuiltin => kind == HomeSectionKind.builtin;
  bool get isPluginDynamic => kind == HomeSectionKind.pluginDynamic;

  static List<HomeSectionConfig> defaults() => const [
    // Live sports first (the owner, 2026-10-17: "ensure live sports are first";
    // then "make it [a selectable row]"). A normal row: switched off or
    // moved like any other, and absent while no game is on or coming.
    HomeSectionConfig(
      type: HomeSectionType.liveSports,
      enabled: true,
      order: -2,
    ),
    // The merged row sits above My Media because it is the answer to the one
    // question a viewer sitting down actually has. It is a normal row: it can
    // be switched off, moved, or emptied, and when it has nothing to say it is
    // absent rather than empty.
    HomeSectionConfig(
      type: HomeSectionType.startWatching,
      enabled: true,
      order: -1,
    ),
    HomeSectionConfig(
      type: HomeSectionType.libraryTilesSmall,
      enabled: true,
      order: 0,
    ),
    HomeSectionConfig(type: HomeSectionType.resume, enabled: true, order: 1),
    HomeSectionConfig(type: HomeSectionType.nextUp, enabled: true, order: 2),
    // "New for you" (the owner, 2026-11-23): Recordings and Recently Added in one
    // row, on in a new layout in Recently Added's old place. Added to a
    // layout saved before it, it comes in switched off (below).
    HomeSectionConfig(
      type: HomeSectionType.newForYou,
      enabled: true,
      order: 3,
    ),
    HomeSectionConfig(
      type: HomeSectionType.latestMedia,
      enabled: false,
      order: 3,
    ),
    HomeSectionConfig(
      type: HomeSectionType.recentlyReleased,
      enabled: false,
      order: 4,
    ),
    HomeSectionConfig(type: HomeSectionType.liveTv, enabled: false, order: 5),
    HomeSectionConfig(
      type: HomeSectionType.libraryButtons,
      enabled: false,
      order: 6,
    ),
    HomeSectionConfig(
      type: HomeSectionType.resumeAudio,
      enabled: false,
      order: 7,
    ),
    HomeSectionConfig(
      type: HomeSectionType.resumeBook,
      enabled: false,
      order: 8,
    ),
    HomeSectionConfig(
      type: HomeSectionType.activeRecordings,
      enabled: false,
      order: 9,
    ),
    HomeSectionConfig(
      type: HomeSectionType.collections,
      enabled: false,
      order: 10,
    ),
    HomeSectionConfig(
      type: HomeSectionType.favoriteMovies,
      enabled: false,
      order: 11,
    ),
    HomeSectionConfig(
      type: HomeSectionType.favoriteSeries,
      enabled: false,
      order: 12,
    ),
    HomeSectionConfig(
      type: HomeSectionType.favoriteEpisodes,
      enabled: false,
      order: 13,
    ),
    HomeSectionConfig(
      type: HomeSectionType.favoritePeople,
      enabled: false,
      order: 14,
    ),
    HomeSectionConfig(
      type: HomeSectionType.favoriteArtists,
      enabled: false,
      order: 15,
    ),
    HomeSectionConfig(
      type: HomeSectionType.favoriteMusicVideos,
      enabled: false,
      order: 16,
    ),
    HomeSectionConfig(
      type: HomeSectionType.favoriteAlbums,
      enabled: false,
      order: 17,
    ),
    HomeSectionConfig(
      type: HomeSectionType.favoriteSongs,
      enabled: false,
      order: 18,
    ),
    HomeSectionConfig(type: HomeSectionType.genres, enabled: false, order: 19),
    HomeSectionConfig(
      type: HomeSectionType.playlists,
      enabled: false,
      order: 20,
    ),
    HomeSectionConfig(
      type: HomeSectionType.studios,
      enabled: false,
      order: 21,
    ),
    HomeSectionConfig(
      type: HomeSectionType.seerrShortcuts,
      enabled: false,
      order: 22,
    ),
    HomeSectionConfig(
      type: HomeSectionType.seerrRecentRequests,
      enabled: false,
      order: 21,
    ),
    HomeSectionConfig(
      type: HomeSectionType.seerrWatchlist,
      enabled: false,
      order: 22,
    ),
    HomeSectionConfig(
      type: HomeSectionType.seerrRecentlyAdded,
      enabled: false,
      order: 23,
    ),
    HomeSectionConfig(
      type: HomeSectionType.seerrPopularMovies,
      // Off by default since 2026-11-22 (the owner, design drift review M4: one
      // Discover row, Trending, on Home; the rest can be turned on in Home
      // rows). A refused profile never sees it (DiscoverAccess).
      enabled: false,
      order: 24,
    ),
    HomeSectionConfig(
      type: HomeSectionType.seerrUpcomingMovies,
      // Off by default since 2026-11-22 (the owner, design drift review M4: one
      // Discover row, Trending, on Home; the rest can be turned on in Home
      // rows). A refused profile never sees it (DiscoverAccess).
      enabled: false,
      order: 25,
    ),
    HomeSectionConfig(
      type: HomeSectionType.seerrPopularSeries,
      // Off by default since 2026-11-22 (the owner, design drift review M4: one
      // Discover row, Trending, on Home; the rest can be turned on in Home
      // rows). A refused profile never sees it (DiscoverAccess).
      enabled: false,
      order: 26,
    ),
    HomeSectionConfig(
      type: HomeSectionType.seerrUpcomingSeries,
      // Off by default since 2026-11-22 (the owner, design drift review M4: one
      // Discover row, Trending, on Home; the rest can be turned on in Home
      // rows). A refused profile never sees it (DiscoverAccess).
      enabled: false,
      order: 27,
    ),
    HomeSectionConfig(
      type: HomeSectionType.seerrTrending,
      // Discover, on for adults (the owner 2026-10-24): the one Discover row on
      // Home since 2026-11-22. A refused profile never sees it
      // (DiscoverAccess), whatever its layout says.
      enabled: true,
      order: 28,
    ),
    HomeSectionConfig(
      type: HomeSectionType.seerrMovieGenres,
      enabled: false,
      order: 29,
    ),
    HomeSectionConfig(
      type: HomeSectionType.seerrStudios,
      enabled: false,
      order: 30,
    ),
    HomeSectionConfig(
      type: HomeSectionType.seerrSeriesGenres,
      enabled: false,
      order: 31,
    ),
    HomeSectionConfig(
      type: HomeSectionType.seerrNetworks,
      enabled: false,
      order: 32,
    ),
    HomeSectionConfig(
      type: HomeSectionType.radarrCalendar,
      enabled: false,
      order: 38,
    ),
    HomeSectionConfig(
      type: HomeSectionType.sonarrCalendar,
      enabled: false,
      order: 39,
    ),
    // These carry a toggle preference too, but they still need a section entry.
    // Without one there was nowhere for turning the row off to persist, so the
    // next sync kept bringing it back.
    HomeSectionConfig(
      type: HomeSectionType.sinceYouWatched1,
      enabled: false,
      order: 40,
    ),
    HomeSectionConfig(
      type: HomeSectionType.sinceYouWatched2,
      enabled: false,
      order: 41,
    ),
    HomeSectionConfig(
      type: HomeSectionType.sinceYouWatched3,
      enabled: false,
      order: 42,
    ),
    HomeSectionConfig(
      type: HomeSectionType.sinceYouWatched4,
      enabled: false,
      order: 43,
    ),
    HomeSectionConfig(
      type: HomeSectionType.sinceYouWatched5,
      enabled: false,
      order: 44,
    ),
    HomeSectionConfig(
      type: HomeSectionType.rewatch,
      enabled: false,
      order: 45,
    ),
    // "Because you watched" (2026-10-24). Off here, like Since you watched:
    // the recommended Home switches it on for an adult, after Since you
    // watched (recommended_home.dart); the row is absent whenever the server
    // has no list for the person (Ready false, or nothing in it).
    HomeSectionConfig(
      type: HomeSectionType.becauseYouWatched,
      enabled: false,
      order: 46,
    ),
  ];

  static bool isSupportedJson(Map<String, dynamic> json) {
    if (json['kind'] != HomeSectionKind.pluginDynamic.serializedName) return true;
    final source = json['pluginSource'] as String?;
    return HomeSectionPluginSource.values.any((s) => s.serializedName == source);
  }

  static List<HomeSectionConfig> fromJsonString(String jsonString) {
    if (jsonString.isEmpty) return defaults();
    try {
      final list = jsonDecode(jsonString) as List;
      final parsed = <HomeSectionConfig>[];
      for (final e in list) {
        if (e is Map<String, dynamic> && isSupportedJson(e)) {
          final cfg = HomeSectionConfig.fromJson(e);
          if (cfg.isBuiltin && cfg.type == HomeSectionType.none) {
            continue;
          }
          parsed.add(cfg);
        }
      }
      return _appendMissingBuiltins(parsed);
    } catch (_) {
      return defaults();
    }
  }

  /// Adds any built-in sections missing from a user's saved config, like the
  /// Seerr watchlist, so they show up without needing a reset. New sections
  /// keep their default enabled state and go at the end to keep the user's
  /// existing order.
  static List<HomeSectionConfig> _appendMissingBuiltins(
    List<HomeSectionConfig> parsed,
  ) {
    final presentTypes = parsed
        .where((c) => c.isBuiltin)
        .map((c) => c.type)
        .toSet();
    final merged = List<HomeSectionConfig>.of(parsed);
    var order = parsed.fold<int>(-1, (m, c) => c.order > m ? c.order : m) + 1;
    for (final def in defaults()) {
      if (!def.isBuiltin || presentTypes.contains(def.type)) continue;
      // Live sports goes above everything, switched on, once the rest is in
      // place (below): an existing layout gets it at the top.
      if (def.type == HomeSectionType.liveSports) continue;
      // One carve-out from "new sections go at the end". The merged row is
      // only the answer to "what would you like to watch now" if it is the
      // first thing on the screen; appended to the bottom of an existing
      // layout it would be a row nobody scrolls to. It goes above whatever is
      // currently first, and a household that does not want it switches it off
      // or drags it like any other row.
      if (def.type == HomeSectionType.startWatching) {
        final lowest = parsed.fold<int>(0, (m, c) => c.order < m ? c.order : m);
        merged.insert(0, def.copyWith(order: lowest - 1));
        continue;
      }
      // "New for you" joins a saved layout switched off: a person who
      // arranged their own rows keeps their Recordings and Recently Added,
      // and can turn this one on in Home rows. An untouched recommended
      // Home gets it on, once (applyNewForYouOnce, recommended_home.dart).
      if (def.type == HomeSectionType.newForYou) {
        merged.add(def.copyWith(enabled: false, order: order++));
        continue;
      }
      merged.add(def.copyWith(order: order++));
    }
    // Migration (the owner, 2026-10-17): a layout saved before Live sports existed
    // gets it at the very top, switched on; the household moves or switches
    // it off like any other row, and that choice is then kept.
    if (!presentTypes.contains(HomeSectionType.liveSports)) {
      final lowest = merged.fold<int>(0, (m, c) => c.order < m ? c.order : m);
      merged.insert(
        0,
        const HomeSectionConfig(type: HomeSectionType.liveSports, enabled: true)
            .copyWith(order: lowest - 1),
      );
    }
    return merged;
  }

  static String toJsonString(List<HomeSectionConfig> configs) =>
      jsonEncode(configs.map((c) => c.toJson()).toList());
}
