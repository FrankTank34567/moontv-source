import Foundation

/// Why a trick-play resource is being released. Carried into `releaseForLifecycle` so a resource can
/// log its own teardown and, later, tell a scan that ended on its own from one the app lifecycle cut
/// short. The raw values are stable because E5.3 publishes the last reason in engine diagnostics.
public enum TrickPlayTeardownReason: String, Sendable, Equatable {
    /// `UIApplication.didEnterBackgroundNotification`. The ship-gate case; see `releasesOnBackground`.
    case appBackgrounded
    /// tvOS: the PiP window closed while the app was already backgrounded, so nothing keeps the app
    /// running any more (`AetherEngine.pictureInPictureActive` didSet, AetherEngine.swift:547-559).
    case pictureInPictureClosedWhileBackgrounded
    /// `stopInternal`. Every load, reload and stop passes through it, so this is the tune-away case.
    case sessionStopped
    /// The scan finished on its own. E2.2: this is the only path that could have kept resources warm,
    /// and `warmWindowSeconds` is zero, so it releases immediately like all the others.
    case scanEnded
    /// The host asked, or the lifecycle adopted a replacement resource and dropped the old one.
    case hostRequested
    /// The frame pool refused past its ceiling and the governor gave up rather than demote further
    /// (`ReverseFramePool.MemoryDemotion.refuse`).
    case memoryCeiling
}

/// A trick-play resource that must not outlive a scan into suspension: a decode context, a pixel
/// buffer pool, an `AVSampleBufferDisplayLayer`, a slab of held frames.
///
/// `releaseForLifecycle` is SYNCHRONOUS by contract, and the reason is the whole point of E2.1. The
/// invariant is that the release completes before `stopInternal` runs, on a call path that itself
/// runs during `didEnterBackground`. An `async` release puts a suspension point between the decision
/// and the work, and a suspension point during backgrounding is exactly where the system is free to
/// suspend the app: the release would then be scheduled but not done, which is the state
/// `teardownVideoForBackground` exists to prevent. See the mediaserverd note at AetherEngine.swift:5422-5425:
/// "on resume that wedged mediaserverd system-wide until reboot."
@MainActor
public protocol TrickPlayLifecycleResource: AnyObject {
    func releaseForLifecycle(_ reason: TrickPlayTeardownReason)
}

/// E2.1: the seam every trick-play resource hangs off, so that the engine's existing teardown paths
/// have exactly one thing to call and cannot forget a resource that was added later.
///
/// INVARIANT (a ship gate, not polish): no GPU-backed or decode-session resource created by trick
/// play may outlive a scan into suspension.
///
/// The lifecycle holds at most one resource, and holds it WEAKLY. Stage 6's controller owns its own
/// resources; this object exists to be told about them, not to keep them alive. A weak reference also
/// means a resource that was already deallocated cannot be double-released.
@MainActor
final class TrickPlayLifecycle {

    private weak var resource: (any TrickPlayLifecycleResource)?

    /// Instrumentation, so the ship-gate invariant is observable rather than asserted. E5.3 publishes
    /// these; a test that backgrounds a live scan checks `releaseCount` moved and
    /// `isHoldingResources` went false, which is a stronger statement than "we called the method".
    private(set) var releaseCount = 0
    private(set) var lastReason: TrickPlayTeardownReason?

    var isHoldingResources: Bool { resource != nil }

    /// Adopt a resource. Any resource already held is released first with `.hostRequested`: two live
    /// decode contexts is the resource contention E3.1 was reshaped to avoid, so the seam refuses to
    /// be the thing that creates a pair.
    func adopt(_ newResource: any TrickPlayLifecycleResource) {
        if let existing = resource, existing !== newResource {
            existing.releaseForLifecycle(.hostRequested)
        }
        resource = newResource
    }

    /// Release whatever is held. Returns true if something was actually released, so a caller that
    /// wants to log can log only when it mattered. Idempotent: the second call on the same reason
    /// finds nothing and returns false, which is why the engine can afford belt-and-braces hooks on
    /// every teardown path without worrying about which one runs first.
    @discardableResult
    func releaseAll(_ reason: TrickPlayTeardownReason) -> Bool {
        guard let held = resource else { return false }
        resource = nil
        releaseCount += 1
        lastReason = reason
        held.releaseForLifecycle(reason)
        return true
    }

    // MARK: - Pure policy (nonisolated, so it is unit-tested with no engine and no lifecycle)

    /// Does entering the background release trick play? Yes, for every `BackgroundAction`, and the
    /// exhaustive switch is deliberate: a case added later will not compile until someone decides,
    /// rather than silently defaulting to "keep the decode context".
    ///
    /// This is total because the plan's own placement ("synchronously from
    /// `teardownVideoForBackground()` before `stopInternal`") is not sufficient on this engine. The
    /// three paths it misses were each read off AetherEngine.swift at the line cited below, not
    /// inferred; none of them has been exercised at runtime, because nothing adopts a resource yet:
    ///
    ///  - `backgroundAction` returns `.doNothing` for any state that is not `.playing`/`.paused`
    ///    (AetherEngine.swift:755), and the observer's `case .perform(.doNothing)` returns at
    ///    AetherEngine.swift:5484-5485 WITHOUT calling `teardownVideoForBackground` at all. A scan
    ///    that leaves `state` at `.seeking` or `.loading` therefore backgrounds with no teardown of
    ///    any kind.
    ///  - `.doNothing` is also the audio-backend answer (AetherEngine.swift:750) and both keepalive
    ///    answers (AetherEngine.swift:751-753), and those keep the app running with a live host.
    ///  - `.enterSoftwareAudioOnly` (AetherEngine.swift:5486-5487) keeps the software host running
    ///    and drops only video inside the demux loop; an adopted trick-play context survives it.
    ///
    /// So the release is hooked ABOVE the switch, unconditionally, and this function records that the
    /// unconditionality is the decision rather than laziness.
    nonisolated static func releasesOnBackground(action: AetherEngine.BackgroundAction) -> Bool {
        switch action {
        case .doNothing, .enterSoftwareAudioOnly, .teardownVideo:
            return true
        }
    }

    /// May a scan begin? No while backgrounded, and no outside `.playing`/`.paused`.
    ///
    /// The background half closes the race the hook above opens: the background release runs once, so
    /// anything created after it would live to suspension with nothing left to tear it down. The
    /// state half matches the window `backgroundAction` (AetherEngine.swift:755) is willing to tear
    /// down, so a scan can never exist in a state whose background answer is "leave it alone".
    nonisolated static func mayBegin(isBackgrounded: Bool, state: PlaybackState) -> Bool {
        guard !isBackgrounded else { return false }
        return state == .playing || state == .paused
    }

    /// E2.2, as a named zero rather than a deletion.
    ///
    /// The original design kept the trick decoder alive for 30 s after a scan so a second scan would
    /// not pay the Metal pipeline build again. E3.1 removed the Metal pipeline from the scan path
    /// (single-field `sws_scale`, no deinterlace graph, no `av_hwdevice_ctx_create`), so the window
    /// buys almost nothing and costs having every scan resource alive across the most dangerous 30
    /// seconds in the session. No such window was ever built in this tree, so there is nothing to
    /// delete: run from Sources/AetherEngine,
    /// `grep -rn "warm window\|warmWindow\|warmSeconds\|keepWarm" --exclude-dir=TrickPlay .`
    /// exits 1 with no output.
    ///
    /// It is a constant with a test on it, not an absence, so that a later stage wanting a warm
    /// window has to change something that fails a test instead of quietly reintroducing one.
    nonisolated static var warmWindowSeconds: Double { 0 }
}
