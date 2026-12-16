import Foundation

/// What this Apple TV tells the server it can play, as a pure rule.
///
/// Foundation only, on purpose: `tvos/scripts/apple_tv_capabilities_test.sh`
/// compiles this file on the Mac with swiftc and checks the answers for every
/// box, with no Xcode target, simulator or Apple TV. Everything the rule needs
/// from the box (its model identifier, what VideoToolbox decodes in hardware,
/// what the connected television can show) is passed in by
/// `VideoCapabilityDetector`, which asks the platform at runtime.
///
/// WHY IT CHANGED (2026-10-16). The new Apple TV 4K (4th generation, A19) has
/// a hardware AV1 decoder and HDR10+, and its identifier (`AppleTV18,1` per a
/// press leak, unconfirmed) was in no list. The old table knew four exact
/// identifiers and sent anything else to a fallback that switched AV1 off
/// entirely and HDR10+ off, so the server would have transcoded every AV1 file
/// for the best box in the house and dropped its HDR10+ (research doc
/// RESEARCH-APPLETV-HOMEVIEW-CALMFAMILY-2026-10-16, item A1). Now:
///
///  * AV1 comes from VideoToolbox (`VTIsHardwareDecodeSupported(AV1)`): with a
///    hardware decoder AV1 is offered at the box's full size with HDR10, on any
///    model; without one, the A12 and later boxes keep the 1080p software
///    (dav1d) offer they had.
///  * An identifier newer than every known one is at least the newest known
///    generation, so a box that has not been written down yet is never treated
///    as worse than the one before it.
///  * The known boxes answer exactly as they did (pinned by the test).
///
/// HDR10+ has no public query, so it stays a generation rule: the 3rd
/// generation and everything newer. HDR10, HDR10+ and Dolby Vision are all
/// also gated on the television being able to show HDR ([sinkHdrCapable]),
/// which has three answers: yes, no, and not known yet. Not known answers as
/// the box can and says so (`displayHdrKnown` false), so the app asks again
/// rather than keeping a "no HDR" taken before there was a screen to ask.
enum AppleTvCapabilityRules {
    enum Generation: String {
        case hd
        case k4Gen1
        case k4Gen2
        case k4Gen3
        /// An Apple TV newer than every generation listed here. Answers as
        /// the newest known one, plus whatever the platform reports.
        case newer
        /// Not an Apple TV identifier at all (the simulator says "arm64").
        case unknown
    }

    /// The colour gamut the screen's traits report: `UITraitCollection`'s
    /// `displayGamut`, passed in as a name so this file stays Foundation only.
    enum ScreenGamut: String {
        case p3
        case srgb
        case unspecified
    }

    /// Whether the connected television can show HDR, or nil when that cannot
    /// be known yet.
    ///
    /// - eligibleForHdrPlayback: `AVPlayer.eligibleForHDRPlayback`, which
    ///   answers for the display rather than for the mode the box outputs now,
    ///   and is the platform's own yes.
    /// - sceneInForeground: nil when no window scene is connected, else
    ///   whether the scene the app draws in is in the foreground.
    /// - gamut: that scene's screen's display gamut.
    ///
    /// WHY THREE ANSWERS. The probe used to answer "no HDR" when no window
    /// scene was connected, and the app asked once at launch: a launch with no
    /// screen (a background launch, or the television or receiver off or part
    /// way through its handshake) told the server "no HDR" for the life of the
    /// process, and an HDR film went to a transcode instead of direct play.
    /// Not known is now nil, and nil is never kept as no.
    static func sinkHdrCapable(
        _ eligibleForHdrPlayback: Bool,
        _ sceneInForeground: Bool?,
        _ gamut: ScreenGamut
    ) -> Bool? {
        if eligibleForHdrPlayback { return true }
        // A scene in the background (or none at all) may be looking at no
        // screen, or a screen not yet negotiated: its "no" proves nothing.
        guard let inForeground = sceneInForeground, inForeground else { return nil }
        switch gamut {
        case .p3: return true
        case .srgb: return false
        case .unspecified: return nil
        }
    }

    /// The newest identifier major this table knows by name (AppleTV14,1).
    static let newestKnownMajor = 14

    /// The generation of a `hw.machine` identifier such as "AppleTV11,1".
    ///
    /// The exact known identifiers first; then by the major number, so an
    /// unlisted minor revision of a known box is that box, and any major past
    /// [newestKnownMajor] is [Generation.newer].
    static func generation(forModel model: String) -> Generation {
        switch model {
        case "AppleTV5,3": return .hd
        case "AppleTV6,2": return .k4Gen1
        case "AppleTV11,1": return .k4Gen2
        case "AppleTV14,1": return .k4Gen3
        default: break
        }
        guard model.hasPrefix("AppleTV") else { return .unknown }
        let digits = model.dropFirst("AppleTV".count).prefix { $0.isNumber }
        guard let major = Int(digits) else { return .unknown }
        if major > newestKnownMajor { return .newer }
        if major >= 14 { return .k4Gen3 }
        if major >= 11 { return .k4Gen2 }
        if major >= 6 { return .k4Gen1 }
        if major >= 5 { return .hd }
        return .unknown
    }

    /// The device profile capabilities for [generation].
    ///
    /// - hardwareAv1: `VTIsHardwareDecodeSupported(kCMVideoCodecType_AV1)`.
    /// - sinkHdrCapable: the connected television can show HDR; nil when that
    ///   is not known yet ([sinkHdrCapable(_:_:_:)]), which answers as the box
    ///   can and sends `displayHdrKnown` false so the app asks again.
    static func capabilities(
        generation: Generation,
        hardwareAv1: Bool,
        sinkHdrCapable: Bool?,
        deviceModel: String,
        clientVersion: String
    ) -> [String: Any] {
        let is4K: Bool
        let hdr10Gen: Bool
        let hdr10PlusGen: Bool
        let dolbyVisionGen: Bool
        switch generation {
        case .hd:
            is4K = false
            hdr10Gen = false
            hdr10PlusGen = false
            dolbyVisionGen = false
        case .k4Gen1, .k4Gen2:
            is4K = true
            hdr10Gen = true
            hdr10PlusGen = false
            dolbyVisionGen = true
        case .k4Gen3, .newer:
            is4K = true
            hdr10Gen = true
            hdr10PlusGen = true
            dolbyVisionGen = true
        case .unknown:
            is4K = true
            hdr10Gen = true
            hdr10PlusGen = false
            dolbyVisionGen = true
        }

        let sinkHdr = sinkHdrCapable ?? true
        let hdr10 = hdr10Gen && sinkHdr
        let hdr10Plus = hdr10PlusGen && sinkHdr
        let dolbyVision = dolbyVisionGen && sinkHdr
        let width = is4K ? 3840 : 1920
        let height = is4K ? 2160 : 1080

        // AV1. With a hardware decoder (the A19 has one; no earlier Apple TV
        // does) AetherEngine plays it on the native route at full size. Without
        // one it decodes in software with dav1d, offered only on A12 and later
        // boxes and capped at 1080p so a 4K AV1 rip transcodes instead of
        // stuttering.
        let softwareAv1 = generation == .k4Gen2 || generation == .k4Gen3
            || generation == .newer
        let av1 = hardwareAv1 || softwareAv1
        let av1Width = hardwareAv1 ? width : 1920
        let av1Height = hardwareAv1 ? height : 1080

        // Apple TV HD is an A8 with no HEVC decoder, and not enough headroom to
        // decode HEVC, High 10 or VC-1 in software either. Claiming them made
        // the server direct play files the box then couldn't decode, so nothing
        // played. Advertising H.264 only gets those transcoded instead.
        let isHd = generation == .hd
        let avcLevel = isHd ? 42 : 52

        return [
            "supportsAvc": true,
            "avcMainLevel": avcLevel,
            "supportsAvcHigh10": !isHd,
            "avcHigh10Level": avcLevel,
            "supportsHevc": !isHd,
            "hevcMainLevel": 153,
            "supportsHevcMain10": !isHd,
            "hevcMain10Level": 153,
            "supportsHevcDolbyVision": dolbyVision,
            // AetherEngine converts P7 dual-layer to P8.1 per-packet (libdovi),
            // so EL sources direct-play (base-layer quality, no FEL decode).
            "supportsHevcDolbyVisionEl": dolbyVision,
            "supportsHevcHdr10": hdr10,
            "supportsHevcHdr10Plus": hdr10Plus,
            "supportsDvP5": dolbyVision,
            "supportsDvP7": dolbyVision,
            "supportsDvP8": dolbyVision,
            "knownHevcDoviHdr10PlusBug": false,
            // Software decode paths (AVSampleBufferDisplayLayer): VP9, MPEG-2,
            // VC-1, interlaced H.264 all play without server transcode.
            "supportsVc1": !isHd,
            "supportsAv1": av1,
            "supportsAv1Main10": av1,
            "supportsAv1Hdr10": av1 && hdr10,
            "supportsAv1Hdr10Plus": false,
            "supportsAv1DolbyVision": false,
            "maxResolutionAvc": ["width": width, "height": height],
            "maxResolutionHevc": ["width": width, "height": height],
            "maxResolutionAv1": ["width": av1Width, "height": av1Height],
            "maxResolutionVc1": ["width": 1920, "height": 1080],
            "deviceModel": deviceModel,
            "clientVersion": clientVersion,
            // False when the television's HDR could not be read: the app
            // never keeps that answer and asks again.
            "displayHdrKnown": sinkHdrCapable != nil,
        ]
    }
}
