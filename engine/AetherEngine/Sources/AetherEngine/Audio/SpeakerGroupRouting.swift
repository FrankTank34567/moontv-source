import Foundation
import AetherLibavutil

/// Which speakers of a multichannel soundtrack the viewer hears.
///
/// WHY. A broadcaster can put two programmes into ONE multichannel audio service: one language in the
/// front pair, another in the centre (measured 2026-10-04 on an ATSC 5.1 AC-3 service; the class is
/// any mis-patched SAP at any station). Every decoder plays all of a service's channels, so a viewer
/// hears both languages and no track choice can separate them. Only a speaker-group choice can.
///
/// The host decides the mode (the household's server says which group carries its language, or the
/// viewer picks one); the engine only routes. Nothing here knows a channel, a station or a language.
public enum SpeakerGroupMode: String, Sendable, CaseIterable, Equatable {
    /// The service as it is.
    case standard
    /// The front pair only (FL, FR); the centre, the LFE and every surround are silent.
    case front
    /// The centre speaker into both front speakers; everything else silent.
    case centre
    /// The surround pair (rear/side, plus a back centre) into the front pair; everything else silent.
    case surround

    /// The mode a host names on the wire (`standard|front|centre|surround`, `center` accepted).
    /// Anything else, including nil and `automatic`, is `.standard`: an unknown instruction never
    /// silences a speaker.
    public init(wire: String?) {
        switch wire?.trimmingCharacters(in: .whitespaces).lowercased() {
        case "front": self = .front
        case "centre", "center": self = .centre
        case "surround": self = .surround
        default: self = .standard
        }
    }
}

/// The per-output-channel recipe for one mode over one channel layout, applied in place to the
/// decoder's interleaved Float32 (the order `makeResamplerOutputLayout` sets, so the channel at each
/// index is known, not assumed). Pure: built and applied with no renderer, which is how it is tested.
struct SpeakerGroupPlan: Equatable, Sendable {
    /// For each output channel, the input channels averaged into it; empty = silent.
    let sources: [[Int]]

    var channelCount: Int { sources.count }

    /// Rewrites `frames` interleaved frames of `channelCount` Float32 samples in place.
    func apply(to samples: UnsafeMutablePointer<Float>, frames: Int) {
        let n = channelCount
        guard n > 0, n <= 8, frames > 0 else { return }
        var input = (Float(0), Float(0), Float(0), Float(0), Float(0), Float(0), Float(0), Float(0))
        withUnsafeMutableBytes(of: &input) { raw in
            let scratch = raw.baseAddress!.assumingMemoryBound(to: Float.self)
            for f in 0..<frames {
                let frame = samples + f * n
                for c in 0..<n { scratch[c] = frame[c] }
                for c in 0..<n {
                    let from = sources[c]
                    switch from.count {
                    case 0: frame[c] = 0
                    case 1: frame[c] = scratch[from[0]]
                    default:
                        var sum: Float = 0
                        for i in from { sum += scratch[i] }
                        frame[c] = sum / Float(from.count)
                    }
                }
            }
        }
    }
}

enum SpeakerGroupRouting {

    /// The channels of the decoder's output buffer for `channels`, in buffer order, read from the same
    /// call that sets the resampler's output layout (#401: one source for the order).
    static func outputOrder(channels: Int32) -> [AVChannel] {
        guard channels > 0, channels <= 8 else { return [] }
        var layout = AVChannelLayout()
        makeResamplerOutputLayout(channels, into: &layout)
        defer { av_channel_layout_uninit(&layout) }
        return (0..<channels).map { av_channel_layout_channel_from_index(&layout, UInt32($0)) }
    }

    private static let leftSurrounds: Set<AVChannel> = [
        AV_CHAN_BACK_LEFT, AV_CHAN_SIDE_LEFT, AV_CHAN_SURROUND_DIRECT_LEFT, AV_CHAN_WIDE_LEFT,
    ]
    private static let rightSurrounds: Set<AVChannel> = [
        AV_CHAN_BACK_RIGHT, AV_CHAN_SIDE_RIGHT, AV_CHAN_SURROUND_DIRECT_RIGHT, AV_CHAN_WIDE_RIGHT,
    ]

    /// The recipe for `mode` over a buffer in `order`, or nil when the mode changes nothing there:
    /// `.standard`, a layout without the group the mode plays (no centre for `.centre`, no surround
    /// for `.surround`), or no front pair to play it through. Nil is pass-through, never silence, so a
    /// mode left set across a change to a stereo service cannot mute it.
    static func plan(mode: SpeakerGroupMode, order: [AVChannel]) -> SpeakerGroupPlan? {
        guard mode != .standard, order.count >= 2 else { return nil }
        guard let fl = order.firstIndex(of: AV_CHAN_FRONT_LEFT),
              let fr = order.firstIndex(of: AV_CHAN_FRONT_RIGHT) else { return nil }
        var sources = Array(repeating: [Int](), count: order.count)
        switch mode {
        case .standard:
            return nil
        case .front:
            // Only meaningful when there is something besides the front pair to silence.
            guard order.count > 2 else { return nil }
            sources[fl] = [fl]
            sources[fr] = [fr]
        case .centre:
            guard let fc = order.firstIndex(of: AV_CHAN_FRONT_CENTER) else { return nil }
            sources[fl] = [fc]
            sources[fr] = [fc]
        case .surround:
            let backCentre = order.firstIndex(of: AV_CHAN_BACK_CENTER)
            var left = order.indices.filter { leftSurrounds.contains(order[$0]) }
            var right = order.indices.filter { rightSurrounds.contains(order[$0]) }
            if let bc = backCentre { left.append(bc); right.append(bc) }
            guard !left.isEmpty, !right.isEmpty else { return nil }
            sources[fl] = left
            sources[fr] = right
        }
        return SpeakerGroupPlan(sources: sources)
    }

    static func plan(mode: SpeakerGroupMode, channels: Int32) -> SpeakerGroupPlan? {
        plan(mode: mode, order: outputOrder(channels: channels))
    }

    /// Whether `mode` would change a soundtrack of `channels` channels on the software route.
    static func changesSound(mode: SpeakerGroupMode, channels: Int) -> Bool {
        guard channels > 0, channels <= 8 else { return false }
        return plan(mode: mode, channels: Int32(channels)) != nil
    }

    /// Load-time routing (pure, unit-tested): a non-standard mode that would change the chosen track
    /// moves a session the native route would have played onto the software route, because the
    /// native route hands the compressed audio to AVPlayer and no channel group can be silenced there.
    /// Never when the software route cannot show the picture (IPT-only Dolby Vision, #176) or cannot
    /// carry the audio (a demuxed-audio live ingest), where the mode is not applied instead.
    static func forcesSoftwareRoute(
        mode: SpeakerGroupMode,
        alreadySoftware: Bool,
        audioChannels: Int,
        softwareCannotShowPicture: Bool,
        hasCompanionAudio: Bool
    ) -> Bool {
        guard !alreadySoftware, !softwareCannotShowPicture, !hasCompanionAudio else { return false }
        return changesSound(mode: mode, channels: audioChannels)
    }
}

extension AetherEngine {
    /// Whether a soundtrack of `channels` channels has a centre speaker the engine can route on its own,
    /// i.e. whether a host's Sound choice means anything for it. False for mono and stereo (nothing to
    /// separate) and for a 3-channel N.1 buffer, which carries no centre.
    public nonisolated static func soundtrackHasCentre(channels: Int) -> Bool {
        SpeakerGroupRouting.changesSound(mode: .centre, channels: channels)
    }
}
