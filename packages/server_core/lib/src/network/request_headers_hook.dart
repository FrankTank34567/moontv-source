/// Headers the app wants on every request to a given server address, beyond
/// what the client itself sets. Read per request.
///
/// The one user today is the in-app tunnel (audit 2026-10-11, N-1 fix on the
/// native side): its loopback forwarder refuses a connection whose first
/// request does not carry the per-launch `X-MoonTV-Tunnel` token, so every
/// Dio built by `configureServerDio` and every player request header built by
/// a resolver asks here. server_core knows nothing about the tunnel; the app
/// binds this at startup.
Map<String, String> Function(Uri uri) additionalServerHeaders =
    (_) => const <String, String>{};
