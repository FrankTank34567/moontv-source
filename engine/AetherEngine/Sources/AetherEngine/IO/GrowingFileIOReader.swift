import Foundation
import os

/// A source whose end is expected to move: the reader keeps polling for growth after it runs out
/// of bytes, until the caller withdraws the expectation or the source has not grown for a deadline.
/// `AVIOReader` implements it for an HTTP origin; `GrowingFileIOReader` for a local file. The
/// demuxer reaches both through `AVIOProvider.withdrawGrowingSource()`.
protocol GrowingSourceControllable: AnyObject {
    /// The caller no longer expects growth (the recording's timer has ended). The next time the
    /// reader runs out of bytes it reports end of stream instead of waiting.
    func withdrawGrowingSource()
}

/// `IOReader` over a local file that is still being written (Moon TV timeshift Stage 2b: the
/// synthetic growing-file harness on a Mac, and any host that hands the engine a recording on a
/// mounted filesystem).
///
/// FFmpeg's own file protocol returns EOF the moment it reaches the current end of the file and
/// latches `eof_reached` on the AVIO context, so a growing file played through it ends after its
/// first few seconds. This reader never reports EOF while the file may still grow: at the current
/// end it polls the size every `pollInterval`, and only after `deadline` seconds without growth,
/// or once `withdrawGrowingSource()` has been called, does a read return 0. libavformat then sees
/// exactly one end of stream, at the true end, and the host drains the ring and ends the session.
///
/// `initialByteOffset` opens the file part way through (the head start longer than the ring budget
/// case): the offset is rounded forward to a transport-stream packet boundary, and logical byte 0
/// maps to that physical position, so the demuxer probes an aligned stream that begins there.
///
/// Threading: `read`/`seek` run on the engine's demux thread under `lock`; `cancel()` and
/// `withdrawGrowingSource()` are called from other threads and only flip flags the poll loop reads.
final class GrowingFileIOReader: IOReader, GrowingSourceControllable, @unchecked Sendable {
    private let url: URL
    private let fd: Int32
    private let lock = NSLock()
    private let deadline: TimeInterval
    private let pollInterval: TimeInterval
    /// Physical byte the demuxer's logical zero maps to.
    private(set) var physicalBase: Int64
    /// Physical read position.
    private var position: Int64
    private var lastKnownSize: Int64
    private var lastGrowthAt: Date
    private let flags = OSAllocatedUnfairLock<(cancelled: Bool, withdrawn: Bool)>(initialState: (false, false))

    /// nil when the file cannot be opened for reading.
    init?(url: URL, deadline: TimeInterval = 90, pollInterval: TimeInterval = 0.25, initialByteOffset: Int64 = 0) {
        let fd = Darwin.open(url.path, O_RDONLY | O_CLOEXEC)
        guard fd >= 0 else { return nil }
        self.url = url
        self.fd = fd
        self.deadline = max(0, deadline)
        self.pollInterval = max(0.01, pollInterval)
        self.lastKnownSize = Self.currentSize(fd)
        self.lastGrowthAt = Date()
        var base = max(0, initialByteOffset)
        if base > 0 {
            // Round forward to a packet boundary so the demuxer's first byte is a sync byte.
            var probe = [UInt8](repeating: 0, count: TransportStreamSync.probeBytes)
            let n = probe.withUnsafeMutableBytes { Darwin.pread(fd, $0.baseAddress, TransportStreamSync.probeBytes, off_t(base)) }
            if n > 0, let skip = TransportStreamSync.syncOffset(in: Array(probe.prefix(n))) {
                base += Int64(skip)
            }
        }
        self.physicalBase = base
        self.position = base
    }

    deinit { Darwin.close(fd) }

    private static func currentSize(_ fd: Int32) -> Int64 {
        var st = stat()
        guard fstat(fd, &st) == 0 else { return 0 }
        return Int64(st.st_size)
    }

    /// Seconds since the file last grew, as this reader has observed it.
    var secondsSinceLastGrowth: TimeInterval {
        lock.lock(); defer { lock.unlock() }
        return Date().timeIntervalSince(lastGrowthAt)
    }

    var isWithdrawn: Bool { flags.withLock { $0.withdrawn } }

    // MARK: - GrowingSourceControllable

    func withdrawGrowingSource() {
        flags.withLock { $0.withdrawn = true }
    }

    // MARK: - IOReader

    func read(_ buffer: UnsafeMutablePointer<UInt8>?, size n: Int32) -> Int32 {
        guard let buffer, n > 0 else { return -1 }
        lock.lock(); defer { lock.unlock() }
        while true {
            let got = Darwin.pread(fd, buffer, Int(n), off_t(position))
            if got > 0 {
                position += Int64(got)
                return Int32(got)
            }
            if got < 0 {
                if errno == EINTR { continue }
                return -1
            }
            // At the current end. Is the source still expected to grow?
            let f = flags.withLock { $0 }
            if f.cancelled { return -1 }
            let size = Self.currentSize(fd)
            if size > lastKnownSize {
                lastKnownSize = size
                lastGrowthAt = Date()
                continue                       // grew while we were reading: read again
            }
            if f.withdrawn || Date().timeIntervalSince(lastGrowthAt) >= deadline {
                return 0                       // end of stream, exactly once, at the true end
            }
            // Sleep in slices so a cancel or a withdraw is honoured promptly.
            var slept = 0.0
            while slept < pollInterval {
                let slice = min(0.05, pollInterval - slept)
                Thread.sleep(forTimeInterval: slice)
                slept += slice
                let now = flags.withLock { $0 }
                if now.cancelled { return -1 }
                if now.withdrawn { break }
            }
        }
    }

    func seek(offset: Int64, whence: Int32) -> Int64 {
        lock.lock(); defer { lock.unlock() }
        let size = Self.currentSize(fd)
        if size > lastKnownSize { lastKnownSize = size; lastGrowthAt = Date() }
        let logicalSize = max(0, size - physicalBase)
        if whence == 65536 { return logicalSize }            // AVSEEK_SIZE: the size as of now
        let target: Int64
        switch whence {
        case SEEK_SET: target = physicalBase + offset
        case SEEK_CUR: target = position + offset
        case SEEK_END: target = physicalBase + logicalSize + offset
        default: return -1
        }
        guard target >= physicalBase else { return -1 }
        position = target
        return target - physicalBase
    }

    func close() {
        flags.withLock { $0.cancelled = true }
    }

    func cancel() {
        flags.withLock { $0.cancelled = true }
    }

    /// One-shot: a second cursor over a file that is still growing would need its own growth
    /// bookkeeping, and nothing on the software live path asks for one.
    func makeIndependentReader() -> IOReader? { nil }

    /// A recording is never a disc image; skip the sparse signature reads.
    var discImageProbeEnabled: Bool { false }
}
