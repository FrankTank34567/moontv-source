import Foundation
import AetherLibavformat
import AetherLibavcodec
import AetherLibavutil

/// Undoes the one wrong guess FFmpeg's MPEG-TS wrap correction makes when a source is opened mid-file
/// and its streams disagree by more than a minute (Moon TV CALM! over live TV, the A12, 2026-11-22).
///
/// FFmpeg corrects 33-bit timestamp overflow with ONE reference per program, taken from the first
/// timestamp it reads minus 60 s (`update_wrap_reference`, `correct_ts_overflow`). Every later
/// timestamp of every stream in the program below that reference is read as wrapped and gets 2^33 added.
/// That is right for a stream that really crossed the wrap and wrong for a stream that merely lags the
/// first one by more than 60 s. The field trace: a buffer recording of a Pluto channel opened 180 s
/// behind live, video first at 673 s, audio at the same bytes at 598 s (the recording's audio lagged its
/// picture by 75 s), so audio arrived as 2^33 + 598 s: the fMP4 audio track sat 26.5 hours after the
/// video, AVPlayer reported playing with no picture, and the first-frame watchdog gave up at 16 s. The
/// lagging stream also steps back by exactly 2^33 when it climbs past the reference, a second artifact.
///
/// Two rules, both blind to which stream is which:
///  - a stream's FIRST timestamp is put on the representation nearest the newest timestamp of the
///    others (only when they are more than half a wrap apart, 13 hours on 33 bits: never real);
///  - a stream's later timestamps fold back when they step by a whole wrap give or take
///    `stepTolerance`, which a 33-bit field cannot express as a real jump.
/// A real discontinuity is never touched: a source that renumbers its clock to zero mid-stream
/// (#405's axis reset, a step of 2^33 minus the minutes it had played) is outside the tolerance and
/// keeps the shape `HLSSegmentProducer.sourceRestartShape` reads.
struct TimestampWrapFold {
    /// Ten seconds, the producer's own discontinuity threshold: a step this close to a whole wrap is
    /// the wrap and nothing else.
    static let stepToleranceSeconds: Double = 10

    private var lastDts: [Int32: Int64] = [:]
    private var newestSeconds: Double?
    private(set) var foldedPackets = 0
    private(set) var firstFoldLogged = false

    /// The ticks to ADD to the packet's pts and dts (0, +wrap or -wrap). Pure: no FFmpeg state is read.
    static func foldTicks(ts: Int64,
                          previousOfStream: Int64?,
                          newestOtherTicks: Int64?,
                          wrapBits: Int32,
                          toleranceTicks: Int64) -> Int64 {
        guard ts != Int64.min, wrapBits > 0, wrapBits < 63 else { return 0 }
        let wrap = Int64(1) << Int64(wrapBits)
        if let previous = previousOfStream {
            let step = ts &- previous
            if abs(step &- wrap) <= toleranceTicks { return -wrap }
            if abs(step &+ wrap) <= toleranceTicks { return wrap }
            return 0
        }
        guard let reference = newestOtherTicks else { return 0 }
        let distance = ts &- reference
        guard abs(distance) > wrap / 2 else { return 0 }
        // Whole wraps to the nearest representation (a lagging stream is one wrap off; never more in
        // practice, but the rounding costs nothing).
        let wraps = (distance + (distance > 0 ? wrap / 2 : -wrap / 2)) / wrap
        return -wraps * wrap
    }

    /// Folds `packet` in place. Returns the ticks applied (0 when nothing changed).
    mutating func apply(to packet: UnsafeMutablePointer<AVPacket>, wrapBits: Int32, timeBase: AVRational) -> Int64 {
        guard wrapBits > 0, wrapBits < 63, timeBase.num > 0, timeBase.den > 0 else { return 0 }
        let ts = packet.pointee.dts != Int64.min ? packet.pointee.dts : packet.pointee.pts
        guard ts != Int64.min else { return 0 }
        let tbSeconds = Double(timeBase.num) / Double(timeBase.den)
        let stream = packet.pointee.stream_index
        let previous = lastDts[stream]
        let newestOther = previous == nil ? newestSeconds.map { Int64(($0 / tbSeconds).rounded()) } : nil
        let delta = Self.foldTicks(ts: ts,
                                   previousOfStream: previous,
                                   newestOtherTicks: newestOther,
                                   wrapBits: wrapBits,
                                   toleranceTicks: Int64(Self.stepToleranceSeconds / tbSeconds))
        if delta != 0 {
            if packet.pointee.pts != Int64.min { packet.pointee.pts &+= delta }
            if packet.pointee.dts != Int64.min { packet.pointee.dts &+= delta }
            foldedPackets += 1
        }
        let folded = ts &+ delta
        lastDts[stream] = folded
        newestSeconds = Double(folded) * tbSeconds
        return delta
    }

    mutating func noteFirstFoldLogged() { firstFoldLogged = true }

    mutating func reset() {
        lastDts.removeAll()
        newestSeconds = nil
        foldedPackets = 0
        firstFoldLogged = false
    }
}
