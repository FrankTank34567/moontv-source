// SIRI IS ON IN THE HOUSEHOLD BUILDS ONLY (the owner, 2026-11-17, Phase A: "Yes, do
// Phase A"; off everywhere 2026-11-01 to 11-17). Everything in this file
// compiles only with the Swift condition MOONTV_SIRI, which only the household
// builds set: build-tvos.sh debug and profile (the gate's real and diag
// builds), and tool/ios_free_team/build_and_install.sh (and the gate's phone
// build). The App Store build (tool/app_store/archive.sh, build-tvos.sh
// release) never sets it, so it ships no App Intent, App Entity or App
// Shortcut and carries no App Intents metadata (its preflight refuses any).
//
// No Siri entitlement, no NSSiriUsageDescription and no Intents extension:
// App Intents and App Shortcuts need none of them. The round 10 media handler
// (INPlayMediaIntent) is gone: Apple's page says that intent is "Supported by:
// Siri Intents (audio only)", so a live TV app gets nothing from it
// (the server scripts the design notes).
//
// Phase B, the Video schema ("Watch the Lions game on Moon TV"), is in
// MoonTvVideoSchema.swift behind a second condition, MOONTV_SIRI_VIDEO, which
// no build sets until Xcode 27.3 is released.
#if MOONTV_SIRI
import AppIntents
import Foundation
import os

/// Every Siri arrival, as one "MTV-SIRI ..." line (2026-11-17), so a test of
/// a phrase can see whether it reached the app and which intent ran: in the
/// unified log (subsystem com.moontv.app, category siri; the request itself
/// private) and, on the Apple TV's profile builds, in the diagnostic report
/// through MoonTvLog.probe. The app's own side logs the same tag when it acts
/// (voice_shortcuts_service.dart dispatchRequest).
enum MoonTvSiriLog {
    static let logger = Logger(subsystem: "com.moontv.app", category: "siri")

    static func arrived<T>(_ intent: T.Type, _ request: String) {
        let name = String(describing: intent)
        let host = URL(string: request)?.host ?? "none"
        logger.log(
            "MTV-SIRI \(name, privacy: .public) -> \(host, privacy: .public) \(request, privacy: .private)")
        MoonTvLog.probe("MTV-SIRI \(name) -> \(request)")
    }
}

/// The handful of things a viewer actually does, offered by name so they can be
/// reached in one step instead of several.
///
/// Every one of these is a handover: it works out which in-app screen was
/// asked for and opens the app there. Nothing here fetches anything, so all of
/// it behaves the same whether or not the house has internet. What it opens
/// then needs the household's own server on the local network, exactly as
/// tapping the same thing by hand would.
///
/// The wording below is deliberately plain. These titles are what a viewer
/// sees in the Shortcuts app and hears read back, so they name outcomes and
/// avoid anything that has to be explained.

enum MoonTvIntentError: Swift.Error, CustomLocalizedStringResourceConvertible {
    case nothingToResume
    case noChannels
    case noRecordings

    var localizedStringResource: LocalizedStringResource {
        switch self {
        case .nothingToResume:
            return "There is nothing part way through to carry on with."
        case .noChannels:
            return "Open Moon TV once so it knows which channels you get."
        case .noRecordings:
            return "There are no recordings yet."
        }
    }
}

struct MoonTvWatchChannelIntent: AppIntent {
    static var title: LocalizedStringResource = "Watch a Channel"
    static var description = IntentDescription(
        "Turns on a channel by name, the same as picking it from the guide.")
    static var openAppWhenRun: Bool = true

    @Parameter(title: "Channel", requestValueDialog: "Which channel?")
    var channel: MoonTvChannelEntity

    init() {}

    init(channel: MoonTvChannelEntity) {
        self.channel = channel
    }

    func perform() async throws -> some IntentResult {
        let url = MoonTvShortcutsStore.channelURL(id: channel.id)
        MoonTvSiriLog.arrived(Self.self, url)
        MoonTvShortcutsStore.shared.request(url)
        return .result()
    }
}

struct MoonTvOpenGuideIntent: AppIntent {
    static var title: LocalizedStringResource = "Open the TV Guide"
    static var description = IntentDescription(
        "Opens the guide, showing what is on now and what is on later.")
    static var openAppWhenRun: Bool = true

    init() {}

    func perform() async throws -> some IntentResult {
        MoonTvSiriLog.arrived(Self.self, MoonTvShortcutsStore.guideURL)
        MoonTvShortcutsStore.shared.request(MoonTvShortcutsStore.guideURL)
        return .result()
    }
}

struct MoonTvShowRecordingsIntent: AppIntent {
    static var title: LocalizedStringResource = "Show My Recordings"
    static var description = IntentDescription(
        "Opens the list of programmes that have already been recorded.")
    static var openAppWhenRun: Bool = true

    init() {}

    func perform() async throws -> some IntentResult {
        MoonTvSiriLog.arrived(Self.self, MoonTvShortcutsStore.recordingsURL)
        MoonTvShortcutsStore.shared.request(MoonTvShortcutsStore.recordingsURL)
        return .result()
    }
}

struct MoonTvPlayRecordingIntent: AppIntent {
    static var title: LocalizedStringResource = "Play a Recording"
    static var description = IntentDescription(
        "Plays a recorded programme by name.")
    static var openAppWhenRun: Bool = true

    @Parameter(title: "Recording", requestValueDialog: "Which recording?")
    var recording: MoonTvRecordingEntity

    init() {}

    init(recording: MoonTvRecordingEntity) {
        self.recording = recording
    }

    func perform() async throws -> some IntentResult {
        let url = MoonTvShortcutsStore.playURL(id: recording.id, serverId: recording.serverId)
        MoonTvSiriLog.arrived(Self.self, url)
        MoonTvShortcutsStore.shared.request(url)
        return .result()
    }
}

struct MoonTvResumeIntent: AppIntent {
    static var title: LocalizedStringResource = "Carry On Watching"
    static var description = IntentDescription(
        "Picks up the last programme where it was left off.")
    static var openAppWhenRun: Bool = true

    init() {}

    func perform() async throws -> some IntentResult {
        guard let resume = MoonTvShortcutsStore.shared.snapshot.resume else {
            MoonTvSiriLog.arrived(Self.self, "nothing-to-resume")
            throw MoonTvIntentError.nothingToResume
        }
        let url = MoonTvShortcutsStore.playURL(id: resume.id, serverId: resume.serverId)
        MoonTvSiriLog.arrived(Self.self, url)
        MoonTvShortcutsStore.shared.request(url)
        return .result()
    }
}

struct MoonTvScheduledRecordingsIntent: AppIntent {
    static var title: LocalizedStringResource = "Show What Is Going to Record"
    static var description = IntentDescription(
        "Opens the list of programmes that are set to record.")
    static var openAppWhenRun: Bool = true

    init() {}

    func perform() async throws -> some IntentResult {
        MoonTvSiriLog.arrived(Self.self, MoonTvShortcutsStore.scheduledURL)
        MoonTvShortcutsStore.shared.request(MoonTvShortcutsStore.scheduledURL)
        return .result()
    }
}

struct MoonTvRecordingManagerIntent: AppIntent {
    static var title: LocalizedStringResource = "Open the Recording Manager"
    static var description = IntentDescription(
        "Opens the place where recordings are set up, changed and cancelled.")
    static var openAppWhenRun: Bool = true

    init() {}

    func perform() async throws -> some IntentResult {
        MoonTvSiriLog.arrived(Self.self, MoonTvShortcutsStore.recordingManagerURL)
        MoonTvShortcutsStore.shared.request(MoonTvShortcutsStore.recordingManagerURL)
        return .result()
    }
}

// MARK: - Said to Siri (round 9, 2026-10-31)
//
// the owner, 2026-10-31: "Siri, play CALM on Moon TV", "put on the Lions game",
// "record ...", "what's on now", on the Apple TV and the phone, for viewers
// who would rather speak than reach for the remote. Each is acted on by the
// app itself (lib/data/services/voice_commands.dart), through the same play,
// record and guide paths a button press takes, and the app answers with one
// sentence saying what it did or why it could not, which Siri reads out.
//
// The app opens for every one of them: what was asked for happens on the
// television, and the app is the only thing that can talk to the household's
// server.

struct MoonTvPlayCalmIntent: AppIntent {
    static var title: LocalizedStringResource = "Play CALM"
    static var description = IntentDescription(
        "Turns on CALM, the quiet music and nature channel.")
    static var openAppWhenRun: Bool = true

    init() {}

    func perform() async throws -> some IntentResult & ProvidesDialog {
        MoonTvSiriLog.arrived(Self.self, MoonTvShortcutsStore.calmURL)
        let answer = await MoonTvShortcutsStore.shared.ask(MoonTvShortcutsStore.calmURL)
        return .result(dialog: "\(answer ?? "Turning on CALM.")")
    }
}

struct MoonTvTeamGameIntent: AppIntent {
    static var title: LocalizedStringResource = "Put On the Game"
    static var description = IntentDescription(
        "Turns on a team's game that is on now, on whichever channel has it.")
    static var openAppWhenRun: Bool = true

    @Parameter(title: "Team", requestValueDialog: "Which team?")
    var team: String

    init() {}

    init(team: String) {
        self.team = team
    }

    func perform() async throws -> some IntentResult & ProvidesDialog {
        let url = MoonTvShortcutsStore.teamGameURL(team: team)
        MoonTvSiriLog.arrived(Self.self, url)
        let answer = await MoonTvShortcutsStore.shared.ask(url)
        return .result(dialog: "\(answer ?? "Looking for the \(team) game.")")
    }
}

/// "Put on the Lions game on Moon TV": the same request with a followed
/// team named in the phrase (the owner, 2026-10-31). A team that is not followed
/// still works through [MoonTvTeamGameIntent], which asks "Which team?".
struct MoonTvFollowedTeamGameIntent: AppIntent {
    static var title: LocalizedStringResource = "Put On a Team's Game"
    static var description = IntentDescription(
        "Turns on the game of a team the household follows, on whichever channel has it.")
    static var openAppWhenRun: Bool = true

    @Parameter(title: "Team", requestValueDialog: "Which team?")
    var team: MoonTvTeamEntity

    init() {}

    init(team: MoonTvTeamEntity) {
        self.team = team
    }

    func perform() async throws -> some IntentResult & ProvidesDialog {
        // The rule's id goes with its name (2026-11-17, bug 1): the app then
        // keeps only that rule's games, never another followed team's game
        // against this one.
        let store = MoonTvShortcutsStore.shared
        let url = MoonTvShortcutsStore.teamGameURL(
            team: team.id, rule: store.ruleId(forTeam: team.id))
        MoonTvSiriLog.arrived(Self.self, url)
        let answer = await store.ask(url)
        return .result(dialog: "\(answer ?? "Looking for the \(team.id) game.")")
    }
}

struct MoonTvRecordIntent: AppIntent {
    static var title: LocalizedStringResource = "Record a Show"
    static var description = IntentDescription(
        "Records the next showing of a program by name, the same as Record in the guide.")
    static var openAppWhenRun: Bool = true

    @Parameter(title: "Program", requestValueDialog: "What would you like to record?")
    var title: String

    init() {}

    init(title: String) {
        self.title = title
    }

    func perform() async throws -> some IntentResult & ProvidesDialog {
        let url = MoonTvShortcutsStore.recordURL(title: title)
        MoonTvSiriLog.arrived(Self.self, url)
        let answer = await MoonTvShortcutsStore.shared.ask(url)
        return .result(dialog: "\(answer ?? "Looking for \(title) in the guide.")")
    }
}

struct MoonTvWhatsOnIntent: AppIntent {
    static var title: LocalizedStringResource = "What's On Now"
    static var description = IntentDescription(
        "Says what is on now, and opens the guide.")
    static var openAppWhenRun: Bool = true

    init() {}

    func perform() async throws -> some IntentResult & ProvidesDialog {
        // Round 10: said at once from the app's last "on now" read while
        // that is still true (MoonTvShortcutsStore.freshOnNow), so a cold
        // start never runs out Siri's wait; the guide opens either way.
        MoonTvSiriLog.arrived(Self.self, MoonTvShortcutsStore.whatsOnURL)
        if let kept = MoonTvShortcutsStore.shared.freshOnNow() {
            MoonTvShortcutsStore.shared.request(MoonTvShortcutsStore.guideURL)
            return .result(dialog: "\(kept)")
        }
        let answer = await MoonTvShortcutsStore.shared.ask(MoonTvShortcutsStore.whatsOnURL)
        return .result(dialog: "\(answer ?? "Here is the guide.")")
    }
}

/// The ready-made phrases, so a viewer can just say them: no setting up in
/// Shortcuts first, and on the Apple TV there is no Shortcuts app at all.
///
/// PRIVACY, which is why this provider was taken out once and is back in
/// this shape. Apple's AppShortcutsProvider page: "Apple may extract
/// anonymized App Shortcuts data such as localized phrases, display
/// representation values, and the title and description of related
/// intents. Machine learning models use this data when training". Until
/// round 9 the provider offered the channel and recording intents, whose
/// display representations are names out of the household's own listings,
/// so it was removed under the owner's zero-tracking rule. Here EVERY PHRASE IS A
/// FIXED SENTENCE WITH NO PARAMETER IN IT (but one, below): what Apple can extract is these
/// words and the titles above, the same for every copy of the app. The team
/// and the programme are asked for by Siri afterwards ("Which team?") and
/// never become part of the shortcut's published data. The channel and
/// recording intents stay out of this list for the reason they were removed.
///
/// THE ONE EXCEPTION, the owner's decision 2026-10-31: "Put on the <team> game on
/// Moon TV" in one breath names a followed team in the phrase, so the
/// household's TEAM NAMES (public club names, from its Team rules) are in
/// what Apple can extract. Channel and recording names still are not.
///
/// ROUND 10 PHRASE SHAPES (2026-11-01). the owner's first try on the phone,
/// "Put on the Lions game on Moon TV", never reached the app: Siri's own
/// sports answer took it ("The Moon TV app doesn't support playing this
/// content directly ..."), the media domain's sentence for a request it
/// routed as media play. Phrases that lead with the app's name ("Moon TV
/// Lions game") stay out of that domain.
///
/// SHORT AND APP-NAME-FIRST (the owner 2026-11-17, Phase A). Each list now leads
/// with the app's name and keeps few, short shapes: the first is the one the
/// Shortcuts app and Siri's suggestions show, and the ones heard working on
/// 10-31 ("Play CALM on Moon TV", "What's on Moon TV") are kept. "Watch ..."
/// is left out on purpose: it is the Video schema's verb ("Watch the Lions
/// game on Moon TV", Phase B, MoonTvVideoSchema.swift), and an App Shortcut
/// phrase would compete with it. Only household builds carry any of this.
/// Which shape Siri prefers can only be heard: every arrival is logged
/// ("MTV-SIRI ...", MoonTvSiriLog).
///
/// On iOS the iOS 16 form of AppShortcut (no short title or symbol): the
/// phone app still runs on iOS 16 and the builder takes no availability
/// check. The Apple TV (tvOS 26) and the Mac (macOS 14) take the newer form.
struct MoonTvShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
#if os(iOS)
        AppShortcut(
            intent: MoonTvPlayCalmIntent(),
            phrases: [
                "\(.applicationName) CALM",
                "\(.applicationName) play CALM",
                "Play CALM on \(.applicationName)",
                "Turn on CALM in \(.applicationName)",
            ])
        AppShortcut(
            intent: MoonTvTeamGameIntent(),
            phrases: [
                "\(.applicationName) the game",
                "\(.applicationName) put on the game",
                "Put on the game on \(.applicationName)",
            ])
        AppShortcut(
            intent: MoonTvFollowedTeamGameIntent(),
            phrases: [
                "\(.applicationName) \(\.$team) game",
                "\(.applicationName) put on the \(\.$team) game",
                "Put on the \(\.$team) game on \(.applicationName)",
                "Tune \(.applicationName) to the \(\.$team) game",
            ])
        AppShortcut(
            intent: MoonTvRecordIntent(),
            phrases: [
                "\(.applicationName) record",
                "Record a show on \(.applicationName)",
            ])
        AppShortcut(
            intent: MoonTvWhatsOnIntent(),
            phrases: [
                "\(.applicationName) what's on",
                "What's on \(.applicationName)",
            ])
        AppShortcut(
            intent: MoonTvOpenGuideIntent(),
            phrases: [
                "\(.applicationName) guide",
                "Open the guide in \(.applicationName)",
            ])
#else
        AppShortcut(
            intent: MoonTvPlayCalmIntent(),
            phrases: [
                "\(.applicationName) CALM",
                "\(.applicationName) play CALM",
                "Play CALM on \(.applicationName)",
                "Turn on CALM in \(.applicationName)",
            ],
            shortTitle: "Play CALM",
            systemImageName: "leaf")
        AppShortcut(
            intent: MoonTvTeamGameIntent(),
            phrases: [
                "\(.applicationName) the game",
                "\(.applicationName) put on the game",
                "Put on the game on \(.applicationName)",
            ],
            shortTitle: "Put On the Game",
            systemImageName: "sportscourt")
        AppShortcut(
            intent: MoonTvFollowedTeamGameIntent(),
            phrases: [
                "\(.applicationName) \(\.$team) game",
                "\(.applicationName) put on the \(\.$team) game",
                "Put on the \(\.$team) game on \(.applicationName)",
                "Tune \(.applicationName) to the \(\.$team) game",
            ],
            shortTitle: "Put On a Team's Game",
            systemImageName: "sportscourt.fill")
        AppShortcut(
            intent: MoonTvRecordIntent(),
            phrases: [
                "\(.applicationName) record",
                "Record a show on \(.applicationName)",
            ],
            shortTitle: "Record a Show",
            systemImageName: "record.circle")
        AppShortcut(
            intent: MoonTvWhatsOnIntent(),
            phrases: [
                "\(.applicationName) what's on",
                "What's on \(.applicationName)",
            ],
            shortTitle: "What's On Now",
            systemImageName: "tv")
        AppShortcut(
            intent: MoonTvOpenGuideIntent(),
            phrases: [
                "\(.applicationName) guide",
                "Open the guide in \(.applicationName)",
            ],
            shortTitle: "Open the Guide",
            systemImageName: "list.bullet.rectangle")
#endif
    }
}

/// Searching the app by name.
///
/// Two versions of the same thing, for a reason. The plain one below works on
/// every version this app supports. The second is the same search declared in
/// the shape the system's own assistant understands, which only exists from
/// iPhone 18 and Mac 15 onwards, so it is additional rather than instead.
///
/// Both only ever open the app on its search results. The searching itself is
/// the app's own, against the household's own server.
struct MoonTvSearchIntent: AppIntent {
    static var title: LocalizedStringResource = "Search Moon TV"
    static var description = IntentDescription(
        "Opens Moon TV showing what it found for a word or a name.")
    static var openAppWhenRun: Bool = true

    @Parameter(title: "What to look for", requestValueDialog: "What shall I look for?")
    var text: String

    init() {}

    init(text: String) {
        self.text = text
    }

    func perform() async throws -> some IntentResult {
        let url = MoonTvShortcutsStore.searchURL(query: text)
        MoonTvSiriLog.arrived(Self.self, url)
        MoonTvShortcutsStore.shared.request(url)
        return .result()
    }
}

/// The same search, declared in the shape the system's own assistant knows how
/// to fill in, so "find the news in Moon TV" reaches the app's search rather
/// than a web page.
///
/// Gated on the newer iPhone and Mac releases because that is where this shape
/// exists at all. Below them the plain search above is still there, so nothing
/// is lost. Understanding the spoken request is the assistant's job and may
/// involve Apple; what happens afterwards is entirely the app's own search
/// against the household's own server.
#if !os(tvOS)
@available(iOS 18.0, macOS 15.0, *)
@AppIntent(schema: .system.search)
struct MoonTvAssistantSearchIntent: ShowInAppSearchResultsIntent {
    static let searchScopes: [StringSearchScope] = [.general]

    static var title: LocalizedStringResource = "Search Moon TV"
    static var description = IntentDescription(
        "Opens Moon TV showing what it found.")

    var criteria: StringSearchCriteria

    func perform() async throws -> some IntentResult {
        let url = MoonTvShortcutsStore.searchURL(query: criteria.term)
        MoonTvSiriLog.arrived(Self.self, url)
        MoonTvShortcutsStore.shared.request(url)
        return .result()
    }
}
#endif

// MARK: - Apple TV probes (Siri revisit 2026-11-17, Phase A)
//
// Two system intent shapes tvOS has had since 17.2, added to find out which
// requests Siri on the Apple TV hands to a third-party app at all; nobody,
// Apple included, documents that. Each logs its arrival (MoonTvSiriLog), so a
// test only has to read the report. Both are OS features, not chip features:
// the A12 box (tvOS 27.2.1) gets them exactly as the A19 does.
#if os(tvOS)
/// "Search Moon TV for Bill Murray": the plain search conformance (no
/// schema; the phone's schema version is iOS and Mac only).
/// https://developer.apple.com/documentation/appintents/showinappsearchresultsintent
struct MoonTvTvSearchIntent: ShowInAppSearchResultsIntent {
    static let searchScopes: [StringSearchScope] = [.general]

    static var title: LocalizedStringResource = "Search in Moon TV"
    static var description = IntentDescription(
        "Opens Moon TV showing what it found.")

    @Parameter(title: "What to look for")
    var criteria: StringSearchCriteria

    init() {}

    func perform() async throws -> some IntentResult {
        let url = MoonTvShortcutsStore.searchURL(query: criteria.term)
        MoonTvSiriLog.arrived(Self.self, url)
        MoonTvShortcutsStore.shared.request(url)
        return .result()
    }
}

/// "Play the Lions game in Moon TV": PlayVideoIntent "looks for videos based
/// on a search term, then plays the content". What was heard goes through the
/// same reading of spoken words as the rest (MoonTvSpokenRequest): CALM, a
/// followed team's game, else a search for it.
/// https://developer.apple.com/documentation/appintents/playvideointent
struct MoonTvPlayVideoProbeIntent: PlayVideoIntent {
    static let supportedCategories: [VideoCategory] = [.tv]

    static var title: LocalizedStringResource = "Play on Moon TV"
    static var description = IntentDescription(
        "Puts on what you ask for: CALM, your team's game, or a search for it.")

    @Parameter(title: "What to play")
    var term: String

    init() {}

    func perform() async throws -> some IntentResult & ProvidesDialog {
        let store = MoonTvShortcutsStore.shared
        let url = MoonTvSpokenRequest.url(
            for: term, teams: store.teams, channels: store.snapshot.channels)
            ?? MoonTvShortcutsStore.guideURL
        MoonTvSiriLog.arrived(Self.self, url)
        let answer = await store.ask(url)
        return .result(dialog: "\(answer ?? "Here is Moon TV.")")
    }
}
#endif

// MARK: - Spoken words to a request (round 10, 2026-11-01)

/// What a spoken "play ..." means in the app: the mapping the Apple TV's
/// PlayVideoIntent probe and Phase B's fallback use (round 10's media handler,
/// its first user, was removed 2026-11-17), the same on every platform.
enum MoonTvSpokenRequest {
    static func words(_ value: String) -> [String] {
        value
            .folding(options: [.diacriticInsensitive, .caseInsensitive], locale: nil)
            .replacingOccurrences(of: "'", with: "")
            .replacingOccurrences(of: "\u{2019}", with: "")
            .components(separatedBy: CharacterSet.alphanumerics.inverted)
            .filter { !$0.isEmpty }
    }

    private static func contains(_ haystack: [String], _ needle: [String]) -> Bool {
        guard !needle.isEmpty, needle.count <= haystack.count else { return false }
        for start in 0...(haystack.count - needle.count)
        where Array(haystack[start..<(start + needle.count)]) == needle {
            return true
        }
        return false
    }

    /// The `moonfin://` request for [spoken], given the household's [teams] and
    /// published [channels]. Nil only for nothing said.
    static func url(
        for spoken: String,
        teams: [String],
        channels: [MoonTvChannelRecord]
    ) -> String? {
        let said = words(spoken)
        guard !said.isEmpty else { return nil }
        if said.contains("calm") { return MoonTvShortcutsStore.calmURL }
        for team in teams {
            let names = [team] + MoonTvTeamEntity.spokenNames(team)
            if names.contains(where: { contains(said, words($0)) }) {
                return MoonTvShortcutsStore.teamGameURL(
                    team: team, rule: MoonTvShortcutsStore.shared.ruleId(forTeam: team))
            }
        }
        if said.contains("game") || said.contains("match") {
            let filler: Set<String> = [
                "the", "game", "match", "put", "on", "watch", "play", "tune", "to", "a",
            ]
            let team = said.filter { !filler.contains($0) }.joined(separator: " ")
            return team.isEmpty
                ? MoonTvShortcutsStore.guideURL
                : MoonTvShortcutsStore.teamGameURL(team: team)
        }
        let joined = said.joined(separator: " ")
        if let channel = MoonTvShortcutsStore.matches(
            joined, in: channels, name: { $0.name }, alternate: { $0.number }
        ).first {
            return MoonTvShortcutsStore.channelURL(id: channel.id)
        }
        return MoonTvShortcutsStore.searchURL(query: spoken)
    }

}

#endif  // MOONTV_SIRI
