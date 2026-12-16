/// The server's "a recording needs this channel" question, asked on a
/// CarPlay or HomeView screen as an Alert template (Guide p.15: Alert is
/// allowed for audio and video apps).
///
/// The same question the phone and the Apple TV ask (TunerRequests, the owner
/// 2026-10-05: "Match TiVo"): only the screen still on the channel the
/// server saw it watching asks, never about the channel being recorded
/// (watching it shares the recording), and no answer means the recording
/// gets the channel when the time is up. Pure words and decisions here; the
/// countdown and the answer are CarPlayService's.
library;

import '../../../l10n/app_localizations.dart';
import '../../../playback/tuner_requests.dart';
import '../../../ui/screens/livetv/channel_display_name.dart';

/// Whether this CarPlay picture is the one [req] asks about.
bool carPlayShouldAskTunerQuestion(TunerRequest req, String? watchingNumber) {
  if (watchingNumber == null || watchingNumber.isEmpty) return false;
  if (watchingNumber != req.watchingNumber) return false;
  return req.channelNumber != watchingNumber;
}

/// The Alert template's lines, longest first (CPAlertTemplate shows the
/// longest that fits). [named] false for a profile with an age limit: the
/// programme is not named.
List<String> carPlayTunerQuestionVariants(
  AppLocalizations l10n,
  TunerRequest req, {
  required bool named,
}) {
  final channel =
      displayChannelLabel(name: req.channelName, number: req.channelNumber);
  if (!named) {
    return [l10n.carPlayTunerAskUnnamedLong, l10n.carPlayTunerAskUnnamedShort];
  }
  return [
    l10n.carPlayTunerAskLong(req.programme, channel),
    l10n.carPlayTunerAskShort(req.programme),
  ];
}

/// The card once the channel has been given to the recording.
List<String> carPlayTunerYieldedVariants(
  AppLocalizations l10n,
  TunerRequest req, {
  required bool named,
}) =>
    named
        ? [
            l10n.carPlayTunerYieldedLong(req.programme),
            l10n.carPlayTunerYieldedShort(req.programme),
          ]
        : [l10n.carPlayTunerYieldedUnnamed];
