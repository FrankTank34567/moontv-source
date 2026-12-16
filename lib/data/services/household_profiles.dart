/// "Who's watching?": the household's profiles on this box, and how the box
/// opens one (the owner, 2026-10-24: "add who's watching"; the design is
/// .spec/HOME-REDESIGN-2026-10-24.md section 7 item 13, the rules are
/// .spec/WHOS-WATCHING-2026-10-24.md).
///
/// WHICH PROFILES. The server's own public list (`GET /Users/Public`: every
/// profile the server shows at sign-in, with its policy and whether it has a
/// password) and every profile this box already holds a sign-in for (the
/// household's hidden administrator among them). Disabled profiles never.
///
/// WHO NEEDS A PIN. The PIN is the profile's own Jellyfin password: nothing
/// new is stored anywhere. Since 2026-11-21 the box chooses when it is asked
/// (Settings > Account, [WhosWatchingPin]; the owner): "Only when leaving a kids'
/// profile" (the default) asks on a switch away from an age-limited profile,
/// for the opened profile's PIN, and lets one grown-up open another without
/// one; "Always" asks on every switch to a profile with a PIN. Under either
/// choice, one floor (security review 2026-11-24, H1): a grown-up's profile,
/// the administrator's included, opened from anything that is not a
/// grown-up (a kid, a guest, nobody, or a profile reached from one of those
/// without a PIN: [KidsChain]) asks for that grown-up's PIN. So Kids, then
/// Guest, then a parent or the administrator, still asks at the last step.
/// One grown-up opening the administrator follows the choice like any other
/// grown-up (the owner 2026-11-24: "I don't want the shared TV account to need a PIN
/// every time"; the review's second floor, "the administrator only from an
/// administrator", is gone). A profile with no password is never asked for one
/// ([switchNeedsPin]).
///
/// HOW A PROFILE IS OPENED, in order ([planProfileSwitch]):
///  1. a PIN: the profile signs in with it (a wrong one is said and asked
///     again);
///  2. a sign-in this box already holds: used as it is;
///  3. no password in Jellyfin: signed in with none;
///  4. this box holds an administrator's sign-in: Jellyfin's own Quick
///     Connect, authorised by that administrator for the profile (the
///     household's TV was set up by its administrator; this is how the TV
///     opens Kids without anybody typing the Kids profile's password);
///  5. otherwise the sign-in screen, once, with the name filled in.
/// The taste profile learns per person from then on with nothing else to
/// do: the plugin learns from the session's own user (WatchActivityTracker).
library;

import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:server_core/server_core.dart';

import '../../auth/models/login_state.dart';
import '../../auth/models/server.dart';
import '../../auth/models/user.dart';
import '../../auth/repositories/auth_repository.dart';
import '../../auth/repositories/user_repository.dart';
import '../../auth/repositories/server_repository.dart';
import '../../auth/repositories/session_repository.dart';
import '../../auth/store/authentication_store.dart';
import '../../auth/store/credential_store.dart';
import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../../ui/screens/home/recommended_home.dart';
import '../../util/mtv_probe.dart';
import 'media_server_client_factory.dart';

/// One profile the picker offers.
@immutable
class HouseholdProfile {
  const HouseholdProfile({
    required this.id,
    required this.name,
    required this.serverId,
    required this.kind,
    required this.hasPassword,
    this.imageTag,
    this.signedInHere = false,
    this.isAdministrator = false,
    this.lastUsed,
  });

  final String id;
  final String name;
  final String serverId;
  final ProfileKind kind;

  /// Whether the profile has a password (its PIN) in Jellyfin.
  final bool hasPassword;
  final String? imageTag;

  /// Whether this box holds a sign-in for it.
  final bool signedInHere;
  final bool isAdministrator;
  final DateTime? lastUsed;

  /// The letter on an avatar with no picture.
  String get initial {
    final t = name.trim();
    return t.isEmpty ? '?' : String.fromCharCode(t.runes.first).toUpperCase();
  }

  /// Calm, distinct, readable under white letters.
  static const List<int> avatarPalette = [
    0xFF3E6FB0, // blue
    0xFF2E8B6E, // green
    0xFFB0553E, // brick
    0xFF7A4FB0, // violet
    0xFFB08A2E, // ochre
    0xFF2E7F99, // teal
  ];
}

/// The profile's own picture on the server, or null when it has none (the
/// avatar is then its letter on its colour). Jellyfin serves profile
/// pictures without a sign-in, as its own sign-in page does.
String? householdAvatarUrl(HouseholdProfile p, {required String baseUrl}) {
  final tag = p.imageTag;
  if (tag == null || tag.isEmpty) return null;
  final base = baseUrl.endsWith('/') ? baseUrl.substring(0, baseUrl.length - 1) : baseUrl;
  return '$base/Users/${p.id}/Images/Primary?maxHeight=264&quality=90'
      '&tag=${Uri.encodeQueryComponent(tag)}';
}

/// [householdAvatarUrl] against the server this box knows [p] on.
String? householdAvatarUrlOnThisBox(HouseholdProfile p) {
  if (!GetIt.instance.isRegistered<ServerRepository>()) return null;
  final server = GetIt.instance<ServerRepository>().getServer(p.serverId);
  if (server == null) return null;
  return householdAvatarUrl(p, baseUrl: server.address);
}

/// A profile from `GET /Users/Public`, or null for a row that is not one.
HouseholdProfile? publicProfileFromJson(Object? raw, {required String serverId}) {
  if (raw is! Map) return null;
  final id = raw['Id']?.toString() ?? '';
  final name = raw['Name'] is String ? (raw['Name'] as String).trim() : '';
  if (id.isEmpty || name.isEmpty) return null;
  final policy = raw['Policy'] is Map ? raw['Policy'] as Map : const {};
  if (policy['IsDisabled'] == true) return null;
  final rating = policy['MaxParentalRating'];
  final admin = policy['IsAdministrator'] == true;
  return HouseholdProfile(
    id: id,
    name: name,
    serverId: serverId,
    kind: profileKindFromPolicy(
      maxParentalRating: rating is num ? rating.toInt() : null,
      isAdministrator: admin,
      // A public row without the field: treated as able, like a stored
      // user whose policy was never read (User.canManageRecordings).
      canManageRecordings: policy['EnableLiveTvManagement'] != false,
    ),
    hasPassword: raw['HasPassword'] != false,
    imageTag: raw['PrimaryImageTag'] is String
        ? raw['PrimaryImageTag'] as String
        : null,
    isAdministrator: admin,
  );
}

/// The picker's list: the server's public profiles and this box's own
/// sign-ins, one entry per profile, grown-ups first, then kids, then guests,
/// each by name. A profile this box holds keeps its sign-in; its kind and
/// password are the server's when the server listed it.
///
/// [current] is the profile watching now as the server last described it (the
/// session's own user): for a stored profile the server does not list
/// publicly (a hidden administrator), its policy is the one read this launch,
/// not the stored record's, which an older build may have written without it.
List<HouseholdProfile> mergeHouseholdProfiles({
  required List<HouseholdProfile> public,
  required List<PrivateUser> stored,
  required String serverId,
  User? current,
}) {
  final byId = <String, HouseholdProfile>{};
  for (final p in public) {
    byId[_norm(p.id)] = p;
  }
  for (final u in stored) {
    final key = _norm(u.id);
    final listed = byId[key];
    byId[key] = HouseholdProfile(
      id: u.id,
      name: listed?.name ?? u.name,
      serverId: serverId,
      kind: listed?.kind ??
          (current != null && _norm(current.id) == key
              ? profileKindOf(current)
              : null) ??
          profileKindOf(u) ??
          // Never read: the cautious answer is not an adult, so going to
          // an adult from it asks a PIN ([switchNeedsPin]'s grown-up floor,
          // under every choice).
          ProfileKind.guest,
      hasPassword: listed?.hasPassword ?? true,
      imageTag: listed?.imageTag ?? u.imageTag,
      signedInHere: true,
      isAdministrator: listed?.isAdministrator ?? u.isAdministrator,
      lastUsed: u.lastUsed,
    );
  }
  int rank(ProfileKind k) => switch (k) {
    ProfileKind.adult => 0,
    ProfileKind.kids => 1,
    ProfileKind.guest => 2,
  };
  final out = byId.values.toList()
    ..sort((a, b) {
      final r = rank(a.kind).compareTo(rank(b.kind));
      if (r != 0) return r;
      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    });
  return out;
}

String _norm(String id) => id.replaceAll('-', '').toLowerCase();

/// Whether opening [to] from the profile watching now (of kind [from], null
/// when not known) asks for [to]'s PIN, under [when] (Settings > Account,
/// "Ask for the PIN"). See the library doc and [WhosWatchingPin].
///
/// [fromKidsChain]: the profile watching now was reached, without a PIN,
/// from a profile that is not a grown-up's ([KidsChain]); it is treated as
/// the kids' profile it came from. Both default to the cautious answer.
///
/// The floor holds under every choice (security review 2026-11-24, H1):
/// before 2026-11-21 the rule was "to a grown-up from anything else", and
/// the 11-21 choice dropped it, so Kids, then Guest (no password, so no
/// PIN), then any grown-up or the administrator opened with none.
bool switchNeedsPin({
  required ProfileKind? from,
  required HouseholdProfile to,
  WhosWatchingPin? when,
  bool fromKidsChain = false,
}) {
  if (!to.hasPassword) return false;
  // Kids, nobody, or a profile reached from one of them without a PIN.
  final leavingKids = from == null || from == ProfileKind.kids || fromKidsChain;
  // The floor: a grown-up, the administrator included (whatever kind its
  // profile reads as), is opened only by a grown-up without its PIN. A
  // grown-up opening the administrator follows the choice below (the owner
  // 2026-11-24).
  if ((to.kind == ProfileKind.adult || to.isAdministrator) &&
      (from != ProfileKind.adult || fromKidsChain)) {
    return true;
  }
  return switch (when ?? whosWatchingPinChoice()) {
    WhosWatchingPin.always => true,
    WhosWatchingPin.leavingKids => leavingKids,
  };
}

/// [switchNeedsPin] for [to] from the profile [source] is watching as now:
/// its kind, and whether it was reached from a kids' profile without a PIN. Every door that opens a profile
/// asks this (the picker, the avatar's menu, the server's profile page).
bool householdSwitchNeedsPin(
  HouseholdProfileSource source,
  HouseholdProfile to, {
  WhosWatchingPin? when,
}) =>
    switchNeedsPin(
      from: source.activeKind,
      to: to,
      when: when,
      fromKidsChain: source.activeCameFromKids,
    );

/// "Came from Kids" carried through a chain of switches (security review
/// 2026-11-24, H1). A switch away from a profile that is not a grown-up's (a
/// kid, a guest, or one whose kind is not known), or away from a profile
/// already in the chain, that was not made with the new profile's password
/// puts the new profile in the chain. Any switch made with the password, or
/// from a grown-up outside the chain, ends it. A profile in the chain is
/// treated as a kids' profile by [switchNeedsPin] and [doorNeedsGrownUp], so
/// Kids, then a profile with no password, then a parent still asks the
/// parent's PIN, whatever kind the middle profile is.
///
/// One profile at a time, kept on this box so a relaunch does not end it,
/// never synced. [SessionRepository.switchCurrentSession] reports every
/// switch here, whichever door made it (the picker, the avatar's menu, the
/// server's profile page, a sign-in screen, a link).
class KidsChain {
  KidsChain._();

  static final _record = Preference(
    key: 'pref_whos_watching_kids_chain',
    defaultValue: '',
  );

  static String? _memory;
  static String? _proven;

  static String _key(String serverId, String userId) =>
      '$serverId|${_norm(userId)}';

  static PreferenceStore? get _store {
    try {
      return GetIt.instance.isRegistered<PreferenceStore>()
          ? GetIt.instance<PreferenceStore>()
          : null;
    } catch (_) {
      return null;
    }
  }

  static String get _current {
    final known = _memory;
    if (known != null) return known;
    var read = '';
    try {
      read = _store?.get(_record) ?? '';
    } catch (_) {}
    return _memory = read;
  }

  static void _write(String value) {
    _memory = value;
    final store = _store;
    if (store == null) return;
    unawaited(store.set(_record, value).catchError((Object _) {}));
  }

  /// Whether [userId] on [serverId] is in the chain.
  static bool covers(String? serverId, String? userId) {
    if (serverId == null || userId == null) return false;
    final record = _current;
    return record.isNotEmpty && record == _key(serverId, userId);
  }

  /// The next switch to [userId] on [serverId] is made with its password
  /// (the PIN pad's route). A sign-in screen's typed password says so on its
  /// own ([noteSwitch]'s `withPassword`).
  static void provedNext(String serverId, String userId) =>
      _proven = _key(serverId, userId);

  /// Drops a [provedNext] the switch did not use.
  static void forgetProof() => _proven = null;

  /// A switch from the profile watching until now ([fromServerId],
  /// [fromUserId], of kind [fromKind]; null ids when nobody was) to
  /// [toUserId] on [toServerId].
  static void noteSwitch({
    required String? fromServerId,
    required String? fromUserId,
    required ProfileKind? fromKind,
    required String toServerId,
    required String toUserId,
    bool withPassword = false,
  }) {
    final to = _key(toServerId, toUserId);
    final proven = withPassword || _proven == to;
    _proven = null;
    final next = kidsChainAfterSwitch(
      record: _current,
      from: fromServerId == null || fromUserId == null
          ? null
          : _key(fromServerId, fromUserId),
      fromKind: fromKind,
      to: to,
      proven: proven,
    );
    if (next != _current) _write(next);
  }

  /// [unread]: as at a fresh launch, the record is read from the box again.
  @visibleForTesting
  static void resetForTest({String record = '', bool unread = false}) {
    _memory = unread ? null : record;
    _proven = null;
  }

  @visibleForTesting
  static String keyForTest(String serverId, String userId) =>
      _key(serverId, userId);
}

/// The chain's record after a switch from [from] (null when nobody was
/// watching: a launch's restore, a first sign-in) to [to] (pure; see
/// [KidsChain]). [record] is the profile in the chain now, '' for none.
@visibleForTesting
String kidsChainAfterSwitch({
  required String record,
  required String? from,
  required ProfileKind? fromKind,
  required String to,
  required bool proven,
}) {
  // Nobody was watching: a restore keeps the record as it was; only the
  // password of the profile in the chain ends it.
  if (from == null) return proven && record == to ? '' : record;
  if (from == to) return record;
  final fromChain = fromKind != ProfileKind.adult || record == from;
  return fromChain && !proven ? to : '';
}

/// The box's choice of [WhosWatchingPin], [WhosWatchingPin.leavingKids]
/// when there is none to read.
WhosWatchingPin whosWatchingPinChoice() =>
    GetIt.instance.isRegistered<UserPreferences>()
        ? GetIt.instance<UserPreferences>().get(UserPreferences.whosWatchingPin)
        : WhosWatchingPin.leavingKids;

/// How a profile is opened. See the library doc.
enum SwitchRoute { pin, stored, noPassword, householdAdmin, signInScreen }

/// The route for opening a profile (pure; the library doc's order).
SwitchRoute planProfileSwitch({
  required bool needsPin,
  required bool signedInHere,
  required bool hasPassword,
  required bool adminSignInHere,
}) {
  if (needsPin) return SwitchRoute.pin;
  if (signedInHere) return SwitchRoute.stored;
  if (!hasPassword) return SwitchRoute.noPassword;
  if (adminSignInHere) return SwitchRoute.householdAdmin;
  return SwitchRoute.signInScreen;
}

/// What opening a profile came to.
enum SwitchResult {
  /// It is the profile now; Home starts again as it.
  switched,

  /// The PIN was wrong; nothing changed.
  wrongPin,

  /// The box cannot open it alone: the sign-in screen, once.
  needsSignInScreen,

  /// The server did not answer as hoped; nothing changed.
  failed,
}

/// What the picker needs from the box, so the picker can be tested without
/// one. [HouseholdProfiles] is the real one.
abstract class HouseholdProfileSource {
  String? get activeServerId;
  String? get activeUserId;

  /// The kind of the profile watching now.
  ProfileKind? get activeKind;

  /// Whether the profile watching now is a server administrator.
  bool get activeIsAdministrator;

  /// Whether the profile watching now was reached from a kids' profile
  /// without a PIN ([KidsChain]).
  bool get activeCameFromKids;

  Future<List<HouseholdProfile>> load();

  /// Opens [profile]: with [pin] on the PIN route, else by [route].
  Future<SwitchResult> open(
    HouseholdProfile profile, {
    required SwitchRoute route,
    String? pin,
  });

  /// Whether this box holds an administrator's sign-in for the server.
  Future<bool> adminSignInHere();

  /// True when [pin] is [profile]'s password. Nothing else changes: no
  /// session is opened or kept, and the profile watching now stays. For the
  /// doors that are not a switch (signing the box out) but still need a
  /// grown-up's word (review 2026-11-07). The cautious answer, for a source
  /// that cannot ask, is no.
  Future<bool> verifyPin(HouseholdProfile profile, String pin);
}

/// The grown-ups whose password may open a guarded door for a kid, a guest
/// or nobody: adults with a password, in the picker's order.
List<HouseholdProfile> grownUpsWithPin(List<HouseholdProfile> profiles) => [
      for (final p in profiles)
        if (p.kind == ProfileKind.adult && p.hasPassword) p,
    ];

/// Whether a door that is not a profile switch (signing the box out,
/// forgetting every sign-in) asks a grown-up's password first: when the
/// profile watching now is not a grown-up (a kid, a guest, or not known), the
/// same test [switchNeedsPin] makes, and the household has a grown-up with a
/// password to ask for. A profile reached from a kids' profile without a PIN
/// ([fromKidsChain], [KidsChain]) is not a grown-up here either. A household
/// with none asks nothing, so nobody is ever locked out.
bool doorNeedsGrownUp({
  required ProfileKind? from,
  required List<HouseholdProfile> profiles,
  bool fromKidsChain = false,
}) =>
    (from != ProfileKind.adult || fromKidsChain) &&
    grownUpsWithPin(profiles).isNotEmpty;

/// The box's own profiles and sign-ins.
class HouseholdProfiles implements HouseholdProfileSource {
  HouseholdProfiles({
    ServerRepository? servers,
    AuthenticationStore? store,
    SessionRepository? session,
    AuthRepository? auth,
    MediaServerClientFactory? clients,
    CredentialStore? credentials,
    Future<List<Object?>> Function(Server server)? readPublicUsers,
  }) : _servers = servers ?? GetIt.instance<ServerRepository>(),
       _store = store ?? GetIt.instance<AuthenticationStore>(),
       _session = session ?? GetIt.instance<SessionRepository>(),
       _auth = auth ?? GetIt.instance<AuthRepository>(),
       _clients = clients ?? GetIt.instance<MediaServerClientFactory>(),
       _credentials = credentials ?? GetIt.instance<CredentialStore>(),
       _readPublicUsers = readPublicUsers ?? _defaultReadPublicUsers;

  final ServerRepository _servers;
  final AuthenticationStore _store;
  final SessionRepository _session;
  final AuthRepository _auth;
  final MediaServerClientFactory _clients;
  final CredentialStore _credentials;
  final Future<List<Object?>> Function(Server server) _readPublicUsers;

  @override
  String? get activeServerId => _session.activeServerId;

  @override
  String? get activeUserId => _session.activeUserId;

  @override
  ProfileKind? get activeKind {
    final serverId = activeServerId;
    final userId = activeUserId;
    if (serverId == null || userId == null) return null;
    final current = _currentUser();
    if (current != null && _norm(current.id) == _norm(userId)) {
      final kind = profileKindOf(current);
      if (kind != null) return kind;
    }
    for (final u in _store.getUsers(serverId)) {
      if (_norm(u.id) == _norm(userId)) return profileKindOf(u);
    }
    return null;
  }

  @override
  bool get activeIsAdministrator {
    final serverId = activeServerId;
    final userId = activeUserId;
    if (serverId == null || userId == null) return false;
    final current = _currentUser();
    if (current != null && _norm(current.id) == _norm(userId)) {
      return current.isAdministrator;
    }
    for (final u in _store.getUsers(serverId)) {
      if (_norm(u.id) == _norm(userId)) return u.isAdministrator;
    }
    return false;
  }

  @override
  bool get activeCameFromKids =>
      KidsChain.covers(activeServerId, activeUserId);

  static User? _currentUser() => GetIt.instance.isRegistered<UserRepository>()
      ? GetIt.instance<UserRepository>().currentUser
      : null;

  static Future<List<Object?>> _defaultReadPublicUsers(Server server) async {
    final dio = Dio(
      BaseOptions(
        baseUrl: server.address,
        connectTimeout: const Duration(seconds: 6),
        receiveTimeout: const Duration(seconds: 8),
      ),
    );
    configureServerDio(dio);
    try {
      final response = await dio.get<Object?>('/Users/Public');
      final data = response.data;
      return data is List ? data : const [];
    } finally {
      dio.close();
    }
  }

  @override
  Future<List<HouseholdProfile>> load() async {
    final serverId = activeServerId;
    if (serverId == null) return const [];
    final server = _servers.getServer(serverId);
    if (server == null) return const [];
    var public = <HouseholdProfile>[];
    try {
      public = [
        for (final raw in await _readPublicUsers(server))
          ?publicProfileFromJson(raw, serverId: serverId),
      ];
    } catch (e) {
      // The server's list could not be read: the box's own sign-ins still
      // make a picker.
      mtvProbe('MTV-PROFILES public list unreadable (${e.runtimeType})');
    }
    return mergeHouseholdProfiles(
      public: public,
      stored: _store.getUsers(serverId),
      serverId: serverId,
      current: _currentUser(),
    );
  }

  Future<String?> _tokenOf(String serverId, PrivateUser user) async {
    if (user.accessToken.isNotEmpty) return user.accessToken;
    return _credentials.getToken(CredentialStore.profileKey(serverId, user.id));
  }

  Future<PrivateUser?> _storedAdmin(String serverId) async {
    for (final u in _store.getUsers(serverId)) {
      if (!u.isAdministrator) continue;
      final token = await _tokenOf(serverId, u);
      if (token != null && token.isNotEmpty) return u;
    }
    return null;
  }

  @override
  Future<bool> adminSignInHere() async {
    final serverId = activeServerId;
    if (serverId == null) return false;
    return await _storedAdmin(serverId) != null;
  }

  /// Jellyfin's own sign-in, on a client of its own that is thrown away:
  /// the session it opens is closed at once, and the app's client, token and
  /// profile are never touched. A wrong password, no answer or a server that
  /// cannot be reached all read as no: the door stays shut and the profile
  /// watching now stays.
  @override
  Future<bool> verifyPin(HouseholdProfile profile, String pin) async {
    final server = _servers.getServer(profile.serverId);
    final client = _clientFor(profile.serverId);
    if (server == null || client == null) return false;
    final dio = Dio(
      BaseOptions(
        baseUrl: server.address,
        connectTimeout: const Duration(seconds: 6),
        receiveTimeout: const Duration(seconds: 8),
      ),
    );
    configureServerDio(dio);
    // Its own device id. Jellyfin closes a device's other sessions when a
    // different user signs in on the same device id, so a check made as the
    // box itself could end the session of the profile watching now.
    final own = client.deviceInfo;
    final device = DeviceInfo(
      id: '${own.id}.pin',
      name: own.name,
      appName: own.appName,
      appVersion: own.appVersion,
    );
    final scheme = server.serverType == ServerType.emby ? 'Emby' : 'MediaBrowser';
    try {
      final header = buildServerAuthorizationHeader(
        scheme: scheme,
        deviceInfo: device,
      );
      final response = await dio.post<Object?>(
        '/Users/AuthenticateByName',
        data: {'Username': profile.name, 'Pw': pin},
        options: Options(headers: {'Authorization': header}),
      );
      final body = response.data;
      final token = body is Map ? body['AccessToken']?.toString() : null;
      if (token == null || token.isEmpty) return false;
      // The session this check opened is closed again; the box keeps none
      // of it. A logout that fails leaves a session the server expires on
      // its own, and the answer stands.
      try {
        await dio.post<void>(
          '/Sessions/Logout',
          options: Options(headers: {
            'Authorization': buildServerAuthorizationHeader(
              scheme: scheme,
              deviceInfo: device,
              accessToken: token,
            ),
          }),
        );
      } catch (_) {}
      return true;
    } catch (e) {
      mtvProbe('MTV-PROFILES pin check failed (${e.runtimeType})');
      return false;
    } finally {
      dio.close();
    }
  }

  MediaServerClient? _clientFor(String serverId) {
    final server = _servers.getServer(serverId);
    if (server == null) return null;
    return _clients.getClient(
      serverId: serverId,
      serverType: server.serverType,
      baseUrl: server.address,
    );
  }

  @override
  Future<SwitchResult> open(
    HouseholdProfile profile, {
    required SwitchRoute route,
    String? pin,
  }) async {
    final serverId = profile.serverId;
    switch (route) {
      case SwitchRoute.signInScreen:
        return SwitchResult.needsSignInScreen;
      case SwitchRoute.stored:
        final ok = await _session.switchCurrentSession(
          serverId: serverId,
          userId: profile.id,
          validateToken: true,
        );
        return ok ? SwitchResult.switched : SwitchResult.needsSignInScreen;
      case SwitchRoute.pin:
      case SwitchRoute.noPassword:
        final client = _clientFor(serverId);
        if (client == null) return SwitchResult.failed;
        final state = await _auth.authenticate(
          client: client,
          serverId: serverId,
          username: profile.name,
          password: route == SwitchRoute.pin ? (pin ?? '') : '',
        );
        if (state is Authenticated) {
          // Opened with its own password: the kids chain ends here.
          if (route != SwitchRoute.pin) return _switchTo(serverId, state.userId);
          KidsChain.provedNext(serverId, state.userId);
          try {
            return await _switchTo(serverId, state.userId);
          } finally {
            // A switch that did not get as far leaves no proof behind.
            KidsChain.forgetProof();
          }
        }
        if (route == SwitchRoute.pin) return SwitchResult.wrongPin;
        return SwitchResult.needsSignInScreen;
      case SwitchRoute.householdAdmin:
        return _openByHouseholdAdmin(profile);
    }
  }

  Future<SwitchResult> _switchTo(String serverId, String userId) async {
    final ok = await _session.switchCurrentSession(
      serverId: serverId,
      userId: userId,
    );
    return ok ? SwitchResult.switched : SwitchResult.failed;
  }

  /// Jellyfin's Quick Connect, authorised for [profile] by the administrator
  /// whose sign-in this box holds. The administrator's token is lent to the
  /// one Authorize request and the client is put back as it was whatever
  /// happens; no token is logged.
  Future<SwitchResult> _openByHouseholdAdmin(HouseholdProfile profile) async {
    final serverId = profile.serverId;
    final client = _clientFor(serverId);
    final admin = await _storedAdmin(serverId);
    if (client == null || admin == null) return SwitchResult.needsSignInScreen;
    final adminToken = await _tokenOf(serverId, admin);
    if (adminToken == null) return SwitchResult.needsSignInScreen;
    final ownToken = client.accessToken;
    final ownUser = client.userId;
    try {
      final started = await client.authApi.initiateQuickConnect();
      final code = started['Code']?.toString();
      final secret = started['Secret']?.toString();
      if (code == null || secret == null) return SwitchResult.needsSignInScreen;
      client.accessToken = adminToken;
      final authorized =
          await client.authApi.authorizeQuickConnect(code, userId: profile.id);
      client.accessToken = ownToken;
      if (!authorized) return SwitchResult.needsSignInScreen;
      final state = await _auth.authenticateWithQuickConnect(
        client: client,
        serverId: serverId,
        secret: secret,
      );
      if (state is! Authenticated) {
        client
          ..accessToken = ownToken
          ..userId = ownUser;
        return SwitchResult.needsSignInScreen;
      }
      mtvProbe('MTV-PROFILES opened by the household administrator');
      return _switchTo(serverId, state.userId);
    } catch (e) {
      client
        ..accessToken = ownToken
        ..userId = ownUser;
      mtvProbe('MTV-PROFILES household open failed (${e.runtimeType})');
      return SwitchResult.needsSignInScreen;
    }
  }
}
