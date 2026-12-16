import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

/// The sign-in header for an image the household's own plugin serves.
///
/// The Unified Search plugin's pictures (`/UnifiedSearch/Poster/...`, the
/// Discover posters; measured 2026-10-24 on the hub server: no token 401) need the
/// viewer's token. It goes in the `Authorization` header, the same one every
/// other call in the app sends, and never in the URL: a `?ApiKey=` query
/// lands the token in the server's request log (coordinator, 2026-10-24).
///
/// Null for anything else (Jellyfin's own images need no sign-in, and a
/// picture from another host must never be sent the token).
Map<String, String>? serverImageHeaders(String url, {MediaServerClient? client}) {
  final c = client ??
      (GetIt.instance.isRegistered<MediaServerClient>()
          ? GetIt.instance<MediaServerClient>()
          : null);
  if (c == null) return null;
  final token = c.accessToken?.trim() ?? '';
  if (token.isEmpty) return null;
  final base = Uri.tryParse(c.baseUrl.trim());
  final target = Uri.tryParse(url);
  if (base == null || target == null || !target.hasScheme) return null;
  if (target.scheme != base.scheme ||
      target.host != base.host ||
      target.port != base.port) {
    return null;
  }
  final basePath = base.path.endsWith('/')
      ? base.path.substring(0, base.path.length - 1)
      : base.path;
  if (!target.path.startsWith('$basePath/UnifiedSearch/')) return null;
  return {'Authorization': 'MediaBrowser Token="$token"'};
}
