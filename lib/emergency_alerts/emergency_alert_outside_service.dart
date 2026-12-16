/// Emergency alerts OUTSIDE Moon TV, made to happen on this device: the
/// alert part of the icon's number, the Top Shelf file on Apple TV, the
/// clean-up of delivered notifications on iPhone and iPad, and this
/// device's registration with the home (the server scripts
/// docs/EMERGENCY-ALERTS-API.md section 7; the rules are
/// emergency_alert_outside.dart).
///
/// IT LISTENS, IT DOES NOT DECIDE WHAT IS ACTIVE. The alerts, the catalog,
/// the master switch and the place are EmergencyAlertService's; the
/// dismissals ("Dismiss" in an alert's details, the memory's `hidden` set)
/// are read from the preferences, read only. This only adds what happens
/// outside the app.
///
/// WHEN. Every change of the alerts (each ask, about every 45 s in front),
/// the catalog, a setting or the dismissals applies at once: a place turned off is cleared at once (the owner's
/// "a plan for how those go away as well"). Launch, coming back to the
/// front and a push from the home also force the number back onto the icon
/// (the correction path: whatever a push or an older build left there).
/// Until the home has answered once, nothing outside is touched: an
/// answer not yet had is not "no alerts", and a notification that has just
/// arrived must not be taken away by a launch that has not asked yet. A
/// failed ask keeps the last answer (each alert still ends at its own
/// `expires`); signing out clears everything.
///
/// THE REGISTRATION (section 7.4) goes to the signed-in home through the
/// app's own Jellyfin client: on launch, sign-in, a new token, a new place,
/// any outside choice or the dismissals changing, and
/// at least once a day; debounced, and sent only when the body changed or
/// a day has passed. Sign-out removes it (SessionRepository calls
/// [EmergencyAlertOutside.signingOut] before the sign-out). Never in the
/// demo. The push token goes only to the household's own server, which
/// gives it only to Apple's push service.
///
/// PERMISSION is asked only from Settings ("Allow" in On other screens),
/// after a choice the viewer made, never at launch. The icon's number is
/// these alerts only (the owner 2026-11-19: "the icon badge counts ALERTS ONLY";
/// the old recordings number was removed). The token and the registration need no permission;
/// the registration says what was allowed (`notificationsAllowed`).
library;

import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:package_info_plus/package_info_plus.dart' as package_info;
import 'package:server_core/server_core.dart';

import '../auth/repositories/session_repository.dart';
import '../data/services/app_badge_combiner.dart';
import '../data/services/recording_badge_service.dart' show AppBadgeWire;
import '../demo/demo_mode.dart';
import '../preference/user_preferences.dart';
import '../util/mtv_probe.dart';
import '../util/platform_detection.dart';
import 'emergency_alert.dart';
import 'emergency_alert_memory.dart';
import 'emergency_alert_outside.dart';
import 'emergency_alert_service.dart';
import 'emergency_alert_shelf.dart';

/// The native wire, shared with tvos/Runner/AlertsOutsideChannel.swift and
/// ios/Runner/AlertsOutsideChannel.swift (`Wire`).
abstract final class AlertsOutsideWire {
  static const String channel = 'moonfin/alerts_outside';

  // Dart to native.
  static const String deviceInfo = 'deviceInfo';
  static const String registerForPush = 'registerForPush';
  static const String writeShelf = 'writeShelf';
  static const String removeDelivered = 'removeDelivered';
  static const String keepDelivered = 'keepDelivered';
  static const String takePending = 'takePending';

  // Dart to native, the device's own place (2026-11-22,
  // emergency_alert_location.dart).
  static const String locationStatus = 'locationStatus';
  static const String requestLocation = 'requestLocation';
  static const String currentLocation = 'currentLocation';

  // Native to Dart.
  static const String onToken = 'onToken';
  static const String onPush = 'onPush';
  static const String onOpenAlert = 'onOpenAlert';
}

/// What the app asks of the device. The method channels in the app; a fake
/// in a test.
abstract interface class AlertsOutsideNative {
  /// `{platform, deviceKind, environment, bundleId, weaCapable}`.
  Future<Map<String, Object?>> deviceInfo();

  /// `authorized`, `provisional`, `denied`, `notDetermined` or `unknown`.
  Future<String> authorizationStatus();

  /// The one system prompt (tvOS: badge; iOS: alert, badge and sound).
  Future<bool> requestAuthorization();
  Future<void> registerForPush();

  /// Writes the Top Shelf file ([file] null: removes it) and the pictures
  /// in [art], removes every alert picture not named in [keep], and asks
  /// tvOS to load the shelf again.
  Future<void> writeShelf(
    Map<String, Object>? file,
    Map<String, Uint8List> art,
    List<String> keep,
  );

  /// Removes the delivered alert notifications of [lineages].
  Future<void> removeDelivered(List<String> lineages);

  /// Removes every delivered alert notification whose lineage is not in
  /// [lineages].
  Future<void> keepDelivered(List<String> lineages);

  /// Calls from native: [AlertsOutsideWire.onToken], `onPush`,
  /// `onOpenAlert`, with their arguments. Native waits for the answer of
  /// `onPush` before it tells the system the background work is done.
  void setHandler(Future<Object?> Function(String method, Map args) handler);

  /// Whatever native held for Dart before it was listening (a token, a
  /// tapped notification): `{token, openLineage}`.
  Future<Map<String, Object?>> takePending();
}

class MethodChannelAlertsOutsideNative implements AlertsOutsideNative {
  const MethodChannelAlertsOutsideNative();

  static const MethodChannel _channel = MethodChannel(AlertsOutsideWire.channel);
  static const MethodChannel _badge = MethodChannel(AppBadgeWire.channel);

  static Future<T?> _call<T>(MethodChannel c, String m, [Object? args]) async {
    try {
      return await c.invokeMethod<T>(m, args);
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    }
  }

  @override
  Future<Map<String, Object?>> deviceInfo() async =>
      (await _call<Map>(_channel, AlertsOutsideWire.deviceInfo))
          ?.cast<String, Object?>() ??
      const <String, Object?>{};

  @override
  Future<String> authorizationStatus() async =>
      await _call<String>(_badge, AppBadgeWire.status) ?? 'unknown';

  @override
  Future<bool> requestAuthorization() async =>
      await _call<bool>(_badge, AppBadgeWire.request) ?? false;

  @override
  Future<void> registerForPush() =>
      _call<void>(_channel, AlertsOutsideWire.registerForPush);

  @override
  Future<void> writeShelf(
    Map<String, Object>? file,
    Map<String, Uint8List> art,
    List<String> keep,
  ) =>
      _call<void>(_channel, AlertsOutsideWire.writeShelf, <String, Object?>{
        'json': file == null ? null : jsonEncode(file),
        'files': art,
        'keep': keep,
      });

  @override
  Future<void> removeDelivered(List<String> lineages) => _call<void>(
      _channel, AlertsOutsideWire.removeDelivered, {'lineages': lineages});

  @override
  Future<void> keepDelivered(List<String> lineages) => _call<void>(
      _channel, AlertsOutsideWire.keepDelivered, {'lineages': lineages});

  @override
  void setHandler(Future<Object?> Function(String method, Map args) handler) {
    _channel.setMethodCallHandler((call) async {
      final args = call.arguments is Map ? call.arguments as Map : const {};
      return handler(call.method, args);
    });
  }

  @override
  Future<Map<String, Object?>> takePending() async =>
      (await _call<Map>(_channel, AlertsOutsideWire.takePending))
          ?.cast<String, Object?>() ??
      const <String, Object?>{};
}

/// Where the registration goes: the signed-in home, through the app's own
/// client. A fake in a test.
abstract interface class OutsideRegistrar {
  /// Which server and user is signed in, or null.
  String? get key;
  Future<Map<String, dynamic>> register(Map<String, Object?> body);
  Future<void> remove(Map<String, Object?> body);
}

class _AppRegistrar implements OutsideRegistrar {
  const _AppRegistrar();

  static MediaServerClient? get _client {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<MediaServerClient>()) return null;
    if (getIt.isRegistered<SessionRepository>() &&
        getIt<SessionRepository>().activeUserId == null) {
      return null;
    }
    try {
      return getIt<MediaServerClient>();
    } catch (_) {
      return null;
    }
  }

  static EmergencyAlertDevicesApi? apiOf(MediaServerClient? c) {
    try {
      final api = c?.unifiedSearchApi;
      return api is EmergencyAlertDevicesApi
          ? api as EmergencyAlertDevicesApi
          : null;
    } catch (_) {
      return null;
    }
  }

  @override
  String? get key {
    final c = _client;
    if (c == null) return null;
    try {
      return '${c.baseUrl}|${c.userId ?? ''}';
    } catch (_) {
      return null;
    }
  }

  @override
  Future<Map<String, dynamic>> register(Map<String, Object?> body) async {
    final api = apiOf(_client);
    if (api == null) throw StateError('no alert registrations here');
    return api.registerAlertDevice(body);
  }

  @override
  Future<void> remove(Map<String, Object?> body) async {
    final api = apiOf(_client);
    if (api == null) return;
    await api.removeAlertDevice(body);
  }
}

class EmergencyAlertOutside extends ChangeNotifier with WidgetsBindingObserver {
  EmergencyAlertOutside({
    EmergencyAlertService? alerts,
    UserPreferences? Function()? prefs,
    AlertsOutsideNative? native,
    AppBadgeCombiner? badge,
    OutsideRegistrar? registrar,
    DateTime Function()? clock,
    OutsidePlatform? platform,
    bool Function()? demo,
    Future<String> Function()? appVersion,
    Future<Uint8List?> Function(ShelfAlertItem item)? renderArt,
    this.registerDelay = const Duration(seconds: 2),
  })  : _alertsOf = alerts == null ? (() => EmergencyAlertService.instance) : (() => alerts),
        _prefsOf = prefs ?? _appPrefs,
        _native = native ?? const MethodChannelAlertsOutsideNative(),
        _badge = badge ?? AppBadgeCombiner.shared,
        _registrar = registrar ?? const _AppRegistrar(),
        _clock = clock ?? DateTime.now,
        _platform = platform ?? _thisPlatform(),
        _demo = demo ?? (() => DemoMode.instance.isActive),
        _appVersion = appVersion ?? _readAppVersion,
        _renderArt = renderArt ?? EmergencyAlertShelf.render;

  static EmergencyAlertOutside _instance = EmergencyAlertOutside();
  static EmergencyAlertOutside get instance => _instance;
  @visibleForTesting
  static set instance(EmergencyAlertOutside value) => _instance = value;

  /// Apple TV, iPhone and iPad have places outside the app; nothing else.
  static OutsidePlatform? _thisPlatform() {
    if (PlatformDetection.isAppleTV) return OutsidePlatform.tvos;
    if (PlatformDetection.isIOS) return OutsidePlatform.ios;
    return null;
  }

  static UserPreferences? _appPrefs() =>
      GetIt.instance.isRegistered<UserPreferences>()
          ? GetIt.instance<UserPreferences>()
          : null;

  static Future<String> _readAppVersion() async {
    try {
      return (await package_info.PackageInfo.fromPlatform()).version;
    } catch (_) {
      return '';
    }
  }

  /// At least this often the home hears from this device (section 7.4).
  static const Duration registerEvery = Duration(hours: 24);

  /// After a failed registration, the next try.
  static const Duration retryAfter = Duration(minutes: 10);

  final EmergencyAlertService Function() _alertsOf;
  final UserPreferences? Function() _prefsOf;
  final AlertsOutsideNative _native;
  final AppBadgeCombiner _badge;
  final OutsideRegistrar _registrar;
  final DateTime Function() _clock;
  final OutsidePlatform? _platform;
  final bool Function() _demo;
  final Future<String> Function() _appVersion;
  final Future<Uint8List?> Function(ShelfAlertItem item) _renderArt;
  final Duration registerDelay;

  EmergencyAlertService get _alerts => _alertsOf();

  bool _started = false;
  void Function(String route)? _openRoute;
  UserPreferences? _listening;
  EmergencyAlertService? _listeningAlerts;

  OutsideDeviceKind _kind = OutsideDeviceKind.iphone;
  bool? _weaCapable;
  String _environment = 'production';
  String _bundleId = '';
  String _token = '';
  String _status = 'unknown';
  String _version = '';

  // The last answer the home gave, for a failed ask (same account only).
  List<EmergencyAlert> _lastAnswered = const <EmergencyAlert>[];
  String? _lastAnsweredKey;
  bool _everAnswered = false;

  // What was last put outside, so an unchanged state writes nothing.
  String? _shelfWritten;
  String? _deliveredKept;
  bool _forceNext = true;

  // The registration.
  Timer? _registerTimer;
  Timer? _dailyTimer;
  String? _sentBody;
  String? _sentAccount;
  DateTime? _sentAt;
  bool _registering = false;
  bool _registerAgain = false;

  /// The platform this runs on, or null where there is nothing outside.
  OutsidePlatform? get platform => _platform;

  /// What the system says about notifications on this device.
  String get notificationStatus => _status;
  bool get notificationsUndecided => _status == 'notDetermined';
  bool get notificationsAllowed =>
      _status == 'authorized' || _status == 'provisional';

  OutsideDevice get device => OutsideDevice(
        platform: _platform ?? OutsidePlatform.ios,
        kind: _platform == OutsidePlatform.tvos
            ? OutsideDeviceKind.appletv
            : _kind,
        weaCapable: _platform == OutsidePlatform.tvos ? false : _weaCapable,
      );

  /// The catalog's outside block (follows the catalog EmergencyAlertService
  /// holds).
  OutsideCatalog get outside => OutsideCatalog.of(_alerts.catalog);

  /// This device's choices, as they count now (a stored choice the catalog
  /// has since made the default counts as the default).
  OutsideChoices get choices => OutsideChoices.decode(
          _prefsOf()?.get(UserPreferences.emergencyAlertOutside) ?? '')
      .normalised(outside);

  Future<void> _store(OutsideChoices next) async {
    await _prefsOf()
        ?.set(UserPreferences.emergencyAlertOutside, next.normalised(outside).encode());
    _apply();
  }

  Future<void> setSurface(OutsideSurface s, bool on) =>
      _store(choices.withSurface(outside, s, on));

  Future<void> setSkipWea(bool on) => _store(choices.withSkipWea(outside, on));

  /// [value]: a bool for badge and shelf, a [PushLevel] for push.
  Future<void> setTypeChoice(String typeId, OutsideSurface s, Object value) =>
      _store(choices.withType(outside, typeId, s, value));

  /// Section 7.3 for this device as things stand.
  OutsideRules get rules => OutsideRules(
        catalog: _alerts.catalog,
        outside: outside,
        choices: choices,
        masterOn: _alerts.masterOn,
        device: device,
        hidden: _hiddenKeys(),
      );

  Set<String> _hiddenKeys() {
    final raw = _prefsOf()?.get(UserPreferences.emergencyAlertMemory) ?? '';
    final mem = EmergencyAlertMemory.decode(raw);
    return {
      for (final a in _currentAlerts())
        if (mem.isHidden(a.memoryKey)) a.memoryKey,
    };
  }

  /// The alerts as the outside sees them: the last answer, kept through a
  /// failed ask on the same account, and none once signed out.
  List<EmergencyAlert> _currentAlerts() {
    final svc = _alerts;
    final key = svc.source.key;
    if (svc.available) {
      _lastAnswered = svc.alerts;
      _lastAnsweredKey = key;
      _everAnswered = true;
      return _lastAnswered;
    }
    if (key == null || key != _lastAnsweredKey) {
      _lastAnswered = const <EmergencyAlert>[];
      _lastAnsweredKey = key;
      return _lastAnswered;
    }
    return _lastAnswered;
  }

  // ---- start ---------------------------------------------------------------

  /// Starts on Apple TV, iPhone and iPad; nothing elsewhere. [openRoute]
  /// opens an alert's details (`/alert/<lineage>`) from a tapped
  /// notification. Safe to call more than once.
  void start({void Function(String route)? openRoute}) {
    if (_platform == null || _started) return;
    _started = true;
    _openRoute = openRoute;
    try {
      WidgetsBinding.instance.addObserver(this);
    } catch (_) {}
    _bind();
    _native.setHandler(_onNative);
    _dailyTimer = Timer.periodic(const Duration(hours: 1), (_) => _scheduleRegister());
    unawaited(_boot());
  }

  Future<void> _boot() async {
    final info = await _native.deviceInfo();
    _kind = OutsideDeviceKind.tryParse(info['deviceKind']) ??
        (_platform == OutsidePlatform.tvos
            ? OutsideDeviceKind.appletv
            : OutsideDeviceKind.iphone);
    final w = info['weaCapable'];
    _weaCapable = w is bool ? w : null;
    final env = info['environment'];
    _environment = env == 'sandbox' ? 'sandbox' : 'production';
    _bundleId = info['bundleId'] is String ? info['bundleId'] as String : '';
    _status = await _native.authorizationStatus();
    _version = await _appVersion();
    // A token and needs no permission; the system hands it over later
    // (onToken), or now if it already had one for Dart.
    await _native.registerForPush();
    final pending = await _native.takePending();
    final t = pending['token'];
    if (t is String && t.isNotEmpty) _token = t;
    final open = pending['openLineage'];
    _forceNext = true;
    _apply();
    if (open is String) _openAlert(open);
  }

  void _bind() {
    final prefs = _prefsOf();
    if (prefs != null && !identical(prefs, _listening)) {
      _listening?.removeListener(_onChange);
      _listening = prefs;
      prefs.addListener(_onChange);
    }
    final svc = _alerts;
    if (!identical(svc, _listeningAlerts)) {
      _listeningAlerts?.removeListener(_onChange);
      _listeningAlerts = svc;
      svc.addListener(_onChange);
    }
  }

  void _onChange() => _apply();

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    // Back in front: the permission may have changed in Settings, and the
    // icon is corrected.
    unawaited(() async {
      _status = await _native.authorizationStatus();
      _forceNext = true;
      _apply();
    }());
  }

  @override
  void dispose() {
    _registerTimer?.cancel();
    _dailyTimer?.cancel();
    _listening?.removeListener(_onChange);
    _listeningAlerts?.removeListener(_onChange);
    try {
      WidgetsBinding.instance.removeObserver(this);
    } catch (_) {}
    super.dispose();
  }

  // ---- native calls --------------------------------------------------------

  Future<Object?> _onNative(String method, Map args) async {
    switch (method) {
      case AlertsOutsideWire.onToken:
        final t = args['token'];
        if (t is String && t != _token) {
          _token = t;
          _scheduleRegister();
        }
        return null;
      case AlertsOutsideWire.onPush:
        return handlePush(args);
      case AlertsOutsideWire.onOpenAlert:
        final l = args['lineage'];
        if (l is String) _openAlert(l);
        return null;
    }
    return null;
  }

  /// A push from the home (section 7.5). `ended`: those notifications go
  /// (native has already removed them; asked again here), then as
  /// `refresh`: the alerts are asked for again and everything outside is
  /// rewritten. Answers when done, so native can tell the system.
  Future<Object?> handlePush(Map args) async {
    final moontv = args['moontv'] is Map ? args['moontv'] as Map : args;
    final kind = moontv['kind'];
    mtvProbe('MTV-ALERT outside push kind=$kind');
    if (kind == 'ended') {
      final raw = moontv['lineages'];
      final lineages = <String>[
        if (raw is List)
          for (final l in raw)
            if (l is String && EmergencyAlert.linkIdOf(l) == l && l.isNotEmpty) l,
      ];
      if (lineages.isNotEmpty) await _native.removeDelivered(lineages);
    }
    await refreshNow(timeout: const Duration(seconds: 20));
    return true;
  }

  /// Asks the home for the alerts now and rewrites everything outside (a
  /// push, or Apple TV's background refresh). Never throws.
  Future<void> refreshNow({Duration timeout = const Duration(seconds: 8)}) async {
    if (_platform == null) return;
    try {
      await _alerts.refresh(reason: 'push').timeout(timeout);
    } catch (_) {}
    _forceNext = true;
    await applyNow();
  }

  String? _opened;
  DateTime? _openedAt;

  void _openAlert(String lineage) {
    if (EmergencyAlert.linkIdOf(lineage) != lineage || lineage.isEmpty) return;
    // The same tap can arrive twice (the live call and the one held for
    // launch): opened once.
    final now = _clock();
    if (_opened == lineage &&
        _openedAt != null &&
        now.difference(_openedAt!) < const Duration(seconds: 5)) {
      return;
    }
    _opened = lineage;
    _openedAt = now;
    _openRoute?.call('/alert/$lineage');
  }

  // ---- the permission ------------------------------------------------------

  /// The viewer chose "Allow" in Settings: the one system prompt. True when
  /// allowed.
  Future<bool> askPermission() async {
    final granted = await _native.requestAuthorization();
    _status = await _native.authorizationStatus();
    _forceNext = true;
    _apply();
    notifyListeners();
    return granted;
  }

  // ---- applying --------------------------------------------------------------

  Future<void>? _applying;
  bool _applyAgain = false;

  void _apply() {
    unawaited(applyNow());
  }

  /// Applies the rules to everything outside now (tests await it).
  Future<void> applyNow() {
    if (_platform == null) return Future<void>.value();
    if (_applying != null) {
      _applyAgain = true;
      return _applying!;
    }
    final run = () async {
      do {
        _applyAgain = false;
        await _applyOnce();
      } while (_applyAgain);
    }();
    _applying = run.whenComplete(() => _applying = null);
    return _applying!;
  }

  Future<void> _applyOnce() async {
    _bind();
    final force = _forceNext;
    _forceNext = false;
    final now = _clock();
    final svc = _alerts;
    final list = _currentAlerts();
    final r = rules;
    final signedOut = svc.source.key == null;
    // Nothing outside is touched before the home has answered once (a
    // launch before its first answer), unless the answer cannot matter: the
    // master switch is off, or nobody is signed in.
    final known = _everAnswered || signedOut || !svc.masterOn;

    // A place that is off is cleared whatever is known.
    if (known || !r.surfaceOn(OutsideSurface.badge)) {
      await _badge.setAlerts(
          r.surfaceOn(OutsideSurface.badge) ? r.badgeCount(list, now) : 0,
          force: force);
    }
    final place = _platform == OutsidePlatform.tvos
        ? OutsideSurface.shelf
        : OutsideSurface.push;
    if (known || !r.surfaceOn(place)) {
      if (_platform == OutsidePlatform.tvos) {
        await _writeShelf(r.on(list, OutsideSurface.shelf, now), now, force);
      } else {
        final keep = [
          for (final a in r.on(list, OutsideSurface.push, now)) a.lineageId,
        ]..sort();
        final key = keep.join(',');
        if (force || key != _deliveredKept) {
          _deliveredKept = key;
          await _native.keepDelivered(keep);
        }
      }
    }
    notifyListeners();
    _scheduleRegister();
  }

  Future<void> _writeShelf(
    List<EmergencyAlert> onShelf,
    DateTime now,
    bool force,
  ) async {
    final items = EmergencyAlertShelf.itemsFor(onShelf, _alerts.catalog);
    final file = EmergencyAlertShelf.fileFor(items,
        now: now, use24Hour: _use24Hour());
    final sameAs = file == null
        ? ''
        : jsonEncode({...file, 'generatedAt': 0});
    if (!force && sameAs == _shelfWritten) return;
    _shelfWritten = sameAs;
    final art = <String, Uint8List>{};
    for (final i in items) {
      final name = i.imageFile;
      if (art.containsKey(name)) continue;
      final png = await _renderArt(i);
      if (png != null) art[name] = png;
    }
    await _native.writeShelf(
        file, art, [for (final i in items) i.imageFile]);
    mtvProbe('MTV-ALERT outside shelf items=${items.length}');
  }

  bool _use24Hour() {
    try {
      return _prefsOf()?.get(UserPreferences.use24HourClock) ?? false;
    } catch (_) {
      return false;
    }
  }

  // ---- the registration ------------------------------------------------------

  String _installId() {
    final prefs = _prefsOf();
    final kept = prefs?.get(UserPreferences.emergencyAlertInstallId) ?? '';
    if (RegExp(r'^[A-Za-z0-9_-]{16,64}$').hasMatch(kept)) return kept;
    const chars =
        'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    final rnd = Random.secure();
    final id = String.fromCharCodes(
        List<int>.generate(32, (_) => chars.codeUnitAt(rnd.nextInt(chars.length))));
    unawaited(prefs?.set(UserPreferences.emergencyAlertInstallId, id));
    return id;
  }

  /// The body this device would send now (section 7.4).
  Map<String, Object?> registrationBody() {
    final svc = _alerts;
    final r = rules;
    return outsideRegistrationBody(
      installId: _installId(),
      device: device,
      token: _token,
      environment: _environment,
      bundleId: _bundleId,
      county: svc.place.county,
      place: svc.place.placeId,
      lat: svc.askPoint?.lat,
      lon: svc.askPoint?.lon,
      masterOn: svc.masterOn,
      choices: r.choices,
      hidden: r.hiddenForServer(_currentAlerts()),
      appVersion: _version,
      notificationsAllowed: _status,
    );
  }

  void _scheduleRegister() {
    if (!_started) return;
    _registerTimer?.cancel();
    _registerTimer = Timer(registerDelay, () => unawaited(registerNow()));
  }

  /// Sends the registration if it changed, the account changed, or a day
  /// has passed. Never throws.
  Future<void> registerNow() async {
    if (_platform == null || _demo()) return;
    if (_registering) {
      _registerAgain = true;
      return;
    }
    _registering = true;
    try {
      do {
        _registerAgain = false;
        final account = _registrar.key;
        if (account == null) {
          _sentBody = null;
          _sentAccount = null;
          continue;
        }
        final body = registrationBody();
        final text = jsonEncode(body);
        final now = _clock();
        final fresh = _sentAt != null && now.difference(_sentAt!) < registerEvery;
        if (text == _sentBody && account == _sentAccount && fresh) continue;
        if (utf8.encode(text).length > 16 * 1024) continue;
        try {
          await _registrar.register(body);
          _sentBody = text;
          _sentAccount = account;
          _sentAt = now;
          mtvProbe('MTV-ALERT outside registered '
              'token=${_token.isNotEmpty} status=$_status');
        } catch (e) {
          mtvProbe('MTV-ALERT outside register failed ${e.runtimeType}');
          _registerTimer?.cancel();
          _registerTimer = Timer(retryAfter, () => unawaited(registerNow()));
        }
      } while (_registerAgain);
    } finally {
      _registering = false;
    }
  }

  /// Sign-out, before the session goes: the home forgets this device after
  /// one last clean-up push (section 7.4), and the badge's alert part, the
  /// shelf and the delivered notifications are cleared here too. Never
  /// throws; gives up after a few seconds so a sign-out is never held up.
  static Future<void> signingOut(MediaServerClient? client) =>
      _instance._signingOut(client);

  Future<void> _signingOut(MediaServerClient? client) async {
    if (_platform == null) return;
    _sentBody = null;
    _sentAccount = null;
    _sentAt = null;
    _registerTimer?.cancel();
    final id = _prefsOf()?.get(UserPreferences.emergencyAlertInstallId) ?? '';
    try {
      final api = _AppRegistrar.apiOf(client);
      if (api != null && (id.isNotEmpty || _token.isNotEmpty) && !_demo()) {
        // The push token too (alerts API v1.9): the home keeps registrations
        // by device, not by account, and forgets every one with this token,
        // so a signed-out device stops getting alerts. An older home reads
        // the installId alone and ignores the rest.
        await api
            .removeAlertDevice(<String, Object?>{
              'v': 1,
              'installId': ?(id.isEmpty ? null : id),
              'token': ?(_token.isEmpty ? null : _token),
            })
            .timeout(const Duration(seconds: 3));
      }
    } catch (_) {}
    try {
      await _badge.setAlerts(0, force: true);
      if (_platform == OutsidePlatform.tvos) {
        _shelfWritten = '';
        await _native.writeShelf(null, const {}, const []);
      } else {
        _deliveredKept = '';
        await _native.keepDelivered(const []);
      }
    } catch (_) {}
    _lastAnswered = const <EmergencyAlert>[];
    _lastAnsweredKey = null;
    _everAnswered = false;
  }

  @visibleForTesting
  String? get debugSentBody => _sentBody;
}
