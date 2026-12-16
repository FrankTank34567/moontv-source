import Foundation

/// The two time axes of a non-live software-route session, and the one conversion between them.
///
/// `SoftwarePlaybackHost` publishes `currentTime` on the session axis: the raw synchronizer clock
/// minus `clockSessionZero`, so a raw off-air transport stream whose PTS starts ~67934 s in reads
/// 0 at its first frame (#107). Everything upstream of the host (the engine's `[0, duration]`
/// clamp, the app's skip and scrub arithmetic) works on that axis. The demuxer reposition, the
/// decoder skip threshold and the synchronizer clock all work on the source axis. `seek(to:)` and a
/// load at a start position take a session-axis number and must add the session zero before
/// handing it down.
///
/// They used to hand it down unconverted. On a source with a large PTS origin that turned a
/// +10 s skip into a reposition before the file's first packet, and an app-side correction
/// (display + offset) was clamped by the engine to `duration` first and became a seek to the end:
/// Night Desk S28E40, 2026-09-27, "not navigable at all".
enum SWSessionAxis {
    /// The session zero to assume for a source whose clock has not yet been armed by a decoded
    /// sample: the container's PTS origin when it is large enough to be a mid-stream origin, else
    /// 0. The same tolerance `SWClockAnchorPolicy` applies, so an ordinary head-of-stream lead-in
    /// (a few hundred ms, a remuxed TS's 1.4 s) stays on the source axis exactly as it always has.
    static func presetSessionZero(
        sourceOriginSeconds: Double,
        toleranceSeconds: Double = SWClockAnchorPolicy.toleranceSeconds
    ) -> Double {
        guard sourceOriginSeconds.isFinite, sourceOriginSeconds > toleranceSeconds else { return 0 }
        return sourceOriginSeconds
    }

    /// A session-axis position moved onto the source axis.
    static func sourceSeconds(sessionSeconds: Double, sessionZero: Double) -> Double {
        sessionSeconds + max(0, sessionZero.isFinite ? sessionZero : 0)
    }

    /// The session zero a seek converts with. Once the clock is armed the zero is settled (resolved
    /// from the first sample, or pinned by an earlier seek or a start-position load). Before that it
    /// is the container origin, which the seek then pins, because the seek arms the clock itself
    /// and the first-sample resolution that would otherwise have measured it never runs.
    static func seekSessionZero(clockArmed: Bool, armedSessionZero: Double,
                                sourceOriginSeconds: Double) -> (zero: Double, pin: Bool) {
        if clockArmed { return (armedSessionZero, false) }
        let preset = presetSessionZero(sourceOriginSeconds: sourceOriginSeconds)
        return (preset, preset > 0)
    }
}
