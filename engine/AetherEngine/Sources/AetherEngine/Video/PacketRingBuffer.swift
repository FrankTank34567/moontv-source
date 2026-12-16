import Foundation

/// Keyframe-indexed disk-spooled DVR ring buffer. Eviction is keyframe-aligned (the retained span
/// always starts at a decodable keyframe). Bytes are spooled into rolling CHUNK files under a scratch
/// dir (about 8 MB each by default); the in-RAM index holds only metadata. NSLock guards the index
/// (demux-thread appends, seek/feeder/still-decoder reads).
///
/// **Why chunks and not one file per packet (Moon TV timeshift, 2026-09-24).** The first spool wrote
/// every packet to its own file. At the measured aerial interleave of about 80 packets a second that
/// is 144,000 files for the shipped 30 minute window and 576,000 for the 2 hour window an in-progress
/// recording wants, all in the app's tmp container, plus one `open`/`write`/`close` per packet and one
/// `open`/`mmap`/`close` per read. Chunks keep the file count in the tens, make an append one
/// `pwrite` and a read one `pread`, and let eviction drop whole files.
///
/// **Two retention bounds.** `windowSeconds` (time behind the newest PTS) as before, and an optional
/// `byteCap` (bytes retained on disk, for a device whose tmp volume is the real limit). Eviction runs
/// on whichever cuts deeper, and both cut to a keyframe. `bytesRetained` and `ingestBytesPerSecond`
/// let the host size the budget from what the source actually delivers.
///
/// **The edge only moves on a timestamp it can trust (`LiveEdgeGuard`).** The edge is the newest PTS
/// appended, and eviction cuts to `edge - windowSeconds`, so one packet with a damaged timestamp far
/// ahead of the rest (a flipped high bit in a PES header on a weak aerial channel) used to move the
/// edge hours on and evict the whole ring at once. The demux loops fold the timeline first
/// (`LiveTimelineFold`), so nothing should arrive here past the edge by more than jitter; this is the
/// backstop for anything that ever does. A packet far past the edge is refused (not stored, `append`
/// returns false) until enough packets agree on the new clock, and a packet FFmpeg flagged corrupt
/// never moves the edge at all.
///
/// Thread-safe: all mutable state is guarded by `lock` (NSLock), so it is safe to share across the
/// demux/seek/feeder threads and capture in @Sendable closures. The writer side is additionally
/// serialised by `writerLock` (one chunk file is being appended at a time).
final class PacketRingBuffer: @unchecked Sendable {

    // MARK: - Public types

    /// A single packet as returned by `packet(atSeq:)` and `packets(seqRange:)`.
    struct Packet {
        let pts: Double
        let isKeyframe: Bool
        let isVideo: Bool
        let bytes: Data
        /// The source stream the packet came from, or -1 when the writer did not say. The live
        /// reader writes every audio stream of the source into the ring, each under its own index,
        /// so a soundtrack change is a choice of which ones the feeder decodes, made in place
        /// (`SWAudioTrackSwitch`), not a reopen of the source.
        var streamIndex: Int32 = -1
    }

    enum SpoolError: Error, CustomStringConvertible {
        case closed
        case openFailed(chunk: Int32, errno: Int32)
        case writeFailed(errno: Int32)

        var description: String {
            switch self {
            case .closed: return "PacketRingBuffer: append after close"
            case .openFailed(let chunk, let e): return "PacketRingBuffer: cannot create chunk \(chunk) (errno \(e))"
            case .writeFailed(let e): return "PacketRingBuffer: chunk write failed (errno \(e))"
            }
        }
    }

    // MARK: - Private types

    /// 32 bytes; 576,000 of them (a 2 hour window at the aerial interleave) are 18 MB of index.
    /// `streamIndex` sits last, in the four bytes of tail padding `length` left, so the stride
    /// stays 32 (`PacketRingBufferStreamIndexTests`).
    private struct Entry {
        let pts: Double
        let isKeyframe: Bool
        let isVideo: Bool
        let chunk: Int32
        let offset: Int64
        let length: Int32
        let streamIndex: Int32
    }

    /// The index entry's stride, for the test that holds it at 32 bytes.
    static var entryStride: Int { MemoryLayout<Entry>.stride }

    // MARK: - Configuration

    /// Chunk file size the spool rolls at. A packet never straddles two chunks; a packet larger than
    /// this gets a chunk of its own.
    static let defaultChunkBytes = 8 * 1024 * 1024

    private let windowSeconds: Double
    /// Bytes the ring may retain, or nil for time-only retention. Exposed for the host's log line.
    let byteCap: Int64?
    private let scratch: URL
    private let chunkBytes: Int

    // MARK: - Index state (guarded by `lock`)

    private let lock = NSLock()

    /// Retained entries are `entries[head...]`. Eviction advances `head` instead of removing a prefix
    /// from the front of a 576k-element array on every GOP; the array is compacted only when the
    /// dead prefix is at least half of it, which keeps every append amortised O(1).
    private var entries: [Entry] = []
    private var head = 0
    /// Sequence number of `entries[head]`; eviction advances this instead of renumbering. Feeder cursor below `firstSeq` = fell out of window.
    private var firstSeq: Int = 0

    /// Absolute sequence numbers of the retained KEYFRAMES, ascending.
    ///
    /// **Why this exists.** `seq(forKeyframeAtOrBefore:)` was a reverse linear
    /// scan over every retained entry, run while holding the same lock the
    /// demux writer appends under. At the shipped 1800-second DVR window that
    /// is on the order of 144,000 entries examined per lookup, and a scan asks
    /// for one on every step. The writer is a live television stream and cannot
    /// wait.
    ///
    /// **Why a binary search over these is sound when one over `entries` would
    /// not be.** Packets arrive in DECODE order, so `pts` across all entries is
    /// not monotonic: B-frames legitimately go backwards. Keyframes do not.
    /// An I-frame's presentation time is always greater than the previous
    /// I-frame's, in both decode and presentation order, so this array is
    /// sorted by `pts` even though `entries` is not. Searching keyframes is
    /// therefore correct; searching everything would not be.
    private var keyframeSeqs: [Int] = []
    /// Parallel to `keyframeSeqs`: bytes appended to the ring BEFORE that keyframe, on the monotonic
    /// `bytesAppended` counter. Bytes retained from keyframe `j` onward are therefore
    /// `bytesAppended - keyframeBytesBefore[j]`, which is what makes the byte-cap pivot a binary
    /// search rather than a walk over the entries under the writer's lock.
    private var keyframeBytesBefore: [Int64] = []
    /// Monotonic byte counters; `bytesAppended - bytesEvicted` is what the ring holds.
    private var bytesAppended: Int64 = 0
    private var bytesEvicted: Int64 = 0
    private var edge: Double = -.infinity
    private var edgeGuard = LiveEdgeGuard()
    private var closed: Bool = false
    /// Lowest chunk index that may still hold a retained entry. Chunks below it have been unlinked.
    private var oldestChunk: Int32 = 0

    // MARK: - Writer state (guarded by `writerLock`; the demux thread is the only appender)

    private let writerLock = NSLock()
    private var writeFD: Int32 = -1
    private var writeChunk: Int32 = -1
    private var writeChunkBytes: Int64 = 0

    // MARK: - Reader state (guarded by `fdLock`)

    /// Read descriptors per chunk, opened on first read and closed when the chunk is evicted. The
    /// `pread` runs under `fdLock` so an evictor can never close a descriptor out from under a read
    /// (a closed number can be reused by an unrelated `open` an instant later).
    private let fdLock = NSLock()
    private var readFDs: [Int32: Int32] = [:]

    // MARK: - Init / close

    init(windowSeconds: Double, byteCap: Int64? = nil, scratch: URL,
         chunkBytes: Int = PacketRingBuffer.defaultChunkBytes) throws {
        self.windowSeconds = windowSeconds
        self.byteCap = byteCap.map { max(1, $0) }
        self.scratch = scratch
        self.chunkBytes = max(1, chunkBytes)
    }

    deinit {
        // `close()` is the contract; this only keeps descriptors from outliving a ring that was
        // dropped without one.
        if writeFD >= 0 { Darwin.close(writeFD) }
        for fd in readFDs.values { Darwin.close(fd) }
    }

    /// Idempotent teardown. State is cleared synchronously so the ring is immediately
    /// unusable; the scratch-directory removal is dispatched to a background queue so
    /// filesystem I/O never blocks the caller.
    func close() {
        writerLock.lock()
        lock.lock()
        guard !closed else { lock.unlock(); writerLock.unlock(); return }
        closed = true
        entries.removeAll(keepingCapacity: false)
        head = 0
        // The keyframe index has to go with the entries it indexes. Left behind, it kept
        // `firstKeyframeSeq()` answering with a seq in the OLD numbering after `firstSeq` had been
        // reset to 0 -- a seq that addresses nothing -- and held the whole index (one Int per
        // retained keyframe, ~900 at a 1800 s window and a 2 s GOP) resident for the life of the
        // object. The doc above promises the ring is immediately unusable; everything else in this
        // block is cleared for exactly that reason.
        keyframeSeqs.removeAll(keepingCapacity: false)
        keyframeBytesBefore.removeAll(keepingCapacity: false)
        edge = -.infinity
        edgeGuard = LiveEdgeGuard()
        bytesAppended = 0
        bytesEvicted = 0
        firstSeq = 0
        oldestChunk = 0
        lock.unlock()
        if writeFD >= 0 { Darwin.close(writeFD); writeFD = -1 }
        writeChunk = -1
        writeChunkBytes = 0
        writerLock.unlock()

        fdLock.lock()
        for fd in readFDs.values { Darwin.close(fd) }
        readFDs.removeAll()
        fdLock.unlock()

        // Removed, THEN released from the process's scratch ownership (ScratchDirectories), so a
        // concurrent sweep never sees this directory unclaimed while it still exists.
        DispatchQueue.global(qos: .userInitiated).async { [scratch] in
            ScratchDirectories.removeOwnedDirectory(scratch)
        }
    }

    // MARK: - Writer

    /// Appends one packet. Returns false when the edge guard refused it (a timestamp far past the
    /// edge that the packets after it have not confirmed, or a corrupt one): it is not stored.
    /// `corrupt` is FFmpeg's `AV_PKT_FLAG_CORRUPT`: such a packet is stored when its timestamp is
    /// near the edge (the decoder may still use its data) but never moves the edge.
    @discardableResult
    func append(pts: Double, isKeyframe: Bool, isVideo: Bool, bytes: Data, streamIndex: Int32 = -1,
                corrupt: Bool = false) throws -> Bool {
        writerLock.lock()
        defer { writerLock.unlock() }
        lock.lock()
        let isClosed = closed
        let verdict = isClosed ? .keep : edgeGuard.judge(pts: pts, edge: edge, corrupt: corrupt)
        lock.unlock()
        if isClosed { throw SpoolError.closed }
        if verdict == .refuse { return false }

        // Roll before the write, so a packet never straddles two chunks. An empty current chunk
        // takes any packet, however large.
        if writeFD < 0 || (writeChunkBytes > 0 && writeChunkBytes + Int64(bytes.count) > Int64(chunkBytes)) {
            try rollChunkWriterLocked()
        }
        let offset = writeChunkBytes
        try Self.pwriteAll(fd: writeFD, bytes: bytes, at: offset)
        writeChunkBytes += Int64(bytes.count)
        let entry = Entry(pts: pts, isKeyframe: isKeyframe, isVideo: isVideo,
                          chunk: writeChunk, offset: offset, length: Int32(clamping: bytes.count),
                          streamIndex: streamIndex)

        lock.lock()
        guard !closed else { lock.unlock(); return true }
        entries.append(entry)
        if isKeyframe {
            keyframeSeqs.append(firstSeq + (entries.count - head) - 1)
            keyframeBytesBefore.append(bytesAppended)
        }
        bytesAppended += Int64(bytes.count)
        if verdict == .advance, pts > edge { edge = pts }
        let evictedChunks = evictLocked()
        lock.unlock()

        if !evictedChunks.isEmpty { dropChunks(evictedChunks) }   // filesystem I/O outside the index lock
        return true
    }

    /// Caller holds `writerLock`.
    private func rollChunkWriterLocked() throws {
        if writeFD >= 0 { Darwin.close(writeFD); writeFD = -1 }
        let next = writeChunk &+ 1
        let path = chunkURL(next).path
        let fd = Darwin.open(path, O_WRONLY | O_CREAT | O_TRUNC | O_CLOEXEC, 0o600)
        guard fd >= 0 else { throw SpoolError.openFailed(chunk: next, errno: errno) }
        writeFD = fd
        writeChunk = next
        writeChunkBytes = 0
    }

    private static func pwriteAll(fd: Int32, bytes: Data, at offset: Int64) throws {
        guard !bytes.isEmpty else { return }
        try bytes.withUnsafeBytes { raw in
            guard let base = raw.baseAddress else { return }
            var written = 0
            while written < raw.count {
                let n = Darwin.pwrite(fd, base.advanced(by: written), raw.count - written, off_t(offset) + off_t(written))
                if n < 0 {
                    if errno == EINTR { continue }
                    throw SpoolError.writeFailed(errno: errno)
                }
                written += n
            }
        }
    }

    private func chunkURL(_ chunk: Int32) -> URL {
        scratch.appendingPathComponent("chunk-\(chunk).bin")
    }

    /// Close any read descriptor and unlink the files of chunks nothing retained refers to any more.
    private func dropChunks(_ chunks: [Int32]) {
        fdLock.lock()
        for c in chunks {
            if let fd = readFDs.removeValue(forKey: c) { Darwin.close(fd) }
        }
        fdLock.unlock()
        for c in chunks {
            try? FileManager.default.removeItem(at: chunkURL(c))
        }
    }

    // MARK: - Byte reads

    /// One `pread` under `fdLock`. nil when the chunk is gone (evicted between the index snapshot and
    /// this read) or the read came up short, which callers treat exactly like the missing packet file
    /// of the first spool: skip it.
    private func readBytes(_ e: Entry) -> Data? {
        let length = Int(e.length)
        fdLock.lock()
        defer { fdLock.unlock() }
        guard let fd = readFDLocked(for: e.chunk) else { return nil }
        if length == 0 { return Data() }
        var data = Data(count: length)
        let n = data.withUnsafeMutableBytes { raw -> Int in
            guard let base = raw.baseAddress else { return -1 }
            var got = 0
            while got < length {
                let r = Darwin.pread(fd, base.advanced(by: got), length - got, off_t(e.offset) + off_t(got))
                if r < 0 { if errno == EINTR { continue }; return -1 }
                if r == 0 { break }
                got += r
            }
            return got
        }
        guard n == length else { return nil }
        return data
    }

    /// Caller holds `fdLock`.
    private func readFDLocked(for chunk: Int32) -> Int32? {
        if let fd = readFDs[chunk] { return fd }
        let fd = Darwin.open(chunkURL(chunk).path, O_RDONLY | O_CLOEXEC)
        guard fd >= 0 else { return nil }
        readFDs[chunk] = fd
        return fd
    }

    private func packet(from e: Entry) -> Packet? {
        guard let data = readBytes(e) else { return nil }
        return Packet(pts: e.pts, isKeyframe: e.isKeyframe, isVideo: e.isVideo, bytes: data,
                      streamIndex: e.streamIndex)
    }

    // MARK: - Reader

    func keyframePts(atOrBefore target: Double) throws -> Double? {
        lock.lock()
        defer { lock.unlock() }
        guard let seq = keyframeSeqLocked(atOrBefore: target) else { return nil }
        let idx = seq - firstSeq
        guard idx >= 0, head + idx < entries.count else { return nil }
        return entries[head + idx].pts
    }

    // `packets(fromPts:)` was deleted 2026-09-24 (APP-MEMORY-LIMITS-AUDIT-2026-09-24, row P1). It
    // filtered every retained entry under the writer's lock and then read ALL of their bytes into
    // one array: at a two hour recording window that is the whole spool, gigabytes, in RAM at once.
    // Nothing in the engine or the app called it. The ring tests that used it as an inspection
    // hook now read through `packet(atSeq:)` (PacketRingBufferTestSupport.swift).

    // MARK: - Sequential consumption (live feeder)

    var seqBounds: (first: Int, end: Int) {
        lock.lock()
        defer { lock.unlock() }
        return (firstSeq, firstSeq + (entries.count - head))
    }

    /// Returns packet for `seq`, or nil if evicted or not yet appended. Index lock NOT held across the disk read.
    func packet(atSeq seq: Int) -> Packet? {
        lock.lock()
        let idx = seq - firstSeq
        guard idx >= 0, head + idx < entries.count else {
            lock.unlock()
            return nil
        }
        let entry = entries[head + idx]
        lock.unlock()
        return packet(from: entry)
    }

    func seq(forKeyframeAtOrBefore target: Double) -> Int? {
        lock.lock()
        defer { lock.unlock() }
        return keyframeSeqLocked(atOrBefore: target)
    }

    /// The first keyframe at or AFTER `target`.
    ///
    /// There was no at-or-after accessor at all, which is why anything wanting
    /// to step FORWARD through keyframes had to scan. Same binary search,
    /// opposite end.
    func seq(forKeyframeAtOrAfter target: Double) -> Int? {
        lock.lock()
        defer { lock.unlock() }
        var lo = 0
        var hi = keyframeSeqs.count - 1
        var best: Int?
        while lo <= hi {
            let mid = (lo + hi) / 2
            guard let pts = ptsForKeyframeLocked(at: mid) else { return nil }
            if pts >= target {
                best = keyframeSeqs[mid]
                hi = mid - 1
            } else {
                lo = mid + 1
            }
        }
        return best
    }

    /// The keyframe immediately before the one containing `target`, which is
    /// what a step BACKWARD through a GOP needs.
    ///
    /// `keyframeSeqs` is ascending in `seq`, so locating the at-or-before
    /// keyframe's own slot is a binary search, not `firstIndex(of:)`. The linear
    /// form this replaces walked every retained keyframe under the writer's
    /// lock, and a reverse scan asks for one of these on EVERY step, so it was
    /// the per-tick cost the E0.2 index was added to remove.
    func seq(forKeyframeBefore target: Double) -> Int? {
        lock.lock()
        defer { lock.unlock() }
        guard let atOrBefore = keyframeSeqLocked(atOrBefore: target),
              let i = keyframeIndexLocked(ofSeq: atOrBefore),
              i > 0 else { return nil }
        return keyframeSeqs[i - 1]
    }

    /// Every retained keyframe sequence in `range`, ascending. For planning a
    /// run of steps in one lock acquisition instead of one per step.
    ///
    /// **Why two binary searches and not a filter.** The `enumerated().compactMap`
    /// this replaces was a full linear pass over every retained keyframe, held
    /// under the same NSLock `append` takes. At the shipped 1800-second window
    /// and the measured 1.5-second aerial GOP that is roughly 1,200 keyframes
    /// examined per call, against a writer that is a live television stream and
    /// cannot wait. `keyframeSeqs` is sorted by `pts` (see the property's own
    /// comment for why that is true of keyframes but not of `entries`), so the
    /// answer is a contiguous slice and both of its ends are findable in
    /// log time.
    ///
    /// Bounds are INCLUSIVE at both ends, matching the `range.contains(pts)`
    /// the filter form used. Callers rely on the upper bound being inclusive to
    /// get the keyframe that starts the GOP at the range edge.
    func keyframeSeqs(in range: ClosedRange<Double>) -> [Int] {
        lock.lock()
        defer { lock.unlock() }
        guard !keyframeSeqs.isEmpty else { return [] }

        // First index whose pts >= range.lowerBound.
        var lo = 0
        var hi = keyframeSeqs.count - 1
        var start: Int?
        while lo <= hi {
            let mid = (lo + hi) / 2
            guard let pts = ptsForKeyframeLocked(at: mid) else { return [] }
            if pts >= range.lowerBound {
                start = mid
                hi = mid - 1
            } else {
                lo = mid + 1
            }
        }

        // Last index whose pts <= range.upperBound.
        lo = 0
        hi = keyframeSeqs.count - 1
        var end: Int?
        while lo <= hi {
            let mid = (lo + hi) / 2
            guard let pts = ptsForKeyframeLocked(at: mid) else { return [] }
            if pts <= range.upperBound {
                end = mid
                lo = mid + 1
            } else {
                hi = mid - 1
            }
        }

        guard let s = start, let e = end, s <= e else { return [] }
        return Array(keyframeSeqs[s...e])
    }

    /// Every retained packet whose sequence number lies in `seqRange`, ascending.
    ///
    /// **The whole point of this accessor is the lock discipline**, which is the
    /// one `packet(atSeq:)` already uses: the index slice is copied while the
    /// lock is held and every byte read happens AFTER it is released.
    /// A GOP walk wants 120-180 ring entries at the measured aerial interleave,
    /// and doing those reads under the lock would stall the demux writer for the
    /// duration of a disk read per entry.
    ///
    /// Deliberately NOT modelled on the deleted `packets(fromPts:)`, which filtered
    /// all ~144,000 retained entries under the lock and read every one of them.
    ///
    /// Out-of-window ends are clamped rather than treated as an error: eviction
    /// is front-only and runs concurrently, so a range planned a moment ago can
    /// legitimately have lost its head by the time it is read. Entries deleted
    /// between the snapshot and the read are dropped, as in `packet(atSeq:)`.
    /// The result is NOT trimmed to a keyframe: the caller planned the range off
    /// the keyframe index and is the only one who knows what alignment it wanted.
    func packets(seqRange: ClosedRange<Int>) -> [Packet] {
        lock.lock()
        let count = entries.count - head
        let lo = max(seqRange.lowerBound, firstSeq)
        let hi = min(seqRange.upperBound, firstSeq + count - 1)
        guard lo <= hi else { lock.unlock(); return [] }
        let slice = Array(entries[(head + lo - firstSeq)...(head + hi - firstSeq)])
        lock.unlock()

        return slice.compactMap { packet(from: $0) }
    }

    /// The `pts` of the entry at `seq` WITHOUT reading its bytes.
    ///
    /// `RingStillDecoder` records the absence of this as a real cost (see its
    /// `maxEntriesWalkedPerStill` comment): `packet(atSeq:)` reads one packet's
    /// bytes per entry, so anything that only wants a timestamp was paying a
    /// disk read for it. A GOP walk asks for timestamps far more often than it
    /// asks for bytes -- planning a scan step needs the GOP's start and end
    /// times and none of its packets -- so this is the accessor that keeps
    /// planning off the filesystem entirely.
    func pts(atSeq seq: Int) -> Double? {
        lock.lock()
        defer { lock.unlock() }
        let idx = seq - firstSeq
        guard idx >= 0, head + idx < entries.count else { return nil }
        return entries[head + idx].pts
    }

    /// The first retained AUDIO entry in `range` whose timestamp is at or after `pts`, from the index
    /// alone (no disk read). For the look-ahead pump's refeed after the audio renderer dropped what it
    /// was holding (`AudioRefeedPolicy`): it starts again where the renderer's flushed audio began.
    /// Nil when no audio entry in the retained part of `range` qualifies. `streamIndex`, when given,
    /// counts only that stream's entries: a ring that carries every soundtrack of the source answers
    /// for the one being played (`SWAudioTrackSwitch`).
    func firstAudioSeq(in range: Range<Int>, atOrAfterPts pts: Double, streamIndex: Int32? = nil) -> Int? {
        lock.lock()
        defer { lock.unlock() }
        let lower = max(range.lowerBound, firstSeq)
        let upper = min(range.upperBound, firstSeq + (entries.count - head))
        guard lower < upper, pts.isFinite else { return nil }
        for seq in lower..<upper {
            let e = entries[head + (seq - firstSeq)]
            if let streamIndex, e.streamIndex != streamIndex { continue }
            if !e.isVideo, e.pts >= pts { return seq }
        }
        return nil
    }

    /// The first retained keyframe STRICTLY after `seq`, in the sequence-number
    /// domain.
    ///
    /// **Why a seq-domain stepper exists next to the pts-domain ones.** Walking
    /// GOP to GOP through `seq(forKeyframeAtOrAfter:)` means feeding it the
    /// current GOP's pts plus some epsilon, and choosing that epsilon is a
    /// correctness problem with no right answer: too small and a Double that
    /// compares equal returns the same GOP forever (a scan that stops dead),
    /// too large and a short GOP is skipped (a scan that jumps). Sequence
    /// numbers are Ints and are dense, so `seq + 1` is exact. Nothing here
    /// converts through seconds at all.
    func keyframeSeq(after seq: Int) -> Int? {
        lock.lock()
        defer { lock.unlock() }
        let i = keyframeLowerBoundLocked(seq: seq + 1)
        return i < keyframeSeqs.count ? keyframeSeqs[i] : nil
    }

    /// The last retained keyframe at or before `seq`, in the sequence-number
    /// domain. Companion to `keyframeSeq(after:)`; same reason for existing.
    func keyframeSeq(atOrBefore seq: Int) -> Int? {
        lock.lock()
        defer { lock.unlock() }
        let i = keyframeLowerBoundLocked(seq: seq + 1) - 1
        return i >= 0 ? keyframeSeqs[i] : nil
    }

    /// Sequence and `pts` of the oldest and newest retained KEYFRAMES, or nil
    /// when the ring holds no keyframe yet.
    ///
    /// Reported off the keyframe index rather than off `entries.first`/`.last`
    /// because a scan cannot present a position it cannot start decoding at,
    /// and because `entries.last.pts` is not the largest pts in the ring:
    /// packets arrive in DECODE order, so a trailing B-frame's pts goes
    /// backwards. Keyframe pts is monotonic (see `keyframeSeqs`), so these two
    /// are real bounds.
    func keyframeBounds() -> (first: (seq: Int, pts: Double), last: (seq: Int, pts: Double))? {
        lock.lock()
        defer { lock.unlock() }
        guard let f = keyframeSeqs.first, let l = keyframeSeqs.last,
              let fp = ptsForKeyframeLocked(at: 0),
              let lp = ptsForKeyframeLocked(at: keyframeSeqs.count - 1) else { return nil }
        return ((f, fp), (l, lp))
    }

    /// Caller must hold the lock. Index of the first entry in `keyframeSeqs`
    /// whose value is >= `seq`, or `keyframeSeqs.count` when there is none.
    /// `keyframeSeqs` is ascending, so this is the one primitive the three
    /// seq-domain accessors above are all expressed in.
    private func keyframeLowerBoundLocked(seq: Int) -> Int {
        var lo = 0
        var hi = keyframeSeqs.count
        while lo < hi {
            let mid = (lo + hi) / 2
            if keyframeSeqs[mid] < seq { lo = mid + 1 } else { hi = mid }
        }
        return lo
    }

    /// Caller must hold the lock. Slot of `seq` within `keyframeSeqs`, which is
    /// ascending, so this is a binary search over Ints with no `entries` lookup.
    private func keyframeIndexLocked(ofSeq seq: Int) -> Int? {
        let i = keyframeLowerBoundLocked(seq: seq)
        guard i < keyframeSeqs.count, keyframeSeqs[i] == seq else { return nil }
        return i
    }

    /// Caller must hold the lock.
    private func keyframeSeqLocked(atOrBefore target: Double) -> Int? {
        var lo = 0
        var hi = keyframeSeqs.count - 1
        var best: Int?
        while lo <= hi {
            let mid = (lo + hi) / 2
            guard let pts = ptsForKeyframeLocked(at: mid) else { return nil }
            if pts <= target {
                best = keyframeSeqs[mid]
                lo = mid + 1
            } else {
                hi = mid - 1
            }
        }
        return best
    }

    /// Caller must hold the lock. Defensive against an index that eviction has
    /// moved out from under us: returns nil rather than trapping.
    private func ptsForKeyframeLocked(at indexInKeyframes: Int) -> Double? {
        guard indexInKeyframes >= 0, indexInKeyframes < keyframeSeqs.count else { return nil }
        let idx = keyframeSeqs[indexInKeyframes] - firstSeq
        guard idx >= 0, head + idx < entries.count else { return nil }
        return entries[head + idx].pts
    }

    /// Sequence of the EARLIEST retained keyframe, or nil if the ring holds no keyframe yet. DVR reseed
    /// floor when a target precedes every keyframe: seeding seqBounds.first (firstSeq) can land mid-GOP,
    /// since leading entries appended before the first eviction are not guaranteed keyframe-aligned.
    func firstKeyframeSeq() -> Int? {
        lock.lock()
        defer { lock.unlock() }
        return keyframeSeqs.first
    }

    // MARK: - Diagnostics

    var oldestPts: Double? {
        lock.lock()
        defer { lock.unlock() }
        return head < entries.count ? entries[head].pts : nil
    }

    /// Bytes the retained entries occupy. The files on disk can hold up to one chunk more than this:
    /// a chunk is unlinked once NOTHING in it is retained, and the index evicts to a keyframe, not to
    /// a chunk boundary.
    var bytesRetained: Int64 {
        lock.lock()
        defer { lock.unlock() }
        return bytesAppended - bytesEvicted
    }

    /// Bytes the ring holds from `seq` to its newest packet, for the read-ahead bound
    /// (`ReadAheadBound`). Counted from the last retained keyframe at or before `seq` off the
    /// per-keyframe counters (one binary search under the lock, no walk over the entries), so it
    /// over-counts by at most the part of one GOP before `seq`; an over-count only holds the reader a
    /// little earlier. Zero at or past the edge; everything retained for a `seq` before the first
    /// retained keyframe.
    func bytesRetained(fromSeq seq: Int) -> Int64 {
        lock.lock()
        defer { lock.unlock() }
        let retained = bytesAppended - bytesEvicted
        guard seq < firstSeq + (entries.count - head) else { return 0 }
        let i = keyframeLowerBoundLocked(seq: seq + 1) - 1
        guard i >= 0 else { return retained }
        return min(retained, bytesAppended - keyframeBytesBefore[i])
    }

    /// Seconds of PTS between the oldest retained packet and the newest, or nil while empty.
    var retainedSpanSeconds: Double? {
        lock.lock()
        defer { lock.unlock() }
        guard head < entries.count, edge.isFinite else { return nil }
        return max(0, edge - entries[head].pts)
    }

    /// Bytes per second OF PTS over the retained span (what the source delivers per second of
    /// programme, not per second of wall clock), or nil until the ring holds at least one second.
    /// The host derives a byte budget from it: `budgetSeconds * ingestBytesPerSecond`.
    var ingestBytesPerSecond: Double? {
        lock.lock()
        defer { lock.unlock() }
        guard head < entries.count, edge.isFinite else { return nil }
        let span = edge - entries[head].pts
        guard span >= 1 else { return nil }
        return Double(bytesAppended - bytesEvicted) / span
    }

    /// Number of chunk files the ring currently keeps (oldest live chunk through the writer's).
    var chunkFileCount: Int {
        lock.lock()
        let oldest = oldestChunk
        let empty = head >= entries.count
        lock.unlock()
        writerLock.lock()
        let newest = writeChunk
        writerLock.unlock()
        guard !empty, newest >= oldest else { return 0 }
        return Int(newest - oldest) + 1
    }

    // MARK: - Internal

    /// Drop leading entries outside `edge - windowSeconds` AND, under a `byteCap`, enough leading
    /// entries to bring the retained bytes under the cap; keyframe-aligned in both cases (the deeper
    /// pivot wins). Forward scan for the time pivot: backward scan walked ~150k entries per append at
    /// 80 pkt/s; forward scan touches a few hundred at most. Binary search over the per-keyframe byte
    /// counters for the byte pivot. Returns the chunk indices that no longer hold a retained entry;
    /// the caller unlinks them after releasing the lock. Caller holds the lock.
    private func evictLocked() -> [Int32] {
        let count = entries.count - head
        guard count > 0 else { return [] }

        // Time pivot: index (relative to head) of the last keyframe at or below the cutoff.
        let cutoff = edge - windowSeconds
        var pivot = 0
        var i = 0
        while i < count, entries[head + i].pts <= cutoff {
            if entries[head + i].isKeyframe { pivot = i }
            i += 1
        }

        // Byte pivot: the earliest keyframe from which the retained bytes fit under the cap. When
        // even the newest GOP alone is over the cap, keep that GOP: a ring that evicted its own
        // newest keyframe would have nothing decodable at all.
        if let cap = byteCap, bytesAppended - bytesEvicted > cap, !keyframeSeqs.isEmpty {
            var lo = 0
            var hi = keyframeSeqs.count - 1
            var found: Int?
            while lo <= hi {
                let mid = (lo + hi) / 2
                if bytesAppended - keyframeBytesBefore[mid] <= cap {
                    found = mid
                    hi = mid - 1
                } else {
                    lo = mid + 1
                }
            }
            let j = found ?? (keyframeSeqs.count - 1)
            let idx = keyframeSeqs[j] - firstSeq
            if idx > pivot { pivot = idx }
        }

        guard pivot > 0, pivot < count else { return [] }

        var dropped: Int64 = 0
        for k in 0..<pivot { dropped += Int64(entries[head + k].length) }
        bytesEvicted += dropped
        head += pivot
        firstSeq += pivot
        // Compact only when the dead prefix dominates: amortised O(1) per append, and never a
        // 576k-element memmove on every GOP.
        if head >= 4096, head * 2 >= entries.count {
            entries.removeFirst(head)
            head = 0
        }
        // Drop the keyframe index's now-evicted prefix. Sorted, so this is a
        // prefix removal rather than a filter: eviction is front-only.
        let keep = keyframeLowerBoundLocked(seq: firstSeq)
        if keep > 0 {
            keyframeSeqs.removeFirst(keep)
            keyframeBytesBefore.removeFirst(keep)
        }
        // Whole chunks below the new first entry hold nothing retained any more.
        let firstChunk = entries[head].chunk
        var deletable: [Int32] = []
        while oldestChunk < firstChunk {
            deletable.append(oldestChunk)
            oldestChunk += 1
        }
        return deletable
    }
}
