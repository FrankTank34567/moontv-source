import Foundation

/// `GOPSource` over a live `.software` session's DVR packet ring.
///
/// This is the only GOP source Stage 6 ships, and it is chosen for the same
/// reason `RingStillDecoder` reads the ring rather than opening a second
/// `FrameExtractor`: the bytes a scan wants are already on local disk, already
/// keyframe-indexed, and reading them costs the origin nothing. A tuner
/// (TVHeadend, HDHomeRun, aerial) may have exactly one tuner for the channel
/// being watched, so a scan that opened a second connection could fail to tune
/// at all, or evict the viewer's own stream.
///
/// **Axis conversion.** The ring is keyed on SOURCE pts; everything a viewer
/// sees is on the SESSION axis. The conversion is `source = sessionStartPts +
/// session`, which is exactly what `SoftwarePlaybackHost.ringScrubStill` and
/// `seekLiveDVR` already do. `sessionStartPts` is read through a closure rather
/// than captured by value because the host guards it with `liveEdgeLock` and
/// updates it; a value captured at construction would drift and every scan
/// position would be wrong by the drift.
///
/// **Threading.** `PacketRingBuffer` is `@unchecked Sendable` and guards its own
/// index, so this type holds no mutable state of its own and needs no lock. It
/// is safe to call from the trick-play decode queue while the demux thread
/// appends.
final class RingGOPSource: GOPSource, @unchecked Sendable {

    private let ring: PacketRingBuffer

    /// Reads the host's current `sessionStartPts` under whatever lock the host
    /// uses. See the axis note above for why this is a closure.
    private let sessionStartPts: @Sendable () -> Double

    init(ring: PacketRingBuffer, sessionStartPts: @escaping @Sendable () -> Double) {
        self.ring = ring
        self.sessionStartPts = sessionStartPts
    }

    // MARK: - Axis

    private func session(fromSource pts: Double) -> Double { pts - sessionStartPts() }
    private func source(fromSession seconds: Double) -> Double { sessionStartPts() + seconds }

    // MARK: - Bounds

    var floorSessionSeconds: Double? {
        guard let b = ring.keyframeBounds() else { return nil }
        return session(fromSource: b.first.pts)
    }

    var ceilingSessionSeconds: Double? {
        guard let b = ring.keyframeBounds() else { return nil }
        return session(fromSource: b.last.pts)
    }

    // MARK: - Planning

    func gop(containing sessionSeconds: Double) -> GOPPlan? {
        guard let startSeq = ring.seq(forKeyframeAtOrBefore: source(fromSession: sessionSeconds)) else {
            // No retained keyframe at or before the target. That is the
            // "already evicted, or not reached yet" case, and it is the answer.
            // `RingStillDecoder` records at length why falling back to
            // `firstKeyframeSeq()` here is not a rough answer but a wrong one:
            // it paints the oldest retained picture under the caller's marker.
            return nil
        }
        return plan(fromKeyframeSeq: startSeq)
    }

    func nextGOP(after plan: GOPPlan) -> GOPPlan? {
        guard let next = ring.keyframeSeq(after: plan.startSeq) else { return nil }
        return self.plan(fromKeyframeSeq: next)
    }

    func previousGOP(before plan: GOPPlan) -> GOPPlan? {
        guard plan.startSeq > 0,
              let prev = ring.keyframeSeq(atOrBefore: plan.startSeq - 1) else { return nil }
        return self.plan(fromKeyframeSeq: prev)
    }

    func packets(for plan: GOPPlan) -> [PacketRingBuffer.Packet] {
        guard plan.endSeq >= plan.startSeq else { return [] }
        return ring.packets(seqRange: plan.startSeq...plan.endSeq)
    }

    // MARK: - Internal

    /// Build a plan around a seq that is known to BE a keyframe.
    ///
    /// The open-ended case is the live edge and is not an error: the newest GOP
    /// has no closing keyframe yet, so its `endSeq` is the newest retained entry
    /// and `endSessionSeconds` is set equal to the start rather than to a made-up
    /// future time. A caller that treats `endSessionSeconds` as a duration would
    /// otherwise get a span it can neither decode nor present.
    private func plan(fromKeyframeSeq startSeq: Int) -> GOPPlan? {
        guard let startPts = ring.pts(atSeq: startSeq) else { return nil }
        let startSession = session(fromSource: startPts)

        if let nextKF = ring.keyframeSeq(after: startSeq) {
            // `pts(atSeq:)` can return nil if eviction removed the next keyframe
            // between the two calls. Degrading to the open-ended shape is right:
            // the GOP is still decodable, only its end is no longer known.
            let endSession = ring.pts(atSeq: nextKF).map { session(fromSource: $0) } ?? startSession
            return GOPPlan(startSeq: startSeq,
                           endSeq: nextKF - 1,
                           startSessionSeconds: startSession,
                           endSessionSeconds: endSession,
                           isOpenEnded: false)
        }

        let end = ring.seqBounds.end - 1
        guard end >= startSeq else { return nil }
        return GOPPlan(startSeq: startSeq,
                       endSeq: end,
                       startSessionSeconds: startSession,
                       endSessionSeconds: startSession,
                       isOpenEnded: true)
    }
}
