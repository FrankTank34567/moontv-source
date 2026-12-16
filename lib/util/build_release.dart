/// Which build this is, as the About screen and the sign-in footer show it
/// (the owner, 2026-10-05: the release tag in the app's version, "Yes").
///
/// `build-tvos.sh` passes `--dart-define=MOONTV_RELEASE=<id>`: the
/// `MOONTV_RELEASE` it was given (a site release tag such as
/// `release/2026-10-05.2`, or anything the person building names), else the
/// app repository's exact tag, else its short commit hash. A build made any
/// other way carries none, and the version reads as it always did.
library;

/// The raw identifier the build was given; empty when none was.
const String kMoonTvRelease = String.fromEnvironment('MOONTV_RELEASE');

/// The identifier short enough to read on a television: `release/` dropped
/// from a tag, anything but letters, digits, `.`, `-` and `_` dropped, at
/// most 24 characters. Empty when there is nothing to show.
String releaseLabel([String raw = kMoonTvRelease]) {
  var s = raw.trim();
  if (s.startsWith('release/')) s = s.substring('release/'.length);
  s = s.replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '');
  if (s.length > 24) s = s.substring(0, 24);
  return s;
}

/// "2.5.1 (2026-10-05.2)", or [version] alone when the build carries no
/// identifier.
String versionWithRelease(String version, [String raw = kMoonTvRelease]) {
  final label = releaseLabel(raw);
  if (label.isEmpty) return version;
  if (version.trim().isEmpty) return label;
  return '$version ($label)';
}
