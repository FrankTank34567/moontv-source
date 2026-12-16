import Foundation
import os

/// What one engine gave back in `shedMemory()`.
public struct MemoryShedReport: Sendable, Equatable {
    /// Cache-backed scrub-thumbnail extractors shut down (each held a segment and a FrameCache).
    public let scrubExtractors: Int
    /// Look-behind stills dropped from the remote-bypass BypassSampler ring.
    public let lookBehindStills: Int
    /// High water, in bytes, that live reader connections starting in the next `holdSeconds` run
    /// with (the default is 64 MB).
    public let liveHighWaterBytes: Int
    public let holdSeconds: TimeInterval
}

extension AetherEngine {

    // MARK: - Memory shed (fix F16, APP-MEMORY-LIMITS-AUDIT-2026-09-24)

    /// Give back what this engine can without interrupting playback. Call it on a memory warning.
    ///
    /// It:
    /// 1. shuts down the cache-backed scrub-thumbnail extractors (up to 5 for VOD, 2 for live), which
    ///    frees their decode contexts, their FrameCaches of rendered stills and the segment bytes each
    ///    reader holds. The next scrub opens what it needs again (row P11);
    /// 2. empties the look-behind ring of the remote-bypass route's BypassSampler (up to 64 stills,
    ///    about 15 to 20 MB) and leaves it sampling (row P12);
    /// 3. lowers the AVIOReader live window high water from 64 MB to 32 MB for 10 minutes, for live
    ///    connections that START in that time (row P6). A running live connection keeps its high
    ///    water, because ending one loses broadcast bytes; see `LiveWindowShed` for why and for the
    ///    risk. That setting is process-wide, so it reaches every engine's readers. Each call re-arms
    ///    the 10 minutes, the same shape as the app's image cache after a warning; when they pass,
    ///    new connections are back at 64 MB and one `[AetherEngine] memory shed lapsed` line is logged.
    ///
    /// It never stops, seeks or reloads, and it touches neither the DVR ring on disk nor the
    /// SegmentCache, whose bytes are on disk or mapped rather than in the heap.
    ///
    /// A `DispatchSource.makeMemoryPressureSource` inside the engine was considered and NOT added:
    /// the tvOS host already turns `UIApplication.didReceiveMemoryWarningNotification` into this call
    /// (with `shedMemoryInAllEngines()`), and a second, engine-owned trigger would shed twice and log
    /// twice per warning, and would change behaviour for every other host of this package without
    /// asking. A host that wants it can drive this method from such a source itself.
    @discardableResult
    public func shedMemory() -> MemoryShedReport {
        shedMemory(liveShed: .shared)
    }

    /// `shedMemory()` against a given shed state; tests pass their own so engaging it cannot lower
    /// the high water of readers other suites run concurrently.
    @discardableResult
    func shedMemory(liveShed shed: LiveWindowShed) -> MemoryShedReport {
        let extractors = scrubThumbnailExtractors
        scrubThumbnailExtractors.removeAll()
        for entry in extractors {
            Task { await entry.extractor.shutdown() }
        }
        let stills = nativeHost?.dropLookBehindStills() ?? 0
        // E2: a super resolution session holds a model and a pool of scaled frames; under memory
        // pressure the picture goes back to source size for the rest of the session (the stage logs
        // `off reason=memory`). Nothing else about playback changes.
        let superResolutionWasOn = softwareHost?.superResolution?.isActive ?? false
        softwareHost?.disableSuperResolution(reason: "memory")

        let generation = shed.engage()
        let hold = LiveWindowShed.holdSeconds
        let highWater = LiveWindowShed.shedHighWaterBytes
        let defaultMB = AVIOReader.liveWinHighWaterDefault / 1024 / 1024
        // The restore needs no timer (the value is read when a connection starts); this only logs
        // the moment it lapses, and only if no later shed has extended it.
        DispatchQueue.main.asyncAfter(deadline: .now() + hold + 1) {
            guard shed.hasLapsed(generation: generation) else { return }
            EngineLog.emit(
                "[AetherEngine] memory shed lapsed: live reader connections that start from now use the "
                + "default \(defaultMB)MB high water again",
                category: .engine)
        }

        let fp = Self.vmBreakdownMB()?.physFootprintMB
        EngineLog.emit(
            "[AetherEngine] shedMemory: scrubExtractors=\(extractors.count) lookBehindStills=\(stills) "
            + "liveHighWater=\(highWater / 1024 / 1024)MB for new connections, \(Int(hold))s "
            + "(default \(defaultMB)MB) "
            + (superResolutionWasOn ? "superResolution=off " : "")
            + (fp.map { "physFP=\($0)MB " } ?? "")
            + Self.availableMemoryFragment(bytes: Self.availableMemoryBytes()),
            category: .engine)

        return MemoryShedReport(scrubExtractors: extractors.count, lookBehindStills: stills,
                                liveHighWaterBytes: highWater, holdSeconds: hold)
    }

    /// `shedMemory()` on every engine alive in this process (the host's main engine and a guide
    /// preview engine alike), without creating one. Returns one report per engine; empty when none
    /// exists. This is what a host's memory-warning handler should call: reaching an engine through
    /// a lazily creating accessor would build a whole engine, audio session declaration included,
    /// in the middle of a memory warning.
    @discardableResult
    public static func shedMemoryInAllEngines() -> [MemoryShedReport] {
        shedMemoryInAllEngines(liveShed: .shared)
    }

    @discardableResult
    static func shedMemoryInAllEngines(liveShed: LiveWindowShed) -> [MemoryShedReport] {
        pruneEngineRegistry()
        return engineRegistry.compactMap { $0.engine?.shedMemory(liveShed: liveShed) }
    }

    // MARK: - Instance registry

    struct WeakEngineRef {
        weak var engine: AetherEngine?
    }

    /// Every engine created in this process, held weakly. MainActor-isolated with the class.
    static var engineRegistry: [WeakEngineRef] = []

    static func registerInstance(_ engine: AetherEngine) {
        pruneEngineRegistry()
        engineRegistry.append(WeakEngineRef(engine: engine))
    }

    private static func pruneEngineRegistry() {
        engineRegistry.removeAll { $0.engine == nil }
    }

    // MARK: - Launch scratch sweep (fix F17)

    /// Remove the disk scratch a previous run of the app left in `<tmp>/aether-segments/`: loopback
    /// segment caches and DVR rings (live and recording-as-buffer alike) that a crash or a memory
    /// kill never got to delete (APP-MEMORY-LIMITS-AUDIT-2026-09-24 row P4). A recording's ring can be
    /// several gigabytes, and every later session sizes its own budget as a quarter of what is free.
    ///
    /// What is deleted: every top-level entry of `aether-segments/` that no engine in THIS process
    /// has claimed. Engines claim a scratch directory before creating it and release it only after
    /// removing it, so a directory this process is using is never deleted, even if an engine loads
    /// while the sweep runs. Call it once at launch, before any engine loads; it is safe off the main
    /// thread and does its file I/O on the calling thread.
    ///
    /// On tvOS and iOS the temporary directory belongs to this app alone, so "not claimed by this
    /// process" means "left by an earlier run". On macOS it is shared by every process of the user,
    /// and this would delete the scratch of a second engine process running at the same time; do not
    /// call it there while another engine process may be running.
    ///
    /// Logs one line, `[AetherEngine] scratch sweep: ...`, and repeats it once at the first session's
    /// memory probe start so it reaches a host's log handler installed later than launch.
    @discardableResult
    public nonisolated static func sweepScratch() -> ScratchSweepResult {
        let result = ScratchDirectories.sweep()
        let freeMB = ScratchDirectories.tmpVolumeFreeBytes().map { $0 >> 20 }
        let line = "[AetherEngine] scratch sweep: removed \(result.removedEntries) entr"
            + (result.removedEntries == 1 ? "y" : "ies")
            + " (\(result.removedBytes >> 20)MB) left by earlier runs, kept \(result.keptOwnedEntries) owned "
            + "by this process, failed \(result.failedEntries); tmpFreeMB=\(freeMB.map(String.init) ?? "?")"
        EngineLog.emit(line, category: .engine)
        scratchSweepReplay.withLock { $0 = line }
        return result
    }

    /// The launch sweep's line, waiting to be repeated once by `startMemoryProbe`.
    nonisolated static let scratchSweepReplay = OSAllocatedUnfairLock<String?>(initialState: nil)

    /// Take the pending sweep line, if any. Returns it once.
    nonisolated static func takeScratchSweepReplay() -> String? {
        scratchSweepReplay.withLock { line in
            defer { line = nil }
            return line
        }
    }
}
