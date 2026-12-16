import 'dart:async';

import 'package:app_links/app_links.dart';

import '../../util/platform_detection.dart';

/// Routes OS-registered `moonfin://` deep links into the app. tvOS, Tizen and
/// web are gated off, they have no app_links backend.
class DeepLinkService {
  StreamSubscription<Uri>? _subscription;

  static bool get _enabled =>
      !PlatformDetection.isWeb &&
      !PlatformDetection.isTizen &&
      !PlatformDetection.isAppleTV;

  /// Starts listening for `moonfin://` links, including the one the app was
  /// launched with. [onRoute] receives an in-app route path.
  ///
  /// [onTunnelLink] receives `moonfin://tunnel?...` pairing links (the TV's
  /// QR code opens one through the Camera app).
  void startListener(
    void Function(String route) onRoute, {
    void Function(Uri link)? onTunnelLink,
  }) {
    if (!_enabled) return;
    _subscription?.cancel();
    // uriLinkStream replays the launch link before live ones, so this is both
    // the cold-start and the warm path.
    _subscription = AppLinks().uriLinkStream.listen(
      (uri) {
        if (uri.scheme == 'moonfin' && uri.host == 'tunnel') {
          onTunnelLink?.call(uri);
          return;
        }
        final route = routeForDeepLink(uri);
        if (route != null) onRoute(route);
      },
      onError: (_) {},
    );
  }

  void dispose() {
    _subscription?.cancel();
    _subscription = null;
  }

  /// Resolves a `moonfin://` deep link into an in-app route path, or null if
  /// the link isn't recognized.
  ///
  /// Recognized forms:
  ///  - `moonfin://item?id=<itemId>[&serverId=<serverId>][&userId=<userId>]`
  ///  - `moonfin://play?id=<itemId>[&serverId=<serverId>][&userId=<userId>]`
  ///    (starts playback)
  ///  - `moonfin://alert?id=<lineage>` (an emergency alert's details)
  ///
  /// `userId` optionally pins a stored user for cold starts, skipping the
  /// profile picker. It is only honored for users already signed in on this
  /// device, and never bypasses a PIN or an always-authenticate setting.
  /// The shape every id a link may carry must have (security review
  /// 2026-11-17, L5): server item ids, server and user ids are letters,
  /// digits and dashes. Anything else (`../guide`, a query, a slash) is not
  /// an id, and the link is ignored rather than resolved into another route.
  static final _idShape = RegExp(r'^[A-Za-z0-9-]{1,64}$');

  static bool isValidLinkId(String? id) => id != null && _idShape.hasMatch(id);

  /// A server as the app names it in a link: its id, or (what
  /// `AggregatedItem.serverId` holds for most items, `client.baseUrl`) its
  /// address, `http(s)://host[:port][/path]`.
  ///
  /// Found 2026-12-06 on the A12 Apple TV (the owner: "Top row fix didn't
  /// work"): every tile on its shelf carried
  /// `serverId=http%3A%2F%2F192.168.1.23%3A8096`, and the id rule above
  /// (security review 2026-11-17, L5) refused the whole link, so a tile
  /// only brought the app forward on Home. An address is let through only
  /// in that plain shape: no user, no query, no fragment, nothing that could
  /// end the value early in a route, and it only ever selects a client the
  /// app already holds (`ItemDetailScreen`, `getClientIfExists`, else the
  /// active one).
  static final _serverAddressShape = RegExp(
    r'^https?://[A-Za-z0-9.\-\[\]:]+(/[A-Za-z0-9._~\-/]*)?$',
  );

  static bool isValidServerRef(String? ref) {
    if (ref == null || ref.isEmpty || ref.length > 256) return false;
    if (isValidLinkId(ref)) return true;
    if (!_serverAddressShape.hasMatch(ref)) return false;
    final uri = Uri.tryParse(ref);
    return uri != null &&
        uri.host.isNotEmpty &&
        uri.userInfo.isEmpty &&
        !uri.hasQuery &&
        !uri.hasFragment;
  }

  static String? routeForDeepLink(Uri uri) {
    if (uri.scheme != 'moonfin') return null;
    final id = uri.queryParameters['id'];
    if (!isValidLinkId(id)) return null;
    // An emergency alert's details, by lineage (the Top Shelf's tiles; the
    // same shape anywhere else): never an item or a stream.
    if (uri.host == 'alert') return '/alert/$id';
    final serverId = uri.queryParameters['serverId'];
    final userId = uri.queryParameters['userId'];
    if (serverId != null && serverId.isNotEmpty && !isValidServerRef(serverId)) {
      return null;
    }
    if (userId != null && userId.isNotEmpty && !isValidLinkId(userId)) {
      return null;
    }
    final params = <String, String>{
      if (serverId != null && serverId.isNotEmpty) 'serverId': serverId,
      if (userId != null && userId.isNotEmpty) 'userId': userId,
      if (uri.host == 'play') 'autoPlay': 'true',
    };
    final query = params.entries
        .map((e) => '${e.key}=${Uri.encodeQueryComponent(e.value)}')
        .join('&');
    return query.isEmpty ? '/item/$id' : '/item/$id?$query';
  }
}
