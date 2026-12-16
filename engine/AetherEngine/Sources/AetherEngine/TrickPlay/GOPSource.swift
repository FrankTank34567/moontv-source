import Foundation

/// One decodable unit of a trick-play scan: a keyframe and everything that
/// depends on it, described on BOTH axes the scan needs.
///
/// Why both axes. Planning and stepping happen in the sequence-number domain,
/// where arithmetic is exact (`PacketRingBuffer.keyframeSeq(after:)` explains
/// why stepping through seconds is not). Presentation happens on the session
/// seconds axis, because that is the axis `AetherEngine.currentTime` and the
/// progress bar use. Carrying both means the controller never has to convert,
/// and never has to guess an epsilon.
struct GOPPlan: Sendable, Equatable {

    /// Ring sequence of the keyframe that opens this GOP.
    let startSeq: Int

    /// Ring sequence of the last entry belonging to this GOP, inclusive. That
    /// is one before the next keyframe, or the newest retained entry when this
    /// is the GOP currently being written.
    let endSeq: Int

    /// Presentation time of `startSeq` on the session seconds axis.
    let startSessionSeconds: Double

    /// Presentation time of the NEXT GOP's keyframe on the session axis, or
    /// `startSessionSeconds` again when this GOP is still open. Used as the
    /// exclusive upper edge when deciding which GOP holds a position, never as
    /// a frame time.
    let endSessionSeconds: Double

    /// True when the closing keyframe has not been appended yet, i.e. this is
    /// the GOP the live writer is still filling. A scan may decode it, but its
    /// `endSeq` is a snapshot that will be stale by the next tick, so it must
    /// never be cached across ticks.
    let isOpenEnded: Bool

    /// Entries this GOP spans, video and audio together. The count a caller
    /// must budget file reads against, NOT a frame count: the ring is a mixed
    /// store and `RingStillDecoder` measures 120-180 entries per GOP at a
    /// 30 fps video / ~43 fps audio TS interleave.
    var entrySpan: Int { endSeq - startSeq + 1 }
}

/// Where a trick-play scan gets its packets.
///
/// Deliberately narrow, and deliberately NOT a demuxer abstraction. The only
/// conformer this stage ships is `RingGOPSource`, over the DVR ring a
/// `.software` live session already keeps. A demuxer-backed conformer is Stage
/// 8 work: its route is blocked on the MPEG-TS reposition fault and it opens a
/// second connection to the origin, which on a tuner means a second tuner
/// request for a channel the box may have one tuner for.
///
/// Every method is allowed to return nil. A live ring evicts from the front
/// while a scan reads it, so "that GOP is gone now" is an ordinary answer and
/// the scan's floor, not a fault.
protocol GOPSource: AnyObject, Sendable {

    /// Oldest position a scan can start decoding at, on the session seconds
    /// axis, or nil when there is nothing decodable yet. This is the real floor
    /// of a reverse scan: below it the source holds no keyframe, so there is
    /// nothing to show, however much the progress bar claims.
    var floorSessionSeconds: Double? { get }

    /// Newest position a scan can start decoding at, on the session seconds
    /// axis. Reported off the last KEYFRAME, not the last packet: a scan cannot
    /// present what it cannot start decoding.
    var ceilingSessionSeconds: Double? { get }

    /// The GOP holding `sessionSeconds`, or nil when the source has evicted it
    /// or has not reached it.
    func gop(containing sessionSeconds: Double) -> GOPPlan?

    /// The GOP immediately after `plan`, or nil at the ceiling.
    func nextGOP(after plan: GOPPlan) -> GOPPlan?

    /// The GOP immediately before `plan`, or nil at the floor.
    func previousGOP(before plan: GOPPlan) -> GOPPlan?

    /// This GOP's packets, ascending, unfiltered. Audio is included because the
    /// caller is the only one that knows whether it wants it; a video decoder
    /// drops it on `isVideo`.
    ///
    /// May return fewer packets than `plan.entrySpan`, or none, when eviction
    /// has caught up with the plan between planning and reading.
    func packets(for plan: GOPPlan) -> [PacketRingBuffer.Packet]
}
