import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../auth/repositories/user_repository.dart';
import '../models/aggregated_item.dart';

/// Which outside titles (TMDb films and series: discovery, "coming soon",
/// suggestions) the signed-in profile may be shown (2026-09-28).
///
/// Jellyfin's own libraries are filtered by Jellyfin. Titles from outside
/// them carry no rating in the lists they come in, so the server looks each
/// one up (`POST /UnifiedSearch/AgeScope/Titles`, the same check requests
/// use: rated within the limit; unrated or unreadable left out). Answers are
/// kept for [freshness].
///
/// FAIL CLOSED for a profile with a limit: when the server cannot be asked,
/// no outside title is shown to it. A profile with no limit never asks.
class AgeScopeTitles {
  AgeScopeTitles({
    ({String? userId, int? maxScore}) Function()? viewer,
    AgeScopeApi? Function()? api,
    DateTime Function()? clock,
  })  : _viewer = viewer ?? _signedInViewer,
        _api = api ?? _serverApi,
        _clock = clock ?? DateTime.now;

  static AgeScopeTitles instance = AgeScopeTitles();

  static const Duration freshness = Duration(minutes: 30);

  final ({String? userId, int? maxScore}) Function() _viewer;
  final AgeScopeApi? Function() _api;
  final DateTime Function() _clock;

  String? _userId;
  final Map<String, ({bool allowed, DateTime at})> _known = {};

  static ({String? userId, int? maxScore}) _signedInViewer() {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<UserRepository>()) {
      return (userId: null, maxScore: null);
    }
    final user = getIt<UserRepository>().currentUser;
    return (userId: user?.id, maxScore: user?.maxParentalRating);
  }

  static AgeScopeApi? _serverApi() {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<MediaServerClient>()) return null;
    final api = getIt<MediaServerClient>().unifiedSearchApi;
    return api is AgeScopeApi ? api as AgeScopeApi : null;
  }

  bool get applies => _viewer().maxScore != null;

  /// Of [titles], the keys the profile may be shown; every key when it has no
  /// limit, none when the server cannot be asked.
  Future<Set<String>> allowedKeys(List<AgeScopeTitle> titles) async {
    final all = {for (final t in titles) t.key};
    final viewer = _viewer();
    if (viewer.maxScore == null) return all;
    if (viewer.userId != _userId) {
      _userId = viewer.userId;
      _known.clear();
    }
    final now = _clock();
    final ask = <AgeScopeTitle>[];
    final seen = <String>{};
    for (final t in titles) {
      final hit = _known[t.key];
      if (hit != null && now.difference(hit.at) < freshness) continue;
      if (seen.add(t.key)) ask.add(t);
    }
    final api = _api();
    if (ask.isNotEmpty && api != null) {
      for (var i = 0; i < ask.length; i += 200) {
        final chunk = ask.sublist(i, i + 200 > ask.length ? ask.length : i + 200);
        try {
          final allowed = await api.ageScopeTitles(chunk);
          for (final t in chunk) {
            // Put at the end, so the oldest answer is the first key.
            _known.remove(t.key);
            _known[t.key] = (allowed: allowed.contains(t.key), at: now);
          }
        } catch (e) {
          debugPrint('AgeScopeTitles: could not check ${chunk.length} titles: $e');
        }
      }
    }
    final allowedNow = {
      for (final key in all)
        if (_known[key]?.allowed == true) key,
    };
    // After the answer is read, so a long list is never cut short by its own
    // trim. The oldest answers go; they are asked again if they come back.
    while (_known.length > maxKnown) {
      _known.remove(_known.keys.first);
    }
    return allowedNow;
  }

  /// How many answers are remembered for one viewer.
  static const int maxKnown = 2000;

  @visibleForTesting
  int get debugKnownCount => _known.length;

  /// A Home card's title, when it is an outside film or series: the
  /// discovery rows, TMDb charts and "coming soon" rows stamp
  /// `SeerrMediaType` and carry the TMDb id as the card id or under
  /// `ProviderIds.Tmdb`. Null for anything else (a library item, a shortcut
  /// tile, a genre).
  static AgeScopeTitle? titleOfCard(AggregatedItem item) {
    final raw = item.rawData;
    final mediaType = raw['SeerrMediaType']?.toString();
    if (mediaType != 'movie' && mediaType != 'tv') return null;
    if (raw['SeerrShortcut'] != null) return null;
    final providers = raw['ProviderIds'];
    final fromProviders =
        providers is Map ? int.tryParse('${providers['Tmdb'] ?? ''}') : null;
    final id = fromProviders ?? int.tryParse(item.id);
    if (id == null) return const AgeScopeTitle(-1, 'movie');
    return AgeScopeTitle(id, mediaType!);
  }

  /// [items] without the outside titles the profile may not be shown. A card
  /// that is an outside title with no readable id is left out as well.
  Future<List<AggregatedItem>> keepCards(List<AggregatedItem> items) async {
    if (!applies) return items;
    final titles = [for (final item in items) titleOfCard(item)];
    if (titles.every((t) => t == null)) return items;
    final allowed = await allowedKeys([
      for (final t in titles)
        if (t != null && t.tmdbId > 0) t,
    ]);
    final kept = <AggregatedItem>[];
    for (var i = 0; i < items.length; i++) {
      final t = titles[i];
      if (t == null || (t.tmdbId > 0 && allowed.contains(t.key))) {
        kept.add(items[i]);
      }
    }
    return kept;
  }

  /// A discovery page (Seerr: trending, upcoming, a genre, search, similar)
  /// without the titles the profile may not be shown. People and anything
  /// that is not a film or a series stay.
  Future<List<T>> keepDiscoveryResults<T>(
    List<T> results, {
    required int Function(T) tmdbIdOf,
    required String? Function(T) mediaTypeOf,
  }) async {
    if (!applies) return results;
    AgeScopeTitle? titleOf(T r) {
      final type = mediaTypeOf(r);
      if (type != 'movie' && type != 'tv') return null;
      return AgeScopeTitle(tmdbIdOf(r), type!);
    }

    final titles = [for (final r in results) titleOf(r)];
    if (titles.every((t) => t == null)) return results;
    final allowed = await allowedKeys([for (final t in titles) ?t]);
    final kept = <T>[];
    for (var i = 0; i < results.length; i++) {
      final t = titles[i];
      if (t == null || allowed.contains(t.key)) kept.add(results[i]);
    }
    return kept;
  }

  @visibleForTesting
  void resetForTest() {
    _userId = null;
    _known.clear();
  }
}
