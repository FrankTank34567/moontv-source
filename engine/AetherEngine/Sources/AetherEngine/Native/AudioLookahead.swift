import Foundation

/// Decision core for the live feeder's audio look-ahead pump (#107 audio chopping).
///
/// The combined feeder loop paces on the VIDEO renderer's queue, so interleaved audio can
/// never build more lead over the synchronizer clock than the video queue allows (<1 s
/// measured). On devices where software 1080i decode + deinterlace runs near or below
/// real time, that lead is zero and every feeder stall is an audible dropout. The pump
/// feeds audio packets from the DVR ring ahead of the combined cursor, bounded by
/// `targetLeadSeconds`, so audio delivery is independent of video decode pace.
enum AudioLookaheadPolicy {
    /// Decoded-audio lead the pump maintains over the synchronizer clock. Bounds renderer
    /// memory (~1.5 MB PCM at 4 s stereo Float32 48 kHz) while surviving multi-second
    /// feeder stalls.
    static let targetLeadSeconds = 4.0

    /// Pre-arm packet budget per pump pass: enough to coax first buffers out of a
    /// delay-heavy decoder so the clock can arm, without racing through the whole ring
    /// when a track never produces output.
    static let preArmPacketBudget = 64

    enum Verdict: Equatable {
        case feed
        case stop
    }

    /// Live-edge underrun handling: when the source itself delivers below real time and the
    /// pump drains the ring at the edge, the free-running synchronizer clock would outrun the
    /// stream permanently (every later sample arrives in the clock's past = continuous
    /// chopping that never recovers). Pause the clock and rebuffer instead, exactly like the
    /// native path's AVPlayer stall handling.
    static let underrunPauseLeadSeconds = 0.15
    static let rebufferResumeLeadSeconds = 2.0

    enum ClockAction: Equatable {
        case none
        case pauseForRebuffer
        case resume
    }

    /// - Parameter resumeLeadSeconds: the lead a paused clock waits for before it runs again.
    ///   The default is the live edge's `rebufferResumeLeadSeconds`: at the edge there is no more
    ///   than the broadcast has produced. A VOD underrun has the whole file behind it and passes
    ///   `targetLeadSeconds`, so the clock comes back with its full runway rather than half of it
    ///   (a 2 s resume on the 2026-10-04 trace bought ~3 s before the next pause).
    static func clockAction(
        rebuffering: Bool,
        lastFedAudioPTS: Double,
        clockSeconds: Double,
        atRingEnd: Bool,
        sourceEnded: Bool,
        resumeLeadSeconds: Double = rebufferResumeLeadSeconds
    ) -> ClockAction {
        let lead = lastFedAudioPTS.isFinite ? lastFedAudioPTS - clockSeconds : 0
        if rebuffering {
            // sourceEnded: nothing more will arrive; resume and drain what is queued.
            return (lead >= resumeLeadSeconds || sourceEnded) ? .resume : .none
        }
        // Only a DRY ring at the edge is a source underrun. A low lead with packets still
        // in the ring is decode lag; the next pump pass refills it without touching the clock.
        return (atRingEnd && !sourceEnded && lead < underrunPauseLeadSeconds) ? .pauseForRebuffer : .none
    }

    static func decide(
        clockArmed: Bool,
        preArmPacketsFed: Int,
        lastFedAudioPTS: Double,
        clockSeconds: Double
    ) -> Verdict {
        guard clockArmed else {
            // Before arming the clock reads garbage, so lead is meaningless; feed a bounded
            // burst until the first decoded buffers arm it.
            return preArmPacketsFed < preArmPacketBudget ? .feed : .stop
        }
        // Deliberately not gated on renderer.isReadyForMoreMediaData: the audio renderer
        // flips it at ~1.5 s queued, but keeps buffering enqueues fine (AudioOutput.enqueue
        // is unconditional by design). The lead target is the actual bound.
        let lead = lastFedAudioPTS.isFinite ? lastFedAudioPTS - clockSeconds : 0
        return lead < targetLeadSeconds ? .feed : .stop
    }
}

/// Cursor + fed-PTS state for the audio look-ahead pump, shared between the feeder thread
/// (advances) and seek paths (reset alongside the combined feed cursor). Lock-guarded, safe
/// to capture in @Sendable closures.
final class AudioLookaheadState: @unchecked Sendable {
    private let lock = NSLock()
    private var cursor = 0
    private var lastFedPTS = Double.nan
    /// A soundtrack change put the pump BEHIND the combined cursor on purpose
    /// (`resetForTrackSwitch`): the new track's audio from just after the clock lies in packets
    /// the combined cursor has already passed for the picture. Until the pump catches up,
    /// `align` must not raise it and the combined feeder leaves every audio packet to it.
    private var heldBehind = false

    /// Reposition after a DVR seek (mirrors `setFeedCursor`). Clears the fed PTS so the
    /// next pump pass treats lead as zero instead of comparing against a pre-seek PTS.
    func reset(to seq: Int) {
        lock.lock()
        cursor = seq
        lastFedPTS = .nan
        heldBehind = false
        lock.unlock()
    }

    /// Reposition for an in-place soundtrack change (`SWAudioTrackSwitch`): the pump starts again
    /// at `seq`, the new track's first packet just after the clock, which may lie behind the
    /// combined cursor. The picture's cursor is not touched.
    func resetForTrackSwitch(to seq: Int) {
        lock.lock()
        cursor = seq
        lastFedPTS = .nan
        heldBehind = true
        lock.unlock()
    }

    /// True while the pump is catching up from a soundtrack change behind the combined cursor.
    var isHeldBehind: Bool {
        lock.lock()
        defer { lock.unlock() }
        return heldBehind
    }

    /// Raise the cursor to at least `seq` (pump entry alignment with the combined cursor,
    /// self-heals after ring eviction clamps). Raising means the pump lost track of what
    /// was fed, so the stale fed PTS is cleared. Returns the aligned cursor. A pump held behind
    /// by a soundtrack change is left where it is until it has caught up.
    func align(to seq: Int) -> Int {
        lock.lock()
        defer { lock.unlock() }
        if cursor < seq {
            if heldBehind { return cursor }
            cursor = seq
            lastFedPTS = .nan
        } else {
            heldBehind = false
        }
        return cursor
    }

    /// Compare-and-advance from `old`; a concurrent seek reset wins and the fed PTS is not
    /// committed. `fedPTS` is nil for skipped (video / unreadable) entries.
    func advance(from old: Int, fedPTS: Double?) -> Bool {
        lock.lock()
        defer { lock.unlock() }
        guard cursor == old else { return false }
        cursor = old + 1
        if let fedPTS { lastFedPTS = fedPTS }
        return true
    }

    var current: Int {
        lock.lock()
        defer { lock.unlock() }
        return cursor
    }

    var lastFedAudioPTS: Double {
        lock.lock()
        defer { lock.unlock() }
        return lastFedPTS
    }
}
