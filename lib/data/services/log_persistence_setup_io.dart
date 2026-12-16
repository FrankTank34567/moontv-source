import 'dart:async';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:path_provider/path_provider.dart';

import 'crash_report_service.dart';
import 'log_persistence.dart';
import 'log_service.dart';

/// Opens the on-disk copy of the diagnostic log (log_persistence.dart), hands
/// the crash reports the previous run's unexpected end and the log service
/// the previous run's log, and follows the app's lifecycle so the run mark
/// says whether the app is in front.
Future<void> startLogPersistence({
  required LogService logs,
  required CrashReportService crashes,
  required String appVersion,
}) async {
  try {
    final support = await getApplicationSupportDirectory();
    final persistence = _AppLogPersistence(
      Directory('${support.path}/diagnostic-log'),
    );
    await persistence.start(appVersion: '$appVersion ${_buildStamp()}');
    logs.persistLine = persistence.add;
    logs.previousRun = persistence;
    crashes.unexpectedEnd = persistence;
    WidgetsBinding.instance.addObserver(_InFrontObserver(persistence));
  } catch (_) {
    // Without a disk the ring stays in memory, as before.
  }
}

/// When this build was installed: the executable's own date. An install kills
/// a running app while in front and keeps the version string, so without this
/// every deploy would read as a memory kill.
String _buildStamp() {
  try {
    return File(Platform.resolvedExecutable)
        .statSync()
        .modified
        .toUtc()
        .toIso8601String();
  } catch (_) {
    return '';
  }
}

class _AppLogPersistence extends LogPersistence
    implements UnexpectedEndReport, PreviousRunLog {
  _AppLogPersistence(super.directory);
}

class _InFrontObserver with WidgetsBindingObserver {
  _InFrontObserver(this._persistence);

  final LogPersistence _persistence;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        unawaited(_persistence.markInFront(true));
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
      case AppLifecycleState.detached:
        unawaited(_persistence.markInFront(false));
      case AppLifecycleState.inactive:
        // A moment's overlay (Siri, the control centre): still in front, but
        // what is pending goes to disk now.
        unawaited(_persistence.flush());
    }
  }
}
