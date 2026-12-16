import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../emergency_alerts/emergency_alert_outside_service.dart';
import '../../ui/screens/home/home_view_model.dart';
import '../../util/platform_detection.dart';
import 'background_refresh_service.dart';
import 'app_badge_combiner.dart';
import 'topshelf_service.dart';

/// Installs the background refresh answerer on Apple TV, wired to the real
/// home rows, Top Shelf and icon number (emergency alerts only). No-op everywhere else.
abstract final class AppBackgroundRefresh {
  static BackgroundRefreshService? instance;

  static void install() {
    if (!PlatformDetection.isAppleTV || instance != null) return;
    final service = BackgroundRefreshService(
      // The emergency alerts' tiles and their part of the icon's number
      // are brought up to date beside the home rows
      // (emergency_alert_outside_service.dart).
      refreshShelf: refreshTopShelfFromServer,
      // The icon's number is emergency alerts only (the owner 2026-11-19): the
      // alerts are asked for, which also rewrites their Top Shelf tiles.
      refreshBadge: () async {
        await EmergencyAlertOutside.instance.refreshNow();
        return AppBadgeCombiner.shared.total;
      },
    );
    instance = service;
    service.attach();
  }
}

/// Reloads the home rows from the household's own server, exactly as the
/// home screen's own refresh does (`home_refresh_helper.dart`), waits a
/// bounded time for the merged row and the followed teams' games, then writes
/// the shelf straight away rather than after its two second debounce.
///
/// Not signed in, or home never built in this process: false, and the shelf
/// keeps what it has (its entries still expire on their own dates).
Future<bool> refreshTopShelfFromServer() async {
  if (!GetIt.instance.isRegistered<MediaServerClient>() ||
      GetIt.instance<MediaServerClient>().accessToken == null) {
    return false;
  }
  if (!GetIt.instance.isRegistered<HomeViewModel>()) return false;
  final home = GetIt.instance<HomeViewModel>();
  await home.load(forceRefresh: true);
  // [load] returns before the merged Continue Watching row and the followed
  // teams' games are in; the shelf is written with them, or without whatever
  // did not arrive in time (the budget is the system's, not ours).
  await home.settleForTopShelf();
  return TopShelfService().writeNow();
}
