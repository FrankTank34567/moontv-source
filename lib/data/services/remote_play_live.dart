/// The app's side of [RemotePlayHandler]: the item read from the signed-in
/// server, the tune opened by `navigateWhenReady` (the route Siri's "play
/// CALM" and the Top Shelf take), the hold read from the launch, the session
/// and the route stack, and the toast and notice drawn over whatever is on
/// screen (the root overlay, so they stay up across the route change).
library;

import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../auth/repositories/session_repository.dart';
import '../../ui/navigation/app_router.dart';
import '../../ui/navigation/deep_link_navigator.dart';
import '../../ui/navigation/destinations.dart';
import '../../ui/navigation/route_stack.dart';
import '../../ui/screensaver/screensaver_controller.dart';
import '../../ui/widgets/cold_start/cold_start_gate.dart';
import '../../ui/widgets/floating_notification.dart';
import '../../util/mtv_probe.dart';
import 'download_notification_service.dart';
import 'remote_play.dart';

RemotePlayHandler liveRemotePlayHandler(MediaServerClient? Function() client) =>
    RemotePlayHandler(
      fetchItem: (id) {
        final c = client();
        if (c == null) throw StateError('signed out');
        return c.itemsApi.getItem(id);
      },
      openRoute: (route) {
        _wakeFromScreensaver();
        navigateWhenReady(route);
      },
      untilFree: _untilHouseholdFree,
      toast: (text, hold) => _overScreen(text, '', hold),
      notice: _notice,
      log: mtvProbe,
    );

/// Why a remote tune must wait now, or null. Each is a moment a route opened
/// now would be undone or land past the person choosing:
///  * "Who's watching?" due, open, or switching ([RemotePlayHold]);
///  * the cold open still up, or the startup screen still restoring (its own
///    `go(home)` would sweep the channel away);
///  * a session not settled (a profile switch rebuilding it), or none.
String? _busyReason() {
  if (RemotePlayHold.held) return 'whos-watching';
  if (!ColdStartGate.instance.isReady) return 'cold-open';
  if (!GetIt.instance.isRegistered<SessionRepository>()) return 'no-session';
  final session = GetIt.instance<SessionRepository>();
  if (session.state != SessionState.ready) {
    return 'session-${session.state.name}';
  }
  if (session.activeUserId == null) return 'signed-out';
  String top;
  try {
    top = topRouteLocation(appRouter.routerDelegate.currentConfiguration);
  } catch (_) {
    return 'no-route';
  }
  if (top == Destinations.startup ||
      top == Destinations.setup ||
      Destinations.preSignInRoutes.contains(top)) {
    return 'route';
  }
  return null;
}

Future<bool> _untilHouseholdFree() async {
  final deadline = DateTime.now().add(kRemotePlayHoldLimit);
  String? said;
  while (true) {
    final why = _busyReason();
    if (why == null) {
      if (said != null) mtvProbe('MTV-REMOTE play released (was $said)');
      return true;
    }
    if (why != said) {
      mtvProbe('MTV-REMOTE play held: $why');
      said = why;
    }
    if (DateTime.now().isAfter(deadline)) return false;
    await Future<void>.delayed(const Duration(milliseconds: 250));
  }
}

void _wakeFromScreensaver() {
  if (!GetIt.instance.isRegistered<ScreensaverController>()) return;
  GetIt.instance<ScreensaverController>().dismissIfVisible();
}

void _overScreen(String title, String body, Duration hold) {
  final context = appRouter.routerDelegate.navigatorKey.currentContext;
  if (context == null || !context.mounted) return;
  FloatingNotification.show(
    context,
    title,
    body,
    null,
    hold: hold,
    bodyLines: 4,
  );
}

/// In front: over the screen, for the time asked. In the background (a phone
/// playing audio keeps its socket): the system notification it always was.
void _notice(String? header, String text, Duration hold) {
  final inFront =
      WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;
  if (inFront) {
    _wakeFromScreensaver();
    _overScreen(header ?? '', text, hold);
    return;
  }
  if (GetIt.instance.isRegistered<DownloadNotificationService>()) {
    unawaited(
      GetIt.instance<DownloadNotificationService>().showRemoteMessage(
        text: text,
        header: header,
      ),
    );
  }
}
