// A debug-only remote for the tvOS simulator.
//
// WHY THIS EXISTS. The tvOS simulator turns Mac arrow keys into touch-surface
// swipes on the virtual Siri Remote, not into key presses. Measured on
// 2026-09-13: Return (Select) and Escape (Menu) arrive as real presses and the
// app acts on them, but Up/Down/Left/Right never reach Flutter at all. Proof:
// with a film playing and the status bar up, three Right presses moved the
// server-reported position by exactly the wall-clock time that elapsed (136 s
// to 141 s in 5 s), so no seek happened, and no key probe printed.
//
// That makes unattended press lists impossible, which is what this closes. It
// listens on 127.0.0.1 (the simulator shares the Mac's loopback) and turns a
// one-line request into a synthetic key event delivered through the two
// stages a real one goes through, in order: HardwareKeyboard (bookkeeping and
// every handler registered there) and then the focus tree through the key
// message handler. See `debug_remote_key.dart`; every press writes one line
// per edge into the diagnostic report saying where the ring stood.
//
//   curl -s 'http://127.0.0.1:47823/key?name=down'
//   curl -s 'http://127.0.0.1:47823/key?name=right&hold=900'   (repeat events)
//   curl -s 'http://127.0.0.1:47823/go?route=/item/<id>?autoPlay=true'
//   curl -s 'http://127.0.0.1:47823/diag?on=1'
//   curl -s 'http://127.0.0.1:47823/mute?on=1'   (every player at 0; see below)
//
// The /go endpoint was added 2026-09-14 for tools/verify/mtv_verify.py. It
// exists because `moonfin://play?id=...` does NOT work on tvOS: the deep link
// path runs through the app_links plugin, and Flutter emits no tvOS branch in
// its generated plugin registrant, so that plugin never registers and
// `simctl openurl` returns success while the app receives nothing. Measured
// 2026-09-14: openurl exited 0 and the log showed the app sitting on Home.
//
// Reaching a specific recording by walking the UI with arrow keys was the
// alternative and it is not one: it would make every check depend on the row
// order of somebody's Continue Watching, which changes whenever anyone in the
// household watches anything.
//
// SAFETY. It is compiled out of release builds by the kReleaseMode guard below
// and never starts unless the build passes
// --dart-define=MOONFIN_DEBUG_REMOTE=true, which build-tvos.sh adds only for a
// SIMULATOR=1 debug build, so an ordinary debug build on a real Apple TV does
// not open a port either. It binds to loopback only. Nothing here is reachable
// from the household's network.
//
// Do not use it to prove a fix: a synthetic key is not the same evidence as a
// press on the real remote. It is for driving the app to the screen under test
// and for regression sweeps, and every report should say which it was.
import '../ui/screensaver/screensaver_controller.dart';
import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/services/log_service.dart';
import '../emergency_alerts/emergency_alert_catalog.dart';
import '../emergency_alerts/emergency_alert_service.dart';
import '../playback/appletv_backend.dart';
import '../playback/calm_crossfade.dart';
import '../preference/preference_constants.dart';
import '../ui/screens/livetv/guide_preview_surface.dart';
import '../ui/navigation/app_router.dart';
import '../ui/navigation/deep_link_navigator.dart';
import '../ui/navigation/route_stack.dart';
import '../ui/widgets/oled/oled_shift.dart';
import 'debug_grid.dart';
import 'debug_output_mute.dart';
import 'debug_pictures.dart';
import 'debug_remote_key.dart';
import 'launch_test_mute.dart';
import 'mtv_probe.dart' show mtvFocusName;

/// Key names accepted by the endpoint, and the physical/logical pair each one
/// synthesizes. The pairs are the same values the engine sends for a USB
/// keyboard, so the app cannot tell these apart from a hardware press.
const Map<String, ({int physical, int logical})> _keys = {
  // physical is the USB HID usage the engine reports; logical is Flutter's own
  // id from keyboard_key.g.dart. Getting the logical id wrong is silent: the
  // first version of this file used HID-derived ids, every handler compared
  // them against LogicalKeyboardKey.arrowDown and saw no match, and presses
  // reported handled=false with an empty key label.
  'up': (physical: 0x00070052, logical: 0x00100000304),
  'down': (physical: 0x00070051, logical: 0x00100000301),
  'left': (physical: 0x00070050, logical: 0x00100000302),
  'right': (physical: 0x0007004f, logical: 0x00100000303),
  'select': (physical: 0x00070028, logical: 0x0010000000d),
  'enter': (physical: 0x00070028, logical: 0x0010000000d),
  'menu': (physical: 0x00070029, logical: 0x0010000001b),
  'escape': (physical: 0x00070029, logical: 0x0010000001b),
  'playpause': (physical: 0x000c00cd, logical: 0x00100000a05),
};

HttpServer? _server;

/// The literal build-tvos.sh looks for in the compiled Dart (App.framework/App)
/// to PROVE the remote's presence or absence, the way the native probe gate
/// proves the probes (best-practices audit 2026-10-11, A-4). It is used only
/// inside the guarded body of [maybeStartDebugRemote], after the three
/// compile-time switches, so an AOT release build tree-shakes it away with the
/// rest of the body and a profile build with the defines keeps it. Release
/// must have 0 hits, profile 1 (0 with MOONTV_NO_TEST_REMOTE=1); the script
/// renames a bundle that disagrees. Keep this string unique to this file.
const debugRemoteBinaryMarker = 'moontv/debug_remote';

/// The decision [maybeStartDebugRemote] makes, as a pure function so it can be
/// tested: the remote starts only in a non-release build that was compiled
/// with MOONFIN_DEBUG_REMOTE. The real guard is the two `if` lines in the body
/// (kept literal and constant-folded so the body is removed from release);
/// this mirrors them and a source test pins that they are still there.
bool debugRemoteShouldStart({required bool release, required bool defined}) {
  if (release) return false;
  return defined;
}

/// Where the remote binds for the given switches: the LAN only when asked for
/// explicitly, loopback otherwise. Pure, for the same reason.
InternetAddress debugRemoteBindAddress({required bool lanBinding}) =>
    lanBinding ? InternetAddress.anyIPv4 : InternetAddress.loopbackIPv4;

/// The header every request must carry when the remote listens beyond
/// loopback (security review 2026-11-17, H1). Its value is the per-build token
/// build-tvos.sh makes for a profile build (`MOONFIN_DEBUG_REMOTE_TOKEN`) and
/// writes to a file only the Mac's user can read; the proof scripts send it.
const debugRemoteTokenHeader = 'X-MoonTV-Remote';

/// The shortest token the LAN binding accepts: 128 bits as hex.
const debugRemoteMinTokenLength = 32;

/// Whether the remote may bind at all. Loopback needs no token (the simulator
/// shares the Mac's loopback); the LAN binding refuses to start without a
/// token of at least [debugRemoteMinTokenLength] characters, so a profile
/// build made without one has a dead remote instead of an open one.
bool debugRemoteMayBind({required bool lanBinding, required String token}) =>
    !lanBinding || token.length >= debugRemoteMinTokenLength;

/// Whether one request may reach a route. On loopback every request may; on
/// the LAN only one whose [debugRemoteTokenHeader] equals [token], compared
/// in constant time. An empty token never matches.
bool debugRemoteAuthorized({
  required bool lanBinding,
  required String token,
  required String? presented,
}) {
  if (!lanBinding) return true;
  if (token.isEmpty || presented == null) return false;
  final a = token.codeUnits;
  final b = presented.trim().codeUnits;
  var diff = a.length ^ b.length;
  for (var i = 0; i < a.length; i++) {
    diff |= a[i] ^ (i < b.length ? b[i] : 0);
  }
  return diff == 0;
}

const _lanBinding = bool.fromEnvironment('MOONFIN_DEBUG_REMOTE_LAN');
const _remoteToken = String.fromEnvironment('MOONFIN_DEBUG_REMOTE_TOKEN');

/// Starts the debug remote if this is a debug build and the environment asks
/// for it. Safe to call more than once; the second call is a no-op.
Future<void> maybeStartDebugRemote() async {
  // ===================================================================
  // NEVER IN A PRODUCTION RELEASE. NOT NOW, NOT LATER, NOT "JUST ONCE".
  // ===================================================================
  //
  // the owner, 2026-09-19, granting permission to bind this to the LAN so the
  // Apple TV could be driven unattended: *"go ahead and install your button
  // pusher, but leave a note in the documentation that says never for the
  // production release and leave a rule for yourself that says never for the
  // production release."*
  //
  // This is that note. There are now THREE independent things that each have
  // to be true before a single byte reaches this port, and all three are
  // compile-time constants so a release build folds the whole thing away:
  //
  //   1. kReleaseMode is false.
  //   2. MOONFIN_DEBUG_REMOTE is defined.
  //   3. For the LAN binding specifically, MOONFIN_DEBUG_REMOTE_LAN too.
  //
  // WHAT IT IS. An HTTP server that presses buttons on a television.
  // Anything that can reach the port can navigate the app, start playback and
  // open routes. On loopback that is only the box itself, and loopback needs
  // no credential. Bound to the LAN, every request must carry the per-build
  // token (security review 2026-11-17, H1: `debugRemoteTokenHeader`), and the
  // LAN binding refuses to start without one. Even with the token it is a
  // diagnostic build's tool for hours, never a build that lives on a
  // television people use daily.
  //
  // IF YOU ARE ADDING A RELEASE OR ARCHIVE PATH TO build-tvos.sh, the defines
  // below must not be passed to it. The release branch of that script passes
  // neither today. Keep it that way.
  if (kReleaseMode) return;
  if (!const bool.fromEnvironment('MOONFIN_DEBUG_REMOTE')) return;
  if (_server != null) return;
  // Past the switches: the binary marker the build script proves against
  // (A-4). Logged, so it is live code and cannot be folded away on its own.
  _remoteLog('$debugRemoteBinaryMarker: starting');
  // Silent from the first frame when the launch asks for it
  // (`devicectl device process launch -e '{"MOONTV_TEST_MUTE":"1"}'`), so
  // the cold open's sting is not heard either; `/mute` cannot be reached
  // until the listener below is bound, which is after the cold open began.
  // Read before the first await, so it holds before runApp. Not through
  // `Platform.environment`, which is always empty on iOS and tvOS
  // (launch_test_mute.dart): that is why every proof from 2026-11-15 to
  // 2026-11-20 found the box unmuted until `/mute`.
  final launchMute = launchTestMuteSource();
  if (launchMute != null) {
    DebugOutputMute.set(true);
    _remoteLog('remote mute on (launch $launchMute) {${_stateLine()}}');
    // The line above runs before the log service exists, so the report never
    // carried it; said again once there is a log to say it to.
    unawaited(_noteWhenLogged('remote mute on (launch $launchMute), held since launch'));
  }

  // Loopback unless the LAN binding is explicitly asked for. On the simulator
  // loopback IS the Mac's loopback, so nothing more is needed there; on a real
  // Apple TV loopback is unreachable from anywhere useful, which is why this
  // second switch exists at all.
  const lanBinding = _lanBinding;
  if (!debugRemoteMayBind(lanBinding: lanBinding, token: _remoteToken)) {
    // ignore: avoid_print
    print(
      'MTV-REMOTE not started: the LAN binding needs MOONFIN_DEBUG_REMOTE_TOKEN',
    );
    _note(
      'test remote NOT STARTED: LAN binding without a token (build-tvos.sh makes one)',
    );
    return;
  }
  final address = debugRemoteBindAddress(lanBinding: lanBinding);
  // RETRIED, because a single attempt loses the race with the app it just
  // replaced. Measured 2026-09-20: installing a build and launching it with
  // `--terminate-existing` starts the new process while the old one still
  // holds 47823, the bind throws, and this gave up silently and never tried
  // again -- so the remote was simply dead until something restarted the app
  // cleanly. It cost most of a day's worth of "the remote is down again"
  // before the cause was found. Terminating, waiting forty seconds and then
  // launching worked every time, which is the same thing this loop does
  // without needing a human to know that.
  HttpServer? bound;
  Object? lastError;
  for (var attempt = 0; attempt < 10; attempt++) {
    try {
      bound = await HttpServer.bind(address, 47823);
      break;
    } catch (e) {
      lastError = e;
      await Future<void>.delayed(const Duration(seconds: 3));
    }
  }
  try {
    if (bound == null) throw lastError ?? const SocketException('bind failed');
    final server = bound;
    _server = server;
    _boundAt = DateTime.now();
    // ignore: avoid_print
    print(
      lanBinding
          // Said loudly and on every launch, so a build that is quietly
          // reachable from the whole house can never be mistaken for one
          // that is not.
          ? 'MTV-REMOTE listening on 0.0.0.0:47823 -- REACHABLE FROM THE LAN '
                '(token required). Diagnostic builds only. NEVER ship this.'
          : 'MTV-REMOTE listening on 127.0.0.1:47823',
    );
    _note(
      lanBinding
          ? 'test remote listening on 0.0.0.0:47823 (LAN, diagnostic build)'
          : 'test remote listening on 127.0.0.1:47823 (loopback)',
    );
    unawaited(_serve(server));
    _hookLifecycle();
  } catch (e) {
    // ignore: avoid_print
    print('MTV-REMOTE could not bind: $e');
    _note(
      'test remote COULD NOT BIND on '
      '${lanBinding ? "0.0.0.0" : "127.0.0.1"}:47823: $e',
    );
  }
}

/// Puts the bind result in the DIAGNOSTIC LOG as well as on the console.
///
/// `print` goes to os_log, and os_log is not in the report the app uploads to
/// the server. On 2026-09-20 the remote stopped answering on the television
/// and there was no way to find out why from here: the app was running, the
/// build carried the LAN define, `NSLocalNetworkUsageDescription` was in the
/// plist, and the only record of what `HttpServer.bind` actually did was a
/// line nothing could retrieve. One line in the uploaded report closes that.
///
/// Wrapped because this runs before GetIt is necessarily populated, and a
/// diagnostic must never be the thing that stops the app starting.
void _note(String message) {
  try {
    GetIt.instance<LogService>().log(
      LogCategory.general,
      'MTV-REMOTE $message',
    );
  } catch (_) {}
}

/// [message] into the diagnostic log once the log service is registered
/// (within 30 s of launch, or never).
Future<void> _noteWhenLogged(String message) async {
  for (var i = 0; i < 60; i++) {
    if (GetIt.instance.isRegistered<LogService>()) {
      _remoteLog(message);
      return;
    }
    await Future<void>.delayed(const Duration(milliseconds: 500));
  }
}

bool _rebinding = false;
DateTime? _boundAt;
bool _lifecycleHooked = false;

/// Closes whatever listener there is and binds again with the same retries as
/// a cold start. Measured 2026-09-24: after the app went to the background and
/// came back, the process was alive and nothing answered on 47823 until a
/// clean relaunch, because tvOS had reclaimed the suspended app's socket.
Future<void> _rebind(String reason) async {
  if (_rebinding) return;
  _rebinding = true;
  try {
    final old = _server;
    _server = null;
    try {
      await old?.close(force: true);
    } catch (_) {}
    _note('test remote rebinding ($reason)');
    // A moment for the old socket to let go of the port.
    await Future<void>.delayed(const Duration(seconds: 1));
    await maybeStartDebugRemote();
  } finally {
    _rebinding = false;
  }
}

/// Rebinds whenever the app returns to the foreground. A suspended app's
/// listening socket may be dead without the stream ever reporting it, so the
/// resume is the only reliable moment to find out.
void _hookLifecycle() {
  if (_lifecycleHooked) return;
  _lifecycleHooked = true;
  WidgetsBinding.instance.addObserver(_RemoteLifecycle());
}

class _RemoteLifecycle with WidgetsBindingObserver {
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    // A resume can arrive right after launch; a listener bound seconds ago is
    // not the one a suspension could have killed.
    final boundAt = _boundAt;
    if (_server != null &&
        boundAt != null &&
        DateTime.now().difference(boundAt) < const Duration(seconds: 10)) {
      return;
    }
    unawaited(_rebind('app resumed'));
  }
}

Future<void> _serve(HttpServer server) async {
  // One bad request must never end the listener. Measured 2026-09-24 and
  // earlier (TODO L12198): a throw anywhere below left the loop, the socket
  // stayed bound and nothing answered again until the app was relaunched.
  try {
    await for (final req in server) {
      try {
        await _handle(req);
      } catch (e) {
        _note('request ${req.uri.path} failed: $e');
        try {
          req.response.statusCode = 500;
          await req.response.close();
        } catch (_) {}
      }
    }
  } catch (e) {
    _note('listener stopped with an error: $e');
  }
  // The listener ended on its own (tvOS reclaims a suspended app's sockets).
  // Bind again, unless a rebind already replaced this server.
  if (identical(_server, server)) {
    unawaited(_rebind('listener ended'));
  }
}

Future<void> _handle(HttpRequest req) async {
  // The token, before any route does any work (H1). A refusal says nothing
  // about the routes or the build.
  if (!debugRemoteAuthorized(
    lanBinding: _lanBinding,
    token: _remoteToken,
    presented: req.headers.value(debugRemoteTokenHeader),
  )) {
    req.response.statusCode = HttpStatus.unauthorized;
    await req.response.close();
    return;
  }
  // Arms engine log forwarding for this run.
  //
  //   curl -s 'http://127.0.0.1:47823/diag?on=1'
  //
  // WHY IT IS NEEDED. UserPreferences.diagnosticLoggingEnabled defaults false
  // (user_preferences.dart:1539) and _syncEngineLogForwarding only sends the
  // channel call on a CHANGE, so with the default the engine forwards nothing
  // to Dart, Stage0Probe never sees a line, and the Stage 0 checks fail for a
  // reason that looks like broken playback and is not.
  //
  // WHY IT DOES NOT WRITE THE PREFERENCE. Turning on a household setting from
  // a test harness and leaving it on is not this file's business. The setter
  // below is session-scoped: the channel and the cached flag move together
  // and a restart puts it back.
  //
  // ORDER USED TO MATTER, AND STILL DOES AGAINST AN OLDER BUILD. Until
  // 2026-09-14 `_syncEngineLogForwarding` compared the preference against the
  // same cached flag this setter moves, so the first preference write after
  // arming turned forwarding straight back off, and a tune always writes one
  // (last channel, recent channels). `_diagPrefLastSeen` in
  // appletv_backend.dart fixes that. If you are driving a build from before
  // it, arm AFTER the tune instead of before: every preference write on a
  // playback path is event-driven (last/recent channel, volume, zoom) and
  // there is no periodic one, so a post-tune arm holds for the session.
  if (req.uri.path == '/diag') {
    final on = (req.uri.queryParameters['on'] ?? '1') != '0';
    if (!GetIt.instance.isRegistered<AppleTvBackend>()) {
      req.response
        ..statusCode = 503
        ..write('no AppleTvBackend registered yet');
    } else {
      GetIt.instance<AppleTvBackend>().setEngineLogForwardingForSession(on);
      // ignore: avoid_print
      print('MTV-REMOTE diag ${on ? 'on' : 'off'}');
      req.response.write('ok diag ${on ? 'on' : 'off'}');
    }
    await req.response.close();
    return;
  }
  if (req.uri.path == '/engine-switch') {
    // The engine's dark-shipped trials, for a device test on the diag build
    // (tvos/Runner/AppDelegate.swift, EngineTrialSwitches): written here,
    // copied to the engine's own key at the NEXT launch.
    //
    //   curl -s 'http://<tv>:47823/engine-switch?name=receiverAudio&on=1'
    //   names: receiverTrickPlay, receiverAudio, receiverVideo, flashingLights
    const keys = <String, String>{
      'receiverTrickPlay': 'AetherEngineExperimentalReceiverTrickPlay',
      'receiverAudio': 'AetherEngineExperimentalReceiverAudio',
      'receiverVideo': 'AetherEngineExperimentalReceiverVideo',
      'flashingLights': 'AetherEngineExperimentalFlashingLights',
    };
    final key = keys[req.uri.queryParameters['name'] ?? ''];
    if (key == null) {
      req.response
        ..statusCode = 400
        ..write('name must be one of ${keys.keys.join(', ')}');
    } else {
      final on = (req.uri.queryParameters['on'] ?? '1') != '0';
      await (await SharedPreferences.getInstance()).setBool(key, on);
      _remoteLog('remote engine-switch $key=${on ? 'on' : 'off'} (next launch)');
      req.response.write('ok engine-switch $key=${on ? 'on' : 'off'} next launch');
    }
    await req.response.close();
    return;
  }
  if (req.uri.path == '/calmbeside') {
    // The CALM! clip beside other pictures back on, for the engine fault
    // (2026-11-23: no frame drawn beside a second picture). Diagnostic builds
    // only; this run only.
    //
    //   curl -s 'http://<tv>:47823/calmbeside?on=1'
    final on = (req.uri.queryParameters['on'] ?? '1') != '0';
    liveCalmClipBesidePicturesDiagOn = on;
    // `clip=<id>`: every clip is that one (`clip=` clears it); and a clip
    // that failed beside pictures earlier is forgotten, for another probe.
    final clip = req.uri.queryParameters['clip'];
    if (clip != null) liveCalmDiagForceClipId = clip.isEmpty ? null : clip;
    liveCalmClipFailedBesidePictures = false;
    _remoteLog('remote calmbeside ${on ? 'on' : 'off'} '
        'clip=${liveCalmDiagForceClipId ?? '-'}');
    req.response.write('ok calmbeside ${on ? 'on' : 'off'} '
        'clip=${liveCalmDiagForceClipId ?? '-'}');
    await req.response.close();
    return;
  }
  if (req.uri.path == '/awake') {
    // Holds the television awake while the app is in front (2026-11-21, the
    // overnight CALM proofs: tvOS put a box to sleep between runs). `on=0`
    // gives the idle timer back to the screensaver's own rules. Diagnostic
    // builds only, like every route here; never persisted.
    //
    //   curl -s 'http://<tv>:47823/awake?on=1'
    final on = (req.uri.queryParameters['on'] ?? '1') != '0';
    try {
      GetIt.instance<ScreensaverController>().debugHoldAwake = on;
      _remoteLog('remote awake ${on ? 'on' : 'off'} {${_stateLine()}}');
      req.response.write('ok awake ${on ? 1 : 0}');
    } catch (e) {
      req.response
        ..statusCode = 500
        ..write('no screensaver controller: $e');
    }
    await req.response.close();
    return;
  }
  if (req.uri.path == '/oled') {
    // OLED protection, faster (2026-12-10), to see in a minute what takes
    // half an hour: at 60 the menus move every 2 s, a still channel (Ship
    // Watch) crosses its 14 px in 8 s and dims 45 s after the last press, over
    // 5 s; music dims after 20 s, and with the screensaver off a page after
    // 30 s. `speed=1` is the real pace. Diagnostic builds only, like
    // every route here; never persisted.
    //
    //   curl -s 'http://<tv>:47823/oled?speed=60'
    final clock = OledPixelShift.instance;
    clock.speed = int.tryParse(req.uri.queryParameters['speed'] ?? '') ?? 60;
    _remoteLog('remote oled speed=${clock.speed} on=${clock.enabled}');
    req.response.write('ok oled speed=${clock.speed} on=${clock.enabled} '
        'picture=${clock.picture.value} '
        'idle=${clock.idle.value.inMinutes}m pages=${clock.pagesRest.value}');
    await req.response.close();
    return;
  }
  if (req.uri.path == '/mute') {
    // The silent mode (2026-11-15, the overnight TV proofs): while on, every
    // player's OUTPUT is held at 0 (the big picture, the small picture, every
    // grid tile, the previews, theme music) and the sound cues are not
    // heard. A hear or a sound change still moves which picture is heard;
    // only the level sent to the native side stays 0. See
    // debug_output_mute.dart. `on=0` sends every player its asked level
    // again. The answer and /state say `muted=1` while it holds.
    //
    //   curl -s 'http://<tv>:47823/mute?on=1'
    final on = (req.uri.queryParameters['on'] ?? '1') != '0';
    DebugOutputMute.set(on);
    _remoteLog('remote mute ${on ? 'on' : 'off'} {${_stateLine()}}');
    req.response.write('ok mute ${_mutedField()}');
    await req.response.close();
    return;
  }
  if (req.uri.path == '/guide-mode') {
    // The guide's video mode for this run only (2026-11-21, the TV proof of
    // the preview's take-over): `mode=behindWithPreview` puts the corner
    // preview up whatever the household chose, `mode=setting` gives the
    // setting back. Never written to the synced setting, which both
    // televisions share; a relaunch forgets it.
    //
    //   curl -s 'http://<tv>:47823/guide-mode?mode=behindWithPreview'
    final name = req.uri.queryParameters['mode'] ?? 'setting';
    final mode = LiveTvGuideVideoMode.values
        .where((m) => m.name == name)
        .firstOrNull;
    if (mode == null && name != 'setting') {
      req.response
        ..statusCode = 400
        ..write('mode must be setting or one of '
            '${LiveTvGuideVideoMode.values.map((m) => m.name).join(', ')}');
    } else {
      GuidePreviewSurface.sessionMode = mode;
      _remoteLog('remote guide-mode ${mode?.name ?? 'setting'} (this run)');
      req.response.write('ok guide-mode ${mode?.name ?? 'setting'}');
    }
    await req.response.close();
    return;
  }
  if (req.uri.path == '/type') {
    // Text into the focused text field, the way a keyboard puts it there
    // (2026-11-15: the Apple TV simulator cannot be typed into from this Mac,
    // and signing in to a server by its address needs it). With no field
    // focused, the first one on screen. Same reach as the rest of this file:
    // never in a release.
    final text = req.uri.queryParameters['text'] ?? '';
    final typed = _typeText(text);
    _remoteLog(
      'remote type ${text.length} chars typed=$typed {${_stateLine()}}',
    );
    req.response.write(typed ? 'ok type ${text.length} chars' : 'NO FIELD');
    await req.response.close();
    return;
  }
  if (req.uri.path == '/back') {
    // A Back press as the Siri Remote delivers it: popRoute on the navigation
    // channel, and (with ?escape=1) the Escape key after it. Added 2026-09-26:
    // /key?name=menu sends only the Escape key, which is not what a real Back
    // on live TV sends (popRoute only, measured the evening before), so the
    // test remote could not see the regression the owner found by hand.
    final withEscape = req.uri.queryParameters['escape'] == '1';
    // Pushed into the navigation channel exactly as the engine sends it, so
    // the press takes the real path (WidgetsBinding's handler, every
    // observer, the router), not a test-only shortcut.
    final done = Completer<void>();
    ServicesBinding.instance.channelBuffers.push(
      SystemChannels.navigation.name,
      SystemChannels.navigation.codec.encodeMethodCall(
        const MethodCall('popRoute'),
      ),
      (_) {
        if (!done.isCompleted) done.complete();
      },
    );
    await done.future.timeout(const Duration(seconds: 2), onTimeout: () {});
    const popped = true;
    var escapeHandled = false;
    if (withEscape) {
      escapeHandled = await _sendKey(_keys['menu']!);
    }
    _remoteLog(
      'remote back popRoute handled=$popped escape=$withEscape '
      'escapeHandled=$escapeHandled {${_stateLine()}}',
    );
    req.response.write('ok back popRoute=$popped escape=$escapeHandled');
    await req.response.close();
    return;
  }
  if (req.uri.path == '/grid') {
    // Multi-picture Phase 0 (2026-10-30): up to three more engines over the
    // big picture, no grid UI, for measuring. Diagnostic builds only, like
    // everything here; see debug_grid.dart.
    await handleDebugGrid(req);
    return;
  }
  if (req.uri.path == '/pictures') {
    // Multi-picture Phase 1 (2026-10-31): the real two pictures and grid,
    // set up for the TV proof; see debug_pictures.dart.
    await handleDebugPictures(req);
    return;
  }
  if (req.uri.path == '/state') {
    // Where the app is, for an unattended check that cannot see the screen.
    // Added 2026-09-24 when a /go on a new build produced no navigation and
    // no request to the server, and the television could not be looked at.
    req.response.write(_stateLine());
    await req.response.close();
    return;
  }
  if (req.uri.path == '/report') {
    // Uploads the in-memory log ring to the server, the same as Settings >
    // About > Diagnostics > "Send report to server", without leaving the
    // screen under test. Added 2026-09-24 so an unattended check (CALM!
    // start-up, remote commands) can read what the app logged while it was
    // still on the screen that produced it; walking to Diagnostics by key
    // presses would end the very session being examined.
    try {
      final fileName = await GetIt.instance<LogService>().uploadToServer();
      // ignore: avoid_print
      print('MTV-REMOTE report ${fileName ?? '(unnamed)'}');
      req.response.write('ok report ${fileName ?? '(unnamed)'}');
    } catch (e) {
      req.response
        ..statusCode = 500
        ..write('report failed: $e');
    }
    await req.response.close();
    return;
  }
  if (req.uri.path == '/alert-sample') {
    // The emergency alert SAMPLE (Settings' own "Show a sample"), for
    // screenshots and proofs: `mode=banner|full|off`. Always the sample:
    // labelled SAMPLE, silent, pausing nothing. Like every route here it
    // exists only in a diagnostic build.
    //
    //   curl -s 'http://127.0.0.1:47823/alert-sample?mode=full'
    final mode = req.uri.queryParameters['mode'] ?? 'banner';
    final alerts = EmergencyAlertService.instance;
    switch (mode) {
      case 'full':
        alerts.showSample(AlertDisplay.fullScreen);
      case 'off':
        alerts.clearSample();
      default:
        alerts.showSample(AlertDisplay.banner);
    }
    _remoteLog('remote alert-sample $mode');
    req.response.write('ok alert-sample $mode');
    await req.response.close();
    return;
  }
  if (req.uri.path == '/go') {
    // The raw query string, not queryParameters['route']: an in-app route
    // carries its own '?autoPlay=true', and parsing the outer query would
    // split the route at that '?' and drop everything after it.
    final raw = req.uri.query;
    final route = raw.startsWith('route=')
        ? Uri.decodeQueryComponent(raw.substring('route='.length))
        : '';
    if (route.isEmpty || !route.startsWith('/')) {
      req.response
        ..statusCode = 400
        ..write('usage: /go?route=/item/<id>?autoPlay=true');
    } else {
      // ignore: avoid_print
      print('MTV-REMOTE go $route');
      final before = _stateLine();
      navigateWhenReady(route);
      _remoteLog('remote go $route from {$before}');
      Future<void>.delayed(const Duration(seconds: 3), () {
        _remoteLog('remote go $route after 3 s {${_stateLine()}}');
      });
      req.response.write('ok go $route');
    }
    await req.response.close();
    return;
  }
  final name = req.uri.queryParameters['name']?.toLowerCase() ?? '';
  final hold = int.tryParse(req.uri.queryParameters['hold'] ?? '') ?? 0;
  final key = _keys[name];
  if (req.uri.path != '/key' || key == null) {
    req.response
      ..statusCode = 400
      ..write('usage: /key?name=${_keys.keys.join('|')}[&hold=ms]');
    await req.response.close();
    return;
  }
  final handled = await _sendKey(key, holdMs: hold);
  req.response.write('ok $name handled=$handled');
  await req.response.close();
}

Future<bool> _sendKey(
  ({int physical, int logical}) key, {
  int holdMs = 0,
}) async {
  final physical = PhysicalKeyboardKey(key.physical);
  final logical = LogicalKeyboardKey(key.logical);

  // The two stages a real press goes through, in order: HardwareKeyboard (its
  // bookkeeping and every handler registered there) and then the focus tree
  // through keyMessageHandler. See `deliverSyntheticKey` for what stood here
  // before and why it was wrong: `handleKeyData` ran no handler and queued the
  // event for replay on the household's next real press.
  //
  // One line per edge INTO THE REPORT (`_remoteLog`), not only the console:
  // where the ring stood when the press arrived and where it stood after,
  // which handler took the message, and the route. A press that goes nowhere
  // then says where it went nowhere, from the report alone. Measured
  // 2026-09-25: two injected Lefts answered `handled=true` with no seek, and
  // the report had nothing but heartbeats to say about them.
  bool dispatch(KeyEvent event) {
    final outcome = deliverSyntheticKey(event);
    _remoteLog(
      'key ${event.runtimeType} ${event.logicalKey.keyLabel} '
      'handled=${outcome.handled} hardware=${outcome.hardwareHandled} '
      'handler=${outcome.handler} '
      'focus=${outcome.focusBefore} -> ${outcome.focusAfter} '
      '{${_stateLine()}}',
    );
    return outcome.handled;
  }

  final handled = dispatch(
    KeyDownEvent(
      physicalKey: physical,
      logicalKey: logical,
      timeStamp: Duration.zero,
    ),
  );

  // A held direction is what starts a scrub, and the app reads repeat events
  // rather than the hold itself, so a hold is a run of repeats at the OS's own
  // cadence: the first after 400 ms, then one every 100 ms.
  var elapsed = 0;
  if (holdMs > 0) {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    elapsed = 400;
    while (elapsed < holdMs) {
      dispatch(
        KeyRepeatEvent(
          physicalKey: physical,
          logicalKey: logical,
          timeStamp: Duration(milliseconds: elapsed),
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 100));
      elapsed += 100;
    }
  }

  dispatch(
    KeyUpEvent(
      physicalKey: physical,
      logicalKey: logical,
      timeStamp: Duration(milliseconds: elapsed),
    ),
  );
  return handled;
}

/// `path=` is the router's uri, which a push does not move: a film pushed
/// over an item page reads `path=/item/(id)` for the whole film (measured on
/// the Apple TV 2026-09-25, while MTV-NAV said "push /player/video over
/// /item/(id)"). `top=` is the page actually on screen and `stack=` the whole
/// route stack, base first, so an unattended check can see a pushed film.
String _stateLine() {
  String path;
  String top;
  String stack;
  try {
    final configuration = appRouter.routerDelegate.currentConfiguration;
    path = configuration.uri.toString();
    top = topRouteLocation(configuration);
    stack = routeStackLocations(configuration).join(' > ');
  } catch (e) {
    path = '(unreadable: $e)';
    top = '?';
    stack = '?';
  }
  // The focused control's name, so an unattended check can walk a row to a
  // named control (2026-10-29: the drawer's Home button) without a screen.
  // The live overlay's own control name first (it names the button inside
  // the overlay's one node); then the node's name, which a profile build
  // keeps since D28 (named_focus_node.dart).
  final primary = FocusManager.instance.primaryFocus;
  final focus =
      mtvFocusName ?? (primary == null ? '-' : describeFocusNode(primary));
  return 'path=$path top=$top stack=[$stack] focus=$focus ${_mutedField()}';
}

/// `muted=1` while [DebugOutputMute] holds every player at 0, `muted=0`
/// otherwise: the last field of every state line, so an unattended run can
/// refuse to go on unless the box is silent.
String _mutedField() => 'muted=${DebugOutputMute.on ? 1 : 0}';

void _remoteLog(String line) {
  // ignore: avoid_print
  print('MTV-REMOTE $line');
  if (GetIt.instance.isRegistered<LogService>()) {
    GetIt.instance<LogService>().log(
      LogCategory.general,
      line,
      level: LogLevel.info,
    );
  }
}

bool _typeText(String text) {
  final root = WidgetsBinding.instance.rootElement;
  if (root == null) return false;
  EditableTextState? first;
  EditableTextState? focused;
  void visit(Element e) {
    if (focused != null) return;
    if (e is StatefulElement && e.state is EditableTextState) {
      final state = e.state as EditableTextState;
      first ??= state;
      if (state.widget.focusNode.hasFocus) focused = state;
    }
    e.visitChildren(visit);
  }

  visit(root);
  final target = focused ?? first;
  if (target == null) return false;
  target.userUpdateTextEditingValue(
    TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    ),
    SelectionChangedCause.keyboard,
  );
  return true;
}
