import Foundation
import AVFoundation
import CoreGraphics
import CoreVideo

/// A SAMPLER, NOT A SEEKER. It returns the frame NOW, never the frame THEN.
///
/// BypassSampler builds a picture of the span the viewer has ALREADY WATCHED by copying one frame
/// every ~2 s out of normal forward playback, through an `AVPlayerItemVideoOutput` hung on the live
/// item. It is not trick play. It cannot produce a frame for a time the viewer never watched, it
/// does not seek, and it never asks AVPlayer to move. Any comment, log line or caller that implies
/// otherwise is wrong: outside the span it has actually collected, `still(atItemSeconds:)` returns
/// nil rather than the nearest picture it happens to hold.
///
/// WHY IT EXISTS. On the `.remoteBypass` route (live IPTV over HLS straight into AVPlayer) tvOS 26
/// reported, measured on the simulator 2026-09-14 from this host's own transport-caps line at
/// NativeAVPlayerHost.swift:443-463:
///
///     canPlayReverse=false  canPlaySlowReverse=false  canPlayFastReverse=false
///     canPlayFastForward=false  canPlaySlowForward=true
///     canStepForward=false  canStepBackward=false
///
/// Every reverse and every step is false, and the one true capability (slow FORWARD) cannot show a
/// viewer where they are scrubbing back to. AVPlayer's rate control offers nothing usable on that
/// route, and there is no SegmentCache behind it either (AVPlayer talks to the origin directly), so
/// a sampled ring of already-played frames is the only picture these channels will ever have while
/// the viewer scrubs. That is a real limitation being worked around, not a feature: the ring covers
/// what was watched and nothing else.
///
/// The loopback path does NOT use this. There the SegmentCache can decode any frame in the resident
/// window on demand, which is strictly better, so the sampler is armed per load (see
/// `NativeAVPlayerHost.load(sampleLookBehind:)`) and today only the bypass call site opts in.
@MainActor
final class BypassSampler {

    // MARK: - Tuning

    /// Sampling period. 2.0 s is the plan's figure. It is also roughly the coarsest broadcast GOP in
    /// this lineup (2.0 s closed on the H.264 recordings; 1.5 s on the 1080i aerials, 1.0 s on
    /// 720p60), so a sample lands at worst one GOP away from any keyframe a real seek could reach.
    static let intervalSeconds: Double = 2.0

    /// Ring depth. With `intervalSeconds` this is the look-behind span: 64 * 2.0 s = 128 s.
    /// See `store(_:atItemSeconds:)` for why 64 and what it costs.
    static let capacity: Int = 64

    /// Stills are downscaled once, on the way in, and stored at this width. Never re-scaled on the
    /// way out (see `still(atItemSeconds:maxWidth:)`).
    static let storedMaxWidth: Int = 320

    /// How far from a requested time a stored sample may sit and still be served. Deliberately
    /// `intervalSeconds * 1.5` and symmetric: a request landing between two samples is at most one
    /// sampling interval off, and a request outside the collected span returns nil instead of a
    /// picture that lies about its own time.
    static let staleToleranceSeconds: Double = 3.0

    /// Consecutive empty polls, with the player actually playing, before the sampler concludes this
    /// route vends nothing and disarms. 10 * 2.0 s = 20 s. See `noteEmptyPoll()`.
    static let emptyPollLimit: Int = 10

    // MARK: - State

    private struct Sample {
        let itemSeconds: Double
        let image: CGImage
    }

    private weak var item: AVPlayerItem?
    private weak var player: AVPlayer?
    private var output: AVPlayerItemVideoOutput?

    /// Insertion-ordered, NOT sorted by time. A commit seek lands AVPlayer at an earlier item time
    /// and the appends that follow go backwards; `nearestIndex` scans rather than assuming order.
    private var samples: [Sample] = []

    private var pollTask: Task<Void, Never>?

    /// One conversion at a time. At 2 s against a ~320px downscale this should never actually fire;
    /// it exists so a stalled conversion cannot stack ticks, and so exactly one thread is ever
    /// touching a given pixel buffer (which is what makes `PixelBufferBox` honest).
    private var conversionInFlight = false

    /// Self-disarm counter, and its sentinel. >= 0 means no sample has landed yet and the counter is
    /// live; -1 means one has, and the sampler will never disarm itself again. See `noteEmptyPoll()`.
    private var emptyPollsBeforeFirstSample = 0

    /// Logged once per sampler, on the first successful copy, to answer the plan's open question 6
    /// for a real tune: does attaching an output to a LIVE remote item vend anything, and in what
    /// pixel format.
    private var didLogFirstCopy = false

    private(set) var isActive = false

    /// Matches the host's `#\(sid)` log prefix so sampler lines interleave readably with load lines.
    private let sid: Int

    init(item: AVPlayerItem, player: AVPlayer, sid: Int) {
        self.item = item
        self.player = player
        self.sid = sid
    }

    // MARK: - Lifecycle

    /// Hang the video output on the item. Call BEFORE `replaceCurrentItem`: that is AVFoundation's
    /// normal order for a video output, and adding one to an item that is already rendering is the
    /// less-travelled path on a route with 462 working channels to lose.
    func attach() {
        guard output == nil, let item else { return }

        // 32BGRA is requested so the conversion below is a straight CGBitmapContext wrap with no
        // colour work of our own. Whether asking for it costs a conversion of the whole decoded
        // stream or only of the frames we copy is UNMEASURED; the header argues per-copy
        // ("Each AVPlayerItemVideoOutput maintains a separate record of client acquisition",
        // AVPlayerItemOutput.h:211) but nobody here has verified it. If it turns out to cost per
        // frame, the fix is `pixelBufferAttributes: nil` plus a CoreImage conversion.
        // `[String: any Sendable]`, NOT the usual `[String: Any]`: the initializer's parameter is
        // annotated NS_SWIFT_SENDABLE (AVPlayerItemOutput.h:180), so an `Any` dictionary compiles with
        // "type 'Any' does not conform to the 'Sendable' protocol" under Swift 6. Verified both ways
        // with swiftc -typecheck -swift-version 6 against the tvOS 26.5 SDK.
        let attrs: [String: any Sendable] = [
            kCVPixelBufferPixelFormatTypeKey as String: Int(kCVPixelFormatType_32BGRA)
        ]
        // 27 SDKs deprecate the dictionary initializer ("Use init(pixelBufferAttributes:
        // CVPixelBuffer.Attributes) instead"); the typed form (tvOS 26.0) takes the same dictionary
        // through `CVPixelBufferAttributes(rawAttributes:)`, so the output is asked for the same thing.
        let out: AVPlayerItemVideoOutput
        if #available(iOS 26.0, tvOS 26.0, macOS 26.0, visionOS 26.0, *) {
            out = AVPlayerItemVideoOutput(pixelBufferAttributes: CVPixelBufferAttributes(rawAttributes: attrs))
        } else {
            out = AVPlayerItemVideoOutput(pixelBufferAttributes: attrs)
        }
        // NEVER set this true. True stops AVPlayer rendering video for this item at all, leaving the
        // viewer on black while we happily collect stills (AVPlayerItemOutput.h:98-100).
        out.suppressesPlayerRendering = false
        item.add(out)

        output = out
        isActive = true
        EngineLog.emit(
            "[BypassSampler] #\(sid) attached interval=\(Self.intervalSeconds)s "
            + "capacity=\(Self.capacity) storedWidth=\(Self.storedMaxWidth)",
            category: .engine
        )
    }

    /// Begin the 2 s poll. Shape copied from `AetherEngine.startLiveWindowTimer`
    /// (AetherEngine+Live.swift:36-50): a `Task` in a @MainActor method inherits MainActor
    /// isolation, so `tick()` is a direct call and nothing needs a lock. Timer / DispatchSourceTimer
    /// were not used because their closures would need `@Sendable` under Swift 6 for no gain.
    func start() {
        guard isActive, pollTask == nil else { return }
        pollTask = Task { [weak self] in
            while !Task.isCancelled {
                try? await Task.sleep(nanoseconds: UInt64(Self.intervalSeconds * 1_000_000_000))
                guard let self else { return }
                self.tick()
            }
        }
    }

    /// Idempotent. Detaches the output and drops the ring.
    ///
    /// The ring dies with the item on purpose. An item swap restarts the AVPlayer clock at the new
    /// live edge, so entries keyed to the outgoing item's seconds would serve the right picture
    /// under the wrong time.
    func stop() {
        pollTask?.cancel()
        pollTask = nil

        guard isActive || output != nil else {
            samples.removeAll()
            conversionInFlight = false
            return
        }

        let finalCount = samples.count
        let span = coveredItemSeconds.map {
            String(format: "%.1f...%.1fs", $0.lowerBound, $0.upperBound)
        } ?? "none"

        if let out = output {
            item?.remove(out)
        }
        output = nil
        samples.removeAll()
        conversionInFlight = false
        isActive = false

        EngineLog.emit(
            "[BypassSampler] #\(sid) stopped samples=\(finalCount) coverage=\(span)",
            category: .engine
        )
    }

    // MARK: - The poll

    /// One sampling tick. Entirely on the MainActor up to the conversion hand-off.
    private func tick() {
        guard isActive, let item, let output, let player else { return }

        // Paused means the picture is not advancing, so there is nothing new to collect and the ring
        // already holds the frame on screen. Do not even ask the output.
        guard player.timeControlStatus == .playing else { return }

        guard !conversionInFlight else { return }

        // `currentTime` is NS_SWIFT_NONISOLATED (AVPlayerItem.h:289) and cheap. The finiteness guard
        // is the repo's own idiom from the periodic observer (NativeAVPlayerHost.swift:656): a live
        // item reports indefinite time in places and NaN must never reach the ring, because
        // `coveredItemSeconds` and the nearest-sample scan both order on this value.
        let t = item.currentTime()
        guard t.seconds.isFinite else { return }

        guard output.hasNewPixelBuffer(forItemTime: t) else {
            noteEmptyPoll()
            return
        }

        // Prefer the display time: it is the time of the frame actually vended, so the entry stays
        // honest even when the poll lands during a seek, where `currentTime()` is still bouncing.
        //
        // 26 SDKs: `copyPixelBuffer(forItemTime:itemTimeForDisplay:)` is deprecated ("Use
        // pixelBufferAndDisplayTime(forItemTime:) instead", DocC avplayeritemvideooutput/
        // copypixelbuffer(foritemtime:itemtimefordisplay:)). The replacement (tvOS 26.0) vends the
        // same acquired image and display deadline, wrapped as a Sendable CVReadOnlyPixelBuffer, which
        // crosses the detached hop itself; `PixelBufferBox` is only needed on the pre-26 path.
        let stamp: Double
        let convert: @Sendable (Int) -> ImageBox
        if #available(iOS 26.0, tvOS 26.0, macOS 26.0, visionOS 26.0, *) {
            let vended = output.pixelBufferAndDisplayTime(forItemTime: t)
            guard let readOnly = vended.pixelBuffer else {
                noteEmptyPoll()
                return
            }
            let display = vended.itemTimeForDisplay
            stamp = display.seconds.isFinite ? display.seconds : t.seconds
            readOnly.withUnsafeBuffer { logFirstCopyIfNeeded($0, stamp: stamp) }
            convert = { width in
                readOnly.withUnsafeBuffer { ImageBox(image: BypassSampler.downscaledBGRAImage($0, maxWidth: width)) }
            }
        } else {
            var display = CMTime.invalid
            guard let pixelBuffer = output.copyPixelBuffer(forItemTime: t, itemTimeForDisplay: &display) else {
                noteEmptyPoll()
                return
            }
            stamp = display.seconds.isFinite ? display.seconds : t.seconds
            logFirstCopyIfNeeded(pixelBuffer, stamp: stamp)
            let box = PixelBufferBox(pixelBuffer)
            convert = { width in ImageBox(image: BypassSampler.downscaledBGRAImage(box.buffer, maxWidth: width)) }
        }

        // Read the tuning constant here, on the MainActor, and carry it across as a plain Int.
        let width = Self.storedMaxWidth
        conversionInFlight = true
        Task.detached(priority: .utility) { [weak self] in
            let produced = convert(width)
            guard let self else { return }
            // The BOX crosses the hop, never `produced.image`: unwrapping a CGImage? on the far side
            // of an isolation boundary is exactly what Swift 6 rejects.
            await self.store(produced, atItemSeconds: stamp)
        }
    }

    /// The one-shot `first copy` line, from whichever vend API produced the buffer.
    private func logFirstCopyIfNeeded(_ pixelBuffer: CVPixelBuffer, stamp: Double) {
        guard !didLogFirstCopy else { return }
        didLogFirstCopy = true
        let format = CVPixelBufferGetPixelFormatType(pixelBuffer)
        EngineLog.emit(
            "[BypassSampler] #\(sid) first copy t=\(String(format: "%.2f", stamp))s "
            + "src=\(CVPixelBufferGetWidth(pixelBuffer))x\(CVPixelBufferGetHeight(pixelBuffer)) "
            + "fmt='\(fourccString(format))'",
            category: .engine
        )
    }

    /// Empty poll bookkeeping and the one-shot self-disarm.
    ///
    /// "Empty" counts three distinct outcomes, because from the ring's point of view they are the
    /// same outcome: the output had no new buffer, the copy returned nil, or the copy succeeded but
    /// the conversion did not (a pixel format other than the 32BGRA we asked for). The `first copy`
    /// line above is what separates them for a reader: if it printed, buffers ARE being vended and
    /// the fault is the format; if it never printed, nothing was vended at all.
    ///
    /// THE TRAP THIS AVOIDS, which is why the counter parks at -1 instead of staying live: a
    /// permanently armed disarm counter would kill the sampler about 20 s into any backgrounded
    /// stretch, because live TV in the background keeps `timeControlStatus == .playing` while the
    /// video output stops vending. The disarm exists to answer exactly one question, "does attaching
    /// an output to a live AVPlayerItem on this lineup return anything at all", and that question is
    /// settled in the first window or not at all.
    private func noteEmptyPoll() {
        guard emptyPollsBeforeFirstSample >= 0 else { return }
        emptyPollsBeforeFirstSample += 1
        guard emptyPollsBeforeFirstSample >= Self.emptyPollLimit else { return }
        EngineLog.emit(
            "[BypassSampler] #\(sid) disarmed: \(Self.emptyPollLimit) consecutive polls produced no "
            + "still with the player playing; this route vends no usable pixel buffers "
            + "(firstCopyLogged=\(didLogFirstCopy))",
            category: .engine
        )
        stop()
    }

    // MARK: - The ring

    /// Land a converted still. MainActor, so the ring is never touched concurrently.
    ///
    /// THE MEMORY BOUND. Eviction is FIFO by insertion, depth `capacity` = 64, width
    /// `storedMaxWidth` = 320. `bytesPerRow: 0` lets CoreGraphics pick the row stride, and 320 * 4 =
    /// 1280 is already 64-byte aligned, so there is no padding and the arithmetic is exact:
    ///
    ///   16:9 source -> 320x180 BGRA -> 320*180*4 = 230,400 B per still -> 64 stills = 14.7 MB
    ///   4:3  source -> 320x240 BGRA -> 320*240*4 = 307,200 B per still -> 64 stills = 19.7 MB
    ///
    /// (a lot of this lineup is SD, so 19.7 MB is the number to hold in mind, not 14.7.)
    ///
    /// Why this shape:
    ///
    /// 1. The ring holds FINISHED STILLS, not CVPixelBuffers. A 1080p buffer is about 3.1 MB, so 64
    ///    of those would be roughly 200 MB, and worse, they come out of the video output's own pool:
    ///    holding a stack of pooled buffers starves the thing that is supposed to keep feeding us.
    /// 2. The stills are exactly what `scrubThumbnail` returns, so nothing decodes between the ring
    ///    and the picture. A lookup is a 64-entry scan and a return.
    /// 3. 128 s is a MEMORY bound and must not be read as a promise about reach. The commit seek is
    ///    clamped by AVPlayer to seekableStart...seekableEnd, which on this route is whatever window
    ///    the origin publishes, and nobody on this project has measured that per channel. A caller
    ///    that wants to be honest should intersect `coveredItemSeconds` with the published seekable
    ///    range before drawing anything.
    /// 4. This route has no SegmentCache and no disk retention budget at all, so the roughly 20 MB
    ///    above is the whole of what the sampler costs.
    private func store(_ produced: ImageBox, atItemSeconds seconds: Double) {
        conversionInFlight = false

        // A conversion can outlive the sampler: `stop()` may have run (item swap, zap, disarm) while
        // this one was in flight. Dropping it here keeps a late arrival from resurrecting a ring that
        // was deliberately emptied, and from clearing the disarm sentinel after the fact.
        guard isActive else { return }

        guard let image = produced.image else {
            noteEmptyPoll()
            return
        }

        // A sample landed, so the self-disarm is finished for the life of this sampler.
        emptyPollsBeforeFirstSample = -1

        samples.append(Sample(itemSeconds: seconds, image: image))
        if samples.count > Self.capacity {
            samples.removeFirst(samples.count - Self.capacity)
        }
    }

    // MARK: - The serve

    /// Nearest collected still to `seconds` on the ITEM time axis, or nil when nothing within
    /// `staleToleranceSeconds` was ever collected for that time.
    ///
    /// `maxWidth` is accepted only so this matches the `scrubThumbnail` signature, and is IGNORED:
    /// stills are produced once at `storedMaxWidth`. A caller asking for 480 gets 320.
    func still(atItemSeconds seconds: Double, maxWidth: Int = 320) -> CGImage? {
        guard !samples.isEmpty else { return nil }
        let times = samples.map(\.itemSeconds)
        guard let index = Self.nearestIndex(
            times: times,
            target: seconds,
            tolerance: Self.staleToleranceSeconds
        ) else { return nil }
        return samples[index].image
    }

    /// Nearest entry by absolute distance, nil past `tolerance`.
    ///
    /// A LINEAR SCAN, not a binary search, and not because 64 is small (though it is). `times` is in
    /// insertion order and is NOT sorted: after a commit seek AVPlayer resumes at an earlier item
    /// time and the following appends run backwards through times already in the ring. A binary
    /// search would silently return the wrong entry on exactly the interaction this class exists for.
    ///
    /// Pure and `nonisolated` so the decision is testable without an AVPlayer, the way
    /// `NativeAVPlayerHost.shouldSurfaceDeferredFailure` is (NativeAVPlayerHost.swift:712-720).
    nonisolated static func nearestIndex(times: [Double], target: Double, tolerance: Double) -> Int? {
        var best: Int?
        var bestDistance = Double.infinity
        for (index, time) in times.enumerated() {
            let distance = abs(time - target)
            if distance < bestDistance {
                bestDistance = distance
                best = index
            }
        }
        guard let best, bestDistance <= tolerance else { return nil }
        return best
    }

    /// Span of item time the ring actually holds, nil when empty. Exposed instead of letting the ring
    /// imply reach: see point 3 on `store(_:atItemSeconds:)`.
    var coveredItemSeconds: ClosedRange<Double>? {
        let times = samples.map(\.itemSeconds)
        guard let low = times.min(), let high = times.max() else { return nil }
        return low...high
    }

    var sampleCount: Int { samples.count }

    /// Memory shed (fix F16, APP-MEMORY-LIMITS-AUDIT-2026-09-24 row P12): drop every collected still
    /// (up to 64 at 320 px, about 15 to 20 MB) and keep sampling. Unlike `stop()` the output stays
    /// attached and the poll keeps running, so the ring refills from what is watched next; what is
    /// lost is the look-behind span collected so far, and a scrub back into it shows no picture
    /// until it has been watched again. A conversion in flight lands normally afterwards. Returns how
    /// many stills were dropped.
    @discardableResult
    func dropSamples() -> Int {
        let dropped = samples.count
        samples.removeAll()
        return dropped
    }

    // MARK: - Conversion

    /// BGRA pixel buffer to a downscaled CGImage. Pure, `nonisolated`, no locks beyond the buffer's
    /// own base-address lock, so it is legal to call from the detached conversion task.
    ///
    /// Returns `dstCtx.makeImage()` and NEVER `full`: `full` is backed by the pixel buffer's memory,
    /// which the `defer` unlocks on the way out, while the destination context owns CoreGraphics
    /// allocated storage that outlives the unlock. Both the draw and the final `makeImage()` happen
    /// before the defer runs, so the read is valid.
    nonisolated private static func downscaledBGRAImage(_ pixelBuffer: CVPixelBuffer, maxWidth: Int) -> CGImage? {
        // The output was created asking for 32BGRA, but nothing guarantees it; a mismatch means the
        // CGBitmapContext wrap below would reinterpret bytes, so bail instead.
        guard CVPixelBufferGetPixelFormatType(pixelBuffer) == kCVPixelFormatType_32BGRA else { return nil }

        // .readOnly is the documented way to avoid invalidating the buffer's cached contents
        // (CVPixelBuffer.h). The unused CVReturn is discarded the way the tree already discards it at
        // SoftwareVideoDecoder.swift:573.
        CVPixelBufferLockBaseAddress(pixelBuffer, .readOnly)
        defer { CVPixelBufferUnlockBaseAddress(pixelBuffer, .readOnly) }

        guard let base = CVPixelBufferGetBaseAddress(pixelBuffer) else { return nil }
        let srcW = CVPixelBufferGetWidth(pixelBuffer)
        let srcH = CVPixelBufferGetHeight(pixelBuffer)
        guard srcW > 0, srcH > 0 else { return nil }

        // CGColorSpace(name:) is the repo's spelling (FrameDecodeContext.swift, DolbyVisionStillConverter.swift)
        // and is failable, so it is guarded rather than swapped for the non-optional device RGB.
        guard let space = CGColorSpace(name: CGColorSpace.sRGB) else { return nil }
        let info = CGImageAlphaInfo.noneSkipFirst.rawValue | CGBitmapInfo.byteOrder32Little.rawValue

        guard let srcCtx = CGContext(
            data: base,
            width: srcW,
            height: srcH,
            bitsPerComponent: 8,
            bytesPerRow: CVPixelBufferGetBytesPerRow(pixelBuffer),
            space: space,
            bitmapInfo: info
        ), let full = srcCtx.makeImage() else { return nil }

        let scale = Swift.min(1.0, Double(maxWidth) / Double(srcW))
        let dstW = Swift.max(1, Int((Double(srcW) * scale).rounded()))
        let dstH = Swift.max(1, Int((Double(srcH) * scale).rounded()))

        guard let dstCtx = CGContext(
            data: nil,
            width: dstW,
            height: dstH,
            bitsPerComponent: 8,
            bytesPerRow: 0,
            space: space,
            bitmapInfo: info
        ) else { return nil }
        dstCtx.interpolationQuality = .medium
        dstCtx.draw(full, in: CGRect(x: 0, y: 0, width: dstW, height: dstH))
        return dstCtx.makeImage()
    }
}

// MARK: - Sendable crossings

/// CVPixelBuffer is declared CV_SWIFT_NONSENDABLE (CVBuffer.h:64, verified in the tvOS 26.5 SDK), so
/// it cannot be captured by the @Sendable body of `Task.detached` without a box.
///
/// The box is honest rather than a silencer: `copyPixelBuffer` vends a reference with
/// CF_RETURNS_RETAINED semantics that nobody else writes to for as long as we hold it, and
/// `conversionInFlight` keeps exactly one conversion alive at a time, so exactly one thread ever
/// touches a given buffer.
private final class PixelBufferBox: @unchecked Sendable {
    let buffer: CVPixelBuffer
    init(_ buffer: CVPixelBuffer) { self.buffer = buffer }
}

/// The same reason in the other direction. Mirrors `FrameExtractor.FrameResult`
/// (FrameExtractor.swift:208-211), which exists for exactly this hop: "Wrapper so CGImage? crosses
/// the runOnQueue Sendable boundary under Swift 6."
private struct ImageBox: @unchecked Sendable {
    let image: CGImage?
}
