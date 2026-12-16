import Foundation

/// How far behind live a remote live HLS session over a weak link is held (Moon TV round 12, the phone
/// away from home; the owner 2026-11-01: "I prefer a few more seconds to a minute out of sync with live to
/// tolerate faults").
///
/// - It starts `start` seconds behind (quick to start), with `buffer` seconds of forward buffer asked of
///   AVPlayer, and is never pulled back toward the edge (`automaticallyPreservesTimeOffsetFromLive` is
///   false, so a rebuffer leaves the offset grown instead of skipping what was missed).
/// - After every stall the target moves `step` seconds further back, up to `cap`, and the player is
///   re-anchored there when it is closer to the edge than that (`seekTarget`), so the next hiccup has
///   that much more of the programme already waiting.
/// - Only the viewer's own Live puts it back at `start` (`reset`).
public struct RemoteLiveOffsetPolicy: Equatable, Sendable {
    public let start: Double
    public let buffer: Double
    public let step: Double
    public let cap: Double
    public private(set) var target: Double

    public init(start: Double, buffer: Double, step: Double, cap: Double) {
        self.start = max(0, start)
        self.buffer = max(0, buffer)
        self.step = max(0, step)
        self.cap = max(self.start, cap)
        self.target = self.start
    }

    /// A stall ended: the target moves back one step, capped. Returns the new target.
    @discardableResult
    public mutating func noteStall() -> Double {
        target = min(target + step, cap)
        return target
    }

    /// The viewer asked for live: back to the start offset.
    public mutating func reset() { target = start }

    /// Where to re-anchor after a stall: `liveEdge - target` when the player is closer to the edge
    /// than the target (half a second of slack), never before the seekable start; nil to stay put.
    /// Never a seek toward the edge.
    public func seekTarget(liveEdge: Double, position: Double, seekableStart: Double) -> Double? {
        guard liveEdge > 0 else { return nil }
        let behind = liveEdge - position
        guard behind + 0.5 < target else { return nil }
        let to = max(seekableStart, liveEdge - target)
        return to < position ? to : nil
    }
}
