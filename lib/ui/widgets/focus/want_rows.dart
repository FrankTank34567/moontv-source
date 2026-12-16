/// The question the press-and-hold menu has to ask before it can open, for the
/// two acquisition rows: *look for a better copy* on a card, and *complete this
/// show* on a series.
///
/// Every judgement lives in want_planner.dart and want_service.dart. This file
/// only decides WHICH question is worth asking about the thing being held, asks
/// it inside a fixed budget, and hands the answer to `contextActionsFor`
/// synchronously. That mirrors the keep mark exactly: the menu never blocks on
/// a slow server, and an unanswered question costs one row rather than a pause
/// in front of the menu the viewer asked for.
///
/// WHY THE TWO QUESTIONS ARE NEVER BOTH ASKED. They are mutually exclusive by
/// item type -- a single file gets the better-copy question, a series gets the
/// complete-show question, everything else gets neither. So one menu makes at
/// most one want call, `WantService._outstanding()` is never asked twice
/// concurrently for one menu, and the budget below is spent once.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/models/library_gap.dart';
import '../../../data/models/want.dart';
import '../../../data/repositories/seerr_repository.dart';
import '../../../data/services/want_service.dart';

/// How long the menu will wait for everything it asks for before opening
/// anyway.
///
/// One constant rather than a literal per call site, because the keep mark and
/// the want offer are awaited together and a pair of budgets that drifted apart
/// would make the menu open at whichever was larger. The number is the one the
/// keep mark already shipped with; see the comment on [gatherContextMenuData].
const Duration kContextMenuPrefetchBudget = Duration(milliseconds: 900);

/// Everything the two acquisition rows need, already fetched.
///
/// [fulfil] is carried as a captured callback rather than looked up again from
/// the row, so `contextActionsFor` never touches GetIt for this feature and the
/// whole row can be driven from a test with a fake.
///
/// A null offer is NOT the same fact as [CannotTell]. `CannotTell` is "the
/// question was asked and could not be answered about this copy"; null is "the
/// question could not be asked at all" -- no service, no budget left, or a kind
/// of thing neither question applies to. Both draw nothing; they are kept apart
/// so a log can tell a slow server from an unmeasurable item.
class WantRows {
  const WantRows({this.betterCopy, this.completeShow, this.fulfil});

  final WantOffer? betterCopy;
  final WantOffer? completeShow;
  final Future<WantOutcome> Function(Want want)? fulfil;
}

/// Whether "look for a better copy" is a question worth asking about this item.
///
/// SINGLE FILES ONLY, and that is a safety property rather than a preference.
/// A better-copy want on an episode widens to a rule for the whole SERIES
/// (`Want.routeCanHold`), carrying a picture floor derived from the one copy
/// that was pointed at. One 480 episode in an otherwise 1080 run would produce
/// a series rule with a floor low enough to record over the episodes that are
/// already good. On a film the floor is computed from the very copy being
/// replaced, so that hazard cannot arise at all.
///
/// A `Video` or `Recording` carrying a SeriesId is an episode filed under
/// another name, and is excluded by the same rule.
bool wantsBetterCopyQuestion(String? type, String? seriesId) =>
    (type == 'Movie' || type == 'Video' || type == 'Recording') &&
    (seriesId == null || seriesId.isEmpty);

/// Whether "complete this show" is a question worth asking about this item.
///
/// The show and nowhere else. `offerCompleteShow` surveys and promises the
/// WHOLE series at [WantGrain.series] regardless of what was pointed at, so on
/// a season card the words would be true of something the viewer did not point
/// at. An episode already carries *Go to Series*, which is one press from the
/// card where the row is honest.
bool wantsCompleteShowQuestion(String? type) => type == 'Series';

/// Ask whichever question applies, inside the budget. Never throws.
Future<WantRows> prefetchWantRows(AggregatedItem item) async {
  try {
    return await _gather(item).timeout(
      kContextMenuPrefetchBudget,
      onTimeout: () => const WantRows(),
    );
  } catch (e) {
    debugPrint('WantRows: could not ask about "${item.name}" ($e).');
    return const WantRows();
  }
}

Future<WantRows> _gather(AggregatedItem item) async {
  final type = item.type;
  final asksBetterCopy = wantsBetterCopyQuestion(type, item.seriesId);
  final asksCompleteShow = wantsCompleteShowQuestion(type);
  // Neither question applies, so no call is made at all rather than made and
  // discarded.
  if (!asksBetterCopy && !asksCompleteShow) return const WantRows();

  final service = await _wantService();
  if (service == null) return const WantRows();

  if (asksBetterCopy) {
    final json = await _measuredItemJson(item);
    final offer = await service.betterCopyOffer(
      itemJson: json,
      target: WantTarget(
        grain: WantGrain.film,
        title: item.name.trim(),
        itemId: item.id,
        // Only a Movie is given a TMDb identity. A Video or a Recording has no
        // trustworthy media type to send, and a guessed one is a request for
        // the wrong thing.
        tmdbId: type == 'Movie' ? _tmdbFrom(json) : null,
        tmdbMediaType: type == 'Movie' ? 'movie' : null,
      ),
    );
    return WantRows(betterCopy: offer, fulfil: service.fulfil);
  }

  final offer = await _completeShowOffer(service, item);
  return WantRows(completeShow: offer, fulfil: service.fulfil);
}

/// The item map with frames in it.
///
/// A card's own `rawData` does not carry them: `RowDataSource` asks for no
/// MediaStreams, MediaSources or ProviderIds, so `HeldCopy.fromItemJson` would
/// grade it unknown and the planner would answer [CannotTell] every time. The
/// field list is the one `LiveUpgradeWorld` already established on this server,
/// reused verbatim so there is one spelling of it.
///
/// Skipped when the map in hand already carries frames, which is the case on
/// the item screen's own item.
Future<Map<String, dynamic>> _measuredItemJson(AggregatedItem item) async {
  final raw = item.rawData;
  if (raw['MediaStreams'] is List || raw['MediaSources'] is List) return raw;
  final client = _client();
  if (client == null) return raw;
  try {
    return await client.itemsApi.getItem(
      item.id,
      fields: 'MediaSources,MediaStreams,ProviderIds',
    );
  } catch (e) {
    debugPrint('WantRows: could not measure "${item.name}" ($e).');
    return raw;
  }
}

/// The complete-show answer, cached per series for as long as the promise list
/// behind it is.
///
/// This is the expensive question -- the series identity, every episode, and
/// the show's own season counts -- and the first press on a long-running show
/// is the one most likely to run out of budget. Caching the ANSWER means a
/// second press on the same card is instant even when the first timed out.
const Duration _showCacheFor = Duration(seconds: 60);
final Map<String, (WantOffer, DateTime)> _showOffers =
    <String, (WantOffer, DateTime)>{};

/// Empties the per-series cache. For tests, and for a screen that knows the
/// household just changed what is on the shelf.
void forgetWantRowAnswers() => _showOffers.clear();

/// Keeps [offer] as the answer for [seriesId], first dropping every answer
/// already older than [_showCacheFor].
///
/// Expiry used to be checked only on read, so an answer for a show that was
/// never held again stayed in the map for the life of the app (audit row
/// A12 of `.spec/APP-MEMORY-LIMITS-AUDIT-2026-09-24.md`, fix F10). Pruning
/// here keeps the map to the shows asked about in the last minute.
void _rememberShowOffer(String seriesId, WantOffer offer, DateTime now) {
  _showOffers.removeWhere(
    (_, entry) => now.difference(entry.$2) >= _showCacheFor,
  );
  _showOffers[seriesId] = (offer, now);
}

/// [_rememberShowOffer] with a chosen time, for tests.
@visibleForTesting
void debugRememberShowOffer(String seriesId, WantOffer offer, DateTime at) =>
    _rememberShowOffer(seriesId, offer, at);

/// The series ids with a kept answer, for tests.
@visibleForTesting
Set<String> get debugShowOfferIds => _showOffers.keys.toSet();

Future<WantOffer> _completeShowOffer(
  WantService service,
  AggregatedItem item,
) async {
  final cached = _showOffers[item.id];
  if (cached != null && DateTime.now().difference(cached.$2) < _showCacheFor) {
    return cached.$1;
  }

  // The identity and the shelf do not depend on each other, so they are asked
  // for together. The season counts do depend on the identity, which is why
  // this is two hops and not one.
  final gathered = await Future.wait<Object?>(<Future<Object?>>[
    _seriesJson(item),
    _episodesOf(item.id),
  ]);
  final seriesJson = gathered[0] as Map<String, dynamic>;
  final episodes = gathered[1] as List<Map<String, dynamic>>;
  final tmdbId = _tmdbFrom(seriesJson);

  final offer = await service.completeShowOffer(
    seriesTitle: item.name.trim(),
    seriesId: item.id,
    episodeJson: episodes,
    expectedEpisodesBySeason: await _expectedEpisodesBySeason(tmdbId),
    tmdbId: tmdbId,
  );
  _rememberShowOffer(item.id, offer, DateTime.now());
  return offer;
}

Future<Map<String, dynamic>> _seriesJson(AggregatedItem item) async {
  final raw = item.rawData;
  if (raw['ProviderIds'] is Map) return raw;
  final client = _client();
  if (client == null) return raw;
  try {
    return await client.itemsApi.getItem(
      item.id,
      fields: 'MediaSources,MediaStreams,ProviderIds',
    );
  } catch (e) {
    debugPrint('WantRows: could not identify "${item.name}" ($e).');
    return raw;
  }
}

Future<List<Map<String, dynamic>>> _episodesOf(String seriesId) async {
  final client = _client();
  if (client == null) return const <Map<String, dynamic>>[];
  try {
    final response = await client.itemsApi.getEpisodes(
      seriesId,
      fields: 'MediaSources,MediaStreams',
    );
    final items = (response['Items'] as List?) ?? const <dynamic>[];
    return items
        .whereType<Map>()
        .map((e) => Map<String, dynamic>.from(e))
        .toList(growable: false);
  } catch (e) {
    debugPrint('WantRows: could not list the episodes of "$seriesId" ($e).');
    return const <Map<String, dynamic>>[];
  }
}

/// How many episodes each season is known to have.
///
/// The request service is the ONLY source of this number on this server, and an
/// empty map is the honest answer when it cannot be reached. `surveySeries`
/// then reports only what it can see and claims no counts at all, which is
/// exactly what library_gap.dart asks for: a count derived from a guess is the
/// kind of quiet lie nobody in these the households would ever catch.
Future<Map<int, int>> _expectedEpisodesBySeason(int? tmdbId) async {
  if (tmdbId == null) return const <int, int>{};
  if (!GetIt.I.isRegistered<SeerrRepository>()) return const <int, int>{};
  try {
    final seerr = await GetIt.I.getAsync<SeerrRepository>();
    if (!seerr.isAvailable) return const <int, int>{};
    final details = await seerr.getTvDetails(tmdbId);
    final counts = <int, int>{};
    for (final season in details.seasons) {
      final count = season.episodeCount;
      if (count == null || count <= 0) continue;
      counts[season.seasonNumber] = count;
    }
    return counts;
  } catch (e) {
    debugPrint('WantRows: no season counts for tmdb $tmdbId ($e).');
    return const <int, int>{};
  }
}

/// TMDb identity out of an item map, however the server spelled the key.
int? _tmdbFrom(Map<String, dynamic> raw) {
  final ids = raw['ProviderIds'];
  if (ids is! Map) return null;
  for (final entry in ids.entries) {
    if (entry.key.toString().toLowerCase() != 'tmdb') continue;
    return int.tryParse(entry.value.toString());
  }
  return null;
}

MediaServerClient? _client() =>
    GetIt.I.isRegistered<MediaServerClient>() ? GetIt.I<MediaServerClient>() : null;

/// [GetIt.getAsync] and not a plain resolve: [WantService] is registered
/// asynchronously because `SeerrRepository` is, and a synchronous resolve of an
/// async registration throws.
Future<WantService?> _wantService() async {
  if (!GetIt.I.isRegistered<WantService>()) return null;
  try {
    return await GetIt.I.getAsync<WantService>();
  } catch (e) {
    debugPrint('WantRows: no want service to ask ($e).');
    return null;
  }
}
