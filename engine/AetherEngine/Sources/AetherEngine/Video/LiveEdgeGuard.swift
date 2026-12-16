import Foundation

/// Whether one packet's timestamp may move a live edge (the DVR ring's newest PTS, the software
/// host's live edge). Both edges follow "the newest PTS seen", so a single packet with a damaged
/// timestamp far ahead (a flipped high bit in a PES header: 2^31 ticks of the 90 kHz clock is
/// 23,861 s) used to move the edge by that much, and the ring then evicted everything older than
/// `edge - window` at once.
///
/// The demux loops fold the timeline before this (`LiveTimelineFold`), so in a healthy session no
/// packet arrives more than jitter past the edge; this is the backstop, and it costs two
/// comparisons a packet.
///
///  - Within `leapSeconds` of the edge: a good packet advances it; a corrupt one (FFmpeg's
///    `AV_PKT_FLAG_CORRUPT`) is kept but never moves it.
///  - Further ahead: refused, unless it is the `confirmPackets`-th good packet in a row on one new
///    clock (each within `leapSeconds` of the one before), which is a real jump the fold did not
///    absorb, and the edge follows it. Any good packet at or near the edge breaks the run.
///  - At or behind the edge: kept; the edge stays (B-frames and the other stream run behind it).
///  - After `LiveTimelineFold.corruptTrustPackets` corrupt packets in a row with no good one (a
///    source whose every packet is flagged, such as an audio-only station on some muxes), corrupt
///    packets are judged as good ones until a good one arrives, so such a source still has an edge.
///
/// Pure value type; the owner serialises access.
struct LiveEdgeGuard {
    static let leapSeconds = LiveTimelineFold.thresholdSeconds
    static let confirmPackets = LiveTimelineFold.confirmPackets

    enum Verdict: Equatable {
        /// Store it; it may move the edge.
        case advance
        /// Store it; the edge stays where it is.
        case keep
        /// Do not store it: a timestamp far past the edge that nothing has confirmed.
        case refuse
    }

    private var runNewest = Double.nan
    private var run = 0
    private var corruptRun = 0

    mutating func judge(pts: Double, edge: Double, corrupt flagged: Bool) -> Verdict {
        guard pts.isFinite else { return .refuse }
        corruptRun = flagged ? corruptRun + 1 : 0
        let corrupt = flagged && corruptRun <= LiveTimelineFold.corruptTrustPackets
        guard edge.isFinite else { return corrupt ? .keep : .advance }
        if pts <= edge {
            if !corrupt { run = 0 }
            return .keep
        }
        if pts - edge < Self.leapSeconds {
            if corrupt { return .keep }
            run = 0
            return .advance
        }
        if corrupt { return .refuse }
        if run > 0, abs(pts - runNewest) < Self.leapSeconds {
            run += 1
        } else {
            run = 1
        }
        runNewest = pts
        guard run >= Self.confirmPackets else { return .refuse }
        run = 0
        return .advance
    }
}
