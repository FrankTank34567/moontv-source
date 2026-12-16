import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import '../../../auth/repositories/user_repository.dart';
import '../../../data/database/offline_database.dart';
import '../../../data/models/aggregated_item.dart';
import '../../../data/models/download_quality.dart';
import '../../../data/repositories/offline_repository.dart';
import '../../../data/services/download_service.dart';
import '../../../data/services/download_storage_rules.dart';
import '../../../data/services/download_visibility.dart';
import '../../../data/services/tunnel_download_continuation.dart';
import '../../../platform/ios_storage.dart';
import '../../../preference/user_preferences.dart';
import '../../navigation/destinations.dart';
import '../../widgets/navigation_layout.dart';
import '../settings/download_settings_screen.dart';
import 'downloads_words.dart';
import '../../widgets/app_glass_button.dart';
import '../../widgets/adaptive/adaptive_dialog.dart';
import '../../widgets/status_banner_pill.dart';
import '../../../util/viewer_failure_log.dart';

/// One download in progress, waiting, or stopped, as the list shows it.
class DownloadsActiveRow {
  const DownloadsActiveRow({
    required this.itemId,
    required this.title,
    required this.quality,
    this.progress = 0,
    this.bytesReceived = 0,
    this.expectedBytes,
    this.etaSeconds,
    this.isQueued = false,
    this.error,
    this.foregroundOnly = false,
    this.backgroundContinuation = BackgroundContinuation.unsupported,
    this.canRetry = false,
  });

  final String itemId;
  final String title;
  final DownloadQuality quality;

  /// 0..1, or negative while the size is not known.
  final double progress;
  final int bytesReceived;
  final int? expectedBytes;
  final int? etaSeconds;
  final bool isQueued;
  final String? error;
  final bool foregroundOnly;

  /// For a [foregroundOnly] row: whether iOS carries it on in the background.
  final BackgroundContinuation backgroundContinuation;
  final bool canRetry;
}

/// What the Downloads screen draws (DOWNLOADS-2026-10-10 section 5). Built
/// by [DownloadsScreen] from the app's services; tests build it by hand.
class DownloadsSnapshot {
  const DownloadsSnapshot({
    required this.finished,
    required this.active,
    required this.usedBytes,
    this.device,
    this.capBytes,
  });

  /// Finished downloads the signed-in profile may see.
  final List<DownloadedItem> finished;
  final List<DownloadsActiveRow> active;

  /// What every finished download on the device holds.
  final int usedBytes;
  final DeviceStorage? device;
  final int? capBytes;
}

bool downloadRowWatched(DownloadedItem row) {
  if (row.watchedAt != null) return true;
  final userData = row.parsedMetadata['UserData'];
  return userData is Map && userData['Played'] == true;
}

const Set<String> _containerTypes = {
  'Series',
  'Season',
  'MusicAlbum',
  'BoxSet',
};

/// The Downloads screen: storage at the top, then what is downloading, then
/// films, shows and the rest. Phone and tablet only; the television keeps the
/// settings panel.
class DownloadsScreen extends StatefulWidget {
  const DownloadsScreen({super.key});

  @override
  State<DownloadsScreen> createState() => _DownloadsScreenState();
}

class _DownloadsScreenState extends State<DownloadsScreen> {
  final _repo = GetIt.instance<OfflineRepository>();
  DownloadService? get _service =>
      GetIt.instance.isRegistered<DownloadService>()
      ? GetIt.instance<DownloadService>()
      : null;
  StreamSubscription<List<DownloadedItem>>? _rowsSub;
  List<DownloadedItem> _rows = const [];
  DeviceStorage? _device;
  DownloadService? _listening;

  @override
  void initState() {
    super.initState();
    _rowsSub = _repo.watchItems().listen((rows) {
      if (!mounted) return;
      setState(() => _rows = rows);
      unawaited(_refreshDevice());
    });
    _listening = _service?..addListener(_onService);
    unawaited(_refreshDevice());
  }

  Future<void> _refreshDevice() async {
    final device = await IosStorage.volumeSpace();
    if (mounted) setState(() => _device = device);
  }

  void _onService() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _rowsSub?.cancel();
    _listening?.removeListener(_onService);
    super.dispose();
  }

  DownloadViewer get _viewer {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<UserRepository>()) {
      return (userId: null, maxScore: null);
    }
    return downloadViewerOf(getIt<UserRepository>().currentUser);
  }

  DownloadsSnapshot _snapshot() {
    final viewer = _viewer;
    final visible = [
      for (final row in _rows)
        if (!_containerTypes.contains(row.type) &&
            downloadVisibleTo(
              viewer,
              ownerUserId: row.ownerUserId,
              metadata: row.parsedMetadata,
            ))
          row,
    ];
    final byId = {for (final r in visible) r.itemId: r};
    final service = _service;
    final active = <DownloadsActiveRow>[];
    final seen = <String>{};
    for (final p
        in service?.activeDownloads.values ?? const <DownloadProgress>[]) {
      if (p.isComplete) continue;
      final row = byId[p.itemId];
      // A profile does not see another's download it may not watch.
      if (row == null && _rows.any((r) => r.itemId == p.itemId)) continue;
      seen.add(p.itemId);
      active.add(
        DownloadsActiveRow(
          itemId: p.itemId,
          title: row?.name ?? p.fileName,
          quality: p.quality,
          progress: p.progress,
          bytesReceived: p.bytesReceived,
          expectedBytes: service?.expectedBytes(p.itemId),
          etaSeconds: p.etaSeconds,
          isQueued: p.isQueued,
          error: p.error,
          foregroundOnly: service?.isForegroundOnly(p.itemId) ?? false,
          backgroundContinuation:
              service?.backgroundContinuation ??
              BackgroundContinuation.unsupported,
          canRetry: p.error != null && row != null,
        ),
      );
    }
    // Rows that failed in an earlier run have no live entry.
    for (final row in visible) {
      if (row.downloadStatus != 3 || seen.contains(row.itemId)) continue;
      active.add(
        DownloadsActiveRow(
          itemId: row.itemId,
          title: row.name,
          quality: _qualityOf(row),
          error: row.errorMessage ?? 'Download failed',
          canRetry: true,
        ),
      );
    }
    final prefs = GetIt.instance<UserPreferences>();
    final settings = DownloadStorageSettings(
      capGb: prefs.get(UserPreferences.downloadCapGb),
      legacyLimitMb: legacyDownloadLimitMbHere(
        prefs.get(UserPreferences.downloadStorageLimitMb),
      ),
    );
    return DownloadsSnapshot(
      finished: [
        for (final r in visible)
          if (r.downloadStatus == 2) r,
      ],
      active: active,
      usedBytes: _rows.fold<int>(0, (sum, r) => sum + r.fileSizeBytes),
      device: _device,
      capBytes: effectiveCapBytes(settings, _device),
    );
  }

  static DownloadQuality _qualityOf(DownloadedItem row) =>
      DownloadQuality.values.firstWhere(
        (q) => q.name == row.qualityPreset,
        orElse: () => DownloadQuality.original,
      );

  DownloadedItem? _row(String itemId) {
    for (final r in _rows) {
      if (r.itemId == itemId) return r;
    }
    return null;
  }

  Future<void> _delete(List<DownloadedItem> rows) async {
    final service = _service;
    if (service == null) return;
    // A delete that did not go through answers false (or, from below the
    // service, throws). Either way the row is still there and used to stay
    // with no word; three of the callers do not wait for this (Fable review
    // 2026-11-29, X-L6).
    var deleted = false;
    try {
      deleted = await service.deleteDownloadedItems([
        for (final r in rows) AggregatedItem.fromOffline(r),
      ]);
    } catch (e) {
      logViewerFailure('Downloads: deleting a download failed', e);
    }
    if (!deleted && mounted) {
      showMessagePill(context, DownloadsWords.couldNotDelete);
    }
    unawaited(_refreshDevice());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NavigationLayout(
        showBackButton: true,
        pinTopToolbar: true,
        activeRoute: Destinations.downloads,
        child: SafeArea(
          child: DownloadsView(
            snapshot: _snapshot(),
            imagePathFor: (row) => _imagePath(row),
            onOpen: (row) => context.push(
              Destinations.itemDetail.replaceFirst(':itemId', row.itemId),
            ),
            onDelete: (row) => _delete([row]),
            onDeleteMany: _delete,
            onCancel: (id) {
              final waiting = _service?.isWaitingForApp(id) ?? false;
              _service?.cancelDownload(id);
              final row = _row(id);
              // A paused tunnel download holds a partial file and a row.
              if (waiting && row != null) unawaited(_delete([row]));
            },
            onDismiss: (id) {
              _service?.dismiss(id);
              final row = _row(id);
              if (row != null && row.downloadStatus == 3) {
                unawaited(_delete([row]));
              }
            },
            onRetry: (id) {
              final row = _row(id);
              if (row == null) return;
              _service?.downloadItem(
                AggregatedItem.fromOffline(row),
                quality: _qualityOf(row),
              );
            },
            onOpenSettings: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const DownloadSettingsScreen(),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String? _imagePath(DownloadedItem row) {
    for (final path in [row.thumbPath, row.posterPath, row.backdropPath]) {
      if (path != null && path.isNotEmpty) return path;
    }
    final seriesId = row.seriesId;
    if (seriesId != null) {
      final series = _row(seriesId);
      if (series != null) {
        for (final path in [series.thumbPath, series.posterPath]) {
          if (path != null && path.isNotEmpty) return path;
        }
      }
    }
    return null;
  }
}

/// The screen's content, from a [DownloadsSnapshot].
class DownloadsView extends StatelessWidget {
  const DownloadsView({
    super.key,
    required this.snapshot,
    required this.onOpen,
    required this.onDelete,
    required this.onDeleteMany,
    required this.onCancel,
    required this.onDismiss,
    required this.onRetry,
    required this.onOpenSettings,
    this.imagePathFor,
  });

  final DownloadsSnapshot snapshot;
  final void Function(DownloadedItem row) onOpen;
  final Future<void> Function(DownloadedItem row) onDelete;
  final Future<void> Function(List<DownloadedItem> rows) onDeleteMany;
  final void Function(String itemId) onCancel;
  final void Function(String itemId) onDismiss;
  final void Function(String itemId) onRetry;
  final VoidCallback onOpenSettings;
  final String? Function(DownloadedItem row)? imagePathFor;

  @override
  Widget build(BuildContext context) {
    final finished = snapshot.finished;
    final movies = finished.where((r) => r.type == 'Movie').toList()
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    final episodes = finished.where((r) => r.type == 'Episode').toList();
    final others = finished
        .where((r) => r.type != 'Movie' && r.type != 'Episode')
        .toList();
    final shows = <String, List<DownloadedItem>>{};
    for (final e in episodes) {
      (shows[e.seriesName ?? e.name] ??= []).add(e);
    }
    final showNames = shows.keys.toList()
      ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
    for (final list in shows.values) {
      list.sort((a, b) {
        final s = (a.parentIndexNumber ?? 0).compareTo(
          b.parentIndexNumber ?? 0,
        );
        return s != 0 ? s : (a.indexNumber ?? 0).compareTo(b.indexNumber ?? 0);
      });
    }
    final watched = finished.where(downloadRowWatched).toList();

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: _Header(
            canDeleteWatched: watched.isNotEmpty,
            canDeleteAll: finished.isNotEmpty,
            onDeleteWatched: () => _confirmThen(
              context,
              DownloadsWords.deleteWatchedQuestion(watched.length),
              () => onDeleteMany(watched),
            ),
            onDeleteAll: () => _confirmThen(
              context,
              DownloadsWords.deleteAllQuestion(finished.length),
              () => onDeleteMany(finished),
            ),
            onOpenSettings: onOpenSettings,
          ),
        ),
        SliverToBoxAdapter(child: _StorageSummary(snapshot: snapshot)),
        if (finished.isEmpty && snapshot.active.isEmpty)
          const SliverToBoxAdapter(child: _EmptyState()),
        if (snapshot.active.isNotEmpty) ...[
          const SliverToBoxAdapter(
            child: _SectionTitle(DownloadsWords.downloading),
          ),
          SliverList.list(
            children: [
              for (final a in snapshot.active)
                _ActiveTile(
                  row: a,
                  onCancel: () => onCancel(a.itemId),
                  onDismiss: () => onDismiss(a.itemId),
                  onRetry: a.canRetry ? () => onRetry(a.itemId) : null,
                ),
            ],
          ),
        ],
        if (movies.isNotEmpty) ...[
          const SliverToBoxAdapter(child: _SectionTitle(DownloadsWords.movies)),
          SliverList.list(children: [for (final r in movies) _finished(r)]),
        ],
        if (shows.isNotEmpty) ...[
          const SliverToBoxAdapter(child: _SectionTitle(DownloadsWords.shows)),
          for (final name in showNames) ...[
            SliverToBoxAdapter(child: _ShowTitle(name)),
            SliverList.list(
              children: [for (final r in shows[name]!) _finished(r)],
            ),
          ],
        ],
        if (others.isNotEmpty) ...[
          const SliverToBoxAdapter(child: _SectionTitle(DownloadsWords.other)),
          SliverList.list(children: [for (final r in others) _finished(r)]),
        ],
        const SliverToBoxAdapter(child: SizedBox(height: 32)),
      ],
    );
  }

  Widget _finished(DownloadedItem row) => _FinishedTile(
    key: ValueKey('download-${row.itemId}'),
    row: row,
    imagePath: imagePathFor?.call(row),
    onOpen: () => onOpen(row),
    onDelete: () => onDelete(row),
  );

  static Future<void> _confirmThen(
    BuildContext context,
    String question,
    Future<void> Function() action,
  ) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        title: Text(question),
        content: const Text(
          'The files are removed from this device. They '
          'stay on the server.',
        ),
        actions: [
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text(DownloadsWords.cancel),
          ),
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(ctx, true),
            isDestructive: true,
            child: const Text(DownloadsWords.delete),
          ),
        ],
      ),
    );
    if (ok == true) await action();
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.canDeleteWatched,
    required this.canDeleteAll,
    required this.onDeleteWatched,
    required this.onDeleteAll,
    required this.onOpenSettings,
  });

  final bool canDeleteWatched;
  final bool canDeleteAll;
  final VoidCallback onDeleteWatched;
  final VoidCallback onDeleteAll;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 4, 4),
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                DownloadsWords.title,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          PopupMenuButton<String>(
            tooltip: DownloadsWords.moreActions,
            icon: const Icon(Icons.more_horiz_rounded),
            onSelected: (v) {
              switch (v) {
                case 'watched':
                  onDeleteWatched();
                case 'all':
                  onDeleteAll();
                case 'settings':
                  onOpenSettings();
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 'watched',
                enabled: canDeleteWatched,
                child: const Text(DownloadsWords.deleteWatched),
              ),
              PopupMenuItem(
                value: 'all',
                enabled: canDeleteAll,
                child: const Text(DownloadsWords.deleteAll),
              ),
              const PopupMenuItem(
                value: 'settings',
                child: Text(DownloadsWords.settings),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// iPhone Storage style: one bar (downloads, everything else, available) and
/// the figures in iOS's decimal units.
class _StorageSummary extends StatelessWidget {
  const _StorageSummary({required this.snapshot});

  final DownloadsSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final device = snapshot.device;
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.65);
    Widget? bar;
    if (device != null && device.totalBytes > 0) {
      final total = device.totalBytes.toDouble();
      final downloads = (snapshot.usedBytes / total).clamp(0.0, 1.0);
      final available = (device.availableBytes / total).clamp(0.0, 1.0);
      final other = (1.0 - downloads - available).clamp(0.0, 1.0);
      bar = ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: SizedBox(
          height: 8,
          child: Row(
            children: [
              _segment(downloads, theme.colorScheme.primary),
              _segment(
                other,
                theme.colorScheme.onSurface.withValues(alpha: 0.35),
              ),
              _segment(
                available,
                theme.colorScheme.onSurface.withValues(alpha: 0.12),
              ),
            ],
          ),
        ),
      );
    }
    return Semantics(
      container: true,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              DownloadsWords.usedLine(snapshot.usedBytes, snapshot.capBytes),
              style: theme.textTheme.titleMedium,
            ),
            if (bar != null) ...[const SizedBox(height: 8), bar],
            if (device != null) ...[
              const SizedBox(height: 6),
              Text(
                DownloadsWords.availableLine(device),
                style: theme.textTheme.bodySmall?.copyWith(color: muted),
              ),
            ],
          ],
        ),
      ),
    );
  }

  static Widget _segment(double fraction, Color color) {
    final flex = (fraction * 1000).round();
    if (flex <= 0) return const SizedBox.shrink();
    return Expanded(
      flex: flex,
      child: ColoredBox(color: color),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 48, 32, 0),
      child: Column(
        children: [
          Icon(
            Icons.download_for_offline_outlined,
            size: 48,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 12),
          Text(DownloadsWords.empty, style: theme.textTheme.titleLarge),
          const SizedBox(height: 6),
          Text(
            DownloadsWords.emptyDetail,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 20, 16, 6),
    child: Semantics(
      header: true,
      child: Text(
        text,
        style: Theme.of(
          context,
        ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
      ),
    ),
  );
}

class _ShowTitle extends StatelessWidget {
  const _ShowTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 10, 16, 2),
    child: Text(
      text,
      style: Theme.of(
        context,
      ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
    ),
  );
}

class _Artwork extends StatelessWidget {
  const _Artwork({this.path});
  final String? path;

  @override
  Widget build(BuildContext context) {
    final placeholder = ColoredBox(
      color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.08),
      child: const Icon(Icons.movie_outlined, size: 20),
    );
    final p = path;
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: SizedBox(
        width: 80,
        height: 45,
        child: p == null || p.startsWith('http')
            ? placeholder
            : Image.file(
                File(p),
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => placeholder,
              ),
      ),
    );
  }
}

class _FinishedTile extends StatelessWidget {
  const _FinishedTile({
    super.key,
    required this.row,
    required this.onOpen,
    required this.onDelete,
    this.imagePath,
  });

  final DownloadedItem row;
  final String? imagePath;
  final VoidCallback onOpen;
  final Future<void> Function() onDelete;

  String get _title {
    if (row.type != 'Episode') return row.name;
    final s = row.parentIndexNumber;
    final e = row.indexNumber;
    return s != null && e != null ? 'S$s E$e · ${row.name}' : row.name;
  }

  String get _subtitle {
    final quality = DownloadQuality.values.firstWhere(
      (q) => q.name == row.qualityPreset,
      orElse: () => DownloadQuality.original,
    );
    return [
      quality.label,
      if (row.fileSizeBytes > 0) formatStorageBytes(row.fileSizeBytes),
      if (downloadRowWatched(row)) DownloadsWords.watched,
    ].join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey('dismiss-${row.itemId}'),
      direction: DismissDirection.endToStart,
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Text(
          DownloadsWords.delete,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
      ),
      onDismissed: (_) => onDelete(),
      child: ListTile(
        minTileHeight: 64,
        leading: _Artwork(path: imagePath),
        title: Text(_title, maxLines: 2, overflow: TextOverflow.ellipsis),
        subtitle: Text(_subtitle),
        onTap: onOpen,
        trailing: PopupMenuButton<String>(
          tooltip: DownloadsWords.moreActions,
          icon: const Icon(Icons.more_vert_rounded),
          onSelected: (_) => onDelete(),
          itemBuilder: (_) => const [
            PopupMenuItem(
              value: 'delete',
              child: Text(DownloadsWords.deleteDownload),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActiveTile extends StatelessWidget {
  const _ActiveTile({
    required this.row,
    required this.onCancel,
    required this.onDismiss,
    this.onRetry,
  });

  final DownloadsActiveRow row;
  final VoidCallback onCancel;
  final VoidCallback onDismiss;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final error = row.error;
    final waitingForApp = error == kWaitingForAppMessage;
    final String status;
    if (error != null) {
      status = DownloadsWords.failure(error);
    } else if (row.isQueued) {
      status = DownloadsWords.waiting;
    } else if (row.progress >= 0.99) {
      status = DownloadsWords.finishing;
    } else {
      final line = DownloadsWords.progressLine(
        bytesReceived: row.bytesReceived,
        estimateBytes: row.expectedBytes,
        etaSeconds: row.etaSeconds,
      );
      status = line.isEmpty ? DownloadsWords.preparing : line;
    }
    final lines = <Widget>[
      Text(
        status,
        style: theme.textTheme.bodySmall?.copyWith(
          color: error != null && !waitingForApp
              ? theme.colorScheme.error
              : null,
        ),
      ),
      if (row.foregroundOnly && error == null)
        Text(
          DownloadsWords.awayFromHome(row.backgroundContinuation),
          style: theme.textTheme.bodySmall,
        ),
    ];
    return ListTile(
      minTileHeight: 64,
      title: Text(
        '${row.title} · ${row.quality.label}',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (error == null) ...[
            const SizedBox(height: 6),
            LinearProgressIndicator(
              value: row.isQueued || row.progress < 0 ? null : row.progress,
            ),
            const SizedBox(height: 4),
          ],
          ...lines,
        ],
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (onRetry != null && !waitingForApp)
            AppGlassButton(
              label: DownloadsWords.retry,
              onPressed: onRetry,
            ),
          if (error == null || waitingForApp)
            AppGlassButton.icon(
              label: DownloadsWords.cancel,
              icon: Icons.close_rounded,
              onPressed: onCancel,
            )
          else
            AppGlassButton.icon(
              label: DownloadsWords.dismiss,
              icon: Icons.clear_all_rounded,
              onPressed: onDismiss,
            ),
        ],
      ),
    );
  }
}
