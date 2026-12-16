import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';

import 'insecure_certificates.dart';

/// A pinned certificate stopped matching: the server at [host]:[port] now
/// shows a certificate whose SHA-256 is [presented] where [pinned] was
/// trusted. Nothing is accepted until the person says so
/// ([ServerCertificateTrust.trustNew]).
@immutable
class CertificateChange {
  const CertificateChange({
    required this.host,
    required this.port,
    required this.pinned,
    required this.presented,
  });

  final String host;
  final int port;
  final String pinned;
  final String presented;

  String get endpoint => ServerCertificateTrust.endpointKey(host, port);

  @override
  bool operator ==(Object other) =>
      other is CertificateChange &&
      other.endpoint == endpoint &&
      other.presented == presented;

  @override
  int get hashCode => Object.hash(endpoint, presented);
}

/// What "Allow self-signed certificates" trusts (security review 2026-11-17,
/// M2).
///
/// Before, the switch made every dart:io client, the WebViews and the engine
/// accept any certificate for any host. Now an untrusted certificate is
/// accepted only when it is
///   1. for a saved server's own host and port (or the address being added
///      right now), and
///   2. the same certificate that server showed the first time: the SHA-256
///      of its DER is pinned on first use and must match from then on.
/// A certificate the platform trusts never reaches this (the callbacks run
/// only on a failed handshake), so everything else keeps system trust,
/// including every other host the app talks to (themes, images, artwork).
///
/// A changed certificate is refused and reported on [changed]; the app asks
/// the person and calls [trustNew] if they agree. Switching the setting off
/// forgets every pin, so switching it on again starts over.
///
/// Pure Dart, no dart:io, so the WebView handlers, the download isolate's
/// arguments and the engine's channel can all be fed from the one place.
class ServerCertificateTrust {
  ServerCertificateTrust();

  static final instance = ServerCertificateTrust();

  /// Where the pins live between launches (SharedPreferences, wired at start
  /// up by UserPreferences). Called with the whole map after every change.
  void Function(Map<String, String> pins)? persist;

  final Map<String, String> _pins = {};
  final Set<String> _saved = {};
  final Set<String> _pending = {};

  /// Bumped whenever the pins or the saved servers change, so the playback
  /// engines can be handed the new list ([enginePins]).
  final ValueNotifier<int> revision = ValueNotifier(0);

  void _changed() => revision.value++;

  /// The last refused change, for the prompt. Null when there is none.
  final ValueNotifier<CertificateChange?> changed = ValueNotifier(null);

  /// `host:port`, lower case, the form every lookup uses.
  static String endpointKey(String host, int port) {
    var h = host.trim().toLowerCase();
    if (h.startsWith('[') && h.endsWith(']')) h = h.substring(1, h.length - 1);
    return '$h:$port';
  }

  /// The endpoint of a server base URL, or null when it is not https.
  static String? endpointOfUrl(String baseUrl) {
    final uri = Uri.tryParse(baseUrl.trim());
    if (uri == null || uri.host.isEmpty) return null;
    if (uri.scheme.toLowerCase() != 'https') return null;
    return endpointKey(uri.host, uri.hasPort ? uri.port : 443);
  }

  /// Lower-case hex SHA-256 of a certificate's DER bytes.
  static String fingerprint(List<int> der) => sha256.convert(der).toString();

  /// Loads pins written by [persist] in an earlier run.
  void restore(Map<String, String> pins) {
    _pins
      ..clear()
      ..addAll(pins);
    _changed();
  }

  Map<String, String> get pins => Map.unmodifiable(_pins);

  /// The saved servers' base URLs; called whenever the list changes.
  void setSavedServers(Iterable<String> baseUrls) {
    _saved
      ..clear()
      ..addAll(baseUrls.map(endpointOfUrl).whereType<String>());
    _changed();
  }

  /// The addresses being tried while a server is added; [clearPending] after.
  void setPending(Iterable<String> baseUrls) {
    _pending
      ..clear()
      ..addAll(baseUrls.map(endpointOfUrl).whereType<String>());
  }

  void clearPending() => _pending.clear();

  /// Forgets the pin of a server that was removed.
  void forget(String baseUrl) {
    final key = endpointOfUrl(baseUrl);
    if (key != null && _pins.remove(key) != null) persist?.call(pins);
    _changed();
  }

  /// Forgets every pin (the setting was switched off).
  void forgetAll() {
    if (_pins.isEmpty) return;
    _pins.clear();
    persist?.call(pins);
    _changed();
  }

  /// The decision for one failed handshake. [enabled] is the setting.
  bool accept({
    required bool enabled,
    required List<int> der,
    required String host,
    required int port,
  }) {
    if (!enabled) return false;
    final key = endpointKey(host, port);
    if (!_saved.contains(key) && !_pending.contains(key)) return false;
    final presented = fingerprint(der);
    final pinned = _pins[key];
    if (pinned == null) {
      _pins[key] = presented;
      persist?.call(pins);
      _changed();
      return true;
    }
    if (pinned == presented) return true;
    final change = CertificateChange(
      host: host,
      port: port,
      pinned: pinned,
      presented: presented,
    );
    if (changed.value != change) changed.value = change;
    return false;
  }

  /// Whether [der] is the certificate already pinned for a saved server at
  /// [host]:[port]. Never pins and never reports a change: the WebViews ask
  /// this, and on Apple platforms they ask for every https challenge, even
  /// one the system trusts, so pinning there would pin public certificates.
  bool matchesPin({
    required bool enabled,
    required List<int> der,
    required String host,
    required int port,
  }) {
    if (!enabled) return false;
    final key = endpointKey(host, port);
    if (!_saved.contains(key) && !_pending.contains(key)) return false;
    final pinned = _pins[key];
    return pinned != null && pinned == fingerprint(der);
  }

  /// The person agreed to trust the certificate [change] reported.
  void trustNew(CertificateChange change) {
    _pins[change.endpoint] = change.presented;
    persist?.call(pins);
    _changed();
    if (changed.value == change) changed.value = null;
  }

  /// The person declined; the old pin stays and the change is refused.
  void dismiss(CertificateChange change) {
    if (changed.value == change) changed.value = null;
  }

  /// The pins as the engine's channel takes them (`setAllowUntrustedTls`):
  /// only the saved servers' ones, so a pin for an address that was never
  /// added does not reach playback.
  List<Map<String, Object>> enginePins() => [
    for (final e in _pins.entries)
      if (_saved.contains(e.key)) _pinMap(e.key, e.value),
  ];

  static Map<String, Object> _pinMap(String key, String sha) {
    final i = key.lastIndexOf(':');
    return {
      'host': key.substring(0, i),
      'port': int.parse(key.substring(i + 1)),
      'sha256': sha,
    };
  }

  /// The pins and endpoints a separate isolate needs to make the same
  /// decision ([acceptInIsolate]): the download engine runs in one.
  Map<String, Object> toIsolateArgs() => {
    'pins': Map<String, String>.from(_pins),
    'endpoints': [..._saved, ..._pending],
    'enabled': gAllowSelfSignedCertificates,
  };

  /// [accept] for an isolate, from [toIsolateArgs]. It never pins: a
  /// download only ever follows a connection the app itself made first.
  static bool acceptInIsolate(
    Map<Object?, Object?>? args,
    List<int> der,
    String host,
    int port,
  ) {
    if (args == null || args['enabled'] != true) return false;
    final key = endpointKey(host, port);
    final endpoints = (args['endpoints'] as List?)?.cast<String>() ?? const [];
    if (!endpoints.contains(key)) return false;
    final pins = (args['pins'] as Map?)?.cast<String, String>() ?? const {};
    return pins[key] == fingerprint(der);
  }

  static Map<String, String> decode(String? json) {
    if (json == null || json.isEmpty) return {};
    try {
      final m = jsonDecode(json);
      if (m is! Map) return {};
      return {
        for (final e in m.entries)
          if (e.key is String && e.value is String)
            e.key as String: e.value as String,
      };
    } catch (_) {
      return {};
    }
  }

  static String encode(Map<String, String> pins) => jsonEncode(pins);
}
