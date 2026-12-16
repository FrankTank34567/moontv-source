/// The one rule for a URL handed to another device (an Apple TV over AirPlay,
/// a DLNA renderer): it must be one THAT DEVICE can fetch.
///
/// the owner 2026-11-07 07:54 local time, report upload_...20261107145618: the hand-off
/// resolved `http://127.0.0.1:47815/videos/.../master.m3u8` and AVPlayer
/// duly went external on it; the Apple TV cannot open the phone's own
/// loopback, so the picture never came and the rate stayed 0 for a minute.
/// Once the phone is paired with its home, the server's address in the app
/// IS `http://127.0.0.1:<port>` at home and away alike (the app's own
/// connection layer carries each connection on from there), and every stream
/// URL the resolver builds is joined to that base. So before a URL leaves the
/// phone its loopback base is swapped for the server's own address on the
/// home network, as the server reports it (`/System/Info/Public`
/// LocalAddress), and when no such address can be had the hand-off is
/// refused in plain words rather than sent somewhere it cannot work.
///
/// Pure: strings in, strings out, so the rule is testable as it stands.
library;

/// Thrown by a hand-off when no address the receiver can reach is known:
/// the item stays on the phone and the viewer is told in plain words
/// (`airPlayAwayFromHome`).
class ReceiverCannotReachServer implements Exception {
  const ReceiverCannotReachServer();

  @override
  String toString() => 'ReceiverCannotReachServer';
}

/// True for an address only this device can reach.
bool isLoopbackOrLocalOnlyHost(String host) {
  final h = host.toLowerCase().trim();
  if (h.isEmpty) return true;
  if (h == 'localhost' || h.endsWith('.localhost')) return true;
  if (h == '::1' || h == '[::1]' || h == '0.0.0.0' || h == '::') return true;
  if (h.startsWith('127.')) return true;
  // IPv4-mapped loopback.
  if (h.contains('::ffff:127.')) return true;
  return false;
}

/// [streamUrl] with a loopback base replaced by [serverLocalAddress]
/// (scheme, host and port), the path and query kept. Returns [streamUrl]
/// unchanged when its host is already one another device can reach, and
/// null when it is loopback and no usable local address is known: then the
/// receiver cannot be given anything that works.
String? receiverReachableUrl(
  String streamUrl, {
  required String? serverLocalAddress,
}) {
  final uri = Uri.tryParse(streamUrl);
  if (uri == null || !uri.hasScheme) return null;
  if (!isLoopbackOrLocalOnlyHost(uri.host)) return streamUrl;
  final local = serverLocalAddress == null
      ? null
      : Uri.tryParse(serverLocalAddress.trim());
  if (local == null ||
      !local.hasScheme ||
      local.host.isEmpty ||
      isLoopbackOrLocalOnlyHost(local.host)) {
    return null;
  }
  // local.port is the scheme's default when the address names none, which
  // is the port the receiver must use too; a null here would keep the
  // loopback forwarder's port.
  return uri
      .replace(scheme: local.scheme, host: local.host, port: local.port)
      .toString();
}
