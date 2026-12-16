/// What actually happens when an advert break starts, once the two settings
/// have been laid over each other.
///
/// There are two controls and the second can override the first, so the
/// combined outcome is not obvious from either one on its own. It is worked
/// out here, once, and both the settings screen and the player read the same
/// answer. That is the same discipline [effectiveMediaSegmentActions]
/// enforces for the skip preference, and for the same reason: when two call
/// sites each did their own reading of one preference, they disagreed, and
/// advert skipping switched itself off on every Apple TV in the household
/// (item 1.1, 2026-09-18).
library;

import '../../preference/preference_constants.dart';

/// The one thing that happens at a break.
enum CalmBreakPlan {
  /// Calm plays no part. Whatever the adverts row says happens: nothing, an
  /// offer to skip, or an automatic skip. This is the shipped behaviour and
  /// the fallback for everything that cannot work.
  leaveToSkipping,

  /// Calm plays instead of the break, and a skip control is still offered.
  calmWithSkipOffer,

  /// Calm plays instead of the break and no skip control is offered. This is
  /// the state that overrides the adverts row.
  calmNoSkip,
}

extension CalmBreakPlanQueries on CalmBreakPlan {
  /// True when the break is filled with Calm rather than left alone.
  bool get playsCalm => this != CalmBreakPlan.leaveToSkipping;

  /// True when a skip control is offered on top of the Calm.
  bool get offersSkip => this == CalmBreakPlan.calmWithSkipOffer;
}

/// Works out what a break does, from the two settings and whether there is
/// any Calm to play.
///
/// [advertsAction] is the adverts row of the Skipping section, read the way
/// playback reads it, which is [effectiveMediaSegmentActions] and never the
/// bare parse.
///
/// [calmAvailable] is whether there is at least one clip to play. When there
/// is not, the answer is always [CalmBreakPlan.leaveToSkipping], whatever the
/// setting says. A setting that promises Calm when there is none would make
/// the break silently do nothing, which is worse than the adverts.
///
/// THE OVERRIDE, AND WHY IT IS SHAPED THIS WAY.
///
///   the owner, 2026-09-15: "replace adverts with Calm!? (automatically (all
///   detected advertisements use calm programming instead of their original
///   programming, but offer button to skip anyways), yes (overrides skip
///   adverts, everything is calm) and no"
///
/// `yes` overrides the adverts row outright: that is what the owner asked for, in
/// those words, and it is [CalmAdvertReplacement.always] here.
///
/// `automatically` does not override, and there is exactly one case where
/// that shows: the adverts row set to Skip automatically. The distinction is
/// physical rather than arbitrary. Skip automatically removes the break, so
/// there is no break left to replace, and the viewer who asked for it gets
/// what they asked for. Off does NOT remove the break; the break is still
/// three minutes of adverts, so Calm replaces it, and the skip control the
/// label promises is offered, because a control must do what its own words
/// say it does.
CalmBreakPlan resolveCalmBreakPlan({
  required CalmAdvertReplacement replacement,
  required MediaSegmentAction advertsAction,
  required bool calmAvailable,
}) {
  if (!calmAvailable) return CalmBreakPlan.leaveToSkipping;
  return switch (replacement) {
    CalmAdvertReplacement.off => CalmBreakPlan.leaveToSkipping,
    CalmAdvertReplacement.always => CalmBreakPlan.calmNoSkip,
    CalmAdvertReplacement.withSkipOffer =>
      advertsAction == MediaSegmentAction.skip
          ? CalmBreakPlan.leaveToSkipping
          : CalmBreakPlan.calmWithSkipOffer,
  };
}
