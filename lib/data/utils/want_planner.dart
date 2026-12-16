/// Turns facts about the shelf into the answer "is there a button here, and
/// what exactly does pressing it promise".
///
/// Every function here is pure. Nothing fetches, nothing writes, nothing needs
/// a BuildContext. That is the point: the two buttons are a repository call and
/// a menu item away from this file, and the decisions that are hard to get
/// right are all testable without a server, a tuner or a television.
///
/// The repository pass that comes later supplies the inputs -- item maps from
/// `ItemsApi.getEpisodes`, season counts from the request service's show
/// details, outstanding promises from `UnifiedSearchApi.rules()` -- and then
/// writes the want through `LiveTvRecordRepository.recordEveryEpisode` (air) or
/// the request route (internet). None of that belongs here.
library;

import '../models/held_copy.dart';
import '../models/library_gap.dart';
import '../models/picture_grade.dart';
import '../models/want.dart';

/// The best grade the AIR can deliver in this household.
///
/// NOT MEASURED. This is the one number in this file that is an assumption, and
/// it is written down as an assumption rather than buried. The tuners here are
/// TVHeadend with four inputs plus 465 IPTV and 370 Pluto channels; what those
/// actually top out at was not checked. hd1080 is the conservative guess in the
/// safe direction -- guessing HIGH would make the planner offer air upgrades
/// that can never arrive.
///
/// TODO(measure): read the video height off a handful of recordings from each
/// kind of channel on this server and replace this with what came back. Until
/// then, a held 1080 copy is never offered an air upgrade, which may be wrong
/// and is at least quiet.
const PictureGrade kAirCeiling = PictureGrade.hd1080;

/// The best grade a REQUEST can deliver. The internet has 4K in it.
const PictureGrade kInternetCeiling = PictureGrade.uhd4k;

PictureGrade _ceilingOf(WantRoute route) => switch (route) {
      WantRoute.theAir => kAirCeiling,
      WantRoute.theInternet => kInternetCeiling,
    };

/// "Look for a better copy" on one card.
///
/// The button is drawn ONLY when this returns [OfferWant]. Every other answer
/// draws nothing pressable, and the most common answer in a library curated on
/// quality is [NothingBetterReachable] -- which is correct and is not a
/// failure.
///
/// [routes] is what this household actually has configured. An empty set is a
/// household with nowhere to ask, and the honest answer there is [CannotTell],
/// not a button.
WantOffer offerBetterCopy({
  required HeldCopy held,
  required WantTarget target,
  required Set<WantRoute> routes,
  Iterable<OutstandingWant> outstanding = const <OutstandingWant>[],
}) {
  // A placeholder is not a poor copy, it is no copy. That is the other
  // button's question, and answering it here would put "get a better copy" on
  // an episode nobody has.
  if (held.isPlaceholder) {
    return const CannotTell('nothing held; this is a fill-gaps question');
  }
  if (held.grade == PictureGrade.unknown) {
    // The server never measured it, so neither can we. Offering the button
    // here is how a good copy gets replaced by a worse one.
    return const CannotTell('no measured frame on the held copy');
  }
  if (held.grade.nextRungUp == null) {
    return NothingBetterReachable(held.grade);
  }

  for (final promise in outstanding) {
    if (promise.covers(target)) return AlreadyPromised(promise.id);
  }

  if (routes.isEmpty) {
    return const CannotTell('no route configured in this household');
  }

  final gap = LibraryGap(
    target: target,
    kind: GapKind.heldButBeatable,
    heldGrade: held.grade,
    heldWidth: held.width,
    heldHeight: held.height,
  );

  // The air first, always. the owner: find them on the air, and only ask if the air
  // cannot do it. The air is only tried when its ceiling actually beats what is
  // held -- otherwise the rule would sweep for a fortnight and deliver nothing,
  // which is a promise with a visible row and no possible outcome.
  for (final route in const [WantRoute.theAir, WantRoute.theInternet]) {
    if (!routes.contains(route)) continue;
    if (!_ceilingOf(route).isBetterThan(held.grade)) continue;
    final want = Want.forGap(gap, route);
    if (want != null) return OfferWant(want);
  }

  // Every configured route was either incapable of beating what is held, or
  // could not name the target. Both are "there is nothing to offer here".
  return NothingBetterReachable(held.grade);
}

/// Everything missing from one series, at the two grains the routes can hold.
///
/// TWO TIERS, because what this server will tell us about an absent episode was
/// not established and must not be assumed:
///
///  * Tier 1, always available: COUNTS. A season holding fewer episodes than it
///    is known to have is a gap, at season grain, with a number. This is also
///    the grain a request is written at, so it is enough on its own.
///  * Tier 2, only when the server returns virtual items: the exact episodes.
///    `HeldCopy.isPlaceholder` is how they arrive. If none ever come back, tier
///    1 still answers and nothing pretends otherwise.
///
/// [expectedEpisodesBySeason] comes from the show's own details. Pass an empty
/// map when it is not known: the survey then reports only what it can see, and
/// reports no counts at all rather than deriving one from a guess.
///
/// THE QUALITY HALF uses the SHOW'S OWN STANDARD, not the top of the ladder.
/// An episode is beatable when it is strictly below the grade most of the rest
/// of the show is held at. A household that curated a series at 720 is not
/// told, forty times, that 1080 exists; they are told about the one season that
/// is a videotape. This is what keeps "complete this show" from turning into a
/// standing instruction to re-acquire the entire library.
List<LibraryGap> surveySeries({
  required String seriesTitle,
  required String seriesId,
  required Iterable<HeldCopy> episodes,
  Map<int, int> expectedEpisodesBySeason = const <int, int>{},
  int? tmdbId,
}) {
  final gaps = <LibraryGap>[];
  final held = episodes.toList(growable: false);

  WantTarget seasonTarget(int season) => WantTarget(
        grain: WantGrain.season,
        title: seriesTitle,
        seriesId: seriesId,
        seasonNumber: season,
        tmdbId: tmdbId,
        tmdbMediaType: 'tv',
      );

  // ---- tier 1: counts ----
  final realBySeason = <int, int>{};
  for (final copy in held) {
    if (copy.isPlaceholder) continue;
    final season = copy.seasonNumber;
    if (season == null) continue;
    realBySeason[season] = (realBySeason[season] ?? 0) + 1;
  }
  for (final entry in expectedEpisodesBySeason.entries) {
    // Season 0 is specials. Never counted as a hole: a show is not incomplete
    // for want of a Christmas special nobody knew existed.
    if (entry.key == 0) continue;
    final expected = entry.value;
    if (expected <= 0) continue;
    final have = realBySeason[entry.key] ?? 0;
    if (have >= expected) continue;
    gaps.add(LibraryGap(
      target: seasonTarget(entry.key),
      kind: GapKind.nothingHeld,
      missingCount: expected - have,
      expectedCount: expected,
    ));
  }

  // ---- tier 2: named absences ----
  for (final copy in held) {
    if (!copy.isPlaceholder) continue;
    gaps.add(LibraryGap(
      target: WantTarget(
        grain: WantGrain.episode,
        title: seriesTitle,
        seriesId: seriesId,
        seasonNumber: copy.seasonNumber,
        episodeNumber: copy.episodeNumber,
        tmdbId: tmdbId,
        tmdbMediaType: 'tv',
      ),
      kind: GapKind.nothingHeld,
    ));
  }

  // ---- the quality half ----
  final standard = seriesStandard(held);
  if (standard != PictureGrade.unknown) {
    for (final copy in held) {
      if (!copy.isRealAndMeasured) continue;
      if (!standard.isBetterThan(copy.grade)) continue;
      gaps.add(LibraryGap(
        target: WantTarget(
          grain: WantGrain.episode,
          title: seriesTitle,
          itemId: copy.itemId,
          seriesId: seriesId,
          seasonNumber: copy.seasonNumber,
          episodeNumber: copy.episodeNumber,
          tmdbId: tmdbId,
          tmdbMediaType: 'tv',
        ),
        kind: GapKind.heldButBeatable,
        heldGrade: copy.grade,
        heldWidth: copy.width,
        heldHeight: copy.height,
      ));
    }
  }

  return gaps;
}

/// The grade this show is mostly held at.
///
/// The mode, not the maximum: one 1080 pilot in a 480 run does not make the run
/// beatable forty times over. Ties go to the HIGHER grade, because a show held
/// half at 720 and half at 1080 is a show somebody was part-way through
/// upgrading, and finishing that is the thing they were asking for.
///
/// Returns [PictureGrade.unknown] when nothing measurable is held, which
/// switches the quality half of the survey off entirely.
PictureGrade seriesStandard(Iterable<HeldCopy> episodes) {
  final counts = <PictureGrade, int>{};
  for (final copy in episodes) {
    if (!copy.isRealAndMeasured) continue;
    counts[copy.grade] = (counts[copy.grade] ?? 0) + 1;
  }
  if (counts.isEmpty) return PictureGrade.unknown;

  var best = PictureGrade.unknown;
  var bestCount = -1;
  for (final entry in counts.entries) {
    final rank = entry.key.rungIndex ?? -1;
    final bestRank = best.rungIndex ?? -1;
    if (entry.value > bestCount ||
        (entry.value == bestCount && rank > bestRank)) {
      best = entry.key;
      bestCount = entry.value;
    }
  }
  return best;
}

/// "Fill in the rest of this show" on a series.
///
/// Returns [OfferWant] only when there is something to do AND a route that can
/// do it. [NothingBetterReachable] here means the shelf is already complete and
/// already at the show's own standard, which is the answer this button will
/// give most often on this server and is the correct one.
///
/// ONE want, at series grain, on the air when the air can hold it. Not one want
/// per gap: four tuners cannot serve nineteen simultaneous promises, and a
/// screen that suddenly grows nineteen rows in "What I'm Watching For" is a
/// screen a viewer will never undo.
WantOffer offerCompleteShow({
  required String seriesTitle,
  required String seriesId,
  required List<LibraryGap> gaps,
  required Set<WantRoute> routes,
  int? tmdbId,
  Iterable<OutstandingWant> outstanding = const <OutstandingWant>[],
}) {
  if (gaps.isEmpty) {
    return const NothingBetterReachable(PictureGrade.unknown);
  }
  if (routes.isEmpty) {
    return const CannotTell('no route configured in this household');
  }

  final target = WantTarget(
    grain: WantGrain.series,
    title: seriesTitle,
    seriesId: seriesId,
    tmdbId: tmdbId,
    tmdbMediaType: 'tv',
  );
  for (final promise in outstanding) {
    if (promise.covers(target)) return AlreadyPromised(promise.id);
  }

  // An absence anywhere makes the whole series a fillGaps want: the rule skips
  // what is held and takes what is not, which is exactly "complete the show".
  // A series with NO absences and only poor copies is a betterCopy want, and
  // then the floor has to come from the worst copy that is being replaced --
  // the lowest floor that still beats it, so the rule is not made so strict it
  // matches nothing.
  final hasAbsence = gaps.any((g) => g.kind == GapKind.nothingHeld);
  final LibraryGap seriesGap;
  if (hasAbsence) {
    seriesGap = LibraryGap(target: target, kind: GapKind.nothingHeld);
  } else {
    final worst = gaps.reduce((a, b) =>
        (a.heldGrade.rungIndex ?? 99) <= (b.heldGrade.rungIndex ?? 99) ? a : b);
    seriesGap = LibraryGap(
      target: target,
      kind: GapKind.heldButBeatable,
      heldGrade: worst.heldGrade,
      heldWidth: worst.heldWidth,
      heldHeight: worst.heldHeight,
    );
  }

  for (final route in const [WantRoute.theAir, WantRoute.theInternet]) {
    if (!routes.contains(route)) continue;
    if (seriesGap.kind == GapKind.heldButBeatable &&
        !_ceilingOf(route).isBetterThan(seriesGap.heldGrade)) {
      continue;
    }
    final want = Want.forGap(seriesGap, route);
    if (want != null) return OfferWant(want);
  }
  return NothingBetterReachable(seriesGap.heldGrade);
}

/// What to do when one episode is on the shelf twice.
///
/// A fulfilled want is the usual way this happens: a request delivers an
/// episode the aerial had already recorded, or the aerial records one a
/// request had already delivered, and the house holds two. Nothing on the
/// server removes the worse one across folders (Jellyfin merges two files
/// into one item only when they sit in the same folder under the same name,
/// and the server's own duplicate guard only handles its own " - 1" timer
/// collisions), so the app tidies up on landing.
///
/// Only [RemoveCopy] removes anything. [LeaveBothCopies] is the planner's
/// CannotTell: an unmeasured copy, a tie, three copies, no episode identity.
/// Refusing is always the safe answer here, because a wrong refusal costs disk
/// and a wrong removal costs a recording nobody in these households can get
/// back.
sealed class DuplicateVerdict {
  const DuplicateVerdict();
}

/// One copy is strictly worse on the one ladder. Remove [loser], keep [winner].
class RemoveCopy extends DuplicateVerdict {
  const RemoveCopy({required this.loser, required this.winner});
  final HeldCopy loser;
  final HeldCopy winner;
}

/// The landed copy is the only real copy of this episode. Nothing to do.
class OnlyOneCopy extends DuplicateVerdict {
  const OnlyOneCopy();
}

/// Two or more copies and no honest way to pick. [reason] is for the log,
/// never for a screen.
class LeaveBothCopies extends DuplicateVerdict {
  const LeaveBothCopies(this.reason);
  final String reason;
}

/// Decide whether [landed] or its twin on [shelf] should go.
///
/// [shelf] is every episode the server lists for the series, as fetched; it
/// may include [landed] itself and it may include placeholders, and both are
/// ignored. A twin is a real copy with the same series, season and episode
/// numbers. The comparison is [PictureGradeOrder.isBetterThan], asked in both
/// directions and nothing else: there is exactly one ranking of pictures in
/// this app and this function does not add a second one.
DuplicateVerdict settleDuplicate({
  required HeldCopy landed,
  required Iterable<HeldCopy> shelf,
}) {
  if (landed.isPlaceholder) {
    // A placeholder is not a copy arriving, it is the absence of one.
    return const OnlyOneCopy();
  }
  final seriesId = landed.seriesId;
  final season = landed.seasonNumber;
  final episode = landed.episodeNumber;
  if (landed.itemId.isEmpty ||
      seriesId == null ||
      seriesId.isEmpty ||
      season == null ||
      episode == null) {
    return const LeaveBothCopies('landed copy has no episode identity');
  }

  final twins = shelf
      .where((c) =>
          !c.isPlaceholder &&
          c.itemId.isNotEmpty &&
          c.itemId != landed.itemId &&
          c.seriesId == seriesId &&
          c.seasonNumber == season &&
          c.episodeNumber == episode)
      .toList(growable: false);
  if (twins.isEmpty) return const OnlyOneCopy();
  if (twins.length > 1) {
    // Two is a fulfilled want. Three is something else, and guessing which
    // two of three to remove is not this function's business.
    return LeaveBothCopies('${twins.length + 1} copies held; not a pair');
  }

  final twin = twins.single;
  if (landed.grade == PictureGrade.unknown ||
      twin.grade == PictureGrade.unknown) {
    return const LeaveBothCopies('a copy was never measured');
  }
  if (landed.grade.isBetterThan(twin.grade)) {
    return RemoveCopy(loser: twin, winner: landed);
  }
  if (twin.grade.isBetterThan(landed.grade)) {
    return RemoveCopy(loser: landed, winner: twin);
  }
  return const LeaveBothCopies('both copies are the same grade');
}
