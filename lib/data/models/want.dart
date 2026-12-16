import 'library_gap.dart';
import 'picture_grade.dart';
import 'recording_rule_options.dart';

/// Where a want is sent.
///
/// the owner's framing, and the order is the design: *"find them on the air or if not
/// out if not high quality enough, through seeer"*. The air first, always,
/// because the air costs nothing and arrives on its own; asking is the fallback.
///
/// These names are for the code. The viewer is never told which one ran -- the
/// sentence they see says only what will happen to their own recordings.
enum WantRoute {
  /// A standing Watch For rule sweeping the guide.
  theAir,

  /// A request, which arrives in the library later, if ever.
  theInternet,
}

/// A promise the household has been made.
///
/// Every [Want] that is created MUST produce a visible row in "What I'm
/// Watching For" (`UnifiedSearchApi.rules()` merges standing rules and
/// requests into that one list). That is the landing place, it already exists,
/// and it is the reason a want is allowed to exist at all: a control that
/// promises something with no visible landing place is worse than no control.
///
/// [Want.forGap] is the ONLY constructor, and it returns null rather than
/// building a want that could not land. There is no path to an unkeepable
/// promise.
class Want {
  const Want._({
    required this.target,
    required this.route,
    required this.intent,
    required this.pictureFloorLines,
    required this.widenedFrom,
  });

  final WantTarget target;
  final WantRoute route;

  /// The shared primitive. [RuleIntent.fillGaps] skips what is held;
  /// [RuleIntent.betterCopy] must not, because replacing the held copy is the
  /// entire point. See recording_rule_options.dart:739.
  final RuleIntent intent;

  /// What to write into the rule's `QualityFloorHeight` so the RECORDER refuses
  /// anything no better than what is on the shelf. Non-null for every
  /// [RuleIntent.betterCopy] want on [WantRoute.theAir]; null means the floor
  /// is not being set, which is only ever correct for a fillGaps want.
  ///
  /// This is the load-bearing safety property of the whole feature. A
  /// betterCopy rule with no floor is a rule that will record a worse copy over
  /// the top of a good one, and nobody in these households would report it --
  /// they would just stop watching that show.
  final int? pictureFloorLines;

  /// The grain the viewer actually pointed at, when it is coarser than what
  /// they pointed at. Null when nothing was widened.
  ///
  /// The screen must say so. Pointing at one episode and being given a rule for
  /// the whole series is fine; being given it silently is not.
  final WantGrain? widenedFrom;

  /// The coarsest grain a route can actually hold, which is a property of the
  /// route and not a preference.
  ///
  ///  * The air holds one standing rule per TITLE. There is no per-episode
  ///    standing rule, so an episode want widens to its series.
  ///  * A request is written per SEASON (`createRequest(seasons: [...])`), so
  ///    an episode want widens to its season. A film stays a film.
  static WantGrain routeCanHold(WantRoute route, WantGrain wanted) =>
      switch (route) {
        WantRoute.theAir => switch (wanted) {
            WantGrain.film => WantGrain.film,
            _ => WantGrain.series,
          },
        WantRoute.theInternet => switch (wanted) {
            WantGrain.episode => WantGrain.season,
            _ => wanted,
          },
      };

  /// Build the promise, or refuse.
  ///
  /// Returns null when the promise could not be kept, and a null here is a
  /// button that is NOT DRAWN rather than a button that reports a failure. The
  /// three refusals:
  ///
  ///  * a betterCopy want with no honest floor to write (unknown grade, or a
  ///    copy already at the top of the ladder);
  ///  * an internet want for something with no TMDb identity, because a request
  ///    needs a number;
  ///  * an air want for something with no title to match on.
  static Want? forGap(LibraryGap gap, WantRoute route) {
    final intent = switch (gap.kind) {
      GapKind.nothingHeld => RuleIntent.fillGaps,
      GapKind.heldButBeatable => RuleIntent.betterCopy,
    };

    int? floor;
    if (intent == RuleIntent.betterCopy) {
      floor = qualityFloorToBeat(
        held: gap.heldGrade,
        heldWidth: gap.heldWidth,
        heldHeight: gap.heldHeight,
      );
      // No floor, no rule. Deliberately not "fall back to the usual floor":
      // the usual floor is 480 on this server (measured 2026-09-13 on every
      // Watch For rule) and a 480 floor under a held 1080 copy is the exact
      // shape of the bug this whole file exists to prevent.
      if (floor == null) return null;
    }

    if (route == WantRoute.theInternet && !gap.target.hasInternetIdentity) {
      return null;
    }
    if (route == WantRoute.theAir && gap.target.title.trim().isEmpty) {
      return null;
    }

    final held = routeCanHold(route, gap.target.grain);
    return Want._(
      target: held == gap.target.grain
          ? gap.target
          : gap.target.atGrain(held),
      route: route,
      intent: intent,
      // The floor is a rule setting and only the air has rules. A request
      // carries no picture floor at all, which is a real limitation and the
      // reason the air is tried first rather than merely preferred.
      pictureFloorLines: route == WantRoute.theAir ? floor : null,
      widenedFrom: held == gap.target.grain ? null : gap.target.grain,
    );
  }

  /// A betterCopy want on the air that somehow has no floor is unkeepable.
  /// Asserted at the point of writing as well as here, because this is the one
  /// invariant whose failure is silent and permanent.
  bool get isKeepable =>
      route != WantRoute.theAir ||
      intent != RuleIntent.betterCopy ||
      pictureFloorLines != null;
}

/// A promise that is already outstanding, projected down from whatever the
/// server called it.
///
/// Both routes land in the same list, so both come back the same way. The
/// planner needs only enough to recognise its own work and refuse to duplicate
/// it -- a second rule for a show already being watched for is a second thing
/// competing for the same four tuners.
class OutstandingWant {
  const OutstandingWant({
    required this.id,
    required this.title,
    this.route,
    this.tmdbId,
    this.seasonNumber,
  });

  final String id;
  final String title;
  final WantRoute? route;
  final int? tmdbId;
  final int? seasonNumber;

  /// Matches on TMDb identity when both sides have one, and falls back to a
  /// case-folded, trimmed title otherwise.
  ///
  /// The title fallback is not good and is known not to be good: a standing
  /// rule carries a match pattern, not a title, and two shows can share a name.
  /// It errs towards SAYING ALREADY PROMISED, which suppresses a button. That
  /// is the safe direction: a suppressed button is a viewer who does not get an
  /// upgrade, a false negative is a duplicate rule nobody can see the effect of.
  bool covers(WantTarget target) {
    if (tmdbId != null && target.tmdbId != null) {
      if (tmdbId != target.tmdbId) return false;
      if (seasonNumber != null && target.seasonNumber != null) {
        return seasonNumber == target.seasonNumber;
      }
      return true;
    }
    final a = title.trim().toLowerCase();
    final b = target.title.trim().toLowerCase();
    return a.isNotEmpty && a == b;
  }
}

/// The answer to "should this button be on this card at all".
///
/// Four states rather than a bool, because three of them are different reasons
/// for the same screen and the screen has to be able to tell them apart. Only
/// [OfferWant] draws a button. [AlreadyPromised] may draw a line of text and
/// nothing pressable. [NothingBetterReachable] and [CannotTell] draw NOTHING --
/// not a greyed control, not a control that explains itself when pressed.
sealed class WantOffer {
  const WantOffer();
}

/// Draw the button. Pressing it creates exactly this want.
class OfferWant extends WantOffer {
  const OfferWant(this.want);
  final Want want;
}

/// Already being watched for. The row exists in "What I'm Watching For".
class AlreadyPromised extends WantOffer {
  const AlreadyPromised(this.existingId);
  final String existingId;
}

/// The common case in a library curated on quality: what is held is already as
/// good as anything either route could bring, so there is nothing to offer.
class NothingBetterReachable extends WantOffer {
  const NothingBetterReachable(this.held);
  final PictureGrade held;
}

/// Could not determine it. An unmeasured copy, no TMDb identity, no route
/// configured. [reason] is for the log and never for a screen.
class CannotTell extends WantOffer {
  const CannotTell(this.reason);
  final String reason;
}
