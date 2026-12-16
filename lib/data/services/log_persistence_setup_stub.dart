import 'crash_report_service.dart';
import 'log_service.dart';

/// The web has no file system: the ring stays in memory only.
Future<void> startLogPersistence({
  required LogService logs,
  required CrashReportService crashes,
  required String appVersion,
}) async {}
