import 'dart:io';

/// True when this process is running inside a CoreSimulator device rather than
/// on a real Apple TV.
///
/// WHY IT MATTERS. Stage 0's memory figures are the ones most likely to be
/// quoted out of context later, and a simulator figure is not an Apple TV
/// figure: the same session that reported rss=755MB also reported vmIOS=0MB,
/// meaning the IOSurface bucket that holds decoded video frames on a device was
/// empty. Every MTV-S0MEM line carries this verdict so the number cannot travel
/// without its caveat.
///
/// MEASURED 2026-09-14, not assumed. `xcrun simctl spawn booted /usr/bin/env`
/// against the booted Apple TV 4K (3rd generation), tvOS 26.5 (23L470) printed
/// 24 keys beginning `SIMULATOR_`, among them:
///
///   SIMULATOR_UDID=<uuid>
///   SIMULATOR_DEVICE_NAME=Apple TV 4K (3rd generation)
///   SIMULATOR_MODEL_IDENTIFIER=AppleTV14,1
///
/// CoreSimulator injects these into launchd_sim, so every process on the
/// simulated device inherits them. A real Apple TV has no such variable.
///
/// WHAT WAS NOT MEASURED. The environment above was read from a process started
/// by `simctl spawn`, not from the Runner app started by the simulated
/// SpringBoard. Both descend from launchd_sim, which is where the injection
/// happens, so they should agree, but this has not been confirmed from inside
/// the app. The failure that would matter is the false negative (a simulator
/// figure printed without the SIMULATOR token and later read as device truth),
/// so a reader must treat the ABSENCE of the token as unproven rather than as
/// evidence the figure came from hardware.
bool stage0IsSimulator() =>
    Platform.environment.containsKey('SIMULATOR_UDID') ||
    Platform.environment.containsKey('SIMULATOR_DEVICE_NAME');
