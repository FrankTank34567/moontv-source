import Foundation
import CoreGraphics
import AetherLibavcodec
import AetherLibavutil

/// Second, demuxer-free video decoder over a live session's DVR packet ring, producing one
/// keyframe-snapped still per request.
///
/// WHY it exists at all. `FrameExtractor` can only be pointed at a CONTAINER (a URL, or an
/// `IOReader` plus a format hint); `PacketRingBuffer` holds raw elementary-stream packet bytes
/// with no container around them, so the existing extractor cannot be aimed at the ring. The
/// alternative was a second `FrameExtractor` over the live source URL, which on this route means
/// a second connection and, on a tuner (TVHeadend, HDHomeRun, aerial), a second tuner request for
/// a channel the box may only have one tuner for. Everything below the demuxer is reused instead:
/// `FrameDecodeContext`'s HDR/DV/threading/geometry helpers, `HDRToneMapper`,
/// `DolbyVisionStillConverter`, `PixelAspectPolicy`, and `HLSVideoEngine.OwnedCodecParameters`.
///
/// Reads the ring, never the demuxer, never the playing decoder. No flush of the playback
/// pipeline, no Metal teardown, no feed-cursor move.
final class RingStillDecoder: @unchecked Sendable {

    /// Video packets fed for a single still before giving up. A broadcast GOP is roughly 12-60
    /// frames (0.5-2 s at DVB/ATSC rates), so 64 covers a whole GOP with room to spare while
    /// bounding the worst case on a stream whose "keyframe" flag lies.
    private static let maxVideoPacketsPerStill = 64

    /// Ring ENTRIES walked for a single still, video and audio together. The feed loop skips audio
    /// entries without counting them against the video budget, so without this an interleave
    /// heavy in audio (or a long run of non-video after an eviction) could walk the ring further
    /// than any still is worth. ~512 entries is several GOPs of a normal TS interleave.
    ///
    /// This bounds FILE READS as well as index steps, which is the more expensive of the two and
    /// was not written down. `PacketRingBuffer.packet(atSeq:)` maps one file per entry
    /// (`Data(contentsOf:, [.alwaysMapped, .uncached])`) and the type exposes no metadata-only
    /// accessor, so an audio entry is paid for in full before `pkt.isVideo` discards it. A healthy
    /// still reads a handful of entries (the loop exits on the first frame out of the decoder);
    /// a still that feeds a whole GOP without decoding reads on the order of 120-180 at a 30 fps
    /// video / ~43 fps audio TS interleave. Reaching 512 means nothing is decoding at all.
    private static let maxEntriesWalkedPerStill = 512

    /// Deep copy of the session's video codecpar, taken on the main actor at load.
    ///
    /// The copy is the load-bearing part. The live reader thread sits inside `av_read_frame` on
    /// the same `AVFormatContext` for the entire session, and avformat may update `st->codecpar`
    /// from in there; reading the stream's own codecpar from this queue would be a data race on
    /// a live television stream that cannot be paused to check. `OwnedCodecParameters` is the
    /// existing box for exactly this problem (see `HLSVideoEngine`), including the free-on-deinit.
    private let owned: HLSVideoEngine.OwnedCodecParameters

    private let streamSAR: AVRational
    private let isHDR: Bool
    private let isDolbyVisionNoBaseLayer: Bool
    private let timeBase: AVRational
    /// `timeBase` as seconds-per-tick, for converting the ring's seconds back to stream ticks.
    private let timeBaseSeconds: Double

    /// Guards `isShutDown` and `requestSeq` ONLY. It deliberately does not guard `codecContext`
    /// or `converter`: those are confined to `decodeQueue`, which is serial, and `close()`
    /// dispatches the teardown onto that same queue so it can never overlap an in-flight decode.
    /// Guarding them with the lock instead would mean holding it for the length of a whole
    /// I-frame decode, and `close()` runs on the main actor.
    private let lock = NSLock()
    private var isShutDown = false
    /// Monotonic request counter. A still whose seq is no longer the newest bails: the Dart
    /// controller already coalesces scrub requests, this is the engine-side backstop for the
    /// ones that get through during a fast scrub.
    private var requestSeq: Int = 0

    /// decodeQueue-confined. See the note on `lock`.
    private var codecContext: UnsafeMutablePointer<AVCodecContext>?
    /// decodeQueue-confined. Built with the codec context and dies with it.
    private var converter: RingStillFrameConverter?

    /// `.utility`, not `.userInitiated`, for the same reason as `FrameExtractor`'s queue
    /// (issue #27): this decode is disposable and must yield to the real-time software playback
    /// decode under CPU contention. On this route the thing it would otherwise starve is the live
    /// television the viewer is scrubbing.
    private let decodeQueue = DispatchQueue(label: "com.aetherengine.ringstill", qos: .utility)

    /// `codecpar` is copied here and not retained, so the caller may keep using the stream's own.
    /// `containerSAR` is the AVStream's `sample_aspect_ratio` (a container-declared ratio reaches
    /// AVStream alone, never codecpar), resolved against the bitstream one by the shared rule so a
    /// still cannot be shaped by a different ratio than the playing picture.
    init?(codecpar: UnsafePointer<AVCodecParameters>,
          containerSAR: AVRational,
          timeBase: AVRational) {
        guard let owned = HLSVideoEngine.OwnedCodecParameters(copying: codecpar) else { return nil }
        self.owned = owned
        self.streamSAR = SoftwareVideoDecoder.declaredStreamSAR(
            bitstream: codecpar.pointee.sample_aspect_ratio,
            container: containerSAR
        )
        self.isHDR = FrameDecodeContext.isHDRTransfer(codecpar.pointee.color_trc)
        self.isDolbyVisionNoBaseLayer = FrameDecodeContext.isDVNoBaseLayer(codecpar: codecpar)
        self.timeBase = timeBase
        let tbSec = timeBase.den > 0 ? Double(timeBase.num) / Double(timeBase.den) : 0
        self.timeBaseSeconds = tbSec
        // A zero video time_base is a state this tree already treats as one that happens:
        // `SoftwarePlaybackHost` computes `videoTimeBaseSeconds` with this identical ternary and
        // `feedRingPacket` guards `tbSec > 0` at its head before touching a packet.
        //
        // Failing the init is the only honest answer, because nothing downstream notices. `send`
        // is the ONLY reader of `timeBaseSeconds` and bails at its guard before
        // `avcodec_send_packet`, while `decodeStill` never reads it at all. So without this guard
        // the decoder constructs, `supportsRingStills` reports true, the host advertises the
        // affordance, and every still opens a real AVCodecContext (thread pool, release-visible
        // "[RingStill] Opened" line), walks to the 512-entry cap paying a mapped file read per
        // entry, drains, and returns nil. Nothing is ever decoded and only a .verbose line records
        // it. Returning nil here instead makes `SoftwarePlaybackHost` log "ring still decoder
        // unavailable", `supportsRingStills` go false, and the feature report unavailable.
        guard tbSec > 0 else { return nil }
    }

    deinit {
        // The last reference is gone, so no queue block can be in flight: every block this type
        // dispatches captures self strongly precisely so that stays true.
        if codecContext != nil {
            avcodec_free_context(&codecContext)
        }
        converter?.close()
        converter = nil
    }

    // MARK: - API

    /// Takes the next request sequence number, or nil once shut down.
    ///
    /// Split out of [still] rather than written inline, because `NSLock.lock()` is unavailable
    /// from an asynchronous context under Swift's concurrency checking: holding a lock across a
    /// potential suspension point is exactly the deadlock the compiler is refusing to let us
    /// write. Nothing here suspends, so a synchronous helper is both correct and the smallest
    /// possible change. The same applies to [beginShutdown] below.
    private func claimRequest() -> Int? {
        lock.lock()
        defer { lock.unlock() }
        if isShutDown { return nil }
        requestSeq &+= 1
        return requestSeq
    }

    /// Marks the decoder shut down, answering whether this call is the one that did it so the
    /// caller can make teardown idempotent.
    private func beginShutdown() -> Bool {
        lock.lock()
        defer { lock.unlock() }
        if isShutDown { return false }
        isShutDown = true
        return true
    }

    /// One still at `atSourceSeconds` on the ring's own axis (source PTS seconds), snapped back to
    /// the newest keyframe at or before it. nil means "no picture there": outside the retained
    /// window, ring not filled that far yet, superseded by a newer request, or decode failure.
    func still(from ring: PacketRingBuffer, atSourceSeconds: Double, maxWidth: Int) async -> CGImage? {
        guard let mySeq = claimRequest() else { return nil }

        let result = await runOnQueue { [self] () -> RingStillResult in
            RingStillResult(image: decodeStill(ring: ring,
                                               sourceSeconds: atSourceSeconds,
                                               maxWidth: maxWidth,
                                               mySeq: mySeq))
        }
        return result.image
    }

    /// Idempotent. Returns immediately: the flag is cleared synchronously so nothing new starts,
    /// and the actual codec teardown is dispatched onto the serial decode queue, landing behind
    /// any in-flight still. The caller is the main actor and must not wait on codec work.
    func close() {
        guard beginShutdown() else { return }

        decodeQueue.async {
            if self.codecContext != nil {
                avcodec_free_context(&self.codecContext)
            }
            self.converter?.close()
            self.converter = nil
        }
    }

    // MARK: - Decode (decodeQueue only)

    private func decodeStill(ring: PacketRingBuffer,
                             sourceSeconds: Double,
                             maxWidth: Int,
                             mySeq: Int) -> CGImage? {
        // The queue block is long-lived and the CG/ObjC transients the converter creates would
        // otherwise pile up until after teardown, the same reason `SoftwareVideoDecoder.emit`
        // wraps its own body.
        return autoreleasepool { () -> CGImage? in
            guard isCurrent(mySeq) else { return nil }

            // A still drops BOTH of `seekLiveDVR`'s fallback rungs, not just its last one.
            //
            // `seqBounds.first` goes for the reason that rung exists there at all: it keeps the
            // feeder moving and may land on a mid-GOP leading entry from before the ring's first
            // eviction, which for a still is a garbage picture.
            //
            // `firstKeyframeSeq()` goes because for a still it is not a rough answer, it is a
            // wrong one. `keyframeSeqLocked` leaves `best` nil when no retained keyframe sits at
            // or before the target, which is exactly the "you asked for a position the ring has
            // already evicted" case; falling through to `firstKeyframeSeq()` then decodes the
            // OLDEST retained keyframe and paints it under the caller's marker. On the shipped
            // 1800 s window, 40 minutes into a session, a request for session second 5 painted the
            // ~600 s picture with a 5 s label. Nothing upstream clamps
            // (`AetherEngine.softwareScrubThumbnail` passes `seconds` straight through and
            // `ringScrubStill` only adds `sessionStartPts`, the same conversion `seekLiveDVR`
            // does), so this is the only place the request can be refused. Returning nothing is
            // the luxury a still has and the feeder does not, and the host is already told to hold
            // the last good frame on a nil rather than blank.
            //
            // Removing the fallback outright also removed its ONE legitimate case, the far left of
            // the bar before the ring's first eviction. `keyframeSeq(in:atOrBefore:)` below restores
            // exactly that case and nothing else; the paragraph on it explains what separates the
            // two and why the branch cannot come back as the bug above.
            guard let kfSeq = Self.keyframeSeq(in: ring, atOrBefore: sourceSeconds) else {
                return nil
            }

            guard let ctx = ensureOpen(), let converter = converter else { return nil }

            let started = DispatchTime.now()

            // Every decode starts from a clean decoder: without this, consecutive stills inherit
            // each other's reference frames and a scrub paints ghosts of the previous position.
            // Same first move as `FrameDecodeContext.decodeFrame`.
            avcodec_flush_buffers(ctx)
            // AVDISCARD_DEFAULT, not AVDISCARD_NONKEY: on a stream whose keyframe flags are
            // unreliable, NONKEY discards everything and the decode returns nothing at all.
            ctx.pointee.skip_frame = AVDISCARD_DEFAULT

            var frame: UnsafeMutablePointer<AVFrame>? = av_frame_alloc()
            guard frame != nil else { return nil }
            defer { av_frame_free(&frame) }

            var seq = kfSeq
            var entriesWalked = 0
            var videoPacketsFed = 0
            var sawVideoPacket = false
            var snappedPts = Double.nan
            var haveFrame = false

            while entriesWalked < Self.maxEntriesWalkedPerStill,
                  videoPacketsFed < Self.maxVideoPacketsPerStill {
                // Polled per entry, like `FrameExtractor` polls its cancel token between packets.
                // The queue is serial so a superseded decode only delays the newer one, but that
                // delay is exactly what a fast scrub feels as lag.
                guard isCurrent(mySeq) else { return nil }

                guard let pkt = ring.packet(atSeq: seq) else { break }   // evicted, or past the edge
                seq += 1
                entriesWalked += 1
                guard pkt.isVideo else { continue }
                // A second keyframe means the GOP holding the target has been walked end to end
                // and the decoder still produced nothing; feeding the next GOP would decode a
                // LATER picture than the one asked for, which is worse than no picture.
                //
                // The guard keys off video entries SEEN, not packets the decoder ACCEPTED. It used
                // `videoPacketsFed`, which is incremented only after a successful `send` below, so
                // a target GOP none of whose video entries sent never armed the break at all: the
                // walk crossed the next keyframe, fed that GOP, and returned a picture up to one
                // GOP later than asked for under a correct-looking marker. That needs a whole GOP
                // of unsendable video (a corrupt run, or one truncated by a ring-edge or eviction
                // boundary), which is narrow, but the comment above was asserting the stronger
                // property the code did not have.
                //
                // The flag is set AFTER this check on purpose. Setting it before would make the
                // starting keyframe -- always the first entry walked, since `kfSeq` IS a keyframe
                // seq -- break the loop on iteration one and every still would return nil.
                if pkt.isKeyframe, sawVideoPacket { break }
                sawVideoPacket = true
                if snappedPts.isNaN { snappedPts = pkt.pts }

                guard send(pkt, into: ctx) else { continue }
                videoPacketsFed += 1

                // One receive per send is enough: unlike `FrameDecodeContext`, which drains to
                // reach an exact PTS, the first frame out of this decoder is the one asked for.
                // EAGAIN (needs more input), EOF and a hard error all mean the same thing here:
                // feed the next packet.
                if avcodec_receive_frame(ctx, frame) >= 0 {
                    haveFrame = true
                    break
                }
            }

            if !haveFrame {
                // `thread_count` is up to 2 (`FrameDecodeContext.stillExtractionThreadCount` is
                // `max(1, min(2, activeProcessorCount))`, so on one active core it is 1) with
                // FF_THREAD_FRAME, and the codec carries its own reorder delay (`has_b_frames`)
                // besides. Either is enough that a lone I-frame packet can legitimately yield
                // nothing until the decoder is drained, so this branch does not rest on the thread
                // count alone -- the earlier version of this comment claimed a value the code does
                // not guarantee. `FrameDecodeContext` has its `draining` branch for the same
                // reason; skipping it is how a still path returns nil on a stream that decodes
                // perfectly well.
                avcodec_send_packet(ctx, nil)
                if avcodec_receive_frame(ctx, frame) >= 0 {
                    haveFrame = true
                }
            }

            var image: CGImage?
            if haveFrame, let f = frame {
                image = converter.makeImage(f, targetWidth: maxWidth)
            }

            let ms = Double(DispatchTime.now().uptimeNanoseconds - started.uptimeNanoseconds) / 1_000_000
            EngineLog.emit(
                "[RingStill] t=\(String(format: "%.2f", sourceSeconds))s "
                + "snapped=\(snappedPts.isNaN ? "none" : String(format: "%.2f", snappedPts))s "
                + "kfSeq=\(kfSeq) pkts=\(videoPacketsFed) "
                + "took=\(String(format: "%.0f", ms))ms image=\(image == nil ? "nil" : "ok")",
                category: .swPlayback, level: .verbose
            )
            return image
        }
    }

    /// Rebuild one ring entry as an AVPacket and hand it to the decoder. Mirrors
    /// `SoftwarePlaybackHost.feedRingPacket`, including `trackedPacketAlloc`/`trackedPacketFree`
    /// so the still path shows up in `PacketBalanceTracker` like every other packet the engine
    /// allocates. `stream_index` is left at its allocation default: `avcodec_send_packet` ignores
    /// it, and there is no demuxer here whose numbering it could refer to.
    private func send(_ pkt: PacketRingBuffer.Packet,
                      into ctx: UnsafeMutablePointer<AVCodecContext>) -> Bool {
        guard timeBaseSeconds > 0, !pkt.bytes.isEmpty else { return false }
        guard let p = trackedPacketAlloc() else { return false }
        var avPkt: UnsafeMutablePointer<AVPacket>? = p
        defer { trackedPacketFree(&avPkt) }

        guard av_new_packet(p, Int32(pkt.bytes.count)) >= 0 else { return false }
        pkt.bytes.withUnsafeBytes { raw in
            if let base = raw.baseAddress, let dst = p.pointee.data {
                memcpy(dst, base, pkt.bytes.count)
            }
        }
        p.pointee.pts = Int64((pkt.pts / timeBaseSeconds).rounded())
        p.pointee.dts = p.pointee.pts
        p.pointee.flags = pkt.isKeyframe ? AV_PKT_FLAG_KEY : 0
        return avcodec_send_packet(ctx, p) >= 0
    }

    /// Lazy open, mirroring `FrameExtractor`'s `ensureOpen`: most live sessions are never
    /// scrubbed and must not pay for a second `avcodec_open2` (or its thread pool) just for
    /// existing. decodeQueue only.
    private func ensureOpen() -> UnsafeMutablePointer<AVCodecContext>? {
        if let ctx = codecContext { return ctx }

        guard let codec = avcodec_find_decoder(owned.ptr.pointee.codec_id) else {
            EngineLog.emit("[RingStill] no decoder for codec_id=\(owned.ptr.pointee.codec_id.rawValue)",
                           category: .swPlayback)
            return nil
        }
        guard let ctx = avcodec_alloc_context3(codec) else { return nil }
        var ctxOpt: UnsafeMutablePointer<AVCodecContext>? = ctx

        guard avcodec_parameters_to_context(ctx, owned.ptr) >= 0 else {
            avcodec_free_context(&ctxOpt)
            return nil
        }

        // Pure software on purpose. The playing session may already own a VTDecompressionSession
        // on the HEVC route, and a second one competing for the single hardware decoder is the
        // exact contention this whole design exists to avoid.
        ctx.pointee.get_format = { _, fmts in
            guard let fmts = fmts else { return AV_PIX_FMT_NONE }
            var i = 0
            while fmts[i] != AV_PIX_FMT_NONE {
                if fmts[i] != AV_PIX_FMT_VIDEOTOOLBOX { return fmts[i] }
                i += 1
            }
            return AV_PIX_FMT_YUV420P
        }
        ctx.pointee.thread_count = Int32(FrameDecodeContext.stillExtractionThreadCount(
            activeProcessorCount: ProcessInfo.processInfo.activeProcessorCount))
        ctx.pointee.thread_type = FF_THREAD_FRAME | FF_THREAD_SLICE

        // A still needs no deblock and no full-rate accuracy: skip the loop filter and take the
        // fast path to cut per-frame CPU on a big MPEG-2 / HEVC I-frame.
        // AV_CODEC_FLAG2_FAST is a C #define (1 << 0) that does not bridge to Swift.
        let AV_CODEC_FLAG2_FAST_VALUE: Int32 = 1 << 0
        ctx.pointee.skip_loop_filter = AVDISCARD_ALL
        ctx.pointee.flags2 |= AV_CODEC_FLAG2_FAST_VALUE

        var opts: OpaquePointer?
        // SW decode is forced by the get_format callback above (it rejects VIDEOTOOLBOX). The
        // "hwaccel" entry is a no-op at avcodec_open2, kept for parity with the other decoders.
        av_dict_set(&opts, "hwaccel", "none", 0)
        guard avcodec_open2(ctx, codec, &opts) >= 0 else {
            av_dict_free(&opts)
            avcodec_free_context(&ctxOpt)
            return nil
        }
        av_dict_free(&opts)

        codecContext = ctx
        converter = RingStillFrameConverter(streamSAR: streamSAR,
                                            isHDR: isHDR,
                                            isDolbyVisionNoBaseLayer: isDolbyVisionNoBaseLayer,
                                            timeBase: timeBase)

        // Release-visible, like `[SWDecoder] Opened:` and `[FrameDecode] Opened`: a still path
        // that silently never opened is otherwise indistinguishable from one that decodes nothing.
        EngineLog.emit(
            "[RingStill] Opened \(owned.ptr.pointee.width)x\(owned.ptr.pointee.height) "
            + "codec=\(String(cString: codec.pointee.name)) threads=\(ctx.pointee.thread_count) "
            + "hdr=\(isHDR ? "y" : "n") dv=\(isDolbyVisionNoBaseLayer ? "y" : "n")",
            category: .swPlayback
        )
        return ctx
    }

    // MARK: - Helpers

    /// The keyframe seq to start feeding from, or nil when the request should be refused.
    ///
    /// The comment block above `decodeStill`'s guard explains why `firstKeyframeSeq()` cannot be a
    /// blanket fallback: on the shipped 1800 s window (the tvOS host's `liveDvrWindowSeconds`) it
    /// paints the oldest retained picture under whatever label the caller asked for. Dropping it
    /// outright also dropped its one legitimate case, which this restores.
    ///
    /// That case is the far left of the bar before the ring's FIRST eviction. `sessionStartPts` is
    /// the first packet's PTS whatever stream it came from - `SoftwarePlaybackHost`'s `noteEdge` is
    /// called for audio and video alike, while only video packets are tagged `isKeyframe` - and the
    /// ring's leading entries stay un-keyframe-aligned until `evictLocked` trims them to one (the
    /// property `PacketRingBufferTests.testTargetBeforeWindowClampsToKeyframeOldest` asserts). So for
    /// the first 1800 s of every session, session second 0 can sit up to one GOP before the first
    /// retained keyframe, `seq(forKeyframeAtOrBefore:)` answers nil, and the left end of the bar has
    /// no picture at all - which is where a viewer who has just tuned and pressed Back aims first.
    ///
    /// `target >= oldest` is what separates the two cases and needs no tolerance to tune. After the
    /// first eviction `entries.first` IS the first retained keyframe, so any target this branch could
    /// fire for is below the ring entirely and is refused; the branch is self-limiting to the
    /// pre-eviction window by construction.
    ///
    /// The picture it returns is up to one GOP LATER than asked for, against the up-to-one-GOP
    /// EARLIER that ordinary keyframe snapping already gives. Measured on this household's lineup,
    /// GOPs are 45 frames / 1.5 s on the 1080i aerial channels and 60 frames / 1.0 s on 720p60, so
    /// the error is the same magnitude as the snapping the caller already accepts, in the other
    /// direction, and only at the one position where the alternative is nothing.
    ///
    /// `static` and internal rather than private so a test can exercise it without an
    /// `AVCodecParameters` to build a whole decoder from.
    static func keyframeSeq(in ring: PacketRingBuffer, atOrBefore target: Double) -> Int? {
        if let seq = ring.seq(forKeyframeAtOrBefore: target) { return seq }
        guard let oldest = ring.oldestPts, target >= oldest else { return nil }
        return ring.firstKeyframeSeq()
    }

    /// False once a newer request has arrived or `close()` has run.
    private func isCurrent(_ mySeq: Int) -> Bool {
        lock.lock()
        defer { lock.unlock() }
        return !isShutDown && requestSeq == mySeq
    }

    /// Run blocking FFmpeg work on the serial queue, awaiting it without blocking the caller's
    /// executor (the caller is the main actor).
    private func runOnQueue<T: Sendable>(_ work: @escaping @Sendable () -> T) async -> T {
        await withCheckedContinuation { (continuation: CheckedContinuation<T, Never>) in
            decodeQueue.async {
                continuation.resume(returning: work())
            }
        }
    }
}

/// Wrapper so `CGImage?` crosses the `runOnQueue` Sendable boundary under Swift 6. CGImage is
/// immutable and already passed across domains here. `FrameExtractor`'s `FrameResult` is private
/// to its own file, so it cannot be reused.
private struct RingStillResult: @unchecked Sendable {
    let image: CGImage?
}
