/// Space Watch's one quiet line outside its channel: "Northern lights
/// overhead now. Step outside and look up." (the owner, 2026-12-09: "2 yes";
/// the server scripts the design notes section 8.)
///
/// WHEN. At most once a night on a device, for [holdFor], and only when the
/// home says so: the home says it for lights overhead under a clear sky with
/// no weather warning or watch, and never during its three quiet weeks. This
/// side adds its own: never while an emergency alert of any kind is current
/// here (and gone the moment one comes), never over the screensaver (and gone when one starts), never
/// while Space Watch itself is playing, never on a device whose alerts are
/// for another place than the home's (the line is about the sky over the
/// home), never in the demo.
///
/// WHERE. On for a television and off for a phone or tablet until somebody
/// turns it on there ([UserPreferences.spaceWatchLineOnHere]; this device
/// only, never synced). It never takes the focus, a tap or a sound.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../demo/demo_mode.dart';
import '../emergency_alerts/emergency_alert_service.dart';
import '../preference/user_preferences.dart';
import '../ui/screensaver/screensaver_controller.dart';

class SpaceWatchLineService extends ChangeNotifier with WidgetsBindingObserver {
  SpaceWatchLineService({
    Future<SpaceWatchLine?> Function()? ask,
    UserPreferences? Function()? prefs,
    EmergencyAlertService Function()? alerts,
    bool Function()? busy,
    DateTime Function()? clock,
    bool Function()? slow,
    ValueListenable<bool>? Function()? cover,
    String Function()? server,
    this.firstAsk = const Duration(seconds: 100),
    this.askEvery = const Duration(minutes: 5),
    this.notHereFor = const Duration(hours: 1),
    this.holdFor = const Duration(seconds: 14),
  })  : _ask = ask ?? _askHome,
        _prefsOf = prefs ?? _appPrefs,
        _alertsOf = alerts ?? (() => EmergencyAlertService.instance),
        _busy = busy ?? _somethingOver,
        _clock = clock ?? DateTime.now,
        _slow = slow ?? _screenReader,
        _coverOf = cover ?? _screensaver,
        _serverOf = server ?? _appServer;

  static SpaceWatchLineService instance = SpaceWatchLineService();

  final Future<SpaceWatchLine?> Function() _ask;
  final UserPreferences? Function() _prefsOf;
  final EmergencyAlertService Function() _alertsOf;
  final bool Function() _busy;
  final DateTime Function() _clock;
  final bool Function() _slow;
  final ValueListenable<bool>? Function() _coverOf;
  final String Function() _serverOf;

  /// The first ask after the app starts: not on the five minutes the
  /// screensaver waits by default.
  final Duration firstAsk;
  final Duration askEvery;

  /// How long a server without Space Watch (a 404) is left alone.
  final Duration notHereFor;

  /// How long it stays (twice as long while VoiceOver or Switch Control runs).
  final Duration holdFor;

  /// The line on screen now, or null.
  SpaceWatchLine? get showing => _showing;
  SpaceWatchLine? _showing;

  Timer? _poll;
  Timer? _hide;
  EmergencyAlertService? _heard;
  ValueListenable<bool>? _cover;
  String _notHere = '';
  DateTime? _notHereUntil;
  bool _started = false;
  bool _front = true;
  bool _asking = false;

  void start() {
    if (_started) return;
    _started = true;
    try {
      WidgetsBinding.instance.addObserver(this);
    } catch (_) {}
    _heard = _alertsOf()..addListener(_onAlerts);
    _poll = Timer(firstAsk, () {
      if (_front) unawaited(check());
      _poll = Timer.periodic(askEvery, (_) {
        if (_front) unawaited(check());
      });
    });
  }

  /// Hears the screensaver, whenever it comes to exist: one that starts over
  /// the line ends it.
  void _bindCover() {
    final c = _coverOf();
    if (c == null || identical(c, _cover)) return;
    _cover?.removeListener(_onCover);
    _cover = c..addListener(_onCover);
  }

  void _onCover() {
    if (_cover?.value ?? false) _end();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _front = state == AppLifecycleState.resumed;
    if (!_front) _end();
  }

  @override
  void dispose() {
    _poll?.cancel();
    _hide?.cancel();
    _heard?.removeListener(_onAlerts);
    _cover?.removeListener(_onCover);
    try {
      WidgetsBinding.instance.removeObserver(this);
    } catch (_) {}
    super.dispose();
  }

  void _onAlerts() {
    if (_showing != null && !_quiet()) _end();
  }

  void _end() {
    _hide?.cancel();
    _hide = null;
    if (_showing == null) return;
    _showing = null;
    notifyListeners();
  }

  /// Nothing more important is current here, and this device is at the home.
  bool _quiet() {
    final a = _alertsOf();
    if (a.alerts.isNotEmpty) return false;
    final place = a.place;
    if (place.isHome) return true;
    final answer = a.answer;
    return answer.county.isNotEmpty && answer.county == answer.siteCounty;
  }

  /// Asks the home, and shows the line when every condition holds. Never
  /// throws.
  Future<void> check() async {
    final prefs = _prefsOf();
    if (_asking || _showing != null || prefs == null) return;
    if (!prefs.spaceWatchLineOnHere || !_quiet() || _busy()) return;
    final server = _serverOf();
    final until = _notHereUntil;
    if (until != null && server == _notHere && _clock().isBefore(until)) return;
    _bindCover();
    _asking = true;
    try {
      final line = await _ask();
      if (line == null || !_front) return;
      if (!_clock().isBefore(line.until)) return;
      if (prefs.get(UserPreferences.spaceWatchLineNight) == line.night) return;
      // Asked again: an alert, or the screensaver, may have come meanwhile.
      if (!prefs.spaceWatchLineOnHere || !_quiet() || _busy()) return;
      await prefs.set(UserPreferences.spaceWatchLineNight, line.night);
      if (!_front || !_quiet() || _busy()) return;
      _showing = line;
      _hide = Timer(_slow() ? holdFor * 2 : holdFor, _end);
      notifyListeners();
    } on SpaceWatchNotHere {
      _notHere = server;
      _notHereUntil = _clock().add(notHereFor);
    } catch (_) {
      // The home did not answer: nothing is said.
    } finally {
      _asking = false;
    }
  }

  static Future<SpaceWatchLine?> _askHome() async {
    final getIt = GetIt.instance;
    if (DemoMode.instance.isActive || !getIt.isRegistered<MediaServerClient>()) {
      return null;
    }
    final client = getIt<MediaServerClient>();
    if (client.accessToken == null) return null;
    final api = client.unifiedSearchApi;
    return api is SpaceWatchApi ? (api as SpaceWatchApi).spaceWatchLine() : null;
  }

  static UserPreferences? _appPrefs() =>
      GetIt.instance.isRegistered<UserPreferences>()
          ? GetIt.instance<UserPreferences>()
          : null;

  /// The screensaver is up, or Space Watch itself is what is playing.
  static bool _somethingOver() {
    final getIt = GetIt.instance;
    try {
      if (getIt.isRegistered<ScreensaverController>() &&
          getIt<ScreensaverController>().visible.value) {
        return true;
      }
      if (getIt.isRegistered<PlaybackManager>()) {
        final url = getIt<PlaybackManager>().currentResolution?.streamUrl ?? '';
        if (url.contains('/UnifiedSearch/Space/')) return true;
      }
    } catch (_) {}
    return false;
  }

  static ValueListenable<bool>? _screensaver() {
    try {
      final getIt = GetIt.instance;
      return getIt.isRegistered<ScreensaverController>()
          ? getIt<ScreensaverController>().visible
          : null;
    } catch (_) {
      return null;
    }
  }

  static String _appServer() {
    try {
      return GetIt.instance<MediaServerClient>().baseUrl;
    } catch (_) {
      return '';
    }
  }

  static bool _screenReader() {
    try {
      return WidgetsBinding.instance.platformDispatcher.accessibilityFeatures
          .accessibleNavigation;
    } catch (_) {
      return false;
    }
  }
}
