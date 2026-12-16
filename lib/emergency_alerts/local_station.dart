/// "Watch local station" on a full-screen alert: an antenna channel, which
/// carries the local broadcasters' own emergency coverage.
///
/// The app knows a channel is off the antenna by its number having a dot
/// (`N.1`), the same test the guide's "Over the air" filter uses
/// (`LiveTvGuideViewModel.isOverTheAir`). The one picked is the antenna
/// channel this television watched most recently, else the lowest-numbered
/// one. With no antenna channel at all, the button is not drawn.
///
/// The house's own channels have a dotted number too (Channel Watch 1.1, NOAA
/// Weather Radio 1.2, Sky Watch 1.3, Space Watch 1.4) and are never the local
/// station: they are left out by the server's tags (`moontv:house`, through
/// [LiveTvGuideViewModel.isOverTheAir], and the drawn channels' own tags,
/// [ShipWatchVariant.drawnTags]), and, for a server that does not tag, by
/// name ([houseChannelNames], and the radio's own name as the home sends it).
/// "Listen to weather radio" finds the radio's channel in the same lineup
/// ([pickWeatherRadio]).
library;

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../data/viewmodels/live_tv_guide_view_model.dart';
import '../playback/live_tv_recent_channels.dart';
import 'emergency_alert.dart';

/// The house's own channels, by the names the home gives them: never a
/// local station, whatever their number.
///
/// the owner, 2026-12-12: Ship Watch is now "Channel Watch" and Plane Watch "Sky
/// Watch". The server renames its Jellyfin channels separately, so both the
/// old and the new names stay here: a newer app on a server not yet renamed,
/// and an older app on a renamed one, each still keep them out. The drawn
/// channels' tags decide first ([pickLocalStation]); the names are the
/// fallback for a server that does not tag.
const Set<String> houseChannelNames = <String>{
  'Channel Watch',
  'Ship Watch',
  'Sky Watch',
  'Plane Watch',
  'Space Watch',
  'NOAA Weather Radio',
};

/// Picks the channel from a lineup (pure, for tests). [notThese] are more
/// names to leave out (the weather radio's, as the home names it).
String? pickLocalStation(List<GuideChannel> lineup, List<String> recentIds,
    {Set<String> notThese = const <String>{}}) {
  bool house(GuideChannel c) =>
      ShipWatchVariant.drawnRoute(id: c.id, tags: c.tags) != null ||
      houseChannelNames.contains(c.name.trim()) ||
      notThese.contains(c.name.trim());
  final antenna = <GuideChannel>[
    for (final c in lineup)
      if (LiveTvGuideViewModel.isOverTheAir(c) &&
          !c.isHidden &&
          !c.isCalmChannel &&
          !house(c))
        c,
  ];
  if (antenna.isEmpty) return null;
  final ids = {for (final c in antenna) c.id};
  for (final id in recentIds) {
    if (ids.contains(id)) return id;
  }
  double num(GuideChannel c) =>
      double.tryParse((c.number ?? '').trim()) ?? double.infinity;
  antenna.sort((a, b) => num(a).compareTo(num(b)));
  return antenna.first.id;
}

/// The weather radio's channel in a lineup (pure, for tests): the one whose
/// number AND name are the ones the home sent, and that is not hidden. Null
/// when the home offers none or the guide does not have it (yet).
String? pickWeatherRadio(List<GuideChannel> lineup, AlertRadioListen? radio) {
  if (radio == null || !radio.available) return null;
  for (final c in lineup) {
    if ((c.number ?? '').trim() == radio.channelNumber &&
        c.name.trim() == radio.channelName &&
        !c.isHidden) {
      return c.id;
    }
  }
  return null;
}

String? _cachedFor;
List<GuideChannel>? _cachedLineup;

/// The signed-in server's local station, or null. The lineup is read once
/// per server and profile, then kept (it is large and rarely changes); the
/// pick is made fresh each time, so the latest antenna channel watched wins.
Future<String?> findLocalStation({Set<String> notThese = const <String>{}}) async {
  final lineup = await _lineup();
  if (lineup == null) return null;
  return pickLocalStation(lineup, LiveTvRecentChannels.ids, notThese: notThese);
}

DateTime? _radioReread;

/// The weather radio's channel on the signed-in server, or null. It is in
/// the same kept lineup, whatever its tags; a lineup read before the channel
/// first appeared is read again, at most once in ten minutes (a guide that
/// never has it costs one read, not one an alert).
Future<String?> findWeatherRadio(AlertRadioListen? radio) async {
  if (radio == null || !radio.available) return null;
  var lineup = await _lineup();
  if (lineup == null) return null;
  var id = pickWeatherRadio(lineup, radio);
  final last = _radioReread;
  if (id == null &&
      (last == null || DateTime.now().difference(last) > const Duration(minutes: 10))) {
    _radioReread = DateTime.now();
    _cachedFor = null;
    lineup = await _lineup();
    if (lineup == null) return null;
    id = pickWeatherRadio(lineup, radio);
  }
  return id;
}

/// The kept lineup, for tests.
@visibleForTesting
List<GuideChannel>? get debugKeptLineup => _cachedLineup;

Future<List<GuideChannel>?> _lineup() async {
  final getIt = GetIt.instance;
  if (!getIt.isRegistered<MediaServerClient>()) return null;
  final client = getIt<MediaServerClient>();
  final key = '${client.baseUrl}|${client.userId ?? ''}';
  var lineup = _cachedFor == key ? _cachedLineup : null;
  if (lineup == null) {
    try {
      // The light list (id, name, number, tags: all either pick reads) where
      // the server has it, as HiddenChannels reads it; the full list else.
      final api = client.liveTvApi;
      final response = await (api is ChannelTagsApi
              ? (api as ChannelTagsApi).getChannelTags(userId: client.userId)
              : api.getChannels(
                  fields: 'Tags',
                  enableTotalRecordCount: false,
                  userId: client.userId,
                ))
          .timeout(const Duration(seconds: 12));
      final items = (response['Items'] as List?) ?? const <Object?>[];
      // The whole lineup, not only the antenna's: the weather radio is one
      // of the house's channels (tagged `moontv:house`, so not over the air)
      // and was dropped here before [pickWeatherRadio] could see it.
      // [pickLocalStation] keeps to the antenna's channels by itself. Only
      // what the picks read is kept, never the server's whole item: it is
      // held for the life of the app, on the older Apple TV too.
      GuideChannel kept(GuideChannel c) => GuideChannel(
            id: c.id,
            name: c.name,
            number: c.number,
            tags: c.tags,
            rawData: const <String, dynamic>{},
          );
      lineup = <GuideChannel>[
        for (final raw in items.whereType<Map>())
          kept(GuideChannel.fromRawItem(raw.cast<String, dynamic>())),
      ];
      _cachedFor = key;
      _cachedLineup = lineup;
    } catch (_) {
      return null;
    }
  }
  return lineup;
}
