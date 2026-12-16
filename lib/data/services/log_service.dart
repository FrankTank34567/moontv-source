import 'dart:async';
import 'dart:collection';
import 'dart:convert' show utf8;
import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../../preference/user_preferences.dart';
import 'media_server_client_factory.dart';

enum LogLevel { debug, info, warning, error }

enum LogCategory {
  general,
  media,
  seerr,
  network,
  auth,
  playback,
  sync,
}

extension LogLevelLabel on LogLevel {
  String get label => switch (this) {
    LogLevel.debug => 'DEBUG',
    LogLevel.info => 'INFO',
    LogLevel.warning => 'WARN',
    LogLevel.error => 'ERROR',
  };
}

extension LogCategoryLabel on LogCategory {
  String get label => switch (this) {
    LogCategory.general => 'general',
    LogCategory.media => 'media',
    LogCategory.seerr => 'seerr',
    LogCategory.network => 'network',
    LogCategory.auth => 'auth',
    LogCategory.playback => 'playback',
    LogCategory.sync => 'sync',
  };
}

@immutable
class LogEntry {
  final DateTime time;
  final LogLevel level;
  final LogCategory category;
  final String message;
  final String? error;

  const LogEntry({
    required this.time,
    required this.level,
    required this.category,
    required this.message,
    this.error,
  });

  String format() {
    final ts = time.toIso8601String();
    final base = '$ts ${level.label.padRight(5)} [${category.label}] $message';
    return error == null ? base : '$base\n    └─ $error';
  }
}

/// The previous run's log, kept on disk for one launch (log_persistence.dart
/// on devices with a file system, nothing on the web).
abstract interface class PreviousRunLog {
  /// When this run opened the log, or null when it never did.
  DateTime? get runStartedAt;

  /// The previous run's log with its header, or null when there is none.
  String? readPreviousRun();
}

/// Drops for one FFmpeg log context (`[h264 @ 0x...]`) inside its window.
class _FfmpegWindow {
  _FfmpegWindow(this.start);
  final DateTime start;
  int kept = 0;
  int dropped = 0;
}

class LogService extends ChangeNotifier {
  LogService(
    this._prefs,
    this._clientFactory,
    this._deviceInfo, {
    DateTime Function()? clock,
  }) : _now = clock ?? DateTime.now {
    _prefs.addListener(_onPrefsChanged);
    _syncFromPreferences();
  }

  /// The ring's entry bound. Sized to hold [uploadWindow] of the busiest
  /// logging measured (about 12 entries a second while browsing, 2026-10-13
  /// upload), with [maxRetainedChars] as the memory bound that actually
  /// binds when entries are long.
  static const int _maxEntries = 20000;

  /// The ring's memory bound: messages plus error texts, in characters
  /// (UTF-16 code units, so about twice this in bytes). The oldest entries go
  /// first when it is reached. Replaces the 2000-entry ring's implicit bound
  /// (2000 x [maxEntryChars] x 2 is about 16 MB); this is about 8 MB.
  static const int maxRetainedChars = 4 * 1024 * 1024;

  /// What "Send report" sends: every entry from the last fifteen minutes.
  ///
  /// DIAG-LIVE-STUTTER-CALM-BLACKOUT-2026-10-16, A3 (C4 of 2026-09-24). Both
  /// of the owner's reports from the 2026-10-13 blackouts reached the server as
  /// crash dumps of the newest 300 entries, cut to their FIRST 64 K
  /// characters: about 25 s of browsing each, ending before the failure they
  /// were sent for. A live fault (a seam stall, the card, the reopen and its
  /// proof) plays out over a minute or two, and the viewer reaches the
  /// settings screen minutes after it, so the report has to reach back that
  /// far, engine and failure-controller lines included.
  static const Duration uploadWindow = Duration(minutes: 15);

  /// Jellyfin refuses a client log document of 1,000,000 bytes or more
  /// (HTTP 413 "Payload must be less than 1,000,000 bytes", measured on
  /// the hub server's Jellyfin 12.1.0, 2026-10-17). Fifteen busy minutes are several
  /// MB, so a report goes up as parts, each under this many UTF-8 bytes.
  static const int uploadPartMaxBytes = 900000;

  /// The longest message, and separately the longest error text, one entry
  /// keeps, in characters (UTF-16 code units). Longer text keeps its head and
  /// says how much was cut.
  ///
  /// Fix F9 of `.spec/APP-MEMORY-LIMITS-AUDIT-2026-09-24.md` (row A1). The
  /// ring counted entries and never their size, so 2000 entries could be
  /// anything from 0.3 MB to several MB, a stack trace or a response body
  /// forwarded whole could sit in it for the rest of the evening, and an
  /// upload copies the lot. With this cap an entry holds at most about 8 KB
  /// (message plus error), so the ring stays under about 16 MB whatever is
  /// logged into it. Typical lines are a few hundred characters and are not
  /// touched.
  ///
  /// [logCrash] is exempt: it runs at most a handful of times a run (the
  /// crash report service decides), and the whole stack is the evidence.
  static const int maxEntryChars = 4096;

  /// The most entries an upload can send: the ring's own size. What it sends
  /// is decided by [uploadWindow]; this is the bound on it.
  static const int uploadMaxEntries = _maxEntries;

  /// [text], cut to [maxEntryChars] with a marker saying how much went.
  /// Never splits a surrogate pair.
  @visibleForTesting
  static String capEntryText(String text) {
    if (text.length <= maxEntryChars) return text;
    var end = maxEntryChars;
    final last = text.codeUnitAt(end - 1);
    if (last >= 0xD800 && last <= 0xDBFF) end--;
    return '${text.substring(0, end)} '
        '[cut: ${text.length - end} more characters]';
  }

  /// FFMPEG DECODER LINES ARE RATE LIMITED, per context, so a report still
  /// covers the minutes around a failure.
  ///
  /// CALM-STUTTER-2026-09-24.md section 3 and fix C4. A decoder that is fed
  /// the wrong codec writes about 75 lines a second (`[h264 @ 0x...] [error]
  /// missing picture in access unit`, `no frame!`, ...). The crash dump keeps
  /// the newest 300 entries, so it covered about 3 s and every one of the
  /// fifteen uploads missed the window it was sent to explain. The first
  /// [ffmpegLinesPerWindow] lines of each context in each [ffmpegWindow]
  /// are kept, since they are the ones that name the fault; the rest are
  /// counted, and one line says how many went and when.
  static const int ffmpegLinesPerWindow = 20;
  static const Duration ffmpegWindow = Duration(seconds: 10);

  /// `[h264 @ 0x131a4fc00] [error] ...`, as FFmpegLogBridge formats av_log
  /// output, and its `Last message repeated N times: [h264 @ ...]` collapse.
  /// The group is the context name, the budget's key.
  static final _ffmpegLineRegex = RegExp(
    r'^(?:Last message repeated \d+ times: )?\[([A-Za-z0-9_.\-]+) @ 0x[0-9a-fA-F]+\]',
  );

  final DateTime Function() _now;
  final Map<String, _FfmpegWindow> _ffmpegWindows = <String, _FfmpegWindow>{};

  /// The authority of any URL (userinfo, host, port) becomes `[REDACTED]`.
  static final _redactRegex = RegExp(
    r'((?:https?|wss?)://)[A-Za-z0-9._~%\-:@\[\]]+',
    caseSensitive: false,
  );

  /// Query parameters whose value is a credential (CO-1). A failed websocket
  /// upgrade logs "Connection to 'http://host/socket?ApiKey=TOKEN#' was not
  /// upgraded to websocket" (the Dart SDK rewrites ws to http first), and the
  /// engine logs each stream URL it opens, which the stream resolver gives an
  /// `ApiKey` query. The host redaction above stops at the path, so the value
  /// itself has to go. Matched after `?` or `&`, raw or percent-encoded (a URL
  /// nested in another's query), whatever the scheme, even with none.
  static final _credentialQueryRegex = RegExp(
    r'((?:[?&]|%3F|%26)'
    r'(?:api[_-]?key|x-api-key|access[_-]?token|access[_-]?key|token|'
    r'x-emby-token|x-mediabrowser-token|x-moontv-tunnel|authorization|key|'
    r'secret|password|passwd|pw|rawpw)'
    r'(?:=|%3D))'
    r'((?:[^&#\s%' "'" r'"]|%(?!26|23)[0-9A-Fa-f]{2})*)',
    caseSensitive: false,
  );

  /// The same credentials in header and assignment form (CO-1, S-4, and the
  /// privacy audit of 2026-11-15, which added Quick Connect's `Secret`,
  /// Seerr's `X-Api-Key`, cookies, `Proxy-Authorization`, the tunnel token,
  /// Emby Connect's access key and user token, password changes and WireGuard
  /// keys). Four shapes, each a group pair:
  ///
  ///  1/2. `name=value`, as a query or form body (one starting with the
  ///       password too), `Token="..."` inside a `MediaBrowser ...` value, and
  ///       wg-quick's `PrivateKey = ...`. The value runs to the next
  ///       separator.
  ///  3/4. A header line whose value can hold spaces and commas
  ///       (`Authorization: MediaBrowser Client="..", Token=".."`, a cookie
  ///       list): everything after the name goes.
  ///  5/6. The shape Dart's Map.toString() prints for a body or a header map,
  ///       `{AccessToken: abc, Pw: hunter2}` (S-4): the value runs to the
  ///       next comma or brace, so the other headers stay readable.
  static final _credentialHeaderRegex = RegExp(
    r'(?<![A-Za-z0-9_\-])'
    r'((?:api[_-]?key|x-api-key|access[_-]?token|access[_-]?key|token|'
    r'x-emby-token|x-mediabrowser-token|x-moontv-tunnel|x-connect-usertoken|'
    r'secret|password|passwd|pw|rawpw|newpw|currentpw|'
    r'private[_-]?key|preshared[_-]?key)\s*=\s*)'
    r'("[^"]*"|[^\s,&#;' "'" r'"]+)'
    r'|'
    r'(?<![A-Za-z0-9_\-])'
    r'((?:x-emby-token|x-mediabrowser-token|x-emby-authorization|'
    r'proxy-authorization|authorization|set-cookie|cookie)\s*:\s*)'
    r'([^\r\n]+)'
    r'|'
    r'(?<![A-Za-z0-9_\-])'
    r'((?:accesstoken|access_token|access[_-]?key|api_?key|x-api-key|token|'
    r'x-moontv-tunnel|x-connect-usertoken|secret|pw|rawpw|newpw|currentpw|'
    r'password|private_?key|preshared_?key)\s*:\s*)'
    r'([^\s,}\]]+)',
    caseSensitive: false,
  );

  /// An OAuth-style bearer value written without its header name. Case
  /// sensitive, so the word in a sentence is left alone.
  static final _bearerRegex = RegExp(r'\b(Bearer\s+)[A-Za-z0-9._~+/\-]+=*');

  /// The in-app tunnel's pairing link, `moonfin://tunnel?v=1&c=<payload>`:
  /// the payload holds the phone's WireGuard private key. It reaches a log
  /// line when a link is pasted into Add Server on a build without the
  /// tunnel (S-4).
  static final _pairingLinkRegex = RegExp(
    r'(moonfin://tunnel\?[^\s]*?(?:^|[?&])c=)([^&#\s]+)',
    caseSensitive: false,
  );

  /// The same credentials as JSON members, as an authentication response or
  /// request body would carry them: `"AccessToken":"..."`, `"Pw":"..."`,
  /// Quick Connect's `"Secret"`, a password change's `"NewPw"`, Emby
  /// Connect's `"AccessKey"`, a tunnel config's `"privateKey"`.
  static final _credentialJsonRegex = RegExp(
    r'("(?:accesstoken|access_token|access_?key|api_?key|x-api-key|token|'
    r'x-emby-token|x-moontv-tunnel|secret|pw|rawpw|newpw|currentpw|password|'
    r'private_?key|preshared_?key)"\s*:\s*)'
    r'"(?:[^"\\]|\\.)*"',
    caseSensitive: false,
  );

  /// Query parameters that say where the home or this device is: the alerts
  /// poll's rounded point, the Ship Watch places' exact one, a ZIP code, a
  /// county or a named place. The server client logs every request address,
  /// and a report leaves the device ("Send report", a crash tail), so the
  /// values go (Fable review 2026-11-29, S-L3; security review 2026-11-24,
  /// L3). The name stays, so the line still says what was asked.
  static final _placeQueryRegex = RegExp(
    r'((?:[?&]|%3F|%26)'
    r'(?:lat|lon|latitude|longitude|zip|county|place)'
    r'(?:=|%3D))'
    r'((?:[^&#\s%' "'" r'"]|%(?!26|23)[0-9A-Fa-f]{2})*)',
    caseSensitive: false,
  );

  /// Cheap gate for the above.
  static final _placeHint = RegExp(
    r'(?:lat|lon|zip|county|place)[a-z]*(?:=|%3D)',
    caseSensitive: false,
  );

  /// Cheap gate: a line naming none of these carries no credential form.
  static final _credentialHint = RegExp(
    r'key|token|auth|pw|pass|secret|cookie|bearer|tunnel|moonfin://',
    caseSensitive: false,
  );

  final UserPreferences _prefs;
  final MediaServerClientFactory _clientFactory;
  final DeviceInfo _deviceInfo;

  final Queue<LogEntry> _entries = Queue<LogEntry>();
  int _retainedChars = 0;

  static int _charsOf(LogEntry e) => e.message.length + (e.error?.length ?? 0);

  bool _enabled = false;

  bool get isEnabled => _enabled;

  List<LogEntry> get entries => List.unmodifiable(_entries);

  int get entryCount => _entries.length;

  void _onPrefsChanged() => _syncFromPreferences();

  void _syncFromPreferences() {
    final enabled = _prefs.get(UserPreferences.diagnosticLoggingEnabled);
    if (enabled == _enabled) return;
    _enabled = enabled;
    if (enabled) {
      ServerLog.sink = _onServerLog;
      log(
        LogCategory.general,
        'Diagnostic logging enabled (${_deviceInfo.appName} '
        '${_deviceInfo.appVersion})',
        level: LogLevel.info,
      );
    } else {
      ServerLog.sink = null;
    }
    notifyListeners();
  }

  void _onServerLog(
    String category,
    ServerLogLevel level,
    String message, {
    Object? error,
  }) {
    log(
      _categoryFromName(category),
      message,
      level: _levelFromServer(level),
      error: error,
    );
  }

  /// Records a log entry. No-op when logging is disabled.
  void log(
    LogCategory category,
    String message, {
    LogLevel level = LogLevel.debug,
    Object? error,
  }) {
    assert(() {
      developer.log(
        message,
        name: 'moonfin.${category.label}',
        level: _devLevel(level),
        error: error,
      );
      return true;
    }());

    if (!_enabled) return;

    final now = _now();
    _flushExpiredFfmpegWindows(now);
    final ffmpeg = _ffmpegLineRegex.firstMatch(message);
    if (ffmpeg != null) {
      final key = ffmpeg.group(1)!;
      final window = _ffmpegWindows.putIfAbsent(key, () => _FfmpegWindow(now));
      if (window.kept >= ffmpegLinesPerWindow) {
        window.dropped++;
        return;
      }
      window.kept++;
    }

    _append(
      LogEntry(
        time: now,
        level: level,
        category: category,
        // Redacted before the cut: a cut can end inside a credential (an
        // unclosed `Token="...`) that the redaction would then fail to match.
        message: capEntryText(_redact(message)),
        error: error != null ? capEntryText(_redact(error.toString())) : null,
      ),
    );
  }

  /// Ends every FFmpeg window older than [ffmpegWindow], writing one line for
  /// each that dropped anything. Run before each entry, so the line lands next
  /// to the stretch it describes rather than whenever that decoder next speaks.
  void _flushExpiredFfmpegWindows(DateTime now) {
    if (_ffmpegWindows.isEmpty) return;
    final expired = <String>[
      for (final e in _ffmpegWindows.entries)
        if (now.difference(e.value.start) >= ffmpegWindow) e.key,
    ];
    for (final key in expired) {
      final window = _ffmpegWindows.remove(key)!;
      if (window.dropped == 0) continue;
      _append(
        LogEntry(
          time: now,
          level: LogLevel.warning,
          category: LogCategory.playback,
          message: _ffmpegDropSummary(key, window, now),
        ),
      );
    }
  }

  static String _ffmpegDropSummary(
    String key,
    _FfmpegWindow window,
    DateTime until, {
    bool soFar = false,
  }) =>
      'FFmpeg [$key]: ${window.dropped} more lines dropped '
      '${soFar ? 'so far ' : ''}between '
      '${window.start.toIso8601String()} and ${until.toIso8601String()} '
      '(keeping the first $ffmpegLinesPerWindow per '
      '${ffmpegWindow.inSeconds} s)';

  /// Where each line also goes: the on-disk copy of the ring
  /// (log_persistence.dart), set at launch on devices with a file system.
  void Function(String line)? persistLine;

  /// The previous run's log, set at launch beside [persistLine]. "Send
  /// report" includes it while this run is younger than [uploadWindow]: a
  /// viewer who restarts the app to get past a fault and then sends a report
  /// is reporting the run before this one.
  PreviousRunLog? previousRun;

  void _append(LogEntry entry) {
    persistLine?.call(entry.format());
    _entries.addLast(entry);
    _retainedChars += _charsOf(entry);
    while (_entries.length > _maxEntries ||
        (_retainedChars > maxRetainedChars && _entries.length > 1)) {
      _retainedChars -= _charsOf(_entries.removeFirst());
    }
    notifyListeners();
  }

  /// Characters the ring holds now (see [maxRetainedChars]).
  @visibleForTesting
  int get retainedChars => _retainedChars;

  /// Records an uncaught error. Unlike [log] this ignores the diagnostic
  /// logging toggle, which is off by default and too late to turn on once
  /// the crash it would have explained has already happened.
  void logCrash(String message, Object error) {
    _append(
      LogEntry(
        time: _now(),
        level: LogLevel.error,
        category: LogCategory.general,
        message: _redact(message),
        error: _redact(error.toString()),
      ),
    );
  }

  /// A line kept whether or not diagnostic logging is on, at warning level:
  /// for what the crash handlers catch and decide is not a crash (a picture
  /// that did not load), so the evidence stays even though no report goes.
  void logNotice(LogCategory category, String message) {
    _append(
      LogEntry(
        time: _now(),
        level: LogLevel.warning,
        category: category,
        message: capEntryText(_redact(message)),
      ),
    );
  }

  void media(String message, {LogLevel level = LogLevel.debug, Object? error}) =>
      log(LogCategory.media, message, level: level, error: error);

  void seerr(String message, {LogLevel level = LogLevel.debug, Object? error}) =>
      log(LogCategory.seerr, message, level: level, error: error);

  void network(String message,
          {LogLevel level = LogLevel.debug, Object? error}) =>
      log(LogCategory.network, message, level: level, error: error);

  void auth(String message, {LogLevel level = LogLevel.debug, Object? error}) =>
      log(LogCategory.auth, message, level: level, error: error);

  void playback(String message,
          {LogLevel level = LogLevel.debug, Object? error}) =>
      log(LogCategory.playback, message, level: level, error: error);

  void clear() {
    _entries.clear();
    _retainedChars = 0;
    _ffmpegWindows.clear();
    notifyListeners();
  }

  void _writeHeader(StringBuffer buffer, int entries, {String? part}) {
    buffer
      ..writeln('Moon TV diagnostic report')
      ..writeln('Generated: ${DateTime.now().toIso8601String()}')
      ..writeln('App: ${_deviceInfo.appName} ${_deviceInfo.appVersion}')
      ..writeln('Device: ${_deviceInfo.name} (${_deviceInfo.id})')
      ..writeln('Entries: $entries');
    if (part != null) buffer.writeln('Part: $part');
    buffer
      ..writeln('Platform: ${defaultTargetPlatform.name}')
      ..writeln('=' * 60);
  }

  /// The FFmpeg windows still open at export time, which have not written
  /// their line yet.
  List<String> _openFfmpegWindowLines() {
    final now = _now();
    return [
      for (final e in _ffmpegWindows.entries)
        if (e.value.dropped != 0)
          LogEntry(
            time: now,
            level: LogLevel.warning,
            category: LogCategory.playback,
            message: _ffmpegDropSummary(e.key, e.value, now, soFar: true),
          ).format(),
    ];
  }

  /// [maxEntries] bounds the report to that many of the newest entries.
  String exportText({int? maxEntries}) {
    var start = 0;
    if (maxEntries != null && _entries.length > maxEntries) {
      start = _entries.length - maxEntries;
    }
    final buffer = StringBuffer();
    _writeHeader(buffer, _entries.length - start);
    for (final entry in _entries.skip(start)) {
      buffer.writeln(entry.format());
    }
    _openFfmpegWindowLines().forEach(buffer.writeln);
    return buffer.toString();
  }

  /// The report "Send report" uploads: every entry of the last [window]
  /// (A3), as documents of at most [maxPartBytes] UTF-8 bytes each, NEWEST
  /// PART FIRST, so the part holding the failure is the one sent first and
  /// the one a partial upload still delivers. Entries run oldest to newest
  /// inside each part, and every part has the full header plus
  /// `Part: i of n` with the time span it covers.
  List<String> exportReportParts({
    Duration window = uploadWindow,
    int maxPartBytes = uploadPartMaxBytes,
  }) {
    final cutoff = _now().subtract(window);
    final lines = <String>[
      for (final e in _entries)
        if (!e.time.isBefore(cutoff)) e.format(),
      ..._openFfmpegWindowLines(),
    ];
    // Header room: the header is a few hundred bytes; keep a generous margin.
    final budget = maxPartBytes - 1024;
    final parts = <List<String>>[];
    var current = <String>[];
    var bytes = 0;
    // Newest first: fill from the end, so the first part is the newest.
    for (final line in lines.reversed) {
      final n = utf8.encode(line).length + 1;
      if (current.isNotEmpty && bytes + n > budget) {
        parts.add(current);
        current = <String>[];
        bytes = 0;
      }
      current.add(line);
      bytes += n;
    }
    if (current.isNotEmpty || parts.isEmpty) parts.add(current);
    final out = <String>[];
    for (var i = 0; i < parts.length; i++) {
      final chronological = parts[i].reversed.toList();
      final span = chronological.isEmpty
          ? ''
          : ', ${chronological.first.split(' ').first} to '
              '${chronological.last.split(' ').first}';
      final buffer = StringBuffer();
      _writeHeader(buffer, chronological.length,
          part: '${i + 1} of ${parts.length} (newest first$span)');
      chronological.forEach(buffer.writeln);
      out.add(buffer.toString());
    }
    return out;
  }

  /// The previous run's log as upload documents ([splitDocumentForUpload]),
  /// or none: none when there is no previous run kept, or when this run is
  /// already [uploadWindow] old, since a report sent that late is about this
  /// run.
  List<String> exportPreviousRunParts({
    int maxPartBytes = uploadPartMaxBytes,
  }) {
    final source = previousRun;
    final started = source?.runStartedAt;
    if (source == null || started == null) return const <String>[];
    if (_now().difference(started) >= uploadWindow) return const <String>[];
    final text = source.readPreviousRun();
    if (text == null || text.trim().isEmpty) return const <String>[];
    return splitDocumentForUpload(text, maxBytes: maxPartBytes);
  }

  /// [text] as documents of at most [maxBytes] UTF-8 bytes (Jellyfin refuses
  /// a client log of 1,000,000 bytes or more), each with [text]'s header (up
  /// to its first rule line) and `Part i of n`, NEWEST PART FIRST: a partial
  /// upload still delivers the minutes nearest the end.
  static List<String> splitDocumentForUpload(
    String text, {
    int maxBytes = uploadPartMaxBytes,
  }) {
    const rule = '============================================================\n';
    final ruleAt = text.indexOf(rule);
    final header = ruleAt >= 0 && ruleAt < 4096
        ? text.substring(0, ruleAt + rule.length)
        : '';
    final body = text.substring(header.length);
    final budget = maxBytes - utf8.encode(header).length - 256;
    final parts = <String>[];
    final current = <String>[];
    var bytes = 0;
    final lines = body.split('\n');
    if (lines.isNotEmpty && lines.last.isEmpty) lines.removeLast();
    for (final line in lines.reversed) {
      // One line longer than a part is cut to fit (it never is in practice:
      // log entries are capped at 8 KB).
      var l = line;
      while (utf8.encode(l).length + 1 > budget && l.isNotEmpty) {
        l = l.substring(0, l.length ~/ 2);
      }
      final n = utf8.encode(l).length + 1;
      if (current.isNotEmpty && bytes + n > budget) {
        parts.add(current.reversed.join('\n'));
        current.clear();
        bytes = 0;
      }
      current.add(l);
      bytes += n;
    }
    if (current.isNotEmpty || parts.isEmpty) {
      parts.add(current.reversed.join('\n'));
    }
    return [
      for (var i = 0; i < parts.length; i++)
        '${header}Part ${i + 1} of ${parts.length} (newest first)\n${parts[i]}\n',
    ];
  }

  /// Uploads the current report to the active server, this run's parts
  /// first and then the previous run's ([exportPreviousRunParts]).
  ///
  /// Returns the server-assigned file name on success. Throws [StateError] if
  /// no server is active or the server does not support client log upload.
  Future<String?> uploadToServer() async {
    final MediaServerClient client;
    try {
      client = _clientFactory.getActiveClient();
    } on StateError {
      throw StateError('No active server to send the report to.');
    }
    final api = client.clientLogApi;
    if (api == null) {
      throw StateError(
        'This server does not support diagnostic report uploads.',
      );
    }
    final parts = exportReportParts();
    final previousParts = exportPreviousRunParts();
    log(
      LogCategory.general,
      'Uploading diagnostic report (${_entries.length} entries held, the '
      'last ${uploadWindow.inMinutes} min'
      '${previousParts.isEmpty ? '' : ', and the previous run in '
          '${previousParts.length} '
          'part${previousParts.length == 1 ? '' : 's'}'}) to '
      '${client.baseUrl}',
      level: LogLevel.info,
    );
    final names = <String>[];
    for (final part in [...parts, ...previousParts]) {
      final name = await api.uploadDocument(part);
      if (name != null) names.add(name);
    }
    final fileName = names.isEmpty ? null : names.join(', ');
    log(
      LogCategory.general,
      'Diagnostic report uploaded: ${fileName ?? '(unnamed)'}',
      level: LogLevel.info,
    );
    return fileName;
  }

  @override
  void dispose() {
    _prefs.removeListener(_onPrefsChanged);
    if (identical(ServerLog.sink, _onServerLog)) {
      ServerLog.sink = null;
    }
    super.dispose();
  }

  static LogCategory _categoryFromName(String name) {
    for (final c in LogCategory.values) {
      if (c.label == name) return c;
    }
    return LogCategory.general;
  }

  static LogLevel _levelFromServer(ServerLogLevel level) => switch (level) {
    ServerLogLevel.debug => LogLevel.debug,
    ServerLogLevel.info => LogLevel.info,
    ServerLogLevel.warning => LogLevel.warning,
    ServerLogLevel.error => LogLevel.error,
  };

  static int _devLevel(LogLevel level) => switch (level) {
    LogLevel.debug => 500,
    LogLevel.info => 800,
    LogLevel.warning => 900,
    LogLevel.error => 1000,
  };

  String _redact(String text) => redact(text);

  /// Removes server hosts and credentials from [text] before it can reach a
  /// diagnostic report, the clipboard or a crash upload. Public so other
  /// diagnostic lines built outside [log] can apply the same rule.
  static String redact(String text) {
    var out = text;
    if (_credentialHint.hasMatch(out)) {
      out = out.replaceAllMapped(
        _credentialQueryRegex,
        (m) => '${m.group(1)}[REDACTED]',
      );
      out = out.replaceAllMapped(_credentialHeaderRegex, (m) {
        if (m.group(1) != null) {
          final quoted = m.group(2)!.startsWith('"');
          return '${m.group(1)}${quoted ? '"[REDACTED]"' : '[REDACTED]'}';
        }
        if (m.group(3) != null) return '${m.group(3)}[REDACTED]';
        return '${m.group(5)}[REDACTED]';
      });
      out = out.replaceAllMapped(
        _credentialJsonRegex,
        (m) => '${m.group(1)}"[REDACTED]"',
      );
      out = out.replaceAllMapped(
        _pairingLinkRegex,
        (m) => '${m.group(1)}[REDACTED]',
      );
      out = out.replaceAllMapped(
        _bearerRegex,
        (m) => '${m.group(1)}[REDACTED]',
      );
    }
    if (_placeHint.hasMatch(out)) {
      out = out.replaceAllMapped(
        _placeQueryRegex,
        (m) => '${m.group(1)}[REDACTED]',
      );
    }
    if (out.contains('://')) {
      out = out.replaceAllMapped(_redactRegex, (match) {
        return '${match.group(1)}[REDACTED]';
      });
    }
    return out;
  }
}
