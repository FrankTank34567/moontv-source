import Foundation
import os

/// The live AVIOReader window high water while memory is short (fix F16,
/// APP-MEMORY-LIMITS-AUDIT-2026-09-24 row P6).
///
/// A live reader ends its connection once `ahead` passes the high water, 64 MB by default
/// (`AVIOReader.liveWinHighWaterDefault`), and that is sized to absorb an IPTV panel's join burst
/// ONCE. `AetherEngine.shedMemory()` engages this for `holdSeconds`; while it is engaged, a live
/// reader connection that STARTS runs at `shedHighWaterBytes` instead.
///
/// **Why only connections that start, and not the one already running.** Ending a live connection
/// is not free the way it is for VOD: the bytes broadcast while the window drains are gone, and the
/// re-request at the frontier rejoins on a corrupt TS packet (see the backpressure block in
/// AVIOReader). A healthy live connection plateaus at its join burst and holds it, so cutting the
/// high water under it would end it on the next delivery and cost the viewer a glitch in exchange
/// for memory it gives back only as the window drains. So the running connection keeps the high
/// water it started with, and the lower one applies to the next connection: a zap, a reconnect
/// after a stall, or the guide preview opening a channel. That is where a second full-size window
/// would otherwise be built while memory is already short.
///
/// **Risk, not measured.** The 16 MB value this replaced made each reconnect the cause of the next
/// one on a panel whose join burst was larger than the window. Whether 32 MB is above the join
/// burst of this household's panels is not known: the memprobe's `pumpAheadMB` on a live channel
/// is the figure to read. If a live channel started during a shed logs
/// `[AVIOReader] ... window high water: NMB ahead; ending the connection` repeatedly, the burst is
/// larger than 32 MB and this value must go up.
///
/// **Restore.** Same shape as the app's image cache after a warning (`MemoryPressure`, 10 minutes,
/// re-armed by every warning): each engage sets the deadline to now + `holdSeconds`, so a second
/// warning inside the window extends it; once the deadline passes, new connections are back at the
/// default. The restore needs no timer, because the value is read when a connection starts; the
/// engine schedules one log line for the moment it lapses (`AetherEngine.shedMemory()`).
///
/// A class with one process-wide instance (`shared`) rather than static state, so a test can hand a
/// reader its own instance and engage it without touching readers other suites run concurrently.
final class LiveWindowShed: Sendable {
    static let shared = LiveWindowShed()

    static let shedHighWaterBytes = 32 * 1024 * 1024
    static let holdSeconds: TimeInterval = 600

    /// Deadline in uptime nanoseconds (0 = not engaged) and a generation that every engage bumps,
    /// so a lapse log scheduled by an earlier engage can tell it was superseded.
    private let state = OSAllocatedUnfairLock<(untilNs: UInt64, generation: Int)>(initialState: (0, 0))

    init() {}

    static func nowNs() -> UInt64 { DispatchTime.now().uptimeNanoseconds }

    /// Engage (or extend) the shed for `hold` seconds from `now`. Returns the new generation.
    @discardableResult
    func engage(hold: TimeInterval = LiveWindowShed.holdSeconds, now: UInt64 = LiveWindowShed.nowNs()) -> Int {
        let holdNs = UInt64(max(0, hold) * 1_000_000_000)
        return state.withLock { s in
            s.untilNs = now &+ holdNs
            s.generation &+= 1
            return s.generation
        }
    }

    func isEngaged(now: UInt64 = LiveWindowShed.nowNs()) -> Bool {
        state.withLock { now < $0.untilNs }
    }

    /// True when `generation` is still the latest engage and its deadline has passed at `now`.
    func hasLapsed(generation: Int, now: UInt64 = LiveWindowShed.nowNs()) -> Bool {
        state.withLock { $0.generation == generation && now >= $0.untilNs }
    }

    /// The high water a live connection starting at `now` runs with, given the reader's own `base`.
    /// Never raises it: a reader built with a smaller value keeps that.
    func highWater(base: Int, now: UInt64 = LiveWindowShed.nowNs()) -> Int {
        isEngaged(now: now) ? min(base, Self.shedHighWaterBytes) : base
    }
}
