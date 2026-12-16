import CoreMedia
import CoreVideo
import Foundation
#if canImport(Metal)
    import Metal
#endif
#if canImport(MetalFX)
    import MetalFX
#endif

// MARK: - Family

extension SuperResolutionBackendFamily {
    /// The name the MetalFX spatial scaler family goes by in status and log lines.
    static let metalFXSpatialName = "MTLFXSpatialScaler"

    /// MetalFX's spatial scaler as a super resolution family: the fallback for a box whose
    /// VideoToolbox scaler is absent or refuses every frame. nil on platforms whose SDK has no
    /// MetalFX at all (the simulators, visionOS as far as this code has been built); elsewhere
    /// the family exists and `isAvailable` gives the runtime answer (the OS floor, a Metal
    /// device, `MTLFXSpatialScalerDescriptor.supportsDevice`), with the reason for a no in
    /// `availabilityNote`.
    ///
    /// tvOS floor: the 27.2 SDK declares the spatial scaler `tvos(27.1)`. Older SDKs said 16.0
    /// and a build made with one ran it on tvOS 27.0, but this code is compiled against the
    /// declaration it is given, so on a tvOS before 27.1 the family answers unavailable.
    static var metalFXSpatial: SuperResolutionBackendFamily? {
        #if canImport(MetalFX) && canImport(Metal) && !targetEnvironment(simulator) && !os(visionOS)
            return SuperResolutionBackendFamily(
                name: metalFXSpatialName,
                isAvailable: {
                    if #available(tvOS 27.1, iOS 16.0, macOS 13.0, *) { return MetalFXSpatialBackend.isAvailable }
                    return false
                },
                supportedFactors: { SuperResolutionPolicy.spatialScalerFactors(width: $0, height: $1) },
                make: { width, height, factor, pixelFormat in
                    if #available(tvOS 27.1, iOS 16.0, macOS 13.0, *) {
                        return MetalFXSpatialBackend(width: width, height: height, factor: factor,
                                                     sourcePixelFormat: pixelFormat)
                    }
                    return nil
                },
                workingBytes: { SuperResolutionPolicy.spatialScalerWorkingBytes(width: $0, height: $1, factor: $2) },
                availabilityNote: {
                    if #available(tvOS 27.1, iOS 16.0, macOS 13.0, *) { return MetalFXSpatialBackend.availabilityNote }
                    return "needs tvOS 27.1"
                },
                capabilityNote: {
                    if #available(tvOS 27.1, iOS 16.0, macOS 13.0, *) { return MetalFXSpatialBackend.capabilityNote }
                    return ""
                })
        #else
            return nil
        #endif
    }
}

// MARK: - Backend

#if canImport(MetalFX) && canImport(Metal) && !targetEnvironment(simulator) && !os(visionOS)

    /// What the backend reports when Metal or MetalFX says no. The domain is this engine's own,
    /// so a status line tells it apart from a VideoToolbox refusal at a glance.
    struct MetalFXSpatialError: Error, CustomNSError, LocalizedError {
        enum Code: Int {
            case noDevice = 1, shaders, pipeline, scaler, textures, textureCache, pool, warmUp
            case notStarted = 20, wrongFrame, planeTexture, commandBuffer, encoder, gpu
        }

        let code: Code
        let message: String

        static var errorDomain: String { "AetherEngine.MetalFXSpatial" }
        var errorCode: Int { code.rawValue }
        var errorDescription: String? { message }
    }

    /// `MTLFXSpatialScaler` for one source size, factor and pixel format.
    ///
    /// Per frame, all on the GPU, in one command buffer:
    /// 1. the decoder's 4:2:0 buffer is read where it lies, its two planes mapped as textures
    ///    through a `CVMetalTextureCache` (no copy);
    /// 2. a render pass converts Y'CbCr to R'G'B' at the source size (the matrix the frame's own
    ///    attachment names, else ITU-R 601 to 576 lines and 709 above; video or full range by
    ///    the pixel format), into a private texture;
    /// 3. the spatial scaler scales that to a second private texture (MetalFX requires its
    ///    output to be private, so it cannot write into a pixel buffer directly);
    /// 4. two render passes convert back with the inverse of the same matrix, straight into
    ///    the luma and chroma planes of a destination buffer from a bounded pool.
    ///
    /// The destination is the SAME pixel format as the source (420v in, 420v out). A pass after
    /// the scaler is needed whatever the format, because of the private-output rule, and it
    /// costs the same to write two planes as one BGRA surface; but 4:2:0 is what the display
    /// layer has been fed on this route since the route existed (the decoder's own format, and
    /// the VideoToolbox family's), it costs 1.5 bytes a pixel instead of 4, which is the figure
    /// the memory rule already charges the pool at, and the source's colour attachments mean
    /// the same thing on it, matrix included. A BGRA frame would have been a second kind of
    /// picture for the display layer, the format description cache and the direct video plane
    /// to get right on tvOS, with two and a half times the pool.
    ///
    /// The scaler runs in its perceptual mode: video R'G'B' is gamma-encoded, 0 to 1, which is
    /// what that mode expects. Chroma is treated as left-sited (MPEG-2 and H.264's default) on
    /// both conversions unless the frame says centre.
    ///
    /// Nothing is allocated per frame beyond what Metal itself makes for a command buffer: the
    /// device, queue and compiled pipelines are process-wide, the two textures, the scaler, the
    /// texture caches and the pool live as long as the session, and destination buffers recycle
    /// through the pool (at most `SuperResolutionPolicy.destinationPoolLimit` out at once; past
    /// that the frame is refused and the stage passes the source through).
    ///
    /// `submit` encodes the frame, commits its command buffer and returns with the frame in
    /// flight: the decode thread is not held while the GPU works. The answer arrives on Metal's
    /// completion thread and carries the GPU's own time on the frame: `gpuEndTime` minus
    /// `gpuStartTime`, or minus the end of the frame ahead of it when the GPU began this one
    /// while that one was still running (`SuperResolutionPolicy.ownProcessingSeconds`), so the
    /// second field of a deinterlaced packet is not charged with the first as well. That is
    /// what the stage's watchdog holds against the processor's line; the
    /// stage keeps the frame's place and hands it on in order. Two frames in flight share the
    /// session's two intermediate textures, which is sound because one command queue runs its
    /// command buffers in the order they were committed. `process` is `submit` and a wait, for
    /// a caller that wants the frame back from the call (the stage's one-in-one-out entry, the
    /// warm-up frame in `start`).
    ///
    /// Until 2026-11-10 every frame was waited for on the decode thread, and the watchdog
    /// judged that wait: on the Apple TV 4K's A12 it measured p50 6.8 ms and p95 15.7 ms at
    /// 2x against a budget of 8.3 ms, for a thread that also decodes and deinterlaces.
    @available(tvOS 27.1, iOS 16.0, macOS 13.0, *)
    final class MetalFXSpatialBackend: SuperResolutionBackend, @unchecked Sendable {

        // MARK: Process-wide GPU state

        /// The device, one command queue and the compiled pipelines, made once per process: a
        /// channel change builds a new session but never recompiles a shader.
        final class Shared: @unchecked Sendable {
            let device: any MTLDevice
            let queue: any MTLCommandQueue
            private let lock = NSLock()
            private var library: (any MTLLibrary)?
            private var pipelines: [String: any MTLRenderPipelineState] = [:]

            init?() {
                guard let device = MTLCreateSystemDefaultDevice(),
                      let queue = device.makeCommandQueue() else { return nil }
                queue.label = "aether.superres.metalfx"
                self.device = device
                self.queue = queue
            }

            /// A pipeline drawing one triangle over the whole target with `fragment`, compiled
            /// on first use and kept.
            func pipeline(fragment: String, target: MTLPixelFormat) throws -> any MTLRenderPipelineState {
                lock.lock(); defer { lock.unlock() }
                let key = "\(fragment)/\(target.rawValue)"
                if let made = pipelines[key] { return made }
                if library == nil {
                    do {
                        library = try device.makeLibrary(source: MetalFXSpatialBackend.shaderSource, options: nil)
                    } catch {
                        throw MetalFXSpatialError(code: .shaders, message: "shader compile failed: \(error.localizedDescription)")
                    }
                }
                guard let library,
                      let vertexFunction = library.makeFunction(name: "sr_vertex"),
                      let fragmentFunction = library.makeFunction(name: fragment) else {
                    throw MetalFXSpatialError(code: .shaders, message: "shader function \(fragment) missing")
                }
                let descriptor = MTLRenderPipelineDescriptor()
                descriptor.label = "aether.superres.\(fragment)"
                descriptor.vertexFunction = vertexFunction
                descriptor.fragmentFunction = fragmentFunction
                descriptor.colorAttachments[0].pixelFormat = target
                do {
                    let made = try device.makeRenderPipelineState(descriptor: descriptor)
                    pipelines[key] = made
                    return made
                } catch {
                    throw MetalFXSpatialError(code: .pipeline, message: "pipeline \(fragment) failed: \(error.localizedDescription)")
                }
            }
        }

        static let shared = Shared()

        static var isAvailable: Bool {
            guard let shared else { return false }
            return MTLFXSpatialScalerDescriptor.supportsDevice(shared.device)
        }

        static var availabilityNote: String {
            guard let shared else { return "no Metal device" }
            return MTLFXSpatialScalerDescriptor.supportsDevice(shared.device)
                ? "gpu=\(shared.device.name)" : "spatial scaler does not support gpu=\(shared.device.name)"
        }

        /// The GPU this family runs on and the working set Metal recommends for it, for one
        /// line of a report. Said, not used.
        static var capabilityNote: String {
            guard let shared else { return "" }
            return "gpu=\(shared.device.name) workingSetMB=\(shared.device.recommendedMaxWorkingSetSize >> 20)"
        }

        /// The R'G'B' formats the scaler is asked for, first that it accepts. 8-bit BGRA is the
        /// format every drawable has and the one the scaler is most used with; the others are
        /// there so a GPU that declines it is not the end of the matter.
        static let workingFormats: [MTLPixelFormat] = [.bgra8Unorm, .rgba8Unorm, .rgba16Float]

        // MARK: Session state

        /// Everything a running session owns. Built in `start`, let go of by the backend in
        /// `end`; a frame in flight holds it too, until the GPU has finished that frame, so a
        /// session that ends with frames in flight tears nothing down under the GPU: the
        /// scaler, the two textures, the caches and the pool go when the last frame is done.
        private final class Resources: @unchecked Sendable {
            let shared: Shared
            let scaler: any MTLFXSpatialScaler
            let workingFormat: MTLPixelFormat
            /// R'G'B' at the source size (render target of the first pass, the scaler's input).
            let rgbSource: any MTLTexture
            /// R'G'B' at the output size (the scaler's output, private as MetalFX requires).
            let rgbScaled: any MTLTexture
            let toRGB: any MTLRenderPipelineState
            let toLuma: any MTLRenderPipelineState
            let toChroma: any MTLRenderPipelineState
            let sourceCache: CVMetalTextureCache
            let destinationCache: CVMetalTextureCache
            /// Every use of the two texture caches takes this lock: making a plane texture and
            /// flushing (the decode thread, per frame), and letting a frame's plane textures go
            /// (Metal's completion thread), because letting one go calls back into the cache
            /// that made it. CoreVideo does not keep a cache safe for two threads at once, and
            /// while every frame was waited for, the wait kept them apart. Found by the suite
            /// on 2026-11-10 as a SIGSEGV in `CVMetalTextureCache::bufferBackingNotInUse`.
            let cacheLock = NSLock()
            let pool: CVPixelBufferPool
            let pass: MTLRenderPassDescriptor
            /// How many of the pool's buffers were made when the session started (`prime`).
            let primedBuffers: Int
            /// When the GPU finished the last frame of this session that has been answered
            /// (Metal's clock, as `gpuEndTime` reports it), 0 before any. Read and moved on
            /// by Metal's completion thread, one answer at a time, under its own lock.
            private let timeLock = NSLock()
            private var lastGPUEnd: CFTimeInterval = 0

            /// What a frame the GPU ran from `start` to `end` cost it on its own, given the
            /// frame answered before it (`SuperResolutionPolicy.ownProcessingSeconds`).
            func ownGPUSeconds(start: CFTimeInterval, end: CFTimeInterval) -> Double {
                timeLock.lock()
                let previousEnd = lastGPUEnd
                if end > previousEnd { lastGPUEnd = end }
                timeLock.unlock()
                return SuperResolutionPolicy.ownProcessingSeconds(start: start, end: end, previousEnd: previousEnd)
            }

            init(shared: Shared, scaler: any MTLFXSpatialScaler, workingFormat: MTLPixelFormat,
                 rgbSource: any MTLTexture, rgbScaled: any MTLTexture,
                 toRGB: any MTLRenderPipelineState, toLuma: any MTLRenderPipelineState,
                 toChroma: any MTLRenderPipelineState,
                 sourceCache: CVMetalTextureCache, destinationCache: CVMetalTextureCache,
                 pool: CVPixelBufferPool, pass: MTLRenderPassDescriptor, primedBuffers: Int) {
                self.shared = shared
                self.scaler = scaler
                self.workingFormat = workingFormat
                self.rgbSource = rgbSource
                self.rgbScaled = rgbScaled
                self.toRGB = toRGB
                self.toLuma = toLuma
                self.toChroma = toChroma
                self.sourceCache = sourceCache
                self.destinationCache = destinationCache
                self.pool = pool
                self.pass = pass
                self.primedBuffers = primedBuffers
            }

            /// Drops the cached textures of frames nobody holds any more, so their buffers
            /// can go back to their pools.
            func flushCaches() {
                cacheLock.lock()
                CVMetalTextureCacheFlush(sourceCache, 0)
                CVMetalTextureCacheFlush(destinationCache, 0)
                cacheLock.unlock()
            }
        }

        /// Matches `SRUniforms` in the shader: three float4 of matrix, an offset, and the chroma
        /// siting shift (xy) with half a luma texel of the picture being read (zw).
        private struct Uniforms {
            var m0 = SIMD4<Float>(repeating: 0)
            var m1 = SIMD4<Float>(repeating: 0)
            var m2 = SIMD4<Float>(repeating: 0)
            var offset = SIMD4<Float>(repeating: 0)
            var shift = SIMD4<Float>(repeating: 0)
        }

        /// One frame the GPU is working on: its plane textures and its destination buffer,
        /// kept alive until the GPU has finished with them (also when nobody is waiting for
        /// the frame any more, or the session has ended), and the answer the stage collects.
        private final class FrameInFlight: @unchecked Sendable {
            /// The session the frame belongs to, held until the frame is done: the caches its
            /// plane textures call back into when they are let go, and everything the GPU is
            /// still using for it, outlive the frame even when the session has ended meanwhile.
            let session: Resources
            var textures: [CVMetalTexture] = []
            var destination: CVPixelBuffer?
            let pending = SuperResolutionPendingFrame()

            init(session: Resources) {
                self.session = session
            }

            /// Lets the frame's plane textures go, with the session's caches to itself. Every
            /// frame ends here before it is released: from the completion handler, or from
            /// `commit` when the frame never reached the GPU.
            func releaseTextures() {
                session.cacheLock.lock()
                textures.removeAll()
                session.cacheLock.unlock()
            }

            /// Metal's completion handler: answers the frame, once.
            func completed(_ commandBuffer: any MTLCommandBuffer, committedAt: UInt64) {
                // What the frame cost the GPU: from the GPU starting its commands, or
                // finishing the frame ahead of it if that came later, to finishing them. Where
                // Metal has no such figure (a command buffer that never ran), the time since
                // the commit stands in.
                let gpu = session.ownGPUSeconds(start: commandBuffer.gpuStartTime, end: commandBuffer.gpuEndTime)
                let sinceCommit = Double(DispatchTime.now().uptimeNanoseconds - committedAt) / 1_000_000_000
                let seconds = gpu.isFinite && gpu > 0 ? gpu : sinceCommit
                releaseTextures()
                let scaled = destination
                destination = nil
                if let error = commandBuffer.error as NSError? {
                    pending.finish(MetalFXSpatialBackend.result(forCommandBufferError: error), processingSeconds: seconds)
                } else if let scaled {
                    pending.finish(.output(scaled), processingSeconds: seconds)
                } else {
                    pending.finish(MetalFXSpatialBackend.failure(.gpu, "frame completed with no destination"),
                                   processingSeconds: seconds)
                }
            }
        }

        let outputWidth: Int
        let outputHeight: Int
        private let width: Int
        private let height: Int
        private let factor: Float
        private let sourcePixelFormat: OSType
        private var resources: Resources?
        // Touched only on the decode thread (`submit`) once the session is up.
        private var framesSubmitted = 0
        private var lastMatrix = ""

        init?(width: Int, height: Int, factor: Float, sourcePixelFormat: OSType) {
            // 8-bit biplanar 4:2:0 in either range: what the software decoders and the
            // deinterlacer deliver for every SD and HD broadcast picture.
            guard sourcePixelFormat == kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange
                || sourcePixelFormat == kCVPixelFormatType_420YpCbCr8BiPlanarFullRange else { return nil }
            guard Self.shared != nil, width > 0, height > 0, width % 2 == 0, height % 2 == 0 else { return nil }
            let out = SuperResolutionPolicy.scaledSize(width: width, height: height, factor: factor)
            guard out.width % 2 == 0, out.height % 2 == 0, out.width > width, out.height > height else { return nil }
            self.width = width
            self.height = height
            self.factor = factor
            self.sourcePixelFormat = sourcePixelFormat
            outputWidth = out.width
            outputHeight = out.height
        }

        var diagnostics: String {
            let format = resources.map { "working=\(Self.formatName($0.workingFormat))" } ?? "working=none"
            return "backend=\(SuperResolutionBackendFamily.metalFXSpatialName) \(Self.availabilityNote)"
                + " accepted=[420v,420f] \(format) out=\(outputWidth)x\(outputHeight)"
                + (resources.map { " primed=\($0.primedBuffers)" } ?? "")
                + (lastMatrix.isEmpty ? "" : " matrix=\(lastMatrix)")
        }

        // MARK: Start

        /// Builds the scaler, the two textures, the pipelines, the caches and the pool, has the
        /// pool make its buffers, then runs one blank frame through all of it. That frame pays
        /// the first-use costs (shader specialisation, the scaler's own set-up) here, off the
        /// decode thread, and is the self-test: a GPU that cannot do this says so now, as a
        /// failed start, not as a first frame that never comes back. The stage passes live
        /// frames through unscaled until this returns, so nothing here is waited for by the
        /// decode thread, and the first live frame meets a session that has nothing left to
        /// make.
        func start() throws {
            guard let shared = Self.shared else {
                throw MetalFXSpatialError(code: .noDevice, message: "no Metal device")
            }
            let device = shared.device

            var made: (scaler: any MTLFXSpatialScaler, format: MTLPixelFormat)?
            for format in Self.workingFormats {
                let descriptor = MTLFXSpatialScalerDescriptor()
                descriptor.inputWidth = width
                descriptor.inputHeight = height
                descriptor.outputWidth = outputWidth
                descriptor.outputHeight = outputHeight
                descriptor.colorTextureFormat = format
                descriptor.outputTextureFormat = format
                descriptor.colorProcessingMode = .perceptual
                if let scaler = descriptor.makeSpatialScaler(device: device) {
                    made = (scaler, format)
                    break
                }
            }
            guard let made else {
                throw MetalFXSpatialError(code: .scaler, message: "MTLFXSpatialScalerDescriptor made no scaler for \(width)x\(height) -> \(outputWidth)x\(outputHeight) in any of \(Self.workingFormats.map(Self.formatName))")
            }
            let scaler = made.scaler

            func texture(_ w: Int, _ h: Int, usage: MTLTextureUsage, label: String) throws -> any MTLTexture {
                let descriptor = MTLTextureDescriptor.texture2DDescriptor(
                    pixelFormat: made.format, width: w, height: h, mipmapped: false)
                descriptor.storageMode = .private
                descriptor.usage = usage
                guard let texture = device.makeTexture(descriptor: descriptor) else {
                    throw MetalFXSpatialError(code: .textures, message: "no \(w)x\(h) texture (\(label))")
                }
                texture.label = label
                return texture
            }
            let rgbSource = try texture(width, height,
                                        usage: scaler.colorTextureUsage.union([.renderTarget, .shaderRead]),
                                        label: "aether.superres.rgb.source")
            let rgbScaled = try texture(outputWidth, outputHeight,
                                        usage: scaler.outputTextureUsage.union([.shaderRead]),
                                        label: "aether.superres.rgb.scaled")

            let toRGB = try shared.pipeline(fragment: "sr_to_rgb", target: made.format)
            let toLuma = try shared.pipeline(fragment: "sr_to_luma", target: .r8Unorm)
            let toChroma = try shared.pipeline(fragment: "sr_to_chroma", target: .rg8Unorm)

            func cache(usage: MTLTextureUsage) throws -> CVMetalTextureCache {
                var cache: CVMetalTextureCache?
                let attributes: NSDictionary = [kCVMetalTextureUsage: NSNumber(value: usage.rawValue)]
                guard CVMetalTextureCacheCreate(kCFAllocatorDefault, nil, device, attributes, &cache) == kCVReturnSuccess,
                      let cache else {
                    throw MetalFXSpatialError(code: .textureCache, message: "CVMetalTextureCacheCreate failed")
                }
                return cache
            }
            let sourceCache = try cache(usage: .shaderRead)
            let destinationCache = try cache(usage: [.renderTarget, .shaderRead])

            // The destination pool: the source's own pixel format at the scaled size, with the
            // same attributes the software decoder's own pool is made with (pixel format, size,
            // Metal compatibility, default IOSurface properties), so the display layer is handed
            // the kind of buffer it has always been handed on this route. That matters on tvOS:
            // buffers from a pool with other IOSurface properties have wedged the display's
            // direct video plane before (see `SoftwareVideoDecoder.emitInner`).
            let bufferAttributes: NSDictionary = [
                kCVPixelBufferPixelFormatTypeKey: NSNumber(value: sourcePixelFormat),
                kCVPixelBufferWidthKey: outputWidth,
                kCVPixelBufferHeightKey: outputHeight,
                kCVPixelBufferIOSurfacePropertiesKey: NSDictionary(),
                kCVPixelBufferMetalCompatibilityKey: true,
            ]
            let poolAttributes: NSDictionary = [kCVPixelBufferPoolMinimumBufferCountKey: 4]
            var pool: CVPixelBufferPool?
            guard CVPixelBufferPoolCreate(kCFAllocatorDefault, poolAttributes, bufferAttributes, &pool) == kCVReturnSuccess,
                  let pool else {
                throw MetalFXSpatialError(code: .pool, message: "no \(outputWidth)x\(outputHeight) destination pool")
            }

            let pass = MTLRenderPassDescriptor()
            pass.colorAttachments[0].loadAction = .dontCare
            pass.colorAttachments[0].storeAction = .store

            // The pool's buffers, made here and handed straight back. A pool makes a buffer
            // the first time one is asked for, on the thread that asks, and the display keeps
            // about sixteen scaled frames out at once: left to themselves, each of a
            // session's first frames made a new buffer on the decode thread (on a Mac, 0.3 ms
            // of every hand-over at SD 2x and 1 ms at 1080 lines out, for the first sixteen
            // frames). The memory rule charged the whole pool before the session was started,
            // so nothing is taken here that was not already counted. A buffer the pool has
            // not handed out for a second is let go by the pool itself, which costs nothing
            // while frames follow the start at once, as they do.
            let primed = Self.prime(pool, count: SuperResolutionPolicy.destinationPoolLimit, through: destinationCache)

            let built = Resources(shared: shared, scaler: scaler, workingFormat: made.format,
                                  rgbSource: rgbSource, rgbScaled: rgbScaled,
                                  toRGB: toRGB, toLuma: toLuma, toChroma: toChroma,
                                  sourceCache: sourceCache, destinationCache: destinationCache,
                                  pool: pool, pass: pass, primedBuffers: primed)

            // The warm-up frame: a blank source of the session's own shape, made once and
            // dropped. Its scaled output goes back to the pool unseen.
            var blank: CVPixelBuffer?
            let blankAttributes: NSDictionary = [kCVPixelBufferIOSurfacePropertiesKey: NSDictionary(),
                                                 kCVPixelBufferMetalCompatibilityKey: true]
            guard CVPixelBufferCreate(kCFAllocatorDefault, width, height, sourcePixelFormat, blankAttributes, &blank) == kCVReturnSuccess,
                  let blank else {
                throw MetalFXSpatialError(code: .warmUp, message: "no blank source for the warm-up frame")
            }
            let warmUp: SuperResolutionProcessResult
            switch commit(blank, with: built, carryingAttachments: false) {
            case let .finished(result): warmUp = result
            case let .pending(frame): warmUp = frame.wait(timeoutSeconds: 2)?.result ?? .timeout
            }
            switch warmUp {
            case .output, .skipped:
                // Skipped: the app is in the background and the GPU is off limits. The session is
                // built all the same and scales from the first frame after the app comes back.
                break
            case let .error(code, domain, description):
                throw MetalFXSpatialError(code: .warmUp, message: "warm-up frame failed: \(domain)/\(code) \(description)")
            case .timeout:
                throw MetalFXSpatialError(code: .warmUp, message: "warm-up frame did not return within 2 s")
            case .noDestinationBuffer, .sourceNotIOSurface:
                throw MetalFXSpatialError(code: .warmUp, message: "warm-up frame had no buffer to draw into")
            }
            resources = built
        }

        /// Has `pool` make up to `count` buffers now, all held at once so each is a new one,
        /// and hands them straight back to it. Returns how many it made; fewer than `count`
        /// (memory ran short) is not an error here: the frames find out, one at a time, as
        /// they always did.
        private static func prime(_ pool: CVPixelBufferPool, count: Int, through cache: CVMetalTextureCache) -> Int {
            let aux: NSDictionary = [kCVPixelBufferPoolAllocationThresholdKey: count]
            var held: [CVPixelBuffer] = []
            held.reserveCapacity(count)
            for _ in 0..<count {
                var buffer: CVPixelBuffer?
                guard CVPixelBufferPoolCreatePixelBufferWithAuxAttributes(kCFAllocatorDefault, pool, aux, &buffer) == kCVReturnSuccess,
                      let buffer else { break }
                // Metal meets the buffer's two planes here, once: the first texture made for a
                // surface is the dear one, and a frame makes these same two for it later.
                for (index, format) in [(0, MTLPixelFormat.r8Unorm), (1, MTLPixelFormat.rg8Unorm)] {
                    var wrapper: CVMetalTexture?
                    CVMetalTextureCacheCreateTextureFromImage(
                        kCFAllocatorDefault, cache, buffer, nil, format,
                        CVPixelBufferGetWidthOfPlane(buffer, index), CVPixelBufferGetHeightOfPlane(buffer, index),
                        index, &wrapper)
                }
                held.append(buffer)
            }
            // Nothing holds the textures any more; the cache lets them go, and the buffers
            // go back to the pool as `held` does.
            CVMetalTextureCacheFlush(cache, 0)
            return held.count
        }

        // MARK: Per frame

        /// The frame, waited for: `submit` and the answer, bounded by `timeoutSeconds`.
        func process(_ source: CVPixelBuffer, pts: CMTime, timeoutSeconds: Double) -> SuperResolutionProcessResult {
            switch submit(source, pts: pts, timeoutSeconds: timeoutSeconds) {
            case let .finished(result): return result
            case let .pending(frame): return frame.wait(timeoutSeconds: timeoutSeconds)?.result ?? .timeout
            }
        }

        /// Hands the frame to the GPU and returns with it in flight. A frame that cannot be
        /// handed over (no session, the wrong shape, no destination buffer, no encoder) is
        /// answered inside the call.
        func submit(_ source: CVPixelBuffer, pts: CMTime, timeoutSeconds: Double) -> SuperResolutionSubmission {
            guard let resources else {
                return .finished(Self.failure(.notStarted, "session not started"))
            }
            guard CVPixelBufferGetIOSurface(source) != nil else { return .finished(.sourceNotIOSurface) }
            guard CVPixelBufferGetPixelFormatType(source) == sourcePixelFormat,
                  CVPixelBufferGetWidth(source) == width, CVPixelBufferGetHeight(source) == height else {
                return .finished(Self.failure(.wrongFrame, "frame is not the session's \(SuperResolutionStage.fourCC(sourcePixelFormat)) \(width)x\(height)"))
            }
            let submission = commit(source, with: resources, carryingAttachments: true)
            if case .pending = submission { framesSubmitted += 1 }
            return submission
        }

        /// One frame through the four GPU steps: encoded, committed, and left in flight. With
        /// `carryingAttachments` the destination gets the source's propagating attachments
        /// (and a scaled clean aperture) before the commit; they are words about the picture,
        /// not pixels, so they need not wait for the GPU.
        private func commit(_ source: CVPixelBuffer, with r: Resources, carryingAttachments: Bool) -> SuperResolutionSubmission {
            // Textures of frames the display has let go of are dropped here, so their buffers
            // can go back to their pools.
            r.flushCaches()

            var destination: CVPixelBuffer?
            let aux: NSDictionary = [kCVPixelBufferPoolAllocationThresholdKey: SuperResolutionPolicy.destinationPoolLimit]
            guard CVPixelBufferPoolCreatePixelBufferWithAuxAttributes(kCFAllocatorDefault, r.pool, aux, &destination) == kCVReturnSuccess,
                  let destination else { return .finished(.noDestinationBuffer) }

            let frame = FrameInFlight(session: r)
            // A frame that does not reach the GPU lets its textures go here, under the
            // caches' lock like one that does (`FrameInFlight.completed`).
            var committed = false
            defer { if !committed { frame.releaseTextures() } }
            r.cacheLock.lock()
            let sourceLumaTexture = Self.plane(of: source, 0, .r8Unorm, r.sourceCache, frame)
            let sourceChromaTexture = Self.plane(of: source, 1, .rg8Unorm, r.sourceCache, frame)
            let destinationLumaTexture = Self.plane(of: destination, 0, .r8Unorm, r.destinationCache, frame)
            let destinationChromaTexture = Self.plane(of: destination, 1, .rg8Unorm, r.destinationCache, frame)
            r.cacheLock.unlock()
            guard let sourceLuma = sourceLumaTexture, let sourceChroma = sourceChromaTexture,
                  let destinationLuma = destinationLumaTexture, let destinationChroma = destinationChromaTexture else {
                return .finished(Self.failure(.planeTexture, "CVMetalTextureCache made no texture for a plane src=\(SuperResolutionStage.describe(source))"))
            }
            guard let commandBuffer = r.shared.queue.makeCommandBuffer() else {
                return .finished(Self.failure(.commandBuffer, "no command buffer"))
            }
            commandBuffer.label = "aether.superres.frame"

            let encoding = SuperResolutionPolicy.ycbcrEncoding(
                matrixAttachment: CVBufferCopyAttachment(source, kCVImageBufferYCbCrMatrixKey, nil) as? String,
                pixelFormat: sourcePixelFormat, height: height)
            if framesSubmitted == 0 { lastMatrix = "\(encoding.matrix)/\(encoding.fullRange ? "full" : "video")" }
            // Left-sited chroma sits half a luma pixel left of where plain texture coordinates
            // put it; centre-sited needs no shift.
            let centred = (CVBufferCopyAttachment(source, kCVImageBufferChromaLocationTopFieldKey, nil) as? String)
                == (kCVImageBufferChromaLocation_Center as String)
            let siting: Float = centred ? 0 : 0.5

            // 1. Y'CbCr -> R'G'B' at the source size.
            let toRGB = encoding.toRGB
            var uniforms = Uniforms()
            uniforms.m0 = SIMD4(toRGB.columns[0], 0)
            uniforms.m1 = SIMD4(toRGB.columns[1], 0)
            uniforms.m2 = SIMD4(toRGB.columns[2], 0)
            uniforms.offset = SIMD4(toRGB.offset, 0)
            uniforms.shift = SIMD4(siting / Float(width), 0, 0, 0)
            guard Self.draw(commandBuffer, r.pass, into: r.rgbSource, r.toRGB, sourceLuma, sourceChroma, &uniforms) else {
                return .finished(Self.failure(.encoder, "no render encoder (to R'G'B')"))
            }

            // 2. The spatial scaler, source size -> output size.
            r.scaler.colorTexture = r.rgbSource
            r.scaler.inputContentWidth = width
            r.scaler.inputContentHeight = height
            r.scaler.outputTexture = r.rgbScaled
            r.scaler.encode(commandBuffer: commandBuffer)

            // 3. R'G'B' -> Y'CbCr at the output size, into the destination's two planes.
            let fromRGB = encoding.fromRGB
            uniforms.m0 = SIMD4(fromRGB.rows[0], 0)
            uniforms.m1 = SIMD4(fromRGB.rows[1], 0)
            uniforms.m2 = SIMD4(fromRGB.rows[2], 0)
            uniforms.offset = SIMD4(fromRGB.offset, 0)
            uniforms.shift = SIMD4(-siting / Float(outputWidth), 0, 0.5 / Float(outputWidth), 0)
            guard Self.draw(commandBuffer, r.pass, into: destinationLuma, r.toLuma, r.rgbScaled, nil, &uniforms),
                  Self.draw(commandBuffer, r.pass, into: destinationChroma, r.toChroma, r.rgbScaled, nil, &uniforms) else {
                return .finished(Self.failure(.encoder, "no render encoder (to Y'CbCr)"))
            }
            r.pass.colorAttachments[0].texture = nil

            if carryingAttachments {
                // Pixel aspect and colour ride on the source as propagating attachments; the
                // renderer keys its format description on them. Nothing is added: a frame whose
                // stream declared no colour goes out as untagged as the frames the stage passes
                // through around it (while the session starts, after a self-disable, when one
                // is skipped or refused a buffer), so the display reads every frame of a
                // session the same way. Tagging only the scaled ones described one picture two
                // ways, and the colours moved when the stage came on or went off (review
                // 2026-11-10). The matrix the conversion used cancels out: same one both ways.
                CVBufferPropagateAttachments(source, destination)
                Self.scaleCleanAperture(on: destination, by: factor)
            }

            frame.destination = destination
            let committedAt = DispatchTime.now().uptimeNanoseconds
            commandBuffer.addCompletedHandler { finished in
                frame.completed(finished, committedAt: committedAt)
            }
            committed = true
            commandBuffer.commit()
            return .pending(frame.pending)
        }

        /// What a failed command buffer means to the stage. One failure is not the GPU's verdict
        /// on anything: `notPermitted` is how Metal answers an app that is in the background
        /// (Picture in Picture keeps the software route decoding there), where no GPU work may
        /// be submitted. That frame is `skipped`: it passes through unscaled, nothing is counted
        /// against the watchdog, and above all a session whose FIRST frame meets it is not
        /// written off as unusable for the life of the process. Everything else is an error.
        static func result(forCommandBufferError error: NSError) -> SuperResolutionProcessResult {
            if error.domain == MTLCommandBufferErrorDomain,
               error.code == Int(MTLCommandBufferError.Code.notPermitted.rawValue) {
                return .skipped(reason: "the GPU is off limits right now (\(error.localizedDescription))")
            }
            return .error(code: error.code, domain: error.domain, description: error.localizedDescription)
        }

        /// One plane of a pixel buffer as a Metal texture, through the cache. The wrapper is
        /// parked on `frame` so it outlives the GPU's use of the texture.
        private static func plane(of buffer: CVPixelBuffer, _ index: Int, _ format: MTLPixelFormat,
                                  _ cache: CVMetalTextureCache, _ frame: FrameInFlight) -> (any MTLTexture)? {
            var wrapper: CVMetalTexture?
            let status = CVMetalTextureCacheCreateTextureFromImage(
                kCFAllocatorDefault, cache, buffer, nil, format,
                CVPixelBufferGetWidthOfPlane(buffer, index), CVPixelBufferGetHeightOfPlane(buffer, index),
                index, &wrapper)
            guard status == kCVReturnSuccess, let wrapper, let texture = CVMetalTextureGetTexture(wrapper) else { return nil }
            frame.textures.append(wrapper)
            return texture
        }

        /// One full-target triangle with `pipeline`, reading `first` (and `second`).
        private static func draw(_ commandBuffer: any MTLCommandBuffer, _ pass: MTLRenderPassDescriptor,
                                 into target: any MTLTexture, _ pipeline: any MTLRenderPipelineState,
                                 _ first: any MTLTexture, _ second: (any MTLTexture)?,
                                 _ uniforms: inout Uniforms) -> Bool {
            pass.colorAttachments[0].texture = target
            guard let encoder = commandBuffer.makeRenderCommandEncoder(descriptor: pass) else { return false }
            encoder.setRenderPipelineState(pipeline)
            encoder.setFragmentTexture(first, index: 0)
            if let second { encoder.setFragmentTexture(second, index: 1) }
            withUnsafeBytes(of: &uniforms) { bytes in
                if let base = bytes.baseAddress { encoder.setFragmentBytes(base, length: bytes.count, index: 0) }
            }
            encoder.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: 3)
            encoder.endEncoding()
            return true
        }

        /// A clean aperture is in pixels of the picture it came with; on the scaled picture the
        /// same rectangle is `factor` times as large. Left alone when the frame carries none
        /// (the software decoders attach none) or when a scaled figure would not be whole.
        static func scaleCleanAperture(on buffer: CVPixelBuffer, by factor: Float) {
            guard let aperture = CVBufferCopyAttachment(buffer, kCVImageBufferCleanApertureKey, nil) as? [String: Any] else { return }
            var scaled = aperture
            for key in [kCVImageBufferCleanApertureWidthKey, kCVImageBufferCleanApertureHeightKey,
                        kCVImageBufferCleanApertureHorizontalOffsetKey, kCVImageBufferCleanApertureVerticalOffsetKey] {
                guard let number = aperture[key as String] as? NSNumber else { continue }
                scaled[key as String] = NSNumber(value: number.doubleValue * Double(factor))
            }
            CVBufferSetAttachment(buffer, kCVImageBufferCleanApertureKey, scaled as CFDictionary, .shouldPropagate)
        }

        /// Lets go of the session. With frames in flight the session itself lives on until
        /// the GPU has finished the last of them (`FrameInFlight.session`); the backend takes
        /// no more frames from here.
        func end() {
            resources?.flushCaches()
            resources = nil
        }

        fileprivate static func failure(_ code: MetalFXSpatialError.Code, _ message: String) -> SuperResolutionProcessResult {
            .error(code: code.rawValue, domain: MetalFXSpatialError.errorDomain, description: message)
        }

        static func formatName(_ format: MTLPixelFormat) -> String {
            switch format {
            case .bgra8Unorm: return "bgra8Unorm"
            case .rgba8Unorm: return "rgba8Unorm"
            case .rgba16Float: return "rgba16Float"
            default: return "format\(format.rawValue)"
            }
        }

        // MARK: Shaders

        /// Compiled at run time (`MTLDevice.makeLibrary(source:)`) so the package needs no
        /// build-time Metal toolchain and no resource bundle; it happens once per process, in
        /// `start`, off the decode thread.
        static let shaderSource = """
        #include <metal_stdlib>
        using namespace metal;

        struct SRVertexOut {
            float4 position [[position]];
            float2 uv;
        };

        struct SRUniforms {
            float4 m0;
            float4 m1;
            float4 m2;
            float4 offset;
            float4 shift;
        };

        // One triangle that covers the target; uv (0,0) is the top left texel corner.
        vertex SRVertexOut sr_vertex(uint vid [[vertex_id]]) {
            float2 p = float2(float((vid << 1) & 2), float(vid & 2));
            SRVertexOut out;
            out.position = float4(p * 2.0 - 1.0, 0.0, 1.0);
            out.uv = float2(p.x, 1.0 - p.y);
            return out;
        }

        // Y'CbCr planes -> R'G'B'. m0..m2 are the columns for Y', Cb, Cr; shift.xy moves the
        // chroma lookup to where the chroma samples really sit.
        fragment float4 sr_to_rgb(SRVertexOut in [[stage_in]],
                                  texture2d<float> luma [[texture(0)]],
                                  texture2d<float> chroma [[texture(1)]],
                                  constant SRUniforms &u [[buffer(0)]]) {
            constexpr sampler nearestSampler(filter::nearest, address::clamp_to_edge);
            constexpr sampler linearSampler(filter::linear, address::clamp_to_edge);
            float y = luma.sample(nearestSampler, in.uv).r;
            float2 c = chroma.sample(linearSampler, in.uv + u.shift.xy).rg;
            float3 v = float3(y, c.x, c.y) + u.offset.xyz;
            float3 rgb = u.m0.xyz * v.x + u.m1.xyz * v.y + u.m2.xyz * v.z;
            return float4(saturate(rgb), 1.0);
        }

        // R'G'B' -> the luma plane. m0 is the Y' row.
        fragment float4 sr_to_luma(SRVertexOut in [[stage_in]],
                                   texture2d<float> rgb [[texture(0)]],
                                   constant SRUniforms &u [[buffer(0)]]) {
            constexpr sampler nearestSampler(filter::nearest, address::clamp_to_edge);
            float3 c = rgb.sample(nearestSampler, in.uv).rgb;
            return float4(dot(u.m0.xyz, c) + u.offset.x, 0.0, 0.0, 1.0);
        }

        // R'G'B' -> the half-size chroma plane. Two bilinear taps half a luma texel either side
        // of the chroma sample's position: a 1-2-1 filter across for left-sited chroma, a box
        // for centre-sited, and the mean of the two rows down. m1 and m2 are the Cb and Cr rows.
        fragment float4 sr_to_chroma(SRVertexOut in [[stage_in]],
                                     texture2d<float> rgb [[texture(0)]],
                                     constant SRUniforms &u [[buffer(0)]]) {
            constexpr sampler linearSampler(filter::linear, address::clamp_to_edge);
            float2 at = in.uv + u.shift.xy;
            float2 tap = float2(u.shift.z, 0.0);
            float3 c = 0.5 * (rgb.sample(linearSampler, at - tap).rgb + rgb.sample(linearSampler, at + tap).rgb);
            return float4(dot(u.m1.xyz, c) + u.offset.y, dot(u.m2.xyz, c) + u.offset.z, 0.0, 1.0);
        }
        """
    }
#endif
