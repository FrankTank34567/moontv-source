import Foundation

/// Post-seek preroll on the software route's decoupled VOD demux loop.
///
/// A seek used to anchor the synchronizer at the target and start it at once. Nothing at the
/// target had been decoded yet: the demuxer lands on the keyframe before the target, every frame
/// from there to the target has to be decoded (and, for 1080i, deinterlaced) and thrown away, and
/// the audio for the target sits behind those packets in file order. The clock therefore ran ahead
/// of everything the loop could deliver, and audio enqueued behind the synchronizer's time is never
/// heard. On a box where MPEG-2 1080i decode plus deinterlace runs barely faster than real time the
/// loop recovers that start deficit only at its small surplus rate: in the Moon TV log of 2026-09-26
/// (Night Desk S28E39, 1080i MPEG-2/AC-3 MKV, Apple TV A12) `[SWDiag] aLead` sat at -0.4 to -0.6 s
/// for 10 to 17 s after a skip, the viewer heard silence for that long, and the display layer
/// dropped 10 to 27 late frames a second meanwhile. The loop could not read ahead to fix it: it
/// only reads past video when the renderer refuses frames, and a renderer fed only late frames
/// never fills.
///
/// With the preroll the seek anchors the clock at the target at rate 0 and the loop holds it there,
/// as a rebuffer hold, until decoded audio leads the target by
/// `AudioLookaheadPolicy.rebufferResumeLeadSeconds`. With the clock stopped the renderer fills after
/// a few frames, video parks, and the audio lead builds at read speed. Picture and sound then start
/// together. Every exit the rebuffer hold already has applies unchanged: the parked-video cap
/// (an audio track that produces nothing), end of media, a superseding seek, and `play()`.
enum SWSeekPrerollPolicy {
    /// Whether a seek on this session prerolls. Mirrors the demux loop's `decoupleAudio`: only the
    /// decoupled VOD loop has a rebuffer hold that can release it. Live keeps its own paths, and a
    /// loop that has exited (end of media) could never release a stopped clock.
    static func prerolls(isLive: Bool, hasAudioDecoder: Bool, hasAudioOutput: Bool,
                         demuxLoopRunning: Bool) -> Bool {
        !isLive && hasAudioDecoder && hasAudioOutput && demuxLoopRunning
    }

    /// The rate a landing seek anchors the synchronizer at. A paused seek stays at 0 as before; a
    /// playing seek that prerolls also anchors at 0 and the loop starts the clock.
    static func anchorRate(resumeIntent: Bool, lastRate: Float, prerolls: Bool) -> Float {
        (resumeIntent && !prerolls) ? lastRate : 0
    }

    /// Whether `play()` after a paused seek starts the clock itself. While the seek's preroll has
    /// not been taken up by the loop the clock stays stopped and the loop starts it; starting it here
    /// would put the clock back ahead of the undecoded target, which is the silence this exists for.
    static func playStartsClock(clockArmed: Bool, prerollPending: Bool) -> Bool {
        clockArmed && !prerollPending
    }

    /// The same question once the loop has taken the request up (E-5, review 2026-11-07). A taken
    /// preroll is no longer pending, so the rule above said yes while the loop was still holding the
    /// clock for audio: a viewer who paused during that hold and played again had the clock started
    /// ahead of the undecoded target, the silence this policy exists to remove. `clockHeld` is the
    /// loop's hold in force (`SWClockHold.isHeld`, any kind: preroll, VOD exhaustion, live underrun),
    /// and while it is, the loop starts the clock when its condition is met.
    static func playStartsClock(clockArmed: Bool, prerollPending: Bool, clockHeld: Bool) -> Bool {
        playStartsClock(clockArmed: clockArmed, prerollPending: prerollPending) && !clockHeld
    }
}

/// Hand-off of one seek's preroll request from the seek path (main actor) to the demux thread.
/// Keyed by seek generation so a request never outlives the seek that made it: a newer seek's
/// request replaces it, and the loop only takes a request for the generation it is running.
final class SWSeekPrerollLatch: @unchecked Sendable {
    private let lock = NSLock()
    private var pending: UInt64?

    func request(generation: UInt64) {
        lock.lock()
        pending = generation
        lock.unlock()
    }

    /// True once, for the generation the request was made for. An older request is stale and is
    /// dropped. A NEWER one is left alone: the loop can still be finishing an iteration of the
    /// previous generation when the next seek lands and requests, and consuming that request
    /// there would leave the new seek's clock stopped with nothing responsible for starting it.
    func take(generation: UInt64) -> Bool {
        lock.lock()
        defer { lock.unlock() }
        guard let p = pending, p <= generation else { return false }
        pending = nil
        return p == generation
    }

    func isPending(generation: UInt64) -> Bool {
        lock.lock()
        defer { lock.unlock() }
        return pending == generation
    }

    func cancel() {
        lock.lock()
        pending = nil
        lock.unlock()
    }
}

extension SWSeekPrerollPolicy {
    /// Whether a load at `startSeconds` prerolls. A start at a position is a seek in all but name:
    /// the demuxer lands on the keyframe before it and the first audio buffer, which arms the clock,
    /// is from before it. Moon TV, 2026-09-26: the programme handed back after a Calm interlude at
    /// 5510.34 s armed at rate 1 and `[SWDiag] aLead` sat at -0.40 to -0.08 s for 9 s (silence).
    /// A start from zero keeps its old arming: the first buffer is the first sample of the file.
    /// The loop is not running yet at load, so there is no loop-running condition here; the
    /// request waits for the loop's first audio buffer.
    static func startPrerolls(isLive: Bool, hasAudioDecoder: Bool, hasAudioOutput: Bool,
                              startSeconds: Double) -> Bool {
        !isLive && hasAudioDecoder && hasAudioOutput && startSeconds > 0
    }

    /// The rate the demux loop arms the clock at on its first audio buffer: stopped when a start
    /// preroll is waiting to take it up, the transport rate otherwise.
    static func armRate(prerollPending: Bool, currentRate: Float) -> Float {
        prerollPending ? 0 : currentRate
    }
}
