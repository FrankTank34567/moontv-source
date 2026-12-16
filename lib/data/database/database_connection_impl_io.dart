import 'dart:ffi';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/open.dart';

import '../../util/platform_detection.dart';
import '../services/ios_download_layout.dart';

QueryExecutor openConnection() {
  return LazyDatabase(() async {
    Directory dbDir;
    if (PlatformDetection.isIOS) {
      // Out of the Files app (audit D-4): Application Support, moved there
      // from Documents/Moonfin/DB the first time (ios_download_layout.dart).
      final support = await getApplicationSupportDirectory();
      final documents = await getApplicationDocumentsDirectory();
      dbDir = Directory('${support.path}/Moonfin/DB');
      try {
        await IosDownloadLayoutMigration.moveLegacyDatabase(
          documents: documents,
          newDbDir: dbDir,
        );
      } catch (_) {}
      // A move that did not happen leaves the database where it was, and it
      // is opened there rather than starting an empty one beside it.
      final legacy = Directory('${documents.path}/Moonfin/DB');
      if (!File('${dbDir.path}/offline.db').existsSync() &&
          File('${legacy.path}/offline.db').existsSync()) {
        dbDir = legacy;
      }
    } else {
      final docs = PlatformDetection.isAppleTV
          ? await getApplicationCacheDirectory()
          : await getApplicationDocumentsDirectory();
      dbDir = Directory('${docs.path}/Moonfin/DB');
    }
    if (!dbDir.existsSync()) {
      await dbDir.create(recursive: true);
    }
    final file = File('${dbDir.path}/offline.db');

    if (PlatformDetection.isTizen || PlatformDetection.isAppleTV) {
      open.overrideForAll(
        PlatformDetection.isAppleTV ? _openAppleSqlite : _openSystemSqlite,
      );
      return NativeDatabase(file);
    }

    if (PlatformDetection.isLinux) {
      // Desktop libraries (KDE/GNOME) load the system libsqlite3 at startup,
      // which collides with the bundled sqlite and crashes sqlite3_initialize.
      // Point the database isolate at the system library so only one sqlite is
      // active in the process.
      return NativeDatabase.createInBackground(
        file,
        isolateSetup: _useSystemSqlite,
      );
    }

    return NativeDatabase.createInBackground(file);
  });
}

Future<void> _useSystemSqlite() async {
  open.overrideForAll(_openSystemSqlite);
}

DynamicLibrary _openSystemSqlite() {
  for (final name in const ['libsqlite3.so.0', 'libsqlite3.so']) {
    try {
      return DynamicLibrary.open(name);
    } catch (_) {
      // Try the next candidate name.
    }
  }
  // Last resort: symbols may be statically available in the process.
  return DynamicLibrary.process();
}

DynamicLibrary _openAppleSqlite() {
  for (final name in const ['libsqlite3.dylib', 'libsqlite3.0.dylib']) {
    try {
      return DynamicLibrary.open(name);
    } catch (_) {}
  }
  return DynamicLibrary.process();
}
