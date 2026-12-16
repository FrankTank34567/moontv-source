import 'dart:async';

import 'package:dio/dio.dart';
import 'package:server_core/server_core.dart';

import '../../../demo/demo_mode.dart';
import '../../../l10n/app_localizations.dart';
import '../../../l10n/current_app_localizations.dart';
import '../../../playback/car_artwork.dart';
import '../../../playback/headless_session_bootstrap.dart';
import '../../models/aggregated_item.dart';
import '../../viewmodels/live_tv_guide_view_model.dart'
    show GuideChannel, currentProgramOnAt;
import '../age_scope_guide.dart';
import '../media_server_client_factory.dart';
import '../row_data_source.dart';
import 'carplay_node.dart';
import 'carplay_tabs.dart';
import 'carplay_video_tree.dart';

/// The signed-in server for CarPlay, the way the audio tree finds it
/// (MediaBrowseService._client): the app's own client when the phone UI is
/// up, else a headless restore for a CarPlay-only launch.
class CarPlayServer {
  CarPlayServer(MediaServerClientFactory factory, HeadlessSessionBootstrap bootstrap)
      : _client = (() async {
          if (factory.clients.isNotEmpty) return factory.getActiveClient();
          return bootstrap.ensureSession();
        }),
        _serverIdOf = ((client) {
          for (final entry in factory.clients.entries) {
            if (identical(entry.value, client)) return entry.key;
          }
          return client.baseUrl;
        });

  /// One fixed client, for tests.
  CarPlayServer.fixed(MediaServerClient client, String serverId)
      : _client = (() async => client),
        _serverIdOf = ((_) => serverId);

  final Future<MediaServerClient?> Function() _client;
  final String Function(MediaServerClient client) _serverIdOf;

  Future<MediaServerClient?> client() => _client();

  String serverIdOf(MediaServerClient client) => _serverIdOf(client);
}

/// What the demo plays for an item on CarPlay or HomeView (its public
/// address: DemoMode.carPlayStreamFor), null for anything it cannot.
typedef CarPlayDemoLookup = ({String url, Duration start, bool live})? Function(
  String itemId,
);

/// The running demo's lookup, or null outside the demo.
CarPlayDemoLookup? carPlayDemoNow() {
  final demo = DemoMode.instance;
  return demo.isActive ? demo.carPlayStreamFor : null;
}

/// Serves the Live, Recordings and Library tabs (and a series' episodes,
/// and search) to the CarPlay bridge. What is shown is decided in
/// carplay_video_tree.dart; this class only asks the server, with the same
/// calls the phone's own rows make (RowDataSource), and never throws: a
/// failure is a one-line message in place of the list.
class CarPlayVideoBrowse {
  CarPlayVideoBrowse(
    this._server, {
    AppLocalizations Function()? l10n,
    DateTime Function()? clock,
    CarPlayDemoLookup? Function()? demo,
  })  : _l10n = l10n ?? currentAppLocalizations,
        _clock = clock ?? DateTime.now,
        _demo = demo ?? carPlayDemoNow;

  final CarPlayServer _server;
  final AppLocalizations Function() _l10n;
  final DateTime Function() _clock;
  final CarPlayDemoLookup? Function() _demo;

  static const _timeout = Duration(seconds: 20);
  static const _cacheTtl = Duration(minutes: 1);
  static const _fields =
      'Overview,PrimaryImageAspectRatio,SeriesPrimaryImageTag,UserData';

  final Map<String, (DateTime, List<CarPlayNode>)> _cache = {};
  (DateTime, Set<String>)? _recordingIds;

  void clearCache() {
    _cache.clear();
    _recordingIds = null;
  }

  CarPlayWords get words {
    final l10n = _l10n();
    return CarPlayWords(
      live: l10n.liveBadge,
      onNow: l10n.onNow,
      antenna: l10n.carPlayAntennaChannels,
      internet: l10n.carPlayInternetChannels,
      continueWatching: l10n.continueWatching,
      recentlyRecorded: l10n.carPlayRecentlyRecorded,
      recentlyAdded: l10n.recentlyAdded,
    );
  }

  /// The tab nodes for the video tabs, in order.
  List<CarPlayNode> tabNodes(List<String> ids) {
    final l10n = _l10n();
    return [
      for (final id in ids)
        switch (id) {
          CarPlayTabIds.live => CarPlayNode(
              id: id,
              title: l10n.liveTv,
              kind: CarPlayNodeKind.folder,
              iconName: 'dot.radiowaves.left.and.right',
            ),
          CarPlayTabIds.recordings => CarPlayNode(
              id: id,
              title: l10n.recordings,
              kind: CarPlayNodeKind.folder,
              iconName: 'record.circle',
            ),
          CarPlayTabIds.library => CarPlayNode(
              id: id,
              title: l10n.library,
              kind: CarPlayNodeKind.folder,
              iconName: 'film.stack',
            ),
          _ => CarPlayNode(
              id: id,
              title: l10n.carPlayListenTab,
              kind: CarPlayNodeKind.folder,
              iconName: 'music.note',
            ),
        },
    ];
  }

  Future<List<CarPlayNode>> children(String nodeId) async {
    final cached = _cache[nodeId];
    if (cached != null && _clock().difference(cached.$1) < _cacheTtl) {
      return cached.$2;
    }
    final List<CarPlayNode> nodes;
    try {
      final client = await _server.client().timeout(_timeout);
      if (client == null) return [_signIn];
      nodes = _demoPlayable(await _load(client, nodeId).timeout(_timeout));
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      if (status == 401 || status == 403) return [_signIn];
      return [_offline];
    } catch (_) {
      return [_offline];
    }
    _cache[nodeId] = (_clock(), nodes);
    return nodes;
  }

  Future<List<CarPlayNode>> search(String query) async {
    if (query.trim().isEmpty) return const [];
    try {
      final client = await _server.client().timeout(_timeout);
      if (client == null) return const [];
      final serverId = _server.serverIdOf(client);
      final response = await client.itemsApi
          .getItems(
            searchTerm: query.trim(),
            includeItemTypes: const ['Movie', 'Series', 'Episode'],
            recursive: true,
            limit: 24,
            fields: _fields,
          )
          .timeout(_timeout);
      return _demoPlayable(carPlaySearchNodes(
        _items(response, serverId),
        artFor: _artFor(client),
      ));
    } catch (_) {
      return const [];
    }
  }

  Future<List<CarPlayNode>> _load(MediaServerClient client, String nodeId) {
    final serverId = _server.serverIdOf(client);
    if (nodeId == CarPlayTabIds.live) return _live(client);
    if (nodeId == CarPlayTabIds.recordings) return _recordings(client, serverId);
    if (nodeId == CarPlayTabIds.library) return _library(client, serverId);
    if (nodeId.startsWith('series|')) {
      return _episodes(client, serverId, nodeId.substring('series|'.length));
    }
    return Future.value(const []);
  }

  Future<List<CarPlayNode>> _live(MediaServerClient client) async {
    final response = await client.liveTvApi.getChannels(
      // Tags carry CALM! and hidden; UserData the favourites. The server
      // adds each channel's CurrentProgram by itself.
      fields: 'ImageTags,UserData,Tags',
      enableTotalRecordCount: false,
      userId: client.userId,
    );
    final raws = ((response['Items'] as List?) ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    final now = _clock();
    final scope = AgeScopeGuide.instance;
    if (scope.applies) {
      try {
        await scope
            .ensureCovered(now, now.add(const Duration(hours: 1)))
            .timeout(const Duration(seconds: 4));
      } catch (_) {}
    }
    bool withheld(GuideChannel c) {
      if (!scope.applies) return false;
      if (!scope.covers(now, now.add(const Duration(minutes: 1)))) {
        // The limits could not be read: nothing but CALM! is offered, the
        // same way the guide withholds what it cannot judge.
        return true;
      }
      if (scope
          .pictureAt(c.id, now, isCalm: c.isCalmChannel, channelNumber: c.number)
          .withheld) {
        return true;
      }
      final programme = currentProgramOnAt(c.rawData['CurrentProgram'], now);
      return programme != null &&
          !scope.allowsProgrammeRow(programme.cast<String, dynamic>());
    }

    return carPlayLiveNodes(
      raws,
      now: now,
      words: words,
      artFor: _artFor(client, maxWidth: 400),
      withheld: withheld,
    );
  }

  Future<List<AggregatedItem>> _recordingItems(
    MediaServerClient client,
    String serverId,
  ) async {
    final row = await RowDataSource(client).loadRecordings(serverId);
    _recordingIds = (_clock(), {for (final r in row.items) r.id});
    return row.items;
  }

  Future<List<CarPlayNode>> _recordings(
    MediaServerClient client,
    String serverId,
  ) async =>
      carPlayRecordingNodes(
        await _recordingItems(client, serverId),
        words: words,
        artFor: _artFor(client),
      );

  Future<List<CarPlayNode>> _library(
    MediaServerClient client,
    String serverId,
  ) async {
    final data = RowDataSource(client);
    final known = _recordingIds;
    final recordingIds = known != null &&
            _clock().difference(known.$1) < const Duration(minutes: 10)
        ? known.$2
        : await _recordingItems(client, serverId)
            .then((items) => {for (final i in items) i.id})
            .catchError((Object _) => <String>{});
    final resume = await data.loadResume(serverId);
    List<AggregatedItem> latest = const [];
    try {
      final response = await client.itemsApi.getLatestItems(
        includeItemTypes: const ['Movie', 'Series', 'Episode'],
        limit: 40,
        fields: _fields,
        enableImageTypes: 'Primary',
        imageTypeLimit: 1,
      );
      latest = _items(response, serverId);
    } catch (_) {}
    return carPlayLibraryNodes(
      resume: resume.items,
      latest: latest,
      recordingIds: recordingIds,
      words: words,
      artFor: _artFor(client),
    );
  }

  Future<List<CarPlayNode>> _episodes(
    MediaServerClient client,
    String serverId,
    String seriesId,
  ) async {
    final response = await client.itemsApi.getEpisodes(seriesId, fields: _fields);
    return carPlayEpisodeNodes(
      _items(response, serverId),
      artFor: _artFor(client),
    );
  }

  List<AggregatedItem> _items(Map<String, dynamic> response, String serverId) {
    final raw = response['Items'] as List? ?? const [];
    return [
      for (final r in raw.whereType<Map<String, dynamic>>())
        if (r['Id'] != null)
          AggregatedItem(id: r['Id'].toString(), serverId: serverId, rawData: r),
    ];
  }

  CarPlayArtFor _artFor(MediaServerClient client, {int maxHeight = 300, int? maxWidth}) =>
      (itemId, tag) {
        try {
          return carAuthedImageUrl(
            client,
            client.imageApi.getPrimaryImageUrl(
              itemId,
              maxHeight: maxWidth == null ? maxHeight : null,
              maxWidth: maxWidth,
              tag: tag,
            ),
          );
        } catch (_) {
          return null;
        }
      };

  /// In the demo, only what Apple's player can open from a public address
  /// is listed (DemoMode.carPlayStreamFor); a series stays, its episodes are
  /// filtered in their own list.
  List<CarPlayNode> _demoPlayable(List<CarPlayNode> nodes) {
    final lookup = _demo();
    if (lookup == null) return nodes;
    return [
      for (final n in nodes)
        if (!n.playable || lookup(itemIdOf(n.id) ?? '') != null) n,
    ];
  }

  /// The server item id inside a `live|` or `video|` node id.
  static String? itemIdOf(String nodeId) {
    final bar = nodeId.indexOf('|');
    if (bar < 0) return null;
    final kind = nodeId.substring(0, bar);
    if (kind != 'live' && kind != 'video') return null;
    final id = nodeId.substring(bar + 1);
    return id.isEmpty ? null : id;
  }

  CarPlayNode get _signIn => CarPlayNode(
        id: 'msg|signin',
        title: _l10n().carSignInPrompt,
        kind: CarPlayNodeKind.message,
      );

  CarPlayNode get _offline => CarPlayNode(
        id: 'msg|offline',
        title: _l10n().carServerUnreachable,
        kind: CarPlayNodeKind.message,
      );
}
