import Foundation

/// Decides which caller-supplied headers may be replayed onto a redirected request (#126).
/// Credential headers are replayed only to a trustworthy destination: same host with no
/// TLS downgrade. A cross-host redirect target (presigned object storage, CDN) must not
/// see the media-server token; replaying it both discloses the credential and can break
/// the request outright when the target authenticates via the URL itself and rejects
/// conflicting auth mechanisms with 400. Non-credential headers are replayed
/// unconditionally so header-dependent proxies keep working (#8).
///
/// The same rule covers every URL the engine derives from one it was handed, not only redirects
/// (privacy audit 2026-11-15): a variant, segment, key or rendition named by a playlist, a pinned
/// redirect target the reader keeps talking to, a sidecar fetched with the load's default headers.
/// Credentials go to the origin the host handed them with and nowhere else; see `headers(_:scopedTo:for:)`.
enum RedirectHeaderPolicy {
    private static let credentialHeaders: Set<String> = [
        "authorization",
        "proxy-authorization",
        "cookie",
        "x-emby-token",
        "x-emby-authorization",
        "x-mediabrowser-token",
        "x-plex-token",
        "x-api-key",
        "x-auth-token",
        "x-access-token",
    ]

    /// True for a header that carries a credential (case-insensitive name).
    static func isCredentialHeader(_ name: String) -> Bool {
        credentialHeaders.contains(name.lowercased())
    }

    /// `headers` as they may be sent to `target` when the host handed them over with `origin`:
    /// all of them on the same origin (or its same-host TLS upgrade), none of the credential ones
    /// anywhere else. A nil `origin` means nobody named one, so nothing is withheld.
    static func headers(
        _ headers: [String: String],
        scopedTo origin: URL?,
        for target: URL?
    ) -> [String: String] {
        guard let origin else { return headers }
        return headersToReplay(extraHeaders: headers, originalURL: origin, redirectURL: target)
    }

    /// The redirect a session-level delegate hands back: URLSession's own carried request, minus any
    /// credential header when the hop leaves the origin of the task's first request. Adds nothing,
    /// so a session that relied on URLSession's default redirect handling keeps every other header.
    static func strippingCredentials(
        _ request: URLRequest,
        unlessSameOriginAs original: URL?
    ) -> URLRequest {
        guard !credentialsAllowed(from: original, to: request.url) else { return request }
        var updated = request
        for name in credentialHeaders {
            updated.setValue(nil, forHTTPHeaderField: name)
        }
        return updated
    }

    static func headersToReplay(
        extraHeaders: [String: String],
        originalURL: URL?,
        redirectURL: URL?
    ) -> [String: String] {
        if credentialsAllowed(from: originalURL, to: redirectURL) {
            return extraHeaders
        }
        return extraHeaders.filter { !credentialHeaders.contains($0.key.lowercased()) }
    }

    /// Builds the request actually handed back to URLSession on redirect: re-applies the
    /// original Range (URLSession drops custom headers on cross-host redirect, and
    /// Range-dependent proxies 400 without it), replays the policy-filtered extra
    /// headers, and scrubs any credential header URLSession itself carried over when
    /// the target is not credential-worthy.
    static func redirectRequest(
        _ request: URLRequest,
        originalURL: URL?,
        originalRange: String?,
        extraHeaders: [String: String]
    ) -> URLRequest {
        var updated = request
        if let originalRange {
            updated.setValue(originalRange, forHTTPHeaderField: "Range")
        }
        if !credentialsAllowed(from: originalURL, to: request.url) {
            for name in credentialHeaders {
                updated.setValue(nil, forHTTPHeaderField: name)
            }
        }
        let replayable = headersToReplay(
            extraHeaders: extraHeaders, originalURL: originalURL, redirectURL: request.url)
        for (name, value) in replayable {
            updated.setValue(value, forHTTPHeaderField: name)
        }
        return updated
    }

    /// Same host and no TLS downgrade. Ports may differ only across an http -> https
    /// upgrade (Emby-style 8096 -> 8920); within the same scheme a port change is a
    /// different origin.
    private static func credentialsAllowed(from original: URL?, to redirect: URL?) -> Bool {
        guard let original, let redirect,
              let fromHost = original.host?.lowercased(),
              let toHost = redirect.host?.lowercased(),
              fromHost == toHost,
              let fromScheme = original.scheme?.lowercased(),
              let toScheme = redirect.scheme?.lowercased()
        else { return false }
        if fromScheme == toScheme {
            return effectivePort(original, scheme: fromScheme)
                == effectivePort(redirect, scheme: toScheme)
        }
        return fromScheme == "http" && toScheme == "https"
    }

    private static func effectivePort(_ url: URL, scheme: String) -> Int {
        url.port ?? (scheme == "https" ? 443 : 80)
    }
}
