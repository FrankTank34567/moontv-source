import '../data/services/app_tunnel_service.dart';
import 'airplay_hand_off_decision.dart';

/// Where the phone reaches the server right now, read off the app's tunnel
/// (`AppTunnelService.lastPath`). Pure mapping in [serverReachFromMode];
/// this is the one place the service is asked.
ServerReach serverReachNow() {
  if (!AppTunnelService.enabled) return ServerReach.unknown;
  return serverReachFromMode(AppTunnelService.instance.lastPath?.mode);
}

/// `lan` is home, `tunnel` is away, anything else is not known.
ServerReach serverReachFromMode(String? mode) => switch (mode) {
      'lan' => ServerReach.home,
      'tunnel' => ServerReach.tunnel,
      _ => ServerReach.unknown,
    };
