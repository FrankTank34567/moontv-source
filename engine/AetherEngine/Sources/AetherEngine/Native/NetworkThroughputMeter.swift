import Foundation

/// What AVPlayer's access log says about the link while a remote stream plays (Moon TV round 13,
/// the server scripts the design notes 4.3: the app steps a weak link down when
/// throughput stays under 1.2x the stream's rate for 10 s, before any stall).
///
/// - `observedBitrate` is AVPlayer's own `AVPlayerItemAccessLogEvent.observedBitrate`: the average
///   over the whole log event. Jellyfin's master playlist has one variant, so one event covers the
///   whole session and that average moves slowly; it is reported as AVPlayer gives it.
/// - `recentBitrate` is the same measure over the last few samples only: the change in bytes
///   transferred over the change in active transfer time, which is what tells a link that has just
///   gone weak. Nil until enough transfer time has been seen.
public struct NetworkThroughput: Equatable, Sendable {
    public let observedBitrate: Double?
    public let recentBitrate: Double?

    public init(observedBitrate: Double?, recentBitrate: Double?) {
        self.observedBitrate = observedBitrate
        self.recentBitrate = recentBitrate
    }
}

/// Turns the access log's running totals (bytes transferred, seconds of active transfer) into a
/// recent throughput. Pure, so it is tested without a player.
public struct NetworkThroughputMeter: Equatable, Sendable {
    /// How many sampling intervals with transfer in them make the recent figure.
    public let keep: Int
    /// Less active transfer than this in the kept intervals is too little to judge by.
    public let minimumTransferSeconds: Double

    private var lastBytes: Int64?
    private var lastTransfer: Double?
    private var deltas: [Delta] = []

    private struct Delta: Equatable, Sendable {
        let bytes: Int64
        let seconds: Double
    }

    public init(keep: Int = 4, minimumTransferSeconds: Double = 0.25) {
        self.keep = max(1, keep)
        self.minimumTransferSeconds = max(0, minimumTransferSeconds)
    }

    /// One reading of the log's last event. Returns the recent throughput in bits per second, or nil
    /// while there is not enough transfer to judge.
    ///
    /// Totals that go down mean a new log event (a new item or variant): the baseline starts again and
    /// nothing from the old event is mixed in. An interval with no transfer (the forward buffer is full
    /// and AVPlayer is idle) is not a slow link, so it adds nothing and the last figure stands.
    @discardableResult
    public mutating func note(bytesTransferred: Int64, transferSeconds: Double) -> Double? {
        defer {
            lastBytes = bytesTransferred
            lastTransfer = transferSeconds
        }
        guard let pb = lastBytes, let pt = lastTransfer,
              bytesTransferred >= pb, transferSeconds >= pt,
              transferSeconds.isFinite else {
            deltas.removeAll()
            return nil
        }
        let db = bytesTransferred - pb
        let dt = transferSeconds - pt
        if dt > 0 {
            deltas.append(Delta(bytes: db, seconds: dt))
            if deltas.count > keep { deltas.removeFirst(deltas.count - keep) }
        }
        return recentBitrate
    }

    /// The recent throughput in bits per second over the kept intervals; nil when they hold too
    /// little transfer time.
    public var recentBitrate: Double? {
        let seconds = deltas.reduce(0) { $0 + $1.seconds }
        guard seconds >= minimumTransferSeconds, seconds > 0 else { return nil }
        let bytes = deltas.reduce(Int64(0)) { $0 + $1.bytes }
        return Double(bytes) * 8 / seconds
    }

    /// Forget everything (a new item).
    public mutating func reset() {
        lastBytes = nil
        lastTransfer = nil
        deltas.removeAll()
    }
}
