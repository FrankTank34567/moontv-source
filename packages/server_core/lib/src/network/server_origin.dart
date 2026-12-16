/// Whether [url] is an address on the server at [baseUrl]: the same scheme,
/// host and port, and a path at or under the base path.
///
/// Why not `url.startsWith(baseUrl)` (privacy audit 2026-11-15): a string
/// prefix is not an origin. With a base of `https://media.example.com` the
/// prefix test also accepts `https://media.example.com.cdn.net/...` and
/// `https://media.example.com:8443/...`, and both stream resolvers used it to
/// decide whether a stream address may carry the viewer's access token. A
/// media source path is whatever the server's library or a tuner's playlist
/// holds, including remote addresses, so the token could ride a query string
/// to a third party. A malformed address, or one with no host, is not the
/// server: the test fails closed.
bool isServerAddress(String url, String baseUrl) {
  final target = Uri.tryParse(url.trim());
  final base = Uri.tryParse(baseUrl.trim());
  if (target == null || base == null) return false;
  if (!target.hasScheme || !base.hasScheme) return false;
  if (target.host.isEmpty || base.host.isEmpty) return false;
  if (target.scheme.toLowerCase() != base.scheme.toLowerCase()) return false;
  if (target.host.toLowerCase() != base.host.toLowerCase()) return false;
  // Uri.port answers the scheme's default when none is written, so
  // `http://h` and `http://h:80` are the same server.
  if (target.port != base.port) return false;
  final basePath = base.path.endsWith('/')
      ? base.path.substring(0, base.path.length - 1)
      : base.path;
  if (basePath.isEmpty) return true;
  return target.path == basePath || target.path.startsWith('$basePath/');
}
