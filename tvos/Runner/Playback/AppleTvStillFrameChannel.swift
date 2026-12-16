import AetherEngine
import AVFoundation
import CoreVideo
import Flutter
import UIKit

/// The paused picture, handed to Flutter as ONE still frame.
///
/// Why this exists (.spec/PANELS-OVER-PAUSED-PICTURE-2026-09-26.md, stage 1;
/// LIQUID-GLASS-2026-09-26.md D1, the owner's choice (ii)). The picture is the
/// `moonfin/aether_video` platform view, and a Flutter backdrop filter cannot
/// sample a platform view: only a pure blur is translated into a
/// `UIVisualEffectView`, a composed or shader filter is not applied at all,
/// so glass over the paused picture had to stay sheen. A Flutter `Texture` is
/// Flutter content. Captured once when playback pauses and drawn full screen
/// over the platform view, it gives every pane above it a real backdrop:
/// blur and lens work, and the picture behind them is the frame the viewer
/// paused on.
///
/// Where the frame comes from, in order, each tried only if the one before
/// gave nothing:
///
///  1. `AVPlayerItemVideoOutput` on the engine's AVPlayer routes
///     (`.remoteBypass`, `.loopback`), the same output the preview channel
///     reads. It is attached to the item on the first capture and answers
///     from the second capture on (an output added to a paused item has no
///     frame for it until the player renders again), so the first pause of a
///     session falls through to 2.
///  2. A window-server snapshot of the render view
///     (`UIView.drawHierarchy(in:afterScreenUpdates:)`). This is the one
///     route to the software host's picture without forking the engine:
///     the antenna's MPEG-2 channels are decoded in software and drawn on an
///     `AVSampleBufferDisplayLayer` the engine keeps internal
///     (`DecodedFrameHandler`, `SampleBufferRenderer`; see the surface notes
///     in AppleTvVideoChannel). `drawHierarchy` captures through the render
///     server, which composites video layers, where `CALayer.render(in:)`
///     does not. A frame that comes back black (sampled at nine points) is
///     treated as no frame.
///  3. The engine's own cache still at the paused position
///     (`AetherEngine.scrubThumbnail`, the source of the scrub preview),
///     decoded from bytes the session already holds, at up to the full
///     width. Live sessions only; a software VOD session has no ring.
///
/// NOT VERIFIED ON THE TELEVISION when this was written: which of the three
/// answers on which route. The `MTV-STILL captured WxH source=... ms=...`
/// line says, and reading it is the first check.
///
/// Memory (APP-MEMORY-LIMITS-AUDIT-2026-09-24, MTV-MEM): one BGRA buffer of
/// at most 1920 by 1080 (8.3 MB), reused across captures while its size
/// holds, released on resume (Dart asks) and on a memory warning (this side
/// acts and tells Dart, which stops drawing the texture; the platform view
/// underneath still shows the paused frame, so nothing goes black, only the
/// glass above it drops back to sheen).
@MainActor
final class AppleTvStillFrameChannel: NSObject, FlutterTexture {
    /// Shared with `lib/playback/appletv_still_frame.dart`.
    enum Wire {
        static let channel = "moonfin/appletv_still_frame"
        /// Dart asks for the current frame. Answers
        /// `{textureId, width, height, source}` or null.
        static let capture = "capture"
        /// Dart is done with the frame (playback resumed, host gone).
        static let release = "release"
        /// This side let the frame go on its own (a memory warning):
        /// `{"reason": String}`.
        static let released = "released"
    }

    static let maxWidth = 1920
    static let maxHeight = 1080

    private let channel: FlutterMethodChannel
    private let textures: FlutterTextureRegistry
    private let wrapperProvider: @MainActor () -> AetherPlayerWrapper?
    private var textureId: Int64 = -1

    /// The one frame. Written on the main thread, read by Flutter's raster
    /// thread in `copyPixelBuffer`, so every access goes through `lock`.
    nonisolated(unsafe) private var buffer: CVPixelBuffer?
    private let lock = NSLock()

    /// The player output for source 1, and the item it is attached to.
    private var output: AVPlayerItemVideoOutput?
    private weak var outputItem: AVPlayerItem?
    private var memoryObserver: NSObjectProtocol?

    init(
        messenger: FlutterBinaryMessenger, textures: FlutterTextureRegistry,
        wrapperProvider: @escaping @MainActor () -> AetherPlayerWrapper?
    ) {
        channel = FlutterMethodChannel(name: Wire.channel, binaryMessenger: messenger)
        self.textures = textures
        self.wrapperProvider = wrapperProvider
        super.init()
        channel.setMethodCallHandler { [weak self] call, result in
            Task { @MainActor in
                guard let self else {
                    result(nil)
                    return
                }
                switch call.method {
                case Wire.capture:
                    result(await self.capture())
                case Wire.release:
                    self.release(reason: "dart", tellDart: false)
                    result(nil)
                default:
                    result(FlutterMethodNotImplemented)
                }
            }
        }
        memoryObserver = NotificationCenter.default.addObserver(
            forName: UIApplication.didReceiveMemoryWarningNotification,
            object: nil, queue: .main
        ) { [weak self] _ in
            MainActor.assumeIsolated {
                self?.release(reason: "memory", tellDart: true)
            }
        }
    }

    // MARK: - Capture

    private func capture() async -> [String: Any]? {
        let started = CACurrentMediaTime()
        #if MOONTV_DIAG_GRID
            MoonTvMemTrace.shared.mark("still capture begins")
            defer { MoonTvMemTrace.shared.mark("still capture ends") }
        #endif
        guard let wrapper = wrapperProvider() else {
            MoonTvLog.probe("MTV-STILL capture: no player")
            return nil
        }
        let view = wrapper.renderView
        var source = "-"
        var frame: CVPixelBuffer?
        if let fromOutput = copyFromPlayerOutput(in: view) {
            frame = fromOutput
            source = "output"
        }
        if frame == nil, let snap = snapshot(view) {
            frame = snap
            source = "snapshot"
        }
        if frame == nil, let cached = await cacheStill(wrapper) {
            frame = cached
            source = "cache"
        }
        guard let frame else {
            MoonTvLog.probe(
                String(
                    format: "MTV-STILL capture failed ms=%.0f",
                    (CACurrentMediaTime() - started) * 1000))
            return nil
        }
        store(frame)
        if textureId < 0 {
            textureId = textures.register(self)
        }
        textures.textureFrameAvailable(textureId)
        let width = CVPixelBufferGetWidth(frame)
        let height = CVPixelBufferGetHeight(frame)
        MoonTvLog.probe(
            String(
                format: "MTV-STILL captured %dx%d source=%@ ms=%.0f",
                width, height, source, (CACurrentMediaTime() - started) * 1000))
        return [
            "textureId": NSNumber(value: textureId),
            "width": NSNumber(value: width),
            "height": NSNumber(value: height),
            "source": source,
        ]
    }

    /// Synchronous on purpose: `NSLock` may not be taken from an async
    /// context, and `capture` is one.
    nonisolated private func store(_ frame: CVPixelBuffer?) {
        lock.lock()
        buffer = frame
        lock.unlock()
    }

    nonisolated private func held() -> CVPixelBuffer? {
        lock.lock()
        defer { lock.unlock() }
        return buffer
    }

    private func release(reason: String, tellDart: Bool) {
        let had = held() != nil
        store(nil)
        if let output, let item = outputItem {
            item.remove(output)
        }
        output = nil
        outputItem = nil
        guard had else { return }
        MoonTvLog.probe("MTV-STILL released reason=\(reason)")
        if tellDart {
            channel.invokeMethod(Wire.released, arguments: ["reason": reason])
        }
    }

    // MARK: - Source 1: the AVPlayer routes' own output

    private func copyFromPlayerOutput(in view: UIView) -> CVPixelBuffer? {
        guard let layer = Self.firstPlayerLayer(in: view.layer),
            let item = layer.player?.currentItem
        else { return nil }
        if outputItem !== item {
            if let output, let old = outputItem { old.remove(output) }
            let attrs: [String: Any] = [
                kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA,
                kCVPixelBufferIOSurfacePropertiesKey as String: [:] as [String: Any],
            ]
            let fresh = AVPlayerItemVideoOutput(pixelBufferAttributes: attrs)
            item.add(fresh)
            output = fresh
            outputItem = item
            // No frame yet for a just-attached output; the next source answers
            // this capture, this output the next one.
            return nil
        }
        guard let output else { return nil }
        let time = item.currentTime()
        guard output.hasNewPixelBuffer(forItemTime: time),
            let copied = output.copyPixelBuffer(forItemTime: time, itemTimeForDisplay: nil)
        else { return nil }
        return copied
    }

    private static func firstPlayerLayer(in layer: CALayer) -> AVPlayerLayer? {
        if let playerLayer = layer as? AVPlayerLayer { return playerLayer }
        for sublayer in layer.sublayers ?? [] {
            if let found = firstPlayerLayer(in: sublayer) { return found }
        }
        return nil
    }

    // MARK: - Source 2: a snapshot of the render view

    private func snapshot(_ view: UIView) -> CVPixelBuffer? {
        let bounds = view.bounds
        guard bounds.width >= 2, bounds.height >= 2, view.window != nil else { return nil }
        let size = Self.fit(bounds.size)
        guard let target = reusableBuffer(width: size.width, height: size.height) else {
            return nil
        }
        CVPixelBufferLockBaseAddress(target, [])
        defer { CVPixelBufferUnlockBaseAddress(target, []) }
        guard let context = Self.context(for: target) else { return nil }
        // UIKit draws with the origin at the top left; a CGContext over raw
        // memory has it at the bottom left.
        context.translateBy(x: 0, y: CGFloat(size.height))
        context.scaleBy(x: 1, y: -1)
        context.scaleBy(
            x: CGFloat(size.width) / bounds.width, y: CGFloat(size.height) / bounds.height)
        UIGraphicsPushContext(context)
        let drawn = view.drawHierarchy(in: bounds, afterScreenUpdates: false)
        UIGraphicsPopContext()
        guard drawn, !Self.looksBlack(target) else { return nil }
        return target
    }

    /// Nine points across the frame; all of them dark means the snapshot
    /// path did not see the video layer.
    private static func looksBlack(_ buffer: CVPixelBuffer) -> Bool {
        guard let base = CVPixelBufferGetBaseAddress(buffer) else { return true }
        let width = CVPixelBufferGetWidth(buffer)
        let height = CVPixelBufferGetHeight(buffer)
        let stride = CVPixelBufferGetBytesPerRow(buffer)
        let bytes = base.assumingMemoryBound(to: UInt8.self)
        for fy in [0.2, 0.5, 0.8] {
            for fx in [0.2, 0.5, 0.8] {
                let x = Int(Double(width - 1) * fx)
                let y = Int(Double(height - 1) * fy)
                let p = y * stride + x * 4
                if bytes[p] > 8 || bytes[p + 1] > 8 || bytes[p + 2] > 8 { return false }
            }
        }
        return true
    }

    // MARK: - Source 3: the engine's cache still

    /// What one cache still of a picture larger than 1080p costs while it is decoded: the engine
    /// opens a software decoder at the source's full size for the segment under the playhead and
    /// another for its neighbour (`vodScrubThumbnail` + `prewarmNeighbourScrubExtractor`), whatever
    /// `maxWidth` asks for. Measured on the A12 pausing a 4K Dolby Vision film: two
    /// `[FrameDecode] Opened 3840x2160 codec=hevc threads=2`, the footprint from about 970 to
    /// 1,753 MB (11-17, availMB=344) and 1,846 MB at its peak (11-19), a memory warning each time,
    /// and the decode took 4.3 s. On 11-20 the A12 was gone 0.8 s after that same pause and Back.
    static let largeStillCostMB: Int64 = 800
    /// The app's own spare line for a new picture (`MemoryPressure` marginMB=500).
    static let largeStillMarginMB: Int64 = 500

    /// Whether a cache still of a `width` by `height` source fits in what this process may still
    /// use. A picture of 1080p or less always may (its decoders are a quarter the size); a larger
    /// one only with `largeStillCostMB` plus `largeStillMarginMB` to spare. When it may not, the
    /// pause keeps the platform view's own paused frame under sheen (the documented fallback),
    /// and from the next pause the player output (source 1, attached on this capture) answers.
    /// The per-process limit is about 2.1 GB on the A12 and the A19 alike (availMB 1,112 to 1,218
    /// beside a 4K film on both), so this is the same answer on every box with the same headroom.
    static func cacheStillAffordable(width: Int32, height: Int32, availableMB: Int64) -> Bool {
        if width <= 0 || height <= 0 { return true }
        if Int(width) * Int(height) <= 1920 * 1088 { return true }
        return availableMB >= largeStillCostMB + largeStillMarginMB
    }

    private func cacheStill(_ wrapper: AetherPlayerWrapper) async -> CVPixelBuffer? {
        guard let engine = AetherPlayerWrapper.sharedEngine(), engine.supportsCacheBackedStills
        else { return nil }
        let availableMB = MoonTvMemoryMonitor.availableBytes() / (1024 * 1024)
        guard
            Self.cacheStillAffordable(
                width: engine.sourceVideoWidth, height: engine.sourceVideoHeight,
                availableMB: availableMB)
        else {
            MoonTvLog.probe(
                "MTV-STILL cache skipped: \(engine.sourceVideoWidth)x\(engine.sourceVideoHeight) "
                    + "availMB=\(availableMB) needMB=\(Self.largeStillCostMB + Self.largeStillMarginMB)")
            return nil
        }
        guard
            let image = await engine.scrubThumbnail(
                atSeconds: wrapper.currentTime, maxWidth: Self.maxWidth)
        else { return nil }
        let size = Self.fit(CGSize(width: image.width, height: image.height))
        guard let target = reusableBuffer(width: size.width, height: size.height) else {
            return nil
        }
        CVPixelBufferLockBaseAddress(target, [])
        defer { CVPixelBufferUnlockBaseAddress(target, []) }
        guard let context = Self.context(for: target) else { return nil }
        context.draw(
            image, in: CGRect(x: 0, y: 0, width: size.width, height: size.height))
        return target
    }

    // MARK: - The buffers

    /// A buffer of the right size that nobody else holds, from a two-deep
    /// pool. "Nobody else" matters: the raster thread may be holding a
    /// retained copy from `copyPixelBuffer`, and drawing into it then would
    /// tear the frame on screen. This used to be decided by
    /// `CFGetRetainCount(existing) <= 2`, which Apple says never to make
    /// decisions on (the count is nondeterministic under ARC); a
    /// `CVPixelBufferPool` hands out only buffers whose every outside
    /// reference has been released, which is the same question answered by
    /// the framework that owns the answer (audit 2026-10-11 B-9). Two buffers
    /// at most (16.6 MB at 1080p): the one on screen and the one being drawn.
    private var pool: CVPixelBufferPool?
    private var poolSize: (width: Int, height: Int) = (0, 0)

    private func reusableBuffer(width: Int, height: Int) -> CVPixelBuffer? {
        if pool == nil || poolSize.width != width || poolSize.height != height {
            let attrs: [String: Any] = [
                kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA,
                kCVPixelBufferWidthKey as String: width,
                kCVPixelBufferHeightKey as String: height,
                kCVPixelBufferIOSurfacePropertiesKey as String: [:] as [String: Any],
                kCVPixelBufferCGBitmapContextCompatibilityKey as String: true,
            ]
            let poolAttrs: [String: Any] = [kCVPixelBufferPoolMinimumBufferCountKey as String: 1]
            var created: CVPixelBufferPool?
            CVPixelBufferPoolCreate(kCFAllocatorDefault, poolAttrs as CFDictionary, attrs as CFDictionary, &created)
            pool = created
            poolSize = (width, height)
        }
        guard let pool else { return nil }
        var buffer: CVPixelBuffer?
        let aux: [String: Any] = [kCVPixelBufferPoolAllocationThresholdKey as String: 2]
        let status = CVPixelBufferPoolCreatePixelBufferWithAuxAttributes(
            kCFAllocatorDefault, pool, aux as CFDictionary, &buffer)
        guard status == kCVReturnSuccess, let buffer else {
            // Both buffers are still referenced (a capture racing the raster
            // thread's copy): no still this time rather than a torn one.
            MoonTvLog.probe("MTV-STILL buffer unavailable status=\(status)")
            return nil
        }
        return buffer
    }

    private static func context(for buffer: CVPixelBuffer) -> CGContext? {
        guard let base = CVPixelBufferGetBaseAddress(buffer) else { return nil }
        return CGContext(
            data: base,
            width: CVPixelBufferGetWidth(buffer),
            height: CVPixelBufferGetHeight(buffer),
            bitsPerComponent: 8,
            bytesPerRow: CVPixelBufferGetBytesPerRow(buffer),
            space: CGColorSpaceCreateDeviceRGB(),
            bitmapInfo: CGImageAlphaInfo.premultipliedFirst.rawValue
                | CGBitmapInfo.byteOrder32Little.rawValue)
    }

    /// At most 1920 by 1080, aspect kept, whole pixels.
    private static func fit(_ size: CGSize) -> (width: Int, height: Int) {
        var w = size.width
        var h = size.height
        let scale = min(1, min(CGFloat(maxWidth) / max(w, 1), CGFloat(maxHeight) / max(h, 1)))
        w = (w * scale).rounded(.down)
        h = (h * scale).rounded(.down)
        return (max(2, Int(w)), max(2, Int(h)))
    }

    // MARK: - FlutterTexture

    nonisolated func copyPixelBuffer() -> Unmanaged<CVPixelBuffer>? {
        guard let current = held() else { return nil }
        return Unmanaged.passRetained(current)
    }

    /// Isolated, because `textures` and `textureId` are main-actor state. In
    /// Swift 5 mode a plain `deinit` is nonisolated and the
    /// `MainActor.assumeIsolated` that used to wrap this trapped off the main
    /// queue (SE-0371; audit 2026-10-11 B-10). AetherPlayerWrapper already
    /// uses the same form.
    isolated deinit {
        if let memoryObserver {
            NotificationCenter.default.removeObserver(memoryObserver)
        }
        if textureId >= 0 { textures.unregisterTexture(textureId) }
    }
}
