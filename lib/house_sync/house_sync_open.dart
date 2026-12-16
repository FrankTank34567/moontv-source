/// The app's side of house sync: opening the group's thing on a joining
/// screen, and the quiet notes (the server scripts
/// the design notes section 7).
///
/// Opened the way a Jellyfin remote Play opens it, so every gate a viewer
/// meets in the guide is met here too:
///  * a channel on the TV: the guide's tune route (`Destinations.liveTvChannel`
///    by `navigateWhenReady`), whose live host runs the profile's age limit,
///    the aerial's tuners and the data budget on its first tune; house sync
///    then puts it on the group's line (into the buffer, at the place);
///  * a channel on a phone or iPad: the buffer item at the place when the
///    group plays one (its session keeps the buffer alive), else the channel;
///  * a film, episode or recording: `PlaybackManager.playItems` at the place,
///    on the player route (as `SessionRepository._playRemoteItems`).
///
/// A profile that may not see the item cannot read it (Jellyfin answers 404),
/// so nothing opens and the screen leaves when its join grace runs out.
library;

import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../auth/repositories/session_repository.dart';
import '../data/models/aggregated_item.dart';
import '../ui/navigation/app_router.dart';
import '../ui/navigation/deep_link_navigator.dart';
import '../ui/navigation/destinations.dart';
import '../ui/navigation/route_stack.dart';
import '../ui/widgets/floating_notification.dart';
import '../util/mtv_probe.dart';
import '../util/platform_detection.dart';
import 'house_sync.dart';
import 'house_sync_controller.dart';
import 'house_sync_models.dart';
import 'house_sync_words.dart';

/// Wires [HouseSync.instance] into the app (from app start).
void startHouseSync() {
  final sync = HouseSync.instance;
  sync.opener = houseOpen;
  sync.noteSink = houseNote;
  sync.start();
}

Future<void> houseOpen(HouseGroup g, int posMs) async {
  final c = g.content;
  final getIt = GetIt.instance;
  if (!getIt.isRegistered<MediaServerClient>()) return;
  final client = getIt<MediaServerClient>();
  if (c.live && PlatformDetection.isTV) {
    final ch = c.channelId;
    if (ch == null) return;
    mtvProbe('MTV-HOUSE open channel $ch');
    navigateWhenReady(Destinations.liveTvChannel(ch));
    return;
  }
  final id = c.live ? (c.bufferId ?? c.channelId) : c.itemId;
  if (id == null) return;
  Map<String, dynamic> raw;
  try {
    raw = await client.itemsApi.getItem(id);
  } catch (e) {
    mtvProbe('MTV-HOUSE open: item unreadable (${e.runtimeType})');
    return;
  }
  final serverId = getIt.isRegistered<SessionRepository>()
      ? getIt<SessionRepository>().activeServerId
      : null;
  if (serverId == null || !getIt.isRegistered<PlaybackManager>()) return;
  final item = AggregatedItem(id: id, serverId: serverId, rawData: raw);
  final manager = getIt<PlaybackManager>();
  final isChannel = Destinations.isLiveTvChannelType(raw['Type'] as String?);
  mtvProbe('MTV-HOUSE open item $id at ${posMs}ms');
  if (!mediaPlayerRouteHeld(appRouter.routerDelegate.currentConfiguration)) {
    appRouter.push(Destinations.videoPlayer);
  }
  await manager.playItems(
    [item],
    startPosition: isChannel ? Duration.zero : Duration(milliseconds: posMs),
  );
}

/// A quiet note over whatever is on screen.
void houseNote(HouseNote n) {
  final (title, body) = HouseSyncWords.note(n);
  final context = appRouter.routerDelegate.navigatorKey.currentContext;
  if (context == null || !context.mounted) return;
  if (WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed) return;
  FloatingNotification.show(
    context,
    title,
    body,
    null,
    hold: const Duration(seconds: 5),
  );
}
