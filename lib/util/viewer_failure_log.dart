import 'package:get_it/get_it.dart';

import '../data/services/log_service.dart';

/// Writes a failure the viewer has just been told about in plain words to
/// the diagnostic log, which redacts it (warning level).
///
/// The failure's own text (a DioException, a platform error, a server reply)
/// goes here and never onto the screen: standing rule 13, audit CO-2
/// (2026-09-24). A no-op when there is no log to write to.
void logViewerFailure(
  String what,
  Object? error, {
  LogCategory category = LogCategory.general,
}) {
  if (!GetIt.instance.isRegistered<LogService>()) return;
  GetIt.instance<LogService>().log(
    category,
    what,
    level: LogLevel.warning,
    error: error,
  );
}
