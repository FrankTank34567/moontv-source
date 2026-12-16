import Foundation

/// Repairs a live video packet whose PTS sits implausibly far from its DTS (DIAG 2026-10-16, A1).
///
/// The producer's discontinuity repair is DTS-based: a program boundary moves both clocks, and the rebase
/// follows DTS. A source can also emit a PTS-only excursion: ErsatzTV's per-client MPEG-TS wrapper
/// (`+genpts+igndts ... -c copy` across its own `#EXT-X-DISCONTINUITY` seams) was measured on the wire
/// handing out the new item's IRAP and the frame after it with PTS +23.97 s and +95 154 s ahead of a DTS
/// that stayed continuous. Nothing DTS-based sees that, so the keyframe cutter opened a live segment on
/// the bad PTS: a ~28 s EXTINF over 4 s of media and the new item's first frames scheduled 24 s ahead
/// (AVPlayer's timeline gaps, the picture stops), or a composition offset no fMP4 `trun` can hold. A join
/// that lands on such an IRAP is worse: the video gate opens on it and every later frame reads as a
/// leading B-frame before it, so nothing is ever produced.
///
/// The rule: a PTS whose distance from DTS is more than `maxReorderSeconds` away from the stream's recent
/// reorder offset (and more than that from zero) is not a reorder, it is a fault. Its PTS becomes DTS plus
/// the running median offset, so the frame keeps its decode position and a presentation time next to its
/// neighbours, and the caller treats the first packet of each such run as a discontinuity. A source that
/// really does run at a large constant offset is not punished for it: after `regimeChangePackets`
/// consecutive packets the new offset is taken as the stream's own.
///
/// Pure value type, pump-thread only, in source-video ticks.
struct LivePtsPlausibilityGuard {
    /// A B-frame pyramid reorders by a fraction of a second (16 frames at 24 fps is 0.67 s); nothing a
    /// live encoder emits presents two seconds away from its decode time.
    static let maxReorderSeconds: Double = 2.0

    /// More consecutive implausible packets than this is a new offset regime, not a glitch (the measured
    /// glitch is two frames long).
    static let regimeChangePackets = 8

    /// Plausible offsets remembered for the median: half a second of 60 fps, two GOP levels of 24 fps.
    static let offsetHistory = 31

    struct Verdict: Equatable {
        /// The PTS to use: the packet's own when plausible, the repaired one otherwise.
        let pts: Int64
        let repaired: Bool
        /// The first repaired packet of a run (the caller's discontinuity point).
        let startsRun: Bool
    }

    private var recentOffsets: [Int64] = []
    private var consecutiveImplausible = 0

    /// The running median of the recent plausible reorder offsets; 0 before any.
    var referenceOffset: Int64 {
        guard !recentOffsets.isEmpty else { return 0 }
        let sorted = recentOffsets.sorted()
        return sorted[sorted.count / 2]
    }

    static func maxReorderTicks(timeBaseSeconds: Double) -> Int64 {
        guard timeBaseSeconds > 0 else { return 0 }
        return Int64(maxReorderSeconds / timeBaseSeconds)
    }

    /// `maxReorderTicks` <= 0 (an unknown time base) disables the guard.
    mutating func admit(pts: Int64, dts: Int64, maxReorderTicks: Int64) -> Verdict {
        guard maxReorderTicks > 0, pts != Int64.min, dts != Int64.min else {
            return Verdict(pts: pts, repaired: false, startsRun: false)
        }
        let (offset, overflow) = pts.subtractingReportingOverflow(dts)
        let reference = referenceOffset
        let implausible = overflow
            || (offset.magnitude > UInt64(maxReorderTicks)
                && offset.subtractingReportingOverflow(reference).partialValue.magnitude > UInt64(maxReorderTicks))
        guard implausible else {
            consecutiveImplausible = 0
            remember(offset)
            return Verdict(pts: pts, repaired: false, startsRun: false)
        }
        consecutiveImplausible += 1
        if consecutiveImplausible > Self.regimeChangePackets, !overflow {
            // Persistent: the stream's own offset changed. Adopt it from here.
            recentOffsets = [offset]
            consecutiveImplausible = 0
            return Verdict(pts: pts, repaired: false, startsRun: false)
        }
        return Verdict(pts: dts &+ max(reference, 0), repaired: true, startsRun: consecutiveImplausible == 1)
    }

    private mutating func remember(_ offset: Int64) {
        recentOffsets.append(offset)
        if recentOffsets.count > Self.offsetHistory {
            recentOffsets.removeFirst(recentOffsets.count - Self.offsetHistory)
        }
    }
}
