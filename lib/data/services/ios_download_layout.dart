import 'dart:io';

import 'package:path/path.dart' as p;

/// Downloads on the iPhone and iPad, as the Files app shows them.
///
/// the owner, 2026-10-11 (audit D-4): downloads SHOULD show in the Files app (keep
/// `UIFileSharingEnabled` and `LSSupportsOpeningDocumentsInPlace`), but the
/// folder must be tidy and named for people, with `offline.db` out of sight.
///
/// BEFORE: everything lived in `Documents/Moonfin/`, so Files showed
/// "Moon TV > Moonfin > DB > offline.db" (every profile's watch progress),
/// "images", "themes", "messages", "TV > Show > Season 01 > S01E02 - Title.mp4",
/// and beside each film or episode its `_sub_N.srt` subtitles and
/// `_segments.json` marks.
///
/// NOW: `Documents/` holds the media and nothing else, named the way a person
/// says them:
///
/// ```
/// Movies/Title (Year).mp4
/// TV Shows/Show/Season 1/Episode 2 - Title.mp4
/// Videos/Title.ts            (a recording or any other video)
/// Music/Artist/Album/01 - Song.m4a, Audiobooks/..., Books/..., Music Videos/...
/// ```
///
/// and the app's own data is in `Library/Application Support/Moonfin/`, which
/// Files never shows: `DB/offline.db`, `images/`, `themes/`, `messages/`, and
/// `Sidecars/`, a mirror of the media tree holding each file's subtitles and
/// segment marks under the same relative path.
///
/// Other platforms keep their layouts exactly as they were.
abstract final class DownloadSidecars {
  static String? _mediaRoot;
  static String? _sidecarRoot;

  /// Set once the iOS roots are known (StoragePathService). Until then, and
  /// on every other platform, sidecars sit beside their media as before.
  static void configure({
    required String mediaRoot,
    required String sidecarRoot,
  }) {
    _mediaRoot = p.normalize(mediaRoot);
    _sidecarRoot = p.normalize(sidecarRoot);
  }

  /// The mirror's root, or null where sidecars sit beside their media.
  static String? get sidecarRoot => _sidecarRoot;

  static void reset() {
    _mediaRoot = null;
    _sidecarRoot = null;
  }

  /// Where the sidecars of [mediaPath] are written: the mirror when the
  /// media is inside the Files-visible root, else beside the media.
  static String dirFor(String mediaPath) {
    final media = _mediaRoot;
    final sidecars = _sidecarRoot;
    final parent = p.dirname(mediaPath);
    if (media == null || sidecars == null) return parent;
    if (!p.isWithin(media, mediaPath)) return parent;
    return p.join(sidecars, p.relative(parent, from: media));
  }

  /// Where to look for them, in order: where they are written now, then
  /// beside the media (a download made before 2026-10-16).
  static List<String> lookupDirsFor(String mediaPath) {
    final written = dirFor(mediaPath);
    final beside = p.dirname(mediaPath);
    return p.equals(written, beside) ? [beside] : [written, beside];
  }

  /// A sidecar's file name: `<base>_sub_<n>.<ext>` or `<base>_segments.json`.
  static bool isSidecarName(String name) =>
      name.endsWith('_segments.json') ||
      RegExp(r'_sub_\d+\.[A-Za-z0-9]+$').hasMatch(name);
}

/// People's names for the iOS media tree (see [DownloadSidecars]).
abstract final class IosDownloadNames {
  static String season(int? number) =>
      number == null || number == 0 ? 'Specials' : 'Season $number';

  /// "Episode 2 - Title"; just the title when the episode has no number.
  static String episode(int? number, String title) =>
      number == null ? title : 'Episode $number - $title';

  static String movie(String title, int? year) =>
      year == null ? title : '$title ($year)';

  /// The folder an item goes in, or null for the types whose folders are
  /// unchanged (music, audiobooks, books, music videos). [safe] is the
  /// download path sanitiser (download_path_safety.dart).
  static String? subFolder({
    required String? type,
    required String? seriesName,
    required int? season,
    required String Function(String) safe,
  }) =>
      switch (type) {
        'Movie' => 'Movies',
        'Episode' => 'TV Shows/${safe(seriesName ?? 'Unknown Show')}/'
            '${IosDownloadNames.season(season)}',
        'Audio' || 'AudioBook' || 'Book' || 'MusicVideo' => null,
        _ => 'Videos',
      };

  /// The file name, or null where [subFolder] is null.
  static String? fileName({
    required String? type,
    required String name,
    required int? year,
    required int? episodeNumber,
    required String container,
    required String Function(String) safe,
  }) =>
      switch (type) {
        'Movie' => '${safe(movie(name, year))}.$container',
        'Episode' => '${safe(episode(episodeNumber, name))}.$container',
        'Audio' || 'AudioBook' || 'Book' || 'MusicVideo' => null,
        _ => '${safe(name)}.$container',
      };
}

/// The move from the 2026-10-10 layout (`Documents/Moonfin/...`) to the one
/// above, run once at start-up on iOS. Every move is a rename on one volume:
/// nothing is copied, nothing is downloaded again.
abstract final class IosDownloadLayoutMigration {
  static const String legacyFolder = 'Moonfin';

  /// The app's own folders inside the old root, which go to the data root.
  static const List<String> dataFolders = ['images', 'themes', 'messages'];

  /// Renames the old root's DB folder's files into [newDbDir] when there is
  /// no database there yet. Called before the database is first opened.
  static Future<void> moveLegacyDatabase({
    required Directory documents,
    required Directory newDbDir,
  }) async {
    final oldDir = Directory(p.join(documents.path, legacyFolder, 'DB'));
    if (!await oldDir.exists()) return;
    final target = File(p.join(newDbDir.path, 'offline.db'));
    if (await target.exists()) return;
    await newDbDir.create(recursive: true);
    await for (final entity in oldDir.list()) {
      if (entity is! File) continue;
      final name = p.basename(entity.path);
      if (!name.startsWith('offline.db')) continue;
      await entity.rename(p.join(newDbDir.path, name));
    }
    await _deleteIfEmpty(oldDir);
  }

  /// Moves everything else out of `Documents/Moonfin`: the app's caches to
  /// [dataRoot], the media up into `Documents`, and each media file's
  /// sidecars into the mirror under [sidecarRoot]. Returns the moved
  /// prefixes (old absolute path -> new), for the stored paths to follow.
  /// A folder whose destination already exists is left where it is, and its
  /// stored paths with it.
  static Future<Map<String, String>> moveLegacyFolders({
    required Directory documents,
    required Directory dataRoot,
    required String sidecarRoot,
  }) async {
    final moved = <String, String>{};
    final legacy = Directory(p.join(documents.path, legacyFolder));
    if (!await legacy.exists()) return moved;
    await dataRoot.create(recursive: true);
    final children = await legacy.list().toList();
    for (final entity in children) {
      if (entity is! Directory) continue;
      final name = p.basename(entity.path);
      if (name == 'DB') continue;
      final destination = dataFolders.contains(name)
          ? p.join(dataRoot.path, name)
          : p.join(documents.path, _mediaFolderName(name));
      if (await Directory(destination).exists() ||
          await File(destination).exists()) {
        continue;
      }
      await entity.rename(destination);
      moved[entity.path] = destination;
      if (name == 'TV') {
        await _renameSeasonFolders(Directory(destination), moved);
      }
      if (!dataFolders.contains(name)) {
        await _moveSidecarsOut(
          Directory(destination),
          mediaRoot: documents.path,
          sidecarRoot: sidecarRoot,
        );
      }
    }
    await _deleteIfEmpty(Directory(p.join(legacy.path, 'DB')));
    await _deleteIfEmpty(legacy);
    return moved;
  }

  /// [path] after every move, in the order they were made (a show's season
  /// folder is renamed after its show folder moved, so the moves chain).
  static String? remap(String? path, Map<String, String> moved) {
    if (path == null) return null;
    var current = path;
    for (final entry in moved.entries) {
      if (current == entry.key || p.isWithin(entry.key, current)) {
        current = p.normalize(
          p.join(entry.value, p.relative(current, from: entry.key)),
        );
      }
    }
    return current;
  }

  /// "Season 01" -> "Season 1" in every show of the moved TV folder, where
  /// the new name is free, so old and new downloads share one folder.
  static Future<void> _renameSeasonFolders(
    Directory shows,
    Map<String, String> moved,
  ) async {
    final pattern = RegExp(r'^Season 0+(\d+)$');
    await for (final show in shows.list()) {
      if (show is! Directory) continue;
      final seasons = await show.list().toList();
      for (final season in seasons) {
        if (season is! Directory) continue;
        final match = pattern.firstMatch(p.basename(season.path));
        if (match == null) continue;
        final target = p.join(
          show.path,
          IosDownloadNames.season(int.parse(match.group(1)!)),
        );
        if (await Directory(target).exists()) continue;
        await season.rename(target);
        moved[season.path] = target;
      }
    }
  }

  /// The old top-level media folders, as people say them.
  static String _mediaFolderName(String old) => switch (old) {
    'TV' => 'TV Shows',
    'Other' => 'Videos',
    _ => old,
  };

  static Future<void> _moveSidecarsOut(
    Directory tree, {
    required String mediaRoot,
    required String sidecarRoot,
  }) async {
    final files = await tree
        .list(recursive: true, followLinks: false)
        .where((e) => e is File)
        .cast<File>()
        .toList();
    for (final file in files) {
      final name = p.basename(file.path);
      if (!DownloadSidecars.isSidecarName(name)) continue;
      final relDir = p.relative(p.dirname(file.path), from: mediaRoot);
      final dir = Directory(p.join(sidecarRoot, relDir));
      await dir.create(recursive: true);
      await file.rename(p.join(dir.path, name));
    }
  }

  static Future<void> _deleteIfEmpty(Directory dir) async {
    try {
      if (await dir.exists() && await dir.list().isEmpty) await dir.delete();
    } catch (_) {}
  }
}
