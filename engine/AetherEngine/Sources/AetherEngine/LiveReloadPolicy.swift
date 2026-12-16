import Foundation

/// Positioning policy for pipeline reloads (audio-track switch, background-return reopen). Pure decisions, testable and centralized so the rule cannot drift across `reloadWithAudioOverride`'s two backend branches and `reloadAtCurrentPosition`.
///
/// Live rules exist because of a device-verified stall (tvOS 26, Jellyfin live `stream.ts`, 2026-06): reloading a live session against the same URL caused Jellyfin to re-serve its transcode backlog (~60 s, segments 0..19) at I/O speed before AVPlayer's first playlist fetch. The pre-readiness seek-to-0 then pointed 60 s behind the live edge while AVPlayer targeted edge-minus-holdback; the item fetched init.mp4 + all segments but never reached `readyToPlay`, parking in `waitingToPlay` forever (frozen frame). Fix: treat any live reload as a fresh join -- no stale-clock resume, no explicit start seek.
enum LiveReloadPolicy {

    /// Start position handed to `loadNative` / `loadSoftware` / `load(url:)`.
    ///
    /// - VOD: pre-reload playhead; positions <= 1 s collapse to nil to skip the seek at head.
    /// - Live: always nil. The DVR window restarts at rejoin; a position would be stale and could wedge AVPlayer against the backlog.
    static func resumePosition(isLive: Bool, currentTime: Double) -> Double? {
        if isLive { return nil }
        return currentTime > 1 ? currentTime : nil
    }

    /// Whether the native host should skip its explicit initial seek and let AVPlayer choose the join position.
    ///
    /// - Live REJOIN: true. Skipping gives AVPlayer edge-minus-holdback (3x TARGETDURATION), same as `loadRemoteHLS`. The zero-tolerance seek-to-0 is the prime suspect for the never-ready AVPlayerItem against Jellyfin's backlog.
    /// - Initial live JOIN: false. The first manifest is held until the 2-segment startup cushion exists; seg0 is already the cushioned edge; the explicit seek-to-0 reinforces it (device-verified; do not change).
    /// - VOD: false. Explicit seek makes replay-from-beginning land at 0:00.
    static func skipInitialSeek(isLive: Bool, isRejoin: Bool) -> Bool {
        isLive && isRejoin
    }

    // MARK: - r7 (2026-10-30): a stall reload rejoins where the viewer was

    /// The live window of the SAME local session a stall reload swaps its item against, on the
    /// AVPlayer axis (the provider's output timeline: `segments[i].startSeconds`).
    struct Window: Equatable {
        /// Start of the first segment the playlist still lists.
        let start: Double
        /// End of the last produced segment (the live edge).
        let edge: Double
        /// The sealed `#EXT-X-TARGETDURATION`, seconds.
        let targetDuration: Double
    }

    /// Where a live STALL reload (`reloadStalledConsumerItem`: same URL, same host, same provider)
    /// starts the fresh item.
    ///
    /// Why: a nil start lets AVPlayer pick edge minus its holdback (3 x TARGETDURATION, 18 s at TD 6).
    /// A stall means the viewer drained the buffer and was sitting at (or near) the edge, so that
    /// join replays the last ~18 s: the "loop" viewers report on every reload (Pluto 10-29, AE#405).
    /// The window here is the engine's own sliding window, not Jellyfin's backlog (the wedge the
    /// nil-start rule was written for was a reload against a server that re-served its backlog from
    /// segment 0), so the presented position is a real, still-listed place to resume.
    ///
    /// - presented inside the window: there (clamped to the edge, never past what exists);
    /// - presented in the window's first target duration (about to slide out before the item's
    ///   first fetch): one target duration in, the nearest place that will still be listed;
    /// - presented already gone (below the window) or not a number: edge minus ONE target
    ///   duration, the freshest place with a whole segment behind it;
    /// - no usable window: nil, AVPlayer's own join (the pre-r7 behaviour).
    static func liveRejoinPosition(presented: Double, window: Window?) -> Double? {
        guard let w = window, w.start.isFinite, w.edge.isFinite, w.targetDuration.isFinite,
              w.targetDuration > 0, w.edge > w.start else { return nil }
        let fresh = max(w.start, w.edge - w.targetDuration)
        guard presented.isFinite, presented >= w.start else { return fresh }
        let firstSafe = min(w.start + w.targetDuration, fresh)
        if presented < firstSafe { return firstSafe }
        return min(presented, w.edge)
    }

    /// The stall reload's start: VOD keeps its anchor; live rejoins per `liveRejoinPosition`.
    static func stallReloadStart(isLive: Bool, anchor: Double, window: Window?) -> Double? {
        isLive ? liveRejoinPosition(presented: anchor, window: window) : anchor
    }

    /// With a rejoin position the item needs its explicit seek; without one AVPlayer joins.
    static func skipInitialSeek(isLive: Bool, isRejoin: Bool, rejoinPosition: Double?) -> Bool {
        skipInitialSeek(isLive: isLive, isRejoin: isRejoin) && rejoinPosition == nil
    }
}
