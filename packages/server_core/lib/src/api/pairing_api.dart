/// Pairing a phone or tablet from the television's Settings page (Unified
/// Search, 2026-10-17; the server scripts the design notes
/// section 6.1a).
///
/// A SEPARATE interface for the reason `RecentlyDeletedApi` is one: test fakes
/// `implements UnifiedSearchApi` directly. Callers ask `is PairingApi`.
///
/// Every method answers the status and the JSON body instead of throwing on a
/// 4xx or 5xx, so the screen can tell "the server said no, here is why"
/// (`{"error": "<sentence>"}`) from "this server has no such page yet" (a 404
/// with no `error`). Only a network failure throws.
abstract class PairingApi {
  /// `GET /UnifiedSearch/Pairing/Devices`.
  Future<PairingReply> pairingDevices();

  /// `POST /UnifiedSearch/Pairing/Begin {deviceName}`.
  Future<PairingReply> pairingBegin(String deviceName);

  /// `POST /UnifiedSearch/Pairing/Cancel {pairingId}`.
  Future<PairingReply> pairingCancel(String pairingId);

  /// `POST /UnifiedSearch/Pairing/Revoke {name}`.
  Future<PairingReply> pairingRevoke(String name);
}

/// One answer from a pairing route.
class PairingReply {
  const PairingReply(this.status, this.body);

  final int status;
  final Map<String, dynamic> body;

  bool get ok => status >= 200 && status < 300;

  /// The plain sentence the server gave for a refusal, if any.
  String? get error {
    final e = body['error'];
    return e is String && e.trim().isNotEmpty ? e.trim() : null;
  }

  /// The server answered, but has no pairing pages at all (a plugin from
  /// before 2026-10-17, or none): a 404 or 405 that carries no sentence.
  bool get routeMissing => (status == 404 || status == 405) && error == null;
}
