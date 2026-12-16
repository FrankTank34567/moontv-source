import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import 'insecure_certificates.dart';
import 'server_certificate_trust.dart';

/// The in-app WebViews' answer to a server-trust challenge, used only while
/// "Allow self-signed certificates" is on (security review 2026-11-17, M2).
///
/// It used to PROCEED for every host. Now it proceeds only for a saved
/// server's own host and port presenting the certificate pinned for it, and
/// otherwise returns null: the platform's own evaluation, so a page with a
/// valid certificate loads as always and any other untrusted one is refused.
Future<ServerTrustAuthResponse?> webViewServerTrust(
  InAppWebViewController controller,
  URLAuthenticationChallenge challenge,
) async {
  final space = challenge.protectionSpace;
  final der = space.sslCertificate?.x509Certificate?.encoded;
  if (der == null || der.isEmpty) return null;
  final ok = ServerCertificateTrust.instance.matchesPin(
    enabled: gAllowSelfSignedCertificates,
    der: der,
    host: space.host,
    port: space.port ?? 443,
  );
  return ok
      ? ServerTrustAuthResponse(action: ServerTrustAuthResponseAction.PROCEED)
      : null;
}
