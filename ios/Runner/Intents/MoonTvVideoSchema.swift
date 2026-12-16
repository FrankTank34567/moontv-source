// PHASE B: SIRI'S VIDEO SCHEMA ("Watch the Lions game on Moon TV").
//
// the owner, 2026-11-17: "Build the code it needs now, so it's ready when the non
// beta comes out." It compiles only with BOTH Swift conditions MOONTV_SIRI
// (the household builds, Phase A) and MOONTV_SIRI_VIDEO, which NO build sets
// yet: the installed Xcode 27.2 SDK has these symbols only in AppIntents.tbd
// and MediaIntents.tbd, not in its public interface, and the owner wants no betas.
// Until the switch is set this file is empty to the compiler, so today's
// builds are unchanged by it.
//
// Written against Apple's published 27.3 documentation (beta 2), read
// 2026-11-17:
//   - The Video domain, and its playback use-case group (playContent plus an
//     IntentValueQuery; "Xcode reports a build warning if your app supports
//     one without the other"):
//     https://developer.apple.com/documentation/appintents/app-schema-domain-video
//   - playContent ("Watch the Inter Miami match"), iOS/tvOS 27.3 beta:
//     https://developer.apple.com/documentation/appintents/appschema/videointent/playcontent
//   - freeformVideo, its properties and template:
//     https://developer.apple.com/documentation/appintents/appschema/videoentity/freeformvideo
//   - videoContentType (.shortForm, .longForm, .live):
//     https://developer.apple.com/documentation/appintents/appschema/videoenum/videocontenttype
//   - contentCreator and image, which freeformVideo's creator and images need:
//     https://developer.apple.com/documentation/appintents/appschema/videoentity/contentcreator
//     https://developer.apple.com/documentation/appintents/appschema/videoentity/image
//     https://developer.apple.com/documentation/appintents/appschema/videoenum/imagetype
//   - VideoSearch and its Criteria (.searchQuery, .unspecified, .urls), the
//     query's input, Media Intents framework, 27.3 beta:
//     https://developer.apple.com/documentation/mediaintents/videosearch
//     https://developer.apple.com/documentation/mediaintents/videosearch/criteria-swift.enum
//   - IntentValueQuery (values(for:)), tvOS 26+:
//     https://developer.apple.com/documentation/appintents/intentvaluequery
//   - The extension-of-the-default-query shape is the one Apple shows for
//     audio ("extend your entity query to conform to the IntentValueQuery
//     protocol"):
//     https://developer.apple.com/documentation/mediaintents/responding-to-audio-search-and-playback-requests
//   - tvOS 27.3 beta 2 release notes: "The Video schema domain is now
//     available for apps to integrate with Siri AI on tvOS, iOS, macOS, and
//     visionOS. (189805051)":
//     https://developer.apple.com/documentation/tvos-release-notes/tvos-27_3-release-notes
//
// THE SWITCH-ON STEPS are in the server scripts the design notes,
// "Phase B switch-on": install the released Xcode 27.3, add MOONTV_SIRI_VIDEO
// next to MOONTV_SIRI in the household builds, build, fix what the real SDK
// says, test. Expect small compile fixes: this was written to the pages, not
// against a compiler.
//
// HOW IT WORKS. Siri hears "Watch the Lions game on Moon TV" and asks the
// query (values(for:)) for content matching "the Lions game". The query asks
// the app (`moonfin://video-query?q=...`; voice_commands.dart videoQuery,
// tested in test/data/services/voice_commands_test.dart), which answers with
// a short list: CALM, a followed team's game (its Team rule named), sports on
// now by title (never a replay), channels by name. Each entity's id IS the
// `moonfin://` request that plays it, so when Siri then runs playContent the
// intent only hands that request over, through the same tune and team paths
// as every other request. If the app does not answer in time (a cold start),
// the native reading of the words answers instead (MoonTvSpokenRequest).
//
// Shared by iOS and tvOS (the tvOS Runner builds ../ios/Runner/Intents). Both
// Apple TVs: Siri AI is on the A12 too, through the household's iPhone, and
// nothing here depends on the chip; it is gated on the OS version only.
//
// PRIVACY (open question 4 in the plan): what the query returns for one
// request, a game's title and its channel, goes to Siri on the device or to
// Private Cloud Compute and is not stored. No entity is donated or indexed.
#if MOONTV_SIRI && MOONTV_SIRI_VIDEO
import AppIntents
import Foundation
import MediaIntents

// MARK: - Enum schemas

@available(iOS 27.3, tvOS 27.3, macOS 27.3, *)
@AppEnum(schema: .video.videoContentType)
enum MoonTvVideoContentType: String {
    case shortForm
    case longForm
    case live

    static let caseDisplayRepresentations: [Self: DisplayRepresentation] = [
        .shortForm: "Short",
        .longForm: "Long",
        .live: "Live",
    ]
}

@available(iOS 27.3, tvOS 27.3, macOS 27.3, *)
@AppEnum(schema: .video.imageType)
enum MoonTvVideoImageType: String {
    case standardPoster
    case widePoster
    case hero
    case headshot
    case logo

    static let caseDisplayRepresentations: [Self: DisplayRepresentation] = [
        .standardPoster: "Poster",
        .widePoster: "Wide Poster",
        .hero: "Picture",
        .headshot: "Portrait",
        .logo: "Logo",
    ]
}

// MARK: - Entity schemas freeformVideo needs

/// freeformVideo's `images` and the creator's are of this type. Moon TV sends
/// none: a picture would mean a URL on the household's server, which Siri
/// cannot reach, and nothing here needs one.
@available(iOS 27.3, tvOS 27.3, macOS 27.3, *)
@AppEntity(schema: .video.image)
struct MoonTvVideoImage {
    static let defaultQuery = MoonTvVideoImageQuery()

    let id: String

    var url: URL

    var type: MoonTvVideoImageType

    var width: Int?

    var height: Int?

    var displayRepresentation: DisplayRepresentation {
        DisplayRepresentation(title: "Picture")
    }

    struct MoonTvVideoImageQuery: EntityQuery {
        func entities(for identifiers: [MoonTvVideoImage.ID]) async throws -> [MoonTvVideoImage] {
            []
        }
    }
}

/// The channel a programme is on, as freeformVideo's `creator`.
@available(iOS 27.3, tvOS 27.3, macOS 27.3, *)
@AppEntity(schema: .video.contentCreator)
struct MoonTvVideoChannel {
    static let defaultQuery = MoonTvVideoChannelQuery()

    let id: String

    var name: String

    var channelName: String?

    var images: [MoonTvVideoImage]

    var displayRepresentation: DisplayRepresentation {
        DisplayRepresentation(title: "\(name)")
    }

    init(name: String) {
        id = name
        self.name = name
        channelName = name
        images = []
    }

    struct MoonTvVideoChannelQuery: EntityQuery {
        func entities(for identifiers: [MoonTvVideoChannel.ID]) async throws -> [MoonTvVideoChannel] {
            identifiers.map(MoonTvVideoChannel.init(name:))
        }
    }
}

// MARK: - What Siri can play

/// One thing on Moon TV Siri can play: CALM, a team's game, a sports programme
/// on now, a channel. Its id is the `moonfin://` request that plays it.
@available(iOS 27.3, tvOS 27.3, macOS 27.3, *)
@AppEntity(schema: .video.freeformVideo)
struct MoonTvLiveVideo {
    static let defaultQuery = MoonTvLiveVideoQuery()

    let id: String

    var title: String

    var creator: MoonTvVideoChannel?

    var images: [MoonTvVideoImage]

    var url: URL?

    var collaborators: [MoonTvVideoChannel]

    var tags: [String]

    var description: String?

    var contentType: MoonTvVideoContentType

    var viewCount: Int?

    var releaseDate: Date?

    var duration: Duration?

    var isExplicitContent: Bool

    var displayRepresentation: DisplayRepresentation {
        if let channel = creator?.name, !channel.isEmpty {
            return DisplayRepresentation(title: "\(title)", subtitle: "\(channel)")
        }
        return DisplayRepresentation(title: "\(title)")
    }

    init(request: String, title: String, channel: String?) {
        id = request
        self.title = title
        creator = channel.map(MoonTvVideoChannel.init(name:))
        images = []
        url = nil
        collaborators = []
        tags = []
        description = nil
        // Every Moon TV offer is the TV as it airs. A game that has not
        // started is still .live: playing it says when it starts (the app's
        // answer carries "live": false for it, kept for the day Siri can
        // show the difference).
        contentType = .live
        viewCount = nil
        releaseDate = nil
        duration = nil
        isExplicitContent = false
    }
}

/// The ids Siri hands back are our own requests; anything else is refused so
/// a stray id can never become an arbitrary in-app route.
enum MoonTvVideoRequest {
    static let playableHosts: Set<String> = ["calm", "team-game", "channel"]

    static func isPlayable(_ request: String) -> Bool {
        guard let url = URL(string: request), url.scheme == "moonfin",
            let host = url.host
        else { return false }
        return playableHosts.contains(host)
    }
}

/// What the app answered for the last question, so Siri's follow-up lookup by
/// id (entities(for:)) keeps the titles.
final class MoonTvVideoCandidates: @unchecked Sendable {
    static let shared = MoonTvVideoCandidates()

    private let lock = NSLock()
    private var titles: [String: (title: String, channel: String?)] = [:]

    /// One row of the app's answer (voice_commands.dart VideoCandidate.toJson).
    struct Row: Decodable {
        var request: String
        var title: String
        var subtitle: String?
        var live: Bool?
    }

    func remember(_ rows: [Row]) {
        lock.lock()
        titles = [:]
        for row in rows {
            titles[row.request] = (row.title, row.subtitle)
        }
        lock.unlock()
    }

    @available(iOS 27.3, tvOS 27.3, macOS 27.3, *)
    func entity(for request: String) -> MoonTvLiveVideo? {
        guard MoonTvVideoRequest.isPlayable(request) else { return nil }
        lock.lock()
        let known = titles[request]
        lock.unlock()
        return MoonTvLiveVideo(
            request: request, title: known?.title ?? "Moon TV", channel: known?.channel)
    }

    /// The app's answer for [spoken], else the native reading of the words
    /// when the app did not answer in time.
    @available(iOS 27.3, tvOS 27.3, macOS 27.3, *)
    func find(_ spoken: String) async -> [MoonTvLiveVideo] {
        let store = MoonTvShortcutsStore.shared
        let question = MoonTvShortcutsStore.videoQueryURL(query: spoken)
        MoonTvSiriLog.arrived(MoonTvLiveVideoQuery.self, question)
        if let answer = await store.ask(question, timeout: 8),
            let data = answer.data(using: .utf8),
            let rows = try? JSONDecoder().decode([Row].self, from: data)
        {
            let playable = rows.filter { MoonTvVideoRequest.isPlayable($0.request) }
            remember(playable)
            return playable.map {
                MoonTvLiveVideo(request: $0.request, title: $0.title, channel: $0.subtitle)
            }
        }
        guard
            let request = MoonTvSpokenRequest.url(
                for: spoken, teams: store.teams, channels: store.snapshot.channels),
            MoonTvVideoRequest.isPlayable(request)
        else { return [] }
        return [MoonTvLiveVideo(request: request, title: spoken, channel: nil)]
    }
}

@available(iOS 27.3, tvOS 27.3, macOS 27.3, *)
struct MoonTvLiveVideoQuery: EntityQuery {
    func entities(for identifiers: [MoonTvLiveVideo.ID]) async throws -> [MoonTvLiveVideo] {
        identifiers.compactMap { MoonTvVideoCandidates.shared.entity(for: $0) }
    }
}

/// The other half of the playback use-case group: Siri's video search,
/// answered from the household's own guide and followed teams.
@available(iOS 27.3, tvOS 27.3, macOS 27.3, *)
extension MoonTvLiveVideoQuery: IntentValueQuery {
    func values(for videoSearch: VideoSearch) async throws -> [MoonTvLiveVideo] {
        switch videoSearch.criteria {
        case .searchQuery(let query):
            return await MoonTvVideoCandidates.shared.find(query)
        case .unspecified:
            // "Play something on Moon TV": nothing is guessed at.
            return []
        case .urls:
            // Links to another service's content: never ours.
            return []
        @unknown default:
            return []
        }
    }
}

// MARK: - The play intent

/// playContent's content parameter: the cases Moon TV supports. Only
/// freeformVideo: a live channel, game or CALM is not a movie or an episode
/// ("Keep the cases that your app supports and remove the rest").
@available(iOS 27.3, tvOS 27.3, macOS 27.3, *)
@UnionValue
enum MoonTvVideoContent {
    case freeformVideo(MoonTvLiveVideo)
}

/// "Watch the Lions game on Moon TV", "Play CALM on Moon TV": plays what the
/// query found, through the same request every other path uses.
@available(iOS 27.3, tvOS 27.3, macOS 27.3, *)
@AppIntent(schema: .video.playContent)
struct MoonTvPlayContentIntent {
    var content: MoonTvVideoContent

    func perform() async throws -> some IntentResult {
        switch content {
        case .freeformVideo(let video):
            MoonTvSiriLog.arrived(Self.self, video.id)
            guard MoonTvVideoRequest.isPlayable(video.id) else { return .result() }
            // The app acts (tunes, or says when a game starts) and its
            // sentence is logged with the request (voice_shortcuts_service).
            _ = await MoonTvShortcutsStore.shared.ask(video.id)
        }
        return .result()
    }
}
#endif  // MOONTV_SIRI && MOONTV_SIRI_VIDEO
