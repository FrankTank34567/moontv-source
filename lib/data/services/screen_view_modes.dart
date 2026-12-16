import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:server_core/server_core.dart';

import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../../util/platform_detection.dart';
import '../offline/offline_stub_apis.dart';

/// Grid or List, per screen (Shows, Movies, Recordings), and the List view's
/// sort, filter and grouping, remembered on the server ONCE PER PERSON: the
/// same on the television, the phone and the iPad.
///
/// the owner, 2026-10-05: "a per-screen Grid/List switch, remembered on the server
/// per profile". Until 2026-10-17 each device class (`tv`, `mobile`,
/// `desktop`) kept its own; the owner's answer that day: "once per person".
///
/// WHERE ON THE SERVER, AND WHY NOT THE MOONFIN SETTINGS. Moonbase keeps only
/// the keys its own schema knows (measured 2026-10-10 on the remote site), so a new
/// synced key would be silently dropped. Jellyfin's own DisplayPreferences is
/// the server's per-user store for exactly this, needs no plugin change and
/// obeys no "Sync settings" switch. Document [documentId], client [client]; the
/// household profile is the Jellyfin user the token belongs to, so every
/// profile has its own.
///
/// THE KEYS. `all.<screen>` and `all.<screen>.arrange` hold the person's
/// choice as `{"v": <value>, "t": <epoch ms of the change>, "seen": {<class>:
/// <that class's old key>}}`. The old per-class keys (`tv.recordings` = `list`)
/// are never deleted: they are the record of what each kind of device chose
/// before, and a device still on an older build reads and writes only its own.
/// A device on this build writes its own class's key too, so an older build of
/// the same kind stays in step.
///
/// THE RULE ([decideScreenView]): newest change wins, by when it was made on
/// its device; the server wins a tie.
///   * Migration, when there is no `all.` key yet: the old per-class values.
///     When they agree, that is the person's. When they differ there is no
///     record of which was changed last (the old keys carry no time), so the
///     television's is taken, then the phone's or iPad's, then the desktop's:
///     the television is the house's main screen. The others stay on the server
///     under their old keys, so no choice is lost.
///   * After migration, a change an OLDER build makes on another device shows
///     as its class key no longer matching what `seen` recorded: that change
///     came after the person's value was written, so it wins.
///
/// The device keeps a copy ([UserPreferences.viewMode], per server and user)
/// so a screen opens in the right shape before the server answers; a failed
/// read or write changes nothing on screen and is not an error a viewer meets.
///
/// THE PERSON'S SETTINGS ([PersonSetting], since 2026-10-17: Home
/// background). A choice that is once per person rides in the same document
/// under `all.<name>` = `{"v": <the choice's name>, "t": ..., "seen": {}}`, by
/// the same rule. These have no old per-class keys, so there is nothing to
/// migrate and nothing to keep in step: a device whose value is still the
/// default writes nothing, so an untouched household stores no key at all.
class ScreenViewModes extends ChangeNotifier {
  ScreenViewModes({
    UserPreferences? prefs,
    DisplayPreferencesApi? Function()? api,
    String? Function()? userKey,
    String Function()? deviceClass,
    int Function()? clock,
  }) : _prefsOverride = prefs,
       _apiOverride = api,
       _userKeyOverride = userKey,
       _deviceClassOverride = deviceClass,
       _clock = clock ?? (() => DateTime.now().millisecondsSinceEpoch);

  static ScreenViewModes instance = ScreenViewModes();

  /// The DisplayPreferences document this lives in.
  static const String documentId = 'moontv-screen-views';
  static const String client = 'moonfin';

  /// The scope of the person's own keys.
  static const String personScope = 'all';

  /// The old per-class scopes, in the order a migration prefers them when
  /// they disagree (see the class comment).
  static const List<String> deviceClasses = <String>['tv', 'mobile', 'desktop'];

  /// How long a screen's [refresh] trusts the last read.
  static const Duration refreshAfter = Duration(seconds: 30);

  final UserPreferences? _prefsOverride;
  final DisplayPreferencesApi? Function()? _apiOverride;
  final String? Function()? _userKeyOverride;
  final String Function()? _deviceClassOverride;
  final int Function() _clock;

  /// The user (server + user id) whose server copy has been read, and when.
  String? _loadedFor;
  int? _loadedAt;
  Future<void>? _loading;

  /// Rounds run one after another: a choice made while a read is out waits
  /// for it, so the read can never put the old value back.
  Future<void> _chain = Future<void>.value();

  UserPreferences get _prefs =>
      _prefsOverride ?? GetIt.instance<UserPreferences>();

  MediaServerClient? get _client =>
      GetIt.instance.isRegistered<MediaServerClient>()
      ? GetIt.instance<MediaServerClient>()
      : null;

  /// Null when there is no server to ask. A client that cannot hand one
  /// over (an offline stub, a half-built test double) counts as none.
  DisplayPreferencesApi? get _api {
    try {
      final api = _apiOverride != null
          ? _apiOverride()
          : _client?.displayPreferencesApi;
      // The offline client answers an empty document and drops saves: read
      // as "the server has nothing", a migration would be taken from this
      // device alone.
      if (api is OfflineDisplayPreferencesApi) return null;
      return api;
    } catch (_) {
      return null;
    }
  }

  String? get _userKey {
    if (_userKeyOverride != null) return _userKeyOverride();
    try {
      final c = _client;
      final user = c?.userId;
      if (c == null || user == null || user.isEmpty) return null;
      return '${c.baseUrl}|$user';
    } catch (_) {
      return null;
    }
  }

  String get _deviceClass {
    if (_deviceClassOverride != null) return _deviceClassOverride();
    if (PlatformDetection.isTV) return 'tv';
    if (PlatformDetection.useMobileUi) return 'mobile';
    return 'desktop';
  }

  /// The person's CustomPrefs key for [screen] (every device).
  @visibleForTesting
  static String personKey(ViewModeScreen screen) =>
      '$personScope.${screen.name}';

  /// The person's CustomPrefs key for [setting].
  @visibleForTesting
  static String personSettingKey(PersonSetting setting) =>
      '$personScope.${setting.name}';

  /// The person's CustomPrefs key for [screen]'s List view arrangement.
  @visibleForTesting
  static String personArrangementKey(ViewModeScreen screen) =>
      '${personKey(screen)}.arrange';

  /// The old per-class key for [screen] on this device class.
  @visibleForTesting
  String serverKey(ViewModeScreen screen) => '$_deviceClass.${screen.name}';

  /// The old per-class key for [screen]'s arrangement on this device class.
  @visibleForTesting
  String arrangementKey(ViewModeScreen screen) =>
      '${serverKey(screen)}.arrange';

  /// The choice for [screen]. Starts the server read the first time it is
  /// asked for this user (safe from `build`).
  LibraryViewMode modeFor(ViewModeScreen screen) {
    unawaited(ensureLoaded());
    return _prefs.get(UserPreferences.viewMode(screen));
  }

  bool isList(ViewModeScreen screen) => modeFor(screen) == LibraryViewMode.list;

  /// How [screen]'s List view is sorted, filtered and grouped, as the
  /// encoded string the screen wrote (empty: the screen's standard one).
  String arrangementFor(ViewModeScreen screen) {
    unawaited(ensureLoaded());
    return _prefs.get(UserPreferences.viewArrangement(screen));
  }

  /// The person's [setting], as the choice's name. Starts the server read
  /// the first time it is asked for this user.
  String settingOf(PersonSetting setting) {
    unawaited(ensureLoaded());
    return setting.localWire(_prefs);
  }

  /// Sets the person's [setting] to [choice] (an enum value of its kind)
  /// here at once, then on the server.
  Future<void> setSetting(PersonSetting setting, Enum choice) =>
      _setLocal(_ViewSlot.setting(setting), choice.name);

  /// Reads the server copy once per user. Concurrent callers share one read.
  Future<void> ensureLoaded() {
    final user = _userKey;
    if (user == null || user == _loadedFor) return Future.value();
    return _read(user);
  }

  /// Reads again when the last read is older than [refreshAfter]: a screen
  /// that shows the choice calls it on opening, so a choice made on the
  /// phone is on the television the next time its screen opens.
  Future<void> refresh() {
    final user = _userKey;
    if (user == null) return Future.value();
    final at = _loadedAt;
    if (user == _loadedFor &&
        at != null &&
        _clock() - at < refreshAfter.inMilliseconds) {
      return Future.value();
    }
    return _read(user);
  }

  Future<void> _read(String user) =>
      _loading ??= _enqueue(() => _round(user)).whenComplete(
        () => _loading = null,
      );

  Future<void> _enqueue(Future<void> Function() body) {
    final next = _chain.then((_) => body());
    _chain = next.catchError((Object _) {});
    return next;
  }

  /// Sets [screen] to [mode] here at once, then on the server.
  Future<void> setMode(ViewModeScreen screen, LibraryViewMode mode) =>
      _setLocal(_ViewSlot.mode(screen), mode.name);

  /// Sets [screen]'s List view arrangement here at once, then on the server.
  Future<void> setArrangement(ViewModeScreen screen, String encoded) =>
      _setLocal(_ViewSlot.arrangement(screen), encoded);

  Future<void> toggle(ViewModeScreen screen) => setMode(
    screen,
    isList(screen) ? LibraryViewMode.grid : LibraryViewMode.list,
  );

  Future<void> _setLocal(_ViewSlot slot, String wire) async {
    if (slot.localWire(_prefs) != wire) {
      await slot.setLocal(_prefs, wire);
      notifyListeners();
    }
    // The stamp says this device made the change, and when: it is what lets
    // it beat an older choice on the server, now or after being offline.
    final stamps = _readStamps()..[slot.id] = _clock();
    await _writeStamps(stamps);
    final user = _userKey;
    if (user == null) return;
    await _enqueue(() => _round(user));
  }

  // --- stamps ------------------------------------------------------------

  Map<String, int> _readStamps() {
    try {
      final raw = _prefs.get(UserPreferences.viewModeStamps);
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
      _prefs.set(UserPreferences.viewModeStamps, jsonEncode(stamps));

  /// This device's stamp for [screen]'s mode, for tests.
  @visibleForTesting
  int? modeStampOf(ViewModeScreen screen) =>
      _readStamps()[_ViewSlot.mode(screen).id];

  // --- the round ---------------------------------------------------------

  /// Reads the document, settles every slot by [decideScreenView], keeps
  /// what was adopted here and writes what must go up. Never throws.
  Future<void> _round(String user) async {
    final api = _api;
    if (api == null) return;
    try {
      final doc = await api.getDisplayPreferences(documentId, client: client);
      // Another profile signed in while the read was out: its values are not
      // this answer's.
      if (_userKey != user) return;
      final cls = _deviceClass;
      final now = _clock();
      final stamps = _readStamps();
      var stampsChanged = false;
      var changed = false;
      final writes = <String, String>{};
      for (final slot in _ViewSlot.all) {
        final classValues = <String, String>{
          if (slot.hasClassKeys)
            for (final c in deviceClasses)
              if (slot.validWire(doc.customPrefs[slot.classKey(c)]))
                c: doc.customPrefs[slot.classKey(c)]!,
        };
        final d = decideScreenView(
          server: ScreenViewEntry.parse(
            doc.customPrefs[slot.personKey],
            slot.validWire,
          ),
          classValues: classValues,
          localWire: slot.localWire(_prefs),
          localStamp: stamps[slot.id],
          defaultWire: slot.defaultWire,
          now: now,
        );
        if (d.adopt) {
          if (slot.localWire(_prefs) != d.wire) {
            await slot.setLocal(_prefs, d.wire!);
            changed = true;
          }
          if (!d.push && stamps[slot.id] != d.stamp) {
            stamps[slot.id] = d.stamp!;
            stampsChanged = true;
          }
        }
        if (d.push) {
          final seen = slot.hasClassKeys
              ? <String, String>{...classValues, cls: d.wire!}
              : <String, String>{};
          writes[slot.personKey] = ScreenViewEntry.encode(
            d.wire!,
            d.stamp!,
            seen,
          );
          if (slot.hasClassKeys) writes[slot.classKey(cls)] = d.wire!;
        }
      }
      if (stampsChanged) await _writeStamps(stamps);
      _loadedFor = user;
      _loadedAt = now;
      if (changed) notifyListeners();
      if (writes.isEmpty) return;
      await api.saveDisplayPreferences(
        documentId,
        DisplayPreferences(
          id: doc.id.isEmpty ? documentId : doc.id,
          sortBy: doc.sortBy,
          sortOrder: doc.sortOrder,
          viewType: doc.viewType,
          // A save replaces every key: the other screens', the old per-class
          // keys and Jellyfin's own are carried through.
          customPrefs: {...doc.customPrefs, ...writes},
        ),
        client: client,
      );
      // What went up is now what the server holds: record it as such, so
      // the next round does not send it again.
      for (final slot in _ViewSlot.all) {
        final raw = writes[slot.personKey];
        if (raw == null) continue;
        final entry = ScreenViewEntry.parse(raw, slot.validWire);
        if (entry?.stamp != null) stamps[slot.id] = entry!.stamp!;
      }
      await _writeStamps(stamps);
    } catch (_) {
      // Unread or unwritten: the device copy stands, the stamp keeps what is
      // pending, and the next round tries again.
    }
  }

  @visibleForTesting
  void debugReset() {
    _loadedFor = null;
    _loadedAt = null;
    _loading = null;
    _chain = Future<void>.value();
  }
}

/// A choice the person keeps once for every device, in the same document as
/// the screens' views (see [ScreenViewModes]): Home background (2026-10-17).
enum PersonSetting {
  behindHomeSource,
  behindHomeBrightness,
  behindHomeSound,
  behindHomeTakeover;

  EnumPreference<Enum> get preference => switch (this) {
        PersonSetting.behindHomeSource => UserPreferences.behindHomeSource,
        PersonSetting.behindHomeBrightness =>
          UserPreferences.behindHomeBrightness,
        PersonSetting.behindHomeSound => UserPreferences.behindHomeSound,
        PersonSetting.behindHomeTakeover => UserPreferences.behindHomeTakeover,
      };

  List<Enum> get choices => preference.values;

  String localWire(UserPreferences prefs) => prefs.get(preference).name;

  Future<void> setLocal(UserPreferences prefs, String wire) =>
      prefs.set(preference, choices.firstWhere((c) => c.name == wire));

  bool validWire(Object? wire) => choices.any((c) => c.name == wire);
}

/// One remembered thing: a screen's Grid/List, its List arrangement, or one
/// of the person's switches.
class _ViewSlot {
  _ViewSlot.mode(ViewModeScreen this.screen)
      : arrangement = false,
        flag = null;
  _ViewSlot.arrangement(ViewModeScreen this.screen)
      : arrangement = true,
        flag = null;
  _ViewSlot.setting(PersonSetting this.flag)
      : screen = null,
        arrangement = false;

  static final List<_ViewSlot> all = <_ViewSlot>[
    for (final s in ViewModeScreen.values) ...[
      _ViewSlot.mode(s),
      _ViewSlot.arrangement(s),
    ],
    for (final f in PersonSetting.values) _ViewSlot.setting(f),
  ];

  final ViewModeScreen? screen;
  final bool arrangement;
  final PersonSetting? flag;

  /// Whether the slot has the old per-class keys (`tv.recordings`): the
  /// screens' views do; a person's setting never had any.
  bool get hasClassKeys => flag == null;

  String get id {
    final f = flag;
    if (f != null) return f.name;
    return arrangement ? '${screen!.name}.arrange' : screen!.name;
  }

  String get personKey {
    final f = flag;
    if (f != null) return ScreenViewModes.personSettingKey(f);
    return arrangement
        ? ScreenViewModes.personArrangementKey(screen!)
        : ScreenViewModes.personKey(screen!);
  }

  String classKey(String cls) =>
      arrangement ? '$cls.${screen!.name}.arrange' : '$cls.${screen!.name}';

  String get defaultWire {
    final f = flag;
    if (f != null) return f.preference.defaultValue.name;
    return arrangement
        ? UserPreferences.viewArrangement(screen!).defaultValue
        : UserPreferences.viewMode(screen!).defaultValue.name;
  }

  bool validWire(Object? wire) {
    if (wire is! String) return false;
    final f = flag;
    if (f != null) return f.validWire(wire);
    if (arrangement) return true;
    return LibraryViewMode.values.any((m) => m.name == wire);
  }

  String localWire(UserPreferences prefs) {
    final f = flag;
    if (f != null) return f.localWire(prefs);
    return arrangement
        ? prefs.get(UserPreferences.viewArrangement(screen!))
        : prefs.get(UserPreferences.viewMode(screen!)).name;
  }

  Future<void> setLocal(UserPreferences prefs, String wire) {
    final f = flag;
    if (f != null) return f.setLocal(prefs, wire);
    if (arrangement) {
      return prefs.set(UserPreferences.viewArrangement(screen!), wire);
    }
    final mode = LibraryViewMode.values.firstWhere((m) => m.name == wire);
    return prefs.set(UserPreferences.viewMode(screen!), mode);
  }
}

/// What the server holds under a person's key.
@immutable
class ScreenViewEntry {
  const ScreenViewEntry({
    required this.wire,
    required this.stamp,
    this.seen = const <String, String>{},
  });

  /// The value, or null when this build cannot use it (a newer build's).
  final String? wire;

  /// When the change was made, or null when even that cannot be read.
  final int? stamp;

  /// The old per-class keys as they stood when this was written.
  final Map<String, String> seen;

  bool get readable => wire != null && stamp != null;

  static ScreenViewEntry? parse(String? raw, bool Function(Object?) valid) {
    if (raw == null) return null;
    Object? json;
    try {
      json = jsonDecode(raw);
    } catch (_) {
      return const ScreenViewEntry(wire: null, stamp: null);
    }
    if (json is! Map) return const ScreenViewEntry(wire: null, stamp: null);
    final t = json['t'];
    final v = json['v'];
    final seenRaw = json['seen'];
    return ScreenViewEntry(
      wire: valid(v) ? v as String : null,
      stamp: t is int ? t : null,
      seen: seenRaw is Map
          ? <String, String>{
              for (final e in seenRaw.entries)
                if (e.value is String) e.key.toString(): e.value as String,
            }
          : const <String, String>{},
    );
  }

  static String encode(String wire, int stamp, Map<String, String> seen) =>
      jsonEncode(<String, Object?>{'v': wire, 't': stamp, 'seen': seen});
}

/// What one round does with one slot.
@immutable
class ScreenViewDecision {
  const ScreenViewDecision({
    this.wire,
    this.stamp,
    this.adopt = false,
    this.push = false,
  });

  static const none = ScreenViewDecision();

  /// The value to hold here ([adopt]) and/or to write as the person's ([push]).
  final String? wire;
  final int? stamp;
  final bool adopt;
  final bool push;

  @override
  String toString() =>
      'ScreenViewDecision(wire: $wire, stamp: $stamp, adopt: $adopt, '
      'push: $push)';
}

/// The rule for one slot, as a pure function (see [ScreenViewModes]).
///
/// [server] is the person's entry, [classValues] the old per-class keys that
/// hold a value this build reads, [localStamp] when this device last changed
/// the value or adopted it from the server (null: neither since the update).
ScreenViewDecision decideScreenView({
  required ScreenViewEntry? server,
  required Map<String, String> classValues,
  required String localWire,
  required int? localStamp,
  required String defaultWire,
  required int now,
}) {
  if (server == null) {
    // A change made here on this build that never reached the server.
    if (localStamp != null) {
      return ScreenViewDecision(wire: localWire, stamp: localStamp, push: true);
    }
    // Migration from the per-class keys.
    final migrated = migratedPersonValue(classValues);
    if (migrated != null) {
      return ScreenViewDecision(
        wire: migrated,
        stamp: now,
        adopt: true,
        push: true,
      );
    }
    // Nothing on the server at all: this device's value goes up only when it
    // is a real choice. Absent and default mean the same.
    if (localWire != defaultWire) {
      return ScreenViewDecision(wire: localWire, stamp: now, push: true);
    }
    return ScreenViewDecision.none;
  }
  final theirs = server.stamp;
  if (!server.readable) {
    // Only a change made here, and newer than it, replaces what another build
    // wrote; nothing is adopted from it.
    if (localStamp != null && (theirs == null || localStamp > theirs)) {
      return ScreenViewDecision(wire: localWire, stamp: localStamp, push: true);
    }
    return ScreenViewDecision.none;
  }
  // An older build changed its own class key after the person's value was
  // written: that is the newest change there is.
  for (final cls in ScreenViewModes.deviceClasses) {
    final current = classValues[cls];
    if (current == null) continue;
    final then = server.seen[cls];
    if (then != null && then == current) continue;
    if (then == null && current == server.wire) continue;
    final stamp = now > theirs! ? now : theirs + 1;
    if (localStamp != null && localStamp > stamp) break;
    return ScreenViewDecision(
      wire: current,
      stamp: stamp,
      adopt: true,
      push: true,
    );
  }
  if (localStamp != null && localStamp > theirs!) {
    return ScreenViewDecision(wire: localWire, stamp: localStamp, push: true);
  }
  // The server's change is newer, the same moment (server wins a tie), or
  // this device never changed it: take it.
  if (server.wire != localWire || localStamp != theirs) {
    return ScreenViewDecision(wire: server.wire, stamp: theirs, adopt: true);
  }
  return ScreenViewDecision.none;
}

/// The person's value taken from the old per-class keys: the one they agree
/// on, or, when they differ, the first in [ScreenViewModes.deviceClasses]
/// order. Null when no class has one.
String? migratedPersonValue(Map<String, String> classValues) {
  for (final cls in ScreenViewModes.deviceClasses) {
    final v = classValues[cls];
    if (v != null) return v;
  }
  return null;
}
