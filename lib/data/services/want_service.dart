/// The one call each of the two buttons makes, and the one call that turns a
/// press into a row the household can see.
///
/// want_planner.dart decides whether there is anything to offer. Nothing there
/// touches a network, which is why the hard arithmetic is testable. This file
/// is the other half: it fetches the two facts the planner cannot know on its
/// own (what is already promised, what this household has configured), and it
/// writes the promise.
///
/// THE ONE GUARANTEE IT MAKES, and the reason it is not just three repository
/// calls inlined into a menu item:
///
///  * [WantOutcome.landed] is never "the write returned 2xx". It is "the row
///    was read back out of the list the household can actually see". A press
///    that reports success and leaves nothing on the Recording Manager is the
///    exact failure these the households cannot diagnose and would not
///    report; they would simply stop using the button.
///  * A [RuleIntent.betterCopy] rule whose picture floor could not be written
///    and READ BACK is DELETED, not left standing. A better-copy rule with the
///    server's usual 480 floor under a held 1080 copy will record something
///    worse over the top of a good copy. Design note carried from the design
///    pass: "The repository pass MUST delete the rule when the floor write
///    fails."
///
/// It composes no viewer-facing sentence. [WantOutcome.serverMessage] is the
/// server's own words verbatim or null, and every failure the server explained
/// goes to the log rather than to a screen (standing rule 13).
library;

import 'package:flutter/foundation.dart';

import '../models/held_copy.dart';
import '../models/library_gap.dart';
import '../models/want.dart';
import '../utils/want_planner.dart';

/// One standing rule, reduced to the four things this file needs to decide
/// anything. Deliberately not `UnifiedRuleOrRequest`: the port stays narrow so
/// the delete-on-refused-floor path can be tested without a recorder that
/// the households are watching.
class StandingRuleRow {
  const StandingRuleRow({
    required this.id,
    required this.title,
    required this.floorCanBeWritten,
    this.floorLines,
  });

  final String id;
  final String title;

  /// Whether the server will accept a picture floor for this rule at all.
  /// `UnifiedRuleOrRequest.canSetPatienceAndQuality` is what fills this in;
  /// a rule the settings route refuses is a rule with no floor, and a
  /// better-copy rule with no floor must not be left standing.
  final bool floorCanBeWritten;

  /// The floor the server says it is holding, in lines. Null when the server
  /// did not send one, which counts as NOT PROVEN, not as zero.
  final int? floorLines;
}

/// Everything this service needs from the outside world.
///
/// Every method answers a fact and decides nothing. The live adapter is a
/// handful of lines over `UnifiedSearchRepository` and `SeerrRepository`; see
/// the class comment on [WantService] for the exact mapping.
abstract interface class WantWorld {
  /// Every promise already standing, from the one merged list
  /// (`UnifiedSearchApi.rules()` returns standing rules and requests together).
  Future<List<OutstandingWant>> standingPromises();

  /// What this household actually has configured. An empty set is a household
  /// with nowhere to ask, and the planner answers [CannotTell] rather than
  /// drawing a button.
  Set<WantRoute> configuredRoutes();

  /// Create a title-anchored standing rule. Returns the id the server minted,
  /// or null when it created nothing identifiable.
  ///
  /// [episodic] false is a film: one match wanted, not a season's worth.
  Future<String?> createAirRule(String title, {required bool episodic});

  /// Read one standing rule back out of the list. Null when it is not there,
  /// which is the only proof that matters.
  Future<StandingRuleRow?> readRule(String id);

  /// Write the picture floor. False when the server refused.
  Future<bool> writeFloor(String ruleId, int floorLines);

  /// Remove a rule. Used only to undo this service's own half-made rule.
  Future<bool> deleteRule(String ruleId);

  /// Ask for something. Returns the request id, or null.
  Future<String?> createRequest({
    required int tmdbId,
    required String mediaType,
    List<int>? seasons,
    bool allSeasons,
  });

  /// The server's last sentence, verbatim, or null. Never composed here.
  String? lastServerMessage();
}

/// Why a press did not land. Each one is a different thing a later reader will
/// want to tell apart in a log; none of them is ever shown to a viewer.
enum WantFailure {
  /// The server created nothing identifiable.
  nothingWritten,

  /// The server said it created something and the row is not in the list.
  didNotAppear,

  /// The picture floor could not be written, or could not be read back at or
  /// above what was asked for. The rule created a moment ago was deleted.
  floorRefused,

  /// A betterCopy want reached this file with no floor to write. The planner
  /// is supposed to make this impossible; it is checked again here because the
  /// failure is silent and permanent.
  unkeepable,
}

/// What happened when the button was pressed.
class WantOutcome {
  const WantOutcome({
    required this.landed,
    this.promiseId,
    this.failure,
    this.serverMessage,
    this.keptExisting = false,
  });

  /// True ONLY when the row was read back out of the list the household can
  /// see. Not when a write returned 2xx.
  final bool landed;

  /// The id of the row now standing, so a screen can scroll to it.
  final String? promiseId;

  final WantFailure? failure;

  /// The server's own sentence, verbatim, or null. The screen may show this;
  /// it may not invent one when it is null.
  final String? serverMessage;

  /// A second press on a card that did not visibly change. The existing row is
  /// reported as kept rather than refused, so pressing twice shows the same
  /// confirmation instead of silence.
  final bool keptExisting;
}

/// The two buttons, and the press.
///
/// The live adapter maps [WantWorld] onto what already exists:
///
///   standingPromises -> UnifiedSearchRepository.rules(), each row projected to
///                       OutstandingWant(id, title, tmdbId, seasonNumber)
///   createAirRule    -> UnifiedSearchRepository.recordSeries(
///                         query: title, titleOnly: true,
///                         maxCount: episodic ? 10 : 1).id
///                       titleOnly TRUE on purpose: a fulltext rule would match
///                       the title in another programme's description.
///   readRule         -> rules().firstWhere(id), projected to StandingRuleRow
///                       with floorCanBeWritten = canSetPatienceAndQuality and
///                       floorLines = qualityFloorHeight
///   writeFloor       -> UnifiedSearchRepository.setRuleSettings(
///                         rule, qualityFloorHeight: lines) != null
///   deleteRule       -> UnifiedSearchRepository.deleteRule(rule)
///   createRequest    -> SeerrRepository.createRequest(...).id
class WantService {
  WantService(this._world);

  final WantWorld _world;

  /// The standing-rule list, read once and held briefly.
  ///
  /// A shelf of forty cards each asking "is this already promised" is forty
  /// identical questions to a server that answers from a snapshot it rebuilds
  /// every fifteen minutes anyway. One clock, not forty.
  static const Duration _promiseCacheFor = Duration(seconds: 60);
  List<OutstandingWant>? _promises;
  DateTime? _promisesAt;

  Future<List<OutstandingWant>> _outstanding({bool fresh = false}) async {
    final held = _promises;
    final at = _promisesAt;
    if (!fresh &&
        held != null &&
        at != null &&
        DateTime.now().difference(at) < _promiseCacheFor) {
      return held;
    }
    final read = await _world.standingPromises();
    _promises = read;
    _promisesAt = DateTime.now();
    return read;
  }

  /// Drop the cached list. Called after every write, and worth calling when a
  /// screen knows the household just deleted something.
  void forgetPromises() {
    _promises = null;
    _promisesAt = null;
  }

  /// "Look for a better copy", for one card.
  ///
  /// [itemJson] is the item map the card already has in hand. Returns
  /// [OfferWant] only when there is a button to draw; every other answer draws
  /// nothing pressable, and the most common answer on a library curated on
  /// quality is [NothingBetterReachable], which is correct.
  Future<WantOffer> betterCopyOffer({
    required Map<String, dynamic> itemJson,
    required WantTarget target,
  }) async {
    final held = HeldCopy.fromItemJson(itemJson);
    return offerBetterCopy(
      held: held,
      target: target,
      routes: _world.configuredRoutes(),
      outstanding: await _outstanding(),
    );
  }

  /// "Fill in the rest of this show", for one series.
  ///
  /// [episodeJson] is every episode the server listed for the series, raw.
  /// [expectedEpisodesBySeason] comes from the show's own details; pass an
  /// empty map when it is not known and the survey claims no counts at all
  /// rather than deriving one from a guess.
  Future<WantOffer> completeShowOffer({
    required String seriesTitle,
    required String seriesId,
    required Iterable<Map<String, dynamic>> episodeJson,
    Map<int, int> expectedEpisodesBySeason = const <int, int>{},
    int? tmdbId,
  }) async {
    final episodes =
        episodeJson.map(HeldCopy.fromItemJson).toList(growable: false);
    final gaps = surveySeries(
      seriesTitle: seriesTitle,
      seriesId: seriesId,
      episodes: episodes,
      expectedEpisodesBySeason: expectedEpisodesBySeason,
      tmdbId: tmdbId,
    );
    return offerCompleteShow(
      seriesTitle: seriesTitle,
      seriesId: seriesId,
      gaps: gaps,
      routes: _world.configuredRoutes(),
      tmdbId: tmdbId,
      outstanding: await _outstanding(),
    );
  }

  /// The press. Writes the promise and proves it landed.
  ///
  /// Never throws. Every failure comes back as a [WantOutcome] the sheet can
  /// show in place.
  Future<WantOutcome> fulfil(Want want) async {
    if (!want.isKeepable) {
      // The planner refuses to build one of these. Checked again because the
      // consequence is a rule that quietly records a worse copy over a good
      // one, and nobody in these households would report that.
      debugPrint('WantService: refusing an unkeepable want for '
          '"${want.target.title}" (betterCopy on the air with no floor).');
      return const WantOutcome(landed: false, failure: WantFailure.unkeepable);
    }

    // The second press, arriving after the first one finished, which is what
    // actually happens when the card does not visibly change. Report the
    // EXISTING row as kept rather than refusing, so pressing twice shows the
    // same confirmation instead of silence.
    for (final promise in await _outstanding(fresh: true)) {
      if (promise.covers(want.target)) {
        return WantOutcome(
          landed: true,
          promiseId: promise.id,
          keptExisting: true,
        );
      }
    }

    final outcome = switch (want.route) {
      WantRoute.theAir => await _fulfilOnTheAir(want),
      WantRoute.theInternet => await _fulfilByAsking(want),
    };
    forgetPromises();
    return outcome;
  }

  Future<WantOutcome> _fulfilOnTheAir(Want want) async {
    final String? id;
    try {
      id = await _world.createAirRule(
        want.target.title,
        episodic: want.target.grain != WantGrain.film,
      );
    } catch (e) {
      debugPrint('WantService: the recorder refused to make a rule for '
          '"${want.target.title}" ($e).');
      return const WantOutcome(
          landed: false, failure: WantFailure.nothingWritten);
    }
    if (id == null || id.isEmpty) {
      return WantOutcome(
        landed: false,
        failure: WantFailure.nothingWritten,
        serverMessage: _world.lastServerMessage(),
      );
    }

    // A 2xx is not proof. The row has to be in the list the household can see.
    final row = await _readRuleQuietly(id);
    if (row == null) {
      debugPrint('WantService: the recorder answered with id "$id" for '
          '"${want.target.title}" and no such rule is in the list.');
      return const WantOutcome(landed: false, failure: WantFailure.didNotAppear);
    }

    final floor = want.pictureFloorLines;
    if (floor != null) {
      final settled = await _settleFloor(row, floor);
      if (!settled) {
        // Half a rule is worse than none: it would sweep the guide and take
        // whatever it found, over the top of a copy the household already has.
        await _deleteQuietly(id);
        return const WantOutcome(
            landed: false, failure: WantFailure.floorRefused);
      }
    }

    return WantOutcome(
      landed: true,
      promiseId: id,
      serverMessage: _world.lastServerMessage(),
    );
  }

  /// Writes the floor and proves the server is holding it.
  ///
  /// Accepts a stored floor at or ABOVE what was asked for. A server that
  /// rounds 796 up to the ladder value the settings screen already offers is
  /// still refusing everything worse than what is held, which is the whole
  /// point; a server that rounds it DOWN is not, and that rule must not be
  /// left standing. A floor the server will not report at all counts as not
  /// proven -- deliberately, because the floor is the only thing standing
  /// between a better-copy rule and a worse copy.
  Future<bool> _settleFloor(StandingRuleRow row, int floorLines) async {
    if (!row.floorCanBeWritten) {
      debugPrint('WantService: rule "${row.id}" takes no picture floor; '
          'a better-copy rule without one is not worth having.');
      return false;
    }
    bool wrote;
    try {
      wrote = await _world.writeFloor(row.id, floorLines);
    } catch (e) {
      debugPrint('WantService: the picture floor write failed on rule '
          '"${row.id}" ($e).');
      wrote = false;
    }
    if (!wrote) return false;

    final after = await _readRuleQuietly(row.id);
    final stored = after?.floorLines;
    if (stored == null) {
      debugPrint('WantService: rule "${row.id}" reports no picture floor after '
          'writing $floorLines; treating that as not written.');
      return false;
    }
    if (stored < floorLines) {
      debugPrint('WantService: asked rule "${row.id}" for a floor of '
          '$floorLines lines and it is holding $stored.');
      return false;
    }
    return true;
  }

  Future<WantOutcome> _fulfilByAsking(Want want) async {
    final tmdbId = want.target.tmdbId;
    final mediaType = want.target.tmdbMediaType;
    if (tmdbId == null || mediaType == null) {
      // The planner refuses to build one of these too.
      return const WantOutcome(
          landed: false, failure: WantFailure.nothingWritten);
    }
    final season = want.target.seasonNumber;
    String? id;
    try {
      id = await _world.createRequest(
        tmdbId: tmdbId,
        mediaType: mediaType,
        seasons: season == null ? null : <int>[season],
        allSeasons: mediaType == 'tv' && season == null,
      );
    } catch (e) {
      debugPrint('WantService: the request for "${want.target.title}" '
          'failed ($e).');
      return const WantOutcome(
          landed: false, failure: WantFailure.nothingWritten);
    }
    if (id == null || id.isEmpty) {
      return WantOutcome(
        landed: false,
        failure: WantFailure.nothingWritten,
        serverMessage: _world.lastServerMessage(),
      );
    }

    // Same proof as the air: the request has to appear in the same list, under
    // its own heading, or the household has been promised nothing.
    final appeared = (await _outstanding(fresh: true))
        .any((p) => p.id == id || p.covers(want.target));
    if (!appeared) {
      debugPrint('WantService: a request was made for "${want.target.title}" '
          'and it is not in the list.');
      return const WantOutcome(landed: false, failure: WantFailure.didNotAppear);
    }
    return WantOutcome(
      landed: true,
      promiseId: id,
      serverMessage: _world.lastServerMessage(),
    );
  }

  Future<StandingRuleRow?> _readRuleQuietly(String id) async {
    try {
      return await _world.readRule(id);
    } catch (e) {
      debugPrint('WantService: could not read rule "$id" back ($e).');
      return null;
    }
  }

  Future<void> _deleteQuietly(String id) async {
    try {
      final gone = await _world.deleteRule(id);
      if (!gone) {
        debugPrint('WantService: could not remove the half-made rule "$id". '
            'It has no picture floor and will take whatever it finds.');
      }
    } catch (e) {
      debugPrint('WantService: could not remove the half-made rule "$id" ($e).');
    }
  }
}
