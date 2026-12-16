import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

/// Pairing a phone or tablet with the house, from the television's Settings
/// page and the phone's "Connect to home" page (the owner, 2026-10-17: "a pairing
/// page in Settings with simple instructions and a corresponding page for the
/// phone app to pair").
///
/// The server contract is the server scripts the design notes
/// section 6.1a: the Unified Search plugin's `/UnifiedSearch/Pairing/*`
/// routes (the television's side) and the house's own small web answer
/// `GET http://<house>:47800/app-tunnel/pair?code=` on the home network (the
/// phone's side, for a phone that types the code instead of scanning it).
/// The pairing link holds the phone's private key: it is never logged and
/// never kept in Dart beyond handing it to the native pairing.

/// One phone or tablet the house lets in from away.
@immutable
class PairedDevice {
  const PairedDevice({
    required this.name,
    this.added,
    this.lastSeen,
    this.online = false,
  });

  final String name;
  final String? added;
  final DateTime? lastSeen;
  final bool online;

  static PairedDevice? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final name = raw['name'];
    if (name is! String || name.trim().isEmpty) return null;
    final seen = raw['lastSeen'];
    return PairedDevice(
      name: name.trim(),
      added: raw['added'] is String ? raw['added'] as String : null,
      lastSeen: seen is String ? DateTime.tryParse(seen) : null,
      online: raw['online'] == true,
    );
  }
}

/// What `GET Devices` says about the house.
@immutable
class PairingDevices {
  const PairingDevices({
    required this.enabled,
    this.devices = const <PairedDevice>[],
    this.info = const <String>[],
  });

  /// False when this house has no way in from away at all.
  final bool enabled;
  final List<PairedDevice> devices;

  /// The house's own address(es) on the home network, `host:port`, where a
  /// phone exchanges a typed code for its pairing.
  final List<String> info;

  static PairingDevices fromJson(Map<String, dynamic> m) => PairingDevices(
    enabled: m['enabled'] == true,
    devices: [
      for (final d in (m['devices'] is List ? m['devices'] as List : const []))
        ?PairedDevice.fromJson(d),
    ],
    info: _infoList(m['info']),
  );
}

List<String> _infoList(Object? raw) => [
  for (final i in (raw is List ? raw : const []))
    if (i is String && i.trim().isNotEmpty) i.trim(),
];

/// What `POST Begin` hands the television, once.
@immutable
class PairingStart {
  const PairingStart({
    required this.pairingId,
    required this.link,
    required this.code,
    required this.expiresAt,
    required this.ttlSeconds,
    this.info = const <String>[],
  });

  final String pairingId;

  /// `moonfin://tunnel?v=1&c=...`: drawn as the square code. A secret.
  final String link;

  /// `7KQ4-M2XB`, printed under the square.
  final String code;
  final DateTime expiresAt;
  final int ttlSeconds;
  final List<String> info;

  static PairingStart? fromJson(Map<String, dynamic> m, {DateTime? now}) {
    final id = m['pairingId'];
    final link = m['link'];
    final code = m['code'];
    if (id is! String || link is! String || code is! String) return null;
    if (!link.startsWith('moonfin://tunnel')) return null;
    final ttlRaw = m['ttlSeconds'];
    final ttl = ttlRaw is int ? ttlRaw : 120;
    final at = m['expiresAt'] is String
        ? DateTime.tryParse(m['expiresAt'] as String)
        : null;
    return PairingStart(
      pairingId: id,
      link: link,
      code: code,
      expiresAt: at ?? (now ?? DateTime.now()).add(Duration(seconds: ttl)),
      ttlSeconds: ttl,
      info: _infoList(m['info']),
    );
  }

  @override
  String toString() => 'PairingStart($pairingId, code hidden, link hidden)';
}

/// An answer for a screen: the value, or why not in plain words.
@immutable
class PairingOutcome<T> {
  const PairingOutcome.ok(T this.value) : error = null, notAvailable = false;
  const PairingOutcome.failed(String this.error)
    : value = null,
      notAvailable = false;
  const PairingOutcome.notAvailable()
    : value = null,
      error = null,
      notAvailable = true;

  final T? value;
  final String? error;

  /// This server has no pairing pages yet (the plugin is older).
  final bool notAvailable;
}

abstract final class PairingWords {
  static const String notAvailable =
      'Not available on this server yet. The house\'s server needs an '
      'update first.';
  static const String notSetUp = 'Not set up at this house.';
  static const String noAnswer =
      'The house did not answer. Check the connection and try again.';
  static const String wrongCode =
      'That code is not valid any more. Ask the television for a new one.';
  static const String codeShape =
      'The code is eight letters and numbers, like 7KQ4-M2XB.';
  static const String noAddress =
      'Type the address the television shows under the code.';
}

/// The television's and the phone's calls to the plugin.
class HomePairing {
  HomePairing(this._api);

  /// The current server's plugin client; null when it has none.
  final PairingApi? _api;

  bool get canAsk => _api != null;

  Future<PairingOutcome<T>> _call<T>(
    Future<PairingReply> Function(PairingApi api) send,
    T? Function(Map<String, dynamic> body) read,
  ) async {
    final api = _api;
    if (api == null) return const PairingOutcome.notAvailable();
    final PairingReply reply;
    try {
      reply = await send(api);
    } catch (_) {
      return const PairingOutcome.failed(PairingWords.noAnswer);
    }
    if (reply.routeMissing) return const PairingOutcome.notAvailable();
    if (!reply.ok) {
      return PairingOutcome.failed(reply.error ?? PairingWords.noAnswer);
    }
    final value = read(reply.body);
    if (value == null) return const PairingOutcome.failed(PairingWords.noAnswer);
    return PairingOutcome.ok(value);
  }

  Future<PairingOutcome<PairingDevices>> devices() =>
      _call((a) => a.pairingDevices(), PairingDevices.fromJson);

  Future<PairingOutcome<PairingStart>> begin(String deviceName) =>
      _call((a) => a.pairingBegin(deviceName), PairingStart.fromJson);

  Future<PairingOutcome<bool>> cancel(String pairingId) =>
      _call((a) => a.pairingCancel(pairingId), (b) => b['cancelled'] == true);

  Future<PairingOutcome<bool>> revoke(String name) =>
      _call((a) => a.pairingRevoke(name), (b) => b['revoked'] == true);
}

/// The kinds the television offers when adding, so nobody types on a remote.
enum PairingDeviceKind { iPhone, iPad, phone, tablet }

String pairingKindWord(PairingDeviceKind k) => switch (k) {
  PairingDeviceKind.iPhone => 'iPhone',
  PairingDeviceKind.iPad => 'iPad',
  PairingDeviceKind.phone => 'Phone',
  PairingDeviceKind.tablet => 'Tablet',
};

/// The name a new device gets: the kind, numbered past the ones the house
/// already has ("iPhone", then "iPhone 2"). Only letters, digits and spaces,
/// as the plugin asks.
String suggestPairingName(PairingDeviceKind kind, Iterable<String> taken) {
  final base = pairingKindWord(kind);
  final names = {for (final t in taken) t.toLowerCase()};
  if (!names.contains(base.toLowerCase())) return base;
  for (var n = 2; n < 100; n++) {
    final candidate = '$base $n';
    if (!names.contains(candidate.toLowerCase())) return candidate;
  }
  return '$base ${DateTime.now().millisecondsSinceEpoch % 1000}';
}

/// The typed code as the house reads it: eight characters from its alphabet
/// (no 0, O, 1, I or L), the dash optional, any case. Null when it cannot be
/// one.
String? normalisePairingCode(String typed) {
  final c = typed.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');
  if (c.length != 8) return null;
  if (!RegExp(r'^[23456789ABCDEFGHJKMNPQRSTUVWXYZ]{8}$').hasMatch(c)) {
    return null;
  }
  return c;
}

/// `host` or `host:port` as typed, with the house's usual port added.
String? normaliseInfoAddress(String typed) {
  var t = typed.trim();
  if (t.isEmpty) return null;
  t = t.replaceFirst(RegExp(r'^https?://'), '');
  t = t.split('/').first;
  if (t.isEmpty) return null;
  return t.contains(':') ? t : '$t:$kPairingInfoPort';
}

/// The house's info port (`APP_TUNNEL_INFO_PORT`, server-host-app-tunnel.sh).
const int kPairingInfoPort = 47800;

/// The host part of the first `info` address, for the television's line "If
/// the phone asks for the address, it is 192.0.2.15".
String? pairingAddressLine(List<String> info) {
  if (info.isEmpty) return null;
  final first = info.first;
  final host = first.endsWith(':$kPairingInfoPort')
      ? first.substring(0, first.length - ':$kPairingInfoPort'.length)
      : first;
  return host.isEmpty ? null : host;
}

/// The phone's side of a typed code: asks each house address on the home
/// network for the pairing link. The answer is the link (a secret: handed
/// straight to the pairing), or the house's sentence.
class PairingCodeLookup {
  PairingCodeLookup({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 4),
              receiveTimeout: const Duration(seconds: 6),
              // Every status is read: 404 and 410 carry the house's sentence.
              validateStatus: (s) => s != null,
              responseType: ResponseType.json,
            ),
          );

  /// A plain client of its own: never the server client's, so no sign-in
  /// token goes to the house's pairing answer.
  final Dio _dio;

  Future<PairingOutcome<String>> linkFor({
    required String code,
    required List<String> addresses,
  }) async {
    final c = normalisePairingCode(code);
    if (c == null) return const PairingOutcome.failed(PairingWords.codeShape);
    if (addresses.isEmpty) {
      return const PairingOutcome.failed(PairingWords.noAddress);
    }
    String? lastError;
    for (final a in addresses) {
      final Response<dynamic> r;
      try {
        r = await _dio.get<dynamic>(
          'http://$a/app-tunnel/pair',
          queryParameters: {'code': c},
        );
      } catch (_) {
        continue;
      }
      final body = r.data is Map
          ? (r.data as Map).cast<String, dynamic>()
          : const <String, dynamic>{};
      final link = body['link'];
      if (r.statusCode == 200 &&
          link is String &&
          link.startsWith('moonfin://tunnel')) {
        return PairingOutcome.ok(link);
      }
      final e = body['error'];
      lastError = e is String && e.isNotEmpty ? e : PairingWords.wrongCode;
      // The house answered: another address is the same house.
      break;
    }
    return PairingOutcome.failed(lastError ?? PairingWords.noAnswer);
  }
}
