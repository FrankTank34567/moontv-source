// See launch_test_mute.dart. Where dart:ffi does not exist (the web), there is
// no launch to ask anything.
String? launchEnvironmentValue(String name) => null;

List<String> launchArguments() => const <String>[];
