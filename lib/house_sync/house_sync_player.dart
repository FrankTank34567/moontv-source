/// What house sync needs from the player on this screen (the server scripts
/// the design notes sections 3 to 6). The TV's live host,
/// the TV's film and recording host, and the phone and iPad players each give
/// one; [HouseSync] uses the one registered last.
library;

import 'house_sync_calm.dart';
import 'house_sync_models.dart';

/// A place on an axis and the moment (this screen's monotonic ms) it was
/// true. On [HouseAxis.edge] [posMs] is how far behind the live edge.
class HousePlace {
  const HousePlace({
    required this.posMs,
    required this.atLocalMs,
    this.exact = true,
    this.slackMs = 0,
  });

  final int posMs;
  final int atLocalMs;

  /// How far this place can be off through no move of the player. On
  /// [HouseAxis.edge] the place is measured from the channel's live edge,
  /// and an internet channel whose source delivers in bursts leaves that
  /// edge standing for seconds and then moves it all at once: the place
  /// reads as drifting ahead and then jumping back by a whole delivery
  /// while the picture plays evenly. The controller neither corrects nor
  /// reads a viewer's seek inside this much. Zero: the place is as good as
  /// the clock (a file's own position, a smooth channel).
  final int slackMs;

  /// False when the player only estimates it (the channel's own stream
  /// measured against the buffer).
  final bool exact;
}

abstract class HouseSyncPlayer {
  /// What is on screen, with the axis and buffer file it is on; null while
  /// nothing is (opening, closed).
  HouseContent? get content;

  /// Where the player is on [axis], or null when it cannot say now.
  HousePlace? placeOn(HouseAxis axis);

  bool get playing;

  /// Opening, landing a reopen, scanning, the failure card: nothing is
  /// judged and nothing corrected.
  bool get busy;

  /// A CALM! clip is up instead of the programme.
  bool get inCalm;

  /// The item's length, for "the next episode" (null on live TV).
  int? get durationMs;

  /// Its sound survives a rate change (phones, iPads; never the Apple TV
  /// engine).
  bool get smoothRate;

  /// A box under 4 GB (the A12): corrected later and less often.
  bool get slowBox;

  /// It can put a CALM! clip over live TV (the TV's live host). Else a live
  /// break mutes it.
  bool get canCalmOverLive;

  Future<void> setPlaying(bool playing);

  /// Goes to [posMs] on [axis] (on [HouseAxis.edge], that far behind live;
  /// on [HouseAxis.buffer], into the buffer file [bufferId]). May reopen a
  /// file; [busy] while it lands.
  Future<void> moveTo(HouseAxis axis, int posMs, {String? bufferId});

  /// Pauses for [ms], then plays: the frame stands still.
  Future<void> hold(int ms);

  /// Plays at [rate] for [forMs], then at 1.0.
  Future<void> nudgeRate(double rate, int forMs);

  Future<void> setMuted(bool muted);

  /// Puts on this screen's own CALM! clip for the group's break.
  Future<void> calmEnter(HouseCalmStep step);

  /// Ends this screen's break: the programme back at [returnMs] on the
  /// group's axis, or at live.
  Future<void> calmExit(int? returnMs, {required bool live});

  /// This screen follows another's decisions: its own CALM! over live and its
  /// own keep-behind stand down. False when leading or not in a sync.
  void setFollowing(bool following);
}
