/// The adapter that puts [WantService] on this household's actual server.
///
/// It holds no decisions. Every judgement -- is this copy beatable, what floor
/// beats it, is this already promised, did the press land -- is made in
/// want_planner.dart and want_service.dart, where it can be tested without a
/// recorder the households are watching. This file only translates.
///
/// Registered nowhere yet. The wiring pass adds it; see the note at the end of
/// this comment for exactly what to register.
///
///   WantService(LiveWantWorld(unifiedSearchRepository, seerrRepository))
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../models/want.dart';
import '../repositories/seerr_repository.dart';
import '../repositories/unified_search_repository.dart';
import 'want_service.dart';

class LiveWantWorld implements WantWorld {
  LiveWantWorld(this._unified, this._seerr) {
    // Ask once, now, whether Seerr has anywhere to send a request, so the
    // answer is in hand before any menu reads [configuredRoutes]. Not awaited:
    // this object is built on the first press-and-hold and that path has a
    // 900 ms budget which nothing here may spend. The repository already
    // starts the same probe when Seerr signs in; this covers a household where
    // nothing else has touched Seerr yet. Never throws.
    unawaited(_seerr.probeFulfillers().catchError((_) => false));
  }

  final UnifiedSearchRepository _unified;
  final SeerrRepository _seerr;

  /// The server's own last sentence, kept verbatim so a screen can show it and
  /// this layer never has to compose one. Cleared on every new write so a
  /// second press cannot show the first press's words.
  String? _lastMessage;

  @override
  String? lastServerMessage() {
    final held = _lastMessage?.trim();
    return (held == null || held.isEmpty) ? null : held;
  }

  @override
  Set<WantRoute> configuredRoutes() => <WantRoute>{
        // Standing rules need the plugin. Without it there is no rule to write
        // and no list for one to land in.
        if (_unified.isAvailable) WantRoute.theAir,
        // A signed-in Seerr is not enough. With no Radarr and no Sonarr behind
        // it (the remote site today) it accepts every request and forwards none,
        // so the route would draw a row that can never deliver. Both reads
        // are synchronous and cached; see SeerrRepository.hasFulfiller.
        if (_seerr.isAvailable && _seerr.hasFulfiller) WantRoute.theInternet,
      };

  @override
  Future<List<OutstandingWant>> standingPromises() async {
    final rows = await _unified.rules();
    return <OutstandingWant>[
      for (final row in rows)
        OutstandingWant(
          id: row.id,
          title: row.title,
          route: row.isSeerr ? WantRoute.theInternet : WantRoute.theAir,
          tmdbId: row.tmdbId,
        ),
    ];
  }

  @override
  Future<String?> createAirRule(String title, {required bool episodic}) async {
    _lastMessage = null;
    final response = await _unified.recordSeries(
      query: title,
      // TITLE-ANCHORED, deliberately. A fulltext rule ("Watch For ...
      // anywhere") also matches the title inside another programme's
      // description, and a rule meant to re-take one film would start taking
      // every programme that mentions it.
      titleOnly: true,
      maxCount: episodic ? 10 : 1,
    );
    if (response == null) return null;
    _lastMessage = response.message;
    return response.id;
  }

  @override
  Future<StandingRuleRow?> readRule(String id) async {
    final row = await _ruleById(id);
    if (row == null) return null;
    return StandingRuleRow(
      id: row.id,
      title: row.title,
      // The settings route answers 404 on every rule kind but a Watch For
      // rule (measured on this server 2026-09-13 and carried in the comment on
      // `UnifiedRuleOrRequest.qualityFloorHeight`). A rule that cannot hold a
      // floor is not one a better-copy press may leave standing.
      floorCanBeWritten: row.canSetPatienceAndQuality,
      floorLines: row.qualityFloorHeight,
    );
  }

  @override
  Future<bool> writeFloor(String ruleId, int floorLines) async {
    final row = await _ruleById(ruleId);
    if (row == null) return false;
    final result =
        await _unified.setRuleSettings(row, qualityFloorHeight: floorLines);
    return result != null;
  }

  @override
  Future<bool> deleteRule(String ruleId) async {
    final row = await _ruleById(ruleId);
    if (row == null) {
      // Not there is the same fact about the world as removed, and the caller
      // only ever asks to undo its own half-made rule.
      return true;
    }
    return _unified.deleteRule(row);
  }

  @override
  Future<String?> createRequest({
    required int tmdbId,
    required String mediaType,
    List<int>? seasons,
    bool allSeasons = false,
  }) async {
    _lastMessage = null;
    try {
      final request = await _seerr.createRequest(
        mediaId: tmdbId,
        mediaType: mediaType,
        seasons: seasons,
        allSeasons: allSeasons,
      );
      return request.id.toString();
    } catch (e) {
      // The words go to the log. The viewer gets the screen's own fixed
      // wording, never the machinery's sentence (standing rule 13).
      debugPrint('LiveWantWorld: the request for tmdb $tmdbId failed ($e).');
      return null;
    }
  }

  Future<UnifiedRuleOrRequest?> _ruleById(String id) async {
    final rows = await _unified.rules();
    for (final row in rows) {
      if (row.id == id) return row;
    }
    return null;
  }
}
