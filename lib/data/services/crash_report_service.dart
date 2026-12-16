import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart' show visibleForTesting;

import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../preference/user_preferences.dart';
import '../../util/artwork_error_filter.dart';
import 'log_service.dart';
import 'media_server_client_factory.dart';

/// What the global error handlers do with an uncaught error: a picture that
/// did not load is one warning line in the diagnostic log and nothing more
/// (the owner, 2026-10-23: artwork 404s and wake-up timeouts are not crashes;
/// [isArtworkLoadFailure]); anything else is logged as a crash and stored as a
/// pending report, once per signature per run. True when a report was stored.
bool captureUncaughtError(
  Object error,
  StackTrace? stack, {
  String? library,
  required LogService logs,
  required CrashReportService crashes,
}) {
  final errorLine = error.toString().split('\n').first;
  if (isArtworkLoadFailure(error, stack, library: library)) {
    logs.logNotice(
      LogCategory.network,
      'Artwork not loaded (kept out of crash reports): $errorLine',
    );
    return false;
  }
  final frameLine = stack?.toString().split('\n').first.trim() ?? '';
  // Redacted too (privacy audit 2026-11-15): the signature is stored with
  // the pending report in shared preferences, and an error line can carry a
  // URL with a token in its query.
  final signature = LogService.redact('$errorLine @ $frameLine');
  if (!crashes.shouldCapture(signature)) return false;
  logs.logCrash(
    'Uncaught: $errorLine',
    stack == null ? error : '$error\n$stack',
  );
  unawaited(crashes.record(signature, logs.exportText(maxEntries: 300)));
  return true;
}

/// The report a run that ended while in front left behind (a memory kill):
/// LogPersistence on devices with a file system, nothing on the web.
abstract interface class UnexpectedEndReport {
  /// The report's text, or null when there is none.
  String? takeUnexpectedEnd();

  /// Forgets it (after its upload, or when consent is withdrawn).
  void clearUnexpectedEnd();
}

/// Holds crash reports captured by the global error handlers until a server
/// that accepts them is available, then uploads and removes them.
///
/// Reports go to SharedPreferences rather than a file so the same code runs
/// on web, and they are written at capture time so a later hard kill loses
/// nothing. Capture is always local. Whether anything leaves the device is
/// gated on [UserPreferences.crashReportsEnabled].
class CrashReportService {
  CrashReportService(this._prefs, this._clientFactory) {
    _lastSeenUploadEnabled = _uploadEnabled;
    _prefs.addListener(_onPrefsChanged);
  }

  static const String storageKey = 'pending_crash_reports';
  static const int _maxStoredReports = 3;
  static const int _maxReportChars = 64 * 1024;
  static const int _maxSignaturesPerRun = 5;
  static const Duration _maxReportAge = Duration(days: 14);

  final UserPreferences _prefs;
  final MediaServerClientFactory _clientFactory;

  /// Set at launch once the on-disk log is open (log_persistence_setup).
  UnexpectedEndReport? unexpectedEnd;

  final Set<String> _capturedThisRun = <String>{};
  bool _lastSeenUploadEnabled = true;
  bool _flushing = false;

  bool get _uploadEnabled => _prefs.get(UserPreferences.crashReportsEnabled);

  void _onPrefsChanged() {
    final enabled = _uploadEnabled;
    if (enabled == _lastSeenUploadEnabled) return;
    _lastSeenUploadEnabled = enabled;
    if (!enabled) {
      // Consent was withdrawn, so what is already captured should not go
      // either.
      clearPending();
      unexpectedEnd?.clearUnexpectedEnd();
    }
  }

  /// Whether a crash with this [signature] is worth capturing this run. A
  /// persistent build error fires the framework handler every frame, so the
  /// first sighting wins and the rest are dropped before any work happens.
  bool shouldCapture(String signature) {
    if (_capturedThisRun.contains(signature)) return false;
    if (_capturedThisRun.length >= _maxSignaturesPerRun) return false;
    _capturedThisRun.add(signature);
    return true;
  }

  /// Persists [reportText] for [signature], replacing any pending report with
  /// the same signature so a crash that happens every launch keeps one report
  /// rather than filling every slot with copies.
  Future<void> record(String signature, String reportText) async {
    final text = capReportText(reportText);
    final reports = await _load();
    reports.removeWhere((r) => r.signature == signature);
    reports.add(
      _PendingReport(signature: signature, time: DateTime.now(), text: text),
    );
    while (reports.length > _maxStoredReports) {
      reports.removeAt(0);
    }
    await _save(reports);
  }

  /// [reportText] cut to [_maxReportChars], keeping its header and its
  /// NEWEST entries: the crash itself is the last entry of the dump.
  ///
  /// It used to keep the first 64 K characters, which is the OLDEST part of
  /// the dump. Both of the owner's 2026-10-13/14 reports reached the server this
  /// way (300 entries asked for, about 160 kept), each ending about twenty
  /// seconds before the crash line it was captured for
  /// (DIAG-LIVE-STUTTER-CALM-BLACKOUT-2026-10-16, A3).
  @visibleForTesting
  static String capReportText(String reportText) {
    if (reportText.length <= _maxReportChars) return reportText;
    const rule = '============================================================\n';
    final ruleAt = reportText.indexOf(rule);
    final header = ruleAt >= 0 && ruleAt < 2048
        ? reportText.substring(0, ruleAt + rule.length)
        : '';
    final marker = '[cut: ${reportText.length - _maxReportChars} older '
        'characters]\n';
    final keep = _maxReportChars - header.length - marker.length;
    var start = reportText.length - keep;
    // Start on a line boundary when there is one.
    final nl = reportText.indexOf('\n', start);
    if (nl >= 0 && nl + 1 < reportText.length) start = nl + 1;
    return '$header$marker${reportText.substring(start)}';
  }

  /// Uploads every pending report to the active server, removing each one
  /// only after its upload succeeds. Quietly does nothing when uploads are
  /// disabled, no server is signed in, or the server has no client log
  /// endpoint, which is the Emby case.
  Future<void> flushPending() async {
    if (!_uploadEnabled || _flushing) return;
    _flushing = true;
    try {
      final reports = await _load();
      final unexpected = unexpectedEnd?.takeUnexpectedEnd();
      if (reports.isEmpty && unexpected == null) return;

      final ClientLogApi? api;
      try {
        api = _clientFactory.getActiveClient().clientLogApi;
      } on StateError {
        return;
      }
      if (api == null) return;

      // The minutes before a memory kill (log_persistence.dart): several
      // documents under the server's size limit, newest first, and gone from
      // the device only when every part went.
      if (unexpected != null) {
        var sent = true;
        for (final part in splitForUpload(unexpected)) {
          try {
            await api.uploadDocument(part);
          } catch (_) {
            sent = false;
            break;
          }
        }
        if (sent) unexpectedEnd?.clearUnexpectedEnd();
      }

      while (reports.isNotEmpty) {
        try {
          await api.uploadDocument(reports.first.text);
        } catch (_) {
          // Leave the rest for the next launch.
          break;
        }
        reports.removeAt(0);
        await _save(reports);
      }
    } finally {
      _flushing = false;
    }
  }

  /// [text] as upload documents, newest part first
  /// ([LogService.splitDocumentForUpload]).
  @visibleForTesting
  static List<String> splitForUpload(
    String text, {
    int maxBytes = LogService.uploadPartMaxBytes,
  }) =>
      LogService.splitDocumentForUpload(text, maxBytes: maxBytes);

  Future<void> clearPending() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(storageKey);
  }

  Future<List<_PendingReport>> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(storageKey);
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return [];
      final cutoff = DateTime.now().subtract(_maxReportAge);
      final reports = <_PendingReport>[];
      for (final item in decoded.whereType<Map>()) {
        final report = _PendingReport.fromJson(item.cast<String, dynamic>());
        if (report != null && report.time.isAfter(cutoff)) {
          reports.add(report);
        }
      }
      return reports;
    } catch (_) {
      return [];
    }
  }

  Future<void> _save(List<_PendingReport> reports) async {
    final prefs = await SharedPreferences.getInstance();
    if (reports.isEmpty) {
      await prefs.remove(storageKey);
      return;
    }
    await prefs.setString(
      storageKey,
      jsonEncode([for (final r in reports) r.toJson()]),
    );
  }

  void dispose() {
    _prefs.removeListener(_onPrefsChanged);
  }
}

class _PendingReport {
  final String signature;
  final DateTime time;
  final String text;

  const _PendingReport({
    required this.signature,
    required this.time,
    required this.text,
  });

  static _PendingReport? fromJson(Map<String, dynamic> json) {
    final signature = json['signature'];
    final time = DateTime.tryParse(json['time'] as String? ?? '');
    final text = json['text'];
    if (signature is! String || time == null || text is! String) return null;
    return _PendingReport(signature: signature, time: time, text: text);
  }

  Map<String, dynamic> toJson() => {
    'signature': signature,
    'time': time.toIso8601String(),
    'text': text,
  };
}
