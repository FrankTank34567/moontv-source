/// Which way a download reaches the server (DOWNLOADS-2026-10-10 section 3).
///
/// The in-app tunnel puts the home server at http://127.0.0.1:<port>, a
/// listener inside Moon TV's own process. A background URLSession transfer
/// runs in the system's download daemon, which can only reach that listener
/// while Moon TV is running, so over the tunnel a download stays in process
/// and continues only while the app is open. At home the tunnel itself sends
/// every connection over the LAN; a download then goes to the paired TV
/// server's LAN address directly and keeps running in the background.
library;

enum DownloadRoute {
  /// The server's own address, on the system's background engine.
  background,

  /// The tunnel is at home: the paired server's LAN address, background engine.
  backgroundViaLan,

  /// The tunnel away from home: in process, only while the app is open.
  foregroundOnly,
}

class DownloadRouteDecision {
  const DownloadRouteDecision(this.route, this.baseUrl);

  final DownloadRoute route;

  /// The base to build the download's URL on.
  final String baseUrl;

  bool get leavesTheApp => route != DownloadRoute.foregroundOnly;
}

/// Whether [baseUrl] is this device's own loopback, i.e. the in-app tunnel.
bool isLoopbackServer(String baseUrl) =>
    isLoopbackHost(Uri.tryParse(baseUrl)?.host ?? '');

bool isLoopbackHost(String host) {
  final h = host.toLowerCase();
  return h == '127.0.0.1' || h == 'localhost' || h == '::1' || h == '[::1]';
}

/// [tunnelMode] is the tunnel's own report (`lan`, `tunnel`, `unknown`) and
/// [tunnelLan] the paired server's LAN `host:port`, both null when there is
/// no tunnel or it cannot be asked.
DownloadRouteDecision decideDownloadRoute({
  required String baseUrl,
  String? tunnelMode,
  String? tunnelLan,
}) {
  if (!isLoopbackServer(baseUrl)) {
    return DownloadRouteDecision(DownloadRoute.background, baseUrl);
  }
  final lan = tunnelLan?.trim() ?? '';
  if (tunnelMode == 'lan' && lan.isNotEmpty) {
    final base = lan.contains('://') ? lan : 'http://$lan';
    return DownloadRouteDecision(
      DownloadRoute.backgroundViaLan,
      base.endsWith('/') ? base.substring(0, base.length - 1) : base,
    );
  }
  return DownloadRouteDecision(DownloadRoute.foregroundOnly, baseUrl);
}

/// [url] built on [fromBase], moved onto [toBase] (same path and query).
String rebaseUrl(
  String url, {
  required String fromBase,
  required String toBase,
}) {
  if (fromBase == toBase || !url.startsWith(fromBase)) return url;
  return '$toBase${url.substring(fromBase.length)}';
}

/// Whether a background task routed to the TV server's LAN address must be
/// held now that the tunnel reports [tunnelMode]. The system's download
/// daemon would otherwise keep retrying the private address, headers and
/// all, on whatever network the phone has moved to (audit 2026-10-11, D-2).
/// [taskRoute] is the [DownloadRoute] name the task was tagged with.
bool lanRoutedTaskMustHold({
  required String? taskRoute,
  required String? tunnelMode,
}) {
  if (taskRoute != DownloadRoute.backgroundViaLan.name) return false;
  return tunnelMode != 'lan';
}
