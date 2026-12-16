import Foundation

/// The software host's own clock holds, as one level the host can read (review 2026-11-07, E-1 and
/// E-5).
///
/// The software route stops its master clock itself in four places: the post-seek preroll and the
/// start-position preroll (`SWSeekPrerollPolicy`), the VOD audio-lead exhaustion and the live-edge
/// underrun (`AudioLookaheadPolicy.clockAction`). Each is a `rebuffering` flag private to the loop
/// that set it, so nothing outside the loop could tell a held clock from a stopped one: `play()`
/// after a viewer pause restarted a clock the loop was still holding for audio (the silence after a
/// seek the preroll exists to remove), and the engine published `.playing` with a still position for
/// the length of every hold, which a host reads as a frozen picture.
///
/// The loops mark `begin()` where they stop the clock and `end()` where they start it again; the host
/// reads `isHeld` in `play()` and turns a hold that lasts into the published rebuffer level
/// (`SWRebufferPublication`). Thread-safe: the loops write from their own threads, the host reads on
/// the main actor, and the observer is called on the writer's thread and hops itself.
final class SWClockHold: @unchecked Sendable {
    private let lock = NSLock()
    private var held = false
    private var observer: (@Sendable (Bool) -> Void)?

    /// Called on every edge, on the thread that made it, with the new level.
    func setObserver(_ observer: (@Sendable (Bool) -> Void)?) {
        lock.lock()
        self.observer = observer
        lock.unlock()
    }

    var isHeld: Bool {
        lock.lock()
        defer { lock.unlock() }
        return held
    }

    /// The loop stopped the clock for a hold. Idempotent.
    func begin() {
        lock.lock()
        guard !held else { lock.unlock(); return }
        held = true
        let observer = self.observer
        lock.unlock()
        observer?(true)
    }

    /// The loop started the clock again (or gave the hold up). Idempotent.
    func end() {
        lock.lock()
        guard held else { lock.unlock(); return }
        held = false
        let observer = self.observer
        lock.unlock()
        observer?(false)
    }
}

/// When a software-route clock hold becomes the engine's published rebuffer level (E-1).
///
/// The contract, which the host reads through `AetherEngine.isBuffering` / `playbackPhase ==
/// .rebuffering`: a hold that has lasted `thresholdSeconds` without a break is published, and the
/// level clears the instant the clock runs again. A hold shorter than the threshold is never
/// published, so the ordinary post-seek preroll (100 to 500 ms on a LAN source) and a one-second
/// underrun refill show no spinner; a live-edge underrun, which waits for two seconds of audio lead
/// before it resumes, and a VOD exhaustion, which waits for four, do. A viewer pause clears the level
/// (`.paused` is what the engine then publishes) and a clock that stops with no hold in force is not
/// buffering at all: that is the wedge `SWClockWedgePolicy` reports.
enum SWRebufferPublication {
    static let thresholdSeconds: TimeInterval = 1.0

    /// Whether a hold that has lasted `heldSeconds` is published.
    static func publishes(heldSeconds: TimeInterval, threshold: TimeInterval = thresholdSeconds) -> Bool {
        heldSeconds.isFinite && heldSeconds >= threshold
    }
}

/// Detects the 2026-11-06 wedge on the software route: the master clock told to run, audio queued
/// ahead of it, nothing wrong reported by the renderer, and the clock not moving.
///
/// The report's signature was `[SWDiag] clk` frozen from the first frame, `dclk=0.00`, `aLead=4.00`,
/// `enq/rd/dec/aud +0`, renderer.error nil, after `AudioOutput setRate 1.0`. No path in the host can
/// produce that: every place the host stops the clock is a hold (`SWClockHold`), a viewer pause, a
/// zero rate from the host, or the end-of-media park, and each is excluded here. What is left is the
/// synchronizer's timebase, which runs on the audio device clock, not advancing: the box, or its
/// HDMI/audio path, is wedged, and a restart is what fixed it both times.
///
/// Published as a LEVEL (`SoftwarePlaybackHost.isClockWedgeSuspected`, mirrored by
/// `AetherEngine.softwareClockWedgeSuspected`), not as a failure (verification 2026-11-07). The same
/// signature has one innocent cause the host cannot see: AVSampleBufferRenderSynchronizer.h, "The
/// rate can also change at any time, without any action by the client of the render synchronizer.
/// For example ... if the app's playback is interrupted ... the rate will automatically be set to
/// zero." The engine's own interruption handling then resumes with `play()`; a failure three seconds
/// in would end that session instead. A host's own frozen-picture rule reads the level as evidence
/// over its longer window and with its own exclusions (the Moon TV host: 30 s, the position never
/// moved on the tune, no pause, no background).
///
/// Pure: the host feeds it one reading per 0.25 s time tick.
enum SWClockWedgePolicy {
    /// Whether the host also publishes the wedge as the `.softwareClockWedged` failure. False, for
    /// the reason above; the kind stays defined so a host matching it keeps compiling.
    static let reportsAsFailure = false

    /// Ticks (0.25 s each) the clock must sit still, qualified, before the wedge is reported: 3 s.
    static let wedgeTicks = 12
    /// Decoded audio the renderer must hold ahead of the clock for a still clock to count: a clock
    /// with nothing queued may legitimately wait on the first buffer.
    static let minimumAudioLeadSeconds = 0.5

    /// Whether this tick's reading is one of a clock that ought to be moving.
    /// - `expectedRunning`: the host's own intent is rate > 0 and no viewer pause.
    /// - `held`: a loop hold is in force (`SWClockHold.isHeld`).
    /// - `parkedAtEnd`: the end-of-media park.
    /// - `audioLeadSeconds`: the renderer's last enqueued PTS minus the clock (nan when unknown).
    /// - `rendererErrorCode`: the audio renderer's error, which names a different fault.
    static func qualifies(clockArmed: Bool,
                          expectedRunning: Bool,
                          held: Bool,
                          parkedAtEnd: Bool,
                          audioLeadSeconds: Double,
                          rendererErrorCode: Int?) -> Bool {
        guard clockArmed, expectedRunning, !held, !parkedAtEnd, rendererErrorCode == nil else { return false }
        return audioLeadSeconds.isFinite && audioLeadSeconds >= minimumAudioLeadSeconds
    }

    /// The still-tick count after one reading: reset by a clock that moved or a reading that does not
    /// qualify, otherwise one more.
    static func stillTicks(previous: Int, clockMoved: Bool, qualifies: Bool) -> Int {
        guard qualifies, !clockMoved else { return 0 }
        return previous + 1
    }

    /// Whether `stillTicks` has reached the wedge.
    static func isWedged(stillTicks: Int) -> Bool {
        stillTicks >= wedgeTicks
    }
}
