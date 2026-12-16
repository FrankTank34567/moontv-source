import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart' show mapEquals, setEquals;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../demo/demo_mode.dart';
import '../../ui/navigation/destinations.dart';
import '../../ui/screens/home/start_watching_row.dart'
    show
        StartWatchingKind,
        startWatchingChannelId,
        startWatchingChannelLabel,
        startWatchingEndTime,
        startWatchingKindOf,
        startWatchingStartTime;
import '../../ui/screens/home/new_for_you_row.dart'
    show isRecordingCard, kNewForYouRowTitle;
import '../../ui/screens/home/your_team_cards.dart'
    show isRecordedTeamCard, kYourTeamAiredAtKey;
import '../../util/game_card_art.dart' show isGameItem, isServerMarkedGame;
import '../../util/platform_detection.dart';
import '../../util/sports_game_title.dart';
import '../models/aggregated_item.dart';
import '../models/home_row.dart';
import '../models/sports_recordings.dart' show recordingAiringStartFromPath;
import '../models/team_matchup_art.dart';
import 'live_sports.dart';
import 'topshelf_art.dart';
import 'topshelf_feeds.dart';
import 'topshelf_freshness.dart';
import 'topshelf_link.dart';

/// One shelf section, resolved from the home rows before any payload is built.
class _SectionSpec {
  const _SectionSpec({
    required this.id,
    required this.title,
    required this.items,
    required this.ttl,
    this.live = false,
    this.withProgress = false,
    this.watching = false,
    this.maxAge,
    this.libraryIds = const {},
  });

  final String id;
  final String title;
  final List<AggregatedItem> items;

  /// How long past the write this section's entries are still worth
  /// advertising. See [TopShelfService._volatileTtl].
  final Duration ttl;

  /// Continue Watching / Up next: the section that always keeps one entry
  /// (`topshelf_freshness.dart`, rule 5) and is never the section cut.
  final bool watching;

  /// The section's own age limit ([TopShelfFreshnessRules]), measured from
  /// when its entry was last played ([watching]) or added; null for none.
  final Duration? maxAge;

  /// Entries from the library rows, which keep the library's longer time to
  /// live inside a section that mixes them with recordings.
  final Set<String> libraryIds;

  /// Items are live airings: they carry an expiry and tune a channel rather
  /// than opening a detail screen.
  final bool live;

  /// Items carry resume progress worth drawing as a bar on the tile.
  final bool withProgress;
}

/// Bridges the Apple TV Top Shelf extension: writes a cached snapshot of the
/// home content into the shared App Group container (consumed by the
/// MoonfinTopShelf extension) and routes the `moonfin://` deep links the shelf
/// emits back into the app.
///
/// The extension is a separate process with no login, no client and no network
/// of its own: it can only read what the app last wrote. It cannot ask the
/// server whether an item still exists, so everything it shows is as old as
/// the last time the app ran. That is the whole of this bug. The answer is
/// therefore expiry, not validation: the payload carries `generatedAt`, a
/// snapshot-level `expiresAt`, and a per-item `expiresAt` (a live airing's
/// broadcast end) or `ttlSeconds`, and the extension drops anything past its
/// date rather than advertising something that may have been deleted. A
/// periodic re-publish, a write when the app goes to the background, and an
/// immediate prune after a deletion keep it honest while the app is alive.
class TopShelfService {
  factory TopShelfService() => _instance;
  TopShelfService._();
  static final TopShelfService _instance = TopShelfService._();

  static const _channel = MethodChannel('moonfin/appletv_topshelf');

  /// Cap on what reaches the extension. It runs under a tight memory and time
  /// budget and fetches every image it shows, so the payload stays small.
  static const _maxSections = 5;
  static const _maxItemsPerSection = 12;
  static const _maxItems = 36;

  static const _debounceDelay = Duration(seconds: 2);

  /// Re-publishes so an airing that has ended drops off the shelf even when
  /// home has not reloaded, and re-reads the live sports, the new recordings
  /// and CALM! ([TopShelfFeeds], each held about a quarter of an hour), so
  /// a guide change reaches the shelf while the app runs.
  static const _refreshInterval = Duration(minutes: 10);

  /// How long the personal rows stay advertisable after the snapshot was
  /// written. Continue Watching, Next Up and Recordings are the rows that go
  /// wrong: a recording deleted on the server is gone the same day, and a
  /// resume position a day old is no longer where the viewer is. A day is
  /// generous for them; a week is a lie.
  static const _volatileTtl = Duration(hours: 24);

  /// Library rows (Latest) age far more slowly: a film added on Friday is
  /// still a reasonable thing to offer on Sunday. Still finite, because it can
  /// be deleted too.
  static const _libraryTtl = Duration(hours: 72);

  /// The whole snapshot's ceiling, and the value written as the payload's own
  /// `expiresAt`. Nothing on the shelf may outlive the longest section.
  static const _snapshotTtl = _libraryTtl;

  /// An unchanged shelf is not rewritten every [_refreshInterval], because
  /// every write wakes the extension. It is rewritten at least this often
  /// anyway, so `generatedAt` cannot drift far enough behind for a still-valid
  /// entry to expire underneath a running app.
  static const _restampInterval = Duration(hours: 1);

  /// The shelf layout the extension renders.
  ///
  /// `carousel` cycles one full-bleed hero image at a time with the summary,
  /// genre, duration and media badges beside it — the richest thing the Top
  /// Shelf can show, and what a focused app tile is expected to preview.
  /// `sectioned` instead puts labelled rows (Continue Watching / On Now /
  /// Recordings / Latest) on the shelf: more titles at once, and the only
  /// layout that can draw a resume bar, but no room for any of the detail.
  /// Both are implemented on the extension side; flipping this constant is the
  /// whole switch.
  //
  // `sectioned`, decided by the owner on 2026-09-12 after both were described.
  // For this audience the shelf's job is orientation, not showmanship: labelled
  // rows read as "here is what you were watching, here is what is on now", the
  // way a TiVo's Now Playing list did, and the sectioned layout is the only one
  // that can draw the resume bar under an episode. The carousel's one big image
  // with a synopsis is handsome and tells a viewer less at a glance.
  static const _style = 'sectioned';

  // A sectioned 16:9 tile, at the size Apple asks for. Apple, Human Interface
  // Guidelines, Top Shelf, sectioned content row, 16:9: "Actual size 908x512
  // pt (908x512 px @1x, 1816x1024 px @2x)"; focused, "852x479 pt".
  // https://developer.apple.com/design/human-interface-guidelines/top-shelf
  // This used to ask for 640 and 1280, on the reading that tvOS draws the
  // tile near 308x173 pt; a 1280 image on the 4K box was then enlarged about
  // 1.4x when focused (audit F2, 2026-09-25). The server resizes on request
  // and the cache holds URLs, so the larger picture is fetched by tvOS alone.
  static const _hdtvWidth1x = 908;
  static const _hdtvWidth2x = 1816;
  // A sectioned poster (2:3) tile: "Actual size 404x608 pt (404x608 px @1x,
  // 808x1216 px @2x)", same page. Every shelf row is posters since the owner,
  // 2026-11-30: "let's change the top shelf to the version with more,
  // smaller, vertical cards". The 16:9 widths stay for a tile's landscape
  // fallback and the carousel.
  static const _posterWidth1x = 404;
  static const _posterWidth2x = 808;
  // A carousel image is full shelf width: 1920x720 at 1x, 3840x1440 at 2x.
  static const _carouselWidth1x = 1920;
  static const _carouselWidth2x = 3840;

  Timer? _debounce;
  Timer? _refresh;
  Timer? _boundary;
  List<HomeRow> _lastRows = const [];

  /// What the shelf shows besides the home rows: the live sports, the new
  /// recordings and CALM!, for one profile. See [updateFeeds].
  TopShelfFeedsSnapshot _feeds = TopShelfFeedsSnapshot.empty;

  /// Matchup picture file names by game id, for the games that have one in
  /// the App Group container ([TopShelfArt]).
  Map<String, String> _artFiles = const {};

  /// The generated posters ([TopShelfPosterSeed]) the last snapshot asked
  /// for, and the names of those known to be in the container.
  List<TopShelfPosterSeed> _posterSeeds = const [];
  Set<String> _posterFiles = const {};

  /// Every change to the pictures in the container runs one at a time: each
  /// run keeps only what it knows is wanted, so two at once could remove
  /// each other's new files.
  Future<void> _artChain = Future<void>.value();

  Future<void> _serialArt(Future<void> Function() run) {
    final next = _artChain.then((_) => run());
    _artChain = next.catchError((Object _) {});
    return next;
  }
  bool _use24Hour = false;
  String? _lastSignature;
  DateTime? _lastWriteAt;
  _TopShelfLifecycleObserver? _lifecycle;

  /// Schedules a Top Shelf cache refresh, coalescing the rapid successive
  /// calls a single home load produces into one write.
  void update(List<HomeRow> rows) {
    if (!PlatformDetection.isAppleTV) return;
    _lastRows = List<HomeRow>.unmodifiable(rows);
    _scheduleWrite();
  }

  /// Hands the shelf the live sports, the new recordings and CALM! for the
  /// signed-in profile ([TopShelfFeeds.load]).
  ///
  /// the owner, 2026-10-17: "ensure live sports are first". The live sports are the
  /// whole list for the next half day, not only what is on now: a game three
  /// hours out is exactly what the extension needs to know about, because it
  /// picks by the clock when tvOS asks, usually with the app closed. See
  /// `TopShelfTeamGames.swift`.
  void updateFeeds(TopShelfFeedsSnapshot feeds, {required bool use24Hour}) {
    if (!PlatformDetection.isAppleTV) return;
    _feeds = feeds;
    _use24Hour = use24Hour;
    _scheduleWrite();
    unawaited(_ensureArt(feeds));
  }

  /// Reads the feeds again (each held for its own freshness, so this is
  /// cheap when nothing is due) and writes. Never throws.
  Future<void> refreshFeeds({bool force = false}) async {
    if (!PlatformDetection.isAppleTV) return;
    try {
      final feeds = await TopShelfFeeds.instance.load(force: force);
      if (feeds == null) return;
      // Nothing to say before or after: nothing to write, and no timer.
      if (feeds.isEmpty && _feeds.isEmpty) {
        _feeds = feeds;
        return;
      }
      _feeds = feeds;
      _use24Hour = TopShelfFeeds.instance.use24Hour();
      _scheduleWrite();
      await _ensureArt(feeds);
    } catch (_) {}
  }

  void _scheduleWrite() {
    _debounce?.cancel();
    _debounce = Timer(_debounceDelay, () => unawaited(_writeCache(_lastRows)));
    _refresh ??= Timer.periodic(_refreshInterval, (_) async {
      await refreshFeeds();
      await _writeCache(_lastRows);
    });
  }

  /// Draws the matchup picture of every live sports game that is about to
  /// be listed and does not have one yet, and removes the ones no game
  /// needs. Never throws; a picture that cannot be drawn leaves the tile on
  /// its channel's picture.
  Future<void> _ensureArt(TopShelfFeedsSnapshot feeds) =>
      _serialArt(() => _syncArt(feeds));

  /// Draws what is missing and removes what nothing wants: the matchups of
  /// [feeds]' games when given (their logos come over the network), else the
  /// matchups already known are kept as they are; and the generated posters
  /// of the last snapshot ([_posterSeeds]), drawn here with no network at
  /// all. Never throws.
  Future<void> _syncArt([TopShelfFeedsSnapshot? feeds]) async {
    try {
      final present = <String>{
        ...?(await _channel.invokeListMethod<String>('listArt')),
      };
      final files = <String, Uint8List>{};
      Map<String, String> known = _artFiles;
      if (feeds != null) {
        known = await _drawMatchups(feeds, present, files);
      }
      final posters = <String>{};
      for (final seed in _posterSeeds) {
        if (posters.length + known.length >= TopShelfArt.maxFilesInAll) break;
        final name = seed.fileName;
        if (present.contains(name) || files.containsKey(name)) {
          posters.add(name);
          continue;
        }
        final png = await TopShelfArt.renderPoster(seed);
        if (png == null) continue;
        files[name] = png;
        posters.add(name);
      }
      await _channel.invokeMethod('writeArt', {
        'files': files,
        'keep': {...known.values, ...posters}.toList(),
      });
      final changed =
          !mapEquals(known, _artFiles) || !setEquals(posters, _posterFiles);
      _artFiles = Map.unmodifiable(known);
      _posterFiles = Set.unmodifiable(posters);
      if (changed && feeds != null) _scheduleWrite();
    } catch (_) {}
  }

  /// The 2:3 matchup picture of every followed game about to be listed, by
  /// game id: the ones already in [present], and the ones drawn into
  /// [files].
  Future<Map<String, String>> _drawMatchups(
    TopShelfFeedsSnapshot feeds,
    Set<String> present,
    Map<String, Uint8List> files,
  ) async {
    final wanted = <String, (String, TeamMatchupArt)>{};
    for (final g in liveSportsTakeover(feeds.liveSports).take(kLiveSportsMaxListed)) {
      final art = teamMatchupArtOf(g);
      if (art == null || art.sides.length < 2) continue;
      wanted[g.id] = (TopShelfArt.fileNameFor(art, poster: true), art);
      if (wanted.length >= TopShelfArt.maxFiles) break;
    }
    final known = <String, String>{};
    final client = GetIt.instance.isRegistered<MediaServerClient>()
        ? GetIt.instance<MediaServerClient>()
        : null;
    for (final MapEntry(key: id, value: (name, art)) in wanted.entries) {
      if (present.contains(name) || files.containsKey(name)) {
        known[id] = name;
        continue;
      }
      final logos = client == null
          ? const <int, Never>{}
          : await TopShelfArt.fetchLogos(
              art,
              baseUrl: client.baseUrl,
              accessToken: client.accessToken,
            );
      final png = await TopShelfArt.render(
        art,
        logos: logos,
        pixelsWide: TopShelfArt.posterWidth,
        pixelsHigh: TopShelfArt.posterHeight,
      );
      for (final image in logos.values) {
        image.dispose();
      }
      if (png == null) continue;
      files[name] = png;
      known[id] = name;
    }
    return known;
  }

  bool get _hasAnythingToWrite =>
      _lastRows.isNotEmpty || !_feeds.isEmpty;

  /// What [updateFeeds] last handed over, for tests.
  @visibleForTesting
  TopShelfFeedsSnapshot get feedsForTest => _feeds;

  /// Writes the pending snapshot straight away instead of waiting out the
  /// debounce or the ten minute timer.
  ///
  /// Called when the app is about to stop running, which is the single most
  /// valuable moment to write: the shelf the viewer sees tomorrow is whatever
  /// was true the last time they put the remote down. Forced, so the
  /// `generatedAt` stamp is refreshed even when nothing in the shelf changed.
  void flush() {
    if (!PlatformDetection.isAppleTV) return;
    _debounce?.cancel();
    _debounce = null;
    if (!_hasAnythingToWrite) return;
    unawaited(_writeCache(_lastRows, force: true));
  }

  /// Writes now and waits for the write, for a background refresh
  /// (`background_refresh_service.dart`) that must answer inside the system's
  /// time limit. Reads the feeds first (bounded, so a slow server cannot
  /// cost the write). Forced like [flush]. True when there were rows to
  /// write.
  Future<bool> writeNow() async {
    if (!PlatformDetection.isAppleTV) return false;
    _debounce?.cancel();
    _debounce = null;
    try {
      // Usually already held: `settleForTopShelf` read them in its budget.
      await refreshFeeds().timeout(const Duration(seconds: 8));
    } catch (_) {}
    if (!_hasAnythingToWrite) return false;
    await _writeCache(_lastRows, force: true);
    return true;
  }

  /// Re-publishes on the app lifecycle transitions that matter, so the cache
  /// is not written only from the home screen.
  ///
  /// Safe to call more than once; only the first call installs anything.
  void attachLifecycle() {
    if (!PlatformDetection.isAppleTV) return;
    if (_lifecycle != null) return;
    final observer = _TopShelfLifecycleObserver(this);
    _lifecycle = observer;
    WidgetsBinding.instance.addObserver(observer);
  }

  /// Drops [itemIds] from the shelf immediately, for something the app knows
  /// has gone: a deleted item, a deleted recording.
  ///
  /// Prunes both the rows held here (so the next ordinary write cannot put it
  /// back) and the file itself (which may have been written in an earlier
  /// session, before this one ever loaded home).
  Future<void> forgetItems(Iterable<String?> itemIds) async {
    if (!PlatformDetection.isAppleTV) return;
    final ids = <String>{
      for (final id in itemIds)
        if (id != null && id.isNotEmpty) id,
    };
    if (ids.isEmpty) return;

    if (_lastRows.isNotEmpty) {
      _lastRows = List<HomeRow>.unmodifiable([
        for (final row in _lastRows)
          row.copyWith(
            items: [
              for (final item in row.items)
                if (!ids.contains(item.id)) item,
            ],
          ),
      ]);
    }
    // The next write must go through even if what is left looks unchanged.
    _lastSignature = null;

    try {
      await _channel.invokeMethod('forgetItems', {'ids': ids.toList()});
    } catch (_) {}
  }

  /// Forgets every row and feed and empties the shelf, for leaving the demo:
  /// nothing the sample household put on the shelf may outlive it. Never
  /// throws.
  Future<void> clear() async {
    _debounce?.cancel();
    _debounce = null;
    _refresh?.cancel();
    _refresh = null;
    _boundary?.cancel();
    _boundary = null;
    _lastRows = const [];
    _feeds = TopShelfFeedsSnapshot.empty;
    _artFiles = const {};
    _posterSeeds = const [];
    _posterFiles = const {};
    _lastSignature = null;
    _lastWriteAt = null;
    if (!PlatformDetection.isAppleTV) return;
    try {
      await _channel.invokeMethod('clearCache');
    } catch (_) {}
  }

  void dispose() {
    _debounce?.cancel();
    _debounce = null;
    _refresh?.cancel();
    _refresh = null;
    _boundary?.cancel();
    _boundary = null;
    final observer = _lifecycle;
    if (observer != null) {
      WidgetsBinding.instance.removeObserver(observer);
      _lifecycle = null;
    }
  }

  Future<void> _writeCache(List<HomeRow> rows, {bool force = false}) async {
    // Never in the demo. Its pictures and links name the demo's loopback
    // server, which stops when the app leaves the screen, so the shelf would
    // show empty tiles that open nothing (first simulator run, 2026-11-09:
    // topshelf_cache.json held http://127.0.0.1:<port>/... images). With no
    // cache the shelf shows the app's own Top Shelf art.
    if (DemoMode.instance.isActive) {
      if (_lastSignature != null) {
        _lastSignature = null;
        _lastWriteAt = null;
        try {
          await _channel.invokeMethod('clearCache');
        } catch (_) {}
      }
      return;
    }
    try {
      final now = DateTime.now();
      final client = GetIt.instance<MediaServerClient>();
      // A profile's feeds are never written for another: a kids profile
      // signed in after an adult one gets none of the adult's games until
      // its own are read.
      final feeds = _feeds.userId == client.userId
          ? _feeds
          : TopShelfFeedsSnapshot.empty;
      Map<String, dynamic>? build(List<TopShelfPosterSeed> seeds) =>
          buildCachePayload(
            rows: rows,
            imageApi: client.imageApi,
            now: now,
            feeds: feeds,
            use24Hour: _use24Hour,
            artFiles: _artFiles,
            posterFiles: _posterFiles,
            postersNeeded: seeds,
            userId: client.userId,
          );
      final seeds = <TopShelfPosterSeed>[];
      var payload = build(seeds);
      // A tile with no poster of its own points at a generated one, which
      // is drawn (locally, no network) BEFORE the snapshot is written, so
      // the shelf never shows a tile whose picture is still to come. Posters
      // nothing asks for any more are removed in the same pass.
      final wanted = {for (final s in seeds) s.fileName};
      final had = {for (final s in _posterSeeds) s.fileName};
      if (!setEquals(wanted, had) || !_posterFiles.containsAll(wanted)) {
        _posterSeeds = List.unmodifiable(seeds);
        try {
          await _serialArt(_syncArt).timeout(const Duration(seconds: 10));
        } catch (_) {}
        payload = build(<TopShelfPosterSeed>[]);
      }
      _scheduleBoundaryWrite(payload, now);

      if (payload == null) {
        if (_lastSignature == null && !force) return;
        _lastSignature = null;
        _lastWriteAt = null;
        await _channel.invokeMethod('clearCache');
        return;
      }

      // Every write pings TVTopShelfContentProvider.topShelfContentDidChange(),
      // which wakes the extension. `generatedAt` is deliberately left out of
      // the signature so an unchanged shelf does not wake it every ten minutes
      // -- and neither are the per-item TTLs, which are constants per section
      // rather than timestamps, precisely so they do not defeat this. An
      // unchanged shelf is still rewritten once an hour so its stamp cannot
      // age out from under a running app.
      //
      // The live sports are in the signature, and so is which of them is on
      // the shelf at this minute, so the ten minute re-publish also wakes the
      // extension when a game comes inside its window, starts or ends, and a
      // guide change (a game moved, added, dropped) is a new snapshot.
      final signature = jsonEncode({
        'sections': payload['sections'],
        'liveSports': payload['liveSports'],
        'use24Hour': payload['use24Hour'],
        'onShelf': [
          for (final e in _liveSportsOnShelfAt(payload, now))
            '${e['id']}@${_isOnAt(e, now) ? 'on' : 'soon'}',
        ],
      });
      final lastWriteAt = _lastWriteAt;
      final overdue =
          lastWriteAt == null || now.difference(lastWriteAt) >= _restampInterval;
      if (!force && !overdue && signature == _lastSignature) return;
      _lastSignature = signature;
      _lastWriteAt = now;

      await _channel.invokeMethod('writeCache', payload);
    } catch (_) {}
  }

  /// While the app is running, rewrites the shelf the moment a live sports
  /// game comes inside its window, starts, or ends, so tvOS is told the
  /// shelf changed at that minute and not up to ten minutes later. A running
  /// app is the only thing that can tell it; when the app is not running the
  /// extension still chooses by the clock whenever it is asked.
  void _scheduleBoundaryWrite(Map<String, dynamic>? payload, DateTime now) {
    _boundary?.cancel();
    _boundary = null;
    final changes = payload?['changesAt'];
    if (changes is! List || changes.isEmpty) return;
    final nowSeconds = now.millisecondsSinceEpoch ~/ 1000;
    final next = changes.whereType<int>().where((t) => t > nowSeconds);
    if (next.isEmpty) return;
    // A second past the boundary, so the extension's own clock is past it too.
    final wait = Duration(seconds: next.first - nowSeconds + 1);
    _boundary = Timer(wait, () => unawaited(_writeCache(_lastRows, force: true)));
  }

  /// The ids of the snapshot's live sports that are on the shelf at [now]
  /// (inside their window, or on), in the order the extension shows them:
  /// every game on now before any that has not started, each in the order
  /// the app wrote them, at most [kLiveSportsMaxTiles] with a followed
  /// team's game never the one cut. The extension's rule
  /// (`TopShelfLiveSports.onShelf`), stated once more here so the running app
  /// knows when that answer changes; both are pinned to the same cases in
  /// test/fixtures/topshelf_live_sports_cases.json.
  static List<String> liveSportsIdsOnShelfAt(
    Map<String, dynamic>? payload,
    DateTime now,
  ) => [for (final e in _liveSportsOnShelfAt(payload, now)) e['id'] as String];

  static bool _isOnAt(Map<String, dynamic> entry, DateTime now) =>
      now.millisecondsSinceEpoch ~/ 1000 >= (entry['startsAt'] as int);

  static List<Map<String, dynamic>> _liveSportsOnShelfAt(
    Map<String, dynamic>? payload,
    DateTime now,
  ) {
    final raw = payload?['liveSports'];
    if (raw is! List) return const [];
    final listedUntil = payload?['expiresAt'];
    final t = now.millisecondsSinceEpoch ~/ 1000;
    final live = <Map<String, dynamic>>[];
    final soon = <Map<String, dynamic>>[];
    final seen = <String>{};
    for (final entry in raw.whereType<Map<String, dynamic>>()) {
      final id = entry['id'];
      final showFrom = entry['showFrom'];
      final startsAt = entry['startsAt'];
      final endsAt = entry['endsAt'];
      if (id is! String || id.isEmpty) continue;
      if (showFrom is! int || startsAt is! int) continue;
      if (endsAt is! int || endsAt <= startsAt || !seen.add(id)) continue;
      if (listedUntil is int && startsAt > listedUntil) continue;
      if (t < showFrom || t >= endsAt) continue;
      (t >= startsAt ? live : soon).add(entry);
    }
    final ordered = [...live, ...soon];
    if (ordered.length <= kLiveSportsMaxTiles) return ordered;
    final keep = <String>{
      ...ordered
          .where((e) => e['followed'] == true)
          .map((e) => e['id'] as String)
          .take(kLiveSportsMaxTiles),
    };
    for (final e in ordered) {
      if (keep.length >= kLiveSportsMaxTiles) break;
      keep.add(e['id'] as String);
    }
    return [for (final e in ordered) if (keep.contains(e['id'])) e];
  }

  /// The snapshot the extension reads, or null when there is nothing worth
  /// advertising and the cache should be cleared instead.
  ///
  /// Pure: the same rows and the same [now] always give the same payload, and
  /// nothing here touches the channel, the platform or the clock. That is what
  /// lets the expiry policy be tested without an Apple TV, which matters
  /// because the policy is the whole fix for a shelf that outlives its data.
  ///
  /// [rules] are the shelf's age limits (`topshelf_freshness.dart`).
  /// [posterFiles] are the generated posters already in the container: a
  /// tile whose poster is among them points at it (`imageFile`), and every
  /// poster a tile would want is added to [postersNeeded] so the caller can
  /// draw what is missing and write again. [utcOffset] fixes the "local day"
  /// of the sports rule for a test; null is the device's own.
  Map<String, dynamic>? buildCachePayload({
    required List<HomeRow> rows,
    required ImageApi imageApi,
    required DateTime now,
    TopShelfFeedsSnapshot feeds = TopShelfFeedsSnapshot.empty,
    bool use24Hour = false,
    Map<String, String> artFiles = const {},
    TopShelfFreshnessRules rules = TopShelfFreshnessRules.standard,
    Set<String> posterFiles = const {},
    List<TopShelfPosterSeed>? postersNeeded,
    Duration? utcOffset,
    String? userId,
  }) {
    final nowSeconds = now.millisecondsSinceEpoch ~/ 1000;
    final candidates = <Map<String, dynamic>>[];
    for (final spec in _sectionSpecs(rows, feeds, rules)) {
      final items = <Map<String, dynamic>>[];
      for (final item in spec.items) {
        // Room for what the freshness rules will take out below.
        if (items.length >= _maxItemsPerSection * 3) break;
        final payload =
            _itemPayload(item, imageApi, spec, now, posterFiles, userId);
        if (payload == null) continue;
        items.add(payload);
      }
      if (items.isEmpty) continue;
      candidates.add({
        'id': spec.id,
        'title': spec.title,
        // Every shelf row is posters (2:3) since 2026-11-30. An older
        // extension maps the name onto `.poster` as well.
        'imageShape': 'poster',
        'items': items,
        if (spec.watching) 'watching': true,
      });
    }

    // A profile with an age limit gets games only when the server's
    // withheld slots for the whole list were known when it was read: the
    // shelf is drawn outside the app, for whoever is at the television.
    final games = feeds.liveSportsAgeProven
        // Only a followed team's games take over the top row (the owner,
        // 2026-10-24); no followed game, no row.
        ? _liveSportsEntries(
            liveSportsTakeover(feeds.liveSports),
            imageApi,
            now,
            artFiles,
            posterFiles,
            postersNeeded,
            userId,
          )
        : const <Map<String, dynamic>>[];

    // The same rules the extension applies every time tvOS asks, applied
    // now as well, so nothing already past its day or its age is written:
    // a stale game is never in the file at all.
    final fresh = topShelfSectionsAt(
      candidates,
      generatedAt: nowSeconds,
      now: nowSeconds,
      // Which games are up in the live row is the extension's to say, by
      // its clock; it leaves those out of these sections itself.
      maxSections: _maxSections,
      maxItemsPerSection: _maxItemsPerSection,
      utcOffset: utcOffset,
    );
    final sections = <Map<String, dynamic>>[];
    var total = 0;
    for (final section in fresh) {
      if (total >= _maxItems) break;
      final items = <Map<String, dynamic>>[];
      for (final e in (section['items'] as List).cast<Map<String, dynamic>>()
          .take(_maxItems - total)) {
        // Only a tile that is on the shelf asks for its poster to be drawn.
        final seed = e[_posterSeedKey];
        if (seed is TopShelfPosterSeed &&
            postersNeeded != null &&
            !postersNeeded.any((s) => s.fileName == seed.fileName)) {
          postersNeeded.add(seed);
        }
        // A tile with no picture yet (its poster not drawn, no URL to fall
        // back on) waits for the next write, after the drawing.
        final hasPicture = e['imageURL'] != null ||
            e['imageURL2x'] != null ||
            e['imageFile'] != null;
        if (hasPicture) items.add(e);
      }
      if (items.isEmpty) continue;
      total += items.length;
      sections.add({...section, 'items': items});
    }
    for (final section in candidates) {
      for (final e in section['items'] as List) {
        (e as Map<String, dynamic>).remove(_posterSeedKey);
      }
    }

    if (sections.isEmpty && games.isEmpty) return null;

    return <String, dynamic>{
      // 5 since 2026-11-30: poster rows, per-entry broadcast dates and ages,
      // the watching section, generated poster files.
      'version': 5,
      'style': _style,
      'generatedAt': nowSeconds,
      // The snapshot's own date. Past this the extension shows nothing at all
      // rather than a shelf of things that may no longer be there.
      'expiresAt': now.add(_snapshotTtl).millisecondsSinceEpoch ~/ 1000,
      'sections': sections,
      // Absent when no live sports are coming, so such a snapshot is exactly
      // what it was before.
      if (games.isNotEmpty) 'liveSports': games,
      if (games.isNotEmpty) 'liveSportsTitle': kLiveSportsShelfTitle,
      if (games.isNotEmpty) 'use24Hour': use24Hour,
      // Every moment one of those games enters or leaves the shelf, or starts,
      // soonest first. The app's own boundary timer and the background
      // refresh's schedule read this; the extension does not need it.
      if (games.isNotEmpty)
        'changesAt': (<int>{
          for (final g in games) ...[
            g['showFrom'] as int,
            g['startsAt'] as int,
            g['endsAt'] as int,
          ],
        }.where((t) => t > nowSeconds).toList()
          ..sort()),
    };
  }

  /// The live sports the extension chooses from by the clock.
  ///
  /// Every game in [games] (the feed's list, already the profile's: hidden
  /// channels and the age limit applied) that has not ended and starts
  /// inside the snapshot's own lifetime, in their lasting order (start, a
  /// followed team's game, an antenna channel, the channel number, id), one
  /// entry per game (one game on four feeds is the first of them), at most
  /// [kLiveSportsMaxListed]. Each carries:
  ///
  ///  * `showFrom`, `startsAt`, `endsAt`: seconds since the epoch. The game is
  ///    on the shelf from `showFrom` ([kLiveSportsWindow] before its start)
  ///    until `endsAt`.
  ///  * `title`: the matchup in plain words, "Florida at Texas", else the
  ///    programme's own name.
  ///  * `channel`: "N.1 KBBB". The extension words the time itself ("LIVE",
  ///    "7:30 PM", "Tomorrow 1:00 PM") at the moment tvOS asks.
  ///  * `followed`: a followed team's game, never the one the cap cuts.
  ///  * `imageFile`: the app-drawn 2:3 matchup picture in the App Group,
  ///    when one has been drawn ([TopShelfArt]), else a generated poster
  ///    with the game's words ([TopShelfPosterSeed]) once drawn;
  ///    `imageURL`/`imageURL2x` the channel's picture as the last resort.
  ///  * the same deep link as the Home card, which tunes the channel. Nothing
  ///    is tuned before the tile is selected.
  List<Map<String, dynamic>> _liveSportsEntries(
    List<AggregatedItem> games,
    ImageApi imageApi,
    DateTime now,
    Map<String, String> artFiles,
    Set<String> posterFiles,
    List<TopShelfPosterSeed>? postersNeeded,
    String? userId,
  ) {
    if (games.isEmpty) return const [];
    final horizon = now.add(_snapshotTtl);
    final candidates = <(DateTime, AggregatedItem, DateTime)>[];
    for (final item in games) {
      final start = startWatchingStartTime(item);
      final channelId = startWatchingChannelId(item);
      if (item.id.isEmpty || start == null || channelId == null) continue;
      final end =
          startWatchingEndTime(item) ?? start.add(kLiveSportsFallbackLength);
      if (!end.isAfter(now) || !end.isAfter(start)) continue;
      if (!start.isBefore(horizon)) continue;
      candidates.add((start, item, end));
    }
    // The lasting order: as [sortLiveSports] orders games that are all
    // still to come. Which are on now is the extension's to say.
    final ordered = sortLiveSportsLasting([for (final c in candidates) c.$2]);
    final byId = {for (final c in candidates) c.$2.id: c};
    final ids = <String>{};
    final keys = <String>{};
    int seconds(DateTime t) => t.millisecondsSinceEpoch ~/ 1000;
    final listed = [
      for (final item in ordered)
        if (ids.add(item.id) && keys.add(liveSportsGameKey(item))) item,
    ].take(kLiveSportsMaxListed);
    return [
      for (final item in listed)
        _liveSportEntry(
          item,
          byId[item.id]!.$1,
          byId[item.id]!.$3,
          imageApi,
          artFiles[item.id] ??
              _generatedPoster(
                _liveSportPosterSeed(item),
                posterFiles,
                postersNeeded,
              ),
          seconds,
          userId,
        ),
    ];
  }

  /// The words-only poster of a live game with no matchup picture drawn:
  /// the matchup (or the programme's name) and its channel.
  TopShelfPosterSeed _liveSportPosterSeed(AggregatedItem item) {
    final art = teamMatchupArtOf(item);
    final title = (art != null && art.sides.length >= 2)
        ? art.words
        : item.name.trim();
    return TopShelfPosterSeed(
      title: title.isEmpty ? kLiveSportsShelfTitle : title,
      subtitle: startWatchingChannelLabel(item),
    );
  }

  /// [seed]'s file when it is in the container ([posterFiles]), else null;
  /// either way it is added to [postersNeeded], so the caller draws it.
  static String? _generatedPoster(
    TopShelfPosterSeed seed,
    Set<String> posterFiles,
    List<TopShelfPosterSeed>? postersNeeded,
  ) {
    if (postersNeeded != null &&
        !postersNeeded.any((s) => s.fileName == seed.fileName)) {
      postersNeeded.add(seed);
    }
    return posterFiles.contains(seed.fileName) ? seed.fileName : null;
  }

  Map<String, dynamic> _liveSportEntry(
    AggregatedItem item,
    DateTime start,
    DateTime end,
    ImageApi imageApi,
    String? imageFile,
    int Function(DateTime) seconds,
    String? userId,
  ) {
    final channelId = startWatchingChannelId(item)!;
    final channel = startWatchingChannelLabel(item);
    final art = teamMatchupArtOf(item);
    final title = (art != null && art.sides.length >= 2)
        ? art.words
        : item.name.trim();
    const carousel = _style == 'carousel';
    const width1x = carousel ? _carouselWidth1x : _hdtvWidth1x;
    const width2x = carousel ? _carouselWidth2x : _hdtvWidth2x;
    final query = _shelfQuery(
      id: item.id,
      serverId: item.serverId,
      type: 'Program',
      channelId: channelId,
      userId: userId,
    );
    return {
      'id': item.id,
      'title': title,
      'showFrom': seconds(start.subtract(kLiveSportsWindow)),
      'startsAt': seconds(start),
      'endsAt': seconds(end),
      'channel': ?channel,
      if (liveSportIsFollowed(item)) 'followed': true,
      'imageFile': ?imageFile,
      'imageURL': imageApi.getPrimaryImageUrl(channelId, maxWidth: width1x),
      'imageURL2x': imageApi.getPrimaryImageUrl(channelId, maxWidth: width2x),
      'displayURL': 'moonfin://play?$query',
      'playURL': 'moonfin://play?$query',
    };
  }

  /// The query every shelf link carries: enough for [routeForShelfLink] to
  /// land where the Home card would, and [userId], the profile whose shelf
  /// it is, so the tile plays as that profile and no other
  /// (`shelf_link_follower.dart`).
  static String _shelfQuery({
    required String id,
    required String serverId,
    String? type,
    String? channelId,
    String? userId,
  }) => <String>[
    'id=${Uri.encodeQueryComponent(id)}',
    if (serverId.isNotEmpty) 'serverId=${Uri.encodeQueryComponent(serverId)}',
    if (type != null && type.isNotEmpty)
      'type=${Uri.encodeQueryComponent(type)}',
    if (channelId != null && channelId.isNotEmpty)
      'channelId=${Uri.encodeQueryComponent(channelId)}',
    if (userId != null && userId.isNotEmpty)
      'userId=${Uri.encodeQueryComponent(userId)}',
  ].join('&');

  /// Resolves the home rows and the feeds into shelf sections.
  ///
  /// the owner, 2026-11-30: "let's change the top shelf to the version with more,
  /// smaller, vertical cards". Posters fit about twice as many tiles in a
  /// row, so the shelf is now fewer, fuller rows, in the order the owner named on
  /// 2026-10-17 (Continue Watching, New Recordings, On Now, CALM!):
  ///
  ///  * Continue Watching (Home's own title): what the viewer is part way
  ///    through, then Up next. The `watching` section: it always keeps one
  ///    entry and is never the row cut (`topshelf_freshness.dart`).
  ///  * New for you: the new recordings first (finished since Recordings was
  ///    last opened), then what arrived, the Recordings row and the library's
  ///    Latest rows, each once.
  ///  * On Now (Home's own title), with CALM! as its last tile: a game that
  ///    is not a followed team's stays here in its ordinary place.
  ///
  /// The live sports themselves are not a section: the extension chooses
  /// them by the clock (`liveSports`) and puts them in front, after any
  /// emergency alert.
  List<_SectionSpec> _sectionSpecs(
    List<HomeRow> rows, [
    TopShelfFeedsSnapshot feeds = TopShelfFeedsSnapshot.empty,
    TopShelfFreshnessRules rules = TopShelfFreshnessRules.standard,
  ]) {
    List<AggregatedItem> itemsOf(HomeRowType type) => [
      for (final row in rows)
        if (row.rowType == type) ...row.items,
    ];

    String titleOf(HomeRowType type, String fallback) {
      for (final row in rows) {
        if (row.rowType == type && row.title.trim().isNotEmpty) {
          return row.title;
        }
      }
      return fallback;
    }

    final latest = [
      for (final row in rows)
        if (row.rowType == HomeRowType.latestMedia) ...row.items,
    ];

    final specs = <_SectionSpec>[
      _SectionSpec(
        id: 'watching',
        // TODO(l10n): falls back to English only when home has no row title.
        // Home's Continue Watching title, or Up next's when only Up next has
        // anything in it.
        title: itemsOf(HomeRowType.resume).isEmpty &&
                itemsOf(HomeRowType.nextUp).isNotEmpty
            ? titleOf(HomeRowType.nextUp, 'Up next')
            : titleOf(HomeRowType.resume, 'Continue Watching'),
        items: [
          // A followed team's game on now or about to start sits at the
          // front of the merged row on Home; on the shelf it is a Live
          // sports tile.
          for (final item in itemsOf(HomeRowType.resume))
            if (startWatchingKindOf(item) != StartWatchingKind.yourTeam ||
                isRecordedTeamCard(item))
              item,
          ...itemsOf(HomeRowType.nextUp),
        ],
        withProgress: true,
        watching: true,
        maxAge: rules.watchingMaxAge,
        ttl: _volatileTtl,
      ),
      _SectionSpec(
        id: 'newForYou',
        title: kNewForYouRowTitle,
        items: [
          ...feeds.newRecordings,
          // The rest of "New for you": what arrived and what was added.
          for (final row in rows)
            if (row.rowType == HomeRowType.newForYou)
              for (final item in row.items)
                if (!isRecordingCard(row, item)) item,
          // The Recordings row, or the recordings on "New for you"
          // (2026-11-23).
          for (final row in rows)
            for (final item in row.items)
              if (isRecordingCard(row, item)) item,
          ...latest,
        ],
        maxAge: rules.freshMaxAge,
        // A recording can be deleted the same day; a library title ages
        // more slowly.
        ttl: _volatileTtl,
        libraryIds: {for (final item in latest) item.id},
      ),
      _SectionSpec(
        id: 'onNow',
        // TODO(l10n)
        title: titleOf(HomeRowType.liveTvOnNow, 'On Now'),
        // Every game in its ordinary place, by channel and time (the owner,
        // 2026-10-24): only a followed team's game takes over the top, and
        // the extension leaves out of here whatever it put up there. CALM!,
        // a channel always on, is the last tile.
        items: [...itemsOf(HomeRowType.liveTvOnNow), ?feeds.calm],
        live: true,
        // Every airing here carries its own broadcast end, which is always
        // sooner; this is only the backstop for one that arrives without a
        // usable EndDate, and for CALM!.
        ttl: _volatileTtl,
      ),
    ];

    return [
      for (final spec in specs)
        if (spec.items.isNotEmpty) spec,
    ];
  }

  /// Carries a tile's [TopShelfPosterSeed] from [_itemPayload] to
  /// [buildCachePayload], which asks for it only when the tile is kept, and
  /// removes it before anything is written.
  static const String _posterSeedKey = '_posterSeed';

  Map<String, dynamic>? _itemPayload(
    AggregatedItem item,
    ImageApi imageApi,
    _SectionSpec spec,
    DateTime now,
    Set<String> posterFiles,
    String? userId,
  ) {
    final id = item.id;
    if (id.isEmpty) return null;

    final type = item.type;
    final channelId = item.channelId;
    final isProgram = Destinations.isLiveTvProgramType(type);

    // A program's own id carries no media sources; the app tunes its channel
    // instead. One without a channel leads nowhere, so it never reaches the
    // shelf.
    if (isProgram && (channelId == null || channelId.isEmpty)) return null;

    DateTime? expiresAt;
    if (spec.live || isProgram) {
      final end = _parseDate(item.rawData['EndDate']);
      if (end != null) {
        if (!end.isAfter(now)) return null;
        expiresAt = end;
      }
    }

    final query = _shelfQuery(
      id: id,
      serverId: item.serverId,
      type: type,
      channelId: channelId,
      userId: userId,
    );

    // the owner, 2026-11-30: "Sports games should only be recommended until the
    // day of their broadcast." Its broadcast start and end travel with it,
    // and the extension drops it after that local day by its own clock.
    final sport = isTopShelfSport(item);
    final broadcast = sport ? topShelfBroadcastOf(item) : null;
    if (sport && broadcast == null) return null;
    final since = spec.maxAge == null ? null : _sinceOf(item, spec);

    // A poster (2:3) of its own when it has one; else a generated poster
    // (drawn before the snapshot is written); the 16:9 picture is kept as
    // the fallback for the moment before that, so no tile is blank.
    final poster = _posterUrls(item, imageApi);
    final seed = poster == null ? _posterSeedFor(item, spec) : null;
    final imageFile = seed == null
        ? null
        : _generatedPoster(seed, posterFiles, null);
    final images = poster ?? _imageUrls(item, imageApi);
    // Nothing to draw and nothing that can be drawn: never a blank tile. A
    // tile waiting only for its generated poster is kept until
    // [buildCachePayload] has asked for the poster, and left out there.
    if (images.$1 == null && images.$2 == null && seed == null) return null;

    // Select and Play/Pause both play (the owner, 2026-12-06: "They should go
    // straight into playback"): a film or an episode plays from where it
    // was left, a show its next episode, a channel is tuned. What cannot be
    // played opens its page either way (`ShelfLink.parse`).

    // A game draws no bar: one that stops three quarters of the way along
    // says the game ended early (as on Home).
    final progress = spec.withProgress && !sport ? _progressOf(item) : null;
    final ttl = spec.libraryIds.contains(id) ? _libraryTtl : spec.ttl;

    final runtime = item.runTimeTicks;
    final created = item.premiereDate ?? _parseDate(item.rawData['DateCreated']);
    final overview = item.overview?.trim();
    final attributes = _namedAttributes(item, spec);
    final options = _mediaOptions(item);

    return {
      'id': id,
      // A recorded game by the title the server gave it ("Patriots vs.
      // Lions, Sun Nov 15 9:30 AM"), as on Home.
      'title': sportsGameTitle(item.rawData) ?? item.name,
      'contextTitle': _contextTitleFor(item, spec),
      _posterSeedKey: ?seed,
      // `imageURL`/`contentImageURL` are the same 1x URL under both the old and
      // the new extension key names.
      'imageURL': ?images.$1,
      'contentImageURL': ?images.$1,
      'imageURL2x': ?images.$2,
      // A generated poster in the App Group, preferred over the URLs.
      'imageFile': ?imageFile,
      'displayURL': 'moonfin://play?$query',
      'playURL': 'moonfin://play?$query',
      'playbackProgress': ?progress,
      if (expiresAt != null)
        'expiresAt': expiresAt.millisecondsSinceEpoch ~/ 1000,
      // A constant, not a timestamp: the extension adds it to the payload's
      // `generatedAt`. Written this way so an unchanged shelf still produces
      // an unchanged signature and does not wake the extension every refresh.
      if (expiresAt == null) 'ttlSeconds': ttl.inSeconds,
      // The item's own dates, constants too (`topshelf_freshness.dart`).
      if (broadcast != null) ...{
        'sport': true,
        'broadcastStart': broadcast.$1,
        'broadcastEnd': ?broadcast.$2,
      },
      if (since != null) ...{
        'since': since,
        'maxAgeSeconds': spec.maxAge!.inSeconds,
      },
      // Carousel detail. Absent keys simply do not get drawn.
      if (overview != null && overview.isNotEmpty) 'summary': overview,
      if (item.genres.isNotEmpty) 'genre': item.genres.first,
      if (runtime != null && runtime > 0)
        'durationSeconds': runtime / 10000000,
      if (created != null)
        'creationDate': created.millisecondsSinceEpoch ~/ 1000,
      if (options.isNotEmpty) 'mediaOptions': options,
      if (attributes.isNotEmpty) 'namedAttributes': attributes,
    };
  }

  /// When [item] became what its section offers, in seconds since the
  /// epoch, for the section's age limit: last played for Continue Watching
  /// and Up next, added for everything else. Null when the server gave no
  /// date (only the snapshot's time to live applies then).
  static int? _sinceOf(AggregatedItem item, _SectionSpec spec) {
    final raw = item.rawData;
    final userData = raw['UserData'];
    final DateTime? when = spec.watching
        ? _parseDate(userData is Map ? userData['LastPlayedDate'] : null)
        : (_parseDate(raw['DateCreated']) ??
              _parseDate(raw['DateLastMediaAdded']));
    return when == null ? null : when.millisecondsSinceEpoch ~/ 1000;
  }

  /// Types whose Primary picture is a poster by convention, when the server
  /// did not say its shape.
  static const Set<String> _posterTypes = {
    'Movie',
    'Series',
    'BoxSet',
    'Season',
    'Trailer',
  };

  /// [item]'s own 2:3 picture at the poster tile's sizes, or null when it has
  /// none (then a poster is generated). A game takes only its own portrait
  /// card, never its series' league poster (the owner, 2026-11-17: the small
  /// sports cards "should still be the matchup cards"); an episode takes its
  /// show's poster.
  (String?, String?)? _posterUrls(AggregatedItem item, ImageApi imageApi) {
    (String?, String?) primaryOf(String id, String tag) => (
      imageApi.getPrimaryImageUrl(id, maxWidth: _posterWidth1x, tag: tag),
      imageApi.getPrimaryImageUrl(id, maxWidth: _posterWidth2x, tag: tag),
    );
    final primary = item.primaryImageTag;
    final ratio = item.primaryImageAspectRatio;
    final hasPrimary = primary != null && primary.isNotEmpty;
    if (isTopShelfSport(item)) {
      return hasPrimary && ratio != null && ratio < 1
          ? primaryOf(item.id, primary)
          : null;
    }
    if (hasPrimary &&
        (ratio != null ? ratio < 1 : _posterTypes.contains(item.type))) {
      return primaryOf(item.id, primary);
    }
    final seriesId = item.seriesId;
    final seriesTag = item.seriesPrimaryImageTag;
    if (seriesId != null &&
        seriesId.isNotEmpty &&
        seriesTag != null &&
        seriesTag.isNotEmpty) {
      return primaryOf(seriesId, seriesTag);
    }
    return null;
  }

  /// What the generated poster of [item] says: the matchup of a game whose
  /// two sides are known; else the game's own title, the show (with the
  /// episode over it), or the name, with the channel over a live airing.
  TopShelfPosterSeed _posterSeedFor(AggregatedItem item, _SectionSpec spec) {
    final art = teamMatchupArtOf(item);
    if (art != null && art.sides.length >= 2) {
      return TopShelfPosterSeed(title: art.words, art: art);
    }
    final game = sportsGameTitle(item.rawData);
    if (game != null) return TopShelfPosterSeed(title: game);
    final series = item.seriesName?.trim();
    if (item.type == 'Episode' && series != null && series.isNotEmpty) {
      return TopShelfPosterSeed(title: series, subtitle: item.name.trim());
    }
    final name = item.name.trim();
    final isChannel = Destinations.isLiveTvChannelType(item.type);
    return TopShelfPosterSeed(
      title: name.isEmpty ? spec.title : name,
      subtitle: spec.live && !isChannel ? startWatchingChannelLabel(item) : null,
    );
  }

  /// The label/value pairs the carousel prints under the summary. Capped at
  /// three: past that the shelf truncates and none of them are readable.
  List<Map<String, dynamic>> _namedAttributes(
    AggregatedItem item,
    _SectionSpec spec,
  ) {
    final attributes = <Map<String, dynamic>>[];

    void add(String name, String? value) {
      if (attributes.length >= 3) return;
      final trimmed = value?.trim();
      if (trimmed == null || trimmed.isEmpty) return;
      // TODO(l10n): these labels are the shelf's own and are not translated.
      attributes.add({
        'name': name,
        'values': [trimmed],
      });
    }

    if (spec.live) {
      final channel = item.rawData['ChannelName'];
      add('Channel', channel is String ? channel : null);
    }
    if (item.type == 'Episode') {
      add('Series', item.seriesName);
    }
    add('Rated', item.officialRating);
    final year = item.productionYear;
    add('Year', year == null ? null : '$year');
    return attributes;
  }

  /// The badge names the extension maps onto `TVTopShelfCarouselItem
  /// .MediaOptions`.
  ///
  /// Home rows are not fetched with `MediaStreams`, so this is usually empty
  /// and no badges are drawn. It fills in for whatever row does carry stream
  /// detail rather than forcing every home load to ask for it.
  List<String> _mediaOptions(AggregatedItem item) {
    // A set: a title with several audio or subtitle tracks would otherwise
    // repeat a badge, and only the first video stream decides the resolution
    // however the streams happen to be ordered.
    final options = <String>{};
    var sawVideo = false;
    for (final stream in item.mediaStreams) {
      switch (stream['Type']) {
        case 'Video':
          final range = '${stream['VideoRangeType'] ?? stream['VideoRange'] ?? ''}'
              .toUpperCase();
          if (range.contains('DOVI') || range.contains('DOLBY')) {
            options.add('dolbyVision');
          } else if (range.contains('HDR')) {
            options.add('hdr');
          }
          if (sawVideo) continue;
          sawVideo = true;
          final width = _toInt(stream['Width']) ?? 0;
          final height = _toInt(stream['Height']) ?? 0;
          options.add(width >= 3800 || height >= 2000 ? '4k' : 'hd');
        case 'Audio':
          final profile = '${stream['Profile'] ?? ''}'.toUpperCase();
          final codec = '${stream['Codec'] ?? ''}'.toUpperCase();
          if (profile.contains('ATMOS') || codec.contains('ATMOS')) {
            options.add('atmos');
          }
        case 'Subtitle':
          options.add('cc');
      }
    }
    return options.toList();
  }

  static int? _toInt(Object? value) => switch (value) {
    final int v => v,
    final num v => v.toInt(),
    final String v => int.tryParse(v),
    _ => null,
  };

  /// The small line above a tile's title. A live airing names its channel, an
  /// episode names its series, everything else names the section.
  String _contextTitleFor(AggregatedItem item, _SectionSpec spec) {
    if (spec.live) {
      final channel = item.rawData['ChannelName'];
      if (channel is String && channel.trim().isNotEmpty) return channel;
    }
    if (item.type == 'Episode') {
      final subtitle = item.subtitle;
      if (subtitle != null && subtitle.trim().isNotEmpty) return subtitle;
    }
    return spec.title;
  }

  /// Resume fraction in 0..1, or null when there is nothing to draw.
  double? _progressOf(AggregatedItem item) {
    final percentage = item.playedPercentage;
    if (percentage != null && percentage > 0) {
      return (percentage / 100).clamp(0.0, 1.0);
    }
    final position = item.playbackPositionTicks;
    final runtime = item.runTimeTicks;
    if (position == null || runtime == null || runtime <= 0 || position <= 0) {
      return null;
    }
    return (position / runtime).clamp(0.0, 1.0);
  }

  /// The 1x and 2x artwork for a tile, sized for what it will be drawn at. A
  /// sectioned tile is small; only the carousel needs full shelf width.
  (String?, String?) _imageUrls(AggregatedItem item, ImageApi imageApi) {
    const carousel = _style == 'carousel';
    const width1x = carousel ? _carouselWidth1x : _hdtvWidth1x;
    const width2x = carousel ? _carouselWidth2x : _hdtvWidth2x;

    (String, String) wide(String Function(int maxWidth) build) =>
        (build(width1x), build(width2x));

    final id = item.id;

    final thumbTag = item.thumbImageTag;
    if (thumbTag != null && thumbTag.isNotEmpty) {
      return wide(
        (w) => imageApi.getThumbImageUrl(id, maxWidth: w, tag: thumbTag),
      );
    }

    final backdropTags = item.backdropImageTags;
    if (backdropTags.isNotEmpty) {
      return wide(
        (w) =>
            imageApi.getBackdropImageUrl(id, maxWidth: w, tag: backdropTags.first),
      );
    }

    final parentThumbId = item.parentThumbItemId;
    final parentThumbTag = item.parentThumbImageTag;
    if (parentThumbId != null &&
        parentThumbId.isNotEmpty &&
        parentThumbTag != null &&
        parentThumbTag.isNotEmpty) {
      return wide(
        (w) => imageApi.getThumbImageUrl(
          parentThumbId,
          maxWidth: w,
          tag: parentThumbTag,
        ),
      );
    }

    final parentBackdropId = item.parentBackdropItemId;
    final parentBackdropTags = item.parentBackdropImageTags;
    if (item.type != 'Video' &&
        item.type != 'MusicVideo' &&
        parentBackdropId != null &&
        parentBackdropTags.isNotEmpty) {
      // Episodes carry no backdrop of their own and borrow the series one.
      return wide(
        (w) => imageApi.getBackdropImageUrl(
          parentBackdropId,
          maxWidth: w,
          tag: parentBackdropTags.first,
        ),
      );
    }

    final primaryTag = item.primaryImageTag;
    if (primaryTag != null && primaryTag.isNotEmpty) {
      return wide(
        (w) => imageApi.getPrimaryImageUrl(id, maxWidth: w, tag: primaryTag),
      );
    }

    // A live airing with no art of its own falls back to the channel's, which
    // is what the guide would have shown for it.
    final channelId = item.channelId;
    if (channelId != null && channelId.isNotEmpty) {
      return wide((w) => imageApi.getPrimaryImageUrl(channelId, maxWidth: w));
    }

    return (null, null);
  }

  static DateTime? _parseDate(Object? value) =>
      value is String ? DateTime.tryParse(value)?.toLocal() : null;

  /// Starts listening for Top Shelf deep links (and drains any link the app
  /// was cold-launched with), handing each resolved link to [onLink]
  /// (`followShelfLink`, which plays it as its own profile).
  void startDeepLinkListener(void Function(ShelfLink link) onLink) {
    if (!PlatformDetection.isAppleTV) return;
    listenForShelfLinks(_channel, onLink);
  }

  /// The listener itself, on [channel]: `onDeepLink` while the app runs, and
  /// `getInitialDeepLink` once for the link that launched it. Native holds
  /// any link that arrives before this has asked (`TopShelfChannel.swift`),
  /// so a cold launch and a warm one reach [onLink] the same way.
  @visibleForTesting
  static void listenForShelfLinks(
    MethodChannel channel,
    void Function(ShelfLink link) onLink,
  ) {
    void dispatch(String? url, {required bool launch}) {
      if (url == null) return;
      final uri = Uri.tryParse(url);
      if (uri == null) {
        logShelfLink('tile refused (launch=$launch): not a link');
        return;
      }
      final why = ShelfLink.whyRefused(uri);
      if (why != null) {
        logShelfLink('tile refused (launch=$launch, host=${uri.host}): $why');
        return;
      }
      final link = ShelfLink.parse(uri)!;
      logShelfLink('tile arrived (launch=$launch) kind=${link.kind.name}');
      onLink(link);
    }

    channel.setMethodCallHandler((call) async {
      if (call.method == 'onDeepLink') {
        dispatch(call.arguments as String?, launch: false);
      }
      return null;
    });

    () async {
      try {
        dispatch(
          await channel.invokeMethod<String>('getInitialDeepLink'),
          launch: true,
        );
      } catch (_) {}
    }();
  }

  /// Resolves one of the shelf's own `moonfin://` links into an in-app route
  /// ([ShelfLink.parse]): a tile that can play plays, a live airing tunes its
  /// channel, an alert opens its details.
  static String? routeForShelfLink(Uri uri) => ShelfLink.parse(uri)?.route;
}

/// Whether a shelf entry is sport, and so is offered only through the day
/// it airs (the owner, 2026-11-30). Any game the app knows of: a followed team's
/// card, live or recorded; a Live sports tile; anything the guide flags as
/// sport (`IsSports`); and a recorded game, by the server's mark or the
/// guide's rule ([isGameItem]). A sports film from the library (genre
/// "Sport", no league name) is not a game and is not dated by this.
bool isTopShelfSport(AggregatedItem item) {
  final raw = item.rawData;
  if (isRecordedTeamCard(item)) return true;
  if (startWatchingKindOf(item) == StartWatchingKind.yourTeam) return true;
  if (isLiveSportItem(item)) return true;
  if (raw['IsSports'] == true) return true;
  return isServerMarkedGame(raw) || isGameItem(raw);
}

/// When a sports entry's broadcast started and ended, in seconds since the
/// epoch; the end is null when unknown. The start is the game's own airing
/// time on a followed team's recorded card, a programme's start, the DVR's
/// stamp on a recording's file, else when the recording was made (which is
/// when it aired). Null when none is known: such an entry is never shown.
(int, int?)? topShelfBroadcastOf(AggregatedItem item) {
  final raw = item.rawData;
  DateTime? at(Object? v) => v is String ? DateTime.tryParse(v) : null;
  final start = at(raw[kYourTeamAiredAtKey]) ??
      at(raw['StartDate']) ??
      recordingAiringStartFromPath(raw) ??
      at(raw['DateCreated']) ??
      at(raw['PremiereDate']);
  if (start == null) return null;
  var end = at(raw['EndDate']);
  final ticks = item.runTimeTicks;
  if (end == null && ticks != null && ticks > 0) {
    end = start.add(Duration(microseconds: ticks ~/ 10));
  }
  int seconds(DateTime t) => t.millisecondsSinceEpoch ~/ 1000;
  return (
    seconds(start),
    end != null && end.isAfter(start) ? seconds(end) : null,
  );
}

/// Writes the shelf when the app stops being the thing on screen.
///
/// `paused` and `hidden` are the transitions that matter on Apple TV: the
/// viewer has pressed the TV button or opened something else, and the next
/// thing they will see of this app is the Top Shelf. `detached` is included
/// because a termination still gives Flutter one last callback on most runs;
/// when it does not, the ten minute re-publish has already covered it.
class _TopShelfLifecycleObserver with WidgetsBindingObserver {
  _TopShelfLifecycleObserver(this._service);

  final TopShelfService _service;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
      case AppLifecycleState.detached:
        _service.flush();
      case AppLifecycleState.inactive:
      case AppLifecycleState.resumed:
        break;
    }
  }
}
