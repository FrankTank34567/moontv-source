import 'dart:convert';

import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/server.dart';
import '../models/user.dart';
import 'credential_store.dart';

/// The servers and profiles signed in on this device, in SharedPreferences,
/// and since audit 2026-10-11 (S-1) their access tokens in the Keychain
/// through [CredentialStore], one entry per profile.
///
/// THE RULE THAT MATTERS: a sign-in is never lost by this store. A token is
/// removed from the preferences copy only after the Keychain has taken it and
/// handed it back unchanged; where it did not, the preferences copy stays and
/// is still read (the fallback a build must keep for at least one release).
/// Tokens are read into memory at [init] so [getUsers] and [getUser] stay
/// synchronous for everything that calls them.
class AuthenticationStore {
  AuthenticationStore({CredentialStore? credentials})
      : _credentials = credentials;

  static const _storeKey = 'authentication_store_json';
  static const _currentVersion = 2;

  /// Marks a user record whose token the Keychain holds (and the
  /// preferences copy no longer does).
  static const tokenInKeychainKey = 'tokenInKeychain';

  final _logger = Logger();
  final CredentialStore? _credentials;
  SharedPreferences? _prefs;
  Map<String, dynamic> _data = {'version': _currentVersion, 'servers': {}};

  /// Access tokens by [CredentialStore.profileKey], read at [init] and kept
  /// current by [putUser] and [removeUser].
  final Map<String, String> _tokens = <String, String>{};

  /// Profiles of servers held in memory only (the demo, lib/demo/), by
  /// server id. A server named here is never written: not to preferences,
  /// not to the Keychain. [putUser] and [removeUser] for it stay in this map.
  final Map<String, Map<String, PrivateUser>> _memoryOnly =
      <String, Map<String, PrivateUser>>{};

  /// From now on, [serverId]'s profiles live in memory only.
  void holdInMemory(String serverId) {
    _memoryOnly.putIfAbsent(serverId, () => <String, PrivateUser>{});
  }

  /// Forgets [serverId]'s in-memory profiles, tokens and all.
  void forgetInMemory(String serverId) {
    _memoryOnly.remove(serverId);
  }

  /// Whether [serverId]'s profiles are held in memory only.
  bool isMemoryOnly(String serverId) => _memoryOnly.containsKey(serverId);

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();

    final raw = _prefs!.getString(_storeKey);
    if (raw != null && raw.trim().isNotEmpty) {
      try {
        _data = jsonDecode(raw) as Map<String, dynamic>;
        if (_data['version'] != _currentVersion) {
          _data = {'version': _currentVersion, 'servers': {}};
        }
      } catch (e) {
        _logger.e('Failed to load authentication store', error: e);
        _data = {'version': _currentVersion, 'servers': {}};
      }
    }
    await _hydrateTokens();
  }

  /// Reads every profile's token from the Keychain, and moves any still in
  /// the preferences copy over, one verified write at a time.
  Future<void> _hydrateTokens() async {
    final credentials = _credentials;
    final servers = _servers;
    var dirty = false;
    for (final serverEntry in servers.entries) {
      final serverData = Map<String, dynamic>.from(serverEntry.value as Map);
      final usersRaw = serverData['users'];
      if (usersRaw is! Map) continue;
      final users = Map<String, dynamic>.from(usersRaw);
      for (final userEntry in users.entries) {
        final userJson = Map<String, dynamic>.from(userEntry.value as Map);
        final key = CredentialStore.profileKey(serverEntry.key, userEntry.key);
        final inPrefs = userJson['accessToken'];
        final prefsToken = inPrefs is String && inPrefs.isNotEmpty ? inPrefs : null;
        if (prefsToken != null) _tokens[key] = prefsToken;
        if (credentials == null) continue;

        final kept = await credentials.getToken(key);
        if (prefsToken == null) {
          if (kept != null && kept.isNotEmpty) _tokens[key] = kept;
          continue;
        }
        // The preferences copy is the one that signed in last; it wins, and
        // the Keychain is brought up to it.
        if (await _storeVerified(credentials, key, prefsToken)) {
          userJson.remove('accessToken');
          userJson[tokenInKeychainKey] = true;
          users[userEntry.key] = userJson;
          serverData['users'] = users;
          servers[serverEntry.key] = serverData;
          dirty = true;
        }
      }
    }
    if (dirty) {
      _data['servers'] = servers;
      await _save();
    }
  }

  /// Writes [token] under [key] and reads it back. True only when the
  /// Keychain returned exactly what was written: the one condition under
  /// which the preferences copy may go.
  Future<bool> _storeVerified(
    CredentialStore credentials,
    String key,
    String token,
  ) async {
    try {
      await credentials.saveToken(key, token);
      final back = await credentials.getToken(key);
      return back == token;
    } catch (_) {
      return false;
    }
  }

  /// The stored record with the token the store knows for it put back in,
  /// so callers see one shape whichever copy holds it.
  Map<String, dynamic> _withToken(
    String serverId,
    String userId,
    Map<String, dynamic> userJson,
  ) {
    final key = CredentialStore.profileKey(serverId, userId);
    final known = _tokens[key];
    if (known == null || known.isEmpty) return userJson;
    return {...userJson, 'accessToken': known};
  }

  Future<void> _save() async {
    final prefs = _prefs;
    if (prefs == null) return;
    await prefs.setString(_storeKey, jsonEncode(_data));
  }

  Map<String, dynamic> get _servers {
    final servers = _data['servers'];
    if (servers is Map) return Map<String, dynamic>.from(servers);
    return {};
  }

  List<Server> getServers() {
    return _servers.entries.map((entry) {
      return Server.fromJson(
        entry.key,
        Map<String, dynamic>.from(entry.value as Map),
      );
    }).toList();
  }

  Server? getServer(String serverId) {
    final raw = _servers[serverId];
    if (raw == null) return null;
    final serverData = Map<String, dynamic>.from(raw as Map);
    return Server.fromJson(serverId, serverData);
  }

  Future<void> putServer(Server server) async {
    if (isMemoryOnly(server.id)) return;
    final servers = Map<String, dynamic>.from(_servers);
    final serverJson = Map<String, dynamic>.from(server.toJson());
    final existing = servers[server.id];
    if (existing is Map) {
      final existingUsers = (existing as Map<String, dynamic>)['users'];
      if (existingUsers != null) {
        serverJson['users'] = existingUsers;
      }
    }
    servers[server.id] = serverJson;
    _data['servers'] = servers;
    await _save();
  }

  Future<void> removeServer(String serverId) async {
    if (isMemoryOnly(serverId)) {
      forgetInMemory(serverId);
      return;
    }
    for (final user in getUsers(serverId)) {
      await _forgetToken(serverId, user.id);
    }
    final servers = Map<String, dynamic>.from(_servers);
    servers.remove(serverId);
    _data['servers'] = servers;
    await _save();
  }

  Future<void> _forgetToken(String serverId, String userId) async {
    final key = CredentialStore.profileKey(serverId, userId);
    _tokens.remove(key);
    final credentials = _credentials;
    if (credentials == null) return;
    try {
      await credentials.deleteToken(key);
    } catch (_) {}
  }

  List<PrivateUser> getUsers(String serverId) {
    final held = _memoryOnly[serverId];
    if (held != null) return held.values.toList();
    final raw = _servers[serverId];
    if (raw == null) return [];
    final serverData = Map<String, dynamic>.from(raw as Map);

    final usersRaw = serverData['users'];
    final users = usersRaw is Map ? Map<String, dynamic>.from(usersRaw) : <String, dynamic>{};
    return users.entries.map((entry) {
      return PrivateUser.fromJson(
        entry.key,
        serverId,
        _withToken(
          serverId,
          entry.key,
          Map<String, dynamic>.from(entry.value as Map),
        ),
      );
    }).toList();
  }

  PrivateUser? getUser(String serverId, String userId) {
    final held = _memoryOnly[serverId];
    if (held != null) return held[userId];
    final raw = _servers[serverId];
    if (raw == null) return null;
    final serverData = Map<String, dynamic>.from(raw as Map);

    final usersRaw = serverData['users'];
    final users = usersRaw is Map ? Map<String, dynamic>.from(usersRaw) : <String, dynamic>{};
    final userRaw = users[userId];
    if (userRaw == null) return null;
    final userData = Map<String, dynamic>.from(userRaw as Map);

    return PrivateUser.fromJson(
      userId,
      serverId,
      _withToken(serverId, userId, userData),
    );
  }

  Future<void> putUser(PrivateUser user) async {
    final held = _memoryOnly[user.serverId];
    if (held != null) {
      // An update without a token keeps the one already held, as below.
      final kept = held[user.id];
      held[user.id] = user.accessToken.isEmpty && kept != null
          ? user.copyWith(accessToken: kept.accessToken)
          : user;
      return;
    }
    final servers = Map<String, dynamic>.from(_servers);
    final serverData =
        Map<String, dynamic>.from(servers[user.serverId] as Map? ?? {});
    final users =
        Map<String, dynamic>.from(serverData['users'] as Map? ?? {});

    final key = CredentialStore.profileKey(user.serverId, user.id);
    final json = user.toJson();
    final token = user.accessToken;
    if (token.isNotEmpty) {
      _tokens[key] = token;
      final credentials = _credentials;
      final inKeychain = credentials != null &&
          await _storeVerified(credentials, key, token);
      if (inKeychain) {
        json[tokenInKeychainKey] = true;
      } else {
        // The Keychain did not take it (or there is none here): the
        // preferences copy keeps the sign-in, as it always did.
        json['accessToken'] = token;
      }
    } else {
      // No token on this record (a profile update): keep whatever copy the
      // stored record has, so an update never drops a sign-in.
      final existing = users[user.id];
      if (existing is Map) {
        final stored = existing['accessToken'];
        if (stored is String && stored.isNotEmpty) json['accessToken'] = stored;
        if (existing[tokenInKeychainKey] == true) {
          json[tokenInKeychainKey] = true;
        }
      }
    }

    users[user.id] = json;
    serverData['users'] = users;
    servers[user.serverId] = serverData;
    _data['servers'] = servers;
    await _save();
  }

  Future<void> removeUser(String serverId, String userId) async {
    final held = _memoryOnly[serverId];
    if (held != null) {
      held.remove(userId);
      return;
    }
    await _forgetToken(serverId, userId);
    final servers = Map<String, dynamic>.from(_servers);
    final serverData = servers[serverId] as Map<String, dynamic>?;
    if (serverData == null) return;

    final mutableServerData = Map<String, dynamic>.from(serverData);
    final users =
        Map<String, dynamic>.from(mutableServerData['users'] as Map? ?? {});
    users.remove(userId);
    mutableServerData['users'] = users;
    servers[serverId] = mutableServerData;
    _data['servers'] = servers;
    await _save();
  }
}
