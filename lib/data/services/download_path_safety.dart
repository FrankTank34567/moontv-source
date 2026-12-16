/// Keeping server-supplied names inside the downloads folder.
///
/// A download's folder and file names come from the server's metadata (an
/// item's name, its series, album or artist). The offline database lives
/// inside the same root (`Documents/Moonfin/DB/offline.db`), so a name that
/// walks up a level (`..`) would let a Series or Other delete remove the root
/// and the database with it (audit 2026-10-11, D-1). Two rules keep that from
/// happening: a path component never escapes its own level, and a recursive
/// delete runs only on a folder strictly inside the root.
library;

import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;

/// The longest a single folder or file-name component may be, in UTF-8 bytes.
/// APFS and most servers allow 255; 200 leaves room for the `S01E01 - ` prefix
/// and the extension that are added around the sanitised name.
const int kMaxDownloadPathComponentBytes = 200;

/// Makes [name] safe to use as one folder or file-name component.
///
/// Replaces the characters no filesystem the app runs on accepts (and control
/// characters), trims, and keeps the result from being empty, `.`, `..` or any
/// hidden (leading-dot) name by prefixing `_`. The result is cut to
/// [kMaxDownloadPathComponentBytes] without splitting a character.
/// A file extension from a server-supplied container or book type. The server
/// may send a list ("mov,mp4,m4a") or, if hostile, something with a path in
/// it ("mkv/../../x"); neither may reach a file name. The first entry is
/// taken, and anything that is not 1 to 8 letters or digits becomes
/// [fallback] (Fable review 2026-11-29, D-L5).
String safeDownloadExtension(String? raw, {String fallback = 'mkv'}) {
  final first = (raw ?? '').toLowerCase().split(',').first.trim();
  return RegExp(r'^[a-z0-9]{1,8}$').hasMatch(first) ? first : fallback;
}

String sanitizeDownloadPathComponent(String name) {
  var out = name.replaceAll(RegExp(r'[<>:"/\\|?*\x00-\x1f\x7f]'), '_').trim();
  if (out.isEmpty || out.startsWith('.')) {
    out = '_$out';
  }
  return _capUtf8Bytes(out, kMaxDownloadPathComponentBytes);
}

String _capUtf8Bytes(String s, int maxBytes) {
  if (utf8.encode(s).length <= maxBytes) return s;
  final buf = StringBuffer();
  var bytes = 0;
  for (final rune in s.runes) {
    final ch = String.fromCharCode(rune);
    final n = utf8.encode(ch).length;
    if (bytes + n > maxBytes) break;
    buf.write(ch);
    bytes += n;
  }
  return buf.toString();
}

/// Whether [path] lies strictly inside [root] (never the root itself, never
/// a sibling reached through `..`).
bool isStrictlyWithinDownloadsRoot(String root, String path) {
  return p.isWithin(p.normalize(root), p.normalize(path));
}

/// Deletes [dir] and everything under it, but only when it is strictly inside
/// [root]. Returns false and deletes nothing otherwise; the caller treats that
/// as "nothing of ours is there".
Future<bool> deleteDirectoryWithinRoot(Directory dir, Directory root) async {
  if (!isStrictlyWithinDownloadsRoot(root.path, dir.path)) return false;
  if (await dir.exists()) await dir.delete(recursive: true);
  return true;
}
