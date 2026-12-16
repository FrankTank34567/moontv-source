import Foundation

/// Holds a growing source's live reader a bounded distance ahead of the viewer (Moon TV recording
/// joins, 2026-09-24).
///
/// **The problem.** A recording joined from a channel tune is reopened wherever the viewer aims
/// (its start, an hour in, live). Unbounded, the one sequential reader then runs to the file's end
/// (paced at 8x by `IngestPacer` once a minute ahead), and the ring has to hold everything from the
/// landing to live or evict the landing. So the reach back into the recording was limited by the
/// device's free storage: about 31 minutes on the household's TV.
///
/// **The rule.** While the reader is more than `aheadSeconds` of programme ahead of the feed cursor,
/// or more than `aheadBytes` of ring ahead of it, it does not read. It reads again as soon as the
/// viewer's cursor has moved on, so while the viewer plays the reader tracks them at 1x, a pause
/// stops it, and the ring only ever holds what the viewer has watched since the landing (evicted
/// oldest first under the byte budget) plus at most the bound ahead. A seek past the bound moves the
/// cursor and releases it. With the cursor at the edge (the viewer at live) it never holds, so a
/// joined recording at live reads exactly as before.
///
/// The byte bound is what keeps eviction away from the viewer whatever the bitrate: with at most
/// `aheadBytes` of ring ahead of the cursor and `aheadBytes` at most half the ring's byte cap, the
/// head eviction always leaves at least the other half behind the cursor.
///
/// Opt-in (`LoadOptions.growingReadAheadSeconds`). A live channel never has it: a broadcast delivers
/// at 1x and a held reader would only lose broadcast bytes.
///
/// Pure value type; the reader loop owns one on its own thread and sleeps `holdSliceSeconds` per
/// held check.
struct ReadAheadBound {
    /// Seconds of programme the reader may be ahead of the feed cursor.
    let aheadSeconds: Double
    /// Ring bytes the reader may be ahead of the feed cursor, nil for no byte bound.
    let aheadBytes: Int64?

    /// One held check's sleep, so a stop is honoured promptly and the cursor is re-read often.
    static let holdSliceSeconds = 0.25

    /// A holding episode ends, for the log, only once the lead has fallen this far under the bound
    /// (a seek, or the viewer reaching the file's end). While the viewer plays at 1x the reader
    /// alternates between one slice of reading and one slice of holding, and naming each of those
    /// would be four lines a second.
    static let releaseMarginSeconds = 30.0

    private(set) var isHolding = false

    init(aheadSeconds: Double, aheadBytes: Int64?) {
        self.aheadSeconds = max(1, aheadSeconds)
        self.aheadBytes = aheadBytes.map { max(1, $0) }
    }

    /// The byte bound for a ring with `byteCap`: half of it, nil without a cap.
    static func aheadBytes(forRingByteCap byteCap: Int64?) -> Int64? {
        byteCap.map { max(1, $0 / 2) }
    }

    /// True when the reader must not read now. `leadSeconds` is the reader's newest PTS minus the
    /// PTS under the feed cursor, nil when the cursor is at the edge (which never holds);
    /// `leadBytes` is the ring's bytes from the cursor to the edge, nil when unknown.
    func shouldHold(leadSeconds: Double?, leadBytes: Int64?) -> Bool {
        guard let leadSeconds, leadSeconds.isFinite else { return false }
        if leadSeconds > aheadSeconds { return true }
        if let cap = aheadBytes, let leadBytes, leadBytes > cap { return true }
        return false
    }

    enum Transition: Equatable { case engaged, released }

    /// Records one decision for the log and answers the episode's start or end, nil otherwise.
    mutating func note(hold: Bool, leadSeconds: Double?) -> Transition? {
        if hold {
            guard !isHolding else { return nil }
            isHolding = true
            return .engaged
        }
        guard isHolding else { return nil }
        // nil is the cursor at the edge: released, whatever the margin.
        if let lead = leadSeconds, lead.isFinite, lead >= aheadSeconds - Self.releaseMarginSeconds {
            return nil
        }
        isHolding = false
        return .released
    }
}
