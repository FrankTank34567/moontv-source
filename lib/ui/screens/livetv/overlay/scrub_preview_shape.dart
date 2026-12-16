import 'package:flutter/foundation.dart';

import '../../../../data/models/trickplay_preview_layout.dart';
import '../../../../preference/user_preferences.dart';

/// The three trickplay settings, resolved once by the host and handed to the
/// overlay.
///
/// **Why this exists.** Until 2026-09-14 `trickPlayPreviewScalePercent`,
/// `trickPlayVerticalPositionPercent` and `trickPlayFollowScrubPosition` were
/// read only by `video_player_screen.dart`. The router sends Apple TV to
/// `AppleTvPlayerHostScreen` instead, so on the platform this project actually
/// ships all three did nothing, while the settings screen animated a live
/// preview as they were dragged. A control that demonstrates an effect it will
/// not produce is worse than one that is simply missing.
///
/// **Why it reuses `TrickplayPreviewLayout` rather than doing its own sums.**
/// The same setting has to mean the same thing on both players, or a household
/// that sets "40%" on one screen and sees something else on another has learnt
/// nothing. That class is pure and platform-independent and is already what the
/// settings preview draws itself with, so using it here makes three
/// implementations agree instead of two disagreeing.
///
/// The overlay does not reach for preferences itself, by the convention already
/// stated on `LivePlaybackOverlay.liveTvShowRecordControl`: the host reads, the
/// overlay draws.
@immutable
class ScrubPreviewShape {
  const ScrubPreviewShape({
    required this.scalePercent,
    required this.verticalPositionPercent,
    required this.followScrub,
  });

  /// What the overlay uses when no host supplied one. Matches the shipped
  /// defaults of the three preferences, so behaviour is unchanged for anyone
  /// who has never opened the setting.
  static const ScrubPreviewShape defaults = ScrubPreviewShape(
    scalePercent: 30,
    verticalPositionPercent: 0,
    followScrub: true,
  );

  factory ScrubPreviewShape.fromPreferences(UserPreferences prefs) =>
      ScrubPreviewShape(
        scalePercent: prefs.get(UserPreferences.trickPlayPreviewScalePercent),
        verticalPositionPercent: prefs.get(
          UserPreferences.trickPlayVerticalPositionPercent,
        ),
        followScrub: prefs.get(UserPreferences.trickPlayFollowScrubPosition),
      );

  final int scalePercent;
  final int verticalPositionPercent;
  final bool followScrub;

  /// Width and height for the still, from the same helper the other player
  /// uses. [aspect] is height over width, matching `TrickplayPreviewLayout`.
  TrickplayTileSize sizeFor({
    required double trackWidth,
    required double aspect,
    required double maxHeightBudget,
  }) => TrickplayPreviewLayout.resolveTileSize(
    trackWidth: trackWidth,
    scalePercent: scalePercent,
    aspect: aspect,
    maxHeightBudget: maxHeightBudget,
  );

  /// How far the still lifts above its resting place, 0 at the bottom of the
  /// travel and the full budget at the top.
  double verticalTravelFor({
    required double trackWidth,
    required double maxHeightBudget,
    required double tileHeight,
  }) => TrickplayPreviewLayout.resolveVerticalTravel(
    verticalPositionPercent,
    maxTravel: TrickplayPreviewLayout.resolveVerticalTravelMax(
      rawMaxTravel: maxHeightBudget - tileHeight,
      trackWidth: trackWidth,
    ),
  );

  /// Left edge on the track. With [followScrub] off the still parks centrally
  /// instead of riding the line, which is the point of the setting: a preview
  /// that chases the marker is hard to read for anyone whose eyes are not
  /// quick.
  double leftFor({
    required double positionMs,
    required double durationMs,
    required double trackWidth,
    required double tileWidth,
  }) => TrickplayPreviewLayout.resolveSingleLeft(
    positionMs: positionMs,
    durationMs: durationMs,
    trackWidth: trackWidth,
    tileWidth: tileWidth,
    followScrub: followScrub,
  );

  @override
  bool operator ==(Object other) =>
      other is ScrubPreviewShape &&
      other.scalePercent == scalePercent &&
      other.verticalPositionPercent == verticalPositionPercent &&
      other.followScrub == followScrub;

  @override
  int get hashCode =>
      Object.hash(scalePercent, verticalPositionPercent, followScrub);
}
