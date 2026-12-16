import 'dart:async';
import 'dart:convert';

import 'package:get_it/get_it.dart';

import '../../auth/repositories/user_repository.dart';
import '../database/offline_database.dart';
import '../repositories/offline_repository.dart';
import '../services/download_visibility.dart';

/// One completed download with its parsed (and live-position-merged) server
/// metadata.
class OfflineEntry {
  final DownloadedItem row;

  /// The full server item JSON stored at download time, with `UserData`
  /// overridden from the row's live `playbackPositionTicks` (updated by the
  /// offline playback tracker) so resume/played state is always current.
  final Map<String, dynamic> metadata;

  OfflineEntry(this.row, this.metadata);

  String get id => row.itemId;
  String get type => row.type;

  String? get sortName {
    final sort = metadata['SortName'] as String?;
    if (sort != null && sort.isNotEmpty) return sort;
    return metadata['Name'] as String? ?? row.name;
  }

  List<String> get genres =>
      ((metadata['Genres'] as List?) ?? const []).whereType<String>().toList();

  Map<String, dynamic>? get userData =>
      (metadata['UserData'] as Map?)?.cast<String, dynamic>();

  int? get runTimeTicks => (metadata['RunTimeTicks'] as num?)?.toInt();

  bool get isPlayed => userData?['Played'] == true;

  bool get isFavorite => userData?['IsFavorite'] == true;
}

/// In-memory snapshot of all completed downloads, shared by the offline API
/// implementations. Image URLs must resolve synchronously, so the catalog is
/// warmed once at startup and re-warmed (debounced) whenever the downloads
/// table changes.
///
/// What a profile sees is scoped (DOWNLOADS-2026-10-10 section 4): downloads
/// outside its age limit are left out ([downloadVisibleTo]), and play state is
/// its own (its queued offline progress over the stored metadata, which holds
/// the downloading profile's).
class OfflineCatalog {
  final OfflineRepository _repo;
  final DownloadViewer Function() _viewer;

  List<OfflineEntry> _entries = const [];
  Map<String, OfflineEntry> _byId = const {};
  Map<String, Map<String, PendingProgressEntry>> _pendingByUser = const {};
  StreamSubscription<List<DownloadedItem>>? _sub;
  StreamSubscription<List<PendingProgressEntry>>? _pendingSub;
  Timer? _debounce;
  final _changes = StreamController<void>.broadcast();

  int _generation = 0;
  ({int generation, String? userId, int? maxScore})? _viewKey;
  List<OfflineEntry> _viewEntries = const [];
  Map<String, OfflineEntry> _viewById = const {};

  OfflineCatalog(this._repo, {DownloadViewer Function()? viewer})
    : _viewer = viewer ?? _signedInViewer;

  static DownloadViewer _signedInViewer() {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<UserRepository>()) {
      return (userId: null, maxScore: null);
    }
    final user = getIt<UserRepository>().currentUser;
    return (userId: user?.id, maxScore: user?.maxParentalRating);
  }

  /// The downloads the signed-in profile may see, with its own play state.
  List<OfflineEntry> get entries {
    _ensureView();
    return _viewEntries;
  }

  /// Every completed download, unscoped (storage totals, housekeeping).
  List<OfflineEntry> get allEntries => _entries;

  /// One completed download whoever may see it, unscoped.
  OfflineEntry? unscopedById(String itemId) => _byId[itemId];

  Stream<void> get changes => _changes.stream;

  OfflineEntry? byId(String itemId) {
    _ensureView();
    return _viewById[itemId];
  }

  void _ensureView() {
    final viewer = _viewer();
    final key = (
      generation: _generation,
      userId: viewer.userId,
      maxScore: viewer.maxScore,
    );
    if (_viewKey == key) return;
    final pending = viewer.userId == null
        ? const <String, PendingProgressEntry>{}
        : (_pendingByUser[viewer.userId] ??
              const <String, PendingProgressEntry>{});
    final view = <OfflineEntry>[];
    final byId = <String, OfflineEntry>{};
    for (final entry in _entries) {
      if (!downloadVisibleTo(
        viewer,
        ownerUserId: entry.row.ownerUserId,
        metadata: entry.metadata,
      )) {
        continue;
      }
      final scoped = _scopedFor(entry, viewer.userId, pending[entry.id]);
      view.add(scoped);
      byId[scoped.id] = scoped;
    }
    _viewEntries = view;
    _viewById = byId;
    _viewKey = key;
  }

  /// [entry] with [userId]'s play state: the owner keeps the stored state;
  /// anyone else starts unwatched; a queued offline report from [userId]
  /// lies over either.
  OfflineEntry _scopedFor(
    OfflineEntry entry,
    String? userId,
    PendingProgressEntry? queued,
  ) {
    final owner = entry.row.ownerUserId;
    final isOwner = owner == null || owner == userId;
    if (isOwner && queued == null) return entry;
    final metadata = Map<String, dynamic>.from(entry.metadata);
    final userData = isOwner
        ? <String, dynamic>{
            ...?(metadata['UserData'] as Map?)?.cast<String, dynamic>(),
          }
        : <String, dynamic>{};
    if (queued != null) {
      if (queued.played) {
        userData['Played'] = true;
        userData['PlaybackPositionTicks'] = 0;
        userData.remove('PlayedPercentage');
      } else {
        userData['Played'] = false;
        userData['PlaybackPositionTicks'] = queued.positionTicks;
        final runtime = (metadata['RunTimeTicks'] as num?)?.toInt();
        if (runtime != null && runtime > 0) {
          userData['PlayedPercentage'] =
              (queued.positionTicks / runtime) * 100.0;
        }
      }
    }
    metadata['UserData'] = userData;
    return OfflineEntry(entry.row, metadata);
  }

  Future<void> warm() async {
    await _rebuild();
    void schedule() {
      _debounce?.cancel();
      _debounce = Timer(const Duration(milliseconds: 400), () {
        _rebuild().then((_) => _changes.add(null));
      });
    }

    _sub ??= _repo.watchItems().listen((_) => schedule());
    _pendingSub ??= _repo.watchPendingProgress().listen((_) => schedule());
  }

  Future<void> _rebuild() async {
    try {
      final pending = await _repo.getPendingProgress();
      final byUser = <String, Map<String, PendingProgressEntry>>{};
      for (final e in pending) {
        (byUser[e.userId] ??= {})[e.itemId] = e;
      }
      _pendingByUser = byUser;
    } catch (_) {
      _pendingByUser = const {};
    }
    final rows = await _repo.getItems(onlyCompleted: true);
    final entries = <OfflineEntry>[];
    final byId = <String, OfflineEntry>{};
    for (final row in rows) {
      Map<String, dynamic> metadata;
      try {
        final decoded = jsonDecode(row.metadataJson);
        metadata = decoded is Map<String, dynamic>
            ? Map<String, dynamic>.from(decoded)
            : <String, dynamic>{};
      } catch (_) {
        metadata = <String, dynamic>{};
      }
      if (metadata.isEmpty) {
        metadata = {'Id': row.itemId, 'Name': row.name, 'Type': row.type};
      }
      _mergeLivePosition(metadata, row);
      final entry = OfflineEntry(row, metadata);
      entries.add(entry);
      byId[row.itemId] = entry;
    }
    _entries = entries;
    _byId = byId;
    _generation++;
  }

  /// The metadata snapshot's UserData reflects download time, but the row's
  /// position column is what offline playback updates. Merging them means the
  /// UI, which reads UserData, always sees the live position.
  void _mergeLivePosition(Map<String, dynamic> metadata, DownloadedItem row) {
    final userData = <String, dynamic>{
      ...?(metadata['UserData'] as Map?)?.cast<String, dynamic>(),
    };
    final ticks = row.playbackPositionTicks;
    final runtime = (metadata['RunTimeTicks'] as num?)?.toInt();
    if (ticks > 0) {
      if (runtime != null && runtime > 0 && ticks >= runtime * 0.9) {
        userData['Played'] = true;
        userData['PlaybackPositionTicks'] = 0;
        userData.remove('PlayedPercentage');
      } else {
        userData['PlaybackPositionTicks'] = ticks;
        if (runtime != null && runtime > 0) {
          userData['PlayedPercentage'] = (ticks / runtime) * 100.0;
        }
      }
    }
    metadata['UserData'] = userData;
  }

  void dispose() {
    _debounce?.cancel();
    _sub?.cancel();
    _pendingSub?.cancel();
    _changes.close();
  }
}
