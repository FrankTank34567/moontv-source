import Foundation

/// In-memory `IOReader` over one or more immutable `Data` blobs read as one stream. NSLock makes
/// read/seek safe off the demux thread.
///
/// The scrub-thumbnail path hands it TWO parts, init.mp4 and a cached segment, instead of their
/// concatenation (fix F20, APP-MEMORY-LIMITS-AUDIT-2026-09-24 row P11). The segment is an
/// `.alwaysMapped` read of the SegmentCache file, which is clean file-backed memory the kernel can
/// drop and page back in; `init + segment` copied it into one heap buffer the size of the whole
/// segment, held for as long as the extractor lived (five of them for VOD). Reading the parts in
/// place keeps the mapping a mapping.
final class DataIOReader: IOReader, @unchecked Sendable {
    private let parts: [Data]
    /// `starts[i]` is the stream offset of `parts[i]`; `total` is the stream length.
    private let starts: [Int]
    private let total: Int
    private var position = 0
    private let lock = NSLock()

    convenience init(data: Data) {
        self.init(parts: [data])
    }

    init(parts: [Data]) {
        let nonEmpty = parts.filter { !$0.isEmpty }
        var starts: [Int] = []
        var offset = 0
        for p in nonEmpty {
            starts.append(offset)
            offset += p.count
        }
        self.parts = nonEmpty
        self.starts = starts
        self.total = offset
    }

    func read(_ buffer: UnsafeMutablePointer<UInt8>?, size: Int32) -> Int32 {
        guard let buffer, size > 0 else { return -1 }
        lock.lock()
        defer { lock.unlock() }
        guard position < total else { return 0 }  // EOF
        let want = min(Int(size), total - position)
        var copied = 0
        // The last part starting at or before `position`.
        var i = starts.lastIndex(where: { $0 <= position }) ?? 0
        while copied < want, i < parts.count {
            let part = parts[i]
            let inPart = position + copied - starts[i]
            let n = min(want - copied, part.count - inPart)
            if n > 0 {
                // `Data` indices are not guaranteed to start at 0 (a slice keeps its parent's), so
                // copy relative to `startIndex`.
                let from = part.startIndex + inPart
                part.copyBytes(to: UnsafeMutableBufferPointer(start: buffer + copied, count: n),
                               from: from..<(from + n))
                copied += n
            }
            i += 1
        }
        position += copied
        return Int32(copied)
    }

    func seek(offset: Int64, whence: Int32) -> Int64 {
        // AVSEEK_SIZE (65536): report total length, do not move.
        if whence == 65536 { return Int64(total) }
        lock.lock()
        defer { lock.unlock() }
        let target: Int
        switch whence {
        case SEEK_SET: target = Int(offset)
        case SEEK_CUR: target = position + Int(offset)
        case SEEK_END: target = total + Int(offset)
        default: return -1
        }
        guard target >= 0 else { return -1 }
        position = min(target, total)
        return Int64(position)
    }

    func close() {}
}
