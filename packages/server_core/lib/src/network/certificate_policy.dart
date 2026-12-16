/// Whether a server certificate the platform rejects (self-signed, a private
/// CA, expired) may be accepted anyway, for this connection: [der] is the
/// certificate the server presented, [host] and [port] where it was presented.
/// Read on every failed handshake, so a change applies to the next connection
/// without rebuilding any client.
///
/// Default: never. Until audit 2026-10-11 (S-5) every server client accepted
/// any certificate whatever the "Allow self-signed certificates" switch said;
/// the app binds this to that switch at startup (lib/util/http_overrides_io.dart).
/// Since the security review of 2026-11-17 (M2) the app's answer is true only
/// for a saved server's own host and port, and only for the certificate that
/// server showed first (lib/util/server_certificate_trust.dart).
/// server_core itself knows nothing about preferences.
bool Function(List<int> der, String host, int port) serverCertificateLeniency =
    (_, _, _) => false;
