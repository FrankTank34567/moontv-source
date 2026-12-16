import '../../data/services/channel_source_tags.dart';
import '../../data/viewmodels/live_tv_guide_view_model.dart';
import 'playback_failure_controller.dart';

/// What a live channel's failure card may blame (the owner, 2026-10-24: the words
/// for each source must be honest about it).
///
/// The antenna is what [LiveTvGuideViewModel.isOverTheAir] says (the server's
/// `moontv:aerial` / `moontv:house` tags, else what the last lineup said of
/// the channel, else a dotted number); a channel the server tags
/// `moontv:local` or `moontv:house` is made in the house (CALM! TV, NOAA
/// Weather Radio, Ship Watch), whose card says the channel is not coming
/// through and everything else is working, never the antenna and never the
/// internet; anything else comes from the internet.
PlaybackSourceKind failureSourceForChannel(GuideChannel channel) {
  if (LiveTvGuideViewModel.isOverTheAir(channel)) {
    return PlaybackSourceKind.aerial;
  }
  if (channel.isLocalSource ||
      channel.isHouseTagged ||
      ChannelSourceTags.overTheAir(channel.id) == false) {
    return PlaybackSourceKind.local;
  }
  return PlaybackSourceKind.internet;
}

/// What a recording's failure card may blame: one still being made off the
/// antenna can be the tuner losing the signal at the edge; a finished one, or
/// one off the internet or the house, is a file on the server.
///
/// Off the antenna is the same question as for a channel
/// ([LiveTvGuideViewModel.isOverTheAir]): [channel] when the host has the
/// tagged channel (a joined recording), else the recording's [channelId]
/// (what the last lineup read said of it) and [channelNumber] (the dot, only
/// as the last resort). Before 2026-11-30 this read the dot alone, so a
/// recording still being made off the house's 1.1 Ship Watch or 1.2 NOAA
/// Weather Radio said "Check the antenna." [endsAt] is the booked end (UTC);
/// [endedAt] when the host found it had stopped, or null.
PlaybackSourceKind failureSourceForRecording({
  GuideChannel? channel,
  String? channelId,
  String? channelNumber,
  required DateTime endsAt,
  DateTime? endedAt,
  DateTime? now,
}) {
  final clock = (now ?? DateTime.now()).toUtc();
  final stillRecording = endedAt == null && clock.isBefore(endsAt.toUtc());
  final offTheAntenna = LiveTvGuideViewModel.isOverTheAir(
    channel ??
        GuideChannel(
          id: channelId ?? '',
          name: '',
          number: channelNumber,
          rawData: const <String, dynamic>{},
        ),
  );
  return stillRecording && offTheAntenna
      ? PlaybackSourceKind.aerialRecording
      : PlaybackSourceKind.recording;
}
