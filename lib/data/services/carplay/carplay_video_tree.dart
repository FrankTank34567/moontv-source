/// The CarPlay (and HomeView) Live, Recordings and Library tabs, worked out
/// from what the server already answered: pure, so the order, the pins and
/// the sections are pinned in a unit test (test/data/services/carplay/).
///
/// The fetching is `CarPlayVideoBrowse`; this file only decides what is
/// shown, in what order, under which heading.
library;

import '../../../ui/screens/livetv/channel_display_name.dart';
import '../../models/aggregated_item.dart';
import '../../viewmodels/live_tv_guide_view_model.dart'
    show GuideChannel, LiveTvGuideViewModel, currentProgramOnAt;
import '../cast/airplay_now_playing.dart';
import 'carplay_node.dart';

/// The words the tabs show, from the app's own localisations (injected so
/// the tree stays pure).
class CarPlayWords {
  const CarPlayWords({
    required this.live,
    required this.onNow,
    required this.antenna,
    required this.internet,
    required this.continueWatching,
    required this.recentlyRecorded,
    required this.recentlyAdded,
  });

  /// The mark over a live channel's picture ("LIVE").
  final String live;
  final String onNow;
  final String antenna;
  final String internet;
  final String continueWatching;
  final String recentlyRecorded;
  final String recentlyAdded;
}

/// The picture for an item or channel (an authorised image URL), or null.
typedef CarPlayArtFor = String? Function(String itemId, String? tag);

/// How many channels the "On now" card row holds at most. CarPlay shows
/// fewer when the screen is narrow (CPMaximumNumberOfGridImages).
const int kCarPlayLiveCardCount = 8;

/// How many rows a recordings or library section lists. Some cars limit a
/// list to 12 items (Guide p.19); the native side also cuts at
/// `CPListTemplate.maximumItemCount`.
const int kCarPlaySectionCap = 20;

String _liveId(String channelId) => 'live|$channelId';
String _videoId(String itemId) => 'video|$itemId';
String _seriesId(String seriesId) => 'series|$seriesId';

/// The Live tab: what is on now, CALM! TV pinned at the top.
///
/// * Hidden channels are never listed (the household took them out).
/// * [withheld] drops a channel whose picture this profile may not see now
///   (its age limit); CALM! is never withheld.
/// * The "On now" card row is CALM! first, then the favourite channels, each
///   with the [CarPlayWords.live] mark on its picture. Everything else is
///   listed below in two sections, antenna channels then internet ones, in
///   channel number order.
List<CarPlayNode> carPlayLiveNodes(
  List<Map<String, dynamic>> rawChannels, {
  required DateTime now,
  required CarPlayWords words,
  required CarPlayArtFor artFor,
  bool Function(GuideChannel channel)? withheld,
  int cardCount = kCarPlayLiveCardCount,
}) {
  final channels = <GuideChannel>[
    for (final raw in rawChannels)
      if (raw['Id'] != null) GuideChannel.fromRawItem(raw),
  ].where((c) => c.id.isNotEmpty && !c.isHidden).where((c) {
    if (c.isCalmChannel) return true;
    return !(withheld?.call(c) ?? false);
  }).toList()
    ..sort(compareChannelNumbers);

  final calm = channels.where((c) => c.isCalmChannel).toList();
  final favourites =
      channels.where((c) => !c.isCalmChannel && c.isFavorite).toList();
  final cards = [...calm, ...favourites].take(cardCount).toList();
  final carded = {for (final c in cards) c.id};
  final rest = channels.where((c) => !carded.contains(c.id)).toList();

  CarPlayNode node(GuideChannel c, {required String section, bool card = false}) {
    final programme = currentProgramOnAt(c.rawData['CurrentProgram'], now);
    final programmeName = programme?['Name']?.toString().trim() ?? '';
    final label = displayChannelLabel(name: c.name, number: c.number);
    return CarPlayNode(
      id: _liveId(c.id),
      // A card names the channel and shows what is on under it; a row leads
      // with the channel label too, so the list reads like the guide.
      title: card ? displayChannelName(c.name) : label,
      subtitle: programmeName.isEmpty ? null : programmeName,
      artUri: c.imageTag == null ? null : artFor(c.id, c.imageTag),
      kind: CarPlayNodeKind.live,
      section: section,
      card: card,
      overlay: words.live,
    );
  }

  return [
    for (final c in cards) node(c, section: words.onNow, card: true),
    for (final c in rest)
      if (LiveTvGuideViewModel.isOverTheAir(c)) node(c, section: words.antenna),
    for (final c in rest)
      if (!LiveTvGuideViewModel.isOverTheAir(c)) node(c, section: words.internet),
  ];
}

/// Channel number order: "2.1" before "13.1" before "100", numbers before
/// channels that have none, then by name.
int compareChannelNumbers(GuideChannel a, GuideChannel b) {
  List<int>? parts(String? n) {
    if (n == null || n.trim().isEmpty) return null;
    final out = <int>[];
    for (final p in n.trim().split(RegExp(r'[.\-]'))) {
      final v = int.tryParse(p);
      if (v == null) return null;
      out.add(v);
    }
    return out;
  }

  final pa = parts(a.number);
  final pb = parts(b.number);
  if (pa != null && pb != null) {
    for (var i = 0; i < pa.length && i < pb.length; i++) {
      final c = pa[i].compareTo(pb[i]);
      if (c != 0) return c;
    }
    final c = pa.length.compareTo(pb.length);
    if (c != 0) return c;
  } else if (pa != null) {
    return -1;
  } else if (pb != null) {
    return 1;
  }
  return a.name.toLowerCase().compareTo(b.name.toLowerCase());
}

/// One film, episode or recording, opening its details header.
CarPlayNode carPlayVideoNode(
  AggregatedItem item, {
  required CarPlayArtFor artFor,
  String? section,
}) {
  final showing = airPlayNowPlayingFor(item);
  final position = item.isPlayed ? null : item.playbackPosition;
  return CarPlayNode(
    id: _videoId(item.id),
    title: showing.title,
    subtitle: showing.subtitle.isEmpty ? null : showing.subtitle,
    artUri: showing.hasImage ? artFor(showing.imageItemId!, showing.imageTag) : null,
    kind: CarPlayNodeKind.video,
    section: section,
    position: position == null || position <= Duration.zero ? null : position,
    duration: item.runtime,
    body: showing.description.isEmpty ? null : showing.description,
  );
}

/// A series, opening its episodes.
CarPlayNode carPlaySeriesNode(
  AggregatedItem item, {
  required CarPlayArtFor artFor,
  String? section,
}) =>
    CarPlayNode(
      id: _seriesId(item.id),
      title: item.name,
      subtitle: item.productionYear?.toString(),
      artUri: item.primaryImageTag == null
          ? null
          : artFor(item.id, item.primaryImageTag),
      kind: CarPlayNodeKind.folder,
      section: section,
    );

bool _isInProgressRecording(AggregatedItem item) =>
    item.rawData['Status']?.toString() == 'InProgress';

bool _hasPlace(AggregatedItem item) =>
    !item.isPlayed && (item.playbackPosition ?? Duration.zero) > Duration.zero;

DateTime? _lastPlayed(AggregatedItem item) {
  final raw = (item.rawData['UserData'] as Map?)?['LastPlayedDate'];
  return raw is String ? DateTime.tryParse(raw) : null;
}

/// The Recordings tab: recordings left part way (most recently watched
/// first), then the newest recordings. A recording still being made is not
/// listed: its file is growing, and the phone's own player is the place for
/// it. [recordings] are the DVR's own, newest first (RowDataSource
/// .loadRecordings).
List<CarPlayNode> carPlayRecordingNodes(
  List<AggregatedItem> recordings, {
  required CarPlayWords words,
  required CarPlayArtFor artFor,
  int cap = kCarPlaySectionCap,
}) {
  final finished =
      recordings.where((r) => !_isInProgressRecording(r)).toList();
  final resume = finished.where(_hasPlace).toList()
    ..sort((a, b) {
      final la = _lastPlayed(a);
      final lb = _lastPlayed(b);
      if (la != null && lb != null) return lb.compareTo(la);
      if (la != null) return -1;
      if (lb != null) return 1;
      return 0;
    });
  final resumeIds = {for (final r in resume) r.id};
  final recent = finished.where((r) => !resumeIds.contains(r.id)).toList();
  return [
    for (final r in resume.take(cap))
      carPlayVideoNode(r, artFor: artFor, section: words.continueWatching),
    for (final r in recent.take(cap))
      carPlayVideoNode(r, artFor: artFor, section: words.recentlyRecorded),
  ];
}

/// The Library tab: films and episodes left part way (not the recordings,
/// which have their own tab), then what was added most recently. A series
/// opens its episodes.
List<CarPlayNode> carPlayLibraryNodes({
  required List<AggregatedItem> resume,
  required List<AggregatedItem> latest,
  required Set<String> recordingIds,
  required CarPlayWords words,
  required CarPlayArtFor artFor,
  int cap = kCarPlaySectionCap,
}) {
  bool video(AggregatedItem i) =>
      i.type == 'Movie' || i.type == 'Episode' || i.type == 'Video';
  final continuing = resume
      .where((i) => video(i) && !recordingIds.contains(i.id))
      .take(cap)
      .toList();
  final seen = {for (final i in continuing) i.id};
  final added = latest
      .where((i) => !seen.contains(i.id))
      .where((i) => video(i) || i.type == 'Series')
      .take(cap)
      .toList();
  return [
    for (final i in continuing)
      carPlayVideoNode(i, artFor: artFor, section: words.continueWatching),
    for (final i in added)
      i.type == 'Series'
          ? carPlaySeriesNode(i, artFor: artFor, section: words.recentlyAdded)
          : carPlayVideoNode(i, artFor: artFor, section: words.recentlyAdded),
  ];
}

/// A series' episodes in season and episode order, each under its season.
List<CarPlayNode> carPlayEpisodeNodes(
  List<AggregatedItem> episodes, {
  required CarPlayArtFor artFor,
}) {
  final sorted = episodes.where((e) => e.type == 'Episode').toList()
    ..sort((a, b) {
      final s = (a.parentIndexNumber ?? 0).compareTo(b.parentIndexNumber ?? 0);
      if (s != 0) return s;
      return (a.indexNumber ?? 0).compareTo(b.indexNumber ?? 0);
    });
  return [
    for (final e in sorted)
      carPlayVideoNode(
        e,
        artFor: artFor,
        section: e.rawData['SeasonName']?.toString(),
      ),
  ];
}

/// Search answers: films, series and episodes, as the Library lists them.
List<CarPlayNode> carPlaySearchNodes(
  List<AggregatedItem> matches, {
  required CarPlayArtFor artFor,
}) =>
    [
      for (final i in matches)
        if (i.type == 'Series')
          carPlaySeriesNode(i, artFor: artFor)
        else if (i.type == 'Movie' || i.type == 'Episode' || i.type == 'Video')
          carPlayVideoNode(i, artFor: artFor),
    ];
