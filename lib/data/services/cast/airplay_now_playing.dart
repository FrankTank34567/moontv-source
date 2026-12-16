import '../../models/aggregated_item.dart';
import '../../viewmodels/live_tv_guide_view_model.dart' show currentProgramOnAt;

/// What the phone's player shows while the picture plays on the Apple TV
/// (the owner 2026-11-07: "it didn't fill out the player with info for the playing
/// show on the iPhone. It just says Moon TV with no picture"): the title,
/// the line under it, a few words about it, and the picture, as the player
/// screen itself names them. Apple's player draws these from the item's
/// external metadata (AVPlayerItem.externalMetadata: title, subtitle,
/// description, artwork) and the Lock Screen and Control Center from Now
/// Playing; the native side sets both from this.
///
/// Pure: an item in, words and a picture choice out, so each kind is
/// testable as it stands.
class AirPlayNowPlaying {
  const AirPlayNowPlaying({
    required this.title,
    this.subtitle = '',
    this.description = '',
    this.imageItemId,
    this.imageTag,
  });

  /// The big line: the series for an episode, the film's name, the
  /// programme on a live channel.
  final String title;

  /// The line under it: `S1:E3 - Episode name` for an episode, the year
  /// for a film, the channel for a live programme.
  final String subtitle;

  /// The item's own overview, when it has one.
  final String description;

  /// The item whose Primary image is the picture (the episode's own still,
  /// else its series' poster; a channel's logo), with its tag.
  final String? imageItemId;
  final String? imageTag;

  bool get hasImage => imageItemId != null && imageItemId!.isNotEmpty;
}

/// The player screen's own rule for an episode line.
String? episodeNumberLine(AggregatedItem item) => item.indexNumber != null
    ? 'S${item.parentIndexNumber ?? '?'}:E${item.indexNumber}'
    : null;

AirPlayNowPlaying airPlayNowPlayingFor(AggregatedItem item) {
  final name = item.name.trim();
  final overview = item.overview?.trim() ?? '';
  switch (item.type) {
    case 'TvChannel':
      // The programme on now is the title, the channel the line under it,
      // and the channel's logo the picture (a programme's own still is not
      // in the channel's data). Only while it is still on: a channel read a
      // while ago names the channel, never a programme that has ended.
      final current =
          currentProgramOnAt(item.rawData['CurrentProgram'], DateTime.now());
      final programme = current?['Name']?.toString().trim() ?? '';
      final about = current?['Overview']?.toString().trim() ?? '';
      return AirPlayNowPlaying(
        title: programme.isNotEmpty ? programme : name,
        subtitle: programme.isNotEmpty ? name : '',
        description: about.isNotEmpty ? about : overview,
        imageItemId: item.primaryImageTag != null ? item.id : null,
        imageTag: item.primaryImageTag,
      );
    case 'Episode':
      final series = item.seriesName?.trim() ?? '';
      final line = [
        ?episodeNumberLine(item),
        name,
      ].where((s) => s.isNotEmpty).join(' - ');
      final ownStill = item.primaryImageTag;
      final seriesPoster = item.seriesPrimaryImageTag;
      return AirPlayNowPlaying(
        title: series.isNotEmpty ? series : name,
        subtitle: series.isNotEmpty ? line : (episodeNumberLine(item) ?? ''),
        description: overview,
        imageItemId: ownStill != null
            ? item.id
            : (seriesPoster != null ? item.seriesId : null),
        imageTag: ownStill ?? seriesPoster,
      );
    default:
      // A film, a recording, a video: its own name, the year or the channel
      // it was recorded from under it, its own picture.
      final year = item.productionYear;
      final channel = item.rawData['ChannelName']?.toString().trim() ?? '';
      final series = item.seriesName?.trim() ?? '';
      final line = series.isNotEmpty && series != name
          ? series
          : channel.isNotEmpty
              ? channel
              : (year != null ? '$year' : '');
      return AirPlayNowPlaying(
        title: name,
        subtitle: line,
        description: overview,
        imageItemId: item.primaryImageTag != null ? item.id : null,
        imageTag: item.primaryImageTag,
      );
  }
}
