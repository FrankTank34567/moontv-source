import Foundation
import AVFoundation
import AetherLibavformat
import AetherLibavcodec
import AetherLibavutil

/// In-band CEA-608 closed-caption support for a demuxable caption track (`eia_608` / QuickTime `c608`) (#77).
///
/// Externalised tap: a read-only observer attached to the `HLSSegmentProducer`'s source demuxer (the
/// connection the engine already reads reliably). The producer keeps the `eia_608` caption stream, hands
/// each of its packets to the tap, then drops it (never muxed → output byte-identical). The tap decodes
/// on the pump thread
/// and **owns the cue buffer**, publishing an immutable snapshot to the MainActor whenever it changes.
/// The engine mirrors that snapshot into `subtitleCues` while the CC track is the active subtitle.
///
/// Because the tap holds the full buffer, enabling CC mid-playback shows captions instantly (mirror the
/// snapshot, no producer restart), and a seek that re-pumps an overlapping region can't create duplicate
/// cues (the single buffer owns them). `makeProducer` re-threads the observer onto every restart, so it
/// survives seek/reload/wedge with no second connection.
///
/// 608 field-1 / CC1 (see `CEA608Decoder`); on the A53 paths also CEA-708 service 1 (`CEA708Decoder`)
/// when the station sends no real 608 data (`captionSource`). Decode state is guarded by an internal lock
/// (the restart path can briefly overlap two pumps on one tap); `@unchecked Sendable` for the
/// observer-closure boundary. Snapshot publication hops to the MainActor.
final class ClosedCaptionTap: @unchecked Sendable {
    private weak var engine: AetherEngine?
    let ccStreamIndex: Int32

    /// Guards all decode state below. `ingest()` normally runs only on the single producer pump thread, but
    /// the restart path abandons an old pump after a 5 s join timeout (`HLSVideoEngine.performRestart`), so an
    /// abandoned old pump can briefly overlap the new one calling into the same tap. The lock keeps `decoder`
    /// (not thread-safe) and the cue buffer memory-safe under that overlap, mirroring `NativeSubtitleCueStore`
    /// (#55). Worst case during the rare overlap is a few garbled cues that self-correct on the next reset/EOC.
    private let lock = NSLock()

    private let decoder = CEA608Decoder()
    /// A53 paths only: CEA-708 service 1, for stations that send no 608 compatibility bytes.
    private let decoder708 = CEA708Decoder()
    private var lastPTS: Double = -1

    /// Which decoder's output feeds the cue buffer this session (A53 paths). 608 CC1 wins as soon as
    /// it carries real data (even after 708 cues were shown); 708 is used only while no real 608 data
    /// has been seen. Latched for the session: a seek reset keeps it. Guarded by `lock`.
    enum CaptionSource: Equatable { case undecided, cea608, cea708 }
    private var captionSource: CaptionSource = .undecided

    /// Locked reads for tests and diagnostics.
    var currentCaptionSource: CaptionSource { lock.lock(); defer { lock.unlock() }; return captionSource }
    var cueBufferSnapshot: [SubtitleCue] { lock.lock(); defer { lock.unlock() }; return cues }

    // Cue buffer, guarded by `lock`.
    private var cues: [SubtitleCue] = []
    private var openCueID: Int?
    private var nextID = 0

    /// Keep this many seconds of decoded cues behind the furthest-decoded caption (the producer runs
    /// ahead of the playhead, so this window comfortably covers the visible region in both directions).
    private static let retentionSeconds: Double = 180
    /// Provisional dwell for a caption with no explicit end yet; trimmed by the next caption/erase.
    private static let provisionalDwell: Double = 12

    /// Monotonic snapshot sequence. The MainActor hops are unstructured Tasks with no ordering guarantee,
    /// so a burst of rapid publishes (fast initial pump) could land a STALE snapshot after a fresh one and
    /// overwrite it, captions then render with un-trimmed provisional ends (too early / back-to-back).
    /// The engine drops any snapshot whose seq is older than the last it applied.
    private var publishSeq = 0
    /// Set from the MainActor on `seek()`; consumed on the next ingest to drop decoder + buffer state at a
    /// known discontinuity. A plain `Bool` write/read across threads is benign here, at worst a reset is
    /// applied one packet late. Preferred over a wall-clock PTS-gap heuristic, which false-fires on the
    /// long no-caption gaps (silence / music) that are normal for a sparse caption track.
    private var resetRequested = false

    /// #131 A53 mode (`ccStreamIndex == AetherEngine.a53ClosedCaptionTrackID`): triplets come from
    /// video-packet SEI (producer path, decode order) or decoded-frame side data (SW path,
    /// presentation order) instead of a demuxable caption stream. Guarded by `lock`.
    private var reorder = A53ReorderBuffer()
    private var reorderOverflowLogged = false
    private var a53Detected = false

    init(engine: AetherEngine, ccStreamIndex: Int32) {
        self.engine = engine
        self.ccStreamIndex = ccStreamIndex
    }

    /// Drop decoder + cue-buffer state on the next ingest. Called from `seek()` so a scrub starts clean.
    func requestReset() {
        lock.lock(); resetRequested = true; lock.unlock()
    }

    /// Consume a pending seek reset: drop decoder, cue-buffer, and reorder state at a known
    /// discontinuity so a scrub starts clean. Caller holds `lock`.
    private func consumeResetIfRequestedLocked() {
        guard resetRequested else { return }
        resetRequested = false
        reorder.reset()
        decoder.reset()
        decoder708.reset()
        cues.removeAll(keepingCapacity: true)
        openCueID = nil
    }

    /// Shared decode feed at a known presentation PTS; returns true when the cue buffer changed.
    /// A backward PTS jump means the producer re-anchored (live reopen / restart): drop stale
    /// decoder state AND the cue buffer so the old region can't bleed across the cut (or duplicate
    /// when the new region is re-pumped). A forward PTS gap is NOT treated as a seek; it's a normal
    /// silence/music gap in a sparse caption track. Caller holds `lock`.
    /// Pairs are dispatched in order by cc_type: 0 to the 608 decoder, 2/3 (DTVCC) to the 708
    /// decoder; the demuxable c608 path only ever passes type 0.
    private func feedLocked(pairs: [A53ReorderBuffer.Pair], pts: Double) -> Bool {
        if lastPTS >= 0, pts < lastPTS - 1.0 {
            decoder.reset()
            decoder708.reset()
            cues.removeAll(keepingCapacity: true)
            openCueID = nil
        }
        lastPTS = pts
        var changed = false
        for p in pairs {
            switch p.type {
            case 0:
                // 608 wins on its first CHARACTER, not on any non-padding pair: a station whose 608
                // field 1 carries only control codes (an EDM heartbeat) must not lock out its 708
                // service. Pop-on 608 loads its characters before the 708 window is shown, so a dual
                // stream still latches 608 before any 708 caption is drawn.
                if captionSource != .cea608, Self.isCaptionTextPair(p) {
                    if captionSource == .cea708 {
                        applyAction(.clear, pts: pts)
                        changed = true
                    }
                    captionSource = .cea608
                    decoder708.reset()
                }
                for action in decoder.feed(p.d0, p.d1) {
                    // Until 608 is chosen its clears and control codes change nothing on screen.
                    guard captionSource == .cea608 || captionSource == .undecided else { continue }
                    applyAction(action, pts: pts)
                    changed = true
                }
            case 2, 3:
                guard captionSource != .cea608 else { continue }
                for action in decoder708.feed(type: p.type, p.d0, p.d1) {
                    if captionSource == .undecided, case .display = action {
                        captionSource = .cea708
                        notifyCaptionsDetectedLocked()
                    }
                    guard captionSource == .cea708 else { continue }
                    applyAction(action, pts: pts)
                    changed = true
                }
            default:
                continue
            }
        }
        return changed
    }

    /// A field-1 pair that carries caption characters: a standard character pair, or a special
    /// character (CC1 0x11 / 0x30-0x3F). Parity must be valid on the first byte.
    static func isCaptionTextPair(_ p: A53ReorderBuffer.Pair) -> Bool {
        guard p.type == 0, p.d0.nonzeroBitCount % 2 == 1 else { return false }
        let b0 = p.d0 & 0x7F, b1 = p.d1 & 0x7F
        if b0 >= 0x20 { return true }
        return b0 == 0x11 && (0x30...0x3F).contains(b1)
    }

    /// A field-1 pair that is not null padding once the parity bits are stripped.
    private static func isRealCaptionPair(_ p: A53ReorderBuffer.Pair) -> Bool {
        p.type == 0 && ((p.d0 & 0x7F) != 0 || (p.d1 & 0x7F) != 0)
    }

    /// #131 lazy track surfacing: the first non-null field-1 pair (parity bits stripped) proves a
    /// real 608 service. Padding-only cc_data never surfaces a track. DTVCC pairs (type 2/3) never
    /// count here: 708 surfaces the track on its first service-1 text instead (`feedLocked`).
    static func containsRealCaptionData(_ pairs: [A53ReorderBuffer.Pair]) -> Bool {
        pairs.contains { isRealCaptionPair($0) }
    }

    /// Caller holds `lock`. Fires the engine's synthetic-track surfacing exactly once.
    private func detectCaptionDataLocked(_ pairs: [A53ReorderBuffer.Pair]) {
        guard !a53Detected, Self.containsRealCaptionData(pairs) else { return }
        notifyCaptionsDetectedLocked()
    }

    /// Caller holds `lock`. Real 608 data or the first 708 service-1 text: surface the synthetic
    /// track (same id and `eia_608` codec either way, so every host menu keeps working) once.
    private func notifyCaptionsDetectedLocked() {
        guard !a53Detected else { return }
        a53Detected = true
        Task { @MainActor [weak engine, weak self] in
            guard let self else { return }
            engine?.notifyA53CaptionsDetected(from: self)
        }
    }

    /// The A53 paths keep field-1 608 (type 0) and DTVCC (types 2/3) triplets, in transmission order.
    private static func a53Pairs(_ triplets: [CCDataParser.CCTriplet]) -> [A53ReorderBuffer.Pair] {
        triplets.compactMap { t in
            t.type == 1 ? nil : A53ReorderBuffer.Pair(d0: t.data0, d1: t.data1, type: t.type)
        }
    }

    /// #131 producer-path ingest: decode-order SEI triplet groups, reordered to presentation order
    /// before decode (see `A53ReorderBuffer`). Runs on the producer pump thread.
    func ingestA53(_ triplets: [CCDataParser.CCTriplet], ptsSeconds: Double, dtsSeconds: Double?) {
        let pairs = Self.a53Pairs(triplets)
        guard !pairs.isEmpty else { return }
        lock.lock()
        defer { lock.unlock() }
        consumeResetIfRequestedLocked()
        detectCaptionDataLocked(pairs)
        let ready = reorder.insert(pts: ptsSeconds, pairs: pairs, dts: dtsSeconds)
        if reorder.overflowed, !reorderOverflowLogged {
            reorderOverflowLogged = true
            EngineLog.emit("[AetherEngine] A53 reorder buffer overflow (non-monotonic video DTS?)",
                           category: .engine)
        }
        var changed = false
        for group in ready {
            changed = feedLocked(pairs: group.pairs, pts: group.pts) || changed
        }
        guard changed else { return }
        prune(referencePTS: lastPTS)
        publishSnapshot()
    }

    /// #131 SW-path ingest: decoded frames arrive in presentation order; bypasses the reorder
    /// buffer. Runs on the SW host's demux thread.
    func ingestA53Ordered(_ triplets: [CCDataParser.CCTriplet], ptsSeconds: Double) {
        let pairs = Self.a53Pairs(triplets)
        guard !pairs.isEmpty else { return }
        lock.lock()
        defer { lock.unlock() }
        consumeResetIfRequestedLocked()
        detectCaptionDataLocked(pairs)
        guard feedLocked(pairs: pairs, pts: ptsSeconds) else { return }
        prune(referencePTS: ptsSeconds)
        publishSnapshot()
    }

    /// Called on the producer pump thread for each CC-stream packet.
    func ingest(_ packet: UnsafePointer<AVPacket>, timeBase tb: AVRational) {
        let triplets = CCDataParser.parseCCDataTriplets(packet: packet).filter { $0.type == 0 }
        guard !triplets.isEmpty else { return }

        // Parsing above touches only the packet; everything below mutates shared decode state.
        lock.lock()
        defer { lock.unlock() }

        let raw = packet.pointee.pts != Int64.min ? packet.pointee.pts : packet.pointee.dts
        let pts: Double
        if raw != Int64.min, tb.num > 0, tb.den > 0 {
            pts = Double(raw) * Double(tb.num) / Double(tb.den)
        } else {
            pts = lastPTS >= 0 ? lastPTS : 0
        }

        consumeResetIfRequestedLocked()
        guard feedLocked(pairs: triplets.map { A53ReorderBuffer.Pair(d0: $0.data0, d1: $0.data1) },
                         pts: pts) else { return }
        prune(referencePTS: pts)
        publishSnapshot()
    }

    private func applyAction(_ action: CEA608Decoder.Action, pts: Double) {
        // Close the currently-displayed caption at this PTS.
        if let id = openCueID, let idx = cues.firstIndex(where: { $0.id == id }) {
            let c = cues[idx]
            if c.endTime > pts, c.startTime <= pts {
                cues[idx] = c.with(endTime: pts)
            }
            openCueID = nil
        }
        guard case .display(let text) = action, !text.isEmpty else { return }
        // Dedupe: an in-buffer re-decode of the same caption adopts the existing cue instead of stacking.
        if let existing = cues.first(where: { abs($0.startTime - pts) < 0.10 && $0.text == text }) {
            openCueID = existing.id
            return
        }
        let id = nextID
        nextID += 1
        let cue = SubtitleCue(id: id, startTime: pts, endTime: pts + Self.provisionalDwell, body: .text(text))
        var lo = 0, hi = cues.count
        while lo < hi { let m = (lo + hi) / 2; if cues[m].startTime < cue.startTime { lo = m + 1 } else { hi = m } }
        cues.insert(cue, at: lo)
        openCueID = id
    }

    private func prune(referencePTS: Double) {
        let cutoff = referencePTS - Self.retentionSeconds
        guard cutoff > 0 else { return }
        cues.removeAll { $0.endTime < cutoff && $0.id != openCueID }
    }

    private func publishSnapshot() {
        publishSeq += 1
        let snapshot = cues
        let seq = publishSeq
        let idx = ccStreamIndex
        Task { @MainActor [weak engine] in
            engine?.updateClosedCaptionCues(snapshot, seq: seq, ccStreamIndex: idx)
        }
    }
}

extension AetherEngine {

    /// True when the subtitle stream at `streamIndex` is an in-band CEA-608/708 track (rendered by the CC
    /// tap rather than the side-demuxer `EmbeddedSubtitleDecoder`).
    func activeSubtitleStreamIsClosedCaption(_ streamIndex: Int32) -> Bool {
        guard let codec = subtitleTracks.first(where: { $0.id == Int(streamIndex) })?.codec else { return false }
        return Self.isEmbeddedClosedCaptionCodec(codec)
    }

    /// Synthetic `TrackInfo.id` for A53/SEI-embedded captions (#131): no AVStream exists for them.
    /// Far above any real stream index, below `externalSubtitleTrackIDBase`.
    public static let a53ClosedCaptionTrackID = 99_608

    /// First subtitle track that is a REAL demuxable in-band CC stream. Excludes the synthetic A53
    /// entry (#131): reload paths that rebuild a session without re-probing still carry it in
    /// `subtitleTracks`, and it has no AVStream to tap or serve; session-arming code must never
    /// key on it (the #98 rendition and the c608 tap would bind to nonexistent stream 99608).
    var demuxableClosedCaptionTrack: TrackInfo? {
        subtitleTracks.first {
            Self.isEmbeddedClosedCaptionCodec($0.codec) && $0.id != Self.a53ClosedCaptionTrackID
                // A remote-HLS bypass caption option (AVMediaSelection, rendered by AVPlayer) is not a
                // demuxable stream either.
                && RemoteHLSMediaSelection.ordinal(forTrackID: $0.id) == nil
        }
    }

    /// #131: an A53-mode tap saw its first real caption data. Surface the synthetic `eia_608` track
    /// once; every existing CC selection/mirroring path (and host menus) keys off the codec + id.
    @MainActor
    func notifyA53CaptionsDetected(from tap: ClosedCaptionTap) {
        // A stale tap's pending notify (queued before a teardown/successor session swapped
        // `closedCaptionTap` out) must not resurrect the track on the wrong session.
        guard closedCaptionTap === tap else { return }
        guard !subtitleTracks.contains(where: { $0.id == Self.a53ClosedCaptionTrackID }) else { return }
        subtitleTracks.append(TrackInfo(
            id: Self.a53ClosedCaptionTrackID, name: "Closed Captions", codec: "eia_608",
            language: nil, isDefault: false))
        EngineLog.emit("[AetherEngine] A53 captions detected, surfaced synthetic CC track id=\(Self.a53ClosedCaptionTrackID)",
                       category: .engine)
    }

    /// Create the CC tap and wire it onto the video session before `start()` so the first producer keeps
    /// the CC stream. The tap runs for the whole session (CC packets are sparse, negligible cost) and
    /// maintains the cue buffer; cues are mirrored into `subtitleCues` only while CC is the active subtitle.
    /// #131: when the source has NO demuxable CC track, arm an A53-mode tap instead: the producer scans
    /// video-packet SEI for GA94 cc_data (H.264/HEVC only; the producer self-gates on codec) and the
    /// synthetic eia_608 track surfaces lazily on first real caption data (`notifyA53CaptionsDetected`).
    /// The tap buffers from packet 1, so no cues are lost before the menu entry exists.
    func setupClosedCaptionTapIfNeeded(session: HLSVideoEngine) {
        closedCaptionTap = nil
        ccCueSnapshot = []
        ccLastSnapshotSeq = 0
        ccNativeStore = nil
        // Excludes the synthetic A53 entry via `demuxableClosedCaptionTrack` (see its doc comment):
        // a reload that rebuilds the session without re-probing (audio switch, custom-source reload)
        // still carries it in subtitleTracks, and treating it as a real stream would arm a dead
        // observer, silently dropping captions after the reload.
        if let ccTrack = demuxableClosedCaptionTrack {
            let idx = Int32(ccTrack.id)
            let tap = ClosedCaptionTap(engine: self, ccStreamIndex: idx)
            closedCaptionTap = tap
            session.closedCaptionStreamIndexForSession = idx
            session.closedCaptionObserverForSession = { [weak tap] packet, tb in
                tap?.ingest(packet, timeBase: tb)
            }
            EngineLog.emit("[AetherEngine] CC tap armed on source stream=\(idx)", category: .engine)
            return
        }
        let tap = ClosedCaptionTap(engine: self, ccStreamIndex: Int32(Self.a53ClosedCaptionTrackID))
        closedCaptionTap = tap
        session.a53CaptionObserverForSession = { [weak tap] triplets, pts, dts, tb in
            guard pts != Int64.min, tb.num > 0, tb.den > 0 else { return }
            let scale = Double(tb.num) / Double(tb.den)
            tap?.ingestA53(triplets, ptsSeconds: Double(pts) * scale,
                           dtsSeconds: dts != Int64.min ? Double(dts) * scale : nil)
        }
        EngineLog.emit("[AetherEngine] A53 SEI caption tap armed (synthetic id \(Self.a53ClosedCaptionTrackID))",
                       category: .engine)
    }

    /// Receive the tap's latest cue snapshot (off the pump thread). Drops out-of-order snapshots (the
    /// MainActor hops aren't FIFO) so a stale one can't overwrite a fresher one. Mirror into `subtitleCues`
    /// only while the CC track is the active primary subtitle.
    @MainActor
    func updateClosedCaptionCues(_ snapshot: [SubtitleCue], seq: Int, ccStreamIndex: Int32) {
        guard seq > ccLastSnapshotSeq else { return }
        ccLastSnapshotSeq = seq
        ccCueSnapshot = snapshot
        // #98: keep the native rendition store current with the full tap buffer (replaceCues handles
        // roll-up end-time updates), independent of which subtitle is actively selected, so the
        // rendition is ready the moment the user selects 608.
        ccNativeStore?.replaceCues(snapshot)
        guard isSubtitleActive(for: .primary), activeEmbeddedSubtitleStreamIndex == ccStreamIndex else { return }
        subtitleCues = snapshot
    }
}
