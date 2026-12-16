/// The `MTV-` diagnostic probes, and the one switch that decides whether they
/// write anything.
///
/// WHY THIS EXISTS. An audit on 2026-09-13 measured 103 `MTV-` probes in the
/// Dart layer and found that 99 of them survived a release build. `print` and
/// `debugPrint` are not compiled out of release AOT, and neither is
/// `dart:developer`'s `log()`. Several of those probes fire on every key event
/// or every scroll notification, and two of them wrote the viewer's own data:
/// the raw typed search query, and an unredacted media path.
///
/// Apple, Generating log messages from your code: "Log messages that contain
/// sensitive user data present a potential problem for users, because anyone
/// with access to the logs or the user's computer can see the information. To
/// protect the privacy of your users, try to limit your log messages to static
/// strings and numbers that you define. If you must include dynamically
/// generated data in your messages, redact any values that contain sensitive
/// user information."
/// https://developer.apple.com/documentation/os/generating-log-messages-from-your-code
///
/// WHAT THIS IS NOT. It is not a way to turn the probes off. Several of them
/// are load bearing for diagnosis that is still open right now, `MTV-OSD`,
/// `MTV-SEEKAXIS` and `MTV-COLD` among them, and they are all exactly as loud
/// in a debug build as they were before. What changes is that a release build
/// writes none of them.
///
/// HOW TO USE IT. Prefer the guarded statement form at any site that fires
/// often or builds an expensive string:
///
/// ```dart
/// if (mtvProbes) debugPrint('MTV-THING $value');
/// ```
///
/// [kReleaseMode] is a compile-time constant, so in a release AOT build that
/// whole statement, the string interpolation included, folds away to nothing.
/// [mtvProbe] is the convenient form for a site that is not hot; there the
/// message is still built before the call and then dropped, which costs a
/// string and no output.
library;

import 'package:flutter/foundation.dart';

/// True in debug and profile builds, false in release.
///
/// Profile is included deliberately: a profile build is a diagnostic build,
/// and the probes are diagnostics.
const bool mtvProbes = !kReleaseMode;

/// Writes one probe line in a non-release build.
/// Optional second destination for probe lines, set at start-up (profile and
/// debug builds only) to the app's own log, so a diagnostic report uploaded
/// from the television carries the probes that otherwise reach only the device
/// console, which cannot be read from the build machine. Added 2026-09-24.
void Function(String)? mtvProbeSink;

/// The playback drawer's focused control by name ("LiveOverlay.home"), for
/// the test remote's /state: a profile build keeps no FocusNode labels, so
/// an unattended check could not otherwise walk the row to a named control.
/// Null when no drawer control holds the ring.
String? mtvFocusName;

void mtvProbe(String message) {
  if (!mtvProbes) return;
  debugPrint(message);
  final sink = mtvProbeSink;
  if (sink != null) {
    try {
      sink(message);
    } catch (_) {
      // A probe must never become a failure of its own.
    }
  }
}

/// Replaces the parts of a URL a viewer would not want in a log with a
/// placeholder, keeping the shape that makes the line worth reading.
///
/// Scheme, host and the last path segment's extension survive. The path, the
/// query and any userinfo do not, because between them they carry what is
/// being watched and where the household's server lives.
String mtvRedactUrl(String raw) {
  final uri = Uri.tryParse(raw);
  if (uri == null || uri.scheme.isEmpty) return '<redacted>';
  final segments = uri.pathSegments;
  final tail = segments.isEmpty ? '' : segments.last;
  final dot = tail.lastIndexOf('.');
  final extension = dot > 0 ? tail.substring(dot) : '';
  final query = uri.query.isEmpty ? '' : '?<redacted>';
  return '${uri.scheme}://${uri.host}/<redacted>$extension$query';
}

/// Replaces free text a viewer typed or a title they chose with its length.
///
/// A probe usually wants to know whether the text was empty, short or long,
/// and that is what this keeps. What they actually typed is theirs.
String mtvRedactText(String? raw) {
  if (raw == null) return '<null>';
  if (raw.isEmpty) return '<empty>';
  return '<${raw.runes.length} chars>';
}
