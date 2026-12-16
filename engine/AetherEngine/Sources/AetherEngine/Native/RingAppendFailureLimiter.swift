import Foundation

/// Rate limit for the DVR ring's append-failure log line (fix F18, APP-MEMORY-LIMITS-AUDIT-2026-09-24
/// row P2).
///
/// The live reader appends every A/V packet to the ring, about 80 a second on an aerial channel, and
/// the feeder plays from the ring. An append that throws (a full tmp volume, a chunk file that cannot
/// be created) therefore loses that packet to the picture as well as to the rewind buffer. It used to
/// be a silent `try?`, so a disk that filled mid-programme showed up as a frozen picture with nothing
/// in the log. One line per failure would be 80 lines a second, so this allows, per `interval`:
/// - at most one failure line, carrying how many failures it covers (the first failure after a
///   quiet interval is logged at once);
/// - at most one "recovered" line, and only after a failure line, when an append next succeeds.
///
/// A flapping disk (fail, succeed, fail, ...) therefore writes two lines per interval at most. The
/// cost: failures that fall inside an interval after a logged one are only counted, and reach the
/// log with the next failure line or recovery line, so a short burst that ends inside the interval
/// shows as one failure line, one recovery line with the full count, and nothing between.
///
/// Value type, owned by the reader loop's thread; not thread-safe and not meant to be.
struct RingAppendFailureLimiter {
    struct Report: Equatable {
        /// Failures since the previous failure line, including this one.
        let sinceLastLine: Int
        /// Failures for the life of this limiter (one reader session).
        let total: Int
    }

    let interval: TimeInterval
    private var lastFailureLineAt: TimeInterval?
    private var sinceLastLine = 0
    private var sinceRecoveryLine = 0
    private var failing = false
    private var awaitingRecoveryLine = false
    private(set) var total = 0

    init(interval: TimeInterval = 10) {
        self.interval = interval
    }

    /// Record a failure at `now` (seconds on any monotonic clock). Returns what to log, or nil to stay
    /// quiet.
    mutating func noteFailure(now: TimeInterval) -> Report? {
        total += 1
        sinceLastLine += 1
        sinceRecoveryLine += 1
        failing = true
        if let last = lastFailureLineAt, now - last < interval { return nil }
        let report = Report(sinceLastLine: sinceLastLine, total: total)
        lastFailureLineAt = now
        sinceLastLine = 0
        awaitingRecoveryLine = true
        return report
    }

    /// Record a success. Returns how many appends failed since the previous recovery line when a
    /// recovery line is due, else nil. While nothing is failing this is one comparison, which is what
    /// the reader's hot path pays.
    mutating func noteSuccess() -> Int? {
        guard failing else { return nil }
        failing = false
        guard awaitingRecoveryLine else { return nil }
        awaitingRecoveryLine = false
        let n = sinceRecoveryLine
        sinceRecoveryLine = 0
        return n
    }

    /// Free space on the volume the ring spools to, in MB, for the failure line: whether the disk is
    /// full is the first thing a reader of that line needs to know.
    static func tmpFreeMB() -> Int64? {
        ScratchDirectories.tmpVolumeFreeBytes().map { $0 >> 20 }
    }
}
