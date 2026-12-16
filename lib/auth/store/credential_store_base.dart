abstract class CredentialStore {
  static const tokenKeyPrefix = 'server_token_';

  /// The key a profile's access token is stored under: one per signed-in
  /// profile, not per server, since several profiles share a TV (audit
  /// 2026-10-11, S-1).
  static String profileKey(String serverId, String userId) =>
      '$serverId:$userId';

  bool get secureStorageUnavailable;
  bool consumeSecureStorageUnavailable();

  Future<void> saveToken(String serverId, String token);
  Future<String?> getToken(String serverId);
  Future<void> deleteToken(String serverId);
  Future<void> clear();
}
