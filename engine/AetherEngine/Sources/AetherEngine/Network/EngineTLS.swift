import CryptoKit
import Foundation
import Security

/// One server whose certificate the host has chosen to trust although system trust refuses it.
///
/// `sha256` is the lowercase hex SHA-256 of the leaf certificate's DER encoding, the value
/// `openssl x509 -outform der | shasum -a 256` prints. `port` nil matches the host on any port.
/// The initializer normalises both strings (host and hash lowercased, surrounding whitespace and
/// any `:` separators in the hash removed), so a fingerprint copied in the colon form still matches.
public struct EngineTLSPin: Sendable, Equatable {
    public let host: String
    public let port: Int?
    public let sha256: String

    public init(host: String, port: Int?, sha256: String) {
        self.host = host.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        self.port = port
        self.sha256 = sha256.lowercased().filter { $0.isHexDigit }
    }

    /// Whether this pin names `host` on `port`. Hosts compare case-insensitively.
    func names(host other: String, port otherPort: Int?) -> Bool {
        guard host == other.lowercased() else { return false }
        guard let port else { return true }
        return port == otherPort
    }
}

/// Host-app TLS trust policy for the engine's outbound HTTP connections.
///
/// URLSession enforces system certificate trust, which the in-demuxer network
/// stacks this engine replaces never did. A media server fronted by a
/// self-signed or private-CA certificate therefore keeps working in a host
/// whose own API layer bypasses trust, while every engine fetch fails its
/// handshake before a byte is read and the open surfaces as bare invalid
/// data. The host opts in explicitly, and only per server: a certificate that
/// fails system trust is accepted when `allowUntrustedCertificates` is on AND
/// the challenge is for a host (and port) in `pinnedCertificates` AND the leaf
/// certificate's SHA-256 is the pinned one. Every other host, and every
/// challenge while the flag is off, keeps the system's default handling, so a
/// man in the middle cannot present a certificate of his own for the server or
/// for anything else the engine fetches (security review 2026-11-17, M2).
public enum EngineTLS {

    /// Allow the servers in `pinnedCertificates` to present a certificate that
    /// fails system trust. With no pins this accepts nothing beyond system
    /// trust. Read per challenge, so flipping it applies from the next
    /// connection without rebuilding sessions. Lock-guarded like `EngineLog.handler`.
    public static var allowUntrustedCertificates: Bool {
        get { lock.lock(); defer { lock.unlock() }; return _allowUntrusted }
        set { lock.lock(); _allowUntrusted = newValue; lock.unlock() }
    }

    /// The servers whose certificate is trusted by fingerprint while
    /// `allowUntrustedCertificates` is on. Read per challenge like the flag.
    public static var pinnedCertificates: [EngineTLSPin] {
        get { lock.lock(); defer { lock.unlock() }; return _pins }
        set { lock.lock(); _pins = newValue; lock.unlock() }
    }

    private static let lock = NSLock()
    nonisolated(unsafe) private static var _allowUntrusted = false
    nonisolated(unsafe) private static var _pins: [EngineTLSPin] = []

    /// Whether a URL names a server the host has pinned while the opt-in is on. The routing
    /// question the TLS proxy asks: only such a server needs the handshake moved onto a session
    /// this engine owns. An https URL without an explicit port is on 443.
    static func isPinnedHost(of url: URL) -> Bool {
        guard let host = url.host, !host.isEmpty else { return false }
        let port = url.port ?? (url.scheme?.lowercased() == "https" ? 443 : nil)
        lock.lock()
        defer { lock.unlock() }
        guard _allowUntrusted else { return false }
        return _pins.contains { $0.names(host: host, port: port) }
    }

    /// Lowercase hex SHA-256 of a certificate's DER encoding.
    static func sha256Hex(of certificate: SecCertificate) -> String {
        let der = SecCertificateCopyData(certificate) as Data
        return SHA256.hash(data: der).map { String(format: "%02x", $0) }.joined()
    }

    /// The pin half of a server-trust decision, asked only after system evaluation refused the
    /// trust: whether a leaf hashing to `leafSHA256`, presented for `host`:`port`, is accepted.
    /// Split out so the matrix is testable without a handshake.
    static func acceptsOnPin(host: String, port: Int?, leafSHA256: String?) -> Bool {
        guard let leafSHA256 else { return false }
        lock.lock()
        let allow = _allowUntrusted
        let pins = _pins
        lock.unlock()
        guard allow else { return false }
        return pins.contains { $0.names(host: host, port: port) && $0.sha256 == leafSHA256 }
    }

    /// Session-level delegate for the owned sessions that otherwise run
    /// without one (disc reader, HLS ingest readers, audio tap fetcher) and
    /// the fallback for tasks that missed a per-task delegate.
    static let sessionDelegate = SessionTrustDelegate()

    /// Single disposition shared by the session-level delegate and the
    /// per-task delegates in AVIOReader. Anything other than a server-trust
    /// challenge is left to default handling, so client certificates and HTTP
    /// auth behave exactly as before. A trust the system accepts gets default
    /// handling too; one it refuses is accepted only on a matching pin, and
    /// otherwise goes back to default handling, which fails it as usual.
    static func resolve(
        _ challenge: URLAuthenticationChallenge,
        completionHandler: (URLSession.AuthChallengeDisposition, URLCredential?) -> Void
    ) {
        let space = challenge.protectionSpace
        guard
            space.authenticationMethod == NSURLAuthenticationMethodServerTrust,
            let trust = space.serverTrust
        else {
            completionHandler(.performDefaultHandling, nil)
            return
        }
        if SecTrustEvaluateWithError(trust, nil) {
            completionHandler(.performDefaultHandling, nil)
            return
        }
        let leaf = (SecTrustCopyCertificateChain(trust) as? [SecCertificate])?.first
        let port: Int? = space.port > 0 ? space.port : nil
        if acceptsOnPin(host: space.host, port: port, leafSHA256: leaf.map(sha256Hex(of:))) {
            completionHandler(.useCredential, URLCredential(trust: trust))
        } else {
            completionHandler(.performDefaultHandling, nil)
        }
    }

    /// Also the redirect guard for those sessions: a hop that leaves the origin of the task's first
    /// request loses its credential headers (`RedirectHeaderPolicy`), so a media-server token never
    /// rides a 30x onto a CDN or object store. Everything else follows URLSession's default handling.
    final class SessionTrustDelegate: NSObject, URLSessionTaskDelegate, @unchecked Sendable {
        func urlSession(
            _ session: URLSession,
            didReceive challenge: URLAuthenticationChallenge,
            completionHandler: @escaping (URLSession.AuthChallengeDisposition, URLCredential?)
                -> Void
        ) {
            EngineTLS.resolve(challenge, completionHandler: completionHandler)
        }

        func urlSession(
            _ session: URLSession,
            task: URLSessionTask,
            willPerformHTTPRedirection response: HTTPURLResponse,
            newRequest request: URLRequest,
            completionHandler: @escaping (URLRequest?) -> Void
        ) {
            completionHandler(RedirectHeaderPolicy.strippingCredentials(
                request, unlessSameOriginAs: task.originalRequest?.url))
        }
    }
}
