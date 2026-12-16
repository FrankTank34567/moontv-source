// SIRI IS ON IN THE HOUSEHOLD BUILDS ONLY (the owner, 2026-11-17, Phase A).
// Everything in this file compiles only with the Swift condition MOONTV_SIRI,
// which only the household builds set (build-tvos.sh profile,
// tool/ios_free_team/build_and_install.sh). The App Store build never does, so
// it ships no App Intent, App Entity or App Shortcut and carries no App
// Intents metadata. See the top of MoonTvIntents.swift.
#if MOONTV_SIRI
import AppIntents
import Foundation

/// A channel the viewer can name.
///
/// Everything needed to recognise a name is already on the device, written the
/// last time the app loaded its content, so this resolves with no connection
/// of any kind. An empty list is the normal state before the app has ever been
/// opened and signed in, and it produces "no channels" rather than a failure.
struct MoonTvChannelEntity: AppEntity {
    var id: String
    var name: String
    var number: String?
    var now: String?
    var serverId: String?

    static var typeDisplayRepresentation: TypeDisplayRepresentation {
        TypeDisplayRepresentation(name: "Channel")
    }

    var displayRepresentation: DisplayRepresentation {
        var title = name
        if let number, !number.isEmpty {
            title = "\(number) \(name)"
        }
        if let now, !now.isEmpty {
            return DisplayRepresentation(title: "\(title)", subtitle: "\(now)")
        }
        return DisplayRepresentation(title: "\(title)")
    }

    static var defaultQuery = MoonTvChannelQuery()

    init(record: MoonTvChannelRecord) {
        id = record.id
        name = record.name
        number = record.number
        now = record.now
        serverId = record.serverId
    }
}

struct MoonTvChannelQuery: EntityStringQuery {
    func entities(for identifiers: [String]) async throws -> [MoonTvChannelEntity] {
        let wanted = Set(identifiers)
        return MoonTvShortcutsStore.shared.snapshot.channels
            .filter { wanted.contains($0.id) }
            .map(MoonTvChannelEntity.init(record:))
    }

    func entities(matching string: String) async throws -> [MoonTvChannelEntity] {
        let channels = MoonTvShortcutsStore.shared.snapshot.channels
        return MoonTvShortcutsStore.matches(
            string, in: channels, name: { $0.name }, alternate: { $0.number }
        ).map(MoonTvChannelEntity.init(record:))
    }

    func suggestedEntities() async throws -> [MoonTvChannelEntity] {
        MoonTvShortcutsStore.shared.snapshot.channels
            .prefix(20)
            .map(MoonTvChannelEntity.init(record:))
    }
}

/// A recording the viewer can name.
struct MoonTvRecordingEntity: AppEntity {
    var id: String
    var name: String
    var subtitle: String?
    var serverId: String?

    static var typeDisplayRepresentation: TypeDisplayRepresentation {
        TypeDisplayRepresentation(name: "Recording")
    }

    var displayRepresentation: DisplayRepresentation {
        if let subtitle, !subtitle.isEmpty {
            return DisplayRepresentation(title: "\(name)", subtitle: "\(subtitle)")
        }
        return DisplayRepresentation(title: "\(name)")
    }

    static var defaultQuery = MoonTvRecordingQuery()

    init(record: MoonTvItemRecord) {
        id = record.id
        name = record.name
        subtitle = record.subtitle
        serverId = record.serverId
    }
}

struct MoonTvRecordingQuery: EntityStringQuery {
    func entities(for identifiers: [String]) async throws -> [MoonTvRecordingEntity] {
        let wanted = Set(identifiers)
        return MoonTvShortcutsStore.shared.snapshot.recordings
            .filter { wanted.contains($0.id) }
            .map(MoonTvRecordingEntity.init(record:))
    }

    func entities(matching string: String) async throws -> [MoonTvRecordingEntity] {
        let recordings = MoonTvShortcutsStore.shared.snapshot.recordings
        return MoonTvShortcutsStore.matches(
            string, in: recordings, name: { $0.name }, alternate: { $0.subtitle }
        ).map(MoonTvRecordingEntity.init(record:))
    }

    func suggestedEntities() async throws -> [MoonTvRecordingEntity] {
        MoonTvShortcutsStore.shared.snapshot.recordings
            .prefix(20)
            .map(MoonTvRecordingEntity.init(record:))
    }
}

/// A team the household follows (its Team rules on the server), for the
/// one-breath phrase "Put on the Lions game on Moon TV". the owner, 2026-10-31:
/// team names may be in the published phrases. The id is the rule's full
/// name ("Riverside Lions"); what people say ("Lions", "Red Wings") is a
/// synonym, from iOS 17 / tvOS 17 / macOS 14 where Apple has them.
struct MoonTvTeamEntity: AppEntity {
    var id: String

    static var typeDisplayRepresentation: TypeDisplayRepresentation {
        TypeDisplayRepresentation(name: "Team")
    }

    var displayRepresentation: DisplayRepresentation {
        if #available(iOS 17.0, tvOS 17.0, macOS 14.0, *) {
            return DisplayRepresentation(
                title: "\(id)", subtitle: nil, image: nil,
                synonyms: Self.spokenNames(id).map { "\($0)" })
        }
        return DisplayRepresentation(title: "\(id)")
    }

    static var defaultQuery = MoonTvTeamQuery()

    init(id: String) {
        self.id = id
    }

    /// "Riverside Red Wings" is also "Red Wings" and "Wings"; "Lakeside State
    /// Spartans" is "State Spartans" and "Spartans".
    static func spokenNames(_ name: String) -> [String] {
        let words = name.split(separator: " ").map(String.init)
        guard words.count > 1 else { return [] }
        var out: [String] = []
        for drop in 1..<words.count {
            out.append(words[drop...].joined(separator: " "))
        }
        return out
    }
}

struct MoonTvTeamQuery: EntityStringQuery {
    func entities(for identifiers: [String]) async throws -> [MoonTvTeamEntity] {
        let wanted = Set(identifiers)
        return MoonTvShortcutsStore.shared.teams
            .filter { wanted.contains($0) }
            .map(MoonTvTeamEntity.init(id:))
    }

    func entities(matching string: String) async throws -> [MoonTvTeamEntity] {
        MoonTvShortcutsStore.matches(
            string, in: MoonTvShortcutsStore.shared.teams, name: { $0 },
            alternate: { MoonTvTeamEntity.spokenNames($0).last }
        ).map(MoonTvTeamEntity.init(id:))
    }

    func suggestedEntities() async throws -> [MoonTvTeamEntity] {
        MoonTvShortcutsStore.shared.teams.map(MoonTvTeamEntity.init(id:))
    }
}
#endif  // MOONTV_SIRI
