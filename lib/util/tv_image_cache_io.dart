import 'dart:convert';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';
import 'package:path_provider/path_provider.dart';
import 'package:server_core/server_core.dart';

import '../data/services/retro_artwork/retro_artwork_disk_cache_io.dart';
import 'channel_logo_cache.dart';
import 'device_performance.dart';
import 'game_artwork_cache.dart';
import 'image_file_service.dart';
import 'platform_detection.dart';
import 'scoped_redirects_http.dart';

/// How many images the on-disk cache may hold at once.
///
/// PUBLIC SO A TEST CAN PIN IT. It was a local `const` inside
/// [configureImageDiskCache] when it was 600, which is how a number that
/// emptied every poster card on the household's television went unnoticed:
/// nothing could reach it to assert on it. See the long note at the use site
/// for the measurement that changed it.
const int tvImageCacheMaxObjects = 3000;

/// What it was before 2026-09-21, kept only so the regression test can say
/// what it is guarding against.
const int tvImageCacheMaxObjectsBefore = 600;

final Set<String> _sweepingCacheKeys = <String>{};
final Map<String, DateTime> _lastSweepByCacheKey = <String, DateTime>{};

// Point cached_network_image at a cache manager with a shorter stale period and
// a higher object count than the library default. Files stay in the library's
// default directory so an existing cache is never orphaned on update.
Future<void> configureImageDiskCache({
  DevicePerformanceTier tier = DevicePerformanceTier.standard,
}) async {
  try {
    final key = DefaultCacheManager.key;
    const stalePeriod = Duration(days: 14);
    // THE CAP COUNTS OBJECTS, NOT BYTES, AND 600 WAS FAR TOO FEW.
    //
    // Measured on the household's Apple TV, 2026-09-21, straight off
    // Library/Caches/libCachedImageData.json: the index held EXACTLY 600
    // entries, which is this number, so the cache was full and evicting on
    // every fetch. 318 of those 600 (53 percent) were TvChannel logos at
    // maxHeight=81 -- and between them those logos were 1.8 MiB of the 44
    // MiB total. Half the budget went to four percent of the bytes, leaving
    // 282 slots for every poster in the app, against 65 series plus the
    // films plus 50 recordings plus 38 Calm clips plus fitness.
    //
    // So posters continuously evicted each other, which is exactly what the owner
    // reported: a card shows a picture while it is focused (that fetch is
    // fresh) and its neighbours are blank, and the classic home rows -- which
    // have no focus-driven fetch of their own -- show nothing at all.
    //
    // Raised to 3000. The byte cost is small: 600 objects were 44 MiB, so
    // 3000 is roughly 220 MiB against the 1024 MB the device's own
    // image_cache_limit_mb preference already allows. The 14 day stale period
    // is unchanged and still does the real trimming.
    const maxObjects = tvImageCacheMaxObjects;
    final fileService = buildImageFileService(tier: tier);
    Config config;
    if (PlatformDetection.isAppleTV) {
      final cacheDir = await getApplicationCacheDirectory();
      config = Config(
        key,
        stalePeriod: stalePeriod,
        maxNrOfCacheObjects: maxObjects,
        fileService: fileService,
        repo: JsonCacheInfoRepository.withFile(
          File('${cacheDir.path}/$key.json'),
        ),
      );
    } else {
      config = Config(
        key,
        stalePeriod: stalePeriod,
        maxNrOfCacheObjects: maxObjects,
        fileService: fileService,
      );
    }
    CachedNetworkImageProvider.defaultCacheManager = CacheManager(config);
  } catch (_) {}
  await _configureChannelLogoCache(tier);
}

/// Channel logos' own cache (lib/util/channel_logo_cache.dart, TODO-LOG
/// L22423): the same storage shape as the artwork cache above (a JSON index
/// in Caches on Apple TV, the platform's database elsewhere), with its own
/// key, directory, object cap and fetch slots. If it cannot be built the
/// logos stay in the artwork cache, as before.
Future<void> _configureChannelLogoCache(DevicePerformanceTier tier) async {
  try {
    const key = channelLogoCacheKey;
    final fileService = buildImageFileService(tier: tier);
    final Config config;
    if (PlatformDetection.isAppleTV) {
      final cacheDir = await getApplicationCacheDirectory();
      config = Config(
        key,
        stalePeriod: channelLogoCacheStalePeriod,
        maxNrOfCacheObjects: channelLogoCacheMaxObjects,
        fileService: fileService,
        repo: JsonCacheInfoRepository.withFile(
          File('${cacheDir.path}/$key.json'),
        ),
      );
    } else {
      config = Config(
        key,
        stalePeriod: channelLogoCacheStalePeriod,
        maxNrOfCacheObjects: channelLogoCacheMaxObjects,
        fileService: fileService,
      );
    }
    installChannelLogoCacheManager(CacheManager(config));
  } catch (_) {
    installChannelLogoCacheManager(null);
  }
}

/// Deletes cached image FILES the index no longer knows about.
///
/// WHY THIS EXISTS, MEASURED ON THE HOUSEHOLD'S APPLE TV 2026-09-21: the cache
/// directory held **3,146 files, 188.6 MB, with no index entry at all** --
/// 225 MB on disk against a 40 MB index. Nothing was ever going to reclaim it.
///
/// Two things combine, and neither is a bug on its own:
///
///  1. Apple TV is the only platform on [JsonCacheInfoRepository]
///     (see the config above). That store drops index rows during its own
///     cleanup and leaves the files behind.
///  2. The only reaper we had, [_enforceCacheDirectoryBudget], is a BYTE
///     budget, and it returns early at `total <= budgetBytes`. The device's
///     `image_cache_limit_mb` is 1024 while the directory is 225 MB, so it
///     has never once had anything to do. A byte budget cannot collect
///     orphans while it is under budget, which is precisely when orphans
///     accumulate.
///
/// Raising [tvImageCacheMaxObjects] to 3000 makes this grow FASTER, not
/// slower, which is why it is being fixed in the same breath.
///
/// A deleted file that was still wanted is a cache miss the manager
/// re-downloads, so the failure mode here is a re-fetch and never a wrong
/// picture. Files newer than [_orphanGrace] are left alone regardless, so a
/// download in flight is never pulled out from under itself.
@visibleForTesting
Future<int> reapOrphanedCacheFiles({
  required File indexFile,
  required Directory cacheDir,
  required DateTime now,
  Duration grace = _orphanGrace,
}) async {
  if (!await cacheDir.exists()) return 0;

  // A missing or unreadable index means "we know nothing", and deleting the
  // whole cache on that basis would be catastrophic rather than tidy. Do
  // nothing instead.
  final known = <String>{};
  try {
    if (!await indexFile.exists()) return 0;
    final raw = jsonDecode(await indexFile.readAsString());
    final rows = raw is List
        ? raw
        : (raw is Map ? (raw['cacheData'] ?? raw['data'] ?? const []) : const []);
    if (rows is! List || rows.isEmpty) return 0;
    for (final row in rows) {
      if (row is! Map) continue;
      final rel = row['relativePath'];
      if (rel is String && rel.isNotEmpty) known.add(rel);
    }
  } catch (_) {
    return 0;
  }
  if (known.isEmpty) return 0;

  var reaped = 0;
  await for (final entity in cacheDir.list(followLinks: false)) {
    if (entity is! File) continue;
    // relativePath in the index is the bare file name inside the cache dir.
    if (known.contains(entity.uri.pathSegments.last)) continue;
    try {
      final stat = await entity.stat();
      if (now.difference(stat.modified) < grace) continue;
      await entity.delete();
      reaped++;
    } catch (_) {}
  }
  return reaped;
}

/// A file younger than this is left alone even with no index row: it may be a
/// download the manager has not recorded yet.
const Duration _orphanGrace = Duration(hours: 1);

/// Resolves the real locations and reaps. Apple TV only, because that is the
/// only platform using the JSON index this reads.
Future<int> reapOrphanedImageCacheFiles({bool throttle = true}) async {
  if (!PlatformDetection.isAppleTV) return 0;
  const key = _orphanSweepKey;
  if (_sweepingCacheKeys.contains(key)) return 0;
  final now = DateTime.now();
  final last = _lastSweepByCacheKey[key];
  if (throttle && last != null && now.difference(last) < const Duration(hours: 6)) {
    return 0;
  }
  _sweepingCacheKeys.add(key);
  _lastSweepByCacheKey[key] = now;
  try {
    final appCache = await getApplicationCacheDirectory();
    final temp = await getTemporaryDirectory();
    var reaped = 0;
    // The artwork cache, then the channel logos' (same JSON index, same leak).
    for (final key in [DefaultCacheManager.key, channelLogoCacheKey]) {
      reaped += await reapOrphanedCacheFiles(
        indexFile: File('${appCache.path}/$key.json'),
        cacheDir: Directory('${temp.path}/$key'),
        now: now,
      );
    }
    return reaped;
  } catch (_) {
    return 0;
  } finally {
    _sweepingCacheKeys.remove(key);
  }
}

const String _orphanSweepKey = '__orphan_image_cache_sweep__';

// Game artwork has its own fixed budget, so browsing games never displaces
// movie, TV, or music artwork from the user's media cache allocation.
Future<void> enforceImageCacheBudget(
  int budgetBytes, {
  bool throttle = false,
}) async {
  await _enforceCacheDirectoryBudget(
    DefaultCacheManager.key,
    budgetBytes,
    throttle: throttle,
  );
}

Future<void> enforceGameArtworkCacheBudget({bool throttle = false}) =>
    _enforceGameArtworkCacheBudget(throttle: throttle);

const _gameArtworkScopeAccessFileName = '.moonfin-scope-access';
const _gameArtworkBudgetSweepKey = '$gameArtworkCacheKey-budget';
final Map<String, int> _activeGameArtworkScopes = <String, int>{};

/// The user just left but scope is still protected while their in-flight transfers
/// land. Flutter cache manager can't cancel a download, so releasing a scope
/// only stops new work; the writes already issued finish on their own.
final Map<String, DateTime> _coolingGameArtworkScopes = <String, DateTime>{};
const _gameArtworkScopeCooldown = Duration(seconds: 30);

/// Marks a system as actively browsed. Active systems are never evicted by a
/// resume/startup cache sweep, even if the global game-art budget is exceeded.
Future<void> retainGameArtworkCacheScope(String scope) async {
  _activeGameArtworkScopes.update(
    scope,
    (count) => count + 1,
    ifAbsent: () => 1,
  );
  _coolingGameArtworkScopes.remove(scope);
  try {
    final temp = await getTemporaryDirectory();
    final dir = Directory('${temp.path}/${gameArtworkCacheKeyForScope(scope)}');
    await dir.create(recursive: true);
    await File(
      '${dir.path}/$_gameArtworkScopeAccessFileName',
    ).writeAsString('', flush: true);
  } catch (_) {}
}

void releaseGameArtworkCacheScope(String scope) {
  final count = _activeGameArtworkScopes[scope];
  if (count == null || count <= 1) {
    _activeGameArtworkScopes.remove(scope);
    _coolingGameArtworkScopes[scope] = DateTime.now();
  } else {
    _activeGameArtworkScopes[scope] = count - 1;
  }
}

Future<void> _enforceGameArtworkCacheBudget({required bool throttle}) async {
  if (_sweepingCacheKeys.contains(_gameArtworkBudgetSweepKey)) return;
  final now = DateTime.now();
  final lastSweep = _lastSweepByCacheKey[_gameArtworkBudgetSweepKey];
  if (throttle &&
      lastSweep != null &&
      now.difference(lastSweep) < const Duration(minutes: 3)) {
    return;
  }

  _sweepingCacheKeys.add(_gameArtworkBudgetSweepKey);
  _lastSweepByCacheKey[_gameArtworkBudgetSweepKey] = now;
  try {
    _coolingGameArtworkScopes.removeWhere(
      (_, releasedAt) => now.difference(releasedAt) >= _gameArtworkScopeCooldown,
    );
    final temp = await getTemporaryDirectory();
    await evictInactiveGameArtworkCaches(
      temp,
      budgetBytes: gameArtworkCacheBudgetBytes,
      protectedCacheKeys: <String>{
        ..._activeGameArtworkScopes.keys,
        ..._coolingGameArtworkScopes.keys,
      }.map(gameArtworkCacheKeyForScope).toSet(),
    );
  } catch (_) {
  } finally {
    _sweepingCacheKeys.remove(_gameArtworkBudgetSweepKey);
  }
}

/// Evicts whole inactive system caches, least-recently-used first, until the
/// game-art budget is met: dropping a scope entire avoids puncturing an
/// in-progress browse with scattered missing artwork. Public for filesystem
/// tests; callers keep a just-left scope in protectedCacheKeys for a cooldown.
Future<List<String>> evictInactiveGameArtworkCaches(
  Directory temporaryDirectory, {
  required int budgetBytes,
  required Set<String> protectedCacheKeys,
}) async {
  if (budgetBytes <= 0 || !await temporaryDirectory.exists()) return const [];
  final caches = <_GameArtworkCacheDirectory>[];
  await for (final entity in temporaryDirectory.list(followLinks: false)) {
    if (entity is! Directory ||
        !isGameArtworkCacheDirectoryName(_directoryName(entity))) {
      continue;
    }
    final stats = await _inspectGameArtworkCacheDirectory(entity);
    if (stats != null) caches.add(stats);
  }

  var total = caches.fold<int>(0, (sum, cache) => sum + cache.bytes);
  if (total <= budgetBytes) return const [];

  final target = (budgetBytes * 0.9).round();
  final inactive =
      caches.where((cache) => !protectedCacheKeys.contains(cache.key)).toList()
        ..sort((a, b) => a.lastUsed.compareTo(b.lastUsed));

  final evicted = <String>[];
  for (final cache in inactive) {
    if (total <= target) break;
    try {
      final clearedLiveManager = await clearLiveGameArtworkCache(cache.key);
      if (clearedLiveManager) {
        // Keep the manager's metadata database intact; only remove our access
        // marker so the empty directory no longer represents retained artwork.
        final accessFile = File(
          '${cache.directory.path}/$_gameArtworkScopeAccessFileName',
        );
        if (await accessFile.exists()) await accessFile.delete();
      } else {
        await cache.directory.delete(recursive: true);
      }
      total -= cache.bytes;
      evicted.add(cache.key);
    } catch (_) {}
  }
  return evicted;
}

class _GameArtworkCacheDirectory {
  const _GameArtworkCacheDirectory({
    required this.directory,
    required this.key,
    required this.bytes,
    required this.lastUsed,
  });

  final Directory directory;
  final String key;
  final int bytes;
  final DateTime lastUsed;
}

Future<_GameArtworkCacheDirectory?> _inspectGameArtworkCacheDirectory(
  Directory directory,
) async {
  try {
    var bytes = 0;
    DateTime? lastUsed;
    final accessFile = File(
      '${directory.path}/$_gameArtworkScopeAccessFileName',
    );
    if (await accessFile.exists()) {
      lastUsed = (await accessFile.stat()).modified;
    }
    await for (final entity in directory.list(
      recursive: true,
      followLinks: false,
    )) {
      if (entity is! File) continue;
      final stat = await entity.stat();
      if (!entity.path.endsWith(_gameArtworkScopeAccessFileName)) {
        bytes += stat.size;
      }
    }
    final directoryStat = await directory.stat();
    return _GameArtworkCacheDirectory(
      directory: directory,
      key: _directoryName(directory),
      bytes: bytes,
      lastUsed: lastUsed ?? directoryStat.modified,
    );
  } catch (_) {
    return null;
  }
}

String _directoryName(Directory directory) {
  final path = directory.path;
  final separatorIndex = path.lastIndexOf(Platform.pathSeparator);
  return separatorIndex == -1 ? path : path.substring(separatorIndex + 1);
}

// A missing file is a cache miss the manager re-downloads, so deleting it
// directly is safe. Best effort only, so a failure never blocks the UI.
Future<void> _enforceCacheDirectoryBudget(
  String cacheKey,
  int budgetBytes, {
  required bool throttle,
}) async {
  if (budgetBytes <= 0 || _sweepingCacheKeys.contains(cacheKey)) return;
  final now = DateTime.now();
  final lastSweep = _lastSweepByCacheKey[cacheKey];
  if (throttle &&
      lastSweep != null &&
      now.difference(lastSweep) < const Duration(minutes: 3)) {
    return;
  }
  _sweepingCacheKeys.add(cacheKey);
  _lastSweepByCacheKey[cacheKey] = now;
  try {
    final temp = await getTemporaryDirectory();
    final entries = <({File file, int size, DateTime modified})>[];
    var total = 0;
    final dir = Directory('${temp.path}/$cacheKey');
    if (!await dir.exists()) return;
    await for (final entity in dir.list(followLinks: false)) {
      if (entity is! File) continue;
      try {
        final stat = await entity.stat();
        total += stat.size;
        entries.add((file: entity, size: stat.size, modified: stat.modified));
      } catch (_) {}
    }
    if (total <= budgetBytes) return;

    entries.sort((a, b) => a.modified.compareTo(b.modified));
    final target = (budgetBytes * 0.9).round();
    for (final entry in entries) {
      if (total <= target) break;
      if (now.difference(entry.modified) < const Duration(seconds: 30)) {
        continue;
      }
      try {
        await entry.file.delete();
        total -= entry.size;
      } catch (_) {}
    }
  } catch (_) {
  } finally {
    _sweepingCacheKeys.remove(cacheKey);
  }
}

/// Empties every image cache the app owns.
///
/// The four steps below shared one try/catch until 2026-09-20. That made the
/// whole thing all-or-nothing on its first step: one cache manager failing to
/// open its metadata database threw before the game-artwork sweep ever ran,
/// so up to the full 150 MB game-art budget plus the retro artwork cache
/// stayed on disk while Settings still reported the cache cleared. Found by
/// game_artwork_scope_sweep_test, which never saw its orphaned directory
/// deleted. Each step is now independently best effort: clearing what we can
/// beats clearing nothing.
Future<void> clearImageDiskCache() async {
  await _bestEffort(
    () => CachedNetworkImageProvider.defaultCacheManager.emptyCache(),
  );
  await _bestEffort(() async => channelLogoCacheManager?.emptyCache());
  await _clearGameArtworkCacheDirectories();
  await _bestEffort(() => gameSystemArtworkCacheManager.emptyCache());
  await _bestEffort(() async {
    final retroArtworkCacheDir = await defaultRetroArtworkDiskCacheDirectory();
    if (await retroArtworkCacheDir.exists()) {
      await retroArtworkCacheDir.delete(recursive: true);
    }
  });
}

Future<void> _clearGameArtworkCacheDirectories() async {
  final List<FileSystemEntity> entities;
  try {
    final temp = await getTemporaryDirectory();
    // Read the listing out before deleting anything: the loop removes
    // directories from the directory it would otherwise still be streaming.
    entities = await temp.list(followLinks: false).toList();
  } catch (_) {
    return;
  }
  for (final entity in entities) {
    if (entity is! Directory) continue;
    final cacheKey = _directoryName(entity);
    if (!isGameArtworkCacheDirectoryName(cacheKey)) continue;
    // Per directory, so one locked or unreadable system cache does not cost
    // the user every other system's space too. A throw out of
    // clearLiveGameArtworkCache means a manager is registered but could not
    // empty itself, so it is still live and the directory still must not be
    // deleted under it: skipping is the right answer, not a fallback.
    await _bestEffort(() async {
      if (await clearLiveGameArtworkCache(cacheKey)) return;
      await entity.delete(recursive: true);
    });
  }
}

/// The user asked for disk space back. One store refusing is not a reason to
/// skip the next one, and there is no failure path to report it on.
Future<void> _bestEffort(Future<void> Function() step) async {
  try {
    await step();
  } catch (_) {}
}

/// The client every artwork request goes through.
///
/// A grid asks for dozens of images at once, and with no bound this opened a
/// connection per image and waited for the system to give up on each one that
/// hung. That is what fails on a link that drops connection attempts while the
/// API calls beside it, which are bounded, succeed.
@visibleForTesting
HttpClient buildImageHttpClient() => HttpClient()
  ..maxConnectionsPerHost = imageRequestSlots
  ..connectionTimeout = const Duration(seconds: 8)
  // dart:io reuses a pooled connection without checking it is still open, so
  // the longer one is held the better the odds the peer let go of it in the
  // meantime. Two minutes covered a whole browse, and a stale one there stalls
  // every image rather than one request.
  ..idleTimeout = const Duration(seconds: 15);

/// Artwork shares the link with the API calls, so it takes the smaller share.
const imageRequestSlots = 4;

/// What a device short on memory fetches at once. Halving the burst halves how
/// many encoded images are in flight while their neighbours decode. Two rather
/// than one, because a single slot puts every stalled fetch in front of the
/// whole grid and trades the crash for a wait.
const reducedImageRequestSlots = 2;

int imageRequestSlotsFor(DevicePerformanceTier tier) => switch (tier) {
  DevicePerformanceTier.standard => imageRequestSlots,
  DevicePerformanceTier.reduced => reducedImageRequestSlots,
};

/// The service every artwork request goes through.
///
/// Images fetch through the cache manager's own client rather than Dio, so
/// this is the one place they can pick up the server User-Agent. Without it a
/// proxy that filters on the agent blocks every image while API calls still
/// succeed.
///
/// It admits no more at once than [buildImageHttpClient] will connect. Letting
/// more through leaves the rest in a queue inside dart:io that nothing times
/// out, where the cache manager's own queue is drained every time a fetch
/// finishes.
BoundedImageFileService buildImageFileService({
  DevicePerformanceTier tier = DevicePerformanceTier.standard,
}) => BoundedImageFileService(
  _ServerUserAgentHttpClient(IOClient(buildImageHttpClient())),
  concurrentFetches: imageRequestSlotsFor(tier),
);

class _ServerUserAgentHttpClient extends http.BaseClient {
  _ServerUserAgentHttpClient(this._inner);

  final http.Client _inner;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) {
    request.headers['User-Agent'] = serverUserAgent;
    // Redirects by hand for a plain fetch, so an artwork request's
    // Authorization (server_image_auth.dart) never follows a Location to
    // another origin; dart:io keeps it on any subdomain (privacy audit
    // 2026-11-15). A request with a body is not artwork and goes as it was.
    final method = request.method.toUpperCase();
    if (request is http.Request &&
        request.bodyBytes.isEmpty &&
        (method == 'GET' || method == 'HEAD')) {
      return sendWithScopedRedirects(
        _inner,
        method,
        request.url,
        headers: request.headers,
        maxRedirects: request.followRedirects ? request.maxRedirects : 0,
      );
    }
    return _inner.send(request);
  }
}
