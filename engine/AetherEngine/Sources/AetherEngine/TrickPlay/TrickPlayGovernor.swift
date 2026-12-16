import Foundation

/// How much of a GOP a scan decodes.
///
/// The three rungs are a direct mapping onto FFmpeg's `skip_frame`, which is the
/// only knob that makes a decode cheaper without making it wrong: the decoder
/// still parses everything, it just declines to reconstruct frames whose output
/// is going to be thrown away anyway.
enum TrickPlayFrameTier: Int, Sendable, Comparable, CaseIterable {

    /// Every frame. Reserved for low rates, where the viewer can actually see
    /// individual pictures and a dropped one reads as a stutter.
    case all = 0

    /// I and P frames; B frames are discarded before reconstruction. Roughly
    /// halves the per-GOP cost on a typical broadcast GOP without changing the
    /// spacing of what survives very much, because B frames sit between the
    /// pictures a fast scan was going to skip regardless.
    case iAndP = 1

    /// Keyframes only. At high rates this is all that is presentable anyway --
    /// one picture per GOP is roughly one per 1.5 s of content at the measured
    /// aerial GOP -- and it is the rung that lets the scan outrun its own decode.
    case iOnly = 2

    static func < (a: TrickPlayFrameTier, b: TrickPlayFrameTier) -> Bool {
        a.rawValue < b.rawValue
    }
}

/// Decode resolution axis, independent of the frame tier.
///
/// Separate from the tier because they trade different resources: the tier buys
/// CPU in the decoder, the resolution buys CPU in `sws_scale` AND bytes in the
/// frame pool. A scan that is short of memory wants the resolution rung without
/// the tier rung, which is why `ReverseFramePool.demotion(afterRefusals:)`
/// drives this one directly.
enum TrickPlayResolution: Int, Sendable, Comparable, CaseIterable {
    case full = 0
    case half = 1   // 960x540 from 1920x1080

    static func < (a: TrickPlayResolution, b: TrickPlayResolution) -> Bool {
        a.rawValue < b.rawValue
    }
}

/// The decode settings a scan should use right now.
struct TrickPlaySettings: Sendable, Equatable {
    var tier: TrickPlayFrameTier
    var resolution: TrickPlayResolution
}

/// Closed-loop policy for how hard a scan decodes.
///
/// **Why this is a measurement loop and not a table.** The plan's original shape
/// was a ladder of precomputed rungs keyed on rate. This tree cannot build that
/// table honestly. `tools/verify/stage0.md` ITEM 3 records that the per-frame
/// chain throughput "NEEDS THE REAL APPLE TV", that the simulator's 59.94
/// enqueues per second is "wrong in a dangerous direction", and that the named
/// APIs cannot time a stage; ITEM 4 records that renderer queue occupancy is
/// "NOT ANSWERABLE AS WRITTEN, anywhere". A table seeded from those numbers
/// would be a fabricated measurement baked into shipping policy. So this type
/// starts at the pessimistic end of whatever the rate allows and earns its way
/// up from wall-clock it actually observed.
///
/// `nonisolated` and free of every engine type on purpose: it is pure policy, so
/// it can be exercised with no decoder, no ring and no engine.
struct TrickPlayGovernor: Sendable, Equatable {

    // MARK: - Tuning

    /// Consecutive over-deadline GOPs before demoting. Two, not one: a single
    /// long GOP is ordinary (a scene cut raises the bitrate, the OS schedules
    /// something else), and demoting on it makes the picture rate visibly
    /// lurch for a cost that was never going to repeat.
    static let missesToDemote = 2

    /// Consecutive within-deadline GOPs before promoting. Deliberately far
    /// larger than `missesToDemote`, and deliberately not symmetric: demoting
    /// late looks like stutter, promoting early looks like stutter too, and
    /// oscillating between the two looks worst of all. Eight GOPs is on the
    /// order of 12 s of content at the measured aerial GOP, so a promotion says
    /// "this has been comfortable for a while", not "the last one was quick".
    static let hitsToPromote = 8

    /// Rate at or below which `.all` is allowed. Above 2x the viewer cannot
    /// resolve individual frames, so decoding them is spent for nothing.
    static let allTierMaxRate = 2.0

    /// Rate at or above which a scan starts on `.iAndP` rather than `.all`.
    static let iAndPStartRate = 4.0

    // MARK: - State

    private(set) var tier: TrickPlayFrameTier
    private(set) var resolution: TrickPlayResolution

    private var consecutiveMisses = 0
    private var consecutiveHits = 0

    /// The best tier this rate permits. A promotion can never go above it.
    private var tierCeiling: TrickPlayFrameTier

    /// Worst resolution memory pressure has demanded so far this scan. Memory
    /// demotions are NOT undone by a run of fast GOPs: the pool refused a
    /// buffer because the bytes were not there, and decoding quickly does not
    /// put them back.
    private var memoryFloor: TrickPlayResolution = .full

    // MARK: - Init

    /// Starts pessimistic for the rate, per the measurement note above.
    init(rate: Double) {
        let magnitude = abs(rate)
        let ceiling: TrickPlayFrameTier = magnitude <= Self.allTierMaxRate ? .all : .iAndP
        self.tierCeiling = ceiling
        // Start one rung below the ceiling where there is room, so the first
        // promotion is evidence-led rather than the default.
        self.tier = magnitude >= Self.iAndPStartRate ? .iAndP : ceiling
        self.resolution = .full
    }

    var settings: TrickPlaySettings {
        TrickPlaySettings(tier: tier, resolution: resolution)
    }

    // MARK: - Rate changes

    /// Re-aims the ceiling when the viewer changes rate mid-scan without
    /// discarding what has been learned about this device.
    ///
    /// A rate change clears the streaks because the evidence they hold was
    /// gathered at a different cost per GOP. It does NOT reset `tier` upward:
    /// if the scan has already demoted, the reason it demoted is still true.
    mutating func setRate(_ rate: Double) {
        let magnitude = abs(rate)
        tierCeiling = magnitude <= Self.allTierMaxRate ? .all : .iAndP
        if tier < tierCeiling { tier = tierCeiling }
        consecutiveMisses = 0
        consecutiveHits = 0
    }

    // MARK: - The loop

    /// Report one decoded GOP. `elapsed` is measured wall clock, `deadline` is
    /// the wall clock the scan had to spend on it (content duration divided by
    /// rate). Both in seconds.
    mutating func noteGOP(elapsed: Double, deadline: Double) {
        // A non-positive deadline carries no information: an open-ended GOP at
        // the live edge has `endSessionSeconds == startSessionSeconds`, so a
        // caller dividing that span by the rate hands us zero. Scoring it as a
        // miss would demote the scan for reaching the live edge.
        guard deadline > 0 else { return }

        if elapsed > deadline {
            consecutiveHits = 0
            consecutiveMisses += 1
            if consecutiveMisses >= Self.missesToDemote {
                consecutiveMisses = 0
                demote()
            }
        } else {
            consecutiveMisses = 0
            consecutiveHits += 1
            if consecutiveHits >= Self.hitsToPromote {
                consecutiveHits = 0
                promote()
            }
        }
    }

    /// Report the pool's refusal count for this scan. Drives the resolution axis
    /// only, through the already-shipped `ReverseFramePool.demotion(afterRefusals:)`,
    /// so there is one definition of what a given refusal count means.
    ///
    /// Returns true when this raised the memory floor, which the caller needs in
    /// order to rebuild its scaler.
    @discardableResult
    mutating func noteMemory(refusals: Int) -> Bool {
        let before = memoryFloor
        switch ReverseFramePool.demotion(afterRefusals: refusals) {
        case .none:
            break
        case .raiseStride:
            // The stride axis belongs to the scan's step planner, not here. It
            // is scored as one step of pressure short of halving the picture.
            if tier < .iOnly { tier = TrickPlayFrameTier(rawValue: tier.rawValue + 1) ?? tier }
        case .halveResolution, .refuse:
            memoryFloor = .half
        }
        if memoryFloor > resolution { resolution = memoryFloor }
        return memoryFloor != before
    }

    // MARK: - Rungs

    private mutating func demote() {
        if tier < .iOnly {
            tier = TrickPlayFrameTier(rawValue: tier.rawValue + 1) ?? .iOnly
        } else if resolution < .half {
            resolution = .half
        }
        // Already at `.iOnly` and half resolution: there is no cheaper decode
        // this design offers. The scan keeps running and misses its deadline,
        // which the controller surfaces as an achieved rate below the requested
        // one. That is the honest outcome and it is better than pretending.
    }

    private mutating func promote() {
        // Resolution comes back first: it is the axis the viewer actually sees,
        // and it is the one whose cost the decode loop can re-measure
        // immediately. Never below `memoryFloor` -- see its declaration.
        if resolution > memoryFloor {
            resolution = TrickPlayResolution(rawValue: resolution.rawValue - 1) ?? memoryFloor
        } else if tier > tierCeiling {
            tier = TrickPlayFrameTier(rawValue: tier.rawValue - 1) ?? tierCeiling
        }
    }
}
