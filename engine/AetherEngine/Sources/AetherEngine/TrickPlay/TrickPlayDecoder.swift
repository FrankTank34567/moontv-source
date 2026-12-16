import Foundation
import CoreMedia
import CoreVideo
import AetherLibavcodec
import AetherLibavutil
import AetherLibswscale

/// Which field of an interlaced frame a scan shows.
enum TrickPlayFieldChoice: Sendable, Equatable {
    /// Always the first field in memory (row 0).
    case alwaysTop
    /// The field the frame says came first. Costs nothing and is what a
    /// deinterlacer would pick, but see the caveat on `extractField` -- nothing
    /// in this tree has ever compared the two on real 1080i.
    case firstFieldOfFrame
}

/// A picture a scan produced, plus where on the SESSION axis it belongs.
///
/// NOT `Sendable`, because `CVPixelBuffer` is not: the SDK does not vouch for it
/// and this tree does not either (`ReverseFramePool.SlabAllocation` carries one
/// and is not `Sendable` for the same reason). It does not need to be. A GOP
/// decode is `decodeQueue.sync`, so the frames come back to the caller's own
/// thread with no concurrency domain crossed, and the surface enqueues them from
/// there. An `@unchecked Sendable` here would be a claim nothing has checked.
struct TrickPlayFrame {
    let pixelBuffer: CVPixelBuffer
    /// Presentation time on the session seconds axis, carried as `CMTime` because
    /// that is what the surface has to enqueue it with.
    let time: CMTime
}

/// What one GOP decode produced. Not `Sendable`; see `TrickPlayFrame`.
struct TrickPlayGOPResult {
    /// Frames that survived the `keeping:` predicate, in the requested order.
    let frames: [TrickPlayFrame]
    /// Slab-frame allocations the pool refused. The governor's second axis; see
    /// `ReverseFramePool.demotion(afterRefusals:)`.
    let refusals: Int
    /// True when the slab was cut short by the pool rather than by the packets
    /// running out. A caller that treats a short slab as end-of-GOP would scan
    /// past content it never showed.
    let truncatedByCeiling: Bool
    /// Wall clock this decode actually spent, for `TrickPlayGovernor.noteGOP`.
    let elapsedSeconds: Double
    /// Byte size of the first buffer allocated, once, so the main actor can
    /// close `ReverseFramePool`'s measured-size bookkeeping without touching a
    /// buffer from off-main.
    let measuredBytesPerFrame: Int?
}

/// Third video decoder in this engine, for forward and reverse trick play over a
/// `GOPSource`.
///
/// **Modelled on `RingStillDecoder`, deliberately not on `VideoDecodingPipeline`.**
/// The plan (E3.2) called for extending that protocol with `decodeGOP` and a
/// mutable `frameTier`. It has exactly two conformers, `SoftwareVideoDecoder`
/// and `HardwareVideoDecoder`, and both of them are the decoders serving real
/// playback (`SoftwarePlaybackHost` holds one as `videoDecoder`). Putting scan
/// API on the object that decodes live television contradicts the standing rule
/// that no route which works today may change behaviour, and it buys nothing:
/// `RingStillDecoder` already does the same job over the same ring, conforms to
/// nothing, and needed no protocol change to do it.
///
/// So this is a second, demuxer-free `AVCodecContext`, fed from packets the
/// caller supplies, forced to software, on its own serial `.utility` queue.
/// Everything structural here -- the copied `OwnedCodecParameters` and why the
/// copy is load-bearing, the `get_format` rejection of VIDEOTOOLBOX, the
/// `trackedPacketAlloc` packet rebuild, the queue QoS -- is
/// `FrameExtractor/RingStillDecoder.swift`'s, and its comments there are the
/// argument for each.
final class TrickPlayDecoder: @unchecked Sendable {

    // MARK: - Configuration

    /// Deep copy of the session's video codecpar, taken on the main actor at
    /// construction. See `RingStillDecoder`'s note at its own `owned`: the live
    /// reader sits inside `av_read_frame` on the same `AVFormatContext` for the
    /// whole session and avformat may update `st->codecpar` from in there, so
    /// reading the stream's own codecpar from this queue is a data race on a
    /// live television stream that cannot be paused to check.
    ///
    /// This is also why `TrickPlayController` must hand this type
    /// `AVCodecParameters` and a time base and NEVER a raw `AVStream` pointer.
    /// `SoftwarePlaybackHost.makeOverlayDecoder` does take the stream pointer for
    /// subtitles; on a live source a reconnect can replace the `AVFormatContext`
    /// under it, so that is the precedent NOT to follow here.
    private let owned: HLSVideoEngine.OwnedCodecParameters

    private let streamSAR: AVRational
    private let timeBase: AVRational
    /// `timeBase` as seconds-per-tick, for converting the ring's seconds back to
    /// stream ticks when rebuilding packets.
    private let timeBaseSeconds: Double
    private let fieldChoice: TrickPlayFieldChoice

    /// `.utility` for `RingStillDecoder`'s reason (issue #27): this decode is
    /// disposable and must yield to the real-time playback decode under CPU
    /// contention. On this route the thing it would otherwise starve is the live
    /// television the viewer is scanning through.
    private let decodeQueue = DispatchQueue(label: "com.aetherengine.trickplay.decode", qos: .utility)

    // MARK: - State

    /// Guards `isShutDown`, `tier`, `slabPool`, `slabCeiling` and `outputSize`
    /// ONLY. It deliberately does not guard `codecContext` or `swsContext`:
    /// those are confined to `decodeQueue`, which is serial, and `close()`
    /// dispatches their teardown onto that same queue so it can never overlap an
    /// in-flight decode. Guarding them with the lock instead would mean holding
    /// it across a whole GOP decode, and `close()` runs on the main actor.
    ///
    /// Nothing in this file takes this lock inside an `async` function. That is
    /// the shape that produced this project's `RingStillDecoder` compile
    /// failure (`NSLock.lock()` in an async context, three hard errors), and the
    /// whole type is deliberately queue-based rather than actor-based so the
    /// question cannot arise.
    private let lock = NSLock()
    private var isShutDown = false
    private var tier: TrickPlayFrameTier = .iAndP
    private var slabPool: CVPixelBufferPool?
    private var slabCeiling: Int = 0
    private var outputWidth: Int = 0
    private var outputHeight: Int = 0

    /// decodeQueue-confined. See the note on `lock`.
    private var codecContext: UnsafeMutablePointer<AVCodecContext>?
    private var swsContext: UnsafeMutablePointer<SwsContext>?
    private var swsSrcWidth: Int32 = 0
    private var swsSrcHeight: Int32 = 0
    private var swsSrcFormat: AVPixelFormat = AV_PIX_FMT_NONE

    // MARK: - Init

    init?(codecpar: UnsafePointer<AVCodecParameters>,
          containerSAR: AVRational,
          timeBase: AVRational,
          fieldChoice: TrickPlayFieldChoice = .alwaysTop) {
        guard let owned = HLSVideoEngine.OwnedCodecParameters(copying: codecpar) else { return nil }
        self.owned = owned
        self.streamSAR = SoftwareVideoDecoder.declaredStreamSAR(
            bitstream: codecpar.pointee.sample_aspect_ratio,
            container: containerSAR
        )
        self.timeBase = timeBase
        let tbSec = timeBase.den > 0 ? Double(timeBase.num) / Double(timeBase.den) : 0
        self.timeBaseSeconds = tbSec
        self.fieldChoice = fieldChoice
        // Same refusal as `RingStillDecoder.init`, for the same reason: with a
        // zero time base every packet rebuild computes a nonsense pts and nothing
        // downstream notices, so the scan would open a real AVCodecContext, walk
        // its packets, and present nothing. Refusing here makes the controller
        // report the scan unavailable instead of offering a control that does
        // nothing, which is the outcome this project's audience cannot recover
        // from.
        guard tbSec > 0 else { return nil }
    }

    deinit {
        // The last reference is gone, so no queue block can be in flight: every
        // block this type dispatches captures self strongly precisely so that
        // stays true.
        if codecContext != nil { avcodec_free_context(&codecContext) }
        if swsContext != nil { sws_freeContext(swsContext) }
    }

    // MARK: - Configuration from the controller (main actor)

    /// The frame tier the governor has settled on. Read once at the top of each
    /// GOP, so a change mid-GOP takes effect on the next one rather than
    /// producing a slab decoded two different ways.
    var frameTier: TrickPlayFrameTier {
        get { lock.lock(); defer { lock.unlock() }; return tier }
        set { lock.lock(); tier = newValue; lock.unlock() }
    }

    /// Point this decoder at the slab pool and output geometry to use.
    ///
    /// Geometry is fixed by the caller rather than discovered from the frames
    /// because the pool has to exist before the first allocation, and because a
    /// pool whose geometry followed the decoded frame would be torn down and
    /// rebuilt every time the stream changed resolution mid-scan. `sws_scale`
    /// resamples to this size regardless of what comes out of the decoder, which
    /// is also how the governor's half-resolution rung is applied: the caller
    /// passes a smaller size and a pool to match.
    func configureOutput(pool: CVPixelBufferPool?, width: Int, height: Int, ceilingSlabFrames: Int) {
        lock.lock()
        slabPool = pool
        outputWidth = max(0, width)
        outputHeight = max(0, height)
        slabCeiling = max(0, ceilingSlabFrames)
        lock.unlock()
    }

    /// Synchronous teardown of everything decodeQueue owns.
    ///
    /// `sync`, not `async`, because the only callers are `end(commit:)` and the
    /// lifecycle release, and the lifecycle release is synchronous by contract
    /// (`TrickPlayLifecycleResource.releaseForLifecycle`). A release that merely
    /// scheduled this would leave a live `AVCodecContext` and a live pool across
    /// app suspension, which is the state E2.1 exists to prevent.
    func close() {
        lock.lock()
        guard !isShutDown else { lock.unlock(); return }
        isShutDown = true
        slabPool = nil
        lock.unlock()

        decodeQueue.sync {
            if self.codecContext != nil { avcodec_free_context(&self.codecContext) }
            if self.swsContext != nil { sws_freeContext(self.swsContext) }
            self.swsContext = nil
            self.swsSrcWidth = 0
            self.swsSrcHeight = 0
            self.swsSrcFormat = AV_PIX_FMT_NONE
        }
    }

    // MARK: - Decode

    /// Decode one GOP and return the frames a scan wants from it.
    ///
    /// `packets` must start at a keyframe: this is a demuxer-free decoder and has
    /// no way to find one. `GOPPlan` is built off the ring's keyframe index
    /// precisely so that is always true.
    ///
    /// `keeping` is applied at frame SELECTION, before conversion, so a frame the
    /// scan is going to skip pays neither the `sws_scale` nor the pool
    /// allocation. It receives the index of the frame within the GOP (0 for the
    /// keyframe) and its session-axis time. A stride predicate is the expected
    /// shape: at 32x there is no point converting 44 of every 45 frames.
    ///
    /// `order` is the order frames come back in, NOT the order they are decoded
    /// in. A GOP can only ever be decoded forwards; reverse play is descending
    /// content on an ascending clock, so the reversal happens here, in memory,
    /// after the whole GOP is out.
    ///
    /// Runs synchronously on the caller's thread via `decodeQueue.sync`. The
    /// caller is the controller's own scan loop, never the main actor.
    func decodeGOP(packets: [PacketRingBuffer.Packet],
                   sessionOffsetSeconds: Double,
                   keeping: (Int, Double) -> Bool,
                   order: TrickPlayGOPOrder) -> TrickPlayGOPResult {
        decodeQueue.sync {
            autoreleasepool {
                self.decodeGOPOnQueue(packets: packets,
                                      sessionOffsetSeconds: sessionOffsetSeconds,
                                      keeping: keeping,
                                      order: order)
            }
        }
    }

    // MARK: - Decode (decodeQueue only)

    private func decodeGOPOnQueue(packets: [PacketRingBuffer.Packet],
                                  sessionOffsetSeconds: Double,
                                  keeping: (Int, Double) -> Bool,
                                  order: TrickPlayGOPOrder) -> TrickPlayGOPResult {
        let started = DispatchTime.now()
        func empty(_ refusals: Int = 0, truncated: Bool = false) -> TrickPlayGOPResult {
            TrickPlayGOPResult(frames: [], refusals: refusals, truncatedByCeiling: truncated,
                               elapsedSeconds: Self.seconds(since: started),
                               measuredBytesPerFrame: nil)
        }

        lock.lock()
        let shutDown = isShutDown
        let activeTier = tier
        let pool = slabPool
        let ceiling = slabCeiling
        let outW = outputWidth
        let outH = outputHeight
        lock.unlock()

        guard !shutDown, let pool, outW > 0, outH > 0 else { return empty() }
        guard let ctx = ensureOpen() else { return empty() }

        // Every GOP starts from a clean decoder. Without this, consecutive GOPs
        // inherit each other's reference frames, which in a reverse scan means
        // ghosts of content the viewer has already gone past. Same first move as
        // `RingStillDecoder.decodeStill` and `FrameDecodeContext.decodeFrame`.
        avcodec_flush_buffers(ctx)
        ctx.pointee.skip_frame = Self.discard(for: activeTier)

        var frame: UnsafeMutablePointer<AVFrame>? = av_frame_alloc()
        guard frame != nil else { return empty() }
        defer { av_frame_free(&frame) }

        var out: [TrickPlayFrame] = []
        var refusals = 0
        var truncated = false
        var measuredBytes: Int?
        var frameIndex = 0

        /// Pull everything the decoder will give us for what has been sent so far.
        func drain() -> Bool {
            while avcodec_receive_frame(ctx, frame) >= 0 {
                guard let f = frame else { return false }
                defer { av_frame_unref(f) }

                // AV_NOPTS_VALUE is a C #define that does not bridge to Swift;
                // `Int64.min` is the spelling the rest of this engine uses for it
                // (AetherEngine+ClosedCaptions.swift:175, HLSVideoEngine.swift:931).
                let ptsTicks = f.pointee.best_effort_timestamp != Int64.min
                    ? f.pointee.best_effort_timestamp
                    : f.pointee.pts
                // A frame with no usable timestamp cannot be placed on the
                // session axis, and a scan that guesses one puts the picture
                // under the wrong position on the bar. Skipping it is the
                // honest answer; it still counts as a frame for the stride.
                guard ptsTicks != Int64.min else { frameIndex += 1; continue }
                let sessionSeconds = Double(ptsTicks) * timeBaseSeconds - sessionOffsetSeconds

                let index = frameIndex
                frameIndex += 1
                guard keeping(index, sessionSeconds) else { continue }

                switch ReverseFramePool.allocate(from: pool, ceilingSlabFrames: ceiling) {
                case .exceededCeiling:
                    refusals += 1
                    truncated = true
                    // Return the PARTIAL slab, not nothing. The governor's second
                    // axis is driven by this count, and a scan that threw away
                    // the frames it did get would stall instead of degrading.
                    return false
                case .failed:
                    refusals += 1
                    return false
                case .buffer(let pb):
                    if measuredBytes == nil {
                        let size = CVPixelBufferGetDataSize(pb)
                        if size > 0 { measuredBytes = size }
                    }
                    guard scale(f, into: pb, outWidth: outW, outHeight: outH) else { continue }
                    out.append(TrickPlayFrame(
                        pixelBuffer: pb,
                        time: CMTime(seconds: sessionSeconds, preferredTimescale: 90_000)))
                }
            }
            return true
        }

        var keepGoing = true
        for pkt in packets where pkt.isVideo {
            guard send(pkt, into: ctx) else { continue }
            if !drain() { keepGoing = false; break }
        }

        if keepGoing {
            // Drain the reorder delay. `thread_type` includes FF_THREAD_FRAME and
            // the codec carries its own `has_b_frames`, so the tail of a GOP is
            // still inside the decoder when the last packet has been sent. Skipping
            // this loses the last frames of every GOP, which in a reverse scan is
            // the frames nearest the viewer's current position.
            avcodec_send_packet(ctx, nil)
            _ = drain()
        }

        if order == .descending { out.reverse() }

        return TrickPlayGOPResult(frames: out,
                                  refusals: refusals,
                                  truncatedByCeiling: truncated,
                                  elapsedSeconds: Self.seconds(since: started),
                                  measuredBytesPerFrame: measuredBytes)
    }

    // MARK: - Field extraction + scale (decodeQueue only)

    /// One `sws_scale` from the chosen FIELD of `f` into `pb`.
    ///
    /// **The trick.** An interlaced AVFrame holds both fields woven together, one
    /// field on the even rows and one on the odd. Pointing at row 0 (or row 1)
    /// and DOUBLING every non-zero source linesize makes libswscale read only
    /// every other row, so a single field comes out at half the source height,
    /// with no comb. It is then scaled to the output geometry in the same pass,
    /// which is where the vertical half is undone. One `sws_scale`, no
    /// deinterlace filter graph, no `av_hwdevice_ctx_create`, which is what makes
    /// a scan affordable at all.
    ///
    /// **UNVERIFIED, and it must stay labelled that way until someone looks at a
    /// picture.** Two things here have never been checked against real 1080i in
    /// this project:
    ///  1. The chroma. In 4:2:0 the chroma planes are ALREADY vertically
    ///     subsampled by two, and in interlaced 4:2:0 the two fields' chroma rows
    ///     are interleaved at half rate. Doubling the chroma linesize therefore
    ///     takes every other chroma row, which is approximately, not exactly, the
    ///     chroma belonging to the luma rows being kept. How visible that is under
    ///     motion is unmeasured.
    ///  2. Whether the result looks better than the woven frame at all.
    ///     `tools/verify` holds `stage0.md` and `stage4/`, and `stage4/` holds
    ///     only the two-layer probe; the single-field probe the plan calls a gate
    ///     was never built, so nothing in this tree has ever rendered an
    ///     extracted field.
    /// Do not delete this note on the strength of an argument. Delete it when a
    /// PNG exists.
    ///
    /// A progressive frame takes the same path with the linesizes left alone.
    private func scale(_ f: UnsafeMutablePointer<AVFrame>,
                       into pb: CVPixelBuffer,
                       outWidth: Int,
                       outHeight: Int) -> Bool {
        let srcW = Int32(f.pointee.width)
        let fullH = Int32(f.pointee.height)
        guard srcW > 0, fullH > 0 else { return false }

        // AV_FRAME_FLAG_INTERLACED is `1 << 3` as a C #define at
        // Libavutil.framework/Headers/frame.h:650 and does not bridge to Swift.
        // `SoftwareVideoDecoder.swift:274` writes the same literal for the same
        // reason; keeping both spellings identical is deliberate so a grep for
        // the literal finds every place the engine tests it.
        let isInterlaced = (f.pointee.flags & (1 << 3)) != 0
        // AV_FRAME_FLAG_TOP_FIELD_FIRST is `1 << 4` at frame.h:655, same story.
        let topFieldFirst = (f.pointee.flags & (1 << 4)) != 0

        var srcData: (UnsafePointer<UInt8>?, UnsafePointer<UInt8>?, UnsafePointer<UInt8>?, UnsafePointer<UInt8>?,
                      UnsafePointer<UInt8>?, UnsafePointer<UInt8>?, UnsafePointer<UInt8>?, UnsafePointer<UInt8>?)
            = (nil, nil, nil, nil, nil, nil, nil, nil)
        var srcLs: (Int32, Int32, Int32, Int32, Int32, Int32, Int32, Int32) = (0, 0, 0, 0, 0, 0, 0, 0)

        // Only the first four planes can carry picture data for any format this
        // engine decodes; AVFrame's remaining slots are for palette/side data.
        let planes = [0, 1, 2, 3]
        var bases: [UnsafePointer<UInt8>?] = []
        var strides: [Int32] = []
        for i in planes {
            let base = withUnsafePointer(to: &f.pointee.data) { p -> UnsafeMutablePointer<UInt8>? in
                UnsafeRawPointer(p).assumingMemoryBound(to: UnsafeMutablePointer<UInt8>?.self)[i]
            }
            let stride = withUnsafePointer(to: &f.pointee.linesize) { p -> Int32 in
                UnsafeRawPointer(p).assumingMemoryBound(to: Int32.self)[i]
            }
            guard let base, stride != 0 else { bases.append(nil); strides.append(0); continue }
            if isInterlaced {
                let takeBottom: Bool = {
                    switch fieldChoice {
                    case .alwaysTop: return false
                    case .firstFieldOfFrame: return !topFieldFirst
                    }
                }()
                // A negative linesize means the plane is stored bottom-up; the
                // offset has to follow its sign or the "bottom field" offset walks
                // off the front of the allocation.
                bases.append(UnsafePointer(takeBottom ? base.advanced(by: Int(stride)) : base))
                strides.append(stride * 2)
            } else {
                bases.append(UnsafePointer(base))
                strides.append(stride)
            }
        }
        srcData.0 = bases[0]; srcData.1 = bases[1]; srcData.2 = bases[2]; srcData.3 = bases[3]
        srcLs.0 = strides[0]; srcLs.1 = strides[1]; srcLs.2 = strides[2]; srcLs.3 = strides[3]

        let srcH = isInterlaced ? fullH / 2 : fullH
        guard srcH > 0 else { return false }

        let srcFmt = AVPixelFormat(rawValue: f.pointee.format)
        if swsContext == nil || swsSrcWidth != srcW || swsSrcHeight != srcH || swsSrcFormat != srcFmt {
            if swsContext != nil { sws_freeContext(swsContext) }
            // SWS_FAST_BILINEAR, not SWS_BILINEAR: this picture is on screen for
            // one scan tick and the sws pass is in the per-frame budget the
            // governor is trying to hold. `SoftwareVideoDecoder` uses BILINEAR
            // because its output is the picture the viewer actually watches.
            swsContext = sws_getContext(srcW, srcH, srcFmt,
                                        Int32(outWidth), Int32(outHeight), AV_PIX_FMT_NV12,
                                        Int32(SWS_FAST_BILINEAR.rawValue), nil, nil, nil)
            swsSrcWidth = srcW
            swsSrcHeight = srcH
            swsSrcFormat = srcFmt
        }
        guard let sws = swsContext else { return false }

        CVPixelBufferLockBaseAddress(pb, [])
        defer { CVPixelBufferUnlockBaseAddress(pb, []) }
        guard let y = CVPixelBufferGetBaseAddressOfPlane(pb, 0)?.assumingMemoryBound(to: UInt8.self),
              let uv = CVPixelBufferGetBaseAddressOfPlane(pb, 1)?.assumingMemoryBound(to: UInt8.self)
        else { return false }

        var dstData: (UnsafeMutablePointer<UInt8>?, UnsafeMutablePointer<UInt8>?, UnsafeMutablePointer<UInt8>?, UnsafeMutablePointer<UInt8>?,
                      UnsafeMutablePointer<UInt8>?, UnsafeMutablePointer<UInt8>?, UnsafeMutablePointer<UInt8>?, UnsafeMutablePointer<UInt8>?)
            = (y, uv, nil, nil, nil, nil, nil, nil)
        var dstLs: (Int32, Int32, Int32, Int32, Int32, Int32, Int32, Int32) = (0, 0, 0, 0, 0, 0, 0, 0)
        dstLs.0 = Int32(CVPixelBufferGetBytesPerRowOfPlane(pb, 0))
        dstLs.1 = Int32(CVPixelBufferGetBytesPerRowOfPlane(pb, 1))

        // The tuple-pointer dance is `SoftwareVideoDecoder.convertFrameToPixelBuffer`
        // (Decoder/SoftwareVideoDecoder.swift:589-610) verbatim: sws_scale wants
        // C arrays and Swift imports the AVFrame plane arrays as tuples.
        let scaled: Int32 = withUnsafeMutablePointer(to: &srcData) { sd in
            withUnsafeMutablePointer(to: &srcLs) { sl in
                withUnsafeMutablePointer(to: &dstData) { dd in
                    withUnsafeMutablePointer(to: &dstLs) { dl in
                        sws_scale(
                            sws,
                            UnsafeRawPointer(sd).assumingMemoryBound(to: UnsafePointer<UInt8>?.self),
                            UnsafeRawPointer(sl).assumingMemoryBound(to: Int32.self),
                            0, srcH,
                            UnsafeMutableRawPointer(dd).assumingMemoryBound(to: UnsafeMutablePointer<UInt8>?.self),
                            UnsafeMutableRawPointer(dl).assumingMemoryBound(to: Int32.self)
                        )
                    }
                }
            }
        }
        return scaled > 0
    }

    // MARK: - Packets (decodeQueue only)

    /// Rebuild one ring entry as an AVPacket and hand it to the decoder. Mirrors
    /// `RingStillDecoder.send` and `SoftwarePlaybackHost.feedRingPacket`,
    /// including `trackedPacketAlloc`/`trackedPacketFree` so a scan shows up in
    /// `PacketBalanceTracker` like every other packet the engine allocates.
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

    // MARK: - Codec context (decodeQueue only)

    private func ensureOpen() -> UnsafeMutablePointer<AVCodecContext>? {
        if let ctx = codecContext { return ctx }

        guard let codec = avcodec_find_decoder(owned.ptr.pointee.codec_id) else {
            EngineLog.emit("[TrickPlay] no decoder for codec_id=\(owned.ptr.pointee.codec_id.rawValue)",
                           category: .swPlayback)
            return nil
        }
        guard let ctx = avcodec_alloc_context3(codec) else { return nil }
        var ctxOpt: UnsafeMutablePointer<AVCodecContext>? = ctx

        guard avcodec_parameters_to_context(ctx, owned.ptr) >= 0 else {
            avcodec_free_context(&ctxOpt)
            return nil
        }

        // Pure software on purpose, exactly as `RingStillDecoder` does it: the
        // playing session may already own a VTDecompressionSession on the HEVC
        // route, and a second one competing for the single hardware decoder is
        // the contention this whole design exists to avoid. A scan that stole the
        // hardware decoder would degrade the live picture the viewer returns to.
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

        // A scan picture is on screen for one tick: skip the loop filter and take
        // the fast path. AV_CODEC_FLAG2_FAST is a C #define (1 << 0) that does not
        // bridge to Swift, which is why `RingStillDecoder.swift:382` declares the
        // same local.
        let AV_CODEC_FLAG2_FAST_VALUE: Int32 = 1 << 0
        ctx.pointee.skip_loop_filter = AVDISCARD_ALL
        ctx.pointee.flags2 |= AV_CODEC_FLAG2_FAST_VALUE

        var opts: OpaquePointer?
        av_dict_set(&opts, "hwaccel", "none", 0)
        guard avcodec_open2(ctx, codec, &opts) >= 0 else {
            av_dict_free(&opts)
            avcodec_free_context(&ctxOpt)
            return nil
        }
        av_dict_free(&opts)

        codecContext = ctx
        // Release-visible for the same reason as `[RingStill] Opened`: a scan path
        // that silently never opened is otherwise indistinguishable from one that
        // decodes nothing.
        EngineLog.emit(
            "[TrickPlay] Opened \(owned.ptr.pointee.width)x\(owned.ptr.pointee.height) "
            + "codec=\(String(cString: codec.pointee.name)) threads=\(ctx.pointee.thread_count) "
            + "sar=\(streamSAR.num)/\(streamSAR.den)",
            category: .swPlayback
        )
        return ctx
    }

    // MARK: - Pure helpers

    /// The `skip_frame` value for a tier. All four AVDISCARD cases are real Swift
    /// enum cases against the pinned FFmpegBuild 2.4.3 headers.
    ///
    /// `.all` maps to AVDISCARD_DEFAULT rather than AVDISCARD_NONE: NONE also
    /// keeps frames the decoder itself marked as corrupt, which on a live aerial
    /// stream means showing the tearing an unreliable signal produces.
    nonisolated static func discard(for tier: TrickPlayFrameTier) -> AVDiscard {
        switch tier {
        case .all: return AVDISCARD_DEFAULT
        case .iAndP: return AVDISCARD_BIDIR
        case .iOnly: return AVDISCARD_NONKEY
        }
    }

    nonisolated static func seconds(since start: DispatchTime) -> Double {
        Double(DispatchTime.now().uptimeNanoseconds &- start.uptimeNanoseconds) / 1_000_000_000
    }
}

/// Order frames come back in, not the order they are decoded in: a GOP can only
/// ever be decoded forwards.
enum TrickPlayGOPOrder: Sendable, Equatable {
    case ascending
    case descending
}
