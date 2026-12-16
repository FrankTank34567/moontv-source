/// Piece two of three: given what the household holds, work out whether a
/// better copy can actually be got, and from where.
///
/// This file decides nothing about "better" -- `copy_quality.dart` owns that --
/// and it sends nothing. It answers one question, [BetterCopyOffer], and a null
/// answer is the instruction "do not draw the button".
///
/// THE ORDER IS THE OWNER'S, and it is the whole design: *"the search can be modified
/// to surface show and movie cards right? Then find them on the air or if not
/// out if not high quality enough, through seeer."* So: the air first, then
/// ask. Never both, never a chooser.
library;

import 'package:server_core/server_core.dart';

import 'copy_quality.dart';

/// Where a better copy would come from. The viewer never sees either word.
enum BetterCopyRoute {
  /// A standing Watch For rule with a picture floor on it, so the recorder
  /// takes the show again only from an airing good enough to be an upgrade.
  overTheAir,

  /// Not on television anywhere this household receives. The press becomes a
  /// request, which lands in the same one list as every rule.
  byRequest,
}

/// The offer, or the absence of one.
///
/// Built only when there is a real landing place for the press. Every field
/// here is something the caller needs to actually perform the action; nothing
/// here is decoration.
class BetterCopyOffer {
  final BetterCopyRoute route;

  /// What is in the house now. Never null on an offer: an unmeasured copy can
  /// never produce one, because there would be no floor to ask for and no way
  /// to know when the promise was kept.
  final PictureTier heldTier;

  /// The rung being asked for. Always exactly one above [heldTier].
  final PictureTier wantedTier;

  /// The title as the guide spells it -- what a Watch For rule is written from.
  final String ruleQuery;

  /// For the request route. Null on the air route.
  final int? tmdbId;
  final String? mediaType;

  /// How many unfinished airings the guide currently shows. Zero on the
  /// request route. Never shown as a number to the viewer; it is here so the
  /// caller can tell "on soon" from "on now" without asking again.
  final int airingCount;

  const BetterCopyOffer({
    required this.route,
    required this.heldTier,
    required this.wantedTier,
    required this.ruleQuery,
    this.tmdbId,
    this.mediaType,
    this.airingCount = 0,
  });

  /// The number that goes on the rule. Reading it from the tier rather than
  /// re-deriving it is the single-place rule from `copy_quality.dart`.
  int get qualityFloorHeight => wantedTier.qualityFloorHeight;
}

/// What a series is provably missing.
///
/// "Provably" is doing a lot of work and it is measured. Read off this
/// server's `jellyfin.db` on 2026-09-15:
///
///   * `select Type, IsVirtualItem, count(*) from BaseItems group by 1,2`
///     returns **zero** episodes with `IsVirtualItem = 1`. All 1881 episodes
///     are real files. Jellyfin here is not creating placeholder rows for
///     episodes it knows about but does not have, so **nothing in the library
///     can tell this app that a whole season is missing.**
///   * 132 seasons hold at least one numbered episode. 12 of them have holes
///     between episode 1 and the highest episode held: 83 episodes across 11
///     series. Those holes ARE provable, from held index numbers alone, with
///     no extra call.
///   * 117 of the 1881 episodes carry no season or episode number at all.
///     They are counted in [unplaceableCount] and never used as evidence of
///     anything, because an episode with no number cannot fill or open a hole.
///
/// So this report is a LOWER BOUND and says so. It is used for two things and
/// no third: to decide whether the "complete this show" press is offered at
/// all, and to keep the sentence on screen honest. It is never used to
/// enumerate what to ask for -- that is the recorder's job, via
/// `RuleIntent.fillGaps`, which sets `SkipEpisodesInLibrary` and lets the
/// server do the arithmetic against its own library rather than against this
/// app's guess.
class SeriesGapReport {
  /// (season, episode) pairs absent between 1 and the highest episode held in
  /// each season the household has any of. Sorted.
  final List<({int season, int episode})> interiorHoles;

  /// Season numbers the household holds at least one numbered episode of.
  final Set<int> seasonsHeld;

  /// Episodes in the library with no usable season/episode number.
  final int unplaceableCount;

  const SeriesGapReport({
    required this.interiorHoles,
    required this.seasonsHeld,
    required this.unplaceableCount,
  });

  static const empty = SeriesGapReport(
    interiorHoles: [],
    seasonsHeld: {},
    unplaceableCount: 0,
  );

  bool get hasProvableGap => interiorHoles.isNotEmpty;

  /// True when the app genuinely cannot say whether anything is missing.
  ///
  /// Either nothing numbered is held, or everything held is numbered but there
  /// is no hole -- which does NOT mean the show is complete, only that no hole
  /// is visible from here. The two are kept apart because the first must not
  /// be described to a viewer as a complete show.
  bool get nothingPlaceable => seasonsHeld.isEmpty;

  /// Reads held episodes out of raw Jellyfin item maps. Pure; no network.
  ///
  /// Takes the raw list because that is what `ItemsApi.getEpisodes` hands
  /// back, and because a typed model in between would be a third place for the
  /// numbers to be wrong.
  static SeriesGapReport fromEpisodeJson(Iterable<Map<String, dynamic>> raw) {
    final held = <int, Set<int>>{};
    var unplaceable = 0;
    for (final item in raw) {
      // A placeholder row would be a claim about a file that is not there.
      // None exist on this server today (measured above), but if the library
      // option is ever turned on, counting them as held would turn every
      // known-missing episode into a held one and silence the button.
      if (item['IsVirtualItem'] == true || item['LocationType'] == 'Virtual') {
        continue;
      }
      final season = _positiveInt(item['ParentIndexNumber']);
      final episode = _positiveInt(item['IndexNumber']);
      if (season == null || episode == null) {
        unplaceable++;
        continue;
      }
      (held[season] ??= <int>{}).add(episode);
    }

    final holes = <({int season, int episode})>[];
    for (final season in held.keys.toList()..sort()) {
      final episodes = held[season]!;
      final highest = episodes.reduce((a, b) => a > b ? a : b);
      for (var e = 1; e <= highest; e++) {
        if (!episodes.contains(e)) holes.add((season: season, episode: e));
      }
    }

    return SeriesGapReport(
      interiorHoles: List.unmodifiable(holes),
      seasonsHeld: Set.unmodifiable(held.keys.toSet()),
      unplaceableCount: unplaceable,
    );
  }

  static int? _positiveInt(Object? value) {
    final n = value is int ? value : (value is num ? value.toInt() : null);
    return (n != null && n > 0) ? n : null;
  }
}

/// What the guide can be asked about one title. A function rather than a
/// repository so this file can be tested with three lines of fake and so the
/// caller keeps control of caching and of which search call it spends.
typedef EntityLookup = Future<UnifiedEntity?> Function(String title);

/// Whether a standing rule for this title could actually carry a picture
/// floor.
///
/// This is NOT a formality. `UnifiedSearchRepository.setRuleSettings` already
/// records, measured on 2026-09-13, a 404 from the settings route on every
/// rule kind except a Watch For rule. An upgrade rule whose floor cannot be
/// written is a rule that records the same copy again and fills the volume, so
/// when this answers false the air route is not offered and the question falls
/// through to the request route.
typedef FloorWritable = bool Function(UnifiedEntity entity);

class UpgradeAvailability {
  final EntityLookup _lookUp;
  final FloorWritable _floorWritable;

  /// How far up the ladder this household is willing to be taken.
  ///
  /// Default is [PictureTier.fullHigh], not [PictureTier.ultra]. The volume is
  /// 3.7 TB holding 1.9 TB; promoting a library of 56 series to 4K one button
  /// press at a time fills it, and nobody in these the households is going
  /// to notice a disk filling until playback stops.
  final PictureTier ceiling;

  const UpgradeAvailability({
    required EntityLookup lookUp,
    required FloorWritable floorWritable,
    this.ceiling = PictureTier.fullHigh,
  })  : _lookUp = lookUp,
        _floorWritable = floorWritable;

  /// The better-copy question, for one card.
  ///
  /// Returns null -- meaning DRAW NO BUTTON -- in every one of these cases,
  /// and they are not lumped together by accident; each is a separate early
  /// return so a future reader can see which one fired:
  ///
  ///  1. the held copy has no measured picture at all;
  ///  2. the held copy is already at [ceiling] or above;
  ///  3. the title is not in the guide and cannot be requested either.
  ///
  /// Case 2 is the COMMON one here and it must stay silent. This library is
  /// curated on quality: of 1933 measured video streams on 2026-09-15, 1514
  /// are already at the 720 rung and 298 at 1080 under the rule in
  /// `copy_quality.dart`. A "get a better copy" row that appears on all of
  /// them and does nothing is exactly the control the standing rules forbid --
  /// offered, pressed, and nothing visible happens.
  Future<BetterCopyOffer?> betterCopyFor({
    required Map<String, dynamic> heldItemJson,
    required String title,
  }) async {
    final held = MeasuredPicture.fromItemJson(heldItemJson);
    final heldTier = CopyQuality.tierOf(held);
    if (heldTier == null) return null;

    final wanted = CopyQuality.wantedAbove(held, ceiling: ceiling);
    if (wanted == null) return null;

    final entity = await _lookUp(title);
    if (entity == null) return null;

    if (entity.hasAirings && _floorWritable(entity)) {
      return BetterCopyOffer(
        route: BetterCopyRoute.overTheAir,
        heldTier: heldTier,
        wantedTier: wanted,
        ruleQuery: entity.ruleQuery,
        airingCount: entity.airings.length,
      );
    }

    // THE HONEST PART. A guide row carries no Width, no Height and no
    // resolution field of any kind -- every field of `UnifiedSearchResult` was
    // read on 2026-09-15 and there is nothing there. So the air route never
    // claims the airing is better. It asks the recorder for a floor one rung
    // above what is held and lets the recorder refuse. If the floor cannot be
    // written, an over-the-air rule would be a promise with nothing enforcing
    // it, so we fall through to the request route rather than make it.

    final request = entity.requestRow;
    final tmdbId = request?.tmdbId;
    if (request == null || tmdbId == null) return null;

    return BetterCopyOffer(
      route: BetterCopyRoute.byRequest,
      heldTier: heldTier,
      wantedTier: wanted,
      ruleQuery: entity.ruleQuery,
      tmdbId: tmdbId,
      mediaType: request.mediaType,
    );
  }

  /// The complete-this-show question.
  ///
  /// Deliberately NOT a list of episodes to ask for. The press creates one
  /// `RuleIntent.fillGaps` rule, which is the intent that sets
  /// `SkipEpisodesInLibrary` and hands the arithmetic to the server, against
  /// the server's own library rather than against this app's page of episodes.
  /// [report] decides only whether the press is offered and what the row is
  /// allowed to say.
  ///
  /// Null -- no button -- when the series has no airings AND cannot be
  /// requested. A show with no hole visible from here still gets the button
  /// when it is on the air, because the recorder can see seasons this app
  /// cannot (measured: zero virtual episodes in this library, so an entirely
  /// absent season is invisible from the client).
  Future<BetterCopyOffer?> completeSeriesFor({
    required String title,
    required SeriesGapReport report,
  }) async {
    final entity = await _lookUp(title);
    if (entity == null) return null;

    // fillGaps takes whatever the guide has, at whatever the rule's usual
    // floor is. There is no upgrade here, so both tiers are the bottom rung
    // and `qualityFloorHeight` comes out 0 -- "Anything the channel sends",
    // which is the existing wording on that row and the correct one: a missing
    // episode at standard definition is better than no episode.
    const noFloor = PictureTier.belowStandard;

    if (entity.hasAirings) {
      return BetterCopyOffer(
        route: BetterCopyRoute.overTheAir,
        heldTier: noFloor,
        wantedTier: noFloor,
        ruleQuery: entity.ruleQuery,
        airingCount: entity.airings.length,
      );
    }

    final request = entity.requestRow;
    final tmdbId = request?.tmdbId;
    if (request == null || tmdbId == null) return null;

    return BetterCopyOffer(
      route: BetterCopyRoute.byRequest,
      heldTier: noFloor,
      wantedTier: noFloor,
      ruleQuery: entity.ruleQuery,
      tmdbId: tmdbId,
      mediaType: request.mediaType,
    );
  }
}
