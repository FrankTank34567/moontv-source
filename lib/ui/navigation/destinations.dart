import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import '../../playback/live_tv_last_channel_store.dart';
import '../../util/platform_detection.dart';
import '../../util/mtv_probe.dart';
import 'route_stack.dart';

extension NavigationX on BuildContext {
  void popOrHome() {
    final router = GoRouter.of(this);

    if (!mounted) return;

    if (router.canPop()) {
      try {
        router.pop();
        return;
      } catch (_) {}
    }
    router.go(Destinations.home);
  }

  void navigateTopLevel(String route) {
    final router = GoRouter.of(this);
    if (!mounted) return;
    mtvProbe('MTV-NAV navigateTopLevel($route) from '
        '${router.routerDelegate.currentConfiguration.uri}');

    if (PlatformDetection.isWeb) {
      router.go(route);
      return;
    }
    router.push(route);
  }

  /// Opens the guide with Live TV underneath it, always.
  ///
  /// the owner, 2026-09-07: "the interface should go home-livetv-guide, so back
  /// always goes to Live TV so the user isnt jarred by continuity that doesnt
  /// match" -- and, about the nav button that jumps straight to the guide,
  /// "the exception is the button that goes straight to the guide, but even
  /// there a back command should go to live tv."
  ///
  /// So the guide is never a top-level destination. Reached from anywhere that
  /// is not already Live TV, this seats the remembered channel beneath it
  /// first, giving the stack home -> Live TV -> guide. Back then leaves the
  /// guide onto live video, and Back again goes home.
  ///
  /// The player route is pushed, not tuned here: it is the app's only tuning
  /// path and it stops and closes the previous session before starting
  /// another, so this cannot hold a second tuner.
  ///
  /// Cold start with no remembered channel is the one case that stays flat --
  /// there is no Live TV to go back TO, and inventing one would tune a channel
  /// the viewer did not ask for.
  void navigateToGuide() {
    final router = GoRouter.of(this);
    if (!mounted) return;

    // The page on top, pushed pages included: live television is pushed over
    // whatever it was opened from, and the uri stays there.
    final location = topRouteLocation(router.routerDelegate.currentConfiguration);
    final alreadyInLiveTv = location.startsWith(Destinations.liveTv) &&
        location != Destinations.liveTvGuide;

    if (PlatformDetection.isWeb) {
      router.go(Destinations.liveTvGuide);
      return;
    }

    if (alreadyInLiveTv) {
      // Tells the router to build a non-opaque page, so the picture and the
      // live overlay host underneath stay composited behind the guide.
      router.push(Destinations.liveTvGuide, extra: {'overPlayer': true});
      return;
    }

    final channelId = LiveTvLastChannelStore.channelId;
    if (channelId != null) {
      router.push(Destinations.liveTvResumeChannel(channelId));
    }
    router.push(Destinations.liveTvGuide);
  }
}

class Destinations {
  const Destinations._();

  // Auth
  static const startup = '/';
  static const serverSelect = '/server-select';
  static const embyConnect = '/emby-connect';
  static const webDiagnostics = '/_diag';

  static String webDiagnosticsRoute({
    String? reason,
    String? targetUrl,
    String? detail,
  }) {
    final trimmedDetail = (detail ?? '').trim();
    final safeDetail = trimmedDetail.length > 220
        ? '${trimmedDetail.substring(0, 220)}...'
        : trimmedDetail;

    final params = <String, String>{
      if (reason != null && reason.isNotEmpty) 'reason': reason,
      if (targetUrl != null && targetUrl.isNotEmpty) 'url': targetUrl,
      if (safeDetail.isNotEmpty) 'detail': safeDetail,
    };
    if (params.isEmpty) {
      return webDiagnostics;
    }
    return Uri(path: webDiagnostics, queryParameters: params).toString();
  }

  static const server = '/server';
  static const login = '/login';

  /// First-run setup. Sits between login and home the first time a user lands
  /// on a server, and is reachable again from About afterwards.
  static const setup = '/setup';

  /// The screens shown before a viewer has said who they are.
  ///
  /// ONE LIST, TWO READERS, so they cannot drift apart. The router exempts
  /// exactly these paths from the signed-out redirect (`_authRoutes` in
  /// `app_router.dart`), and `navigateWhenReady` holds a pending deep link
  /// until the app is off all of them: a Top Shelf tile must never land the
  /// viewer past a PIN pad or a sign-in they have not finished. [setup] is
  /// deliberately NOT here -- the wizard runs with a signed-in user, and the
  /// router redirects to it -- but a deep link waits for that too, which is
  /// why the link's own test names both.
  static const preSignInRoutes = <String>{
    startup,
    serverSelect,
    embyConnect,
    webDiagnostics,
    server,
    login,
  };

  // General
  static const home = '/home';
  static const search = '/search';

  /// The phone and tablet Downloads screen (DOWNLOADS-2026-10-10 section 5).
  static const downloads = '/downloads';
  static const unifiedSearchAction = '/search/keep-watching';

  static String unifiedSearchActionWith(String query) =>
      '$unifiedSearchAction?query=${Uri.encodeComponent(query)}';

  // Browsing
  /// Every library as a list of rows. Reached from the main menu that comes
  /// down over a player, which has no toolbar dropdown or bottom sheet to
  /// offer; the shipped nav surfaces keep their own fan-outs.
  static const libraries = '/libraries';
  static const libraryBrowse = '/library/:libraryId';
  static const allGenres = '/genres';
  static const allFavorites = '/favorites';
  static const folderView = '/folders';
  static const folderBrowse = '/folder/:folderId';
  static const collectionBrowse = '/collection/:collectionId';
  static const libraryViewRoute = '/library-view/:libraryId';
  static const musicBrowse = '/music/:libraryId';
  static const bookBrowse = '/books/:libraryId';
  static const genreBrowse = '/genre/:genreName';
  static const studioBrowse = '/studio/:studioName';

  // Item details
  static const itemDetail = '/item/:itemId';

  // Games
  static const gameLibrary = '/games/:libraryId';
  static const gameSystem = '/games/:libraryId/system/:systemId';
  static const gameDetail = '/game/:libraryId/:gameId';
  static const gamePlayer = '/game-player/:libraryId/:gameId';

  // Live TV
  static const liveTv = '/live-tv';
  static const liveTvGuide = '/live-tv/guide';
  static const liveTvRecordings = '/live-tv/recordings';

  /// The schedule: the Recordings screen, opened on its Schedule tab. There is
  /// one Schedule in the app (the owner, 2026-09-26), so this is a tab of
  /// Recordings and not a screen of its own; `/live-tv/schedule`, where the
  /// standalone screen used to be, leads here.
  static const liveTvSchedule = '$liveTvRecordings?tab=schedule';
  static const liveTvSeriesRecordings = '/live-tv/series-recordings';
  static const liveTvPlayer = '/live-tv/player';

  /// The Recording Manager: every standing rule and request, with delete
  /// and priority, so the TV app is sufficient on its own. (The route path
  /// keeps its historical name; only the user-visible title changed.)
  static const liveTvWatchingFor = '/live-tv/watching-for';

  /// Your Suggestions: everything the app has worked out about what gets
  /// watched here, and the controls to correct it, turn it off, or clear it.
  /// Sits beside the Recording Manager because the pair answer the same
  /// question -- what is this thing doing on my behalf, and how do I change it.
  static const liveTvLearnedTaste = '/live-tv/suggestions';

  /// Recently Deleted as its own screen, beside the Recording Manager on the
  /// Recordings page (the owner 2026-11-07).
  static const liveTvRecentlyDeleted = '/live-tv/recently-deleted';

  // Playback
  static const videoPlayer = '/player/video';
  static const externalPlayer = '/player/external';
  static const audioPlayer = '/player/audio';
  static const bookReader = '/player/book/:itemId';
  static const photoPlayer = '/player/photo/:itemId';
  static const trailerPlayer = '/player/trailer';
  static const nextUp = '/player/next-up/:itemId';
  static const stillWatching = '/player/still-watching/:itemId';

  // Admin
  static const admin = '/admin';
  static const adminUsers = '/admin/users';
  static const adminUsersAdd = '/admin/users/add';
  static const adminUsersEdit = '/admin/users/:userId';
  static const adminLibraries = '/admin/libraries';
  static const adminLibrariesAdd = '/admin/libraries/add';
  static const adminLibrariesEdit = '/admin/libraries/:libraryId';
  static const adminSettings = '/admin/settings';
  static const adminSettingsDisplay = '/admin/settings/display';
  static const adminSettingsMetadata = '/admin/settings/metadata';
  static const adminSettingsNfo = '/admin/settings/nfo';
  static const adminSettingsPlayback = '/admin/settings/playback';
  static const adminSettingsResume = '/admin/settings/resume';
  static const adminSettingsStreaming = '/admin/settings/streaming';
  static const adminSettingsTrickplay = '/admin/settings/trickplay';
  static const adminSettingsNetworking = '/admin/settings/networking';
  static const adminSettingsBranding = '/admin/settings/branding';
  static const adminTasks = '/admin/tasks';
  static const adminTasksDetail = '/admin/tasks/:taskId';
  static const adminPlugins = '/admin/plugins';
  static const adminPluginsDetail = '/admin/plugins/:pluginId';
  static const adminRepositories = '/admin/repositories';
  static const adminActivity = '/admin/activity';
  static const adminDevices = '/admin/devices';
  static const adminKeys = '/admin/keys';
  static const adminBackups = '/admin/backups';
  static const adminLogs = '/admin/logs';
  static const adminLogsFile = '/admin/logs/:fileName';
  static const adminLiveTv = '/admin/live-tv';
  static const adminAnalytics = '/admin/analytics';
  static const adminMetadataEdit = '/admin/metadata/:itemId';

  // Settings
  static const settings = '/settings';

  /// An emergency alert's details, by its lineage (a Top Shelf tile, a
  /// tapped notification; lib/ui/screens/settings/emergency_alert_link_screen.dart).
  static const emergencyAlert = '/alert/:lineage';
  static String emergencyAlertFor(String lineage) => '/alert/$lineage';

  // Seerr
  static const seerrDiscover = '/seerr/discover';
  static const seerrRequests = '/seerr/requests';
  static const seerrBrowse = '/seerr/browse';
  static const seerrMediaDetail = '/seerr/media/:itemId';
  static const seerrPersonDetail = '/seerr/person/:personId';
  static const seerrCollectionDetail = '/seerr/collection/:collectionId';

  static String library(
    String libraryId, {
    List<String>? includeItemTypes,
    bool favorites = false,
    String? serverId,
  }) {
    final base = '/library/$libraryId';
    final params = <String>[];
    if (includeItemTypes != null && includeItemTypes.isNotEmpty) {
      final types = includeItemTypes.map(Uri.encodeComponent).join(',');
      params.add('types=$types');
    }
    if (favorites) params.add('favorites=1');
    if (serverId != null && serverId.isNotEmpty) {
      params.add('serverId=${Uri.encodeQueryComponent(serverId)}');
    }
    if (params.isEmpty) return base;
    return '$base?${params.join('&')}';
  }

  static String libraryView(String libraryId) => '/library-view/$libraryId';
  static String libraryGenresOf(String libraryId) =>
      '/library/$libraryId/genres';
  static String libraryLettersOf(String libraryId) =>
      '/library/$libraryId/letters';
  static String librarySuggestionsOf(String libraryId) =>
      '/library/$libraryId/suggestions';
  /// [seasonContext] names the season the viewer was browsing, which is not
  /// always the item's own season: a special inlined by
  /// DisplaySpecialsWithinSeasons is listed under a regular season while still
  /// living in Specials. Carrying it keeps the episode list and the play queue
  /// on the season that was on screen.
  static String item(
    String itemId, {
    String? serverId,
    bool autoPlay = false,
    String? seasonContext,
  }) {
    final base = '/item/$itemId';
    final params = <String>[
      if (serverId != null) 'serverId=$serverId',
      if (autoPlay) 'autoPlay=true',
      if (seasonContext != null && seasonContext.isNotEmpty)
        'seasonContext=${Uri.encodeQueryComponent(seasonContext)}',
    ];
    return params.isEmpty ? base : '$base?${params.join('&')}';
  }

  static String itemListOf(String itemId) => '/item/$itemId/list';

  // Games
  static String gamesLibrary(String libraryId) =>
      '/games/${Uri.encodeComponent(libraryId)}';
  static String gameSystemOf(
    String libraryId,
    String systemId, {
    String? systemName,
  }) {
    final base =
        '/games/${Uri.encodeComponent(libraryId)}/system/${Uri.encodeComponent(systemId)}';
    final params = <String>[
      if (systemName != null && systemName.isNotEmpty)
        'name=${Uri.encodeQueryComponent(systemName)}',
    ];
    return params.isEmpty ? base : '$base?${params.join('&')}';
  }

  static String gameDetailOf(String libraryId, String gameId) =>
      '/game/${Uri.encodeComponent(libraryId)}/${Uri.encodeComponent(gameId)}';
  static String gamePlayerOf(
    String libraryId,
    String gameId, {
    required String core,
    String? romFileName,
    String? biosId,
    String? name,
    bool startFresh = false,
    bool forceEmulatorJs = false,
  }) {
    final base =
        '/game-player/${Uri.encodeComponent(libraryId)}/${Uri.encodeComponent(gameId)}';
    final params = <String>[
      'core=${Uri.encodeQueryComponent(core)}',
      if (romFileName != null && romFileName.isNotEmpty)
        'romFile=${Uri.encodeQueryComponent(romFileName)}',
      if (biosId != null && biosId.isNotEmpty)
        'bios=${Uri.encodeQueryComponent(biosId)}',
      if (name != null && name.isNotEmpty)
        'name=${Uri.encodeQueryComponent(name)}',
      if (startFresh) 'fresh=1',
      if (forceEmulatorJs) 'backend=emulatorjs',
    ];
    return '$base?${params.join('&')}';
  }

  static String genre(
    String genreName, {
    required String genreId,
    String? parentId,
    String? includeType,
  }) {
    final base = '/genre/${Uri.encodeComponent(genreName)}';
    final params = <String>['genreId=$genreId'];
    if (parentId != null) params.add('parentId=$parentId');
    if (includeType != null) params.add('includeType=$includeType');
    return '$base?${params.join('&')}';
  }

  static String studio(String studioName) =>
      '/studio/${Uri.encodeComponent(studioName)}';

  static String folder(String folderId, {String? serverId}) {
    final base = '/folder/$folderId';
    return serverId != null && serverId.isNotEmpty
        ? '$base?serverId=${Uri.encodeComponent(serverId)}'
        : base;
  }

  static String collection(String collectionId) => '/collection/$collectionId';
  static String musicLibrary(String libraryId) => '/music/$libraryId';
  static String bookLibrary(String libraryId, {String? collectionType}) {
    final base = '/books/$libraryId';
    return collectionType != null && collectionType.isNotEmpty
        ? '$base?collectionType=${Uri.encodeComponent(collectionType)}'
        : base;
  }

  static String photo(String itemId) => '/player/photo/$itemId';
  static String trailer({String? videoId, String? url}) {
    final params = <String, String>{
      if (videoId != null && videoId.isNotEmpty) 'videoId': videoId,
      if (url != null && url.isNotEmpty) 'url': url,
    };
    return Uri(path: trailerPlayer, queryParameters: params).toString();
  }

  static String book(String itemId, {String? serverId}) {
    final base = '/player/book/$itemId';
    return serverId != null
        ? '$base?serverId=${Uri.encodeComponent(serverId)}'
        : base;
  }

  static bool isLiveTvChannelType(String? type) =>
      type == 'TvChannel' || type == 'LiveTvChannel';

  static bool isLiveTvProgramType(String? type) =>
      type == 'Program' || type == 'LiveTvProgram';

  static bool isFolderType(String? type) =>
      type == 'Folder' || type == 'CollectionFolder' || type == 'UserView';

  static String liveTvChannel(String channelId) =>
      '$liveTvPlayer?channelId=${Uri.encodeQueryComponent(channelId)}';

  /// [liveTvChannel] with the loader told to show the guide, rather than an
  /// error, when the id no longer resolves. Used by the Live TV nav entry,
  /// which resumes a remembered channel that the lineup may since have lost;
  /// a viewer who pressed Live TV should never land on a dead end.
  static String liveTvResumeChannel(String channelId) =>
      '${liveTvChannel(channelId)}&fallback=guide';

  /// [liveTvChannel] opened by the app itself after the cold open, behind
  /// Home (`LastChannelBehindHome`; the owner, 2026-10-17: Home first, the last
  /// channel playing behind it): the loader gives it up for plain Home,
  /// never an error or the guide, when the channel is gone, hidden, CALM!,
  /// withheld by the profile's age limit, would take a tuner the house is
  /// using or about to need, or would spend data at a site that counts it;
  /// and the host does the same when it will not play.
  static String liveTvLaunchChannel(String channelId) =>
      '${liveTvChannel(channelId)}&fallback=home';

  /// Whether a player location is [liveTvLaunchChannel]'s.
  static bool isLiveTvLaunch(Uri uri) =>
      uri.path == liveTvPlayer && uri.queryParameters['fallback'] == 'home';

  static String itemOrPhoto(
    String itemId, {
    String? serverId,
    String? type,
    String? channelId,
  }) {
    if (type == 'Photo') return photo(itemId);
    // Channels have no detail screen worth landing on, so go straight to
    // the live player, which resolves the lineup from the id.
    if (isLiveTvChannelType(type)) return liveTvChannel(itemId);
    // A program is only its channel's current airing. Its own id carries no
    // media sources, and asking the server for PlaybackInfo on one fails with
    // a 500, so tune the channel instead.
    if (isLiveTvProgramType(type) && channelId != null && channelId.isNotEmpty) {
      return liveTvChannel(channelId);
    }
    // Folders open their contents rather than a detail screen.
    if (isFolderType(type)) return folder(itemId, serverId: serverId);
    return item(itemId, serverId: serverId);
  }

  static String nextUpFor(String itemId) => '/player/next-up/$itemId';
  static String stillWatchingFor(String itemId) =>
      '/player/still-watching/$itemId';
  static String searchWith(String query) =>
      '/search?query=${Uri.encodeComponent(query)}';
  static String searchInLibrary(
    String libraryId, {
    String? query,
    String? libraryName,
  }) {
    final params = <String, String>{'libraryId': libraryId};
    if (query != null && query.trim().isNotEmpty) {
      params['query'] = query.trim();
    }
    if (libraryName != null && libraryName.trim().isNotEmpty) {
      params['libraryName'] = libraryName.trim();
    }
    return Uri(path: search, queryParameters: params).toString();
  }

  /// Everything the screen needs travels in the route, so a restored or shared
  /// link resolves the same way a fresh tap does.
  static String seerrMedia(String itemId, {String? mediaType, String? title}) {
    final base = '/seerr/media/$itemId';
    final params = <String, String>{};
    if (mediaType != null && mediaType.trim().isNotEmpty) {
      params['mediaType'] = mediaType;
    }
    if (title != null && title.trim().isNotEmpty) {
      params['title'] = title;
    }
    if (params.isEmpty) return base;
    return Uri(path: base, queryParameters: params).toString();
  }

  static String seerrPerson(String personId) => '/seerr/person/$personId';
  static String seerrCollection(String collectionId) =>
      '/seerr/collection/$collectionId';

  static String adminUser(String userId) => '/admin/users/$userId';
  static String adminLibrary(String libraryId) => '/admin/libraries/$libraryId';
  static String adminTask(String taskId) => '/admin/tasks/$taskId';
  static String adminPlugin(String pluginId) => '/admin/plugins/$pluginId';
  static String adminLogFile(String fileName) =>
      '/admin/logs/${Uri.encodeComponent(fileName)}';
  static String adminMetadata(String itemId) => '/admin/metadata/$itemId';

  static String seerrBrowseWith({
    required String filterId,
    required String filterName,
    required String mediaType,
    required String filterType,
  }) {
    return Uri(
      path: '/seerr/browse',
      queryParameters: {
        'filterId': filterId,
        'filterName': filterName,
        'mediaType': mediaType,
        'filterType': filterType,
      },
    ).toString();
  }
}
