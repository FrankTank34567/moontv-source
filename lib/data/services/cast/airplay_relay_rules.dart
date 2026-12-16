/// The rules of the AirPlay relay (round 19, the owner 2026-11-07: "shouldn't it
/// find a way to pass through the iPhone to the Apple TV when using
/// AirPlay? The use case here is away from home at another place with an
/// AirPlay capable display").
///
/// AWAY FROM HOME the server is reached through the app's own tunnel, which
/// lives inside this phone, so no address the Apple TV could fetch from
/// exists on the server's side. The phone itself is the one address both
/// can reach: a small relay on the phone's Wi-Fi address serves this one
/// item's stream to the receiver and fetches every piece through the tunnel.
///
/// The rules here are pure (strings in, strings out) so each is testable as
/// it stands: which interface the relay may bind, which paths it may serve,
/// how a playlist is rewritten so every fetch comes back through it, and
/// what the receiver is never shown (the server's token).
library;

/// One network interface of the phone, as dart:io's NetworkInterface lists
/// it: its name and one IPv4 address.
class RelayInterfaceCandidate {
  const RelayInterfaceCandidate(this.name, this.address);

  final String name;
  final String address;
}

/// True for an address the relay must never bind for a receiver: loopback,
/// "every interface", link-local (169.254/16, no route from an Apple TV on a
/// real network) and anything that is not a plain IPv4 address.
bool isUnbindableRelayAddress(String address) {
  final a = address.trim();
  if (a.isEmpty) return true;
  if (a == '0.0.0.0' || a == '::' || a == '::1' || a == 'localhost') {
    return true;
  }
  if (a.startsWith('127.') || a.startsWith('169.254.')) return true;
  final parts = a.split('.');
  if (parts.length != 4) return true;
  for (final p in parts) {
    final n = int.tryParse(p);
    if (n == null || n < 0 || n > 255) return true;
  }
  return false;
}

/// True for an interface that is not a Wi-Fi or wired LAN on an iPhone:
/// cellular (`pdp_ip*`), a VPN (`utun*`, `ipsec*`; a VPN's tunnel), the
/// peer-to-peer radio (`awdl*`, `llw*`; an AirPlay receiver reached that
/// way has no route to any address of ours), loopback and bridges.
bool isNonLanInterfaceName(String name) {
  final n = name.toLowerCase();
  return n.startsWith('pdp_ip') ||
      n.startsWith('utun') ||
      n.startsWith('ipsec') ||
      n.startsWith('awdl') ||
      n.startsWith('llw') ||
      n.startsWith('lo') ||
      n.startsWith('bridge') ||
      n.startsWith('ap');
}

/// The address the relay binds for the receiver, or null when the phone has
/// none a receiver could reach (Wi-Fi off, cellular only, or only a VPN).
///
/// [wifiInterfaceName] is what the system names as the Wi-Fi interface
/// (NWPathMonitor, Apple TN3179: "Some iOS apps assume that the Wi-Fi
/// interface name is always en0. This isn't a valid assumption."). With it,
/// that interface's first usable IPv4 address wins. Without it, `en0` and
/// then any other `en*` (a USB or Ethernet adapter on an iPad) are tried.
/// Never cellular, never a VPN, never peer-to-peer, never loopback, never
/// every interface.
String? chooseRelayAddress(
  List<RelayInterfaceCandidate> interfaces, {
  String? wifiInterfaceName,
}) {
  bool usable(RelayInterfaceCandidate c) =>
      !isNonLanInterfaceName(c.name) && !isUnbindableRelayAddress(c.address);

  final wifi = wifiInterfaceName?.trim().toLowerCase();
  if (wifi != null && wifi.isNotEmpty) {
    for (final c in interfaces) {
      if (c.name.toLowerCase() == wifi && usable(c)) return c.address;
    }
  }
  for (final c in interfaces) {
    if (c.name.toLowerCase() == 'en0' && usable(c)) return c.address;
  }
  for (final c in interfaces) {
    if (c.name.toLowerCase().startsWith('en') && usable(c)) return c.address;
  }
  return null;
}

/// Query parameters that carry the server's token. They never reach the
/// receiver: the relay strips them from every URL it hands out and puts the
/// token back on the upstream request.
const Set<String> serverTokenQueryKeys = {'api_key', 'apikey'};

/// [uri] without the server's token in its query.
Uri withoutServerToken(Uri uri) {
  if (uri.query.isEmpty) return uri;
  final kept = <String, List<String>>{};
  var removed = false;
  uri.queryParametersAll.forEach((k, v) {
    if (serverTokenQueryKeys.contains(k.toLowerCase())) {
      removed = true;
    } else {
      kept[k] = v;
    }
  });
  if (!removed) return uri;
  if (kept.isEmpty) {
    return Uri(
      scheme: uri.scheme,
      userInfo: uri.userInfo,
      host: uri.host,
      port: uri.hasPort ? uri.port : null,
      path: uri.path,
    );
  }
  return uri.replace(queryParameters: kept);
}

/// The one directory the relay serves: the stream's own (`/videos/<id>/`
/// for a server HLS stream, whose variants and segments all live under it).
/// Lower case, with a trailing slash.
String sessionPathPrefix(String streamPath) {
  var p = streamPath.toLowerCase();
  if (!p.startsWith('/')) p = '/$p';
  final cut = p.lastIndexOf('/');
  return p.substring(0, cut + 1);
}

/// Whether the relay may fetch [requestPath] for this session: under
/// [sessionPrefix] only, with no `..` anywhere (an open proxy is exactly
/// what this must not be).
bool relayPathAllowed({
  required String requestPath,
  required String sessionPrefix,
}) {
  if (requestPath.isEmpty || !requestPath.startsWith('/')) return false;
  final p = requestPath.toLowerCase();
  if (p.contains('..') || p.contains('//') || p.contains('\\')) return false;
  if (!p.startsWith(sessionPrefix)) return false;
  return p.length > sessionPrefix.length;
}

/// What a relayed request was for, for the probes.
enum RelayRequestKind { master, variant, segment, stream, other }

RelayRequestKind relayRequestKind(String path) {
  final p = path.toLowerCase();
  if (p.endsWith('/master.m3u8')) return RelayRequestKind.master;
  if (p.endsWith('.m3u8')) return RelayRequestKind.variant;
  if (p.endsWith('.ts') ||
      p.endsWith('.mp4') ||
      p.endsWith('.m4s') ||
      p.endsWith('.aac') ||
      p.endsWith('.vtt')) {
    return p.contains('/hls') ? RelayRequestKind.segment : RelayRequestKind.stream;
  }
  if (p.contains('/stream.') || p.endsWith('/stream')) {
    return RelayRequestKind.stream;
  }
  return RelayRequestKind.other;
}

bool isPlaylistPath(String path) => path.toLowerCase().endsWith('.m3u8');

/// The relay's address as the receiver sees it: `/r/<token>` on the bound
/// host and port, the token being the per-session secret in the path.
Uri relayPublicBase({
  required String host,
  required int port,
  required String token,
}) =>
    Uri(scheme: 'http', host: host, port: port, path: '/r/$token');

/// The URL the receiver is handed for [upstream], a server stream URL: the
/// relay's public base, then the stream's own path and query, the token
/// gone from the query.
Uri relayPublicUrl(Uri upstream, {required Uri publicBase}) {
  final clean = withoutServerToken(upstream);
  return publicBase.replace(
    path: '${publicBase.path}${clean.path}',
    query: clean.query.isEmpty ? null : clean.query,
  );
}

/// The relay path (`/r/<token>/videos/...`) taken apart: the token and the
/// upstream path, or null when the shape is wrong.
({String token, String path})? splitRelayPath(String path) {
  if (!path.startsWith('/r/')) return null;
  final rest = path.substring(3);
  final cut = rest.indexOf('/');
  if (cut <= 0) return null;
  final token = rest.substring(0, cut);
  final upstream = rest.substring(cut);
  if (token.isEmpty || upstream.length < 2) return null;
  return (token: token, path: upstream);
}

/// An HLS playlist as fetched from the server, rewritten so every URI in it
/// (a variant, a segment, a map or key in a `URI="..."` attribute) comes
/// back through the relay. Relative URIs are resolved against
/// [playlistUpstream]; URIs already absolute on the upstream host are taken
/// too; anything on another host is left as it was (the relay would refuse
/// it, and the receiver cannot reach it either). The server's token is
/// taken off every rewritten URI. Comments and tags without a URI are kept
/// as they are.
String rewritePlaylist(
  String text, {
  required Uri playlistUpstream,
  required Uri publicBase,
  required String sessionPrefix,
}) {
  String? rewrite(String raw) {
    final ref = raw.trim();
    if (ref.isEmpty) return null;
    final resolved = playlistUpstream.resolve(ref);
    final sameHost = resolved.host.toLowerCase() ==
            playlistUpstream.host.toLowerCase() &&
        resolved.port == playlistUpstream.port;
    if (!sameHost) return null;
    if (!relayPathAllowed(
      requestPath: resolved.path,
      sessionPrefix: sessionPrefix,
    )) {
      return null;
    }
    return relayPublicUrl(resolved, publicBase: publicBase).toString();
  }

  final uriAttr = RegExp(r'URI="([^"]*)"');
  final out = StringBuffer();
  final lines = text.split('\n');
  for (var i = 0; i < lines.length; i++) {
    var line = lines[i];
    final hadCr = line.endsWith('\r');
    if (hadCr) line = line.substring(0, line.length - 1);
    final trimmed = line.trim();
    String written;
    if (trimmed.isEmpty) {
      written = line;
    } else if (trimmed.startsWith('#')) {
      written = line.replaceAllMapped(uriAttr, (m) {
        final r = rewrite(m.group(1)!);
        return r == null ? m.group(0)! : 'URI="$r"';
      });
    } else {
      written = rewrite(trimmed) ?? line;
    }
    out.write(written);
    if (i < lines.length - 1) out.write(hadCr ? '\r\n' : '\n');
  }
  return out.toString();
}

/// Whether a request from [peer] may use the session whose receiver is
/// [first] (null until the first request with the right token arrives).
/// Security review 2026-11-17, L9: the token alone is not enough on a shared
/// network, where anyone who sees the URL could fetch the same programme.
bool relayPeerAllowed({required String? first, required String? peer}) {
  if (peer == null || peer.isEmpty) return false;
  return first == null || first == peer;
}
