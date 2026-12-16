import Foundation

/// Takes credentials and stable identifiers out of diagnostic text before it leaves the engine
/// (privacy audit 2026-11-15).
///
/// Every engine line goes through `EngineLog`, which writes it to the unified log with `.public`
/// privacy (so Console, `log collect` and a sysdiagnose show it whole) and hands it to the host's
/// handler (an in-app overlay, a host's own log file or report). Lines routinely carry a source URL:
/// `load url=`, AVFoundation's error and access log `uri=`, an `NSError`'s `NSErrorFailingURLKey`, the
/// percent-encoded origin inside a loopback proxy URL. A Jellyfin stream URL carries the account's
/// `api_key` and the install's `DeviceId`. `EngineLog` runs every line through `redact(_:)` at the one
/// place both sinks are fed, so no call site has to remember, and FFmpeg's own lines (`FFmpegLogBridge`)
/// are covered with the rest. `publishError` runs the published failure text through it too.
///
/// What goes, replaced by `placeholder`:
/// - the value of a query item whose name is a credential or an identifier (`api_key`, `ApiKey`,
///   `token`, `access_token`, `X-Emby-Token`, `password`, `pw`, `signature`, `X-Amz-Credential`,
///   `DeviceId`, `UserId`, `username` ...), plain or percent-encoded inside another URL;
/// - the userinfo of a URL (`http://user:pass@host` -> `http://REDACTED@host`), plain or encoded;
/// - the value of a credential header written out as `Name: value` or as a dictionary entry
///   (`Authorization`, `X-Emby-Authorization`, `X-Emby-Token`, `X-MediaBrowser-Token`, `Cookie`, ...);
/// - `Token=` / `Pw=` / `Password=` parameters of a MediaBrowser authorization value, and a
///   `Bearer` / `Basic` credential;
/// - the session token of the engine's own HLS servers, replaced by `<token>` rather than the
///   placeholder: the 32 hex characters that are the first path component of a URL with an explicit
///   port (`http://127.0.0.1:51234/<token>/master.m3u8`, the AirPlay LAN form of it), or that follow
///   `/aether-tls-proxy/` (security review 2026-11-17, L4).
///
/// What stays: scheme, host, port, path and every other query item, so a line still says which server
/// and which item it is about.
public enum LogRedactor {

    public static let placeholder = "REDACTED"

    /// `text` with every credential and identifier above replaced by `placeholder`. Lines that cannot
    /// hold one are returned untouched without running an expression.
    public static func redact(_ text: String) -> String {
        guard !text.isEmpty else { return text }
        var out = text
        if mayHoldQueryItem(out) { out = redactQueryItems(out) }
        if out.contains("@") || containsCI(out, "%40") { out = redactUserinfo(out) }
        if mayHoldHeader(out) { out = redactHeaders(out) }
        if mayHoldAuthParameter(out) { out = redactAuthParameters(out) }
        if containsCI(out, "bearer") || containsCI(out, "basic") { out = redactAuthSchemes(out) }
        if out.contains("://") || out.contains("/aether-tls-proxy/") { out = redactServerTokens(out) }
        return out
    }

    // MARK: - Engine server session tokens

    private static let serverToken = try! NSRegularExpression(
        pattern: #"(?i)(\b[a-z][a-z0-9+.\-]*://[^/\s"'<>?#@]+:[0-9]+/|/aether-tls-proxy/)[0-9a-f]{32}(?=[/?#\s"'<>)\]]|$)"#)

    private static func redactServerTokens(_ s: String) -> String {
        serverToken.stringByReplacingMatches(
            in: s, range: NSRange(s.startIndex..., in: s), withTemplate: "$1<token>")
    }

    // MARK: - Query items

    /// Name fragments that make a query item secret or identifying. Matched against the decoded,
    /// lowercased name with `-` and `.` read as `_`, so `X-Emby-Token`, `x.amz.signature` and
    /// `api%5Fkey` all land.
    private static let sensitiveNameFragments: [String] = [
        "token", "key", "secret", "password", "passwd", "pwd", "auth", "sig", "credential",
        "deviceid", "device_id", "user", "hdnts", "hdntl", "session_id",
    ]
    private static let sensitiveExactNames: Set<String> = ["pw", "pass", "st", "hmac", "policy"]

    static func isSensitiveQueryName(_ rawName: String) -> Bool {
        let decoded = (rawName.removingPercentEncoding ?? rawName).lowercased()
            .replacingOccurrences(of: "-", with: "_")
            .replacingOccurrences(of: ".", with: "_")
        if sensitiveExactNames.contains(decoded) { return true }
        return sensitiveNameFragments.contains { decoded.contains($0) }
    }

    /// `?name=value` / `&name=value`, or the same percent-encoded inside another URL's query
    /// (`%3Fapi%5Fkey%3D...%26`). The value runs to the next item, fragment, quote, bracket, comma or space,
    /// and stops at a `?` / `%3F` / `%3D` too: matches cannot overlap, so a value that swallowed a nested
    /// URL's query (`?origin=https%3A...%3Fapi%5Fkey%3D...`) would hide that query's own items.
    private static let queryItem = try! NSRegularExpression(
        pattern: #"(?:[?&;]|%3[Ff]|%26)((?:[A-Za-z0-9_.\-]|%5[Ff]|%2[DdEe])+)(?:=|%3[Dd])((?:[^?&#\s"'<>\\)\]},%]|%(?!26|23|2[Cc]|3[Ff]|3[Dd])[0-9A-Fa-f]{2})*)"#)

    private static func mayHoldQueryItem(_ s: String) -> Bool {
        (s.contains("=") || containsCI(s, "%3D"))
            && (s.contains("?") || s.contains("&") || s.contains(";") || containsCI(s, "%3F") || s.contains("%26"))
    }

    private static func redactQueryItems(_ s: String) -> String {
        replace(queryItem, in: s) { match, ns in
            let name = ns.substring(with: match.range(at: 1))
            guard isSensitiveQueryName(name), match.range(at: 2).length > 0 else { return nil }
            return [(match.range(at: 2), placeholder)]
        }
    }

    // MARK: - Userinfo

    private static let userinfo = try! NSRegularExpression(
        pattern: #"(?i)\b([a-z][a-z0-9+.\-]*://)[^/?#\s@"'<>]+@"#)
    private static let encodedUserinfo = try! NSRegularExpression(
        pattern: #"(?i)(%3A%2F%2F)(?:[^%/?#\s&@"'<>]|%(?!2F|3F|23|40)[0-9A-F]{2})+%40"#)

    private static func redactUserinfo(_ s: String) -> String {
        var out = userinfo.stringByReplacingMatches(
            in: s, range: NSRange(s.startIndex..., in: s), withTemplate: "$1\(placeholder)@")
        out = encodedUserinfo.stringByReplacingMatches(
            in: out, range: NSRange(out.startIndex..., in: out), withTemplate: "$1\(placeholder)%40")
        return out
    }

    // MARK: - Headers

    /// `Authorization: value` to the end of the line, or `"Authorization": "value"` as a Swift or
    /// JSON dictionary prints it (escaped quotes inside the value respected).
    private static let header = try! NSRegularExpression(
        pattern: #"(?i)(?<![A-Za-z0-9_\-])("?)(proxy-authorization|x-emby-authorization|authorization|x-emby-token|x-mediabrowser-token|x-plex-token|x-api-key|x-auth-token|x-access-token|set-cookie|cookie)\1(\s*:\s*)("(?:[^"\\]|\\.)*"|[^\r\n]+)"#)

    private static func mayHoldHeader(_ s: String) -> Bool {
        s.contains(":") && (containsCI(s, "auth") || containsCI(s, "token") || containsCI(s, "cookie")
            || containsCI(s, "api-key"))
    }

    private static func redactHeaders(_ s: String) -> String {
        replace(header, in: s) { match, ns in
            let value = ns.substring(with: match.range(at: 4))
            let quoted = value.hasPrefix("\"")
            return [(match.range(at: 4), quoted ? "\"\(placeholder)\"" : placeholder)]
        }
    }

    // MARK: - Authorization parameters

    /// `Token="..."` / `Token=\"...\"` / `token=...` / `DeviceId="..."` outside a query: the MediaBrowser /
    /// Emby authorization value, and the same keys in free text. Bounded on the left so `sessionToken`-style
    /// engine words are only caught when they really end in token.
    private static let authParameter = try! NSRegularExpression(
        pattern: #"(?i)(?<![A-Za-z0-9_\-])([A-Za-z0-9_\-]*(?:token|api_?key|password|passwd|secret|deviceid)|pw)(\s*=\s*)(\\?"[^"\\]*\\?"|[^\s,&"'\\;)\]}]+)"#)

    private static func mayHoldAuthParameter(_ s: String) -> Bool {
        s.contains("=") && (containsCI(s, "token") || containsCI(s, "pw") || containsCI(s, "pass")
            || containsCI(s, "secret") || containsCI(s, "key") || containsCI(s, "deviceid"))
    }

    private static func redactAuthParameters(_ s: String) -> String {
        replace(authParameter, in: s) { match, ns in
            let value = ns.substring(with: match.range(at: 3))
            if value == placeholder || value == "\"\(placeholder)\"" || value == "\\\"\(placeholder)\\\"" {
                return nil
            }
            let replacement: String
            if value.hasPrefix("\\\"") {
                replacement = "\\\"\(placeholder)\\\""
            } else if value.hasPrefix("\"") {
                replacement = "\"\(placeholder)\""
            } else {
                replacement = placeholder
            }
            return [(match.range(at: 3), replacement)]
        }
    }

    // MARK: - Bearer / Basic

    private static let authScheme = try! NSRegularExpression(
        pattern: #"(?i)\b(bearer|basic)(\s+)([A-Za-z0-9._~+/\-]{8,}=*)"#)

    private static func redactAuthSchemes(_ s: String) -> String {
        replace(authScheme, in: s) { match, ns in
            let value = ns.substring(with: match.range(at: 3))
            guard value != placeholder else { return nil }
            // `Basic` is also an English word ("basic profile"); its credential is base64, which
            // carries a digit, a `+`, a `/` or padding. `Bearer` is not prose and needs no such test.
            if ns.substring(with: match.range(at: 1)).lowercased() == "basic",
               value.rangeOfCharacter(from: CharacterSet(charactersIn: "0123456789+/=")) == nil {
                return nil
            }
            return [(match.range(at: 3), placeholder)]
        }
    }

    // MARK: - Helpers

    private static func containsCI(_ s: String, _ needle: String) -> Bool {
        s.range(of: needle, options: .caseInsensitive) != nil
    }

    /// Applies the replacements `transform` asks for (ranges in the original string), back to front so
    /// earlier ranges stay valid. A nil from `transform` leaves that match alone.
    private static func replace(
        _ regex: NSRegularExpression,
        in s: String,
        _ transform: (NSTextCheckingResult, NSString) -> [(NSRange, String)]?
    ) -> String {
        let ns = s as NSString
        let matches = regex.matches(in: s, range: NSRange(location: 0, length: ns.length))
        guard !matches.isEmpty else { return s }
        var edits: [(NSRange, String)] = []
        for match in matches {
            if let more = transform(match, ns) { edits.append(contentsOf: more) }
        }
        guard !edits.isEmpty else { return s }
        let out = NSMutableString(string: s)
        for (range, replacement) in edits.sorted(by: { $0.0.location > $1.0.location }) {
            out.replaceCharacters(in: range, with: replacement)
        }
        return out as String
    }
}
