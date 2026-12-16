import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:server_core/server_core.dart' show additionalServerHeaders;

import '../../auth/models/server.dart';
import '../../auth/repositories/server_repository.dart';
import '../../util/household_build.dart';
import '../../util/platform_detection.dart';
import 'download_route.dart' show isLoopbackHost;

/// The iPhone/iPad app's built-in way home (the server scripts
/// the design notes).
///
/// The tunnel itself is native (ios/Runner/AppTunnelChannel.swift over the
/// Go library in native/app_tunnel): a userspace WireGuard peer with its own
/// network stack inside the app, never an iOS VPN, so the phone's own VPN
/// keeps its slot. Once paired, the home server's address in the app is
/// `http://127.0.0.1:<port>`; native code carries every connection made there
/// to the TV server over the home Wi-Fi when that answers as the paired
/// server, otherwise through the tunnel. Nothing else in the app changes:
/// Dio, images, websockets, the player and AVPlayer all just use the address.
///
/// Phase 1 is behind `--dart-define=MOONFIN_APP_TUNNEL=true` and runs on
/// iPhone and iPad only. The Apple TV never links the native side.
class AppTunnelService {
  AppTunnelService._();
  static final AppTunnelService instance = AppTunnelService._();

  static const bool flag = bool.fromEnvironment('MOONFIN_APP_TUNNEL');

  static bool get enabled =>
      _enabledForTesting ??
      (flag && PlatformDetection.isIOS && !PlatformDetection.isAppleTV);

  static bool? _enabledForTesting;

  /// Lets a test exercise the pairing path on a build without the flag.
  @visibleForTesting
  static set enabledForTesting(bool? value) => _enabledForTesting = value;

  static const _channel = MethodChannel('moontv/app_tunnel');

  /// How often the tunnel is asked whether its path decision has finished.
  static const Duration decisionPoll = Duration(milliseconds: 250);

  /// The longest a decision is waited for: the LAN probe, the home proof
  /// and a walk over every endpoint add up to well under this.
  static const Duration decisionTimeout = Duration(seconds: 20);

  final StreamController<AppTunnelPath> _pathChanges =
      StreamController<AppTunnelPath>.broadcast();

  /// The path the tunnel uses, each time it really changes: the home LAN to
  /// the tunnel or back, another endpoint, or connections cut. The native
  /// side reports every finished decision whose `pathGen` moved (on every
  /// NWPathMonitor update, including a move between two Wi-Fi networks that
  /// connectivity_plus never sees), and [awaitDecision] feeds it too. One
  /// event per generation, whoever noticed it first.
  Stream<AppTunnelPath> get pathChanges => _pathChanges.stream;

  int? _lastPathGen;
  bool _nativeHandlerInstalled = false;

  /// What the tunnel last reported, for a screen that wants the path now.
  AppTunnelPath? get lastPath => _lastPath;
  AppTunnelPath? _lastPath;

  /// Listens for the native side's `pathChanged` calls. Idempotent.
  void installNativeHandler() {
    if (_nativeHandlerInstalled) return;
    _nativeHandlerInstalled = true;
    _channel.setMethodCallHandler(_onNativeCall);
  }

  Future<dynamic> _onNativeCall(MethodCall call) async {
    if (call.method == 'pathChanged') {
      final args = call.arguments;
      if (args is Map) {
        notePath(Map<String, dynamic>.from(args));
      }
    }
    return null;
  }

  /// Records a status the tunnel reported and emits a path change when its
  /// generation moved. A status still deciding is noted but never emitted.
  @visibleForTesting
  void notePath(Map<String, dynamic> status) {
    final path = AppTunnelPath.fromStatus(status);
    if (path == null) return;
    _lastPath = path;
    if (path.deciding) return;
    if (_lastPathGen == path.pathGen) return;
    final first = _lastPathGen == null;
    _lastPathGen = path.pathGen;
    // The first status seen is the starting point, not a change.
    if (first) return;
    _pathChanges.add(path);
  }

  /// Waits for the tunnel's path decision to finish and returns its status.
  /// The decision runs on the native side when the network changes; a
  /// status read in its first second says `mode: lan` for a Wi-Fi that is
  /// already gone, so anything that acts on the mode (holding a download
  /// routed to the home LAN, re-probing the server) asks here first.
  /// Returns the last status read when [timeout] passes while still
  /// deciding, or an empty map without the tunnel.
  Future<Map<String, dynamic>> awaitDecision({Duration? timeout}) async {
    if (!enabled) return const {};
    final deadline = DateTime.now().add(timeout ?? decisionTimeout);
    Map<String, dynamic> last = const {};
    while (true) {
      try {
        last = await status();
      } catch (_) {
        return last;
      }
      if (last.isEmpty || last['deciding'] != true) {
        notePath(last);
        return last;
      }
      if (DateTime.now().isAfter(deadline)) return last;
      await Future<void>.delayed(decisionPoll);
    }
  }

  /// A network change seen from Dart (connectivity_plus, or the app coming
  /// back): the tunnel decides again and the decision is waited for.
  Future<Map<String, dynamic>> recheckAndSettle() async {
    if (!enabled) return const {};
    await recheck();
    return awaitDecision();
  }

  /// The header the loopback forwarder requires on the first request of
  /// every connection (native/app_tunnel/tunnel.go, audit 2026-10-11): a
  /// token the native side makes anew at each launch, so no other app on the
  /// phone can use the forwarder. Without it every request is answered 403.
  static const String tunnelTokenHeader = 'X-MoonTV-Tunnel';

  static String? _loopbackToken;
  static int? _loopbackPort;

  /// Headers every request to [uri] must carry: the tunnel token when [uri]
  /// is the tunnel's own loopback address, nothing otherwise. The token is
  /// never sent anywhere else, not even to the TV server's LAN address.
  static Map<String, String> headersFor(Uri uri) {
    final token = _loopbackToken;
    final port = _loopbackPort;
    if (token == null || token.isEmpty || port == null) return const {};
    if (!isLoopbackHost(uri.host) || uri.port != port) return const {};
    return {tunnelTokenHeader: token};
  }

  /// Points every server client (configureServerDio), the players' request
  /// headers and the download tasks at [headersFor]. Idempotent.
  static void installRequestHeaders() {
    additionalServerHeaders = headersFor;
  }

  static void _remember(AppTunnelInfo info) {
    final port = Uri.tryParse(info.address)?.port;
    if (info.token.isNotEmpty) _loopbackToken = info.token;
    if (port != null && port > 0) _loopbackPort = port;
  }

  @visibleForTesting
  static void debugSetLoopback({String? token, int? port}) {
    _loopbackToken = token;
    _loopbackPort = port;
  }

  /// Forgets the path generations seen, so a test starts from no baseline.
  @visibleForTesting
  void debugResetPathTracking() {
    _lastPathGen = null;
    _lastPath = null;
  }

  /// The `c` payload of a pairing link `moonfin://tunnel?v=1&c=...`, the
  /// form the TV's QR code and the server's pairing script both print.
  /// Accepts the link pasted with surrounding spaces. Null when [text] is not
  /// a pairing link.
  static String? payloadFromLink(String text) {
    final uri = Uri.tryParse(text.trim());
    if (uri == null || uri.scheme != 'moonfin' || uri.host != 'tunnel') {
      return null;
    }
    if (uri.queryParameters['v'] != '1') return null;
    final c = uri.queryParameters['c'];
    return (c == null || c.isEmpty) ? null : c;
  }

  /// Pairs this phone with its home server and starts the tunnel. Returns
  /// what the app may know (site, name, Jellyfin server Id and the loopback
  /// address); the keys stay in the Keychain on the native side.
  ///
  /// [confirmedReplace] is true only after the person has agreed, on screen,
  /// to replace an existing pairing; the native side refuses to overwrite one
  /// without it (audit 2026-10-11, N-4).
  Future<AppTunnelInfo> pair(
    String payload, {
    bool confirmedReplace = false,
  }) async {
    final raw = await _channel.invokeMapMethod<String, dynamic>('pair', {
      'payload': payload,
      'confirmedReplace': confirmedReplace,
    });
    if (raw == null) {
      throw PlatformException(code: 'no_reply', message: 'No pairing reply');
    }
    final info = AppTunnelInfo.fromMap(raw);
    _remember(info);
    return info;
  }

  /// Pairs from a pasted or scanned link, then adds the home server at its
  /// loopback address through the ordinary add-server path. The first
  /// request also opens the tunnel, so a slow first handshake gets a few
  /// tries. Null when the link is not a pairing link, the person declined,
  /// or the server never answered.
  ///
  /// Nothing is paired until [confirm] returns true. It is shown what the
  /// link says about itself ([AppTunnelPairingPreview]) and the pairing in
  /// place today, if any, so the sheet can name the site and server and
  /// say that the existing pairing would be replaced. A link opened from the
  /// Camera, another app or a pasted address used to pair silently; a link
  /// from anyone could then replace the home pairing (audit 2026-10-11, N-4).
  ///
  /// When the new pairing is for a different server than the current one,
  /// the server record at the loopback address is removed first, users and
  /// tokens with it: the address stays the same across pairings, and the
  /// ordinary add-server dedup would otherwise hand the stored tokens to the
  /// new target.
  Future<Server?> pairAndAdd(
    String link,
    ServerRepository repo, {
    required Future<bool> Function(
      AppTunnelPairingPreview next,
      AppTunnelInfo? current,
    )
    confirm,
  }) async {
    final payload = payloadFromLink(link);
    if (payload == null || !enabled) return null;
    final preview = AppTunnelPairingPreview.fromPayload(payload);
    if (preview == null) {
      throw const FormatException('Not a readable pairing link');
    }
    final current = await info();
    if (!await confirm(preview, current)) return null;
    if (current != null && !preview.isSameServerAs(current)) {
      await _forgetServerAt(current.address, repo);
    }
    final info_ = await pair(payload, confirmedReplace: current != null);
    for (var attempt = 0; attempt < 4; attempt++) {
      final server = await repo.addServer(info_.address);
      if (server != null) return server;
      await Future<void>.delayed(const Duration(seconds: 2));
    }
    return null;
  }

  Future<void> _forgetServerAt(String address, ServerRepository repo) async {
    if (address.isEmpty) return;
    final stale = repo.servers.where((s) => s.address == address).toList();
    for (final s in stale) {
      await repo.deleteServer(s.id);
    }
  }

  /// At launch: a pairing whose server record is missing (removed by hand,
  /// or paired by the native side before Dart ran) gets its server added
  /// again. Returns the server when it had to be added.
  Future<Server?> ensureServer(ServerRepository repo) async {
    final paired = await info();
    if (paired == null || paired.address.isEmpty) return null;
    await repo.loadStoredServers();
    if (repo.servers.any((s) => s.address == paired.address)) return null;
    return repo.addServer(paired.address);
  }

  /// Also the moment the per-launch token is learned: the native side makes
  /// a new one each launch, so it is read here each launch, never stored.
  ///
  /// "Act as if away from home" is a household test aid (the owner 2026-11-09):
  /// an App Store build that finds it stored on (a household build installed
  /// over before) turns it off here, so it is never stuck away at home, and
  /// the tunnel decides its path again.
  Future<AppTunnelInfo?> info() async {
    if (!enabled) return null;
    final raw = await _channel.invokeMapMethod<String, dynamic>('info');
    if (raw == null) return null;
    var info = AppTunnelInfo.fromMap(raw);
    if (!info.preferLan && !householdBuild) {
      await _channel.invokeMethod<void>('setPreferLan', {'on': true});
      await _channel.invokeMethod<void>('recheck');
      info = AppTunnelInfo.fromMap({...raw, 'preferLan': true});
    }
    _remember(info);
    return info;
  }

  /// WireGuard's own counters and the path in use, for the diagnostics page.
  Future<Map<String, dynamic>> status() async {
    if (!enabled) return const {};
    return await _channel.invokeMapMethod<String, dynamic>('status') ??
        const {};
  }

  /// Off sends everything through the tunnel even at home (the LAN test).
  Future<void> setPreferLan(bool on) async {
    if (!enabled) return;
    await _channel.invokeMethod<void>('setPreferLan', {'on': on});
  }

  Future<void> recheck() async {
    if (!enabled) return;
    await _channel.invokeMethod<void>('recheck');
  }

  /// Reads the square code on the television with the camera (VisionKit's
  /// scanner, iOS 16+, no extra library): the `moonfin://tunnel` link, or
  /// null for Cancel. Throws [PlatformException] `unsupported` (no camera
  /// reader here, the simulator) or `camera_denied`. The link is a secret:
  /// it goes straight to [pairAndAdd] and is never logged.
  Future<String?> scanPairingCode() async {
    if (!enabled) {
      throw PlatformException(code: 'unsupported');
    }
    final link = await _channel.invokeMethod<String>('scan');
    if (link == null) return null;
    return payloadFromLink(link) == null ? null : link.trim();
  }

  /// Forgets this phone's keys. The home server still lists the device until
  /// it is revoked there (`server-app-tunnel revoke`).
  ///
  /// A stored "act as if away from home" goes with them (review 2026-11-10):
  /// the native side keeps it apart from the pairing and its forget leaves
  /// it, so a phone paired again started forced away, with the switch that
  /// would say so not drawn in an App Store build. Cleared first, while the
  /// tunnel that hears it is still up; the forget happens whatever it does.
  Future<void> forget() async {
    if (!enabled) return;
    try {
      await _channel.invokeMethod<void>('setPreferLan', {'on': true});
    } catch (_) {}
    await _channel.invokeMethod<void>('forget');
  }
}

/// What a pairing link says about itself, read in Dart without starting
/// anything. Only the public fields are kept; the keys in the payload are
/// never read out of it here, and the payload itself is never logged.
@immutable
class AppTunnelPairingPreview {
  const AppTunnelPairingPreview({
    required this.site,
    required this.name,
    required this.device,
    required this.serverId,
    required this.listenPort,
  });

  final String site;
  final String name;
  final String device;

  /// The Jellyfin server Id the pairing is for ('' when the link has none).
  final String serverId;
  final int listenPort;

  /// The `c` payload is base64url JSON (server-app-tunnel.py, `pair`).
  static AppTunnelPairingPreview? fromPayload(String payload) {
    try {
      final padded = base64Url.normalize(payload.trim());
      final decoded = jsonDecode(utf8.decode(base64Url.decode(padded)));
      if (decoded is! Map) return null;
      if (decoded['v'] != 1) return null;
      final lp = decoded['lp'];
      return AppTunnelPairingPreview(
        site: decoded['site'] as String? ?? '',
        name: decoded['name'] as String? ?? '',
        device: decoded['dev'] as String? ?? '',
        serverId: decoded['sid'] as String? ?? '',
        listenPort: lp is int ? lp : int.tryParse('$lp') ?? 0,
      );
    } on FormatException {
      return null;
    }
  }

  /// Whether [current] is a pairing with the same server. Without a server
  /// Id on either side the answer is no, so the stored users are dropped
  /// rather than offered to an unknown target.
  bool isSameServerAs(AppTunnelInfo current) =>
      serverId.isNotEmpty && serverId == current.serverId;

  @override
  String toString() =>
      'AppTunnelPairingPreview(site: $site, name: $name, device: $device)';
}

/// The path the tunnel is using, from its status (`mode`, `endpoint`,
/// `pathGen`, `deciding`; native/app_tunnel Status).
@immutable
class AppTunnelPath {
  const AppTunnelPath({
    required this.mode,
    required this.endpoint,
    required this.pathGen,
    required this.deciding,
  });

  /// `lan` (the home Wi-Fi, dialled directly), `tunnel` or `unknown`.
  final String mode;

  /// The WireGuard endpoint in use (`host:port`), empty when none.
  final String endpoint;

  /// Advances whenever the path really changed.
  final int pathGen;

  /// A decision is still running; [mode] may be about to change.
  final bool deciding;

  bool get isHome => mode == 'lan';

  static AppTunnelPath? fromStatus(Map<String, dynamic> status) {
    if (status.isEmpty) return null;
    final gen = status['pathGen'];
    return AppTunnelPath(
      mode: status['mode']?.toString() ?? 'unknown',
      endpoint: status['endpoint']?.toString() ?? '',
      pathGen: gen is int ? gen : int.tryParse('$gen') ?? 0,
      deciding: status['deciding'] == true,
    );
  }

  @override
  String toString() =>
      'AppTunnelPath($mode, $endpoint, gen $pathGen${deciding ? ', deciding' : ''})';
}

@immutable
class AppTunnelInfo {
  const AppTunnelInfo({
    required this.site,
    required this.name,
    required this.device,
    required this.serverId,
    required this.address,
    required this.preferLan,
    this.lan = '',
    this.token = '',
  });

  final String site;
  final String name;
  final String device;
  final String serverId;

  /// `http://127.0.0.1:<port>`, the home server's address in this app.
  final String address;
  final bool preferLan;

  /// The paired TV server on the home LAN, `host:port` (empty when the
  /// pairing named none). Downloads made at home go there directly.
  final String lan;

  /// This launch's loopback token (see [AppTunnelService.tunnelTokenHeader]).
  /// Never logged, never stored.
  final String token;

  factory AppTunnelInfo.fromMap(Map<String, dynamic> m) => AppTunnelInfo(
    site: m['site'] as String? ?? '',
    name: m['name'] as String? ?? '',
    device: m['device'] as String? ?? '',
    serverId: m['serverId'] as String? ?? '',
    address: m['address'] as String? ?? '',
    preferLan: m['preferLan'] as bool? ?? true,
    lan: m['lan'] as String? ?? '',
    token: m['token'] as String? ?? '',
  );
}
