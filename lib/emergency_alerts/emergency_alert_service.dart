/// The app's emergency alerts: asks the home for the alerts at this
/// television's place, decides what is on screen, and makes the sound and the
/// pause happen (the server scripts docs/EMERGENCY-ALERTS-SPEC.md and
/// docs/EMERGENCY-ALERTS-API.md; the owner's decisions of 2026-11-17).
///
/// WHEN IT ASKS. About every 45 s while the app is in front, and at once on
/// launch, on coming back to the front, on sign-in, when the place changes,
/// and when the home nudges this session (a SendString starting with
/// [EmergencyAlertService.nudgeMark], spec section 5). A 404 or any failure
/// claims nothing new: with nothing held that is "no alerts" (an older home
/// has no such route), and an alert already listed stands until its own
/// expiry. Never in the demo.
///
/// THE CATALOG ([catalog]): the home's list of alert types, which Settings
/// is built from and every alert is judged against. Asked for on launch, on
/// sign-in, on coming back to the front, when Settings opens, and whenever
/// an alerts answer names a `catalogVersion` other than the one held. The
/// last good one is kept on the device (UserPreferences.emergencyAlertCatalog);
/// with none, the copy shipped as an asset; a 404 (an older home) means the
/// shipped copy. A failed ask keeps what is held.
///
/// THE SOUNDS THE CATALOG LISTS (`soundAssets`; today Canada's official
/// attention signal): whenever a catalog is read or changes, any listed sound
/// whose kept copy is missing or does not match its SHA-256 is fetched from
/// the home (`/UnifiedSearch/Alerts/Sound?key=`), checked, and kept on this
/// device; a sound no longer listed is deleted
/// (emergency_alert_sound_assets.dart). Never in the demo.
///
/// WHAT IS SHOWN ([presentation]). With the master switch off, NOTHING is
/// shown or sounded, forced types included (the owner, 2026-11-17). With it on:
/// each active alert, most severe first, as the person's choice for its type
/// says, else as the home suggests (its `presentation`); a forced type always
/// as the home says, whatever is stored for it. A full-screen alert takes
/// over until it
/// is dismissed, then is a one-line bar until it expires. A banner shows its
/// whole text once, then is a one-line bar. An alert whose `expires` has
/// passed is dropped even if the home still lists it. A snoozed full-screen
/// alert is a bar until its snooze ends, then takes over again, silently.
///
/// SLIDE AWAY (the owner, 2026-11-22: "non consequential alerts should slide away
/// over time if not acknowledged"). An alert the home gives a slide-away
/// time ([AlertCatalog.slideAwayAfter]: statements, outlooks and minor
/// advisories 2 minutes, moderate ones 5 by default; never for Severe,
/// Extreme, warnings, forced and broadcast-intrusive alerts) leaves the strip
/// by itself that long after it came onto it, unless it was acknowledged
/// (Dismiss, as before) first. Twice as long while VoiceOver or Switch
/// Control is running. Its time runs only while the strip is what is drawn
/// (not behind a full-screen alert), survives a relaunch, and starts again
/// after a snooze. Slid away is not dismissed: the alert stays in [alerts]
/// (Settings' list of current alerts, its details, the Top Shelf link) and
/// on the icon badge until it ends, and it never comes back to the strip
/// unless it is updated (a new revision is a new alert) or grows more
/// severe ([AlertCatalog.isMoreSevere]), which shows it again as new.
library;

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../auth/repositories/session_repository.dart';
import '../demo/demo_mode.dart';
import '../playback/app_on_screen.dart';
import '../playback/remote_playback_commands.dart';
import '../preference/user_preferences.dart';
import '../util/mtv_probe.dart';
import 'emergency_alert.dart';
import 'emergency_alert_catalog.dart';
import 'emergency_alert_location.dart';
import 'emergency_alert_memory.dart';
import 'emergency_alert_sound.dart';
import 'emergency_alert_sound_assets.dart';

/// Where this device's alerts are for (alerts API v1.5; the owner, 2026-11-22:
/// "Weather alerting should only apply to the location of the viewer", then
/// "Ensure that when I move boxes or create a new one that the alerts will be
/// for wherever we place that box"). Three ways, in this order:
///
/// * **chosen** by hand ([county] set; [placeId] when it is one of the
///   home's places): it sticks until it is changed here;
/// * **here**: the device's own location ([here]; [lat]/[lon] its last fix,
///   rounded to 0.01 degree), on Apple TV, iPhone and iPad when the person
///   allowed it; with no fix (yet) it follows its server like home;
/// * **home**: the server's current place, live, so a TV taken to another
///   house with its own server gets that server's place. [asked] records that
///   the one question about location was answered (no), so it is never asked
///   again.
///
/// Stored on the device only (never synced).
@immutable
class AlertPlace {
  const AlertPlace({
    this.county = '',
    this.name = '',
    this.placeId = '',
    this.here = false,
    this.lat,
    this.lon,
    this.asked = false,
  });

  /// Not decided yet: follows the server, and may ask once about location.
  static const AlertPlace home = AlertPlace();

  /// Follows the server; the question about location was answered.
  static const AlertPlace homeAsked = AlertPlace(asked: true);

  /// Where this device is (no fix yet).
  static const AlertPlace hereNoFix = AlertPlace(here: true);

  /// One of the home's places, chosen here.
  factory AlertPlace.of(AlertHomePlace p) =>
      AlertPlace(county: p.county, name: p.name, placeId: p.id);

  final String county;
  final String name;
  final String placeId;
  final bool here;
  final double? lat;
  final double? lon;
  final bool asked;

  /// Chosen by hand: sticks.
  bool get isChosen => county.isNotEmpty;

  /// The device's own location.
  bool get isHere => here && !isChosen;

  /// The server's current place.
  bool get isHome => !isChosen && !here;

  bool get hasFix => lat != null && lon != null;

  String encode() {
    if (isChosen) {
      return jsonEncode(<String, String>{
        'county': county,
        'name': name,
        if (placeId.isNotEmpty) 'place': placeId,
      });
    }
    if (isHere) {
      return jsonEncode(<String, Object>{
        'mode': 'here',
        if (hasFix) 'lat': lat!,
        if (hasFix) 'lon': lon!,
      });
    }
    return asked ? jsonEncode(<String, String>{'mode': 'home'}) : '';
  }

  static AlertPlace decode(String raw) {
    if (raw.trim().isEmpty) return home;
    try {
      final json = jsonDecode(raw);
      if (json is! Map) return home;
      if (json['mode'] == 'here') {
        final la = json['lat'], lo = json['lon'];
        if (la is num && lo is num && la.abs() <= 90 && lo.abs() <= 180) {
          final r = AlertLocationSource.round(la.toDouble(), lo.toDouble());
          return AlertPlace(here: true, lat: r.lat, lon: r.lon);
        }
        return hereNoFix;
      }
      if (json['mode'] == 'home') return homeAsked;
      final county = normaliseCounty(json['county']?.toString());
      if (county == null) return home;
      final id = json['place']?.toString() ?? '';
      return AlertPlace(
        county: county,
        name: json['name']?.toString() ?? '',
        placeId: AlertHomePlace.validId(id) ? id : '',
      );
    } catch (_) {
      return home;
    }
  }

  /// A county as the 6-digit SAME code (`0SSCCC`), from 5 or 6 digits; null
  /// when it is not one.
  static String? normaliseCounty(String? raw) {
    final s = raw?.trim() ?? '';
    if (!RegExp(r'^\d{5,6}$').hasMatch(s)) return null;
    return s.length == 5 ? '0$s' : s;
  }

  @override
  bool operator ==(Object other) =>
      other is AlertPlace &&
      other.county == county &&
      other.name == name &&
      other.placeId == placeId &&
      other.here == here &&
      other.lat == lat &&
      other.lon == lon &&
      other.asked == asked;

  @override
  int get hashCode => Object.hash(county, name, placeId, here, lat, lon, asked);
}

/// What is on screen now.
@immutable
class AlertPresentation {
  const AlertPresentation({
    this.takeover,
    this.takeoversWaiting = 0,
    this.expandedBanner,
    this.bars = const <EmergencyAlert>[],
    this.slidAway = const <EmergencyAlert>[],
  });

  static const AlertPresentation empty = AlertPresentation();

  /// Active alerts that slid off the strip by themselves (never
  /// acknowledged): not on screen, still current. The host eases the strip
  /// off the bottom of the screen when the last one on it goes this way.
  final List<EmergencyAlert> slidAway;

  /// The full-screen alert, or null.
  final EmergencyAlert? takeover;

  /// How many more full-screen alerts come after it.
  final int takeoversWaiting;

  /// The banner just arrived, held first on the strip while it is read, or
  /// null. Its sound plays while it is.
  final EmergencyAlert? expandedBanner;

  /// The rest of the strip, most severe first: the banners already read and
  /// the full-screen alerts already dismissed or snoozed. The strip shows
  /// one at a time, in turn.
  final List<EmergencyAlert> bars;

  /// Everything on the strip, the new one first.
  List<EmergencyAlert> get strip => <EmergencyAlert>[
        ?expandedBanner,
        ...bars,
      ];

  bool get isEmpty =>
      takeover == null && expandedBanner == null && bars.isEmpty;
}

/// Pauses and resumes whatever is playing (tests replace it).
abstract class AlertPlaybackControl {
  bool get isPlaying;
  Future<void> pause();
  Future<void> resume();
}

class _AppPlaybackControl implements AlertPlaybackControl {
  const _AppPlaybackControl();

  PlaybackManager? get _manager => GetIt.instance.isRegistered<PlaybackManager>()
      ? GetIt.instance<PlaybackManager>()
      : null;

  @override
  bool get isPlaying {
    try {
      return _manager?.state.isPlaying ?? false;
    } catch (_) {
      return false;
    }
  }

  // The player on screen first, as a remote Pause is (its own pause, its
  // own still frame); the manager when no player is registered.
  @override
  Future<void> pause() async {
    if (await RemotePlaybackCommands.dispatch(RemotePlaybackCommand.pause)) {
      return;
    }
    await _manager?.pause();
  }

  @override
  Future<void> resume() async {
    if (await RemotePlaybackCommands.dispatch(RemotePlaybackCommand.unpause)) {
      return;
    }
    await _manager?.resume();
  }
}

/// Asks the home (tests replace it). [key] names the signed-in server and
/// profile, or null when nobody is signed in.
abstract class AlertsSource {
  String? get key;
  Future<EmergencyAlertsAnswer> alerts(String? county);

  /// The home's catalog as sent; null when it has none (a 404, an older
  /// home); throws when it could not be asked.
  Future<Map<String, dynamic>?> catalog();

  /// The bytes of the catalog's sound [key]; null when the home has none
  /// (a 404, an older home) or it is over the limit; throws when it could
  /// not be asked. Not yet checked: the caller checks the SHA-256.
  Future<Uint8List?> sound(String key);
  Future<Map<String, dynamic>> places({String? state, String? zip});
}

/// Asks the home for the alerts at a place (alerts API v1.5): a home place,
/// or the device's own point. A separate interface so the test fakes that
/// `implements` [AlertsSource] stay as they are; the service asks
/// `is AlertsPointSource` and otherwise asks by county.
abstract class AlertsPointSource {
  Future<EmergencyAlertsAnswer> alertsAt({String? county, String? place, double? lat, double? lon});
}

class _AppAlertsSource implements AlertsSource, AlertsPointSource {
  const _AppAlertsSource();

  MediaServerClient? get _client {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<MediaServerClient>()) return null;
    if (getIt.isRegistered<SessionRepository>()) {
      final session = getIt<SessionRepository>();
      if (session.activeUserId == null) return null;
    }
    try {
      return getIt<MediaServerClient>();
    } catch (_) {
      return null;
    }
  }

  EmergencyAlertsApi? get _api {
    try {
      final api = _client?.unifiedSearchApi;
      return api is EmergencyAlertsApi ? api as EmergencyAlertsApi : null;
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
  Future<EmergencyAlertsAnswer> alerts(String? county) async {
    final api = _api;
    if (api == null) throw StateError('no alerts here');
    return EmergencyAlertsAnswer.fromJson(await api.emergencyAlerts(county: county));
  }

  @override
  Future<EmergencyAlertsAnswer> alertsAt({String? county, String? place, double? lat, double? lon}) async {
    final api = _api;
    if (api == null) throw StateError('no alerts here');
    if (api is! EmergencyAlertsPointApi) return alerts(county);
    return EmergencyAlertsAnswer.fromJson(await (api as EmergencyAlertsPointApi)
        .emergencyAlertsAt(county: county, place: place, lat: lat, lon: lon));
  }

  @override
  Future<Map<String, dynamic>?> catalog() async {
    if (_client == null) throw StateError('nobody signed in');
    final api = _api;
    // Not a home with alerts at all: the shipped catalog.
    if (api == null) return null;
    return api.emergencyAlertCatalog();
  }

  @override
  Future<Uint8List?> sound(String key) async {
    if (_client == null) throw StateError('nobody signed in');
    final api = _api;
    if (api == null) return null;
    return api.emergencyAlertSound(key, maxBytes: AlertSoundAsset.maxBytes);
  }

  @override
  Future<Map<String, dynamic>> places({String? state, String? zip}) async {
    final api = _api;
    if (api == null) throw StateError('no places here');
    return api.emergencyAlertPlaces(state: state, zip: zip);
  }
}

class EmergencyAlertService extends ChangeNotifier with WidgetsBindingObserver {
  EmergencyAlertService({
    AlertsSource? source,
    UserPreferences? Function()? prefs,
    AlertPlaybackControl? playback,
    AlertSoundPlayer? sound,
    AlertSoundAssets? soundAssets,
    DateTime Function()? clock,
    bool Function()? demo,
    Future<String> Function()? bundledCatalog,
    bool Function()? accessibleNavigation,
    AlertLocationSource? location,
    bool Function()? appInFront,
    this.pollEvery = const Duration(seconds: 45),
    this.fixEvery = const Duration(hours: 3),
  })  : _source = source ?? const _AppAlertsSource(),
        _appInFront = appInFront ?? appOnScreen,
        _location = location ?? AlertLocationSource.platform(),
        _accessibleNavigation = accessibleNavigation ?? _voiceOverNow,
        _bundledCatalog = bundledCatalog ?? _loadBundledCatalog,
        _prefsOf = prefs ?? _appPrefs,
        _playback = playback ?? const _AppPlaybackControl(),
        _sound = sound ?? AlertSoundPlayer.instance,
        _assets = soundAssets ?? AlertSoundAssets(),
        _clock = clock ?? DateTime.now,
        _demo = demo ?? (() => DemoMode.instance.isActive);

  final AlertLocationSource _location;

  /// How often the device's own location is read again while it runs (a fix
  /// is also taken at launch and on coming back to the front).
  final Duration fixEvery;
  DateTime? _lastFixAt;
  bool _locBusy = false;

  /// Whether location is allowed now (null: not asked yet this run). A
  /// permission taken away in the system's Settings stops the last fix from
  /// being used: the device then follows its server.
  bool? _locationAllowed;

  /// Whether this device can know where it is at all (Apple TV, iPhone, iPad).
  AlertLocationStatus locationStatus = AlertLocationStatus.unavailable;

  static EmergencyAlertService _instance = EmergencyAlertService();
  static EmergencyAlertService get instance => _instance;
  @visibleForTesting
  static set instance(EmergencyAlertService value) => _instance = value;

  /// What the home's nudge starts with (spec section 5).
  static const String nudgeMark = 'moontv-alerts:';

  /// A SendString from the home. True when it was the alerts nudge (and so
  /// must not go anywhere else); the alerts are asked for at once.
  static bool receiveNudge(String text) {
    if (!text.startsWith(nudgeMark)) return false;
    unawaited(_instance.refresh(reason: 'nudge'));
    return true;
  }

  /// Where the shipped catalog is (pubspec.yaml lists the folder).
  static const String bundledCatalogAsset = 'assets/emergency_alerts/catalog.json';

  static Future<String> _loadBundledCatalog() =>
      rootBundle.loadString(bundledCatalogAsset);

  /// A DisplayMessage that repeats an alert this app already shows: the
  /// home sends other Jellyfin apps the alert's text as a DisplayMessage and
  /// never sends Moon TV one, but should one arrive it is not shown twice. A
  /// header starting "TEST: " (an exercise) or equal to an active alert's
  /// event, in any of its languages.
  static bool isAlertEcho(String? header) {
    final h = header?.trim() ?? '';
    if (h.isEmpty) return false;
    if (h.startsWith('TEST: ')) return true;
    for (final a in _instance._alerts) {
      if (a.text.event.isNotEmpty && a.text.event == h) return true;
      for (final t in a.translations) {
        if (t.event.isNotEmpty && t.event == h) return true;
      }
    }
    return false;
  }

  static bool _voiceOverNow() {
    try {
      return WidgetsBinding
          .instance.platformDispatcher.accessibilityFeatures.accessibleNavigation;
    } catch (_) {
      return false;
    }
  }

  static UserPreferences? _appPrefs() =>
      GetIt.instance.isRegistered<UserPreferences>()
          ? GetIt.instance<UserPreferences>()
          : null;

  final AlertsSource _source;
  final UserPreferences? Function() _prefsOf;
  final AlertPlaybackControl _playback;
  final AlertSoundPlayer _sound;
  final AlertSoundAssets _assets;
  final DateTime Function() _clock;
  final bool Function() _demo;
  final Future<String> Function() _bundledCatalog;
  final bool Function() _accessibleNavigation;

  /// Whether the app is on the television now (`appOnScreen`). Away, an
  /// alert makes no sound and resumes nothing (the A12's weather
  /// radio, 2026-12-01): see [_applyEffects] and [_applyPause].
  final bool Function() _appInFront;
  final Duration pollEvery;

  AlertCatalog _catalog = AlertCatalog.minimal;
  AlertCatalog? _bundled;
  bool _catalogLoaded = false;
  Future<void>? _catalogLoading;
  Future<void>? _catalogAsking;
  DateTime? _catalogAskedAt;
  String _catalogAskedFor = '';
  Future<void>? _soundSync;
  bool _soundSyncAgain = false;

  bool _started = false;
  bool _foreground = true;
  Timer? _poll;
  Timer? _expiry;
  StreamSubscription<SessionState>? _sessionSub;
  UserPreferences? _listening;

  List<EmergencyAlert> _alerts = const <EmergencyAlert>[];
  EmergencyAlertsAnswer _answer = EmergencyAlertsAnswer.none;
  bool _answered = false;
  bool _asking = false;
  bool _askAgain = false;
  String? _lastSourceKey;
  AlertPlace _lastPlace = AlertPlace.home;
  bool _lastMaster = true;
  String _lastChoices = '';

  EmergencyAlertMemory? _memory;

  EmergencyAlert? _sample;

  AlertPresentation _presentation = AlertPresentation.empty;
  final Set<String> _presented = <String>{};
  String? _soundingKey;
  final Set<String> _pauseHolders = <String>{};
  bool _wePaused = false;

  /// The alerts the home listed last, still active, most severe first.
  List<EmergencyAlert> get alerts => List.unmodifiable(_alerts);

  /// The home's last answer (its county names among it).
  EmergencyAlertsAnswer get answer => _answer;

  /// True once the home has answered the alerts route.
  bool get available => _answered;

  /// The home's weather radio channel, only while its last ask was answered:
  /// a lost poll keeps the alerts on screen but no longer claims the radio
  /// (no data beats bad data). Null from an older home, or none.
  AlertRadioListen? get radioListen => _answered ? _answer.radioListen : null;

  AlertPresentation get presentation => _presentation;

  /// For the settings screen's places and the tests.
  AlertsSource get source => _source;

  /// The alert types: the home's, else the last good one kept here, else the
  /// shipped one, else [AlertCatalog.minimal] until one of those is read.
  AlertCatalog get catalog => _catalog;

  /// How [a] looks (icon, colour, its kind's name).
  AlertLook lookOf(EmergencyAlert a) => _catalog.lookOf(a);

  // ---- settings ----------------------------------------------------------

  /// This device's master switch (the owner, 2026-11-21: this device only;
  /// [UserPreferences.emergencyAlertsOnHere]).
  bool get masterOn =>
      _prefsOf()?.emergencyAlertsOnHere ??
      UserPreferences.emergencyAlertsEnabled.defaultValue;

  AlertChoices get choices => AlertChoices.decode(
      _prefsOf()?.get(UserPreferences.emergencyAlertChoices) ?? '');

  AlertPlace get place => AlertPlace.decode(
      _prefsOf()?.get(UserPreferences.emergencyAlertPlace) ?? '');

  Future<void> setMasterOn(bool on) async {
    await _prefsOf()?.setEmergencyAlertsOnHere(on);
  }

  /// The person chose [choice] for [type]; only what differs from the
  /// type's current default is stored (and synced).
  Future<void> setChoice(AlertType type, AlertChoice choice) async {
    final next = choices.withChoice(type, choice);
    await _prefsOf()?.set(UserPreferences.emergencyAlertChoices, next.encode());
  }

  Future<void> setPlace(AlertPlace place) async {
    await _prefsOf()?.set(UserPreferences.emergencyAlertPlace, place.encode());
  }

  /// How long [a] stays on the strip unacknowledged before it slides away,
  /// or null for never: the catalog's rule, twice as long while VoiceOver or
  /// Switch Control is running (Apple: "Minimize use of time-boxed interface
  /// elements"; [voiceOverHoldFactor] in util/system_motion.dart).
  Duration? slideAwayAfter(EmergencyAlert a) {
    final base = _catalog.slideAwayAfter(a);
    if (base == null) return null;
    return _accessibleNavigation() ? base * 2 : base;
  }

  AlertBehaviour behaviourOf(EmergencyAlert a) => _catalog.behaviourOf(
        a,
        masterOn: masterOn,
        choices: choices,
      );

  // ---- start -------------------------------------------------------------

  /// Starts asking. Safe to call more than once.
  void start() {
    if (_started) return;
    _started = true;
    try {
      WidgetsBinding.instance.addObserver(this);
    } catch (_) {}
    _bindPrefs();
    if (GetIt.instance.isRegistered<SessionRepository>()) {
      _sessionSub = GetIt.instance<SessionRepository>().stateStream.listen((s) {
        if (s == SessionState.ready) unawaited(refresh(reason: 'session'));
      });
    }
    _schedulePoll();
    unawaited(refresh(reason: 'launch'));
  }

  void _bindPrefs() {
    final prefs = _prefsOf();
    if (prefs == null || identical(prefs, _listening)) return;
    _listening?.removeListener(_onPrefs);
    _listening = prefs;
    _lastPlace = place;
    _lastMaster = masterOn;
    _lastChoices = prefs.get(UserPreferences.emergencyAlertChoices);
    prefs.addListener(_onPrefs);
  }

  void _onPrefs() {
    final p = place;
    final m = masterOn;
    final c = _prefsOf()?.get(UserPreferences.emergencyAlertChoices) ?? '';
    final key = _source.key;
    if (p != _lastPlace || key != _lastSourceKey) {
      _lastPlace = p;
      unawaited(refresh(reason: 'place'));
    }
    if (m != _lastMaster || c != _lastChoices) {
      _lastMaster = m;
      _lastChoices = c;
      _recompute();
    }
  }

  /// On the television now: the lifecycle this service has seen, and the
  /// binding's own reading (a cold start in the background reports no change
  /// to an observer that was added after it).
  bool get _inFront => _foreground && _appInFront();

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final front = state == AppLifecycleState.resumed;
    if (front == _foreground) return;
    _foreground = front;
    if (front) {
      _schedulePoll();
      unawaited(refresh(reason: 'resume'));
    } else {
      _poll?.cancel();
      _poll = null;
    }
  }

  void _schedulePoll() {
    _poll?.cancel();
    _poll = Timer.periodic(pollEvery, (_) {
      if (_foreground) unawaited(refresh(reason: 'poll'));
    });
  }

  @override
  void dispose() {
    _poll?.cancel();
    _expiry?.cancel();
    unawaited(_sessionSub?.cancel());
    _listening?.removeListener(_onPrefs);
    try {
      WidgetsBinding.instance.removeObserver(this);
    } catch (_) {}
    super.dispose();
  }

  // ---- asking ------------------------------------------------------------

  /// The reasons that ask for the catalog as well as the alerts.
  static const Set<String> _catalogReasons = <String>{
    'launch',
    'session',
    'resume',
    'settings',
  };

  /// Asks the home now (and for the catalog, on launch, sign-in, resume,
  /// Settings, or a new `catalogVersion`). Never throws; a failure claims
  /// nothing new, and what the home last listed stands until its own expiry.
  Future<void> refresh({String reason = 'ask'}) async {
    _bindPrefs();
    await loadCatalog();
    if (_demo()) {
      // The demo never asks a real home, and has no real alerts.
      _setAlerts(const <EmergencyAlert>[], EmergencyAlertsAnswer.none,
          answered: false);
      return;
    }
    if (_asking) {
      _askAgain = true;
      return;
    }
    _asking = true;
    try {
      do {
        _askAgain = false;
        final key = _source.key;
        _lastSourceKey = key;
        if (key == null) {
          _setAlerts(const <EmergencyAlert>[], EmergencyAlertsAnswer.none,
              answered: false);
          continue;
        }
        final p = place;
        try {
          final answer = await _ask(p);
          // Signed out or switched while asking: that answer is not ours.
          if (_source.key != key) continue;
          _setAlerts(answer.alerts, answer, answered: true);
          final v = answer.catalogVersion;
          if (_catalogReasons.contains(reason)) {
            await _askCatalog(key);
          } else if (v.isNotEmpty && v != _catalog.version) {
            await _askCatalog(key, forVersion: v);
          }
        } catch (e) {
          if (_source.key != key) continue;
          // The home did not answer this time. Nothing new is claimed
          // (`available` goes false), but a warning already on screen is
          // not taken down by one lost poll in the storm it warns of: each
          // alert carries its own expiry and `_recompute` drops it then
          // (Fable review 2026-11-29, X-M2). With nothing held this is "no
          // alerts", as before.
          _answered = false;
          _recompute();
          if (_catalogReasons.contains(reason)) await _askCatalog(key);
        }
      } while (_askAgain);
    } finally {
      _asking = false;
    }
    // Where this device is (2026-11-22): a fix at launch and on coming back
    // to the front, then every fixEvery; the first launch asks once.
    if (const {'launch', 'resume', 'session', 'poll', 'settings'}.contains(reason)) {
      unawaited(followDevice(force: reason == 'launch' || reason == 'resume'));
    }
  }

  /// The point this device asks with: its own fix, when it is "here", has
  /// one and still may use it; else null (it follows its server).
  AlertPoint? get askPoint {
    final p = place;
    if (!p.isHere || !p.hasFix || _locationAllowed == false) return null;
    return AlertLocationSource.round(p.lat!, p.lon!);
  }

  Future<EmergencyAlertsAnswer> _ask(AlertPlace p) {
    final pt = askPoint;
    final src = _source;
    if (src is AlertsPointSource) {
      final point = src as AlertsPointSource;
      if (p.isChosen) return point.alertsAt(county: p.county, place: p.placeId.isEmpty ? null : p.placeId);
      if (pt != null) return point.alertsAt(lat: pt.lat, lon: pt.lon);
      return point.alertsAt();
    }
    return src.alerts(p.isChosen ? p.county : null);
  }

  /// Follows where the device is (the owner, 2026-11-22): asks once about
  /// location (the system's prompt, with plain words in Info.plist), then
  /// takes a fix at launch, on coming back to the front and every
  /// [fixEvery]. A place chosen by hand is never touched; "no" is kept and
  /// never asked again; the demo never asks.
  Future<void> followDevice({bool force = false}) async {
    if (_locBusy || _demo()) return;
    _locBusy = true;
    try {
      var p = place;
      if (p.isChosen || !masterOn || _source.key == null) return;
      var st = await _location.status();
      _setLocationStatus(st);
      if (st == AlertLocationStatus.unavailable) return;
      if (!p.isHere) {
        if (p.asked) return;
        if (st == AlertLocationStatus.notDetermined) {
          mtvProbe('MTV-ALERT location ask');
          st = await _location.request();
          _setLocationStatus(st);
        }
        if (place != p) return;                 // changed while the question was up
        if (st != AlertLocationStatus.authorized) {
          await setPlace(AlertPlace.homeAsked);
          return;
        }
        await setPlace(AlertPlace.hereNoFix);
        p = place;
      }
      _locationAllowed = st == AlertLocationStatus.authorized;
      if (!_locationAllowed!) {
        notifyListeners();
        return;
      }
      final now = _clock();
      if (!force && p.hasFix && _lastFixAt != null && now.difference(_lastFixAt!) < fixEvery) return;
      final fix = await _location.current();
      _lastFixAt = now;
      final cur = place;
      if (fix == null || !cur.isHere) return;
      if (cur.lat == fix.lat && cur.lon == fix.lon) return;
      mtvProbe('MTV-ALERT location moved');
      await setPlace(AlertPlace(here: true, lat: fix.lat, lon: fix.lon));
    } finally {
      _locBusy = false;
    }
  }

  void _setLocationStatus(AlertLocationStatus st) {
    if (st == locationStatus) return;
    locationStatus = st;
    notifyListeners();
  }

  /// Settings' "Use where this device is": asks (once; the system keeps a
  /// no) and follows the device when allowed. The status after.
  Future<AlertLocationStatus> useDeviceLocation() async {
    var st = await _location.status();
    if (st == AlertLocationStatus.notDetermined) st = await _location.request();
    _setLocationStatus(st);
    if (st == AlertLocationStatus.authorized) {
      _locationAllowed = true;
      if (!place.isHere) await setPlace(AlertPlace.hereNoFix);
      await followDevice(force: true);
    } else {
      notifyListeners();
    }
    return st;
  }

  void _setAlerts(
    List<EmergencyAlert> alerts,
    EmergencyAlertsAnswer answer, {
    required bool answered,
  }) {
    _answer = answer;
    _answered = answered;
    _alerts = List<EmergencyAlert>.of(alerts);
    _recompute();
  }

  // ---- the catalog -------------------------------------------------------

  /// Reads the catalog kept on the device, else the shipped one. Once; safe
  /// to call again.
  Future<void> loadCatalog() {
    if (_catalogLoaded) return Future<void>.value();
    return _catalogLoading ??= _loadCatalog();
  }

  Future<void> _loadCatalog() async {
    final kept = AlertCatalog.decode(
        _prefsOf()?.get(UserPreferences.emergencyAlertCatalog) ?? '');
    final bundled = await _readBundled();
    _catalogLoaded = true;
    // An ask that finished first wins.
    if (!identical(_catalog, AlertCatalog.minimal)) return;
    final next = kept ?? bundled;
    if (next != null) _useCatalog(next);
    _syncSounds();
  }

  Future<AlertCatalog?> _readBundled() async {
    if (_bundled != null) return _bundled;
    try {
      _bundled = AlertCatalog.decode(await _bundledCatalog());
    } catch (_) {
      _bundled = null;
    }
    return _bundled;
  }

  /// Asks the home for its catalog (one ask at a time). For a version
  /// mismatch, at most once every five minutes per version, so a home whose
  /// catalog route fails is not asked on every poll.
  Future<void> _askCatalog(String key, {String? forVersion}) async {
    final now = _clock();
    if (forVersion != null &&
        forVersion == _catalogAskedFor &&
        _catalogAskedAt != null &&
        now.difference(_catalogAskedAt!) < const Duration(minutes: 5)) {
      return;
    }
    _catalogAskedAt = now;
    _catalogAskedFor = forVersion ?? '';
    final running = _catalogAsking;
    if (running != null) return running;
    final ask = _doAskCatalog(key);
    _catalogAsking = ask;
    try {
      await ask;
    } finally {
      _catalogAsking = null;
    }
  }

  Future<void> _doAskCatalog(String key) async {
    Map<String, dynamic>? json;
    try {
      json = await _source.catalog();
    } catch (_) {
      return; // Out of reach: keep what is held.
    }
    if (_source.key != key) return;
    if (json == null) {
      // An older home without a catalog: the shipped one, and nothing kept.
      final bundled = await _readBundled();
      await _prefsOf()?.set(UserPreferences.emergencyAlertCatalog, '');
      _useCatalog(bundled ?? AlertCatalog.minimal);
      _syncSounds();
      return;
    }
    final parsed = AlertCatalog.fromJson(json);
    if (parsed == null) return; // Not one this build can read: keep ours.
    if (parsed.raw.length <= AlertCatalog.maxBytes) {
      await _prefsOf()?.set(UserPreferences.emergencyAlertCatalog, parsed.raw);
    }
    _useCatalog(parsed);
    _syncSounds();
  }

  // ---- the catalog's sounds ---------------------------------------------

  /// Brings the kept sounds in line with the catalog held now (one sync at a
  /// time; one more runs after it when asked meanwhile). In the background:
  /// a slow download never holds up the alerts. Never in the demo, and
  /// nothing is fetched with nobody signed in.
  void _syncSounds() {
    if (_demo()) return;
    if (_soundSync != null) {
      _soundSyncAgain = true;
      return;
    }
    _soundSync = _runSoundSync().whenComplete(() => _soundSync = null);
  }

  Future<void> _runSoundSync() async {
    do {
      _soundSyncAgain = false;
      if (_demo()) return;
      final key = _source.key;
      await _assets.sync(
        _catalog,
        // Nobody signed in: only what is no longer listed is deleted; the
        // sign-in's own catalog ask fetches.
        key == null
            ? null
            : (k) async {
                // Signed out, switched, or the demo since: nothing is asked.
                if (_source.key != key || _demo()) return null;
                return _source.sound(k);
              },
        now: _clock(),
      );
    } while (_soundSyncAgain);
  }

  /// The sync running now, if any (tests wait for it).
  @visibleForTesting
  Future<void> get debugSoundSync => _soundSync ?? Future<void>.value();

  void _useCatalog(AlertCatalog next) {
    final changed = next.raw != _catalog.raw || next.version != _catalog.version;
    _catalog = next;
    if (changed) _recompute();
  }

  // ---- memory ------------------------------------------------------------

  EmergencyAlertMemory get _mem => _memory ??= EmergencyAlertMemory.decode(
      _prefsOf()?.get(UserPreferences.emergencyAlertMemory) ?? '');

  void _saveMemory() {
    final m = _memory;
    if (m == null) return;
    unawaited(_prefsOf()?.set(UserPreferences.emergencyAlertMemory, m.encode()));
  }

  @visibleForTesting
  EmergencyAlertMemory get debugMemory => _mem;

  // ---- what is shown -----------------------------------------------------

  void _recompute() {
    final now = _clock();
    final active = _alerts.where((a) => a.isActiveAt(now)).toList()
      ..sort(_catalog.compareBySeverity);
    // Remember only what is still active (spec section 6). Not while the
    // home's answer is missing: a failed ask must not forget a dismissal.
    if (_answered && _mem.keepOnly({for (final a in active) a.memoryKey})) {
      _saveMemory();
    }
    _alerts = active;

    EmergencyAlert? takeover;
    var waiting = 0;
    EmergencyAlert? expanded;
    final bars = <EmergencyAlert>[];
    final slidAway = <EmergencyAlert>[];
    final snoozedNow = <String>{};
    var remembered = false;
    for (final a in active) {
      final b = behaviourOf(a);
      if (b.display == AlertDisplay.off) continue;
      // Taken off the strip with Dismiss in its details: gone on this
      // device until it is updated.
      if (_mem.isHidden(a.memoryKey)) continue;
      final until = _mem.snoozedUntil(a.memoryKey);
      final snoozed = until != null && until.isAfter(now);
      // A banner's "Remind me": off the strip until then. (A full-screen
      // alert snoozed stays on the strip, and takes over again then.)
      if (b.display == AlertDisplay.banner && snoozed) continue;
      if (snoozed) snoozedNow.add(a.memoryKey);
      // Slid off the strip by itself: still current, not shown again
      // unless it is updated (a new key) or grows more severe (as new).
      final mark = _mem.slidAway(a.memoryKey);
      if (mark != null) {
        if (!_catalog.isMoreSevere(a, mark)) {
          slidAway.add(a);
          continue;
        }
        _mem.unslide(a.memoryKey);
        _mem.undismiss(a.memoryKey);
        remembered = true;
      }
      final done = _mem.isDismissed(a.memoryKey) || snoozed;
      if (b.display == AlertDisplay.fullScreen && !done) {
        if (takeover == null) {
          takeover = a;
        } else {
          waiting++;
        }
        continue;
      }
      if (b.display == AlertDisplay.banner && !done && expanded == null) {
        expanded = a;
        continue;
      }
      bars.add(a);
    }
    // Slide away: each alert's time runs from when it came onto the strip,
    // and starts only while the strip is what is drawn (not behind a full
    // screen), never while a snooze runs (a snoozed full-screen alert takes
    // over again then). Past its time it leaves the strip.
    DateTime? nextSlide;
    bool slides(EmergencyAlert a) {
      if (snoozedNow.contains(a.memoryKey)) return false;
      final after = slideAwayAfter(a);
      if (after == null) return false;
      var since = _mem.onStripSince(a.memoryKey);
      if (since == null) {
        if (takeover != null) return false;
        _mem.markOnStrip(a.memoryKey, now);
        remembered = true;
        since = now;
      }
      final due = since.add(after);
      if (now.isBefore(due)) {
        if (nextSlide == null || due.isBefore(nextSlide!)) nextSlide = due;
        return false;
      }
      _mem.slide(a.memoryKey, _catalog.severityMarkOf(a));
      remembered = true;
      slidAway.add(a);
      mtvProbe('MTV-ALERT slid away ${a.typeId} ${a.eventCode} '
          'after ${after.inMinutes} min');
      return true;
    }

    if (expanded != null && slides(expanded)) expanded = null;
    bars.removeWhere(slides);
    if (remembered) _saveMemory();
    final sample = _sample;
    if (sample != null) {
      if (behaviourOfSample(sample) == AlertDisplay.fullScreen) {
        takeover = sample;
      } else {
        expanded = sample;
      }
    }
    _presentation = AlertPresentation(
      takeover: takeover,
      takeoversWaiting: waiting,
      expandedBanner: expanded,
      bars: bars,
      slidAway: slidAway,
    );
    _applyEffects(now);
    _scheduleExpiry(active, nextSlide);
    notifyListeners();
  }

  /// The next recompute: the soonest expiry, snooze end or slide away.
  void _scheduleExpiry(List<EmergencyAlert> active, DateTime? nextSlide) {
    _expiry?.cancel();
    if (active.isEmpty) return;
    final now = _clock();
    var soonest = active.first.expires;
    for (final a in active) {
      if (a.expires.isBefore(soonest)) soonest = a.expires;
    }
    final snoozeEnd = _mem.nextSnoozeEnd(now);
    if (snoozeEnd != null && snoozeEnd.isBefore(soonest)) soonest = snoozeEnd;
    if (nextSlide != null && nextSlide.isBefore(soonest)) soonest = nextSlide;
    var wait = soonest.difference(now) + const Duration(milliseconds: 500);
    if (wait.isNegative) wait = Duration.zero;
    _expiry = Timer(wait, _recompute);
  }

  /// The alerts drawn as their whole selves right now: the full-screen one,
  /// or, with none, the banner showing its whole text.
  Iterable<EmergencyAlert> get _onScreen sync* {
    final t = _presentation.takeover;
    if (t != null) {
      yield t;
      return;
    }
    final b = _presentation.expandedBanner;
    if (b != null) yield b;
  }

  void _applyEffects(DateTime now) {
    final showing = {for (final a in _onScreen) a.memoryKey: a};
    // Gone from the screen: its sound stops, its hold on the pause goes.
    for (final key in _presented.toList()) {
      if (showing.containsKey(key)) continue;
      _presented.remove(key);
      if (_soundingKey == key) {
        _soundingKey = null;
        unawaited(_sound.stop());
      }
      _pauseHolders.remove(key);
    }
    // New on the screen: its sound (if the gate allows) and its pause.
    for (final e in showing.entries) {
      if (!_presented.add(e.key)) continue;
      final a = e.value;
      if (a.sample) continue; // Never a sound or a pause for a sample.
      final b = behaviourOf(a);
      final decision = decideAlertSound(
        a,
        typeSoundOn: b.sound,
        tone: _catalog.toneOf(a),
        now: now,
        alreadySounded: _mem.wasSounded(a.memoryKey),
        demo: _demo(),
      );
      mtvProbe('MTV-ALERT show ${a.typeId} ${a.eventCode} '
          '${b.display.name} $decision');
      final tone = decision.tone;
      if (tone != null && !_inFront) {
        // AWAY (another app, the Home Screen, the Apple TV asleep): no sound
        // behind the viewer's back. Not marked sounded and not counted as
        // presented (nor holding a pause, which only something presented
        // can let go of), so coming back (the resume refresh) presents it
        // again and it sounds then, if its gate still allows.
        _presented.remove(e.key);
        mtvProbe('MTV-ALERT sound held: the app is not on screen');
        continue;
      } else if (tone != null) {
        _mem.markSounded(a.memoryKey);
        _saveMemory();
        _soundingKey = a.memoryKey;
        unawaited(_playTone(a.memoryKey, tone));
      }
      if (b.playback == AlertPlayback.pause) _pauseHolders.add(a.memoryKey);
    }
    unawaited(_applyPause());
  }

  /// Plays the tone the gate allowed. `caAttention` is Canada's OFFICIAL
  /// signal, and only the recording the catalog pins. The gate has already
  /// held it to a verified, real (not a test, an exercise or the radio),
  /// active, not yet sounded, sound-on, non-demo, non-sample CANADIAN alert:
  /// CLF 2.0, 8.4.5 allows the signal only for NPAS alerts, testing and
  /// public education, and this app uses it for live alerts alone. Pelmorex
  /// grants no licence to bundle the file, so it is not in the app: the home
  /// fetched it from Pelmorex, this device kept the bytes, and their SHA-256
  /// is checked against the catalog's pin again here, just before they play.
  /// Missing or not matching: the chime (CLF 2.0, 8.4.2 allows "an
  /// alternative alert signal or tone"), never the US signal.
  Future<void> _playTone(String key, AlertTone tone) async {
    if (tone != AlertTone.caAttention) {
      await _sound.play(tone);
      return;
    }
    // A sync still fetching the recording (a first launch) is given a few
    // seconds before the chime stands in.
    final syncing = _soundSync;
    if (syncing != null) {
      try {
        await syncing.timeout(const Duration(seconds: 4));
      } catch (_) {}
    }
    final recording = await _assets.verified(_catalog, tone.name);
    // Dismissed, gone or replaced while the bytes were read, or the app left
    // the screen meanwhile: nothing plays.
    if (_soundingKey != key || _demo() || !_inFront) return;
    mtvProbe('MTV-ALERT caAttention '
        '${recording == null ? 'chime (no verified recording)' : 'official'}');
    await _sound.play(tone, recording: recording);
  }

  Future<void> _applyPause() async {
    if (_pauseHolders.isNotEmpty) {
      if (!_wePaused && _playback.isPlaying) {
        _wePaused = true;
        try {
          await _playback.pause();
        } catch (_) {}
      }
      return;
    }
    if (_wePaused) {
      _wePaused = false;
      // Never resumed while the app is away: an alert that ends behind the
      // Home Screen or a sleeping Apple TV leaves the programme paused, and
      // the viewer plays it again (the A12's weather radio,
      // 2026-12-01).
      if (!_inFront) {
        mtvProbe('MTV-ALERT resume skipped: the app is not on screen');
        return;
      }
      // Only what the alert paused is resumed, and only if it is still paused.
      if (!_playback.isPlaying) {
        try {
          await _playback.resume();
        } catch (_) {}
      }
    }
  }

  // ---- what the person does ----------------------------------------------

  /// The full-screen alert is dismissed (Dismiss, or Back): it goes on the
  /// strip along the bottom until it expires, its sound stops, and what it paused
  /// plays again.
  void dismiss(EmergencyAlert a) {
    if (a.sample) {
      _sample = null;
      _recompute();
      return;
    }
    if (_mem.dismiss(a.memoryKey)) _saveMemory();
    _recompute();
  }

  /// The new banner has been held on the strip long enough to read: it
  /// takes its turn with the others, and its sound stops.
  void bannerRead(EmergencyAlert a) => dismiss(a);

  /// Dismiss in the details opened from the strip: the alert leaves the
  /// strip on this device until it is updated (a new revision is a new
  /// alert). It never sounds again.
  void hide(EmergencyAlert a) {
    if (a.sample) {
      dismiss(a);
      return;
    }
    _mem.hide(a.memoryKey);
    _mem.dismiss(a.memoryKey);
    _mem.markSounded(a.memoryKey);
    _saveMemory();
    _recompute();
  }

  /// Snooze ("Remind me"): a full-screen alert stays on the strip for the
  /// catalog's snooze minutes, then takes over again; a banner leaves the
  /// strip for those minutes, then comes back to it. A snoozed alert never
  /// sounds again (it counts as sounded), and what it paused plays
  /// meanwhile.
  void snooze(EmergencyAlert a) {
    if (a.sample) {
      dismiss(a);
      return;
    }
    final now = _clock();
    _mem.snooze(a.memoryKey,
        now.add(Duration(minutes: _catalog.snoozeMinutes)));
    // Its slide-away time starts again when it is back on the strip.
    _mem.clearOnStrip(a.memoryKey);
    _mem.markSounded(a.memoryKey);
    _saveMemory();
    _recompute();
  }

  /// "Watch local station": what was paused is not resumed (the person is
  /// going somewhere else), then the alert is dismissed.
  void leavingForLocalStation(EmergencyAlert a) {
    _wePaused = false;
    dismiss(a);
  }

  // ---- samples (Settings) ------------------------------------------------

  AlertDisplay? _sampleDisplay;

  AlertDisplay behaviourOfSample(EmergencyAlert sample) =>
      _sampleDisplay ?? AlertDisplay.banner;

  /// Shows a made-up alert labelled SAMPLE, as a banner or full screen. It
  /// never sounds and never pauses anything.
  void showSample(AlertDisplay display) {
    if (display == AlertDisplay.off) return;
    _sampleDisplay = display;
    _sample = sampleAlert(display, now: _clock(), area: _sampleArea());
    _recompute();
  }

  void clearSample() {
    if (_sample == null) return;
    _sample = null;
    _recompute();
  }

  String _sampleArea() {
    final p = place;
    if (p.isChosen && p.name.isNotEmpty) return p.name;
    if (_answer.placeName.isNotEmpty) return _answer.placeName;
    final home = _answer.sitePlace?.name ?? _answer.siteCountyName;
    return home.isNotEmpty ? home : 'Your area';
  }

  /// The made-up alert Settings shows.
  static EmergencyAlert sampleAlert(
    AlertDisplay display, {
    required DateTime now,
    String area = 'Your area',
  }) {
    final full = display == AlertDisplay.fullScreen;
    return EmergencyAlert(
      id: 'sample-${display.name}',
      revision: '1',
      source: 'sample',
      verified: false,
      easCoded: false,
      test: false,
      exercise: false,
      eventCode: full ? 'TOR' : 'WSW',
      typeId: full ? 'tornado' : 'winter',
      kind: full ? 'tornado' : 'winter',
      levelKey: full ? 'extreme' : 'warning',
      issuer: 'Moon TV sample',
      expires: now.toUtc().add(const Duration(hours: 1)),
      sent: now.toUtc(),
      sample: true,
      text: AlertText(
        language: 'en-US',
        event: full ? 'Tornado Warning' : 'Winter Storm Warning',
        headline: full
            ? 'This is what a tornado warning would look like.'
            : 'This is what a winter storm warning would look like.',
        description: full
            ? 'A real warning would say here where the storm is, where it '
                'is heading and how fast, and which towns are in its path.'
            : 'A real warning would say here how much snow is expected, '
                'when it starts and when it ends.',
        instruction: full
            ? 'A real warning would say here what to do, such as move to a '
                'room on the lowest floor, away from windows.'
            : 'A real warning would say here what to do, such as travel '
                'only if you must.',
        areaDesc: area,
      ),
    );
  }

  /// Settings' "Hear the sound": the chime, never the signal. Silent in the
  /// demo.
  Future<void> playChime() async {
    if (_demo()) return;
    await _sound.play(AlertTone.chime);
  }

  // ---- places (Settings) -------------------------------------------------

  Future<List<({String code, String name})>> states() async {
    final json = await _source.places();
    final out = <({String code, String name})>[];
    final raw = json['states'];
    if (raw is List) {
      for (final s in raw.whereType<Map>()) {
        final code = s['code']?.toString().trim() ?? '';
        final name = s['name']?.toString().trim() ?? '';
        if (code.isNotEmpty && name.isNotEmpty) out.add((code: code, name: name));
      }
    }
    return out;
  }

  Future<List<({String county, String name, String state, double share})>>
      counties({String? state, String? zip}) async {
    final json = await _source.places(state: state, zip: zip);
    final out = <({String county, String name, String state, double share})>[];
    final raw = json['counties'];
    if (raw is List) {
      for (final c in raw.whereType<Map>()) {
        final county = AlertPlace.normaliseCounty(c['county']?.toString());
        final name = c['name']?.toString().trim() ?? '';
        if (county == null || name.isEmpty) continue;
        final share = c['share'];
        out.add((
          county: county,
          name: name,
          state: c['state']?.toString().trim() ?? state ?? '',
          share: share is num ? share.toDouble() : 1.0,
        ));
      }
    }
    if (zip != null) out.sort((a, b) => b.share.compareTo(a.share));
    return out;
  }

  @visibleForTesting
  void debugReset() {
    _alerts = const <EmergencyAlert>[];
    _sample = null;
    _presented.clear();
    _pauseHolders.clear();
    _wePaused = false;
    _soundingKey = null;
    _memory = null;
    _presentation = AlertPresentation.empty;
  }
}
