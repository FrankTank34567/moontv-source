import 'dart:async';
import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:server_core/server_core.dart';

import '../../preference/preference_constants.dart' as prefs;
import '../../preference/user_preferences.dart';
import '../../util/platform_detection.dart';
import '../offline/offline_stub_apis.dart';
import 'connectivity_service.dart';

/// Settings that follow the person, kept in Jellyfin's own per-user
/// DisplayPreferences because the Moonbase plugin drops them.
///
/// WHY HERE. Moonbase stores only the keys its own schema knows. Measured
/// 2026-10-11 on the remote site (every user's stored profile, and the names in
/// Moonfin.Server.dll 2.3.0.0): 13 of the fork's synced keys were never stored,
/// so they were per device whatever `synced_fields.dart` said. Eleven of them
/// are choices a person makes and move here; `oledProtection` and
/// `liveTvOverlayStyle` belong to the box and stay on it. Jellyfin's
/// DisplayPreferences round-trips any string (probed the same day with a
/// throwaway client id), needs no plugin change and no server restart.
///
/// WHERE. Document [documentId], client [client] (ours alone; the Grid/List
/// document uses `moonfin`, which upstream Moonfin shares), one CustomPrefs key
/// per setting and scope: `tv.liveTvSoundCues`, `all.navbarOrder`. The value
/// is `{"v": <value>, "t": <epoch ms of the change>}`. The document belongs to
/// the user the access token is for, so each household profile has its own.
///
/// THE RULE ([decidePersonSetting]): newest change wins, by when it was made on
/// its device; the server wins a tie. On the first launch after the update a
/// device offers its value only when the server has none and the value is not
/// the default, so it never overwrites what another device chose. A change
/// made offline keeps its stamp and goes up on the next round.
///
/// .spec/SETTINGS-SYNC-2026-10-11.md has the classification and the reasons.
enum PersonScope {
  /// Kept apart per device class (`tv`, `mobile`, `desktop`), as Moonbase keeps
  /// every neighbouring setting: the television's value is not the phone's.
  deviceClass,

  /// One value for every device of the profile (`all`).
  everyDevice,
}

/// One setting that follows the person.
class PersonSettingField {
  const PersonSettingField(
    this.serverKey,
    this.pref,
    this.scope, {
    this.enumValues,
    this.normalizeInt,
  });

  /// The name after the scope in the CustomPrefs key. Kept equal to the old
  /// Moonbase key, so the two stores can be read side by side.
  final String serverKey;
  final Preference<dynamic> pref;
  final PersonScope scope;

  /// For an enum preference: the values a wire name may decode to.
  final List<Enum>? enumValues;

  /// For an int: maps an incoming value onto one this app can honour.
  final int Function(int)? normalizeInt;

  /// The local value as it goes on the wire (an enum by its name).
  Object? encode(Object? local) => local is Enum ? local.name : local;

  /// The wire value as a local one, or null when this build cannot read it
  /// (an enum name from a newer build, a wrong type).
  Object? decode(Object? wire) {
    final values = enumValues;
    if (values != null) {
      if (wire is! String) return null;
      for (final v in values) {
        if (v.name == wire) return v;
      }
      return null;
    }
    final def = pref.defaultValue;
    if (def is bool) return wire is bool ? wire : null;
    if (def is int) {
      if (wire is int) return normalizeInt?.call(wire) ?? wire;
      return null;
    }
    if (def is String) return wire is String ? wire : null;
    return null;
  }
}

/// Every setting carried through DisplayPreferences. Pinned by
/// test/data/services/person_settings_sync_test.dart.
final List<PersonSettingField> personSettingFields = <PersonSettingField>[
  PersonSettingField('showLiveTvRecordingsButton', UserPreferences.showLiveTvRecordingsButton, PersonScope.deviceClass),
  PersonSettingField('showLiveTvGuideButton', UserPreferences.showLiveTvGuideButton, PersonScope.deviceClass),
  // "A viewer who arranges the nav on a phone means the TV too"
  // (UserPreferences.navbarOrder). Ids a device does not draw are skipped.
  PersonSettingField('navbarOrder', UserPreferences.navbarOrder, PersonScope.everyDevice),
  PersonSettingField('calmAdvertReplacement', UserPreferences.calmAdvertReplacement, PersonScope.deviceClass, enumValues: prefs.CalmAdvertReplacement.values),
  PersonSettingField('calmOverLiveTv', UserPreferences.calmOverLiveTv, PersonScope.deviceClass),
  PersonSettingField('calmLiveStartBehind', UserPreferences.calmLiveStartBehind, PersonScope.deviceClass),
  PersonSettingField('liveTvGuideVideoMode', UserPreferences.liveTvGuideVideoMode, PersonScope.deviceClass, enumValues: prefs.LiveTvGuideVideoMode.values),
  // "Never" (0) was removed on 2026-09-27 (OLED burn-in): a 0 from anywhere
  // lands as the longest remaining choice, not as "never".
  PersonSettingField('liveTvOverlayAutoHideSeconds', UserPreferences.liveTvOverlayAutoHideSeconds, PersonScope.deviceClass, normalizeInt: prefs.normalizeOverlayAutoHideSeconds),
  PersonSettingField('liveTvLeftRightFlipsChannels', UserPreferences.liveTvLeftRightFlipsChannels, PersonScope.deviceClass),
  PersonSettingField('liveTvShowRecordControl', UserPreferences.liveTvShowRecordControl, PersonScope.deviceClass),
  PersonSettingField('liveTvSoundCues', UserPreferences.soundCues, PersonScope.deviceClass),
  // The playback drawer's control order (the owner, 2026-10-17): once per person,
  // the same arrangement on every device of the profile.
  PersonSettingField('playbackControlOrder', UserPreferences.playbackControlOrder, PersonScope.everyDevice),
  // Discover's rows switched on once for an adult (2026-10-24): the once is
  // the person's, so a row switched off stays off on every device.
  PersonSettingField('discoverRowsDefaulted', UserPreferences.discoverRowsDefaulted, PersonScope.everyDevice),
  // The recommended Home applied once (2026-10-24): the once is the
  // person's, so a row they move or switch off afterwards stays that way.
  PersonSettingField('recommendedHomeApplied', UserPreferences.recommendedHomeApplied, PersonScope.everyDevice),
  // The 2026-11-22 Home trim, once per person (recommended_home.dart).
  PersonSettingField('homeTrim1122Applied', UserPreferences.homeTrim1122Applied, PersonScope.everyDevice),
  // "New for you" in place of the two rows (2026-11-23), once per person.
  PersonSettingField('homeNewForYou1123Applied', UserPreferences.homeNewForYou1123Applied, PersonScope.everyDevice),
  // The dense TV Home applied once (2026-10-24): the television's layout,
  // so kept for the person's televisions.
  PersonSettingField('denseTvHomeApplied2', UserPreferences.denseTvHomeApplied, PersonScope.deviceClass),
  // Emergency alerts (the owner, 2026-11-17): the master switch and the choices
  // per alert type id (only what the person changed), kept apart per device
  // class (a phone that keeps playing is not a television that pauses). The
  // PLACE is not here: it belongs to the box
  // (UserPreferences.emergencyAlertPlace); nor is the home's catalog, which
  // each device keeps for itself (UserPreferences.emergencyAlertCatalog).
  PersonSettingField('emergencyAlertsEnabled', UserPreferences.emergencyAlertsEnabled, PersonScope.deviceClass),
  PersonSettingField('emergencyAlertChoices', UserPreferences.emergencyAlertChoices, PersonScope.deviceClass),
  // The subtitle languages the menus list (subtitle_language_filter.dart):
  // the languages a person reads, so one set on every device of the
  // profile. Here rather than in synced_fields.dart beside the default and
  // fallback subtitle languages, because Moonbase drops a key its schema
  // does not know.
  PersonSettingField('subtitleLanguages', UserPreferences.subtitleLanguages, PersonScope.everyDevice),
];

/// What the server holds for one key.
@immutable
class PersonSettingEntry {
  const PersonSettingEntry.readable(this.wire, int this.stamp) : readable = true;
  const PersonSettingEntry.unreadable(this.stamp)
      : readable = false,
        wire = null;

  /// The value in wire form, normalised the way this build reads it.
  final Object? wire;

  /// When the change was made, or null when even that cannot be read.
  final int? stamp;

  /// False for an entry this build cannot use: it is never adopted, and only a
  /// newer change made here replaces it.
  final bool readable;

  /// Parses the CustomPrefs string for [field]; null when there is none.
  static PersonSettingEntry? parse(String? raw, PersonSettingField field) {
    if (raw == null) return null;
    Object? json;
    try {
      json = jsonDecode(raw);
    } catch (_) {
      return const PersonSettingEntry.unreadable(null);
    }
    if (json is! Map) return const PersonSettingEntry.unreadable(null);
    final t = json['t'];
    final stamp = t is int ? t : null;
    if (stamp == null || !json.containsKey('v')) {
      return PersonSettingEntry.unreadable(stamp);
    }
    final decoded = field.decode(json['v']);
    if (decoded == null) return PersonSettingEntry.unreadable(stamp);
    return PersonSettingEntry.readable(field.encode(decoded), stamp);
  }

  static String encode(Object? wire, int stamp) =>
      jsonEncode(<String, Object?>{'v': wire, 't': stamp});
}

enum PersonSyncAction { none, adopt, push }

@immutable
class PersonSyncDecision {
  const PersonSyncDecision(this.action, [this.wire, this.stamp]);
  static const none = PersonSyncDecision(PersonSyncAction.none);

  final PersonSyncAction action;

  /// For [PersonSyncAction.adopt] the server's value, for
  /// [PersonSyncAction.push] this device's, both in wire form.
  final Object? wire;

  /// The stamp that goes with [wire], kept locally and (for a push) sent.
  final int? stamp;

  @override
  String toString() => 'PersonSyncDecision($action, $wire, $stamp)';
}

/// The conflict rule for one key, as a pure function (spec section 4).
///
/// [localStamp] is when this device last changed the value, or adopted it from
/// the server; null when it has done neither since the update.
PersonSyncDecision decidePersonSetting({
  required Object? localWire,
  required int? localStamp,
  required Object? defaultWire,
  required PersonSettingEntry? server,
  required int now,
}) {
  if (server == null) {
    // A change made here that never reached the server (offline, refused).
    if (localStamp != null) {
      return PersonSyncDecision(PersonSyncAction.push, localWire, localStamp);
    }
    // Migration: offer the device's value only when it is a real choice.
    // Absent and default mean the same, so an untouched device never offers
    // anything and can never beat a device where someone chose.
    if (localWire != defaultWire) {
      return PersonSyncDecision(PersonSyncAction.push, localWire, now);
    }
    return PersonSyncDecision.none;
  }
  if (!server.readable) {
    // Only a change made here, and newer than it, replaces what another
    // build wrote; nothing is adopted from it.
    final theirs = server.stamp;
    if (localStamp != null && (theirs == null || localStamp > theirs)) {
      return PersonSyncDecision(PersonSyncAction.push, localWire, localStamp);
    }
    return PersonSyncDecision.none;
  }
  final theirs = server.stamp!;
  if (localStamp != null && localStamp > theirs) {
    return PersonSyncDecision(PersonSyncAction.push, localWire, localStamp);
  }
  // The server's change is newer, the same moment (server wins a tie), or
  // this device never changed it: take it.
  if (server.wire != localWire || localStamp != theirs) {
    return PersonSyncDecision(PersonSyncAction.adopt, server.wire, theirs);
  }
  return PersonSyncDecision.none;
}

/// Reads and writes [personSettingFields] through DisplayPreferences.
class PersonSettingsSync {
  PersonSettingsSync({
    UserPreferences? prefs,
    DisplayPreferencesApi? Function()? api,
    String? Function()? clientUserId,
    String Function()? deviceClass,
    bool Function()? enabled,
    bool Function()? reachable,
    Listenable? reachabilityChanges,
    int Function()? clock,
    Duration debounce = const Duration(seconds: 1),
  })  : _prefsOverride = prefs,
        _apiOverride = api,
        _clientUserIdOverride = clientUserId,
        _deviceClassOverride = deviceClass,
        _enabledOverride = enabled,
        _reachableOverride = reachable,
        _reachabilityOverride = reachabilityChanges,
        _clock = clock ?? (() => DateTime.now().millisecondsSinceEpoch),
        _debounce = debounce;

  static PersonSettingsSync instance = PersonSettingsSync();

  static const String documentId = 'moontv-settings';
  static const String client = 'moontv';

  /// Rounds per sync: one, plus one to check a write stood.
  static const int maxRounds = 2;

  final UserPreferences? _prefsOverride;
  final DisplayPreferencesApi? Function()? _apiOverride;
  final String? Function()? _clientUserIdOverride;
  final String Function()? _deviceClassOverride;
  final bool Function()? _enabledOverride;
  final bool Function()? _reachableOverride;

  /// Told when the server may have become reachable; the app's
  /// [ConnectivityService] unless a test gives one.
  final Listenable? _reachabilityOverride;
  final int Function() _clock;
  final Duration _debounce;

  UserPreferences get _prefs =>
      _prefsOverride ?? GetIt.instance<UserPreferences>();

  static MediaServerClient? get _registeredClient =>
      GetIt.instance.isRegistered<MediaServerClient>()
          ? GetIt.instance<MediaServerClient>()
          : null;

  String get _deviceClass {
    if (_deviceClassOverride != null) return _deviceClassOverride();
    if (PlatformDetection.isTV) return 'tv';
    if (PlatformDetection.useMobileUi) return 'mobile';
    return 'desktop';
  }

  /// The CustomPrefs key for [field] on this device.
  String serverKey(PersonSettingField field) =>
      '${field.scope == PersonScope.everyDevice ? 'all' : _deviceClass}.${field.serverKey}';

  // --- local edits -------------------------------------------------------

  bool _started = false;
  bool _applying = false;
  String? _snapshotScope;
  Map<String, Object?>? _snapshot;
  Timer? _debounceTimer;
  _Resume? _resume;
  Listenable? _connectivity;
  bool _wasReachable = true;

  /// Starts watching for edits, the return to the foreground and the server
  /// coming back. Safe to call more than once.
  void start() {
    if (_started) return;
    _started = true;
    _prefs.addListener(_onPrefsChanged);
    _takeSnapshot(_prefs.activeProfileScope);
    try {
      final resume = _Resume(() => unawaited(sync()));
      WidgetsBinding.instance.addObserver(resume);
      _resume = resume;
    } catch (_) {}
    final source = _reachabilityOverride ??
        (GetIt.instance.isRegistered<ConnectivityService>()
            ? GetIt.instance<ConnectivityService>()
            : null);
    if (source != null) {
      _wasReachable = _reachable;
      source.addListener(_onConnectivity);
      _connectivity = source;
    }
  }

  void _onConnectivity() {
    final now = _reachable;
    final back = now && !_wasReachable;
    _wasReachable = now;
    if (back) unawaited(sync());
  }

  void _takeSnapshot(String? scope) {
    _snapshotScope = scope;
    _snapshot = scope == null
        ? null
        : {
            for (final f in personSettingFields)
              f.serverKey: f.encode(_prefs.get(f.pref)),
          };
  }

  void _onPrefsChanged() {
    if (_applying) return;
    final scope = _prefs.activeProfileScope;
    final snapshot = _snapshot;
    // Another server or user: its values are not edits, they are that
    // profile's own. Start again from them.
    if (snapshot == null || scope != _snapshotScope) {
      _takeSnapshot(scope);
      return;
    }
    final now = _clock();
    Map<String, int>? stamps;
    for (final f in personSettingFields) {
      final v = f.encode(_prefs.get(f.pref));
      if (v == snapshot[f.serverKey]) continue;
      snapshot[f.serverKey] = v;
      (stamps ??= _readStamps())[f.serverKey] = now;
    }
    if (stamps == null) return;
    unawaited(_writeStamps(stamps));
    _debounceTimer?.cancel();
    _debounceTimer = Timer(_debounce, () => unawaited(sync()));
  }

  Map<String, int> _readStamps() {
    try {
      final raw = _prefs.get(UserPreferences.personSettingsStamps);
      if (raw.isEmpty) return <String, int>{};
      final json = jsonDecode(raw);
      if (json is! Map) return <String, int>{};
      return {
        for (final e in json.entries)
          if (e.value is int) e.key.toString(): e.value as int,
      };
    } catch (_) {
      return <String, int>{};
    }
  }

  Future<void> _writeStamps(Map<String, int> stamps) =>
      _prefs.set(UserPreferences.personSettingsStamps, jsonEncode(stamps));

  /// This device's stamp for [field], for tests and the spec's table.
  @visibleForTesting
  int? stampOf(PersonSettingField field) => _readStamps()[field.serverKey];

  // --- the round ---------------------------------------------------------

  Future<void>? _running;
  bool _again = false;

  /// Brings this profile's settings and the server's into line. Never
  /// throws: anything that fails leaves the local values standing.
  ///
  /// [client] is the one sign-in is using; otherwise the registered one.
  Future<void> sync({MediaServerClient? client}) {
    start();
    if (_running != null) {
      _again = true;
      return _running!;
    }
    return _running = _syncLoop(client).whenComplete(() => _running = null);
  }

  Future<void> _syncLoop(MediaServerClient? client) async {
    do {
      _again = false;
      for (var round = 0; round < maxRounds; round++) {
        final wrote = await _round(client);
        if (!wrote) break;
      }
    } while (_again);
  }

  DisplayPreferencesApi? _apiFor(MediaServerClient? client) {
    try {
      if (_apiOverride != null) return _apiOverride();
      return (client ?? _registeredClient)?.displayPreferencesApi;
    } catch (_) {
      return null;
    }
  }

  String? _clientUserIdFor(MediaServerClient? client) {
    if (_clientUserIdOverride != null) return _clientUserIdOverride();
    try {
      return (client ?? _registeredClient)?.userId;
    } catch (_) {
      return null;
    }
  }

  bool get _enabled {
    if (_enabledOverride != null) return _enabledOverride();
    return _prefs.get(UserPreferences.pluginSyncEnabled);
  }

  bool get _reachable {
    if (_reachableOverride != null) return _reachableOverride();
    if (!GetIt.instance.isRegistered<ConnectivityService>()) return true;
    return GetIt.instance<ConnectivityService>().canReachServer;
  }

  static String _normId(String id) => id.toLowerCase().replaceAll('-', '');

  /// One round. Answers whether it wrote to the server.
  Future<bool> _round(MediaServerClient? client) async {
    try {
      if (!_enabled) return false;
      final api = _apiFor(client);
      // The offline client answers an empty document and drops saves. Read as
      // "the server has nothing", a migration stamp taken now would later beat
      // a choice another device made before it.
      if (api == null || api is OfflineDisplayPreferencesApi) return false;
      if (!_reachable) return false;
      final scope = _prefs.activeProfileScope;
      final localUser = _prefs.activeProfileUserId;
      final remoteUser = _clientUserIdFor(client);
      // The values here belong to one profile and the token to another (a
      // switch half done): applying or sending either way would cross them.
      if (scope == null || localUser == null || remoteUser == null) {
        return false;
      }
      if (_normId(localUser) != _normId(remoteUser)) return false;

      final doc = await api.getDisplayPreferences(documentId, client: PersonSettingsSync.client);
      if (_prefs.activeProfileScope != scope) return false;

      final now = _clock();
      final stamps = _readStamps();
      final adopts = <(PersonSettingField, PersonSyncDecision)>[];
      final pushes = <String, String>{};
      var stampsChanged = false;
      for (final f in personSettingFields) {
        final d = decidePersonSetting(
          localWire: f.encode(_prefs.get(f.pref)),
          localStamp: stamps[f.serverKey],
          defaultWire: f.encode(f.pref.defaultValue),
          server: PersonSettingEntry.parse(doc.customPrefs[serverKey(f)], f),
          now: now,
        );
        switch (d.action) {
          case PersonSyncAction.none:
            break;
          case PersonSyncAction.adopt:
            adopts.add((f, d));
            stamps[f.serverKey] = d.stamp!;
            stampsChanged = true;
          case PersonSyncAction.push:
            // A migration's stamp is not recorded here. The check round
            // reads it back and takes it like any server value; one that
            // failed to land is offered again as a migration, so it still
            // gives way to whatever another device has written meanwhile.
            pushes[serverKey(f)] = PersonSettingEntry.encode(d.wire, d.stamp!);
        }
      }

      if (adopts.isNotEmpty || stampsChanged) {
        // The guard spans the whole batch: its one notification lands in its
        // own finally, after the action returns.
        _applying = true;
        try {
          await _prefs.batchNotifications(() async {
            for (final (f, d) in adopts) {
              await _prefs.set(f.pref, f.decode(d.wire));
            }
            await _writeStamps(stamps);
          });
        } finally {
          _applying = false;
        }
        _takeSnapshot(scope);
      }

      if (pushes.isEmpty) return false;
      await api.saveDisplayPreferences(
        documentId,
        DisplayPreferences(
          id: doc.id.isEmpty ? documentId : doc.id,
          sortBy: doc.sortBy,
          sortOrder: doc.sortOrder,
          viewType: doc.viewType,
          // The whole set goes back: a save replaces every key, so the other
          // scopes' and Jellyfin's own keys are carried through.
          customPrefs: {...doc.customPrefs, ...pushes},
        ),
        client: PersonSettingsSync.client,
      );
      return true;
    } catch (_) {
      // Unread or unwritten: local values stand, stamps keep what is pending.
      return false;
    }
  }

  @visibleForTesting
  void debugReset() {
    _debounceTimer?.cancel();
    if (_started) {
      try {
        _prefs.removeListener(_onPrefsChanged);
      } catch (_) {}
      final resume = _resume;
      if (resume != null) {
        try {
          WidgetsBinding.instance.removeObserver(resume);
        } catch (_) {}
      }
      _connectivity?.removeListener(_onConnectivity);
    }
    _started = false;
    _snapshot = null;
    _snapshotScope = null;
    _resume = null;
    _connectivity = null;
  }
}

/// A round when the app comes back to the foreground, at most every 30 s.
class _Resume with WidgetsBindingObserver {
  _Resume(this._onResume);
  final void Function() _onResume;
  static const _throttle = Duration(seconds: 30);
  DateTime? _last;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    final now = DateTime.now();
    final last = _last;
    if (last != null && now.difference(last) < _throttle) return;
    _last = now;
    _onResume();
  }
}
