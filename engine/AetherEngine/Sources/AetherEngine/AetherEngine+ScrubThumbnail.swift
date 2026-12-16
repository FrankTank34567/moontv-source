import Foundation
import CoreGraphics

extension AetherEngine {

    /// Cache-backed scrub still for the active native session (live or VOD). Decodes from
    /// already-produced SegmentCache bytes, so it never opens a second connection and works
    /// on single-connection sources (debrid/torrent HTTP links, #106) where the
    /// FrameExtractor's second demuxer is refused. Returns nil when there is no native
    /// session, the segment is not resident (not yet produced far ahead of the playhead, or
    /// evicted past the retention budget), or decode fails; a nil is the correct
    /// "not available yet" and hosts show time-only. `seconds` is session-timeline
    /// (seekableLiveRange axis) for live, playlist/output seconds for VOD.
    public func scrubThumbnail(atSeconds seconds: Double, maxWidth: Int = 320) async -> CGImage? {
        if isLive {
            // The two live arms are mutually exclusive: `nativeVideoSession` is assigned in exactly
            // one place, the loopback branch at AetherEngine+Loading.swift:993, so its presence IS
            // the test for which route is up. Without this branch the `.software` route fell into
            // `liveScrubThumbnail`, whose own `guard let session = nativeVideoSession` returned nil,
            // so every aerial channel had a held scan with no picture at all. Aerial is MPEG-2,
            // which VideoToolbox does not decode, so `CodecRoutePolicy` dispatches it to `.software`
            // every time: this was not an edge case, it was the whole broadcast lineup. the owner,
            // repeatedly: "there is still no visual way of knowing the pitcure is timeshifting
            // around. id like that, across all types of playback."
            if nativeVideoSession != nil {
                return await liveScrubThumbnail(atSessionSeconds: seconds, maxWidth: maxWidth)
            }
            return await softwareScrubThumbnail(atSessionSeconds: seconds, maxWidth: maxWidth)
        }
        // No `.software` VOD fallback on purpose: the DVR packet ring is built only for live
        // sessions (`SoftwarePlaybackHost` gates it on `isLive` plus a DVR window), so a software
        // VOD session has nothing to decode a still out of and nil is the honest answer.
        return await vodScrubThumbnail(atSeconds: seconds, maxWidth: maxWidth)
    }

    /// Extractor LRU depth. 2 was the segment under the marker plus the one just left, the smallest
    /// cache that survives a scrub parked on a boundary, and it cannot hold a prewarmed neighbour:
    /// appending one evicted the segment the marker is on, so the next request paid a fresh open for
    /// the segment it had just closed. 5 holds the segment under the marker, the prewarmed neighbour
    /// ahead of the scan, and the three most recently left, so a reversal inside the same stretch is
    /// a hit rather than a reopen.
    ///
    /// The cost is bytes, not handles: each entry owns a `DataIOReader` over the whole init+segment
    /// `Data`, held for the reader's lifetime, and `FrameExtractor`'s 10 s idle close frees the
    /// FFmpeg context but not the reader. That is roughly one segment's bytes per entry resident.
    /// Since 2026-09-24 (F20) the segment part is a file mapping rather than a heap copy, so those
    /// bytes are clean pages the kernel can reclaim, and `shedMemory()` drops the whole LRU.
    /// The real byte figure for this household's recordings was NOT measured when this was written.
    /// Drop to 4 if a device memory report says so; do not go above 6.
    nonisolated static let scrubExtractorCacheLimit = 5

    /// VOD arm of `scrubThumbnail`. `!isLive` guards direct callers: `nativeVideoSession` is
    /// non-nil for live too, and `scrubThumbnailSource` no longer self-gates on isLiveSession,
    /// so a VOD decode must not run against a live session (whose seam-shift axis differs).
    ///
    /// SUPERSEDED REASONING, kept because it is what the code did and why. It used to hand the
    /// extractor exactly one segment (init + the seg containing `seconds`) and seek to 0: thumbnail
    /// mode returns the first frame after the seek, so 0 landed on that segment's first keyframe
    /// whether its fMP4 tfdt was absolute or zero-based (post-restart), which made the decode
    /// axis-independent and correct by construction. It was also one picture per ~6 s segment: the
    /// axis-independence was bought by throwing the requested position away entirely, and a viewer
    /// scanning a film saw the same frame for six seconds of bar travel.
    ///
    /// It now asks for the position inside the segment, anchored on the container's OWN origin
    /// (`FrameExtractor.mediaStartSeconds`), which is correct under either tfdt convention by
    /// construction rather than by discarding the input.
    public func vodScrubThumbnail(atSeconds seconds: Double, maxWidth: Int = 320) async -> CGImage? {
        guard !isLive, let session = nativeVideoSession else { return nil }
        let gen = loadGeneration
        let source = await Task.detached(priority: .userInitiated) { [session] in
            session.scrubThumbnailSource(atSeconds: seconds)
        }.value
        // Guard against zap/stop clearing the LRU: a stale extractor's segment indices
        // collide with the next source's.
        guard let source, loadGeneration == gen else { return nil }
        // Read before `scrubExtractor` touches the LRU, because that call is what moves this
        // request's segment to the tail.
        let previousSegmentIndex = scrubThumbnailExtractors.last?.segmentIndex
        let extractor = scrubExtractor(forSegmentIndex: source.segmentIndex, parts: source.parts)
        // Started before the first suspension below, so on a MainActor-inheriting Task its own work
        // does not begin until the visible request suspends. The prewarm's file read never races the
        // decode the viewer is waiting on.
        prewarmNeighbourScrubExtractor(session: session,
                                       segmentIndex: source.segmentIndex,
                                       segmentStartSeconds: source.segmentStartSeconds,
                                       segmentDurationSeconds: source.segmentDurationSeconds,
                                       previousSegmentIndex: previousSegmentIndex,
                                       generation: gen)

        // The segment's own timeline, not zero and not a bare within-segment offset. `at: 0`
        // returned the segment's first keyframe and nothing else, which is why loopback VOD had one
        // picture per ~6 s segment. A bare `seconds - segmentStartSeconds` would do the SAME thing
        // on this tree's output, because the produced tfdt is absolute by design (MP4SegmentMuxer
        // sets +frag_discont with avoid_negative_ts=disabled; HLSVideoEngine sets desiredVideoTfdt
        // from the segment's playlist startSeconds), so the offset lands before the segment's first
        // sample and thumbnail mode answers with that first keyframe again. Adding the container's
        // own origin back on is correct under either convention: when the segment really is
        // zero-based, `mediaStartSeconds` is 0 and this reduces to the offset.
        //
        // Worst case, `AVFormatContext.start_time` comes back NOPTS on a `+empty_moov` fragment:
        // `base` is 0, the seek lands before the segment, and the result is today's first-keyframe
        // picture. It degrades to the old behaviour and can never paint a wrong picture.
        let base = await extractor.mediaStartSeconds()
        let target = base + (seconds - source.segmentStartSeconds)
        let image = await extractor.thumbnail(at: target, maxWidth: maxWidth)
        // Whether start_time is populated for a single init+fragment MP4 built with
        // +empty_moov+delay_moov was NOT measured when this shipped, and it decides whether the
        // change above is real or a silent no-op. This line settles it on the next captured run:
        // base=0.00 with a non-zero segStart means the origin did not survive, and a
        // "[FrameExtractor] still past duration" line next to it means the extractor's own
        // past-EOF clamp rejected the target because the container reports a ~6 s duration on a
        // 300 s origin.
        EngineLog.emit(
            "[ScrubStill] vod t=\(String(format: "%.2f", seconds))s "
            + "seg=\(source.segmentIndex) segStart=\(String(format: "%.2f", source.segmentStartSeconds))s "
            + "base=\(String(format: "%.2f", base))s target=\(String(format: "%.2f", target))s "
            + "image=\(image == nil ? "nil" : "ok")",
            category: .swPlayback, level: .verbose)
        return image
    }

    /// The LRU lookup, shared by the visible request and the prewarm so a prewarmed segment is a
    /// hit rather than a second open of the same bytes.
    private func scrubExtractor(forSegmentIndex index: Int, parts: [Data]) -> FrameExtractor {
        if let i = scrubThumbnailExtractors.firstIndex(where: { $0.segmentIndex == index }) {
            let hit = scrubThumbnailExtractors.remove(at: i)
            scrubThumbnailExtractors.append(hit)
            return hit.extractor
        }
        let extractor = FrameExtractor(reader: DataIOReader(parts: parts), formatHint: "mp4")
        scrubThumbnailExtractors.append((index, extractor))
        trimScrubThumbnailExtractors()
        return extractor
    }

    private func trimScrubThumbnailExtractors() {
        while scrubThumbnailExtractors.count > Self.scrubExtractorCacheLimit {
            let evicted = scrubThumbnailExtractors.removeFirst()
            Task { await evicted.extractor.shutdown() }
        }
    }

    /// Open the neighbouring segment's extractor before the scan reaches it.
    ///
    /// `FrameExtractor.prewarm()` has existed since the extractor was written and, until this call,
    /// had no caller at all: `grep -rn "\.prewarm()" engine/AetherEngine/Sources
    /// engine/AetherEngine/Tests engine/AetherEngine/Examples tvos/Runner ios macos` returned
    /// nothing but the line below and the line you are reading. The cold cost it hides is
    /// avformat_open_input + find_stream_info + avcodec_open2 over the segment bytes, which was
    /// being paid on the visible request instead of before it.
    ///
    /// Direction comes from the LRU's tail, not a new stored property: `AetherEngine` is a class and
    /// an extension cannot add stored state, and the tail is the segment the previous request landed
    /// on. For that to stay true the prewarm inserts BELOW the tail rather than appending. A segment
    /// nobody has asked for is not the most recently used one, and appending it would make the next
    /// request read the prewarm's own guess back as the previous position: on a scan parked inside
    /// one segment, request N prewarms N+1 and leaves it at the tail, so request N+1 on the same
    /// segment reads N+1 > itself, calls that backwards, and prewarms N-1 instead. The first request
    /// of a session has no tail at all; forward is the right default for a scan that has not moved yet.
    private func prewarmNeighbourScrubExtractor(session: HLSVideoEngine,
                                                segmentIndex: Int,
                                                segmentStartSeconds: Double,
                                                segmentDurationSeconds: Double,
                                                previousSegmentIndex: Int?,
                                                generation: UInt64) {
        let movingBack = previousSegmentIndex.map { segmentIndex < $0 } ?? false
        // `thumbnailSegmentIndex`'s window is [start, start+duration), so start+duration is the NEXT
        // segment's first instant, not this one's last. Going back, one millisecond under this
        // segment's start is inside the previous segment; `startSeconds` itself would return this one.
        let neighbourSeconds = movingBack
            ? segmentStartSeconds - 0.001
            : segmentStartSeconds + segmentDurationSeconds
        guard neighbourSeconds >= 0 else { return }

        Task { [weak self] in
            let neighbour = await Task.detached(priority: .utility) { [session] in
                session.scrubThumbnailSource(atSeconds: neighbourSeconds)
            }.value
            guard let self, let neighbour, self.loadGeneration == generation else { return }
            guard !self.scrubThumbnailExtractors.contains(where: { $0.segmentIndex == neighbour.segmentIndex })
            else { return }
            let extractor = FrameExtractor(reader: DataIOReader(parts: neighbour.parts), formatHint: "mp4")
            // Second-most-recent, so the tail keeps naming the last REQUESTED segment (see above).
            let slot = max(0, self.scrubThumbnailExtractors.count - 1)
            self.scrubThumbnailExtractors.insert((neighbour.segmentIndex, extractor), at: slot)
            self.trimScrubThumbnailExtractors()
            await extractor.prewarm()
        }
    }

    /// True when a still can be served right now by a route that costs no second connection: a
    /// native session's SegmentCache (live loopback and VOD), or the `.software` live route's DVR
    /// packet ring.
    ///
    /// It was `nativeVideoSession != nil` alone, which is false on every aerial channel - see the
    /// routing comment on `scrubThumbnail`. The name is kept because it is the published surface the
    /// tvOS host reads and republishes, and "cache-backed" still describes what it means: backed by
    /// bytes the session is already holding.
    ///
    /// Hosts on a single-connection source should gate the scrub-preview affordance on this: true
    /// means use `scrubThumbnail`; false means hide the preview rather than show blank frames from a
    /// refused second-connection FrameExtractor (#106). It reports capability, not per-position
    /// availability: transient nils from `scrubThumbnail` while a segment is still being produced,
    /// or for a position the ring has already evicted, are the ordinary answer.
    public var supportsCacheBackedStills: Bool {
        nativeVideoSession != nil || supportsRingBackedStills
    }
}
