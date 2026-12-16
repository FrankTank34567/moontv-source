/// ONE service for both of the buttons the owner asked for:
///
///   "a context menu button the requests a high quality version if one exists
///    on a specific card"
///   "a muenu button on series that fills in remaining seasons or completes
///    the show"
///
/// WHY ONE OBJECT AND NOT THREE. The two buttons look like different features
/// and are not. Both of them have to answer the same three questions in the
/// same order -- how good is what we hold, is there a route to something
/// better, and is something already standing for this title -- and then place a
/// promise in the same one list the household can open. Split across three
/// collaborators, the third question is the one that gets dropped: a "better
/// copy" object and a "fill the gaps" object each check their own kind of rule,
/// both create one, and the four tuners now have two rules fighting over the
/// same show with nobody able to say which won. Keeping the three answers and
/// the queue behind one door is the only way the de-duplication can be
/// airtight, because there is exactly one place a promise can be made from.
///
/// It also keeps one clock. The standing-rule list is read once and cached for
/// both buttons, instead of every card on a shelf asking the server the same
/// question.
///
/// WHAT IT DELIBERATELY DOES NOT DO.
///  * It composes no viewer-facing sentence. The server's own words are passed
///    through verbatim; everything else is left to the screen. Two vocabularies
///    for one rule is how a screen and a recorder come to describe the same
///    thing differently.
///  * It deletes nothing, ever. Replacing a held copy is the recorder's and the
///    library's business; this layer only asks.
///  * It never reports success on the strength of a 2xx. See [UpgradePromise].
library;

import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../../models/copy_grade.dart';
import '../../models/recording_rule_options.dart';
import '../../repositories/seerr_repository.dart';
import '../../repositories/unified_search_repository.dart';
import 'upgrade_offer.dart';

/// Everything this service needs from the world outside it, and nothing else.
///
/// The seam exists for one reason: the quality rule and the "is it already
/// asked for" rule are the two things most likely to be wrong, and neither can
/// be tested against a live server without creating real rules on a household
/// recorder that three families are watching. [LiveUpgradeWorld] below is the
/// only implementation that talks to anything.
abstract class UpgradeWorld {
  /// Whether the guide can be searched and a standing rule written at all.
  bool get canWatchTheGuide;

  /// Whether a request can be sent.
  bool get canRequest;

  /// Full item metadata including MediaSources, or null when it cannot be read.
  Future<Map<String, dynamic>?> itemJson(String itemId);

  /// Every episode row a series has, including the placeholders the library
  /// marks as missing.
  Future<List<Map<String, dynamic>>> episodesOf(String seriesId);

  /// Every standing rule and request, from the one list that already merges
  /// all of them.
  Future<List<UnifiedRuleOrRequest>> standingRules();

  /// Whether the guide actually has this title on it. Prefer the air, per
  /// the owner's framing, but only when the air really has it.
  Future<bool> titleIsOnTheAir(String title);

  /// Writes the standing rule. Returns null when nothing was created.
  Future<RecordSeriesResponse?> watchForTitle(String title);

  /// The settings the create route cannot carry.
  Future<bool> tuneRule(
    UnifiedRuleOrRequest rule, {
    int? qualityFloorHeight,
    bool? recordNewOnly,
  });

  /// Sends the request. [seasons] empty means the whole title.
  Future<bool> requestTitle({
    required int tmdbId,
    required String mediaType,
    List<int> seasons = const <int>[],
  });

  /// Season number to expected episode count, specials excluded. Empty means
  /// "could not be established", which must never be read as "nothing".
  Future<Map<int, int>> expectedEpisodeCounts(int tmdbId);
}

class LibraryUpgradeService {
  final UpgradeWorld _world;

  LibraryUpgradeService(this._world);

  /// The standing-rule list, held briefly so a shelf of cards asking "is this
  /// already asked for?" costs one call and not forty.
  ///
  /// A minute, which is the same figure `SeerrRepository` already uses for its
  /// badge count. Any write through this service clears it, so the list a
  /// viewer sees after pressing a button is never the stale one.
  static const int _rulesCacheMs = 60 * 1000;
  List<UnifiedRuleOrRequest>? _cachedRules;
  int _cachedRulesAtMs = 0;

  /// Item ids with a press in flight. A second press does nothing rather than
  /// making a second rule; the households this is for press again when
  /// nothing appears to happen, every time.
  final Set<String> _inFlight = <String>{};

  // ---------------------------------------------------------------- question 1
  // How good is what we hold? -- answered entirely by CopyGrade, which is the
  // one place the rule lives. Re-exported here so the two buttons and the
  // RuleIntent.betterCopy path all reach the same arithmetic through the same
  // door.

  /// The grade of a held item, or null when it cannot be measured.
  static CopyGrade? gradeOf(Map<String, dynamic> itemJson) =>
      CopyGrade.measure(itemJson);

  /// The `QualityFloorHeight` to write on a rule created for [intent].
  ///
  /// THIS IS THE JOIN between the button and [RuleIntent.betterCopy], and it is
  /// the reason the rule lives in one file. Both paths ask here:
  ///  * [RuleIntent.betterCopy] floors at the rung ABOVE what is held, so an
  ///    airing of the same quality is refused by the recorder itself. Anything
  ///    else and the rule fetches the same picture again forever.
  ///  * [RuleIntent.fillGaps] floors at the rung that is held, so an episode
  ///    arriving to fill a hole cannot be worse than the ones either side of
  ///    it. That is not a quality upgrade, it is not making the season ragged.
  ///
  /// Null means "do not write a floor at all", which is what a server stores as
  /// "the usual" (`unified_search_api.dart`: zero or less means back to usual,
  /// and the server then stops sending the field).
  static int? qualityFloorFor(RuleIntent intent, CopyGrade? held) {
    if (held == null) return null;
    return switch (intent) {
      RuleIntent.betterCopy => held.floorLinesForNextRung,
      RuleIntent.fillGaps => held.tier.lines - CopyGrade.kLineSlack,
    };
  }

  // ---------------------------------------------------------------- question 2
  // Does a better copy exist, and where from?

  /// The answer for one card.
  ///
  /// [itemId] is a Movie, an Episode or a Series. A Series is graded at its
  /// WORST held episode, because the weakest episode is the one the household
  /// actually notices; lifting a show means lifting that one.
  ///
  /// WHEN THE ANSWER IS "NO BETTER COPY EXISTS", which is the common case for a
  /// library curated on quality, this returns [UpgradeOffer.none] and the
  /// control must be ABSENT. Not greyed, not present with an apology. There are
  /// six separate ways to arrive at absent and all six of them draw nothing:
  /// see [NoOfferReason].
  Future<UpgradeOffer> offerBetterCopy(String itemId) async {
    if (itemId.isEmpty) {
      return const UpgradeOffer.none(NoOfferReason.notAFile);
    }
    if (_inFlight.contains(itemId)) {
      return const UpgradeOffer.none(NoOfferReason.alreadyAsked);
    }

    final item = await _world.itemJson(itemId);
    if (item == null) {
      return const UpgradeOffer.none(NoOfferReason.cannotMeasure);
    }

    final type = (item['Type'] as String?) ?? '';
    final title = _titleFor(item);
    if (title.isEmpty) {
      return const UpgradeOffer.none(NoOfferReason.notAFile);
    }

    final CopyGrade? held;
    if (type == 'Series') {
      held = await _worstHeldEpisodeGrade(itemId);
    } else if (type == 'Movie' || type == 'Episode' || type == 'Video') {
      held = CopyGrade.measure(item);
    } else {
      // A folder, a channel, a person, a placeholder. Nothing with a file
      // behind it, so nothing to improve on.
      return const UpgradeOffer.none(NoOfferReason.notAFile);
    }

    if (held == null) {
      return const UpgradeOffer.none(NoOfferReason.cannotMeasure);
    }

    final target = held.nextRung;
    if (target == null) {
      // At or above the ceiling. THE COMMON CASE HERE. 52 films and 1867
      // episodes on a volume curated on quality, so most cards land on this
      // line and draw no button at all.
      return UpgradeOffer.none(NoOfferReason.alreadyAtCeiling, held: held);
    }

    if (await _alreadyAsked(title: title)) {
      return UpgradeOffer.none(NoOfferReason.alreadyAsked, held: held);
    }

    final tmdbId = _tmdbIdOf(item);
    final mediaType = type == 'Movie' ? 'movie' : 'tv';

    // PREFER THE AIR, per the owner's framing -- but only where the air can honestly
    // be expected to win, and that is a narrower set than "the title is in the
    // guide".
    //
    // Held at standard definition, any HD channel beats it and the floor of 700
    // lines will keep the standard-definition airings out. Held at HD already,
    // the only thing over the air that could beat it is a 1080i broadcast, and
    // an interlaced 1080 broadcast is NOT reliably better than a good
    // progressive 720p file -- it would clear a 1060-line floor and still be
    // the worse picture. There is no field anywhere in the guide that would let
    // this service tell those apart, so it does not pretend it can: above
    // standard definition the air is not offered and the request is.
    final airIsWorthIt = held.tier == CopyTier.standard;
    if (airIsWorthIt &&
        _world.canWatchTheGuide &&
        await _world.titleIsOnTheAir(title)) {
      return UpgradeOffer(
        route: UpgradeRoute.overTheAir,
        held: held,
        target: target,
        floorLines: qualityFloorFor(RuleIntent.betterCopy, held),
        itemId: itemId,
        title: title,
        tmdbId: tmdbId,
        mediaType: mediaType,
      );
    }

    if (_world.canRequest && tmdbId != null) {
      return UpgradeOffer(
        route: UpgradeRoute.request,
        held: held,
        target: target,
        itemId: itemId,
        title: title,
        tmdbId: tmdbId,
        mediaType: mediaType,
      );
    }

    // Measurable, below the ceiling, nothing already standing -- and still no
    // way to act on it. Absent, for the same reason as all the others.
    return UpgradeOffer.none(NoOfferReason.noRoute, held: held);
  }

  // ---------------------------------------------------------------- question 3
  // What is missing from this series?

  /// The answer for a series card.
  ///
  /// TWO SOURCES, IN THIS ORDER, AND NEITHER IS ALLOWED TO INVENT THE OTHER:
  ///  1. The library's own missing markers. An episode row with
  ///     `LocationType: Virtual`, `IsMissing` or `IsPlaceholder` is the server
  ///     saying, per episode, that it knows about one it does not have. This is
  ///     the same spelling `lib/util/episode_playability.dart` already uses to
  ///     keep placeholders out of Next Up; the two must stay in step.
  ///  2. The expected episode count per season. This fills in the seasons the
  ///     library does not know exist at all, which the markers cannot.
  ///
  /// WHEN NEITHER IS AVAILABLE the answer is [NoOfferReason.cannotTell], and
  /// that is NOT the same as "nothing is missing". A button offered on a guess
  /// would promise to complete a show it cannot describe.
  Future<SeriesGapOffer> offerCompleteSeries(String seriesId) async {
    if (seriesId.isEmpty) {
      return const SeriesGapOffer.none(NoOfferReason.notAFile);
    }
    if (_inFlight.contains(seriesId)) {
      return const SeriesGapOffer.none(NoOfferReason.alreadyAsked);
    }

    final series = await _world.itemJson(seriesId);
    if (series == null || (series['Type'] as String?) != 'Series') {
      return const SeriesGapOffer.none(NoOfferReason.notAFile);
    }
    final title = _titleFor(series);
    if (title.isEmpty) {
      return const SeriesGapOffer.none(NoOfferReason.notAFile);
    }

    final episodes = await _world.episodesOf(seriesId);
    final tmdbId = _tmdbIdOf(series);

    // Specials are excluded throughout. Season 0 is a bag of everything a show
    // ever shot, it is never complete by any definition, and a button that can
    // never be finished is a button that nags forever.
    final held = <int, int>{};
    final markedMissing = <int, int>{};
    var worstTier = CopyTier.ultraHd;
    var measuredAny = false;

    for (final episode in episodes) {
      final season = _toInt(episode['ParentIndexNumber']) ?? -1;
      if (season <= 0) continue;
      if (_isPlaceholder(episode)) {
        markedMissing[season] = (markedMissing[season] ?? 0) + 1;
        continue;
      }
      held[season] = (held[season] ?? 0) + 1;
      final grade = CopyGrade.measure(episode);
      if (grade != null) {
        measuredAny = true;
        if (grade.tier.index < worstTier.index) worstTier = grade.tier;
      }
    }

    final expected = tmdbId == null
        ? const <int, int>{}
        : await _world.expectedEpisodeCounts(tmdbId);

    if (expected.isEmpty && markedMissing.isEmpty) {
      // Nothing said anything is missing, and nothing was in a position to.
      // "Could not tell", reported as itself -- an empty library shelf and a
      // complete show look identical from here, and the difference matters.
      return const SeriesGapOffer.none(NoOfferReason.cannotTell);
    }

    final seasons = <int>{...held.keys, ...markedMissing.keys, ...expected.keys}
        .where((s) => s > 0)
        .toList()
      ..sort();

    final gaps = <SeasonGap>[];
    for (final season in seasons) {
      final heldCount = held[season] ?? 0;
      final fromCounts = expected[season] ?? 0;
      // The larger of the two claims wins. A library that has marked three
      // episodes missing knows about them; a count that says the season has
      // twenty-two when the library has eighteen rows and no markers knows
      // about four more. Taking the maximum keeps whichever source saw more,
      // and neither source can make the other's evidence disappear.
      final fromMarkers = heldCount + (markedMissing[season] ?? 0);
      final expectedCount =
          fromCounts > fromMarkers ? fromCounts : fromMarkers;
      gaps.add(SeasonGap(
        seasonNumber: season,
        expected: expectedCount,
        held: heldCount,
      ));
    }

    final short = gaps.where((g) => g.missing > 0).toList(growable: false);
    if (short.isEmpty) {
      return const SeriesGapOffer.none(NoOfferReason.seriesIsComplete);
    }

    if (await _alreadyAsked(title: title)) {
      return const SeriesGapOffer.none(NoOfferReason.alreadyAsked);
    }

    // The floor for filling a gap is the rung the rest of the show is already
    // held at, never the rung above it. See [qualityFloorFor].
    final heldTier = measuredAny ? worstTier : null;
    final floor = heldTier == null
        ? null
        : qualityFloorFor(
            RuleIntent.fillGaps,
            CopyGrade(width: 0, height: 0, tier: heldTier),
          );

    final askFor = short.map((g) => g.seasonNumber).toList(growable: false);

    if (_world.canWatchTheGuide && await _world.titleIsOnTheAir(title)) {
      return SeriesGapOffer(
        route: UpgradeRoute.overTheAir,
        gaps: short,
        seasonsToAskFor: askFor,
        heldTier: heldTier,
        floorLines: floor,
        seriesId: seriesId,
        title: title,
        tmdbId: tmdbId,
      );
    }

    if (_world.canRequest && tmdbId != null) {
      return SeriesGapOffer(
        route: UpgradeRoute.request,
        gaps: short,
        seasonsToAskFor: askFor,
        heldTier: heldTier,
        seriesId: seriesId,
        title: title,
        tmdbId: tmdbId,
      );
    }

    return const SeriesGapOffer.none(NoOfferReason.noRoute);
  }

  // -------------------------------------------------------------------- queue
  // Where a promise lands so the viewer can see it.

  /// Acts on an offer.
  ///
  /// THERE IS NO NEW QUEUE, AND THAT IS THE POINT. A rule written here appears
  /// in `GET /UnifiedSearch/Rules`; a request written here appears in the same
  /// list under its own heading. That list is already on screen as the
  /// Recording Manager (`watching_for_view_model.dart`), which is the one
  /// manager for every standing rule and every request. A second queue owned by
  /// this service would be a second place to look, and the household would look
  /// in the wrong one.
  ///
  /// The promise is not reported as kept until the row has been READ BACK out
  /// of that list. A 2xx is not proof the rule exists (LESSONS-LEARNED, and the
  /// same reason `_makeRuleSkipWhatIsHeld` re-reads), and a promise the viewer
  /// cannot see is the thing the standing rules call worse than no control.
  Future<UpgradePromise> promiseBetterCopy(UpgradeOffer offer) async {
    if (!offer.isOffered) return UpgradePromise.refused;
    return _promise(
      key: offer.itemId,
      title: offer.title,
      route: offer.route!,
      intent: RuleIntent.betterCopy,
      floorLines: offer.floorLines,
      tmdbId: offer.tmdbId,
      mediaType: offer.mediaType,
      seasons: const <int>[],
    );
  }

  Future<UpgradePromise> promiseSeriesCompletion(SeriesGapOffer offer) async {
    if (!offer.isOffered) return UpgradePromise.refused;
    return _promise(
      key: offer.seriesId,
      title: offer.title,
      route: offer.route!,
      intent: RuleIntent.fillGaps,
      floorLines: offer.floorLines,
      tmdbId: offer.tmdbId,
      mediaType: 'tv',
      seasons: offer.seasonsToAskFor,
    );
  }

  Future<UpgradePromise> _promise({
    required String key,
    required String title,
    required UpgradeRoute route,
    required RuleIntent intent,
    required int? floorLines,
    required int? tmdbId,
    required String mediaType,
    required List<int> seasons,
  }) async {
    if (_inFlight.contains(key)) return UpgradePromise.refused;
    _inFlight.add(key);
    try {
      // THE SECOND PRESS. The in-flight set only covers two presses that
      // overlap; this covers the one that arrives after the first finished,
      // which is what actually happens -- the viewer presses, the card does not
      // visibly change, and they press again. Caught by a test on 2026-09-15:
      // without this the two presses made two rules for one show, and this
      // server has four tuners and nothing that arbitrates between them.
      //
      // It reports the EXISTING row as kept rather than refusing. Pressing
      // twice should show the same confirmation as pressing once; nothing was
      // written the second time, and the thing asked for is asked for and
      // visible, which is what the promise says.
      final standing = await _findRule(title: title, tmdbId: tmdbId);
      if (standing != null) {
        return UpgradePromise(
          ok: true,
          landed: true,
          ruleId: standing.id,
          route: route,
        );
      }

      if (route == UpgradeRoute.overTheAir) {
        final response = await _world.watchForTitle(title);
        _cachedRules = null;
        if (response == null || (response.id ?? '').isEmpty) {
          // The server may have said why. Its sentence goes to the log, never
          // to the viewer as a success.
          final words = response?.message.trim() ?? '';
          if (words.isNotEmpty) {
            debugPrint('LibraryUpgradeService: rule not created: $words');
          }
          return UpgradePromise.refused;
        }

        final landedRule = await _findRule(title: title);
        if (landedRule != null) {
          // The settings the create route cannot carry, written now that there
          // is an id -- the same manoeuvre `series_rule_controller.create`
          // already uses.
          //
          // recordNewOnly is set to FALSE for both intents, and for the same
          // reason in each: a better copy of an episode the house already has
          // is by definition a repeat, and a season from 1998 is not a new
          // showing either. `live_tv_record_repository.dart` records that Handy
          // House is deliberately false for exactly this reason.
          await _world.tuneRule(
            landedRule,
            qualityFloorHeight: floorLines,
            recordNewOnly: false,
          );
        }

        return UpgradePromise(
          ok: true,
          landed: landedRule != null,
          ruleId: landedRule?.id,
          serverMessage: response.message.trim(),
          route: route,
        );
      }

      if (tmdbId == null) return UpgradePromise.refused;
      final sent = await _world.requestTitle(
        tmdbId: tmdbId,
        mediaType: mediaType,
        seasons: seasons,
      );
      _cachedRules = null;
      if (!sent) return UpgradePromise.refused;
      final landedRow = await _findRule(title: title, tmdbId: tmdbId);
      return UpgradePromise(
        ok: true,
        landed: landedRow != null,
        ruleId: landedRow?.id,
        route: route,
      );
    } finally {
      _inFlight.remove(key);
    }
  }

  // ----------------------------------------------------------------- arrival

  /// What the file that actually arrived turned out to be.
  ///
  /// The floor written on a rule filters what the LISTING claims. The curated
  /// transfer proved listings lie in both directions, so the floor cannot be
  /// the last word. This is the last word, and it is a measurement.
  ///
  /// It changes nothing by itself. Nothing is deleted on [ArrivalVerdict.better]
  /// and nothing is deleted on [ArrivalVerdict.notBetter] either; what this
  /// answers is whether the promise on the household's screen can honestly be
  /// closed.
  static ArrivalVerdict verdictOnArrival(
    CopyGrade before,
    Map<String, dynamic> arrivedJson,
  ) {
    final after = CopyGrade.measure(arrivedJson);
    if (after == null) return ArrivalVerdict.unmeasurable;
    return after.isBetterThan(before)
        ? ArrivalVerdict.better
        : ArrivalVerdict.notBetter;
  }

  // ------------------------------------------------------------------ helpers

  Future<CopyGrade?> _worstHeldEpisodeGrade(String seriesId) async {
    final episodes = await _world.episodesOf(seriesId);
    CopyGrade? worst;
    for (final episode in episodes) {
      if (_isPlaceholder(episode)) continue;
      final grade = CopyGrade.measure(episode);
      if (grade == null) continue;
      if (worst == null || grade.tier.index < worst.tier.index) worst = grade;
    }
    return worst;
  }

  Future<List<UnifiedRuleOrRequest>> _rules() async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final cached = _cachedRules;
    if (cached != null && (now - _cachedRulesAtMs) < _rulesCacheMs) {
      return cached;
    }
    final fresh = await _world.standingRules();
    _cachedRules = fresh;
    _cachedRulesAtMs = now;
    return fresh;
  }

  /// Whether anything is already standing for this title.
  ///
  /// WHY THE CHECK IS HERE AND NOT IN EITHER BUTTON. Both buttons write into
  /// the same list, so both have to look in the same list, with the same
  /// matching. This server has four tuners and no arbitration between them: two
  /// rules for one show is two rules competing for the same tuner, and there is
  /// nothing in the house that would sort that out.
  ///
  /// Matching is on the trimmed, case-folded title. It is deliberately blunt:
  /// the cost of a false match is a button that does not appear, and the cost
  /// of a miss is a duplicate rule on a recorder nobody is watching.
  Future<bool> _alreadyAsked({required String title}) async =>
      await _findRule(title: title) != null;

  Future<UnifiedRuleOrRequest?> _findRule({
    required String title,
    int? tmdbId,
  }) async {
    final wanted = title.trim().toLowerCase();
    if (wanted.isEmpty) return null;
    for (final rule in await _rules()) {
      if (tmdbId != null && rule.tmdbId == tmdbId) return rule;
      if (rule.title.trim().toLowerCase() == wanted) return rule;
    }
    return null;
  }

  static String _titleFor(Map<String, dynamic> item) {
    final name = (item['Name'] as String?)?.trim() ?? '';
    final type = item['Type'] as String?;
    if (type == 'Episode') {
      // An episode is recorded and requested under its SHOW's name; "The One
      // With The Ring" is not a thing any guide or any request understands.
      final series = (item['SeriesName'] as String?)?.trim() ?? '';
      if (series.isNotEmpty) return series;
    }
    return name;
  }

  /// The identity the request route needs.
  ///
  /// Null when the item has no TMDb id, and null is then carried all the way
  /// out to "no route". Nothing here matches on title against a request
  /// service: a title match would eventually fetch the wrong film, and the
  /// household would have no way to tell that is what happened.
  static int? _tmdbIdOf(Map<String, dynamic> item) {
    final ids = item['ProviderIds'];
    if (ids is! Map) return null;
    for (final entry in ids.entries) {
      if ((entry.key as String?)?.toLowerCase() != 'tmdb') continue;
      return _toInt(entry.value);
    }
    return null;
  }

  /// The library's own "I know about this one and do not have it" markers.
  ///
  /// Same three keys as `lib/util/episode_playability.dart:31`, on purpose. If
  /// that file ever learns a fourth, this needs it too, or Next Up and this
  /// service will disagree about which episodes exist.
  static bool _isPlaceholder(Map<String, dynamic> episode) {
    final location = (episode['LocationType'] as String?)?.toLowerCase();
    if (location == 'virtual') return true;
    return episode['IsVirtualItem'] == true ||
        episode['IsMissing'] == true ||
        episode['IsPlaceholder'] == true;
  }

  static int? _toInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }
}

/// The only implementation that touches a server.
///
/// It is a thin translation and holds no decisions: everything it exposes is a
/// call that already existed somewhere else, renamed to the question this
/// service asks. Any judgement added down here would be a second opinion on the
/// quality rule, which is the thing this whole design exists to prevent.
class LiveUpgradeWorld implements UpgradeWorld {
  final MediaServerClient _client;
  final UnifiedSearchRepository _search;
  final SeerrRepository _seerr;

  LiveUpgradeWorld(this._client, this._search, this._seerr);

  @override
  bool get canWatchTheGuide => _search.isAvailable;

  @override
  bool get canRequest => _seerr.isAvailable;

  @override
  Future<Map<String, dynamic>?> itemJson(String itemId) async {
    try {
      // MediaSources has to be asked for by name or the streams do not arrive,
      // and without the streams there are no dimensions and nothing can be
      // measured. ProviderIds is what the request route is identified by.
      return await _client.itemsApi.getItem(
        itemId,
        fields: 'MediaSources,MediaStreams,ProviderIds',
      );
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<Map<String, dynamic>>> episodesOf(String seriesId) async {
    try {
      final response = await _client.itemsApi.getEpisodes(
        seriesId,
        fields: 'MediaSources,MediaStreams',
      );
      final items = (response['Items'] as List?) ?? const [];
      return items
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .toList(growable: false);
    } catch (_) {
      return const <Map<String, dynamic>>[];
    }
  }

  @override
  Future<List<UnifiedRuleOrRequest>> standingRules() => _search.rules();

  @override
  Future<bool> titleIsOnTheAir(String title) async {
    final matches = await _search.matchesFor(title);
    if (matches == null) return false;
    final wanted = title.trim().toLowerCase();
    // A title match only. A fulltext hit on a description mentioning the film
    // is not the film being on.
    return matches.any(
      (m) => m.isTitleMatch && m.title.trim().toLowerCase() == wanted,
    );
  }

  @override
  Future<RecordSeriesResponse?> watchForTitle(String title) =>
      _search.recordSeries(query: title, titleOnly: true, maxCount: 10);

  @override
  Future<bool> tuneRule(
    UnifiedRuleOrRequest rule, {
    int? qualityFloorHeight,
    bool? recordNewOnly,
  }) async {
    final response = await _search.setRuleSettings(
      rule,
      qualityFloorHeight: qualityFloorHeight,
      recordNewOnly: recordNewOnly,
    );
    return response != null;
  }

  @override
  Future<bool> requestTitle({
    required int tmdbId,
    required String mediaType,
    List<int> seasons = const <int>[],
  }) async {
    try {
      await _seerr.createRequest(
        mediaId: tmdbId,
        mediaType: mediaType,
        seasons: seasons.isEmpty ? null : seasons,
        allSeasons: false,
      );
      return true;
    } catch (_) {
      // The unified route takes no seasons, so it is only good enough for a
      // whole title. Used only when the per-season call could not be made.
      if (seasons.isNotEmpty) return false;
      return _search.requestMedia(tmdbId: tmdbId, mediaType: mediaType);
    }
  }

  @override
  Future<Map<int, int>> expectedEpisodeCounts(int tmdbId) async {
    try {
      final details = await _seerr.getTvDetails(tmdbId);
      final counts = <int, int>{};
      for (final season in details.seasons) {
        if (season.seasonNumber <= 0) continue;
        final count = season.episodeCount ?? 0;
        if (count <= 0) continue;
        counts[season.seasonNumber] = count;
      }
      return counts;
    } catch (_) {
      // Empty means "could not be established". The caller turns that into
      // cannotTell, never into "nothing is missing".
      return const <int, int>{};
    }
  }
}
