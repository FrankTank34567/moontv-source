import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart' show MediaStreamResolver;
import 'package:server_core/server_core.dart' show SourceHealthReading;

import '../data/repositories/unified_search_repository.dart';
import '../data/services/media_server_client_factory.dart';

/// Is a free internet channel's SOURCE sending fast enough right now? One
/// question per picture, answered by the server (`GET /UnifiedSearch/
/// SourceHealth`, the channel gate's own timing of that channel's fetches,
/// or the host's check of it), cached [lifetime] per channel (the owner 2026-11-14,
/// Big Ten Network: the origin fed the server slower than real time, and
/// lowering the TV's picture could not help).
///
/// Asked by `AdaptiveQualityService` for the picture the player owns, and
/// for any other picture by whoever draws it (the grid's and two pictures'
/// squares): pass that picture's media source Path as the server reported it
/// (`StreamResolutionResult.sourcePath`, or `MediaSources[].Path`). Anything
/// that is not a free internet channel (its Path is not the gate's
/// `http://127.0.0.1:8097/gate/...` on the server's loopback) is
/// [SourceHealthReading.unknown] without asking. Never throws.
class SourceHealth {
  SourceHealth({
    Future<SourceHealthReading> Function(String path)? ask,
    DateTime Function()? now,
  })  : _ask = ask,
        _now = now ?? DateTime.now;

  static SourceHealth instance = SourceHealth();

  /// How long an answer is trusted.
  static const Duration lifetime = Duration(seconds: 20);

  /// A source read under this many seconds of programme per second is the
  /// limit even before the server calls it slow: its stalls are the
  /// source's, and a smaller picture or a reopen would not help.
  static const double limitRatio = 1.1;

  final Future<SourceHealthReading> Function(String path)? _ask;
  final DateTime Function() _now;
  final Map<String, ({SourceHealthReading reading, DateTime at})> _cache = {};

  /// Whether [path] is a free internet channel's gate URL (the only kind the
  /// server can answer for).
  static bool isGatePath(String? path) =>
      path != null &&
      MediaStreamResolver.isServerLoopbackRelay(path) &&
      path.contains('/gate/');

  /// Whether [reading] makes the channel's source the slow link.
  static bool isLimit(SourceHealthReading reading) =>
      reading.known &&
      (reading.slow || (reading.ratio ?? double.infinity) < limitRatio);

  /// The server's word on the source of the channel at [path].
  Future<SourceHealthReading> forPath(String? path) async {
    if (path == null || !isGatePath(path)) return SourceHealthReading.unknown;
    final now = _now();
    final cached = _cache[path];
    if (cached != null && now.difference(cached.at) < lifetime) {
      return cached.reading;
    }
    SourceHealthReading reading;
    try {
      final ask = _ask;
      if (ask != null) {
        reading = await ask(path);
      } else {
        final getIt = GetIt.instance;
        final clients = getIt.isRegistered<MediaServerClientFactory>()
            ? getIt<MediaServerClientFactory>()
            : null;
        reading = clients == null || clients.clients.isEmpty
            ? SourceHealthReading.unknown
            : await UnifiedSearchRepository(clients.getActiveClient())
                .sourceHealth(path)
                .timeout(const Duration(seconds: 3));
      }
    } catch (_) {
      reading = SourceHealthReading.unknown;
    }
    // A handful of pictures at most; old answers go with the cache's bound.
    if (_cache.length >= 32) _cache.clear();
    _cache[path] = (reading: reading, at: now);
    return reading;
  }
}
