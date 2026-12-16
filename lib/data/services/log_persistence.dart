import 'dart:async';
import 'dart:convert';
import 'dart:io';

/// The diagnostic log ring, kept on disk as well, so the minutes before a
/// memory kill survive it.
///
/// WHY. No Dart handler runs on a memory kill, so a ring that lived only in
/// memory lost everything before it, and a report sent after the relaunch
/// covered only the seconds after it. Every line the ring takes is also
/// appended to a file here, and a run that ended while the app was in front
/// (a kill, not a close) leaves its last lines for the next launch to send as
/// one report ([takeUnexpectedEnd]).
///
/// THE PREVIOUS RUN. Whatever way the last run ended (a kill in front, a
/// force quit, a close, an install), its lines are kept for ONE launch
/// ([readPreviousRun]) and "Send report" includes them while the new run is
/// young (LogService.uploadToServer). A force quit passes through paused and
/// hidden before the process goes, so the run mark says "not in front" and
/// the unexpected-end report never covers it; this copy does.
///
/// BOUNDED. Two segments of [segmentBytes] each (about 2 MB together): when
/// the current one passes its size it becomes the previous one and the oldest
/// is dropped. The unexpected-end report and the previous-run copy are each
/// at most the same two segments (the previous-run copy is cut to
/// [previousRunMaxBytes], newest lines kept); the unexpected-end report goes
/// once it is sent, and the previous-run copy is replaced at every start.
///
/// WRITES are batched: lines collect in memory and go to disk every
/// [flushEvery] (and at once when the app leaves the front), so a kill loses
/// at most that much. Every disk error is swallowed: the log must never be the
/// thing that breaks the app.
///
/// THE RUN MARK. A small file says whether this run is in front. Written at
/// start (in front), and by [markInFront] from the lifecycle (resumed: in
/// front; paused, hidden or detached: not). At the next start, a mark still
/// saying "in front" for the SAME app version means the process died there.
/// A new version is an install, not a kill, and is never reported as one.
class LogPersistence {
  LogPersistence(
    this.directory, {
    this.segmentBytes = defaultSegmentBytes,
    this.flushEvery = const Duration(seconds: 2),
    DateTime Function()? clock,
  }) : _now = clock ?? DateTime.now;

  static const int defaultSegmentBytes = 1024 * 1024;
  static const String currentName = 'diagnostic-log.txt';
  static const String previousName = 'diagnostic-log.1.txt';
  static const String markName = 'diagnostic-run.json';
  static const String unexpectedEndName = 'diagnostic-unexpected-end.txt';
  static const String previousRunName = 'diagnostic-previous-run.txt';

  final Directory directory;
  final int segmentBytes;
  final Duration flushEvery;
  final DateTime Function() _now;

  final List<String> _pending = <String>[];
  Timer? _timer;
  bool _started = false;
  Future<void> _writing = Future<void>.value();
  String _version = '';

  File get _current => File('${directory.path}/$currentName');
  File get _previous => File('${directory.path}/$previousName');
  File get _mark => File('${directory.path}/$markName');
  File get _unexpected => File('${directory.path}/$unexpectedEndName');
  File get _previousRun => File('${directory.path}/$previousRunName');

  /// The most the previous-run copy holds: the two segments' bound. The
  /// header comes on top of it.
  int get previousRunMaxBytes => 2 * segmentBytes;

  DateTime? _runStartedAt;

  /// When this run opened the log, or null before [start] succeeded.
  DateTime? get runStartedAt => _runStartedAt;

  /// Opens the log for this run. The previous run's two segments become the
  /// previous-run copy (older then newer, cut to [previousRunMaxBytes]),
  /// whatever way that run ended; when it ended while in front on the same
  /// [appVersion], they become the unexpected-end report as well. Either way
  /// the segments then start empty.
  Future<void> start({required String appVersion}) async {
    _version = appVersion;
    try {
      directory.createSync(recursive: true);
      final mark = _readMark();
      final endedInFront = mark != null &&
          mark['inFront'] == true &&
          mark['version'] == appVersion;
      final body = StringBuffer();
      for (final f in [_previous, _current]) {
        if (f.existsSync()) body.write(f.readAsStringSync());
      }
      final lines = body.toString();
      if (endedInFront) {
        final buffer = StringBuffer()
          ..writeln('Moon TV: the previous run ended while the app was in '
              'front, without closing (a memory kill or a crash the app '
              'could not catch).')
          ..writeln('Run started: ${mark['started'] ?? 'unknown'}; last '
              'marked in front: ${mark['at'] ?? 'unknown'}; '
              'app ${mark['version']}')
          ..writeln('=' * 60)
          ..write(lines);
        _unexpected.writeAsStringSync(buffer.toString(), flush: true);
      }
      _keepPreviousRun(lines, mark, appVersion: appVersion);
      for (final f in [_previous, _current]) {
        if (f.existsSync()) f.deleteSync();
      }
      final now = _now();
      _writeMark(inFront: true, started: now);
      _runStartedAt = now;
      _started = true;
    } catch (_) {
      _started = false;
    }
  }

  /// Writes the previous run's [lines] as the previous-run copy, replacing
  /// the one before. A run that logged nothing leaves no copy, so a copy is
  /// never more than one launch old.
  void _keepPreviousRun(
    String lines,
    Map<String, Object?>? mark, {
    required String appVersion,
  }) {
    if (lines.trim().isEmpty) {
      if (_previousRun.existsSync()) _previousRun.deleteSync();
      return;
    }
    final String ending;
    if (mark == null) {
      ending = 'how it ended is not known';
    } else if (mark['inFront'] == true) {
      ending = mark['version'] == appVersion
          ? 'it ended while the app was in front, without closing'
          : 'it ended while the app was in front, and a new build was '
              'installed after it';
    } else {
      ending = 'it ended after the app left the front (closed, '
          'force-quit or suspended)';
    }
    final header = StringBuffer()
      ..writeln("Moon TV: the previous run's log, kept for one launch; "
          '$ending.')
      ..writeln('Run started: ${mark?['started'] ?? 'unknown'}; last '
          'mark: ${mark?['at'] ?? 'unknown'}; app '
          '${mark?['version'] ?? 'unknown'}')
      ..writeln('=' * 60);
    _previousRun.writeAsStringSync(
      '$header${tailOf(lines, previousRunMaxBytes)}',
      flush: true,
    );
  }

  /// The newest part of [text] that fits in [maxBytes] UTF-8 bytes, starting
  /// on a line boundary, with a line saying how much went.
  static String tailOf(String text, int maxBytes) {
    final bytes = utf8.encode(text);
    if (bytes.length <= maxBytes) return text;
    var start = bytes.length - maxBytes;
    // Never start inside a multi-byte character, then start on a new line.
    while (start < bytes.length && (bytes[start] & 0xC0) == 0x80) {
      start++;
    }
    final nl = bytes.indexOf(0x0A, start);
    if (nl >= 0 && nl + 1 < bytes.length) start = nl + 1;
    return '[cut: $start older bytes]\n'
        '${utf8.decode(bytes.sublist(start), allowMalformed: true)}';
  }

  /// One formatted log line.
  void add(String line) {
    if (!_started) return;
    _pending.add(line);
    _timer ??= Timer(flushEvery, () {
      _timer = null;
      unawaited(flush());
    });
  }

  /// Writes what is pending now. Serialised, so lines keep their order.
  Future<void> flush() {
    _timer?.cancel();
    _timer = null;
    if (!_started || _pending.isEmpty) return _writing;
    final text = '${_pending.join('\n')}\n';
    _pending.clear();
    _writing = _writing.then((_) => _append(text));
    return _writing;
  }

  Future<void> _append(String text) async {
    try {
      await _current.writeAsString(text, mode: FileMode.append, flush: true);
      if (_current.lengthSync() > segmentBytes) {
        if (_previous.existsSync()) _previous.deleteSync();
        _current.renameSync(_previous.path);
      }
    } catch (_) {}
  }

  /// The lifecycle: in front (resumed) or not (paused, hidden, detached).
  /// Leaving the front writes what is pending first.
  Future<void> markInFront(bool inFront) async {
    if (!_started) return;
    if (!inFront) await flush();
    try {
      _writeMark(inFront: inFront);
    } catch (_) {}
  }

  /// The report a run that ended in front left, or null. It stays on disk
  /// until [clearUnexpectedEnd] (after its upload).
  String? takeUnexpectedEnd() {
    try {
      return _unexpected.existsSync() ? _unexpected.readAsStringSync() : null;
    } catch (_) {
      return null;
    }
  }

  void clearUnexpectedEnd() {
    try {
      if (_unexpected.existsSync()) _unexpected.deleteSync();
    } catch (_) {}
  }

  /// The previous run's log (header first), or null when it left none. It
  /// stays on disk until the next start replaces it.
  String? readPreviousRun() {
    try {
      return _previousRun.existsSync() ? _previousRun.readAsStringSync() : null;
    } catch (_) {
      return null;
    }
  }

  /// Bytes on disk now: both segments (the bound is about 2 x [segmentBytes]).
  int get segmentsBytes {
    var n = 0;
    for (final f in [_current, _previous]) {
      try {
        if (f.existsSync()) n += f.lengthSync();
      } catch (_) {}
    }
    return n;
  }

  Map<String, Object?>? _readMark() {
    try {
      if (!_mark.existsSync()) return null;
      final decoded = jsonDecode(_mark.readAsStringSync());
      return decoded is Map ? decoded.cast<String, Object?>() : null;
    } catch (_) {
      return null;
    }
  }

  String? _startedAt;

  void _writeMark({required bool inFront, DateTime? started}) {
    if (started != null) _startedAt = started.toIso8601String();
    _mark.writeAsStringSync(
      jsonEncode({
        'version': _version,
        'inFront': inFront,
        'started': _startedAt,
        'at': _now().toIso8601String(),
      }),
      flush: true,
    );
  }

  void dispose() {
    _timer?.cancel();
    _timer = null;
  }
}
