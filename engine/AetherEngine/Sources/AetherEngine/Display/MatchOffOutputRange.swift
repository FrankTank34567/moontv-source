import Foundation

/// What an Apple TV with Match Content off has shown about its fixed output format.
///
/// With Match Content off the box never switches mode: it outputs whatever Settings > Video and Audio >
/// Format says (4K SDR, 4K HDR, 4K Dolby Vision), for every app, permanently. So the question the
/// master-vs-media routing asks, "will this panel present HDR?", has one answer for the whole box until
/// the user changes that setting, and that answer is not readable from any public API:
///
/// - `AVPlayer.eligibleForHDRPlayback` and `availableHDRModes` describe the display's capability. They read
///   true / `.dolbyVision` on boxes set to SDR output too (the A12 box with Match Content off, and DrHurt's
///   "forcing SDR with match off" in #4 routed DV through the DV branch on exactly that reading).
/// - `UIScreen.potentialEDRHeadroom` reads 1.00 on tvOS in every mode (Sodalite#49, 2026-08-09).
/// - `UIScreen.currentEDRHeadroom` is raised only while EDR content is composited. On an HDR output it is
///   1.00 until something HDR has been on screen, which is why the first Dolby Vision film of a launch on a
///   box set to 4K Dolby Vision was served media-direct as HDR10 and the replay, after the first play had
///   raised the headroom, got real Dolby Vision (AppleTV18,1, tvOS 27.2.1, 2026-11-13 21:13 / 21:15).
/// - `AVDisplayManager` has no mode read-back (criteria, switch-in-progress, matching-enabled only).
///
/// So the box's own behaviour is the only evidence, and it is remembered across launches:
/// - `hdr`: the headroom has been seen above 1.0 while Match Content was off. An SDR output never grants
///   EDR headroom, so this proves an HDR or Dolby Vision output format.
/// - `sdr`: an HDR master offered with Match Content off was refused (-11848 / -11868) or never started.
///   That is what an SDR output format does with one (#4); the media playlist it falls back to tone-maps.
/// - `unknown`: neither has happened on this box yet.
enum MatchOffOutputRange: String, Sendable, Equatable, CaseIterable {
    case unknown
    case hdr
    case sdr
}

/// The panel verdict for a load on a box with Match Content off.
struct MatchOffPanelVerdict: Equatable, Sendable {
    /// Whether the session is treated as presenting HDR: the HDR master is offered and the published
    /// `videoFormat` names the HDR range.
    let presentsHDR: Bool
    /// True when `presentsHDR` is an offer made before this box has proven anything. The engine arms the
    /// startup-readiness gate for such a session, and a refusal teaches the box `sdr`.
    let unproven: Bool
}

enum MatchOffOutputPolicy {

    /// UserDefaults key holding the remembered `MatchOffOutputRange` raw value.
    static let defaultsKey = "AetherEngine.matchOffOutputRange"

    /// The verdict for a load on a box with Match Content off.
    ///
    /// A live headroom above 1.0 proves HDR on its own. Otherwise the remembered evidence decides, and on a
    /// box with none the HDR master is offered whenever the display supports HDR: an HDR or Dolby Vision
    /// output then plays the source as mastered from the very first play, and an SDR output refuses it
    /// once, falls back to the media playlist (tone-mapped, the old behaviour), and is remembered as SDR so
    /// it is never offered one again. A display that cannot present HDR at all is never offered one.
    static func verdict(headroomAboveOne: Bool,
                        evidence: MatchOffOutputRange,
                        displaySupportsHDR: Bool) -> MatchOffPanelVerdict {
        if headroomAboveOne { return MatchOffPanelVerdict(presentsHDR: true, unproven: false) }
        guard displaySupportsHDR else { return MatchOffPanelVerdict(presentsHDR: false, unproven: false) }
        switch evidence {
        case .hdr: return MatchOffPanelVerdict(presentsHDR: true, unproven: false)
        case .sdr: return MatchOffPanelVerdict(presentsHDR: false, unproven: false)
        case .unknown: return MatchOffPanelVerdict(presentsHDR: true, unproven: true)
        }
    }

    /// Whether a master that failed this session teaches the box `sdr`. Only a session that offered HDR on
    /// a box with Match Content off: elsewhere a refusal has other causes (a rate-only panel, an AirPlay
    /// receiver, a cold DV link after a switch) and says nothing about the fixed output format.
    static func refusalTeachesSDR(matchOffHDROffer: Bool, displayRefusal: Bool) -> Bool {
        matchOffHDROffer && displayRefusal
    }
}

/// Process-wide memory of `MatchOffOutputRange`, persisted so a relaunch does not have to relearn it.
/// The output format belongs to the box, not to a session, so one store serves every engine instance.
@MainActor
final class MatchOffOutputMemory {

    static let shared = MatchOffOutputMemory(defaults: .standard)

    private let defaults: UserDefaults

    init(defaults: UserDefaults) {
        self.defaults = defaults
    }

    var range: MatchOffOutputRange {
        defaults.string(forKey: MatchOffOutputPolicy.defaultsKey)
            .flatMap(MatchOffOutputRange.init(rawValue:)) ?? .unknown
    }

    /// Records new evidence. Returns true when it changed what was remembered.
    @discardableResult
    func record(_ newRange: MatchOffOutputRange, because reason: String) -> Bool {
        let old = range
        guard newRange != old else { return false }
        defaults.set(newRange.rawValue, forKey: MatchOffOutputPolicy.defaultsKey)
        EngineLog.emit(
            "[DisplayCriteria] Match Content off: output format now remembered as \(newRange.rawValue) "
            + "(was \(old.rawValue)) because \(reason)",
            category: .engine)
        return true
    }
}
