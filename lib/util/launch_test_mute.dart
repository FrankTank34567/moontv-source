// DIAGNOSTIC ONLY. NEVER IN A RELEASE.
//
// Whether a diagnostic build's launch asked to start silent: MOONTV_TEST_MUTE=1
// in the launch environment (`devicectl device process launch -e
// '{"MOONTV_TEST_MUTE":"1"}'`), or the same as a launch argument
// (`... com.moontv.app MOONTV_TEST_MUTE=1`, or `-MOONTV_TEST_MUTE 1`).
//
// WHY NOT `Platform.environment` (2026-11-21). The remote read
// `Platform.environment['MOONTV_TEST_MUTE']`, and every overnight proof since
// 2026-11-15 found the box unmuted until `/mute` arrived. Dart's
// `Platform.environment` is always empty on iOS and tvOS: the Dart VM's
// `Platform::Environment`, built for iOS, returns an empty array ("On iOS,
// environment variables are seldom used. Wire this up if someone needs it",
// dart-lang/sdk runtime/bin/platform_macos.cc, `#if DART_HOST_OS_IOS`),
// whatever the process was launched with. So the variable is read here with
// libc's own `getenv`, and the arguments with `_NSGetArgv`, through dart:ffi;
// the native host logs at launch which of the two arrived (MTV-REMOTE launch
// mute ask). Called only from the test remote's guarded body
// (debug_remote_server.dart), so a real or store build compiles it away.
import 'launch_test_mute_stub.dart'
    if (dart.library.ffi) 'launch_test_mute_ffi.dart'
    as impl;

/// The name, in the environment and in the arguments.
const String launchTestMuteName = 'MOONTV_TEST_MUTE';

/// Where the ask came from: `environment`, `argument`, or null for none.
String? launchTestMuteSource() => launchTestMuteSourceFrom(
  environmentValue: impl.launchEnvironmentValue(launchTestMuteName),
  arguments: impl.launchArguments(),
);

/// Pure, for the tests: the value of MOONTV_TEST_MUTE in the environment and
/// the process's arguments (argv[0] included or not) decide it.
String? launchTestMuteSourceFrom({
  required String? environmentValue,
  required List<String> arguments,
}) {
  if (environmentValue?.trim() == '1') return 'environment';
  for (var i = 0; i < arguments.length; i++) {
    final a = arguments[i].trim();
    if (a == '$launchTestMuteName=1') return 'argument';
    if ((a == '-$launchTestMuteName' || a == '--$launchTestMuteName') &&
        i + 1 < arguments.length &&
        arguments[i + 1].trim() == '1') {
      return 'argument';
    }
  }
  return null;
}
