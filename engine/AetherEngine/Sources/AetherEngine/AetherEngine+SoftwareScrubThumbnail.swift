import Foundation
import CoreGraphics

extension AetherEngine {

    /// Ring-backed scrub still for the `.software` live route (aerial, TVHeadend, HDHomeRun),
    /// which has no SegmentCache and therefore always returns nil from `scrubThumbnail`. Decodes
    /// a keyframe straight out of the DVR packet ring the session is already filling: no second
    /// connection, no second tuner request, no demuxer contention, and no flush of the playing
    /// decoder.
    ///
    /// `seconds` is the SESSION axis, the same one `currentTime`, `seek(to:)` and
    /// `seekableLiveRange` use. The software route sets `playlistShiftSeconds = 0` and an empty
    /// `PresentationAxisMap`, so there is no conversion to do here and adding one would be wrong.
    ///
    /// Keyframe-snapped: the picture is the newest keyframe at or before `seconds`, so on a
    /// 2 s-GOP broadcast it can sit up to 2 s behind the marker. nil means "no picture there"
    /// (outside the retained ring, ring not filled that far yet, or the decode failed) and the
    /// host should keep showing the last good frame rather than blanking.
    public func softwareScrubThumbnail(atSessionSeconds seconds: Double,
                                       maxWidth: Int = 320) async -> CGImage? {
        guard let host = softwareHost, host.supportsRingStills else { return nil }
        let gen = loadGeneration
        let image = await host.ringScrubStill(atSessionSeconds: seconds, maxWidth: maxWidth)
        // A channel zap landing during the decode must not paint the old channel's picture.
        guard loadGeneration == gen else { return nil }
        return image
    }

    /// True while a `.software` live session with a DVR ring is up, so `softwareScrubThumbnail`
    /// can serve stills. The counterpart of `supportsCacheBackedStills`, which is false on this
    /// route by construction (`nativeVideoSession` is only assigned on the loopback path).
    ///
    /// Capability, not per-position availability: a nil from `softwareScrubThumbnail` for a
    /// position the ring has evicted, or has not reached yet, is the ordinary answer and not a
    /// reason to hide the affordance.
    public var supportsRingBackedStills: Bool {
        softwareHost?.supportsRingStills ?? false
    }
}
