import Foundation

// The audio renderer dropped what it was holding, or wants to be fed again from the playhead.
//
// WHY (Moon TV, the A19, 2026-11-26): "Picking additional AirPlay speakers over a picture
// with small picture on caused a ton of stuttering in image and audio." The software route keeps
// `AudioLookaheadPolicy.targetLeadSeconds` (4 s) of decoded audio queued in the renderer. Apple,
// AVSampleBufferAudioRenderer.h (27.2 SDK), on AVSampleBufferAudioRendererWasFlushedAutomatically-
// Notification: "The renderer may flush enqueued media data when the user routes playback to a new
// destination ... When an automatic flush occurs, the attached render synchronizer's timebase will
// remain running at its current rate. It is typically best to respond to this notification by
// enqueueing media data with timestamps starting at the timebase's current time." And on the
// OutputConfigurationDidChange notification: "the client can flush the renderer and re-enqueue the
// sample buffers from the current media playhead". Apple's "Implementing flexible enhanced
// buffering for your content" (the AirPlay article for this renderer and synchronizer) makes the
// same observer step 2: "re-enqueue audio data starting from the time the flush occurred."
//
// The engine did neither (AudioReceiverPath.swift said so: "The legacy path does not act on ... the
// automatic-flush and output-configuration notifications"). After a route change the renderer held
// nothing, while the look-ahead pump still counted 4 s queued and fed on from 4 s ahead of the clock:
// up to 4 s of silence per route change, and every speaker joining or leaving a multi-room AirPlay
// group is a route change. Now the notification posts here, and the live feeder's pump (the one
// thread that enqueues on that route) takes it up: flush, then feed again from where the lost audio
// began, so a route change is a short mute and the picture's clock is never touched.

/// What the renderer reported.
enum AudioRefeedReason: String, Sendable, Equatable {
    /// AVSampleBufferAudioRendererWasFlushedAutomaticallyNotification: the queued audio is gone.
    case flushedAutomatically
    /// AVSampleBufferAudioRendererOutputConfigurationDidChangeNotification: the output hardware no
    /// longer matches what is queued (HDMI 5.1 to an AirPlay stereo group, for one).
    case outputConfigurationChanged
}

/// One refeed for the pump to take up: every notification since the last take, folded.
struct AudioRefeedRequest: Equatable, Sendable {
    /// `.flushedAutomatically` when any folded notification was a flush (the audio is gone, so it
    /// must be fed again whatever the rate limit on configuration changes says).
    let reason: AudioRefeedReason
    /// The earliest flush time the folded notifications carried (AVSampleBufferAudioRendererFlushTimeKey,
    /// "the presentation timestamp of the first enqueued sample that was flushed"), NaN when none did.
    let flushTimeSeconds: Double
    /// How many notifications were folded into this request.
    let notifications: Int
}

/// The hand-off between the renderer's notifications (posted "on an arbitrary thread") and the one
/// thread that enqueues. Lock-guarded; the pump polls `take()` once per pass, which is cheap.
final class AudioRefeedLatch: @unchecked Sendable {
    private let lock = NSLock()
    private var pending: AudioRefeedRequest?
    private var _posted = 0

    func post(_ reason: AudioRefeedReason, flushTimeSeconds: Double = .nan) {
        lock.lock()
        defer { lock.unlock() }
        _posted += 1
        guard let p = pending else {
            pending = AudioRefeedRequest(reason: reason, flushTimeSeconds: flushTimeSeconds, notifications: 1)
            return
        }
        let flushed = p.reason == .flushedAutomatically || reason == .flushedAutomatically
        let earliest: Double
        switch (p.flushTimeSeconds.isFinite, flushTimeSeconds.isFinite) {
        case (true, true): earliest = min(p.flushTimeSeconds, flushTimeSeconds)
        case (true, false): earliest = p.flushTimeSeconds
        case (false, _): earliest = flushTimeSeconds
        }
        pending = AudioRefeedRequest(
            reason: flushed ? .flushedAutomatically : .outputConfigurationChanged,
            flushTimeSeconds: earliest, notifications: p.notifications + 1)
    }

    /// The folded request, cleared. Nil when nothing was posted since the last take.
    func take() -> AudioRefeedRequest? {
        lock.lock()
        defer { lock.unlock() }
        let p = pending
        pending = nil
        return p
    }

    /// Drops anything pending (a seek or a new session flushes and re-feeds on its own).
    func clear() {
        lock.lock()
        pending = nil
        lock.unlock()
    }

    /// Every notification ever posted, for the diagnostic line.
    var posted: Int {
        lock.lock()
        defer { lock.unlock() }
        return _posted
    }
}

/// Where the live feeder's look-ahead pump starts again. Pure; unit-tested.
enum AudioRefeedPolicy {

    /// Packet timestamps and the decoder's buffer timestamps differ by up to a frame; a packet that
    /// starts this little before the flush time is fed again rather than skipped.
    static let flushTimeToleranceSeconds = 0.05

    /// A configuration change with nothing lost is answered at most this often: re-enqueueing is
    /// what reconfigures the hardware, and a change that kept firing must not keep muting the sound.
    /// An automatic flush is always answered, its audio is already gone.
    static let configurationRefeedMinIntervalSeconds = 5.0

    /// Whether to act on `request` now. `secondsSinceLastRefeed` is nil before the first one.
    static func shouldRefeed(_ request: AudioRefeedRequest, clockArmed: Bool,
                             secondsSinceLastRefeed: Double?) -> Bool {
        // Before the clock is armed nothing is playing yet; the arm path feeds from scratch.
        guard clockArmed else { return false }
        if request.reason == .flushedAutomatically { return true }
        guard let since = secondsSinceLastRefeed else { return true }
        return since >= configurationRefeedMinIntervalSeconds
    }

    /// The sequence the pump feeds from again.
    ///
    /// - `combinedCursor`: the combined (video) loop's cursor. The pump never feeds below it: its
    ///   entry alignment raises it there, and the audio before it went to the renderer with the video
    ///   it sits beside, i.e. within the video queue's lead of the clock.
    /// - `pumpCursor`: where the pump had got to. Everything from the combined cursor to here was
    ///   handed to the renderer, so the restart lies in between.
    /// - `firstAudioAtOrAfterFlush`: the ring's first audio entry at or after the flush time (less the
    ///   tolerance), when the notification carried one. Audio before the flush time was rendered
    ///   before the flush and is not fed twice.
    ///
    /// - `flushTimeAfterAllFedAudio`: the flush time lies after the last audio the pump fed, so
    ///   nothing it handed over was lost and there is nothing to feed twice.
    ///
    /// Without a usable flush time (a configuration change, or a time before the fed span) the
    /// restart is the combined cursor: as close to the playhead as the pump can go.
    static func restartSeq(combinedCursor: Int, pumpCursor: Int, firstAudioAtOrAfterFlush: Int?,
                           flushTimeAfterAllFedAudio: Bool = false) -> Int {
        if let s = firstAudioAtOrAfterFlush, s >= combinedCursor, s <= pumpCursor { return s }
        if flushTimeAfterAllFedAudio, pumpCursor >= combinedCursor { return pumpCursor }
        return combinedCursor
    }
}
