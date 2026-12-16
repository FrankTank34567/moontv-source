import 'package:playback_core/playback_core.dart';

/// The size an AirPlay receiver is served through the phone's relay away
/// from home (round 19). The receiver fetches through the tunnel, which the
/// phone's own Automatic quality (round 12) already treats as "away": the
/// same away ladder, at the rung the measured link fits with the policy's
/// start share, or the away start rung with nothing measured; a manual
/// choice is that rung of the away ladder. Never above the away ladder's
/// top, never no cap: the receiver cannot step down by itself, so the cap
/// is what keeps it playing.
///
/// Pure, so the table is testable as it stands.
QualityCap receiverCapAway({
  required VideoQuality choice,
  int? measuredBps,
}) {
  final manual = rungIndexOf(choice);
  if (manual != null) {
    return QualityCap.of(awayQualityLadder[manual], away: true);
  }
  var rung = rungIndexOf(AdaptiveQualityPolicy.awayStart)!;
  if (measuredBps != null && measuredBps > 0) {
    final budget = measuredBps * AdaptiveQualityPolicy.startShare;
    var fit = 0;
    for (var i = 0; i < awayQualityLadder.length; i++) {
      if (awayQualityLadder[i].bitrateBps <= budget) fit = i;
    }
    rung = fit;
  }
  return QualityCap.of(awayQualityLadder[rung], away: true);
}

/// True when [cap] is a size worth warning about (the two lowest rungs:
/// 480p and under).
bool isSmallReceiverCap(QualityCap cap) =>
    cap.bitrateBps <= awayQualityLadder[rungIndexOf(VideoQuality.low)!].bitrateBps;
