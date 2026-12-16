import 'package:jellyfin_preference/jellyfin_preference.dart';

import '../../preference/preference_constants.dart';
import '../models/server.dart';

class AuthenticationPreferences {
  final PreferenceStore _store;

  AuthenticationPreferences(this._store);

  static final autoLoginUserBehavior = EnumPreference(
    key: 'pref_auto_login_behavior',
    defaultValue: UserSelectBehavior.lastUser,
    values: UserSelectBehavior.values,
  );

  static final autoLoginServerId = Preference(
    key: 'pref_auto_login_server_id',
    defaultValue: '',
  );

  static final autoLoginUserId = Preference(
    key: 'pref_auto_login_user_id',
    defaultValue: '',
  );

  static final lastServerId = Preference(
    key: 'pref_last_server_id',
    defaultValue: '',
  );

  static final lastUserId = Preference(
    key: 'pref_last_user_id',
    defaultValue: '',
  );

  static final alwaysAuthenticate = Preference(
    key: 'pref_always_authenticate',
    defaultValue: false,
  );

  static final sortBy = EnumPreference(
    key: 'pref_user_sort_by',
    defaultValue: UserSortBy.lastUsed,
    values: UserSortBy.values,
  );

  UserSelectBehavior get loginBehavior =>
      _store.get(autoLoginUserBehavior);

  String get savedAutoLoginServerId => _store.get(autoLoginServerId);
  String get savedAutoLoginUserId => _store.get(autoLoginUserId);
  String get savedLastServerId => _store.get(lastServerId);
  String get savedLastUserId => _store.get(lastUserId);
  bool get shouldAlwaysAuthenticate => _store.get(alwaysAuthenticate);
  UserSortBy get userSortBy => _store.get(sortBy);

  /// The username last used on one particular server.
  ///
  /// `lastUserId` already existed but is GLOBAL: one server, one user, and
  /// switching servers loses the association. The server picker needs it per
  /// server so a household sees "the owner" next to their own box rather than having
  /// to remember and retype a name on a remote control.
  ///
  /// Username only. The password lives in secure storage and must never come
  /// near an ordinary preference.
  /// Built per server rather than declared as a static, because the key is not
  /// known until a server exists. `PreferenceStore` exposes `getString` but no
  /// public `setString`, so writes go through a `Preference` the same way every
  /// other value here does.
  static Preference<String> _serverUsername(String serverId) => Preference(
        key: 'pref_server_username_$serverId',
        defaultValue: '',
      );

  String usernameForServer(String serverId) {
    if (serverId.isEmpty) return '';
    return _store.get(_serverUsername(serverId)).trim();
  }

  Future<void> setUsernameForServer(String serverId, String? username) async {
    final name = (username ?? '').trim();
    if (serverId.isEmpty || name.isEmpty) return;
    await _store.set(_serverUsername(serverId), name);
  }

  Future<void> clearUsernameForServer(String serverId) async {
    if (serverId.isEmpty) return;
    await _store.set(_serverUsername(serverId), '');
  }

  Future<void> setLastServerId(String id) =>
      _store.set(lastServerId, id);

  Future<void> setLastUserId(String id) =>
      _store.set(lastUserId, id);

  Future<void> setAutoLogin(String serverId, String userId) async {
    await _store.set(autoLoginServerId, serverId);
    await _store.set(autoLoginUserId, userId);
  }

  Future<void> clearAutoLogin() async {
    await _store.set(autoLoginServerId, '');
    await _store.set(autoLoginUserId, '');
  }
}

enum UserSortBy {
  lastUsed,
  alphabetical,
}

/// [servers] in the order Settings > Account > Sort Servers By asks for:
/// the one used most recently first, or by name (case ignored, the address
/// breaking a tie). the owner, 2026-11-21: "make it work" (settings audit C #1:
/// nothing read it, and every list was by last used or by when it was
/// added).
List<Server> sortServers(List<Server> servers, UserSortBy by) {
  final sorted = List<Server>.of(servers);
  switch (by) {
    case UserSortBy.lastUsed:
      sorted.sort((a, b) => b.dateLastAccessed.compareTo(a.dateLastAccessed));
    case UserSortBy.alphabetical:
      sorted.sort((a, b) {
        final byName = a.name.toLowerCase().compareTo(b.name.toLowerCase());
        return byName != 0 ? byName : a.address.compareTo(b.address);
      });
  }
  return sorted;
}
