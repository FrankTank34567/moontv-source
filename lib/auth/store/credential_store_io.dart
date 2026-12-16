import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'credential_store_base.dart';

/// Every call answers rather than throwing. A platform with no plugin
/// registered raises MissingPluginException, which is not a PlatformException,
/// and letting that escape takes sign in down with it even though the token
/// the session needs is already in hand. Losing the stored copy costs a sign
/// in on the next launch and nothing more.
class CredentialStoreImpl implements CredentialStore {
  // macOS defaults to the data protection keychain, which only accepts an app
  // signed with a keychain access group. Without one every write is refused,
  // so the token lives only as long as the session that signed in and the next
  // launch comes up with nothing to reach the server with. The file based
  // keychain carries no such requirement. (Kept on 2026-10-11: the unsigned
  // development build is the reason, and the households have no Mac app.)
  //
  // iOS and tvOS: first_unlock_this_device rather than the plugin's default
  // when_unlocked (best-practices audit 2026-10-11, A-17 native, S-2 Dart).
  // The phone keeps playing, downloading and casting with the screen locked,
  // and a session token the app cannot read while locked would fail those
  // paths the moment they need the server again; "this device" keeps it out
  // of backups and off any other device. Apple: choose the most restrictive
  // class that still works. The tvOS plugin reads the same option
  // (FlutterSecureStorage.swift, parseAccessibleAttr); there is no lock on an
  // Apple TV so it changes nothing there. A changed class applies to items
  // written from now on; the S-1 migration (AuthenticationStore) writes every
  // stored profile's token on the first launch after it, and each sign-in
  // rewrites its own. The tunnel pairing uses the same class in
  // AppTunnelChannel.swift.
  @visibleForTesting
  static const IOSOptions iosOptions = IOSOptions(
    accessibility: KeychainAccessibility.first_unlock_this_device,
  );

  final FlutterSecureStorage _storage = const FlutterSecureStorage(
    iOptions: iosOptions,
    mOptions: MacOsOptions(usesDataProtectionKeychain: false),
  );
  bool _unavailable = false;

  @override
  bool get secureStorageUnavailable => _unavailable;

  @override
  bool consumeSecureStorageUnavailable() {
    final v = _unavailable;
    _unavailable = false;
    return v;
  }

  void _markUnavailable() => _unavailable = true;

  @override
  Future<void> saveToken(String serverId, String token) async {
    try {
      await _storage.write(
        key: '${CredentialStore.tokenKeyPrefix}$serverId',
        value: token,
      );
    } on Exception catch (_) {
      _markUnavailable();
    }
  }

  @override
  Future<String?> getToken(String serverId) async {
    try {
      return await _storage.read(
        key: '${CredentialStore.tokenKeyPrefix}$serverId',
      );
    } on Exception catch (_) {
      _markUnavailable();
      return null;
    }
  }

  @override
  Future<void> deleteToken(String serverId) async {
    try {
      await _storage.delete(key: '${CredentialStore.tokenKeyPrefix}$serverId');
    } on Exception catch (_) {
      _markUnavailable();
    }
  }

  @override
  Future<void> clear() async {
    try {
      await _storage.deleteAll();
    } on Exception catch (_) {
      _markUnavailable();
    }
  }
}

CredentialStore createCredentialStore() => CredentialStoreImpl();
