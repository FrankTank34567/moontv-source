import Foundation

/// Paces the live reader while it is far ahead of the viewer (Moon TV timeshift Stage 2c).
///
/// **The problem.** Opening a recording that has been running for two hours as a live session
/// means two hours of transport stream sit behind the reader on a LAN, and the reader has no
/// backpressure of its own: it demuxes as fast as the CPU allows while the viewer wants the first
/// frame within a second or two. On the Apple TV that is the decode thread competing with a
/// demuxer running at line rate for the whole head start.
///
/// **The rule.** While the reader's newest PTS is more than `engageLeadSeconds` ahead of the
/// feeder's cursor, the reader may ingest at most `factor` seconds of programme per wall-clock
/// second. Pacing is on MEDIA time, not bytes, so it needs no bitrate estimate and is exact: at 8x a
/// two hour head start lands in fifteen minutes. Inside the engage lead (the viewer is close to the
/// edge, or at it) the reader is never held, so a live channel is untouched: a real broadcast never
/// delivers faster than 1x, and the viewer at the edge always has a lead under the threshold.
///
/// The anchor is taken when pacing engages and dropped when it disengages, so a viewer who
/// fast-forwards to the edge and then pauses is not charged for the minutes they spent there.
///
/// Pure value type; the reader loop owns one on its own thread and sleeps for what `delay` says.
struct IngestPacer {
    /// Seconds of programme the reader may ingest per second of wall clock while engaged.
    let factor: Double
    /// Reader lead over the feed cursor, in seconds of PTS, above which pacing engages.
    let engageLeadSeconds: Double
    /// Longest single sleep, so a stop is honoured promptly and the lead is re-read often.
    static let maxSleepSeconds = 0.25

    private var anchorWall: Date?
    private var anchorPts = 0.0

    init(factor: Double, engageLeadSeconds: Double = 60) {
        self.factor = max(1, factor)
        self.engageLeadSeconds = max(0, engageLeadSeconds)
    }

    var isEngaged: Bool { anchorWall != nil }

    /// How long the reader should sleep before its next read, given the PTS it just ingested and the
    /// PTS under the feed cursor (nil when the feeder is at the edge, which never paces).
    mutating func delay(edgePts: Double, cursorPts: Double?, now: Date) -> TimeInterval {
        guard let cursorPts, edgePts.isFinite, cursorPts.isFinite,
              edgePts - cursorPts > engageLeadSeconds else {
            anchorWall = nil
            return 0
        }
        guard let wall = anchorWall else {
            anchorWall = now
            anchorPts = edgePts
            return 0
        }
        let allowed = anchorPts + now.timeIntervalSince(wall) * factor
        guard edgePts > allowed else { return 0 }
        return min((edgePts - allowed) / factor, Self.maxSleepSeconds)
    }
}
