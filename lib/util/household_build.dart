/// Whether this is one of the household's own builds, installed by hand
/// (the owner 2026-11-09, review decision 2: "hide it in the App Store build").
///
/// The household's test aids (today: the iPhone's "Act as if away from
/// home" in Settings > Connect to home) are drawn only in these builds.
///
/// OPT-IN, so a build that forgets the flag is the App Store one:
/// `--dart-define=MOONTV_HOUSEHOLD_BUILD=true` is passed by build-tvos.sh on
/// its debug and profile lines and by
/// tool/ios_free_team/build_and_install.sh (the Mac-signed household
/// builds). build-tvos.sh's release line and tool/app_store/archive.sh never
/// pass it, and archive.sh refuses a DART_DEFINES that does.
///
/// One explicit define, not inferred from another flag (the YouTube streams
/// or the test remote), so each rule can change without moving the others.
library;

import 'package:flutter/foundation.dart' show visibleForTesting;

/// The build's own answer.
const bool kHouseholdBuild = bool.fromEnvironment('MOONTV_HOUSEHOLD_BUILD');

/// A test's answer instead of the build's. Read only inside an assert, so a
/// release or profile build (asserts off) always answers the const.
@visibleForTesting
bool? debugHouseholdBuild;

/// Whether the household's test aids are drawn and obeyed here.
bool get householdBuild {
  var v = kHouseholdBuild;
  assert(() {
    v = debugHouseholdBuild ?? v;
    return true;
  }());
  return v;
}
