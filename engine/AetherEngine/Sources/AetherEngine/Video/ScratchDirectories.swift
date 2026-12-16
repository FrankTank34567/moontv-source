import Foundation
import os

/// What `AetherEngine.sweepScratch()` did. Sizes are the allocated bytes of what was removed.
public struct ScratchSweepResult: Sendable, Equatable {
    /// Top-level entries of `aether-segments/` removed (session dirs, `dvr-` ring dirs, strays).
    public let removedEntries: Int
    public let removedBytes: Int64
    /// Entries left in place because an engine in this process owns them.
    public let keptOwnedEntries: Int
    /// Entries that could not be removed (the error is in the engine log).
    public let failedEntries: Int
}

/// The engine's disk scratch, `<tmp>/aether-segments/`, and which of it this process owns.
///
/// Two kinds of directory live there, both named for a fresh UUID:
/// - `<uuid>/`: an HLS loopback `SegmentCache` session (`seg-N.m4s` files).
/// - `dvr-<uuid>/`: a software-path DVR ring (`PacketRingBuffer` chunk files), for a live channel
///   and for a recording played as a buffer (timeshift) alike.
///
/// **Why ownership is tracked (APP-MEMORY-LIMITS-AUDIT-2026-09-24, row P4).** Both kinds are
/// removed on a clean stop, and nothing removed them after a crash or a jetsam kill, so a killed
/// recording session could leave gigabytes behind until something swept. The only sweep was the
/// one in `SegmentCache.init`, keyed on creation date alone, and it deleted a ring directory that
/// was still being written once the ring was an hour old: an hour into a live session, the guide
/// preview's engine opening a loopback session was enough. The age of a directory cannot say
/// whether it is in use. Whether this process created it can, and that is what `claim` records.
///
/// A name is claimed BEFORE its directory is created and released only AFTER it has been removed,
/// so there is no instant at which a directory of this process exists unclaimed. That is what
/// makes a sweep safe to run concurrently with an engine loading.
///
/// Process-scoped on purpose: on tvOS and iOS `NSTemporaryDirectory()` is the app's own container,
/// so everything unclaimed there belongs to a previous run of this app. On macOS it is per user,
/// and a second engine process (two `aetherctl` runs) would share it; see `sweepScratch()`.
enum ScratchDirectories {
    static let baseDirName = "aether-segments"
    static let ringPrefix = "dvr-"

    static var baseDir: URL {
        URL(fileURLWithPath: NSTemporaryDirectory(), isDirectory: true)
            .appendingPathComponent(baseDirName, isDirectory: true)
    }

    /// Directory names (last path component) an engine in this process created and has not yet
    /// removed. Names are UUID-based, so the component alone is unique.
    private static let owned = OSAllocatedUnfairLock<Set<String>>(initialState: [])

    static func claim(_ dir: URL) {
        let name = dir.lastPathComponent
        owned.withLock { _ = $0.insert(name) }
    }

    static func release(_ dir: URL) {
        let name = dir.lastPathComponent
        owned.withLock { _ = $0.remove(name) }
    }

    static func isOwned(_ name: String) -> Bool {
        owned.withLock { $0.contains(name) }
    }

    /// Claim `name` under `base`, then create it. The claim comes first so a concurrent sweep can
    /// never see the directory unclaimed. On failure the claim is dropped again.
    static func makeOwnedDirectory(named name: String, in base: URL = ScratchDirectories.baseDir) throws -> URL {
        let dir = base.appendingPathComponent(name, isDirectory: true)
        claim(dir)
        do {
            try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        } catch {
            release(dir)
            throw error
        }
        return dir
    }

    /// Remove an owned directory, then drop the claim (the reverse order of `makeOwnedDirectory`).
    static func removeOwnedDirectory(_ dir: URL) {
        try? FileManager.default.removeItem(at: dir)
        release(dir)
    }

    /// Remove every top-level entry of `base` that no engine in this process owns.
    ///
    /// The ownership check is made per entry at the moment of removal, not once for the listing,
    /// so a directory claimed after the listing was taken is still skipped.
    static func sweep(base: URL = ScratchDirectories.baseDir) -> ScratchSweepResult {
        let fm = FileManager.default
        guard let entries = try? fm.contentsOfDirectory(at: base, includingPropertiesForKeys: nil,
                                                        options: []) else {
            return ScratchSweepResult(removedEntries: 0, removedBytes: 0, keptOwnedEntries: 0, failedEntries: 0)
        }
        var removed = 0
        var removedBytes: Int64 = 0
        var kept = 0
        var failed = 0
        for entry in entries {
            if isOwned(entry.lastPathComponent) {
                kept += 1
                continue
            }
            let bytes = allocatedBytes(of: entry)
            do {
                try fm.removeItem(at: entry)
                removed += 1
                removedBytes += bytes
            } catch {
                failed += 1
                EngineLog.emit("[Scratch] could not remove \(entry.lastPathComponent): \(error)",
                               category: .session)
            }
        }
        return ScratchSweepResult(removedEntries: removed, removedBytes: removedBytes,
                                  keptOwnedEntries: kept, failedEntries: failed)
    }

    /// Free bytes on the volume `NSTemporaryDirectory()` is on. The plain capacity key, because
    /// `volumeAvailableCapacityForImportantUsage` is unavailable on tvOS (HLSVideoEngine and the
    /// app's AetherPlayerWrapper make the same choice).
    static func tmpVolumeFreeBytes() -> Int64? {
        let url = URL(fileURLWithPath: NSTemporaryDirectory())
        #if os(tvOS)
        return (try? url.resourceValues(forKeys: [.volumeAvailableCapacityKey]))?
            .volumeAvailableCapacity.map { Int64($0) }
        #else
        return (try? url.resourceValues(forKeys: [.volumeAvailableCapacityForImportantUsageKey]))?
            .volumeAvailableCapacityForImportantUsage
        #endif
    }

    /// Allocated size of a file, or of everything under a directory.
    static func allocatedBytes(of url: URL) -> Int64 {
        let keys: Set<URLResourceKey> = [.isDirectoryKey, .totalFileAllocatedSizeKey, .fileAllocatedSizeKey]
        func size(_ u: URL) -> Int64 {
            guard let v = try? u.resourceValues(forKeys: keys) else { return 0 }
            return Int64(v.totalFileAllocatedSize ?? v.fileAllocatedSize ?? 0)
        }
        guard (try? url.resourceValues(forKeys: [.isDirectoryKey]))?.isDirectory == true else {
            return size(url)
        }
        var total: Int64 = 0
        if let walker = FileManager.default.enumerator(at: url, includingPropertiesForKeys: Array(keys)) {
            for case let child as URL in walker { total += size(child) }
        }
        return total
    }
}
