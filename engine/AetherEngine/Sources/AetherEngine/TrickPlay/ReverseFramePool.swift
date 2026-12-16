import Foundation
import CoreVideo

/// What E5.3 publishes about trick-play memory. A plain `Sendable` value rather than a handle to the
/// pool, so a later stage adds a field to its diagnostic payload instead of reaching into a
/// `@MainActor` object from wherever the payload is built.
public struct ReverseFramePoolSnapshot: Sendable, Equatable {
    /// Slab frames handed out and not yet returned, by this pool's own bookkeeping. See
    /// `ReverseFramePool.liveSlabFrames` for why CoreVideo cannot answer this.
    public var liveSlabFrames = 0
    /// The peak `liveSlabFrames` since the pool was created. This is the number the ceiling has to be
    /// sized against, and the reason the pool keeps counters at all.
    public var highWaterSlabFrames = 0
    /// The allocation threshold actually passed to CoreVideo, after clamping.
    public var ceilingSlabFrames = 0
    /// How many allocations CoreVideo refused with `kCVReturnWouldExceedAllocationThreshold`. Drives
    /// `ReverseFramePool.demotion(afterRefusals:)`.
    public var ceilingRefusals = 0
    /// Bytes in one slab frame. Measured with `CVPixelBufferGetDataSize` on the first buffer this
    /// pool ever handed out; before that, the NV12 arithmetic estimate. `bytesPerSlabFrameIsMeasured`
    /// says which, because the two differ by the allocator's row padding and a diagnostic that cannot
    /// tell an estimate from a measurement is how a plan ends up sized off a guess. The gap is small
    /// but real: on the tvOS 26.5 simulator a 1920x540 NV12 buffer from this pool measured 1,568,160
    /// bytes against the 1,555,200 the arithmetic gives, 0.83% of padding.
    public var bytesPerSlabFrame = 0
    public var bytesPerSlabFrameIsMeasured = false
    public var width = 0
    public var height = 0
}

/// The outcome of one slab-frame allocation.
///
/// `exceededCeiling` is a first-class case rather than an error because it is the expected steady
/// state at the top of the ladder: E3.4 makes memory a second demotion axis, so the governor reads
/// this and raises the stride or halves the resolution instead of failing the scan.
enum SlabAllocation {
    case buffer(CVPixelBuffer)
    case exceededCeiling
    case failed(CVReturn)
}

/// E3.4: the GOP-slab pixel buffer pool, with a ceiling that actually works.
///
/// The design this replaces set `kCVPixelBufferPoolAllocationThresholdKey` as a plain pool attribute.
/// The AppleTVOS26.5 SDK annotates that key `// CFNumberRef -- for use only in auxAttributes`
/// (CVPixelBufferPool.h:129) and says the failure is returned by
/// `CVPixelBufferPoolCreatePixelBufferWithAuxAttributes` (:127-128). Set as a pool attribute it is
/// silently ignored, so "a runaway fails loudly instead of ballooning into jetsam" could not happen.
/// Every existing allocation in this engine uses the non-aux `CVPixelBufferPoolCreatePixelBuffer`
/// (Renderer/SubtitleFrameCompositor.swift:335, Decoder/SoftwareVideoDecoder.swift:538 and :567),
/// which cannot return the threshold error; this is the first aux-attributes call site in the tree.
///
/// MEASURED, not assumed. This file plus a small driver was compiled for
/// `arm64-apple-tvos17.0-simulator` (LC_BUILD_VERSION platform TVOSSIMULATOR, minos 17.0, sdk 26.5,
/// linked against the simulator's CoreVideo) and run with `xcrun simctl spawn` on a booted Apple TV
/// 4K (3rd generation) / tvOS 26.5: with `minimumBufferCount` 2 and `ceilingSlabFrames` 4, eight
/// allocations produced exactly 4 buffers and 4 `kCVReturnWouldExceedAllocationThreshold` refusals.
/// The same driver produced the same 4/4 on arm64-apple-macos14.0. So the ceiling does fire, and it
/// counts every buffer the pool has allocated, the pre-allocated minimum-count ones included.
///
/// Conforms to `TrickPlayLifecycleResource`, so Stage 5 ships one real conformer and the E2.1 hook is
/// exercised end to end rather than being a protocol with no implementor.
@MainActor
final class ReverseFramePool: TrickPlayLifecycleResource {

    // MARK: - Ceiling

    /// Default ceiling, in slab FRAMES (not slabs).
    ///
    /// THIS NUMBER IS ARITHMETIC, NOT A MEASUREMENT, and it should be replaced by one.
    /// `python3` on the NV12 geometry: an E3.1 single field at 1920x540 is 1,555,200 bytes = 1.48 MiB,
    /// so a 15-frame GOP slab is 22.2 MiB and three in flight are 66.7 MiB; at a 30-frame GOP those
    /// become 44.5 MiB and 133.5 MiB. The half-resolution demotion axis (960x540, 0.74 MiB/frame)
    /// halves each. 48 frames is three 15-frame slabs plus one slab of headroom for the in-flight
    /// decode, which is 71 MiB at the single-field geometry. The measured per-frame size is 0.83%
    /// above the arithmetic (see `bytesPerSlabFrame`), so the real figure is nearer 72 MiB.
    ///
    /// The two measurements that would ground it, neither of which I could find recorded anywhere in
    /// this repository or in the server scripts, are Stage 0 measurement 2 (real GOP length off a live
    /// TVHeadend capture, which decides whether a slab is 15 frames or 30) and Stage 0 measurement 5
    /// (peak RSS against the tvOS jetsam budget, which decides how many slabs fit). Until both exist,
    /// treat this as a placeholder that is deliberately low rather than a sized budget.
    static let defaultCeilingSlabFrames = 48

    /// Buffers the pool pre-allocates and keeps. Small: the ceiling is the interesting bound, and a
    /// large minimum would defeat it (see `clampedCeiling`).
    let minimumBufferCount: Int

    /// Threshold passed in `auxAttributes` on every allocation. Settable so Stage 6's governor and a
    /// test can move it; always clamped above `minimumBufferCount`.
    var ceilingSlabFrames: Int {
        didSet { ceilingSlabFrames = Self.clampedCeiling(ceilingSlabFrames, minimumBufferCount: minimumBufferCount) }
    }

    /// `kCVPixelBufferPoolMaximumBufferAgeKey`. The SDK header states the default is one second and
    /// that zero disables age-out entirely (CVPixelBufferPool.h:33-34), so this is belt rather than
    /// a fix; it is set explicitly because nothing in this engine sets it today and an explicit value
    /// is what a later reader can reason about. STILL UNVERIFIED: the simulator run above proved the
    /// allocation threshold fires, but it did not test age-out. Nothing here has observed a buffer
    /// actually being reclaimed by age, on the simulator or on hardware.
    var maximumBufferAgeSeconds: Double

    // MARK: - Instrumentation

    /// Slab frames handed out and not returned. This is OUR bookkeeping, not a CoreVideo query, and
    /// it cannot be one: CoreVideo exposes no live-count API on a pool, and the header is explicit
    /// that the allocation threshold "does not prevent already-allocated buffers from being recycled"
    /// (CVPixelBufferPool.h:126), so the threshold and this counter measure different things. The
    /// threshold bounds how much memory the pool has ever claimed; this counts what the caller is
    /// currently sitting on. Callers must call `noteReleased` when they drop a slab.
    private(set) var liveSlabFrames = 0
    private(set) var highWaterSlabFrames = 0
    private(set) var ceilingRefusals = 0
    private(set) var bytesPerSlabFrame = 0
    private(set) var bytesPerSlabFrameIsMeasured = false

    // MARK: - Pool

    private var pool: CVPixelBufferPool?
    private(set) var width = 0
    private(set) var height = 0
    private(set) var pixelFormat: OSType = 0

    init(
        minimumBufferCount: Int = 4,
        ceilingSlabFrames: Int = ReverseFramePool.defaultCeilingSlabFrames,
        maximumBufferAgeSeconds: Double = 1.0
    ) {
        self.minimumBufferCount = max(1, minimumBufferCount)
        // didSet does not fire for a property initialiser, so clamp here too.
        self.ceilingSlabFrames = Self.clampedCeiling(ceilingSlabFrames, minimumBufferCount: max(1, minimumBufferCount))
        self.maximumBufferAgeSeconds = max(0, maximumBufferAgeSeconds)
    }

    /// A ceiling at or below the minimum buffer count is incoherent: the minimum-count buffers are
    /// pre-allocated by the pool, so every allocation would refuse and the scan could never start.
    /// The combination is clamped rather than trapped, because crashing a TV app over a configuration
    /// number is worse than running with one more buffer than asked for. The simulator run described
    /// on the type above does establish the premise the clamp rests on (the threshold counts the
    /// pre-allocated minimum-count buffers, so a ceiling at or below that count leaves no room); it
    /// does NOT establish what CoreVideo does when handed such a pair, because the clamp means this
    /// code never hands it one.
    nonisolated static func clampedCeiling(_ requested: Int, minimumBufferCount: Int) -> Int {
        max(minimumBufferCount + 1, requested)
    }

    /// NV12 (4:2:0 8-bit biplanar) bytes for a geometry, with no row padding. The estimate the
    /// snapshot reports until a real buffer has been measured; also what the ceiling arithmetic above
    /// is built from.
    nonisolated static func nv12Bytes(width: Int, height: Int) -> Int {
        guard width > 0, height > 0 else { return 0 }
        return width * height * 3 / 2
    }

    // MARK: - Pool lifecycle

    /// Create, or reuse, the pool for this geometry. A geometry change drops the old pool, which is
    /// what the half-resolution demotion axis does when it fires.
    ///
    /// The pixel buffer attributes mirror `SoftwareVideoDecoder.ensurePixelBufferPool`
    /// (Decoder/SoftwareVideoDecoder.swift:500-519) exactly: IOSurface-backed and Metal-compatible,
    /// NV12 or P010. Those are the attributes the display path in this engine has always accepted, so
    /// a slab frame can be enqueued on an `AVSampleBufferDisplayLayer` without a copy.
    @discardableResult
    func ensurePool(
        width: Int,
        height: Int,
        pixelFormat: OSType = kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange
    ) -> CVPixelBufferPool? {
        guard width > 0, height > 0 else { return nil }
        if let pool, self.width == width, self.height == height, self.pixelFormat == pixelFormat {
            return pool
        }
        pool = nil
        let poolAttrs: NSDictionary = [
            kCVPixelBufferPoolMinimumBufferCountKey: minimumBufferCount,
            kCVPixelBufferPoolMaximumBufferAgeKey: maximumBufferAgeSeconds,
        ]
        let pixelBufferAttrs: NSDictionary = [
            kCVPixelBufferPixelFormatTypeKey: pixelFormat,
            kCVPixelBufferWidthKey: width,
            kCVPixelBufferHeightKey: height,
            kCVPixelBufferMetalCompatibilityKey: true,
            kCVPixelBufferIOSurfacePropertiesKey: NSDictionary(),
        ]
        var created: CVPixelBufferPool?
        guard CVPixelBufferPoolCreate(kCFAllocatorDefault, poolAttrs, pixelBufferAttrs, &created) == kCVReturnSuccess,
              let created else { return nil }
        pool = created
        self.width = width
        self.height = height
        self.pixelFormat = pixelFormat
        // New geometry, so the measured size no longer describes it.
        bytesPerSlabFrame = Self.nv12Bytes(width: width, height: height)
        bytesPerSlabFrameIsMeasured = false
        return created
    }

    /// The allocation itself, with no bookkeeping and no actor.
    ///
    /// **Why this is split out.** This type is `@MainActor`, because it is a
    /// lifecycle resource and `releaseForLifecycle` is a main-actor contract.
    /// The trick-play decoder that consumes slab frames runs on its own serial
    /// `.utility` queue and allocates one buffer PER FRAME, so it cannot hop to
    /// the main actor to get one: that would put a main-actor round trip in the
    /// inner loop of a scan, on the same main actor that is running the UI the
    /// scan is drawing to. `CVPixelBufferPoolCreatePixelBufferWithAuxAttributes`
    /// is itself thread-safe, so the off-main caller takes the `CVPixelBufferPool`
    /// handle and the ceiling and calls this, then reports its counts back here
    /// once per GOP instead of once per frame.
    ///
    /// The threshold semantics, and why `auxAttributes` is the only place the SDK
    /// honours it, are documented on `allocate()` below; this function is that
    /// body verbatim, minus the counters it cannot touch from off-main.
    nonisolated static func allocate(from pool: CVPixelBufferPool,
                                     ceilingSlabFrames: Int) -> SlabAllocation {
        let auxAttrs: NSDictionary = [kCVPixelBufferPoolAllocationThresholdKey: ceilingSlabFrames]
        var out: CVPixelBuffer?
        let status = CVPixelBufferPoolCreatePixelBufferWithAuxAttributes(
            kCFAllocatorDefault, pool, auxAttrs, &out
        )
        if status == kCVReturnWouldExceedAllocationThreshold { return .exceededCeiling }
        guard status == kCVReturnSuccess, let buffer = out else { return .failed(status) }
        return .buffer(buffer)
    }

    /// Record what an off-main run of `allocate(from:ceilingSlabFrames:)` did, so the
    /// snapshot E5.3 publishes stays the single account of this pool's use. Called
    /// once per GOP, not once per frame.
    func noteOffMainAllocations(handedOut: Int, refusals: Int, measuredBytesPerFrame: Int?) {
        liveSlabFrames += max(0, handedOut)
        highWaterSlabFrames = max(highWaterSlabFrames, liveSlabFrames)
        ceilingRefusals += max(0, refusals)
        if !bytesPerSlabFrameIsMeasured, let measured = measuredBytesPerFrame, measured > 0 {
            bytesPerSlabFrame = measured
            bytesPerSlabFrameIsMeasured = true
        }
    }

    /// Allocate one slab frame under the ceiling.
    ///
    /// The threshold goes in `auxAttributes`, which is the only place the SDK honours it. When it
    /// fires, CoreVideo posts `kCVPixelBufferPoolFreeBufferNotification` once a buffer frees up
    /// (CVPixelBufferPool.h:131-134), and it only ever posts that notification for a pool that has
    /// been given a threshold through this call, so a later stage wanting to retry on release has a
    /// signal to use rather than a poll.
    func allocate() -> SlabAllocation {
        guard let pool else { return .failed(kCVReturnPoolAllocationFailed) }
        let result = Self.allocate(from: pool, ceilingSlabFrames: ceilingSlabFrames)
        if case .exceededCeiling = result {
            ceilingRefusals += 1
            return result
        }
        guard case .buffer(let buffer) = result else { return result }
        liveSlabFrames += 1
        highWaterSlabFrames = max(highWaterSlabFrames, liveSlabFrames)
        if !bytesPerSlabFrameIsMeasured {
            // The real size, padding included, rather than the NV12 arithmetic. Taken once: every
            // buffer from a pool shares the geometry, and the pool is dropped on a geometry change.
            let measured = CVPixelBufferGetDataSize(buffer)
            if measured > 0 {
                bytesPerSlabFrame = measured
                bytesPerSlabFrameIsMeasured = true
            }
        }
        return .buffer(buffer)
    }

    /// The caller dropped its reference to `count` slab frames. Bookkeeping only; the buffer returns
    /// to the pool when its last reference goes, which is CoreVideo's business, not ours.
    func noteReleased(_ count: Int = 1) {
        liveSlabFrames = max(0, liveSlabFrames - count)
    }

    /// Free the pool's unused buffers. Nothing in this engine calls `CVPixelBufferPoolFlush` today
    /// (zero hits before this file), so every existing pool's high-water mark is sticky for the
    /// pool's lifetime. A scan's high-water mark is exactly the thing that must not stay resident
    /// between scans, so this runs on scan end and on every lifecycle release.
    func flush() {
        guard let pool else { return }
        CVPixelBufferPoolFlush(pool, .excessBuffers)
    }

    // MARK: - TrickPlayLifecycleResource

    /// Synchronous by contract; see `TrickPlayLifecycleResource`. Drops the pool outright rather than
    /// flushing it, because the invariant is that nothing survives into suspension and a flushed pool
    /// still holds its `minimumBufferCount` pre-allocated buffers.
    ///
    /// `highWaterSlabFrames` and `ceilingRefusals` deliberately survive: they are the session's
    /// record of what the scan cost, and E5.3 reads them after the scan is gone.
    /// The reason is deliberately not branched on: the pool releases identically whatever asked, and
    /// E2.2 means there is no reason that keeps it warm. `TrickPlayLifecycle.lastReason` records which
    /// one it was for diagnostics.
    func releaseForLifecycle(_ reason: TrickPlayTeardownReason) {
        flush()
        pool = nil
        liveSlabFrames = 0
        width = 0
        height = 0
        pixelFormat = 0
    }

    var snapshot: ReverseFramePoolSnapshot {
        ReverseFramePoolSnapshot(
            liveSlabFrames: liveSlabFrames,
            highWaterSlabFrames: highWaterSlabFrames,
            ceilingSlabFrames: ceilingSlabFrames,
            ceilingRefusals: ceilingRefusals,
            bytesPerSlabFrame: bytesPerSlabFrame,
            bytesPerSlabFrameIsMeasured: bytesPerSlabFrameIsMeasured,
            width: width,
            height: height
        )
    }

    // MARK: - The second demotion axis (E3.4)

    /// What the governor should do about memory, given how many ceiling refusals it has seen in a row.
    ///
    /// E3.4's point: the ceiling has to define an overshoot behaviour, or "fails loudly" means "fails
    /// to nobody". Memory demotes on the same two axes throughput already uses, so the 29.97 cadence
    /// never changes; only fidelity does. The ladder is stride first because raising the stride
    /// removes whole frames from the slab (and so from the sws pass and the allocation), where
    /// halving the resolution still decodes every frame.
    ///
    /// Stage 5 ships the decision and its tests; Stage 6's governor reads it. Consecutive refusals,
    /// not cumulative: a single refusal at the top of a slab is normal.
    nonisolated static func demotion(afterRefusals refusals: Int) -> MemoryDemotion {
        switch refusals {
        case ..<1: return .none
        case 1: return .raiseStride
        case 2: return .halveResolution
        default: return .refuse
        }
    }

    enum MemoryDemotion: Sendable, Equatable {
        case none
        case raiseStride
        case halveResolution
        /// Give up: the governor stops the scan and the lifecycle releases with `.memoryCeiling`.
        case refuse
    }
}
