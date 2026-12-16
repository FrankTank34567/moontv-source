import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:moonfin_design/moonfin_design.dart';

import 'storage_path_service.dart';

class ThemeStoreCatalogEntry {
  final String id;
  final String displayName;
  final String? description;
  final String file;

  const ThemeStoreCatalogEntry({
    required this.id,
    required this.displayName,
    this.description,
    required this.file,
  });
}

/// Whether a community theme is named after, or styled as, a streaming
/// service's brand, and so never offered in the Theme Store.
///
/// 2026-11-16: the community catalogue carries "darkflix" ("a netflix style
/// theme"), "Redflix", "BluesneyPlus", "Greenlu" and "Purple Max". A theme that
/// dresses the app as another company's service borrows its trade dress, which
/// the App Store's guidelines (5.2.1, 4.1) forbid and which is not this app's
/// to offer. THE ONE PLACE THE RULE LIVES: a new lookalike is a line here.
///
/// The id, name and description are checked together, lower-cased. A
/// fragment matches anywhere in the letters run together (so "Blue-sney+"
/// still reads as Disney); a whole word only as a word (so "max" catches
/// "Purple Max" but not "Maximal", and "plex" not "Complex").
bool isBrandStyledTheme({
  required String id,
  required String displayName,
  String? description,
}) {
  final text = '$id $displayName ${description ?? ''}'.toLowerCase();
  final letters = text.replaceAll(RegExp('[^a-z0-9]'), '');
  if (_brandFragments.any(letters.contains)) return true;
  final words = text.split(RegExp('[^a-z0-9]+')).toSet();
  return words.any(_brandWords.contains);
}

/// Pieces of streaming brands that no ordinary theme name contains.
const List<String> _brandFragments = [
  'netflix', 'flix', 'disney', 'sney', 'hulu', 'greenlu', 'hbomax',
  'purplemax', 'primevideo', 'amazonprime', 'appletv', 'paramount',
  'peacock', 'crunchyroll', 'youtube', 'spotify', 'funimation',
  'discoveryplus', 'britbox', 'showtime',
];

/// Streaming brands that are also short or common words, matched whole.
const Set<String> _brandWords = {
  'max', 'hbo', 'prime', 'plex', 'roku', 'tubi', 'pluto', 'starz', 'mubi',
  'shudder', 'espn', 'fubo', 'sling', 'crave', 'vudu', 'twitch',
};

/// Fetches the community theme catalog from the Moonfin Themes repo and
/// persists store-saved themes in a dedicated directory, isolated from the
/// server-theme cache (which plugin sync rewrites). Saved themes are kept in
/// [ThemeRegistry]'s store bucket so server syncs never clear them.
class ThemeStoreService {
  ThemeStoreService(this._storagePaths);

  final StoragePathService _storagePaths;

  static const String _baseUrl =
      'https://raw.githubusercontent.com/Moonfin-Client/Themes/main/';

  static final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 8),
      receiveTimeout: const Duration(seconds: 8),
      responseType: ResponseType.plain,
    ),
  );

  /// A catalogue entry's `file` is a JSON file name in the catalogue's own
  /// repository, at its root or in its `themes/` folder, as the catalogue
  /// lists them today (`themes/dracula.theme.json`; security review
  /// 2026-11-17, L11): no other path, no `..`, no query, so a changed
  /// catalogue cannot point the app at another repository on the same host.
  static final _themeFile = RegExp(
    r'^(?:themes/)?[A-Za-z0-9_-]{1,96}(?:\.theme)?\.json$',
  );

  static bool isCatalogThemeFile(String file) => _themeFile.hasMatch(file);

  Future<List<ThemeStoreCatalogEntry>> fetchCatalog() async {
    final response = await _dio.get<String>('${_baseUrl}index.json');
    final decoded = jsonDecode(response.data ?? '{}');
    final themes = decoded is Map ? decoded['themes'] : null;
    if (themes is! List) return const [];
    return themes
        .whereType<Map>()
        .map(
          (entry) => ThemeStoreCatalogEntry(
            id: entry['id']?.toString() ?? '',
            displayName:
                entry['displayName']?.toString() ?? entry['id']?.toString() ?? '',
            description: entry['description']?.toString(),
            file: entry['file']?.toString() ?? '',
          ),
        )
        .where((e) => e.id.isNotEmpty && isCatalogThemeFile(e.file))
        .where(
          (e) => !isBrandStyledTheme(
            id: e.id,
            displayName: e.displayName,
            description: e.description,
          ),
        )
        .toList();
  }

  /// Fetches and validates a theme. Throws [ThemeSpecParseException] on a
  /// malformed theme.
  Future<ThemeSpec> fetchThemeSpec(String file) async {
    if (!isCatalogThemeFile(file)) {
      throw ThemeSpecParseException('Not a theme file name: $file');
    }
    final response = await _dio.get<String>('$_baseUrl$file');
    final decoded = jsonDecode(response.data ?? '');
    return ThemeSpec.fromJson(Map<String, dynamic>.from(decoded as Map));
  }

  Future<Directory> _storeDir() async {
    final root = await _storagePaths.getThemeCacheDir();
    final dir = Directory('${root.path}/_store');
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  String _fileStem(String id) =>
      id.toLowerCase().replaceAll(RegExp(r'[^a-z0-9_-]+'), '_');

  /// Loads persisted store themes from disk and registers them. Call once at
  /// startup, before the active theme is resolved.
  Future<void> loadAndRegister() async {
    try {
      final dir = await _storeDir();
      final files = dir
          .listSync()
          .whereType<File>()
          .where((f) => f.path.toLowerCase().endsWith('.json'));
      for (final file in files) {
        try {
          final decoded = jsonDecode(await file.readAsString());
          if (decoded is! Map) continue;
          final spec = ThemeSpec.fromJson(Map<String, dynamic>.from(decoded));
          if (ThemeRegistry.builtInIds.contains(spec.id)) continue;
          ThemeRegistry.registerStoreTheme(spec);
        } catch (_) {}
      }
    } catch (_) {}
  }

  Future<void> saveStoreTheme(ThemeSpec spec) async {
    final dir = await _storeDir();
    final file = File('${dir.path}/${_fileStem(spec.id)}.json');
    await file.writeAsString(
      const JsonEncoder.withIndent('  ').convert(spec.toJson()),
    );
    ThemeRegistry.registerStoreTheme(spec);
  }

  Future<void> deleteStoreTheme(String id) async {
    final dir = await _storeDir();
    final file = File('${dir.path}/${_fileStem(id)}.json');
    if (await file.exists()) {
      await file.delete();
    }
    ThemeRegistry.removeStoreTheme(id);
  }

  Set<String> savedStoreThemeIds() =>
      ThemeRegistry.storeThemes.map((s) => s.id).toSet();

  /// Saves the catalogue theme [id] on this device when the catalogue lists
  /// it, so a Theme Store choice made on another device (the choice is
  /// synced, the theme file was not) shows here too (settings audit
  /// 2026-11-21, B #1). True when the theme is now registered here.
  /// A brand-styled theme is never fetched (the catalogue filter).
  Future<bool> restoreFromCatalog(String id) async {
    if (id.isEmpty) return false;
    if (ThemeRegistry.availableThemes.containsKey(id)) return true;
    try {
      final entry = (await fetchCatalog()).where((e) => e.id == id).firstOrNull;
      if (entry == null) return false;
      final spec = await fetchThemeSpec(entry.file);
      if (spec.id != id || ThemeRegistry.builtInIds.contains(spec.id)) {
        return false;
      }
      await saveStoreTheme(spec);
      return ThemeRegistry.availableThemes.containsKey(id);
    } catch (_) {
      return false;
    }
  }
}
