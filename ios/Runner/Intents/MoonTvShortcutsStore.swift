import Foundation

/// One channel a viewer can ask for by name.
struct MoonTvChannelRecord: Codable, Hashable, Sendable {
    var id: String
    var name: String
    var number: String?
    var now: String?
    var serverId: String?
}

/// One recording, or the single thing "carry on watching" resumes.
struct MoonTvItemRecord: Codable, Hashable, Sendable {
    var id: String
    var name: String
    var subtitle: String?
    var serverId: String?
}

struct MoonTvSnapshot: Codable, Sendable {
    var version: Int
    var channels: [MoonTvChannelRecord]
    var recordings: [MoonTvItemRecord]
    var resume: MoonTvItemRecord?

    static let empty = MoonTvSnapshot(
        version: 1, channels: [], recordings: [], resume: nil)
}

/// The small local list of names a viewer can say, plus the handover of
/// whatever they asked for.
///
/// Two things make this work when the house has no internet. The list is kept
/// on disk, written the last time the app had its content loaded, so the names
/// resolve with nothing fetched. And the request itself is only ever an in-app
/// route, so acting on it needs the app and the household's own server, never
/// anybody else's.
///
/// A request can also arrive before the app's interface has started, which is
/// the ordinary case when a viewer asks for something while the app is closed.
/// It is held here until the interface says it is listening, and then handed
/// over.
final class MoonTvShortcutsStore: @unchecked Sendable {
    static let shared = MoonTvShortcutsStore()

    private let lock = NSLock()
    private var pending: String?
    private var deliver: ((String) -> Void)?
    private var cached: MoonTvSnapshot?

    private init() {}

    // MARK: - The published list

    private static var fileURL: URL? {
        guard
            let directory = try? FileManager.default.url(
                for: .applicationSupportDirectory, in: .userDomainMask,
                appropriateFor: nil, create: true)
        else { return nil }
        return directory.appendingPathComponent("moontv-shortcuts.json")
    }

    func write(_ snapshot: MoonTvSnapshot) {
        lock.lock()
        cached = snapshot
        lock.unlock()
        guard let url = Self.fileURL, let data = try? JSONEncoder().encode(snapshot) else {
            return
        }
        try? data.write(to: url, options: .atomic)
    }

    func clear() {
        writeTeams([])
        writeTeamRules([:])
        writeOnNow(text: nil, validUntil: nil)
        lock.lock()
        cached = MoonTvSnapshot.empty
        lock.unlock()
        guard let url = Self.fileURL else { return }
        try? FileManager.default.removeItem(at: url)
    }

    /// The published list, read from disk the first time it is needed. An
    /// absent or unreadable file is an empty list, never an error: a viewer who
    /// has not opened the app yet simply has nothing to ask for.
    var snapshot: MoonTvSnapshot {
        lock.lock()
        if let cached {
            lock.unlock()
            return cached
        }
        lock.unlock()

        guard let url = Self.fileURL,
            let data = try? Data(contentsOf: url),
            let decoded = try? JSONDecoder().decode(MoonTvSnapshot.self, from: data)
        else { return .empty }

        lock.lock()
        cached = decoded
        lock.unlock()
        return decoded
    }

    /// Drops the in-memory copy so the next read picks up what another part of
    /// the app wrote.
    func invalidate() {
        lock.lock()
        cached = nil
        lock.unlock()
    }

    // MARK: - Handing a request over

    /// Called when a viewer asks for something. Delivered straight away when
    /// the interface is up, held otherwise.
    func request(_ url: String) {
        lock.lock()
        let handler = deliver
        if handler == nil { pending = url }
        lock.unlock()
        handler?(url)
    }

    /// Registers the interface as ready, draining anything that arrived while
    /// it was starting.
    // MARK: - The household's followed teams (round 9, the owner 2026-10-31)

    /// For the one-breath phrase "Put on the <team> game on Moon TV": the
    /// team names the owner allowed into the published phrases. A file of their
    /// own, so the snapshot's format (and an older copy of it on disk) is
    /// left alone.
    private var cachedTeams: [String]?

    private static var teamsURL: URL? {
        guard
            let directory = try? FileManager.default.url(
                for: .applicationSupportDirectory, in: .userDomainMask,
                appropriateFor: nil, create: true)
        else { return nil }
        return directory.appendingPathComponent("moontv-teams.json")
    }

    func writeTeams(_ teams: [String]) {
        lock.lock()
        cachedTeams = teams
        lock.unlock()
        guard let url = Self.teamsURL else { return }
        if teams.isEmpty {
            try? FileManager.default.removeItem(at: url)
        } else if let data = try? JSONEncoder().encode(teams) {
            try? data.write(to: url, options: .atomic)
        }
    }

    /// Each followed team's Team rule id, by the name in [teams] (Siri
    /// revisit 2026-11-17, bug 1). The request then names the rule
    /// (`team-game?team=Riverside Lions&rule=<id>`) and the app keeps only that
    /// rule's games. Never in a phrase: the ids stay on the device.
    private var cachedTeamRules: [String: String]?

    private static var teamRulesURL: URL? {
        guard
            let directory = try? FileManager.default.url(
                for: .applicationSupportDirectory, in: .userDomainMask,
                appropriateFor: nil, create: true)
        else { return nil }
        return directory.appendingPathComponent("moontv-team-rules.json")
    }

    func writeTeamRules(_ rules: [String: String]) {
        lock.lock()
        cachedTeamRules = rules
        lock.unlock()
        guard let url = Self.teamRulesURL else { return }
        if rules.isEmpty {
            try? FileManager.default.removeItem(at: url)
        } else if let data = try? JSONEncoder().encode(rules) {
            try? data.write(to: url, options: .atomic)
        }
    }

    /// The Team rule id for [team] (a name from [teams]), when the app sent one.
    func ruleId(forTeam team: String) -> String? {
        lock.lock()
        if let cachedTeamRules {
            lock.unlock()
            return cachedTeamRules[team]
        }
        lock.unlock()
        let decoded: [String: String] = {
            guard let url = Self.teamRulesURL, let data = try? Data(contentsOf: url),
                let value = try? JSONDecoder().decode([String: String].self, from: data)
            else { return [:] }
            return value
        }()
        lock.lock()
        cachedTeamRules = decoded
        lock.unlock()
        return decoded[team]
    }

    var teams: [String] {
        lock.lock()
        if let cachedTeams {
            lock.unlock()
            return cachedTeams
        }
        lock.unlock()
        guard let url = Self.teamsURL, let data = try? Data(contentsOf: url),
            let decoded = try? JSONDecoder().decode([String].self, from: data)
        else { return [] }
        lock.lock()
        cachedTeams = decoded
        lock.unlock()
        return decoded
    }

    // MARK: - "What's on" said at once (round 10, 2026-11-01)

    /// The app's latest "on now" sentence and the moment it stops being
    /// true (the first listed programme's end, at most half an hour; the app
    /// works that out: voice_commands.dart onNowSentence). the owner's first try
    /// on the phone: "What's on Moon TV" opened the guide but the sentence
    /// did not come back in the ten seconds Siri waits on a cold start
    /// (engine, sign-in, a guide read). Kept on disk so a closed app can
    /// answer straight away; the guide still opens.
    private struct OnNow: Codable {
        var text: String
        var validUntil: Date
    }

    private var cachedOnNow: OnNow?
    private var onNowLoaded = false

    private static var onNowURL: URL? {
        guard
            let directory = try? FileManager.default.url(
                for: .applicationSupportDirectory, in: .userDomainMask,
                appropriateFor: nil, create: true)
        else { return nil }
        return directory.appendingPathComponent("moontv-onnow.json")
    }

    func writeOnNow(text: String?, validUntil: Date?) {
        let value: OnNow? = {
            guard let text, !text.isEmpty, let validUntil else { return nil }
            return OnNow(text: text, validUntil: validUntil)
        }()
        lock.lock()
        cachedOnNow = value
        onNowLoaded = true
        lock.unlock()
        guard let url = Self.onNowURL else { return }
        if let value, let data = try? JSONEncoder().encode(value) {
            try? data.write(to: url, options: .atomic)
        } else {
            try? FileManager.default.removeItem(at: url)
        }
    }

    /// The kept sentence while it is still true, else nil.
    func freshOnNow(now: Date = Date()) -> String? {
        lock.lock()
        if !onNowLoaded {
            onNowLoaded = true
            if let url = Self.onNowURL, let data = try? Data(contentsOf: url) {
                cachedOnNow = try? JSONDecoder().decode(OnNow.self, from: data)
            }
        }
        let value = cachedOnNow
        lock.unlock()
        guard let value, value.validUntil > now,
            value.validUntil.timeIntervalSince(now) <= 31 * 60
        else { return nil }
        return value.text
    }

    // MARK: - A request that waits for the app's answer (round 9)

    /// The one request waiting for its spoken answer: "what's on", "record",
    /// "put on the game" and "play CALM" are acted on by the app, which then
    /// says in a sentence what it did (or why it could not). At most one at a
    /// time: a second ask answers the first with nothing.
    private var waiter: (url: String, reply: MoonTvReply)?

    /// Hands [url] over like [request] and waits up to [timeout] seconds for
    /// the app's sentence. Nil when the app did not answer in time (it was
    /// still starting, or nobody is signed in): the intent then says a plain
    /// line of its own, and the app still acts once it is up.
    func ask(_ url: String, timeout: Double = 10) async -> String? {
        await withCheckedContinuation { (continuation: CheckedContinuation<String?, Never>) in
            let reply = MoonTvReply(continuation)
            lock.lock()
            let previous = waiter
            waiter = (url, reply)
            lock.unlock()
            previous?.reply.resume(nil)
            request(url)
            DispatchQueue.global().asyncAfter(deadline: .now() + timeout) {
                reply.resume(nil)
            }
        }
    }

    /// The app's sentence for [url] (from the live delivery's result, or from
    /// the app's `reply` call for a request it took from [takePending]).
    func answer(url: String, text: String?) {
        lock.lock()
        guard let current = waiter, current.url == url else {
            lock.unlock()
            return
        }
        waiter = nil
        lock.unlock()
        current.reply.resume(text)
    }

    func setDeliveryHandler(_ handler: ((String) -> Void)?) {
        lock.lock()
        deliver = handler
        let held = pending
        pending = nil
        lock.unlock()
        if let held, let handler { handler(held) }
    }

    func takePending() -> String? {
        lock.lock()
        defer {
            pending = nil
            lock.unlock()
        }
        return pending
    }

    // MARK: - Matching a spoken name

    /// Finds the entries whose name a viewer could plausibly have meant.
    ///
    /// Deliberately forgiving, because a name read back from speech rarely
    /// matches a channel's own spelling: case and punctuation are ignored, and
    /// a name that merely contains the words counts. Ordered so that a closer
    /// match wins.
    static func matches<T>(
        _ query: String,
        in items: [T],
        name: (T) -> String,
        alternate: (T) -> String? = { _ in nil }
    ) -> [T] {
        let needle = normalize(query)
        guard !needle.isEmpty else { return items }

        var exact: [T] = []
        var prefixed: [T] = []
        var contained: [T] = []

        for item in items {
            let candidates = [normalize(name(item)), alternate(item).map(normalize)]
                .compactMap { $0 }
                .filter { !$0.isEmpty }
            if candidates.contains(needle) {
                exact.append(item)
            } else if candidates.contains(where: { $0.hasPrefix(needle) }) {
                prefixed.append(item)
            } else if candidates.contains(where: { $0.contains(needle) }) {
                contained.append(item)
            }
        }
        return exact + prefixed + contained
    }

    private static func normalize(_ value: String) -> String {
        value
            .folding(options: [.diacriticInsensitive, .caseInsensitive], locale: nil)
            .components(separatedBy: CharacterSet.alphanumerics.inverted)
            .filter { !$0.isEmpty }
            .joined(separator: " ")
    }

    // MARK: - Request URLs

    static func channelURL(id: String) -> String {
        "moonfin://channel?id=\(escape(id))"
    }

    static func playURL(id: String, serverId: String?) -> String {
        var url = "moonfin://play?id=\(escape(id))"
        if let serverId, !serverId.isEmpty {
            url += "&serverId=\(escape(serverId))"
        }
        return url
    }

    static let guideURL = "moonfin://guide"
    /// Round 9 (Siri on the Apple TV and the phone): acted on by the app,
    /// which answers with a sentence (lib/data/services/voice_commands.dart).
    static let calmURL = "moonfin://calm"
    static let whatsOnURL = "moonfin://now"
    /// [rule]: the Team rule's id when the team is a followed one, so the app
    /// keeps only that rule's games (voice_commands.dart followedGamesFor).
    static func teamGameURL(team: String, rule: String? = nil) -> String {
        var url = "moonfin://team-game?team=\(escape(team))"
        if let rule, !rule.isEmpty {
            url += "&rule=\(escape(rule))"
        }
        return url
    }

    /// Phase B (MoonTvVideoSchema.swift): what the app could play for the
    /// words Siri heard, answered as a list (voice_commands.dart videoQuery).
    static func videoQueryURL(query: String) -> String {
        "moonfin://video-query?q=\(escape(query))"
    }
    static func recordURL(title: String) -> String {
        "moonfin://record?title=\(escape(title))"
    }
    static let recordingsURL = "moonfin://recordings"
    static let scheduledURL = "moonfin://scheduled"
    static let recordingManagerURL = "moonfin://recording-manager"

    private static func escape(_ value: String) -> String {
        value.addingPercentEncoding(withAllowedCharacters: .alphanumerics) ?? value
    }
}

extension MoonTvShortcutsStore {
    static func searchURL(query: String) -> String {
        "moonfin://search?q=\(query.addingPercentEncoding(withAllowedCharacters: .alphanumerics) ?? query)"
    }
}

/// Resumes a waiting ask exactly once: the app's answer and the timeout race,
/// and a continuation resumed twice is a crash.
final class MoonTvReply: @unchecked Sendable {
    private let lock = NSLock()
    private var continuation: CheckedContinuation<String?, Never>?

    init(_ continuation: CheckedContinuation<String?, Never>) {
        self.continuation = continuation
    }

    func resume(_ text: String?) {
        lock.lock()
        let pending = continuation
        continuation = nil
        lock.unlock()
        pending?.resume(returning: text)
    }
}
