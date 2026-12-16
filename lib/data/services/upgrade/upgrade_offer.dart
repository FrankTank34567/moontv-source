/// The answers [LibraryUpgradeService] gives, as values with no behaviour.
///
/// They carry no viewer-facing sentence on purpose. The words for a rule live
/// where the rule lives (`RecordingRuleOptions`, and the server's own verbatim
/// messages); a second vocabulary down here is how a screen and a recorder end
/// up describing the same thing differently. What these carry is enough for a
/// later user-interface pass to write one sentence in one place.
library;

import '../../models/copy_grade.dart';

/// Where a better copy would come from.
///
/// the owner's framing, 2026-09 and the reason both buttons exist at all: "find them
/// on the air or if not out if not high quality enough, through seeer. Or low
/// quality eventually replaced by high quality." The air is preferred; asking
/// is the fallback. Neither name is ever shown to a viewer -- STANDING-RULES
/// 13, which component does the work is not the household's business.
enum UpgradeRoute {
  /// A standing rule that watches the guide.
  overTheAir,

  /// A request that may arrive later, if ever.
  request,
}

/// Why no control is being offered.
///
/// EVERY ONE OF THESE MEANS THE BUTTON IS ABSENT. None of them means a greyed
/// row, and none of them means a row with an apology on it. They are separated
/// only so the reason can be logged and so a future pass can decide, once,
/// whether any of them deserves a line of text somewhere else on the screen.
enum NoOfferReason {
  /// The copy already grades at or above [CopyGrade.ceiling]. THE COMMON CASE
  /// for this library, which was curated on quality.
  alreadyAtCeiling,

  /// The item's dimensions were not there to measure, so nothing can be
  /// claimed about it. Never guess a tier from a label.
  cannotMeasure,

  /// Neither the guide nor a request is reachable from here right now.
  noRoute,

  /// Something is already standing for this title. Pressing again would make a
  /// second rule that competes with the first for the same four tuners.
  alreadyAsked,

  /// Not a thing that has a file: a folder, a placeholder, a live channel.
  notAFile,

  /// A series whose missing episodes could not be worked out. Distinct from
  /// [seriesIsComplete]: this is "could not tell", which must never be
  /// reported as "nothing is missing".
  cannotTell,

  /// A series with nothing missing.
  seriesIsComplete,
}

/// The answer to "does a better copy exist, and where would it come from".
class UpgradeOffer {
  /// Null when nothing is being offered.
  final UpgradeRoute? route;

  /// Why not, when [route] is null.
  final NoOfferReason? reason;

  /// What the household holds now. Null when it could not be measured.
  final CopyGrade? held;

  /// The rung the offer is aiming at.
  final CopyTier? target;

  /// The `QualityFloorHeight` to write on the rule so the recorder refuses
  /// anything below the target rung. Null on the request route, which has no
  /// such control.
  final int? floorLines;

  /// The library item the offer is about, and the title to search and record
  /// under. The title is the one the server already holds, never one the
  /// client composes.
  final String itemId;
  final String title;

  /// Identity for the request route. Null means that route is unavailable for
  /// this item however reachable the service is.
  final int? tmdbId;

  /// "movie" or "tv".
  final String mediaType;

  const UpgradeOffer({
    this.route,
    this.reason,
    this.held,
    this.target,
    this.floorLines,
    this.itemId = '',
    this.title = '',
    this.tmdbId,
    this.mediaType = 'movie',
  });

  const UpgradeOffer.none(NoOfferReason this.reason, {this.held})
      : route = null,
        target = null,
        floorLines = null,
        itemId = '',
        title = '',
        tmdbId = null,
        mediaType = 'movie';

  /// The only question a caller should ask before drawing anything.
  bool get isOffered => route != null;
}

/// One season's shortfall.
class SeasonGap {
  final int seasonNumber;

  /// How many episodes this season is expected to have. Zero means the count
  /// could not be established, and then [missing] is whatever the library
  /// itself marked as missing and nothing more.
  final int expected;
  final int held;

  const SeasonGap({
    required this.seasonNumber,
    required this.expected,
    required this.held,
  });

  int get missing {
    final gap = expected - held;
    return gap > 0 ? gap : 0;
  }
}

/// The answer to "what is missing from this series".
class SeriesGapOffer {
  final UpgradeRoute? route;
  final NoOfferReason? reason;

  /// Per season, ascending, specials excluded. Empty when nothing is missing.
  final List<SeasonGap> gaps;

  /// The season numbers a request would name. Only seasons with a real
  /// shortfall appear.
  final List<int> seasonsToAskFor;

  /// The rung the rest of the show is already held at, used as the floor for
  /// the rule so filling a gap cannot make the season worse than its
  /// neighbours. Null when nothing held could be measured.
  final CopyTier? heldTier;
  final int? floorLines;

  final String seriesId;
  final String title;
  final int? tmdbId;

  const SeriesGapOffer({
    this.route,
    this.reason,
    this.gaps = const <SeasonGap>[],
    this.seasonsToAskFor = const <int>[],
    this.heldTier,
    this.floorLines,
    this.seriesId = '',
    this.title = '',
    this.tmdbId,
  });

  const SeriesGapOffer.none(NoOfferReason this.reason)
      : route = null,
        gaps = const <SeasonGap>[],
        seasonsToAskFor = const <int>[],
        heldTier = null,
        floorLines = null,
        seriesId = '',
        title = '',
        tmdbId = null;

  bool get isOffered => route != null;

  int get missingEpisodeCount =>
      gaps.fold<int>(0, (sum, gap) => sum + gap.missing);
}

/// What happened when a promise was made, and -- the part that matters -- where
/// the viewer can now see it.
///
/// [landed] is NOT "the write returned 2xx". It is "the row was read back out
/// of the one list the household can open". A promise with no visible landing
/// place is the thing the standing rules call worse than no control at all, so
/// the service refuses to report success without it. See
/// `watching_for_view_model.dart`, which is that list.
class UpgradePromise {
  final bool ok;

  /// True when the promise was found in the standing-rule list afterwards.
  final bool landed;

  /// The id of the row it landed as, for a screen that wants to scroll to it.
  final String? ruleId;

  /// The server's own confirmation sentence, verbatim, or empty when it gave
  /// none. NEVER a sentence this layer invented.
  final String serverMessage;

  final UpgradeRoute? route;

  const UpgradePromise({
    required this.ok,
    this.landed = false,
    this.ruleId,
    this.serverMessage = '',
    this.route,
  });

  static const UpgradePromise refused = UpgradePromise(ok: false);
}

/// What the file that actually arrived turned out to be.
///
/// The floor on a rule is a filter over what the listing CLAIMS. This is the
/// measurement over what arrived, and it is the only thing that settles
/// whether the upgrade happened.
enum ArrivalVerdict {
  /// Strictly better by rung. The promise is kept.
  better,

  /// The same rung or worse. Nothing is deleted and nothing is claimed; the
  /// old copy stays exactly where it was.
  notBetter,

  /// The arrival could not be measured, which is not the same as not better.
  unmeasurable,
}
