/// The one list of what counts as a credential on a request, shared by every
/// redirect follower in the app: Dio's [redirectInterceptor] and the
/// dart:io and package:http followers in lib/util/scoped_redirects.dart
/// (privacy audit 2026-11-15). A credential goes only to the origin it was
/// handed with; a redirect that leaves that origin leaves these behind.
library;

/// Credential-bearing headers, lower case.
const Set<String> credentialHeaderNames = <String>{
  'authorization',
  'proxy-authorization',
  'x-emby-token',
  'x-mediabrowser-token',
  'x-emby-authorization',
  'x-api-key',
  'x-moontv-tunnel',
  'x-connect-usertoken',
  'cookie',
};

/// Query parameters that carry a credential, lower case. The Jellyfin
/// client asks a few endpoints with `ApiKey` in the query (the away live
/// master playlist), Emby's image and trickplay calls with `api_key`.
const Set<String> credentialQueryKeys = <String>{
  'apikey',
  'api_key',
  'api-key',
  'access_token',
  'accesstoken',
  'token',
  'x-emby-token',
  'x-mediabrowser-token',
};

bool isCredentialHeaderName(String name) =>
    credentialHeaderNames.contains(name.toLowerCase());

bool isCredentialQueryKey(String key) =>
    credentialQueryKeys.contains(key.toLowerCase());

/// Same scheme, host and port. Anything else is a different origin and must
/// not be trusted with the caller's credentials.
bool isSameOrigin(Uri a, Uri b) =>
    a.scheme.toLowerCase() == b.scheme.toLowerCase() &&
    a.host.toLowerCase() == b.host.toLowerCase() &&
    a.port == b.port;

/// [headers] without the credential ones.
Map<String, V> withoutCredentialHeaders<V>(Map<String, V> headers) =>
    <String, V>{
      for (final entry in headers.entries)
        if (!isCredentialHeaderName(entry.key)) entry.key: entry.value,
    };

/// [query] without the credential parameters.
Map<String, V> withoutCredentialQuery<V>(Map<String, V> query) => <String, V>{
      for (final entry in query.entries)
        if (!isCredentialQueryKey(entry.key)) entry.key: entry.value,
    };
