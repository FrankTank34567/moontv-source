// User agent sent with every request Moonfin makes to a media server.
//
// Dart's default `Dart/<version> (dart:io)` is rejected outright by some
// reverse proxies and WAFs, so an otherwise reachable server looks
// unreachable and the connection probes exhaust themselves. A `Mozilla/5.0`
// prefix clears those filters while still naming Moonfin and its version, so
// admins can pick the traffic out of their access logs.
//
// No "(compatible; ...)" (2026-11-15): that is the crawler pattern, and some
// filters refuse it. The Jellyfin project's public demo answered 403 to
// "Mozilla/5.0 (compatible; Moonfin/2.5.1)", and to any agent holding
// "(compatible", and 200 to "Mozilla/5.0 Moonfin/2.5.1" (curl, 2026-11-15),
// so Moon TV could not add that server: "Couldn't connect to that address".

/// Stands in until startup records the real version.
const _fallbackVersion = 'Flutter';

String _version = _fallbackVersion;

/// The `User-Agent` value for all media-server traffic.
String get serverUserAgent => 'Mozilla/5.0 Moonfin/$_version';

/// For `Image.network` and `NetworkImage`, which fetch through a shared client
/// of Flutter's own that nothing can configure, so each call site passes the
/// agent as a header instead.
Map<String, String> get serverImageHeaders => {'User-Agent': serverUserAgent};

/// Records the running app version so it shows up in server access logs.
///
/// Called once during startup. Anything sent before that falls back to an
/// unversioned agent rather than failing, so the ordering isn't critical.
void setServerUserAgentVersion(String version) {
  final sanitized = _versionToken.firstMatch(version.trim())?.group(0) ?? '';
  _version = sanitized.isEmpty ? _fallbackVersion : sanitized;
}

/// A version is one token, so anything the platform reports is taken only up
/// to the first character that doesn't belong in a header. Truncating beats
/// stripping here, which would splice trailing junk onto the number.
final _versionToken = RegExp(r'^[A-Za-z0-9.\-+_]{1,32}');
