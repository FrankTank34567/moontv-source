import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../preference/user_preferences.dart';
import '../models/aggregated_item.dart';
import '../models/home_row.dart';

/// "Just arrived": the titles this house requested that are in the library
/// now (the owner, 2026-10-17: "newly delivered things should show up in up next
/// right? Are there other places they should show?"; then "I don't see
/// Night of the Long Fog on the TV Home Screen anywhere. It is buried in
/// the library.").
///
/// WHERE A DELIVERED TITLE SHOWS, AND WHY THIS EXISTS. Jellyfin dates a new
/// film by its file, and a file delivered over the hub link keeps the time
/// it had at the source (Daydream: 2010-11-14; Night of the Long Fog:
/// 2022-03-07), so Jellyfin's Latest rows and a library's Date Added sort put
/// it years down. Next Up only ever holds the next episode of a series
/// somebody is already watching. So the arrival comes from the server's
/// request record instead (`GET /UnifiedSearch/Arrivals`, the plugin keeps
/// when each request's title became available) and the app shows it in three
/// places:
///   - a "Just arrived" row heading the Recently Added rows on Home (and so
///     a section of the Apple TV Top Shelf, which draws every such row);
///     the viewer's own requests first, then newest first;
///   - the top of its library when the library is sorted newest first;
///   - a small "New" badge on its card until the viewer opens it or plays
///     any of it.
///
/// A SERIES COUNTS ONCE: when its first episodes arrive. Episodes that come
/// later for a series already here do not bring it back; they are Next Up
/// for whoever is watching it.
///
/// AGE SCOPE: the server answers for the viewer who asks, and only with what
/// Jellyfin lets that viewer see; the items are then fetched as the viewer,
/// so Jellyfin applies the same limit again, and this device's own blocked
/// ratings are honoured as every Home row honours them.
///
/// "Opened" is kept per person on this device. Playing any of it counts
/// everywhere, because that is the server's own record.
class ArrivalMarks extends ChangeNotifier {
  ArrivalMarks._();

  static final ArrivalMarks instance = ArrivalMarks._();

  /// How far back "just arrived" reaches.
  static const int days = 14;

  /// How long one answer is used before the server is asked again.
  static const Duration freshness = Duration(minutes: 2);

  /// The row's id. A latest-media row, so Home's section claims it and the
  /// Top Shelf draws it with the other Recently Added rows.
  static const String rowId = 'justArrived';

  /// Fields the cards need (the Home rows' own set).
  static const String _fields =
      'DateCreated,Type,UserData,Overview,Genres,CommunityRating,CriticRating,'
      'OfficialRating,RunTimeTicks,ProductionYear,SeriesName,'
      'ParentIndexNumber,IndexNumber,Status,ImageTags,BackdropImageTags,'
      'ParentBackdropItemId,ParentBackdropImageTags,ParentThumbItemId,'
      'ParentThumbImageTag,SeriesId,SeriesPrimaryImageTag,'
      'ParentLogoItemId,ParentLogoImageTag,PrimaryImageTag,'
      'PrimaryImageAspectRatio,SortName,ProviderIds';

  List<Arrival> _arrivals = const [];
  Set<String> _arrivalIds = const {};
  DateTime? _at;
  String? _forKey;
  Future<List<Arrival>>? _inFlight;

  Set<String> _opened = <String>{};
  String? _openedFor;

  /// The arrivals last read, in the server's order (own first, then newest).
  List<Arrival> get arrivals => _arrivals;

  /// Whether [itemId] arrived within [days].
  bool isArrival(String itemId) => _arrivalIds.contains(_norm(itemId));

  /// Whether [itemId]'s card carries the "New" badge: it arrived and this
  /// viewer has not opened it here. The card adds "and nothing of it has
  /// been played" from the item's own data.
  bool isNew(String itemId) =>
      isArrival(itemId) && !_opened.contains(_norm(itemId));

  /// When [itemId] arrived, or null.
  DateTime? arrivedAt(String itemId) {
    final id = _norm(itemId);
    for (final a in _arrivals) {
      if (_norm(a.itemId) == id) return a.arrivedUtc;
    }
    return null;
  }

  static String _norm(String id) => id.replaceAll('-', '').toLowerCase();

  String _openedKey(String user) => 'arrivals_opened_$user';

  /// The viewer opened [itemId] (its detail page). Its badge goes.
  Future<void> markOpened(String itemId, {String? userId}) async {
    final id = _norm(itemId);
    if (!isArrival(id) || _opened.contains(id)) return;
    _opened = {..._opened, id};
    notifyListeners();
    final user = userId ?? _openedFor;
    if (user == null) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_openedKey(user), _opened.toList()..sort());
    } catch (_) {
      // The badge is gone for this session either way.
    }
  }

  Future<void> _loadOpened(String user) async {
    if (_openedFor == user) return;
    _openedFor = user;
    try {
      final prefs = await SharedPreferences.getInstance();
      _opened = {...?prefs.getStringList(_openedKey(user))};
    } catch (_) {
      _opened = <String>{};
    }
  }

  /// Reads the server's answer for the signed-in viewer, at most once per
  /// [freshness] unless [force]. A server without the route answers empty.
  Future<List<Arrival>> refresh(MediaServerClient client, {bool force = false}) {
    // A client that cannot even say which server and viewer it is has no
    // arrivals to give; nothing that calls this is ever made to fail by it.
    final String key;
    final String? user;
    try {
      user = client.userId;
      key = '${client.baseUrl}|$user';
    } catch (_) {
      return Future.value(const []);
    }
    final at = _at;
    if (!force &&
        _forKey == key &&
        at != null &&
        DateTime.now().difference(at) < freshness) {
      return Future.value(_arrivals);
    }
    final inFlight = _inFlight;
    if (inFlight != null && _forKey == key) return inFlight;
    _forKey = key;
    final future = () async {
      if (user != null) await _loadOpened(user);
      List<Arrival>? got;
      try {
        final api = client.unifiedSearchApi;
        if (api is ArrivalsApi) {
          got = await (api as ArrivalsApi).arrivals(days: days);
        }
      } catch (_) {
        got = null;
      }
      _apply(got ?? const []);
      _at = DateTime.now();
      return _arrivals;
    }();
    _inFlight = future;
    return future.whenComplete(() {
      if (identical(_inFlight, future)) _inFlight = null;
    });
  }

  void _apply(List<Arrival> list) {
    final ids = {for (final a in list) _norm(a.itemId)};
    if (setEquals(ids, _arrivalIds) && listEquals(list, _arrivals)) return;
    _arrivals = List.unmodifiable(list);
    _arrivalIds = ids;
    notifyListeners();
  }

  /// The arrived items as cards, in the arrivals' order, fetched as the
  /// viewer; [parentId] keeps only those in one library. Empty when nothing
  /// arrived.
  Future<List<AggregatedItem>> items(
    MediaServerClient client, {
    required String serverId,
    String? parentId,
    bool forceRefresh = false,
  }) async {
    final list = await refresh(client, force: forceRefresh);
    if (list.isEmpty) return const [];
    final Map<String, dynamic> response;
    try {
      response = await client.itemsApi.getItems(
        ids: [for (final a in list) a.itemId],
        parentId: parentId,
        recursive: parentId != null ? true : null,
        fields: _fields,
        enableTotalRecordCount: false,
      );
    } catch (_) {
      return const [];
    }
    final blocked = _blockedRatings();
    final byId = <String, AggregatedItem>{};
    for (final raw in (response['Items'] as List?) ?? const []) {
      if (raw is! Map) continue;
      final data = raw.cast<String, dynamic>();
      final id = data['Id']?.toString();
      if (id == null || id.isEmpty) continue;
      final rating = (data['OfficialRating'] as String?)?.trim().toUpperCase();
      if (rating != null && rating.isNotEmpty && blocked.contains(rating)) {
        continue;
      }
      byId[_norm(id)] = AggregatedItem(
        id: id,
        serverId: serverId,
        rawData: data,
      );
    }
    return [
      for (final a in list)
        if (byId[_norm(a.itemId)] case final item?) item,
    ];
  }

  /// The "Just arrived" row for Home, or null when nothing arrived.
  Future<HomeRow?> homeRow(
    MediaServerClient client, {
    required String serverId,
    bool forceRefresh = false,
  }) async {
    final cards = await items(
      client,
      serverId: serverId,
      forceRefresh: forceRefresh,
    );
    if (cards.isEmpty) return null;
    return HomeRow(
      id: rowId,
      // TODO(l10n)
      title: 'Just arrived',
      items: cards,
      rowType: HomeRowType.latestMedia,
      totalCount: cards.length,
    );
  }

  /// [rows] with the "Just arrived" row in front, when there is one.
  static List<HomeRow> withJustArrived(List<HomeRow> rows, HomeRow? arrived) {
    if (arrived == null) return rows;
    return [arrived, ...rows.where((r) => r.id != rowId)];
  }

  Set<String> _blockedRatings() {
    if (!GetIt.instance.isRegistered<UserPreferences>()) return const {};
    final csv = GetIt.instance<UserPreferences>().get(
      UserPreferences.blockedParentalRatings,
    );
    return {
      for (final e in csv.split(','))
        if (e.trim().isNotEmpty) e.trim().toUpperCase(),
    };
  }

  /// Forgets everything (sign-out, tests).
  @visibleForTesting
  void reset() {
    _arrivals = const [];
    _arrivalIds = const {};
    _at = null;
    _forKey = null;
    _inFlight = null;
    _opened = <String>{};
    _openedFor = null;
  }
}
