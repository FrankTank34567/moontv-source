import CoreVideo
import Foundation

// MARK: - Host-facing types

/// What a host asks of the software path's super resolution stage (`LoadOptions.superResolution`).
///
/// `.automatic` is a request, not a promise: the stage runs only where a frame actually passes
/// through the engine's hands (the software route, `VideoRoute.software`), only when VideoToolbox
/// reports a scale factor for the source's exact size, only when the scaled picture still fits the
/// display, and only for as long as the processor keeps up. Everything else, and every failure,
/// is plain playback. The native routes hand decoding and drawing to AVPlayer and never see a
/// frame, so on them the option is answered with an `off` status and nothing more.
public enum SuperResolutionMode: String, Sendable, Equatable, CaseIterable {
    /// Never process a frame. The engine default, so no host that has not asked sees a change.
    case off
    /// Process when the runtime query, the display and the processing budget all allow it.
    case automatic
}

/// What the stage is doing for the current session, published as `$superResolutionStatus`. One
/// value per decision: `on` when frames are being scaled, `off` with a short `reason` token when
/// they are not (setting, route, capability, or a self-disable such as `slow`, `thermal`,
/// `memory`, `display-drops`, `error`). A host logs these; it cannot change them mid-session.
public struct SuperResolutionStatus: Sendable, Equatable {
    public enum State: String, Sendable, Equatable {
        case off
        case on
    }

    public let state: State
    /// The coded source size the decision was made for; 0x0 when no frame has been seen.
    public let sourceWidth: Int
    public let sourceHeight: Int
    /// The scale factor in use, 0 when off.
    public let scaleFactor: Float
    /// The route the session is on, in `VideoRoute.rawValue` spelling.
    public let path: String
    /// Empty when `on`; a short, stable token when `off` (see the stage for the full set).
    public let reason: String
    /// Free text for a report, empty unless the stage has something to add: for `error` and
    /// `start-failed` it names the processor's error domain and code, the source frame's pixel
    /// format, size and IOSurface backing, and the formats the configuration accepts, so one
    /// line from a television says which side refused what.
    public let detail: String
    /// The processor family that is scaling (`on`), or was when the stage turned itself off;
    /// empty when the decision was made before any processor was chosen (`setting`,
    /// `unavailable`, `native-route`). For a host's log only: it is an API name, not words for
    /// a screen.
    public let backend: String

    public init(state: State, sourceWidth: Int, sourceHeight: Int, scaleFactor: Float,
                path: String, reason: String, detail: String = "", backend: String = "") {
        self.state = state
        self.sourceWidth = sourceWidth
        self.sourceHeight = sourceHeight
        self.scaleFactor = scaleFactor
        self.path = path
        self.reason = reason
        self.detail = detail
        self.backend = backend
    }

    static func off(reason: String, path: String, width: Int = 0, height: Int = 0,
                    detail: String = "", backend: String = "") -> SuperResolutionStatus {
        SuperResolutionStatus(state: .off, sourceWidth: width, sourceHeight: height,
                              scaleFactor: 0, path: path, reason: reason, detail: detail, backend: backend)
    }

    static func on(width: Int, height: Int, factor: Float, path: String,
                   backend: String = "") -> SuperResolutionStatus {
        SuperResolutionStatus(state: .on, sourceWidth: width, sourceHeight: height,
                              scaleFactor: factor, path: path, reason: "", backend: backend)
    }
}

// MARK: - Refusal memory

/// Which processor families have refused every attempt on this box, for the life of the process.
///
/// A family lands here when it refused the first frame of a session at every factor the runtime
/// query offered (reason `unusable`). From then on no session in this process starts it again
/// for what the refusal covers, so a later tune goes straight to the next family (or straight to
/// `unusable` when there is none) instead of paying a second of refused start-up to hear the
/// same answer.
///
/// What a refusal covers (`SuperResolutionPolicy.refusalCoversEverySize`): the whole family,
/// while the family has never scaled a frame in this process and its processor did not say the
/// resolution was the reason, which is the box whose scaler is advertised and refuses every
/// frame; one picture size otherwise, which is a box whose scaler runs and turns down a size it
/// listed (Apple's engineers: support is per resolution, and a size can pass the start and be
/// refused when a frame is processed; forum threads 821701 and 805338). So the memory also
/// keeps which families have scaled a frame here.
///
/// There is deliberately no way to remove an entry: a relaunch is the only thing that asks the
/// processor afresh. The stage takes the memory as a parameter so a test can hand in its own;
/// production code uses `process`.
///
/// It also keeps, for a while, which factors a family was slow at on every try of a session
/// (`rememberSlow`). That is a measurement and not a refusal, so unlike a refusal it runs out:
/// an hour the first time, twice as long each time the same factor does it again
/// (`SuperResolutionPolicy.slowRememberedSeconds`).
final class SuperResolutionRefusalMemory: @unchecked Sendable {
    /// The one memory every stage shares unless a test injects another.
    static let process = SuperResolutionRefusalMemory()

    private let lock = NSLock()
    /// Refusals that cover the whole family, by family name.
    private var refusals: [String: String] = [:]
    /// Refusals that cover one picture size, by family name and then "WxH".
    private var sizeRefusals: [String: [String: String]] = [:]
    /// Families that have scaled at least one frame in this process.
    private var scaled: Set<String> = []
    /// Factors a family was slow at on every try of a session, by family name and then "WxH":
    /// until when that is held against the factor, and how many sessions have found it so.
    private struct SlowFactor {
        var factor: Float
        var until: Double
        var times: Int
    }
    private var slowFactors: [String: [String: [SlowFactor]]] = [:]

    init() {}

    /// Records that `backend` was slow at `factor` for this picture size on every try of a
    /// session: the first and each of its retries, by the processor's figure alone
    /// (`SuperResolutionPolicy.slowRetryCoolOffSeconds`). Until it runs out, no session of
    /// this process starts that factor for that size, so the next tune does not pay the same
    /// trials to hear the same answer. Returns how long it is held for from `now` (seconds on
    /// the stage's memory clock, one that runs while the box sleeps, so the hour is an hour of
    /// the evening and not of uptime): `SuperResolutionPolicy.slowRememberedSeconds` the first
    /// time, and twice as long each time the same factor is found slow on every try again.
    @discardableResult
    func rememberSlow(backend: String, width: Int, height: Int, factor: Float, now: Double) -> Double {
        lock.lock(); defer { lock.unlock() }
        let size = "\(width)x\(height)"
        var entries = slowFactors[backend]?[size] ?? []
        let index = entries.firstIndex { abs($0.factor - factor) < 0.001 }
        let times = (index.map { entries[$0].times } ?? 0) + 1
        let held = SuperResolutionPolicy.slowRememberedSeconds(times: times)
        let entry = SlowFactor(factor: factor, until: now + held, times: times)
        if let index { entries[index] = entry } else { entries.append(entry) }
        slowFactors[backend, default: [:]][size] = entries
        return held
    }

    /// The factors of `backend` not to be started for a picture of this size at `now`: those
    /// it was slow at on every try of an earlier session, for as long as that is remembered.
    func slowFactors(for backend: String, width: Int, height: Int, now: Double) -> [Float] {
        lock.lock(); defer { lock.unlock() }
        return (slowFactors[backend]?["\(width)x\(height)"] ?? []).filter { now < $0.until }.map(\.factor)
    }

    /// How long until the first of those factors may be started again, in seconds; nil when
    /// none is held back.
    func slowRemainingSeconds(for backend: String, width: Int, height: Int, now: Double) -> Double? {
        lock.lock(); defer { lock.unlock() }
        return (slowFactors[backend]?["\(width)x\(height)"] ?? []).filter { now < $0.until }.map { $0.until - now }.min()
    }

    /// The same as text for a diagnostic line, every size, sorted: "704x480 2x for 43 min more".
    func slowLevels(for backend: String, now: Double) -> [String] {
        lock.lock(); defer { lock.unlock() }
        var levels: [String] = []
        for (size, entries) in slowFactors[backend] ?? [:] {
            for entry in entries where now < entry.until {
                let minutes = SuperResolutionPolicy.wholeMinutes(entry.until - now)
                levels.append("\(size) \(String(format: "%g", Double(entry.factor)))x for \(minutes) min more")
            }
        }
        return levels.sorted()
    }

    /// What the family's refusal looked like, nil while it has never refused everything.
    func refusal(for backend: String) -> String? {
        lock.lock(); defer { lock.unlock() }
        return refusals[backend]
    }

    /// The refusal that covers a picture of this size: the whole family's, else the one
    /// remembered for the size; nil when the family may be asked about it.
    func refusal(for backend: String, width: Int, height: Int) -> String? {
        lock.lock(); defer { lock.unlock() }
        return refusals[backend] ?? sizeRefusals[backend]?["\(width)x\(height)"]
    }

    /// Records a refusal that covers the whole family. The first report for a family is the one kept.
    func remember(backend: String, detail: String) {
        lock.lock(); defer { lock.unlock() }
        if refusals[backend] == nil { refusals[backend] = detail }
    }

    /// Records a refusal that covers one picture size. The first report for a size is the one kept.
    func remember(backend: String, width: Int, height: Int, detail: String) {
        lock.lock(); defer { lock.unlock() }
        let size = "\(width)x\(height)"
        if sizeRefusals[backend]?[size] == nil { sizeRefusals[backend, default: [:]][size] = detail }
    }

    /// The family scaled a frame: whatever it refuses from here is about that picture, not the box.
    func noteScaled(backend: String) {
        lock.lock(); defer { lock.unlock() }
        scaled.insert(backend)
    }

    func hasScaled(backend: String) -> Bool {
        lock.lock(); defer { lock.unlock() }
        return scaled.contains(backend)
    }

    /// The families refused as a whole, sorted, for a diagnostic line.
    var refusedBackends: [String] {
        lock.lock(); defer { lock.unlock() }
        return refusals.keys.sorted()
    }

    /// The picture sizes ("WxH") remembered against the family alone, sorted, for a diagnostic line.
    func refusedSizes(for backend: String) -> [String] {
        lock.lock(); defer { lock.unlock() }
        return (sizeRefusals[backend] ?? [:]).keys.sorted()
    }
}

// MARK: - Policy (pure)

/// The decisions the stage makes that need no VideoToolbox to make, so they can be tested on any
/// machine. Nothing here is a model list: which factors exist for a size is whatever the runtime
/// query answered, and the display is whatever the host is presenting on. A future box that
/// offers more sizes or more factors is admitted by the same code.
enum SuperResolutionPolicy {

    /// The largest offered factor whose scaled picture still fits the display in both directions.
    ///
    /// Larger than the display is wasted: tvOS would scale it straight back down, and the frame
    /// would have cost the most it could cost. Among the factors that fit, the largest is taken
    /// because the point of the stage is the sharpest picture the box can deliver, and the
    /// watchdog, not a guess here, decides whether the box can afford it.
    ///
    /// Returns nil when no factor fits: a source that already fills the display gets nothing,
    /// which is the honest answer for 1080p on a 1080p set and for anything the query answered
    /// with an empty list.
    ///
    /// A factor that is not finite is passed over, and so is one whose scaled size met the
    /// bound `wholeNumber` puts on every size (`largestWholeNumber`): that size is the bound's
    /// and not the picture's, and a display reported as larger than any display, which is
    /// clamped to the same bound, would otherwise be "fitted" by it.
    static func chooseFactor(
        sourceWidth: Int, sourceHeight: Int,
        supportedFactors: [Float],
        displayWidth: Int, displayHeight: Int
    ) -> Float? {
        guard sourceWidth > 0, sourceHeight > 0, displayWidth > 0, displayHeight > 0 else { return nil }
        return supportedFactors
            .filter { $0.isFinite && $0 > 1 }
            .filter { factor in
                let out = scaledSize(width: sourceWidth, height: sourceHeight, factor: factor)
                guard out.width < largestWholeNumber, out.height < largestWholeNumber else { return false }
                return out.width <= displayWidth && out.height <= displayHeight
            }
            .max()
    }

    /// The factor to try after `tried` were refused on the first frame of a session: the largest
    /// remaining factor whose output still fits the display, or nil when every offered factor
    /// has been tried. Same rule as `chooseFactor`, minus what the processor already said no to.
    static func nextFactor(
        sourceWidth: Int, sourceHeight: Int,
        supportedFactors: [Float], tried: [Float],
        displayWidth: Int, displayHeight: Int
    ) -> Float? {
        let remaining = supportedFactors.filter { candidate in
            !tried.contains { abs($0 - candidate) < 0.001 }
        }
        return chooseFactor(sourceWidth: sourceWidth, sourceHeight: sourceHeight,
                            supportedFactors: remaining,
                            displayWidth: displayWidth, displayHeight: displayHeight)
    }

    /// The factor to step down to when the session at `current` could not keep up (`slow`): the
    /// largest offered factor BELOW it whose output still fits the display and that the
    /// processor has not already refused, or nil when there is none and the stage is off.
    ///
    /// Half the pixels is about half the work, so a box that misses the budget at 2x by a
    /// little holds it at 1.5x with room, and a picture sharpened a little less is still the
    /// feature; off is for a box that cannot do either. Never a larger factor: one can still
    /// be on offer when the memory rule chose `current` over it, and a session too slow at
    /// this size is not helped by more pixels.
    static func stepDownFactor(
        current: Float,
        sourceWidth: Int, sourceHeight: Int,
        supportedFactors: [Float], tried: [Float],
        displayWidth: Int, displayHeight: Int
    ) -> Float? {
        nextFactor(sourceWidth: sourceWidth, sourceHeight: sourceHeight,
                   supportedFactors: supportedFactors.filter { $0 < current - 0.001 }, tried: tried,
                   displayWidth: displayWidth, displayHeight: displayHeight)
    }

    // MARK: Backends

    /// One processor family as the choice sees it.
    struct BackendCandidate: Equatable {
        var name: String
        /// The runtime answer to "does this device have it at all".
        var isAvailable: Bool
        /// It refused every attempt earlier in this process (`SuperResolutionRefusalMemory`).
        var isRememberedUnusable: Bool
        /// Its session failed to start earlier in this playback session.
        var failedThisSession: Bool = false
        /// It was judged slow at this picture size in this playback session, after its one
        /// step down a factor.
        var slowAtThisSize: Bool = false
    }

    /// The families to try, as indices into `candidates`, in the order they are tried: the order
    /// given, minus every family the device does not have, every one that refused everything
    /// earlier in this process, every one whose session already failed to start in this
    /// playback session, and every one that could not keep up with this picture size in it.
    /// The first index is the family a new session is built from; an empty answer means
    /// nothing is left to ask.
    static func backendOrder(_ candidates: [BackendCandidate]) -> [Int] {
        candidates.indices.filter {
            candidates[$0].isAvailable && !candidates[$0].isRememberedUnusable
                && !candidates[$0].failedThisSession && !candidates[$0].slowAtThisSize
        }
    }

    /// Whether a family's refusal of a session's first frame at every factor is held against
    /// the whole family (true) or against that picture size alone.
    ///
    /// The whole family only when nothing says otherwise: it has never scaled a frame in this
    /// process, and its processor did not name the resolution as the reason. That is the box
    /// these rules were written on, whose scaler is advertised and refuses every frame with a
    /// generic error, and for it one refused start-up an app session is enough. A family that
    /// has scaled a frame here demonstrably runs on this box, so a later refusal is about the
    /// picture it was handed; and a processor that says "unsupported resolution" has said so
    /// itself. Either way the family keeps every other size.
    static func refusalCoversEverySize(hasScaledHere: Bool, refusalNamesTheSize: Bool) -> Bool {
        !hasScaledHere && !refusalNamesTheSize
    }

    // MARK: Spatial scaler (MetalFX)

    /// The factors the spatial scaler family may be asked for, and the picture sizes it is asked
    /// about. MetalFX's spatial scaler has no runtime query for factors (it scales any size to
    /// any size), so the envelope is stated here, and it is the one VideoToolbox's scaler
    /// declared on the box this fallback exists for (Apple TV 4K A12, 2026-09-25: input up to
    /// 1280 pixels, 720x480 and 704x480 at 1.5 and 2, 1280x720 at 1.5, nothing for 1080 lines):
    /// a source no larger than 1280x720 and an output no larger than 1920x1080. That keeps the
    /// work per frame, the pool and the two intermediate textures inside what an A12-class
    /// GPU does at field rate next to the deinterlacer; a source that is already full HD gains
    /// little from a spatial scaler and costs four times the pixels. A rule by size, not by
    /// channel or device: any site's SD and 720p pictures are admitted by it.
    static let spatialScalerFactorSet: [Float] = [1.5, 2]
    static let spatialScalerMinimumSide = 96
    static let spatialScalerMaximumInput = (width: 1280, height: 720)
    static let spatialScalerMaximumOutput = (width: 1920, height: 1080)

    /// The factors the spatial scaler family offers for a source size, smallest first. Empty for
    /// a size outside the envelope, and for any size or product that is not whole and even in
    /// both directions (a 4:2:0 picture has half-size chroma planes).
    static func spatialScalerFactors(width: Int, height: Int) -> [Float] {
        guard width >= spatialScalerMinimumSide, height >= spatialScalerMinimumSide,
              width <= spatialScalerMaximumInput.width, height <= spatialScalerMaximumInput.height,
              width % 2 == 0, height % 2 == 0 else { return [] }
        return spatialScalerFactorSet.filter { factor in
            let exactWidth = Float(width) * factor
            let exactHeight = Float(height) * factor
            guard exactWidth == exactWidth.rounded(), exactHeight == exactHeight.rounded() else { return false }
            let out = scaledSize(width: width, height: height, factor: factor)
            return out.width % 2 == 0 && out.height % 2 == 0
                && out.width <= spatialScalerMaximumOutput.width && out.height <= spatialScalerMaximumOutput.height
        }
    }

    /// What a spatial scaler session holds beyond the two pools `poolBytes` charges: one
    /// 8-bit R'G'B' texture at the source size and one at the scaled size, four bytes a pixel.
    static func spatialScalerWorkingBytes(width: Int, height: Int, factor: Float) -> Int64 {
        let out = scaledSize(width: width, height: height, factor: factor)
        return byteCount(4 * (Double(width) * Double(height) + Double(out.width) * Double(out.height)))
    }

    // MARK: Colour

    /// How a frame's Y'CbCr samples are encoded: the matrix and the code range. The spatial
    /// scaler works on R'G'B', so a frame is converted on the way in and back on the way out
    /// with the same encoding; the two are exact inverses, and a colour that is flat in the
    /// source comes back as the code values it went in with.
    struct YCbCrEncoding: Equatable {
        enum Matrix: Equatable {
            case bt601, bt709, smpte240, bt2020

            /// The luma weights of red and blue (green is the rest).
            var weights: (kr: Double, kb: Double) {
                switch self {
                case .bt601: return (0.299, 0.114)
                case .bt709: return (0.2126, 0.0722)
                case .smpte240: return (0.212, 0.087)
                case .bt2020: return (0.2627, 0.0593)
                }
            }
        }

        var matrix: Matrix
        var fullRange: Bool

        /// Scale and zero point of the 8-bit code values, as fractions of 255: video range puts
        /// luma on 16...235 and chroma on 16...240 around 128, full range uses all of 0...255.
        private var range: (lumaScale: Double, chromaScale: Double, lumaZero: Double, chromaZero: Double) {
            fullRange ? (1, 1, 0, 128.0 / 255) : (219.0 / 255, 224.0 / 255, 16.0 / 255, 128.0 / 255)
        }

        /// R'G'B' from normalized samples: `rgb = columns * (ycbcr + offset)`, the three columns
        /// multiplying Y', Cb and Cr.
        var toRGB: (columns: [SIMD3<Float>], offset: SIMD3<Float>) {
            let (kr, kb) = matrix.weights
            let kg = 1 - kr - kb
            let r = range
            let y = 1 / r.lumaScale
            let c = 1 / r.chromaScale
            let columns = [
                SIMD3<Float>(Float(y), Float(y), Float(y)),
                SIMD3<Float>(0, Float(-2 * kb * (1 - kb) / kg * c), Float(2 * (1 - kb) * c)),
                SIMD3<Float>(Float(2 * (1 - kr) * c), Float(-2 * kr * (1 - kr) / kg * c), 0),
            ]
            return (columns, SIMD3<Float>(Float(-r.lumaZero), Float(-r.chromaZero), Float(-r.chromaZero)))
        }

        /// Normalized samples from R'G'B': `ycbcr[i] = dot(rows[i], rgb) + offset[i]`.
        var fromRGB: (rows: [SIMD3<Float>], offset: SIMD3<Float>) {
            let (kr, kb) = matrix.weights
            let kg = 1 - kr - kb
            let r = range
            let cb = r.chromaScale / (2 * (1 - kb))
            let cr = r.chromaScale / (2 * (1 - kr))
            let rows = [
                SIMD3<Float>(Float(kr * r.lumaScale), Float(kg * r.lumaScale), Float(kb * r.lumaScale)),
                SIMD3<Float>(Float(-kr * cb), Float(-kg * cb), Float((1 - kb) * cb)),
                SIMD3<Float>(Float((1 - kr) * cr), Float(-kg * cr), Float(-kb * cr)),
            ]
            return (rows, SIMD3<Float>(Float(r.lumaZero), Float(r.chromaZero), Float(r.chromaZero)))
        }
    }

    /// The encoding of a frame: the matrix its own attachment names when it names one this code
    /// knows, otherwise the one its height implies (`colourStandard`: ITU-R 601 to 576 lines,
    /// 709 above), and the range its pixel format states.
    static func ycbcrEncoding(matrixAttachment: String?, pixelFormat: OSType, height: Int) -> YCbCrEncoding {
        let matrix: YCbCrEncoding.Matrix
        if matrixAttachment == (kCVImageBufferYCbCrMatrix_ITU_R_601_4 as String) {
            matrix = .bt601
        } else if matrixAttachment == (kCVImageBufferYCbCrMatrix_ITU_R_709_2 as String) {
            matrix = .bt709
        } else if matrixAttachment == (kCVImageBufferYCbCrMatrix_SMPTE_240M_1995 as String) {
            matrix = .smpte240
        } else if matrixAttachment == (kCVImageBufferYCbCrMatrix_ITU_R_2020 as String) {
            matrix = .bt2020
        } else {
            matrix = colourStandard(forHeight: height) == .hd ? .bt709 : .bt601
        }
        let fullRange = pixelFormat == kCVPixelFormatType_420YpCbCr8BiPlanarFullRange
            || pixelFormat == kCVPixelFormatType_420YpCbCr8PlanarFullRange
        return YCbCrEncoding(matrix: matrix, fullRange: fullRange)
    }

    /// Whether a frame's transfer function attachment says HDR (PQ, which HDR10, HDR10+ and
    /// Dolby Vision's base layers use, or HLG). Such a picture is never scaled: its code values
    /// are not the gamma-encoded video a scaler's perceptual mode expects, its metadata describes
    /// the picture as mastered, and the display is in an HDR mode the stage has no business in.
    static func isHDRTransfer(_ transfer: String?) -> Bool {
        guard let transfer else { return false }
        return transfer == (kCVImageBufferTransferFunction_SMPTE_ST_2084_PQ as String)
            || transfer == (kCVImageBufferTransferFunction_ITU_R_2100_HLG as String)
    }

    // MARK: Memory (review 2026-11-07, E-2)

    /// The most destination buffers the processor's pool hands out at once, and the most conforming
    /// source copies. Both pools are IOSurface memory charged to the process the moment they are
    /// allocated, so their size is decided here, before the session starts.
    ///
    /// A scaled frame is out of the pool for as long as anything after the stage holds it: one in
    /// flight, four in the renderer's reorder buffer, eight in the display queue before it reports
    /// not ready, one on screen. That is fourteen, and the demux loop asks the queue once per
    /// PACKET, so the second field of a deinterlaced packet (and a repeated third) goes in on top:
    /// fifteen, sixteen. Twelve, the first figure, was never met by a display queue because the
    /// VideoToolbox family never produced a frame on the Apple TV; with MetalFX it refused two
    /// frames in every fourteen on a 480i channel and the stage turned itself off (`slow`) within
    /// a second of coming on (review 2026-11-10; Mac probe of the display layer: 12 refuses 14 %
    /// at two frames a packet, 14 none at two and 11 % at three, 16 none at either). Twenty leaves
    /// four spare for a queue one or two deeper than the one measured. `poolBytes` charges the
    /// whole figure: SD at 2x about 41 MiB, 720p at 1.5x about 65 MiB.
    static let destinationPoolLimit = 20
    static let sourceConformPoolLimit = 4

    /// The most frames the stage holds for a processor that takes a frame without being waited
    /// for (`SuperResolutionBackend.submit`), once a call has returned: two. A deinterlaced
    /// packet is two frames handed over a few milliseconds apart and then nothing for a frame
    /// period, so with two the decode thread hands over both fields and goes back to its
    /// packets while the GPU works through them, and with one it would wait for the first
    /// field's GPU time on every packet. More than two buys nothing: a GPU that is behind by
    /// more than a packet is not keeping up, and the wait for the oldest is how that shows.
    /// The frames held are destination buffers out of the pool: two here instead of the one
    /// "in flight" `destinationPoolLimit` was counted with, which its four spare cover.
    static let maxFramesInFlight = 2

    /// The pool may take at most this share of what the process may still dirty
    /// (`os_proc_available_memory`), and must leave at least `poolFloorBytes` after it: a 4K pool
    /// is 150 to 300 MB, and on an Apple TV that is the difference between a warning and a kill.
    static let poolShareOfAvailable: Double = 0.25
    static let poolFloorBytes: Int64 = 256 << 20

    /// Bytes per pixel of a CoreVideo pixel format as the pools allocate it; unknown formats are
    /// charged at four, the most any supported format costs.
    static func bytesPerPixel(pixelFormat: OSType) -> Double {
        switch pixelFormat {
        case kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange, kCVPixelFormatType_420YpCbCr8BiPlanarFullRange,
             kCVPixelFormatType_420YpCbCr8Planar, kCVPixelFormatType_420YpCbCr8PlanarFullRange:
            return 1.5
        case kCVPixelFormatType_420YpCbCr10BiPlanarVideoRange, kCVPixelFormatType_420YpCbCr10BiPlanarFullRange:
            return 3
        case kCVPixelFormatType_422YpCbCr8BiPlanarVideoRange, kCVPixelFormatType_422YpCbCr8BiPlanarFullRange,
             kCVPixelFormatType_422YpCbCr8:
            return 2
        case kCVPixelFormatType_422YpCbCr10BiPlanarVideoRange, kCVPixelFormatType_422YpCbCr10BiPlanarFullRange,
             kCVPixelFormatType_444YpCbCr8BiPlanarVideoRange, kCVPixelFormatType_444YpCbCr8BiPlanarFullRange:
            return 4
        default:
            return 4
        }
    }

    /// What one session's pools cost for `factor` over a source of this size and format: the
    /// destination pool at the scaled size plus the conforming-copy pool at the source size.
    ///
    /// The arithmetic is done in floating point and clamped (`byteCount`): a size or a factor
    /// that is nonsense is charged as more than any box has, which the memory rule turns
    /// down, where converting the product to an Int64 was a trap.
    static func poolBytes(sourceWidth: Int, sourceHeight: Int, factor: Float, pixelFormat: OSType) -> Int64 {
        let out = scaledSize(width: sourceWidth, height: sourceHeight, factor: factor)
        let perPixel = bytesPerPixel(pixelFormat: pixelFormat)
        let destination = Double(out.width) * Double(out.height) * perPixel * Double(destinationPoolLimit)
        let source = Double(sourceWidth) * Double(sourceHeight) * perPixel * Double(sourceConformPoolLimit)
        return byteCount(destination + source)
    }

    /// A count of bytes from arithmetic the stage cannot vouch for: rounded up, nothing for
    /// less than nothing, and `Int64.max` for anything an Int64 does not hold, which includes
    /// a figure that is not a number (a charge nobody can state is not one to wave through).
    static func byteCount(_ value: Double) -> Int64 {
        guard !value.isNaN, value < 0x1p63 else { return .max }
        guard value > 0 else { return 0 }
        return Int64(value.rounded(.up))
    }

    /// Two charges added up, for the memory rule: never less than the first (a family's own
    /// figure cannot make a session cheaper than its pools) and never wrapped.
    static func totalBytes(_ pools: Int64, _ working: Int64) -> Int64 {
        let (sum, overflowed) = pools.addingReportingOverflow(max(0, working))
        return overflowed ? .max : sum
    }

    /// Whether a pool of `poolBytes` may be allocated with `availableBytes` still dirtiable. nil is a
    /// platform with no figure (macOS), which is never refused.
    static func poolFits(poolBytes: Int64, availableBytes: UInt64?) -> Bool {
        guard let available = availableBytes else { return true }
        let avail = Int64(clamping: available)
        guard Double(poolBytes) <= Double(avail) * poolShareOfAvailable else { return false }
        return avail - poolBytes >= poolFloorBytes
    }

    /// The colour standard a broadcast picture of this height is in when its stream declared
    /// none (the decoder attaches colour only from the bitstream, and North American MPEG-2
    /// subchannels rarely say). 480 lines and under is NTSC (SMPTE C primaries, ITU-R 601
    /// matrix), up to 576 is PAL (EBU 3213 primaries, 601), above that ITU-R 709 throughout.
    enum ColourStandard: Equatable {
        case ntsc, pal, hd
    }

    static func colourStandard(forHeight height: Int) -> ColourStandard {
        if height <= 480 { return .ntsc }
        if height <= 576 { return .pal }
        return .hd
    }

    /// The scaled size, rounded to whole pixels. Rounded rather than truncated so 1.5 x 480 is 720,
    /// not 719; for the factors VideoToolbox offers on broadcast sizes the products are whole anyway.
    static func scaledSize(width: Int, height: Int, factor: Float) -> (width: Int, height: Int) {
        (wholeNumber(Double(Float(width) * factor)), wholeNumber(Double(Float(height) * factor)))
    }

    /// A whole number from a figure the stage cannot vouch for: the nearest one (or the next
    /// one up or down, by `rule`), nothing for a figure that is not a number, and never more
    /// than `Int32.max` either way.
    ///
    /// `Int(_:)` traps on NaN, on infinity and on a value too large for an Int, and that is
    /// the process gone. What the stage turns into whole numbers comes from outside it: how
    /// far a clock moved, a frame period, the display's size, the factors a processor lists.
    /// Every such conversion in the stage and in this policy goes through here, so a figure
    /// that is nonsense costs a line in the log or a second not judged, never the app.
    static func wholeNumber(_ value: Double, rounding rule: FloatingPointRoundingRule = .toNearestOrAwayFromZero) -> Int {
        guard !value.isNaN else { return 0 }
        let limit = Double(largestWholeNumber)
        return Int(min(limit, max(-limit, value.rounded(rule))))
    }

    /// The bound `wholeNumber` puts on every figure. A size that reads exactly this is the
    /// bound speaking, not a size (`chooseFactor`).
    static let largestWholeNumber = Int(Int32.max)

    /// The part of one frame period the stage may keep the decode thread for a frame, on
    /// average: half. The thread hands the frame to the processor between the decoder and the
    /// display queue, and decode, deinterlace and the enqueue share the period with it, so a
    /// stage that keeps the thread for more than half of its time leaves the rest less than it
    /// needs on the channels this is for (MPEG-2 at field rate). For a processor that is waited
    /// for, the thread's time is the whole of the frame's processing; for one that takes the
    /// frame and returns, it is the hand-over and any wait for a frame the GPU is late with,
    /// and that wait is how frames stacking up in flight show (`SuperResolutionWatchdog`).
    static let budgetShareOfFramePeriod: Double = 0.5

    /// The part of one frame period the processor itself may take for a frame, at the median
    /// (`SuperResolutionWatchdog` says over how long): 0.6.
    ///
    /// A frame in flight has the whole period to itself as far as the decode thread goes, so
    /// the GPU's line is not the thread's. What it must leave is room for the two other things
    /// that draw on the same GPU every period: the hardware deinterlacer's field and the
    /// compositor's frame at the display's size. Four tenths of a period (6.7 ms at 59.94) is
    /// that room, with some to spare for the box's cooling.
    ///
    /// Why the median and not a high percentile: the figure is the time between the GPU
    /// starting and finishing the frame's commands, so it includes whatever else the GPU did in
    /// between, and on a television those interruptions make the slowest frames in twenty
    /// about twice the typical one without any frame being late (Apple TV 4K A12, tvOS 27.2,
    /// 2026-11-10, MPEG-2 704x480 deinterlaced to 59.94: 1.5x ran at p50 6.9 ms and p95
    /// 11.6 ms with the display dropping nothing, the clock at 1.00 and 58 to 60 frames
    /// delivered a second, and was turned off by a p95 rule against half a period). The
    /// median is what the frame typically costs, which is what the GPU has to find room for
    /// sixty times a second; a spike is absorbed by the frames in flight and the display
    /// queue, and if it is not, the thread's figure and the display's own counters say so.
    ///
    /// Where the line sits against that box: 10.0 ms at 59.94. SD at 2x measured 8.7 ms
    /// (inside it by 13 percent), SD at 1.5x 6.9 ms, and 1280x720 at 1.5x 12.1 to 12.9 ms
    /// (over it by a fifth: three quarters of every period on the scaler alone, next to a
    /// software decode of 720p at 59.94).
    static let processorShareOfFramePeriod: Double = 0.6

    /// The frame period assumed until the stream has shown its own: 59.94 frames a second, the
    /// strictest cadence broadcast uses and the one every deinterlaced field-rate channel runs at.
    /// Assuming the fastest is the conservative choice: a slower stream gets a larger budget as soon
    /// as two timestamps have been seen, never a smaller one.
    static let assumedFramePeriodSeconds: Double = 1.0 / 59.94

    /// The decode thread's budget for a frame, in seconds, for a measured frame period or the
    /// assumed one (`budgetShareOfFramePeriod`).
    static func frameBudgetSeconds(framePeriod: Double?) -> Double {
        let period = framePeriod.flatMap { $0.isFinite && $0 > 0 ? $0 : nil } ?? assumedFramePeriodSeconds
        return period * budgetShareOfFramePeriod
    }

    /// The processor's line for a frame, in seconds, for a measured frame period or the
    /// assumed one (`processorShareOfFramePeriod`).
    static func processorLineSeconds(framePeriod: Double?) -> Double {
        let period = framePeriod.flatMap { $0.isFinite && $0 > 0 ? $0 : nil } ?? assumedFramePeriodSeconds
        return period * processorShareOfFramePeriod
    }

    /// What one frame added to a processor's work, when frames are in flight on one queue that
    /// finishes them in the order it was given them: the time from the frame ahead of it
    /// finishing to its own finish, or from its own start when the processor was idle before it.
    ///
    /// A GPU starts on a frame's commands while it is still finishing the frame ahead, so the
    /// span between a frame's own start and end covers part of that frame's work too. Measured
    /// on a Mac (704x480 at 2x, 2026-11-10): a frame on its own 1.08 ms, the second of two
    /// handed over back to back 1.67 to 1.87 ms at the median and up to 2.09 ms. A deinterlaced
    /// packet is two fields a moment apart, so every second field read up to twice what it
    /// cost. The watchdog judges what a frame costs; this is that figure.
    ///
    /// `previousEnd` is when the frame answered before this one finished (0 before any). When
    /// it does not lie inside this frame's span (the processor was idle, or the answers came
    /// out of order) the span stands as it is: never less than nothing.
    static func ownProcessingSeconds(start: Double, end: Double, previousEnd: Double) -> Double {
        guard previousEnd > start, previousEnd < end else { return end - start }
        return end - previousEnd
    }

    // MARK: Trying a factor again

    /// How long a factor that was slow by the processor's figure alone is left before it is
    /// tried again: 30 s after the first such verdict, 60 s after the second, 120 s after the
    /// third. A fourth is the end of it for the session.
    ///
    /// The processor's figure is the time between the GPU starting and finishing a frame's
    /// commands, so it includes whatever else the GPU did in between. Something else that
    /// wants the GPU for a few seconds (a second picture decoding beside the first, a menu
    /// drawn over the video) raises every frame's figure together, and a verdict reached
    /// on that figure alone, with the decode thread never kept waiting and every frame
    /// delivered, says the GPU was busy, not that the box is too slow. So the session steps
    /// down or goes off as for any slow, and what it stepped away from is tried again when
    /// the spell has had time to pass. A box that is slow every time uses the three up, in
    /// three and a half minutes, and is then left alone; each try costs it a second or two
    /// of frames over their line and nothing of the decode thread's time, which is the
    /// measure that would have ended the retries at once (`SuperResolutionSlowRetries`).
    static let slowRetryCoolOffSeconds: [Double] = [30, 60, 120]

    /// Whether a slow verdict is one the stage answers by trying the factor again later: it
    /// came from the processor's own figure and from nothing else.
    ///
    /// - The processor's tally reached it (`Trip.slow`), not the decode thread's time, refused
    ///   buffers or delivery: those say the picture itself was late, and a factor that made
    ///   the picture late is not tried again in the session.
    /// - The processor's figure was measured apart from the decode thread's (a processor whose
    ///   frames are in flight). A processor that is waited for has one figure, and it is the
    ///   decode thread's own time: over its line on that figure, the thread was kept.
    /// - No delivery verdict was standing beside it, and no frame in the window was refused a
    ///   buffer (a refused frame is counted over the line without the GPU having said so).
    static func slowIsTheProcessorsAlone(_ trip: SuperResolutionWatchdog.Trip, processorMeasuredApart: Bool,
                                         deliveryVerdictStanding: Bool, buffersRefusedInWindow: Int) -> Bool {
        guard case .slow = trip else { return false }
        return processorMeasuredApart && !deliveryVerdictStanding && buffersRefusedInWindow == 0
    }

    /// A slow verdict by the processor's figure alone is counted against its factor only when
    /// it came within this long of the warm-up of the try it belongs to. A try is the session
    /// that came on for a picture size, or the one a retry started, and the step down or
    /// hand-over it leads to is part of it, counted from the same warm-up. Every box measured
    /// or simulated that is over its line for good is stopped inside 35 s of coming on, on every
    /// try: every frame over the line in a second and a half, seven frames in eight (720p on the
    /// A12) in 2.4 s, five in eight in about 12 s, and a box slow at both factors in about four
    /// seconds for the pair. A verdict that came later was reached by something that began
    /// after the factor had kept up, which is a spell: it is answered with the first cool-off,
    /// and what was counted against the factor before it is forgiven.
    ///
    /// So a factor is given up for the session, and remembered beyond it, only when it was
    /// slow within this long on four tries running (`SuperResolutionSlowRetries`). Why so
    /// short: a spell comes whenever it comes, and what keeps it from being counted is how
    /// rarely it lands this soon after a try. With a spell of fifteen seconds every one to four
    /// minutes (the guide's preview opened again and again), modelled for two hours 300 times
    /// (`.scratch/spell/spellsim2.py` on the machine that did this work), a window of 35 s gave
    /// nothing up in any of them (nor with spells of thirty seconds), 40 s gave 2x up in two,
    /// and 60 s in 45. Measured from each session's own warm-up instead of the try's, the 1.5x
    /// session that a 2x verdict starts inside the same spell is slow within seconds every
    /// time, and 1.5x was given up in 18 of 200 even at 35 s.
    static let slowVerdictCountsWithinSeconds: Double = 35

    /// Whether a slow verdict by the processor's figure alone, `secondsIntoTry` after the warm-up
    /// of its try, is counted against its factor (`slowVerdictCountsWithinSeconds`). A figure that
    /// is not a number is not counted: nothing is given up on a time nobody knows.
    static func slowVerdictCounts(secondsIntoTry: Double) -> Bool {
        secondsIntoTry <= slowVerdictCountsWithinSeconds
    }

    /// How long a factor that was slow on every try of a session (the first and each of its
    /// retries) is not started again for that picture size, in sessions of this process: an
    /// hour the first time, and twice as long each time the same factor is found so again,
    /// up to a day (`SuperResolutionRefusalMemory.rememberSlow`).
    ///
    /// Without it every tune of a channel that is over its line for good pays the trials
    /// again: on the Apple TV 4K's A12, four stretches of three seconds of 1280x720 scaled
    /// and then not, in the first three and a half minutes of every 720p tune. With it held
    /// for the whole app session, one long spell (four minutes of something else on the GPU)
    /// would cost a healthy factor until the next launch. An hour, doubling, is the box that
    /// is too slow asked rarely and then hardly at all, and the box that met a long spell
    /// asked again the same evening.
    static func slowRememberedSeconds(times: Int) -> Double {
        let doublings = min(max(times, 1) - 1, 16)
        return min(slowRememberedFirstSeconds * Double(1 << doublings), slowRememberedMostSeconds)
    }
    static let slowRememberedFirstSeconds: Double = 3600
    static let slowRememberedMostSeconds: Double = 86400

    /// A stretch of time in whole minutes for a line: the nearest, and never less than one.
    static func wholeMinutes(_ seconds: Double) -> Int {
        max(1, wholeNumber(seconds / 60))
    }

    /// A factor is not tried again within this long of a second in which the display dropped
    /// a frame: whatever is making the display late is still going on, and a trial begun in
    /// the middle of it would be judged by it.
    static let slowRetryQuietSeconds: Double = 5

    /// A frame period is believed when it lies between 240 and 10 frames a second; anything else is
    /// a timestamp discontinuity (a seek, a wrap, a duplicate) and is ignored.
    static func plausibleFramePeriod(_ seconds: Double) -> Bool {
        seconds.isFinite && seconds >= 1.0 / 240.0 && seconds <= 0.1
    }

    /// What a source frame looks like to the processor's contract, read off a `CVPixelBuffer` by
    /// the stage and compared here without CoreVideo, so a test can hand in any shape.
    struct SourceShape: Equatable {
        var pixelFormat: OSType
        var width: Int
        var height: Int
        var isIOSurfaceBacked: Bool
        /// Left, right, top, bottom, as `CVPixelBufferGetExtendedPixels` reports them.
        var extendedPixels: [Int]
    }

    /// Why a decoded frame does not satisfy `sourcePixelBufferAttributes`, or nil when it does.
    ///
    /// Apple's contract for the low-latency scaler (VTFrameProcessorFrame.h, the configuration's
    /// `sourcePixelBufferAttributes`) is: IOSurface-backed, one of `frameSupportedPixelFormats`,
    /// exactly the configured width and height, and, as read from the configuration on macOS 27
    /// (2026-09-25), `ExtendedPixelsRight = 0` and `ExtendedPixelsBottom = 0`. A frame that fails
    /// any of these is copied into a conforming buffer before it is offered, rather than offered
    /// and refused. Tokens: `pixfmt`, `size`, `no-iosurface`, `padding`.
    static func sourceMismatch(_ shape: SourceShape, acceptedFormats: [OSType],
                               requiredWidth: Int, requiredHeight: Int,
                               requiredExtendedPixels: [Int]? = nil) -> String? {
        if !shape.isIOSurfaceBacked { return "no-iosurface" }
        if !acceptedFormats.isEmpty, !acceptedFormats.contains(shape.pixelFormat) { return "pixfmt" }
        if shape.width != requiredWidth || shape.height != requiredHeight { return "size" }
        if let required = requiredExtendedPixels {
            // Only the sides the contract names are compared; a nil in the caller's list means
            // the attributes did not mention that side.
            for (have, want) in zip(shape.extendedPixels, required) where want >= 0 && have != want {
                return "padding"
            }
        }
        return nil
    }

    /// Thermal states at which the stage stops for the rest of the session. `.serious` is where
    /// Apple's guidance is to reduce work rather than wait for `.critical`, and a lean-back viewer
    /// would rather lose a little sharpness than gain a stutter or a hot box.
    static func thermalStateStopsProcessing(_ state: ProcessInfo.ThermalState) -> Bool {
        switch state {
        case .serious, .critical: return true
        case .nominal, .fair: return false
        @unknown default: return true
        }
    }
}

// MARK: - Over the line, as a running tally (pure)

/// Frames that cost the processor more than its line, counted against frames that did not: a
/// frame over the line adds one, a frame inside it takes `insideWeight` off, and the tally
/// never goes below nothing. `note` answers true when it has passed `limit`.
///
/// With one off for a frame inside the line, the tally climbs only while more than half of
/// the frames are over it, which is the median being over the line, and how fast it climbs is
/// how far over half they are: every frame over reaches a limit of 180 in 181 frames, seven
/// in eight in about 240, and two in five never, because each frame inside the line pays
/// back one over it and the tally keeps returning to nothing. With two off, it climbs only
/// while more than two frames in three are over.
///
/// Why a tally and not a count over the last so many frames. The first rule of 2026-11-10
/// evening counted the last thirty and called more than fifteen over the line slow. The
/// television's own frames at 2x (GPU p50 8.7 ms, four in ten over the 10.0 ms line) do that
/// by chance within a second or two when they arrive in any order but a fixed cycle, and at
/// 1.5x (two in ten over) within the hour (review 2026-11-10: 300 of 300 and 277 of 300
/// sessions through the watchdog). A window long enough not to do it is slow to stop a box
/// that is over the line on every frame: a count over 120 frames stops that box after 61,
/// and still takes the 2x frames for slow about once every half minute; a tally with a limit
/// of 60 stops the same box after the same 61 frames and has not taken them for slow in
/// 3000 simulated hours. A count asks how many of a fixed stretch were over the line, and a
/// stretch is over half by luck often; the tally asks whether the frames over the line have
/// kept ahead of the frames inside it, and luck does not keep ahead.
///
/// The limits are where they are because slow frames do not arrive one at a time: whatever
/// else the GPU is doing lasts for several frames. With the 2x frames held four at a time
/// (two deinterlaced packets), a limit of 60 is passed by chance several times an hour with
/// one off and about once in forty hours with three off; 180 with one off and 90 with two
/// off were not passed in 3000 simulated hours. Held eight at a time, the 2x frames pass
/// one or the other about once an hour (a step down to 1.5x), and the 1.5x frames did not
/// in 3000 hours. Nothing that counts frames over the line can stop the every-frame box
/// sooner and still leave the 2x frames alone: a session in which two frames in five are
/// over the line, four at a time, has every frame of a whole second over it about once in
/// thirty hours (0.4 to the fifteenth, at 32,400 chances an hour).
struct SuperResolutionOverLineTally: Equatable {
    /// What a frame inside the line takes off; a frame over it adds one.
    let insideWeight: Int
    /// The lead that is too much.
    let limit: Int
    /// Frames over the line, less `insideWeight` for each frame inside it, since the tally
    /// last stood at nothing.
    private(set) var lead = 0
    /// The frames counted since it last stood at nothing, and how many of them were over.
    private(set) var frames = 0
    private(set) var over = 0

    /// Counts one frame; true when the lead has passed the limit.
    mutating func note(over isOver: Bool) -> Bool {
        if isOver {
            lead += 1
            frames += 1
            over += 1
        } else if lead > insideWeight {
            lead -= insideWeight
            frames += 1
        } else {
            lead = 0
            frames = 0
            over = 0
        }
        return lead > limit
    }
}

// MARK: - Trying again, counted (pure)

/// How often each level (a family at a factor, for one picture size) has been slow by the
/// processor's figure alone soon after its try came on, and what the next such verdict is
/// answered with: a cool-off of 30, 60 and then 120 seconds
/// (`SuperResolutionPolicy.slowRetryCoolOffSeconds`), and after those nothing: the level is
/// given up for the session. Only a verdict within
/// `SuperResolutionPolicy.slowVerdictCountsWithinSeconds` of its try's warm-up is counted. A
/// later one is a spell: it is answered with the first cool-off and starts the count again
/// from nothing, so a level is given up only when four verdicts running came that soon.
/// Owned by the stage and mutated under its lock; it holds no clock of its own.
struct SuperResolutionSlowRetries: Equatable {
    /// Verdicts counted against each level since it was last forgiven.
    private var counted: [String: Int] = [:]

    /// A slow verdict by the processor's figure alone on `level`, `secondsIntoTry` after the
    /// warm-up of the try it belongs to: how long to leave the level, which retry that will be
    /// (1 for the first), and whether the verdict was counted; nil when it was counted and the
    /// level has had all its retries.
    mutating func noteSlow(level: String, secondsIntoTry: Double) -> (coolOffSeconds: Double, attempt: Int, counted: Bool)? {
        let coolOffs = SuperResolutionPolicy.slowRetryCoolOffSeconds
        guard SuperResolutionPolicy.slowVerdictCounts(secondsIntoTry: secondsIntoTry) else {
            counted[level] = 0
            return (coolOffs[0], 1, false)
        }
        let used = counted[level] ?? 0
        guard used < coolOffs.count else { return nil }
        counted[level] = used + 1
        return (coolOffs[used], used + 1, true)
    }

    /// How many cool-offs `level` has used since it was last forgiven.
    func retriesUsed(level: String) -> Int { counted[level] ?? 0 }
}

// MARK: - Watchdog (pure)

/// Decides, from measurements alone, when the stage has stopped keeping up. Owned by the stage and
/// mutated under its lock; it holds no reference to anything and can be driven by a test.
///
/// A frame has two figures (`noteProcessed`): what it cost the processor (for a frame in flight,
/// the GPU's own time on it) and what it cost the decode thread (the hand-over, plus any wait
/// for a frame the GPU is late with). A processor that is waited for has one figure, which is
/// both. What is judged is whether the box keeps up, not how long its slowest frames took:
///
/// - `slow`, the processor's sustained median: the frames that cost the processor more than
///   its line, six tenths of the frame period (`SuperResolutionPolicy.processorShareOfFramePeriod`,
///   which says why that share and why the median), have outnumbered the frames inside it for
///   long enough. It is kept as a running tally and not as a count over the last so many
///   frames (`SuperResolutionOverLineTally` says why): a frame over the line adds one, a frame
///   inside it takes one off, never below nothing, and the session is slow when the tally
///   passes `typicalFrameLead` (three seconds' worth of frames at 59.94). A second tally, in
///   which a frame inside the line takes two off, passes `nearlyEveryFrameLead` (a second and
///   a half's worth) when more than two frames in three are over the line, and is what stops
///   a box that is over it on every frame after 91 frames instead of 181. A spike, one frame
///   in ten at three times the median, or two frames in five over the line arriving in any
///   order, is not this: the frames in flight and the display queue absorb it, and when they
///   do not, the next rule or the display's own counter says so.
/// - `slow`, the decode thread held: the last `judgeFrames` frames cost the decode thread, between
///   them, more than half of their frame periods (`SuperResolutionPolicy.budgetShareOfFramePeriod`).
///   This is what a GPU that is behind looks like from the thread: the stage holds at most two
///   frames in flight, a third waits for the oldest, and those waits add up. It is a sum and not
///   a count because the deficit can fall on every second frame (a deinterlaced packet at a
///   time), which a median of the thread's figure would not show; and a sum over thirty frames
///   is not moved by one long wait.
/// - `slow`, refused buffers: more than `maxRefusedPerWindow` of the last `windowFrames` frames
///   were refused a destination buffer and went out unscaled, so the picture is switching
///   between two sizes.
/// - `slow`, fallen behind (`noteSecond`): over seconds of steady playback in which the display
///   queue never filled, the frames that came up short of what the stream has, less the frames
///   made up since, have added up to more than `behindPictureSeconds` of picture, the worst
///   of the short seconds left out. It is a tally, like the processor's: a second that kept
///   pace pays back its surplus and does not wipe what went before, and only a second in
///   which the queue filled starts it again. A GPU shared with the deinterlacer can slow the
///   decode thread without the stage holding it for a moment; this is where that shows.
/// - `stall`: one frame kept the decode thread longer than `stallMultiple` frame periods (67 ms
///   at 59.94). That is the processor going away for a while with the thread waiting on it. A
///   frame the GPU took that long over while the thread went on decoding is one slow frame.
/// - `displayDrops`: the display layer's own dropped-frame counter, sampled once a second by the
///   host, grew by at least `displayDropsPerSecondLimit` in each of `displayDropSecondsToTrip`
///   consecutive seconds. That is what a stutter looks like from the layer's side; a single bad
///   second is excused because a seek or a channel's own hiccup can cause one.
///
/// Every `slow` is answered the same way by the stage: one step down a factor, then the next
/// family, then off.
///
/// Until 2026-11-10 `slow` was a p95 rule: more than 6 of the last 120 frames over half a
/// period, by either figure. With frames in flight that held the GPU's slowest frames in twenty
/// to the budget of a thread that is waited on, and on the first television that reported two
/// figures (Apple TV 4K A12) it turned off a session that was keeping up by every other measure.
/// For a few hours after that the median was counted over the last thirty frames (more than
/// fifteen of them over the line), which no session with a real share of frames over the line
/// survives for long: thirty frames are too few to tell two in five from more than half.
///
/// The first `warmUpFrames` processed frames are the warm-up, and they are left out of every
/// verdict: they are not judged and not kept. A session's first frames are slower than the
/// steady state for reasons that end with them (when the session begins with the channel, the
/// decoder runs ahead to fill the display queue and the GPU has the deinterlacer at the same
/// pace beside it; the pool is handing out buffers it has never handed out before), so they say
/// nothing about whether the box keeps up. Their figures are kept apart (`warmUpSummary`) for
/// the one line the stage logs when the warm-up ends. The processing timeout
/// (`processTimeoutSeconds`) is enforced by the stage regardless of warm-up, since a frame that
/// never comes back is a hang, not a warm-up.
struct SuperResolutionWatchdog: Equatable {
    static let warmUpFrames = 30
    /// The frames the reported figures are of (`summary`), and the frames the refused-buffer
    /// rule counts over: two seconds at 59.94.
    static let windowFrames = 120
    /// The frames the decode thread's rule looks at: half a second at 59.94. Short, because
    /// what it measures is a deficit and not a share: a thread kept for more than half of
    /// thirty frames' time is behind whatever order the waits came in, and a box whose GPU
    /// cannot keep up is stopped by it while the display queue still has frames to show.
    static let judgeFrames = 30
    /// The processor's median against its line (`SuperResolutionOverLineTally`): slow when
    /// the frames over the line have led the frames inside it by more than this since the two
    /// were last level. Three seconds' worth of frames at 59.94.
    static let typicalFrameLead = 180
    /// The same tally with a frame inside the line taking `nearlyEveryFrameInsideWeight` off:
    /// slow when it passes this, which takes more than two frames in three over the line. A
    /// second and a half's worth of frames at 59.94.
    static let nearlyEveryFrameLead = 90
    static let nearlyEveryFrameInsideWeight = 2
    /// How many frames after the warm-up a session whose every frame is over the line is
    /// stopped by the processor's rule alone (1.52 s at 59.94). The decode thread's rule
    /// stops it sooner when its GPU is behind and frames are waiting on it.
    static var framesToStopEveryFrameOverLine: Int { nearlyEveryFrameLead + 1 }
    static let maxRefusedPerWindow = 6
    static let stallMultiple: Double = 4
    static let displayDropsPerSecondLimit = 6
    static let displayDropSecondsToTrip = 2
    /// A second came up short when fewer than this share of the frames the stream has for
    /// the clock's advance were delivered in it: more than a fiftieth under. Not less than a
    /// fiftieth, because that is what one second's count of frames can be told apart by: the
    /// playing seconds in the television's reports of 2026-11-10 delivered 58 to 63 frames
    /// of 60 with nothing wrong (59, a sixtieth under, about one second in seven), and the
    /// frame period the count is made with is itself a running average that reads up to a
    /// hundredth off on a stream whose frames are not all one length. A second at 58 does
    /// count, and in those reports the second after it always made it up.
    static let shortSecondShare: Double = 0.98
    /// And a second is never short for being one frame under, whatever the frame rate: the
    /// allowance is a fiftieth of the stream's frames or this many, whichever is larger. A
    /// fiftieth of 60 is 1.2 frames, so 59 of 60 is jitter; a fiftieth of 24 is half a frame,
    /// and without this 23 of 24 (and 24 of 25, 29 of 30) was short, four of them running a
    /// verdict, although one frame is what a sample of one second can be out by at any rate.
    static let shortSecondFrames: Double = 1
    /// The picture has fallen behind when the short seconds counted, the worst of them left
    /// out and what was made up since taken off, are short by more than this much picture
    /// between them: a tenth of a second. For two seconds that is each of them under nine
    /// tenths of the stream's frames, which was the whole rule until 2026-11-10 evening;
    /// beyond that it is a shortfall that adds up (57 of 60 a second passes it on the fourth
    /// second, 58 on the fifth).
    static let behindPictureSeconds: Double = 0.1
    /// The fewest short seconds a verdict takes: the worst second is left out of the sum,
    /// so one bad second, however bad, is never the picture fallen behind. A seek or a
    /// channel's own hiccup can cause one.
    static let behindSecondsToTrip = 2
    /// How many of the short seconds counted a verdict's line lists: the latest eight.
    static let behindSecondsListed = 8
    /// A second is judged for delivery only when the clock advanced by about a second in it:
    /// playing, at normal speed, not held for a rebuffer or a seek.
    static let playingClockAdvance: ClosedRange<Double> = 0.9...1.1
    static let processTimeoutSeconds: Double = 0.25

    /// How the frames over the processor's line came over a stretch: the longest run of them
    /// one after another, and the highest each tally stood. A share of frames over the line
    /// says whether a session is near a verdict only together with how they arrive: four in
    /// ten one at a time never add up, four in ten sixteen at a time are slow within the hour.
    struct OverLineMarks: Equatable {
        var longestRun = 0
        var typicalLead = 0
        var nearlyEveryLead = 0

        mutating func note(run: Int, typicalLead: Int, nearlyEveryLead: Int) {
            if run > longestRun { longestRun = run }
            if typicalLead > self.typicalLead { self.typicalLead = typicalLead }
            if nearlyEveryLead > self.nearlyEveryLead { self.nearlyEveryLead = nearlyEveryLead }
        }
    }

    enum Trip: Equatable {
        /// The processor's median has been over its line for long enough: `over` of the
        /// last `window` frames cost it more than the line (the frames since the tally that
        /// reached the verdict last stood at nothing).
        case slow(over: Int, window: Int, medianSeconds: Double, lineSeconds: Double)
        /// The decode thread was kept for more than its share of the last frames' time.
        case held(threadSeconds: Double, window: Int, allowedSeconds: Double)
        /// Too many frames were refused a destination buffer.
        case refused(count: Int, window: Int)
        /// Fewer frames were delivered than the stream has, while the display wanted them.
        case behind(delivered: [Int], expected: [Int])
        case stall(seconds: Double, periodSeconds: Double)
        case displayDrops(perSecond: [Int])

        /// A short token for status lines, and a fuller text for the log.
        var reason: String {
            switch self {
            case .slow, .held, .refused, .behind: return "slow"
            case .stall: return "stall"
            case .displayDrops: return "display-drops"
            }
        }

        var detail: String {
            switch self {
            case let .slow(over, window, median, line):
                return "overLine=\(over)/\(window) p50=\(ms(median)) line=\(ms(line))"
            case let .held(thread, window, allowed):
                return "threadHeld=\(ms(thread)) in \(window) frames allowed=\(ms(allowed)) in \(SuperResolutionWatchdog.judgeFrames)"
            case let .refused(count, window):
                return "noDestination=\(count)/\(window)"
            case let .behind(delivered, expected):
                return "delivered=" + zip(delivered, expected).map { "\($0)/\($1)" }.joined(separator: ",")
                    + " (frames a second, with the display queue never full)"
            case let .stall(seconds, period):
                return "frame=\(ms(seconds)) period=\(ms(period))"
            case let .displayDrops(perSecond):
                return "layerDrops=" + perSecond.map { "+\($0)" }.joined(separator: ",")
            }
        }

        private func ms(_ seconds: Double) -> String {
            String(format: "%.1fms", seconds * 1000)
        }
    }

    private(set) var processedFrames = 0
    /// Processing times of the session's first `warmUpFrames` frames, in order. Never judged.
    private(set) var warmUpSeconds: [Double] = []
    /// What each of those frames cost the decode thread, in step with `warmUpSeconds`.
    private(set) var warmUpThreadSeconds: [Double] = []
    /// How many of the warm-up frames cost the processor more than its line; reported, not counted.
    private(set) var warmUpOverLine = 0
    /// Processing times of the most recent `windowFrames` frames after the warm-up, oldest first.
    private(set) var recentSeconds: [Double] = []
    /// What each of those frames cost the decode thread, in step with `recentSeconds`.
    private(set) var recentThreadSeconds: [Double] = []
    /// Whether each of those frames was refused a destination buffer, in step with `recentSeconds`,
    /// and how many of them were.
    private var recentRefused: [Bool] = []
    private var recentRefusedCount = 0
    /// The frames over the processor's line against the frames inside it (each against the
    /// line of its own period), since the warm-up: the median, and nearly every frame.
    private var typicalFrame = SuperResolutionOverLineTally(insideWeight: 1, limit: SuperResolutionWatchdog.typicalFrameLead)
    private var nearlyEveryFrame = SuperResolutionOverLineTally(
        insideWeight: SuperResolutionWatchdog.nearlyEveryFrameInsideWeight, limit: SuperResolutionWatchdog.nearlyEveryFrameLead)
    /// Whether each of the `recentSeconds` frames cost the processor more than its line (the
    /// line of its own period), in step with them, and how many did.
    private var recentOver: [Bool] = []
    private var recentOverCount = 0
    /// How long the run of frames over the line is that the last frame belongs to; nothing
    /// when that frame was inside the line.
    private var overRun = 0
    /// How the frames over the line have come, for the lines that report a session's figures:
    /// since the last figures line (`takeOverLineFigures`), in the second now running, and in
    /// the last second the host closed (`closeSecond`). Reported only; no rule reads them.
    private var marksSinceFigures = OverLineMarks()
    private var marksThisSecond = OverLineMarks()
    private var marksLastSecond = OverLineMarks()
    private var consecutiveDropSeconds: [Int] = []
    /// The short seconds counted since the delivery tally last stood at nothing: how many,
    /// and for the latest `behindSecondsListed` of them what was delivered and what the
    /// stream has (to the nearest frame, for the line).
    private var behindCount = 0
    private var behindDelivered: [Int] = []
    private var behindExpected: [Int] = []
    /// The tally itself, in seconds of picture. `behindExcused` is the worst short second,
    /// which is left out of the verdict; `behindOwed` is all the others. A surplus is taken
    /// off what is owed first and off the excused second after that.
    private var behindExcused: Double = 0
    private var behindOwed: Double = 0
    /// Whether the last second reported was a short one (it added to the tally).
    private(set) var lastSecondWasShort = false
    /// The longest frame after the warm-up, by each figure.
    private var steadyMaxSeconds: Double = 0
    private var steadyMaxThreadSeconds: Double = 0
    /// Whether any frame's decode-thread time was measured apart from its processing time (a
    /// processor whose frames are in flight). The summaries give both figures only then.
    private(set) var measuresThread = false

    /// The longest frame the verdicts have seen, by the processor's figure: after the warm-up,
    /// the longest since it ended; during it, the longest so far.
    var maxSeconds: Double {
        recentSeconds.isEmpty ? (warmUpSeconds.max() ?? 0) : steadyMaxSeconds
    }

    /// The same by the decode thread's figure.
    var maxThreadSeconds: Double {
        recentThreadSeconds.isEmpty ? (warmUpThreadSeconds.max() ?? 0) : steadyMaxThreadSeconds
    }

    /// Record one processed frame.
    ///
    /// - Parameters:
    ///   - seconds: what the frame cost the processor: the GPU's own time on it where the
    ///     backend reports that, otherwise the time it took to come back.
    ///   - threadSeconds: what the frame cost the decode thread, when that is a different
    ///     thing: the hand-over, plus any wait for it. nil for a processor that is waited for,
    ///     where `seconds` is both.
    ///   - refused: the frame was refused a destination buffer and went out unscaled.
    ///   - budgetSeconds: the decode thread's budget for a frame (half the period).
    ///   - periodSeconds: the frame period; the processor's line is its share of it.
    mutating func noteProcessed(seconds: Double, threadSeconds: Double? = nil, refused: Bool = false,
                                budgetSeconds: Double, periodSeconds: Double) -> Trip? {
        processedFrames += 1
        let thread = threadSeconds ?? seconds
        if threadSeconds != nil { measuresThread = true }
        let line = periodSeconds * SuperResolutionPolicy.processorShareOfFramePeriod
        let over = seconds > line
        guard processedFrames > Self.warmUpFrames else {
            warmUpSeconds.append(seconds)
            warmUpThreadSeconds.append(thread)
            if over { warmUpOverLine += 1 }
            return nil
        }
        if seconds > steadyMaxSeconds { steadyMaxSeconds = seconds }
        if thread > steadyMaxThreadSeconds { steadyMaxThreadSeconds = thread }
        recentSeconds.append(seconds)
        recentThreadSeconds.append(thread)
        recentRefused.append(refused)
        if refused { recentRefusedCount += 1 }
        recentOver.append(over)
        if over { recentOverCount += 1 }
        if recentSeconds.count > Self.windowFrames {
            recentSeconds.removeFirst()
            recentThreadSeconds.removeFirst()
            if recentRefused.removeFirst() { recentRefusedCount -= 1 }
            if recentOver.removeFirst() { recentOverCount -= 1 }
        }
        let nearlyEvery = nearlyEveryFrame.note(over: over)
        let typical = typicalFrame.note(over: over)
        overRun = over ? overRun + 1 : 0
        marksSinceFigures.note(run: overRun, typicalLead: typicalFrame.lead, nearlyEveryLead: nearlyEveryFrame.lead)
        marksThisSecond.note(run: overRun, typicalLead: typicalFrame.lead, nearlyEveryLead: nearlyEveryFrame.lead)

        if thread > periodSeconds * Self.stallMultiple {
            return .stall(seconds: thread, periodSeconds: periodSeconds)
        }
        if recentRefusedCount > Self.maxRefusedPerWindow {
            return .refused(count: recentRefusedCount, window: recentRefused.count)
        }
        if nearlyEvery || typical {
            // The verdict says what the tally that reached it has seen since it last stood
            // at nothing: so many frames, so many of them over the line, and the median of
            // those of them that the figures still hold.
            let tally = nearlyEvery ? nearlyEveryFrame : typicalFrame
            return .slow(over: tally.over, window: tally.frames,
                         medianSeconds: Self.percentile(0.5, of: Array(recentSeconds.suffix(tally.frames))),
                         lineSeconds: line)
        }
        // Fewer than thirty frames judged so far are held to the allowance of thirty: a
        // session one frame past its warm-up is not slow for one wait.
        let judged = min(recentThreadSeconds.count, Self.judgeFrames)
        var held = 0.0
        for index in (recentThreadSeconds.count - judged)..<recentThreadSeconds.count {
            held += recentThreadSeconds[index]
        }
        let allowed = Double(Self.judgeFrames) * budgetSeconds
        if held > allowed {
            return .held(threadSeconds: held, window: judged, allowedSeconds: allowed)
        }
        return nil
    }

    /// How the processor's rule stands, for a line that reports a session's figures: of the
    /// two tallies, the one nearer its limit, with what it has counted since it last stood
    /// at nothing. A lead of nothing is a session whose frames inside the line have paid
    /// back every frame over it.
    var overLineStanding: (over: Int, frames: Int, lead: Int, limit: Int) {
        let nearer = nearlyEveryFrame.lead * typicalFrame.limit >= typicalFrame.lead * nearlyEveryFrame.limit
            ? nearlyEveryFrame : typicalFrame
        return (nearer.over, nearer.frames, nearer.lead, nearer.limit)
    }

    /// How many of the last `windowFrames` frames were refused a destination buffer.
    var refusedInWindow: Int { recentRefusedCount }

    /// How many of the frames the figures are of (the last `windowFrames` after the warm-up)
    /// cost the processor more than its line.
    var overLineInWindow: (over: Int, frames: Int) { (recentOverCount, recentOver.count) }

    /// The marks a new stretch starts from: where the run and the tallies stand now, so a run
    /// or a lead that carries over a boundary is reported by the stretch it carries into too.
    private var marksStanding: OverLineMarks {
        OverLineMarks(longestRun: overRun, typicalLead: typicalFrame.lead, nearlyEveryLead: nearlyEveryFrame.lead)
    }

    /// `over=36/120 run=5 leadMax=12/180,4/90`: so many of the window's frames over the line,
    /// the longest run of frames over it in the stretch, and the highest each tally stood in
    /// the stretch against its limit (the median's, then the nearly-every-frame one).
    private func overLineText(_ marks: OverLineMarks) -> String {
        "over=\(recentOverCount)/\(recentOver.count) run=\(marks.longestRun) "
            + "leadMax=\(marks.typicalLead)/\(Self.typicalFrameLead),\(marks.nearlyEveryLead)/\(Self.nearlyEveryFrameLead)"
    }

    /// The fragment for the line that reports a session's figures (`keeping up:`, `over its
    /// line so far:`): the stretch is the one since the last such line, and taking it starts
    /// the next.
    mutating func takeOverLineFigures() -> String {
        let text = overLineText(marksSinceFigures)
        marksSinceFigures = marksStanding
        return text
    }

    /// The host's 1 Hz sampler closed a second: what `overLineLastSecond` reports is that
    /// second's from here on.
    mutating func closeSecond() {
        marksLastSecond = marksThisSecond
        marksThisSecond = marksStanding
    }

    /// The fragment for the host's 1 Hz line: the stretch is the last second the host closed.
    var overLineLastSecond: String { overLineText(marksLastSecond) }

    /// Record the display layer's dropped-frame delta for the last second.
    mutating func noteDisplayDrops(_ delta: Int) -> Trip? {
        if delta >= Self.displayDropsPerSecondLimit {
            consecutiveDropSeconds.append(delta)
        } else {
            consecutiveDropSeconds.removeAll()
        }
        if consecutiveDropSeconds.count >= Self.displayDropSecondsToTrip {
            return .displayDrops(perSecond: consecutiveDropSeconds)
        }
        return nil
    }

    /// Record one second of playback as the host's 1 Hz sampler saw it, for a second the
    /// session ran through steadily (the stage decides that, and calls `voidSecond` for any
    /// other).
    ///
    /// The second came up short when the clock moved by about a second
    /// (`playingClockAdvance`: playing, at normal speed, not held), the display queue never
    /// once reported full, and fewer than `shortSecondShare` of the frames the stream has
    /// for that stretch of clock were delivered, and more than `shortSecondFrames` fewer
    /// (one frame under is never short). The queue is what tells a picture that is
    /// behind from one that is merely waiting: the demux loops stop reading while it is
    /// full, so a second can deliver nothing and be healthy (the start of a channel whose
    /// first picture is ahead of its first sound: 16 frames, then none, on the television,
    /// 2026-11-10), and a queue that never filled while frames were short was being starved.
    ///
    /// Short seconds add up, as a tally. A short second adds what it was short of. A second
    /// that was not short (inside the allowance: a fiftieth of the stream's frames or one
    /// frame, whichever is larger) adds nothing, and pays back its surplus if it delivered
    /// more than the stream has, which is the picture catching up. Only a second in which
    /// the queue filled starts the tally again (the picture is as far ahead as it can be),
    /// and so does a second that is not judged. The verdict is the tally, its worst short
    /// second left out, passing `behindPictureSeconds`. Left out, because one bad second is
    /// a hiccup and not a trend; added up, because a picture that is a twentieth short every
    /// second is as far behind after four seconds as one that is a tenth short is after two,
    /// and it never caught up (the queue never filled).
    ///
    /// Until 2026-11-10 evening only two seconds each under nine tenths counted, so 57 of 60
    /// for ten minutes was never stopped, nor 40 and 56 turn about. For some hours after
    /// that the short seconds had to be consecutive, and any second that kept pace wiped the
    /// run: 57 and 59 turn about lost two frames a second for good and was never stopped,
    /// nor 30 and 59, nor four seconds at 58 and one at 60. None of it is seen by any other
    /// rule: frames that arrive late and in order are shown late, not dropped, so the
    /// display's counter does not move, and the stage is not holding the thread.
    ///
    /// - Parameters:
    ///   - framesDelivered: frames decoded in the second (`enq=+N` in `[SWDiag]`).
    ///   - clockAdvanceSeconds: how far the playback clock moved in it (`dclk`).
    ///   - displayQueueFilled: whether the display queue reported full at any time in it.
    ///   - periodSeconds: the stream's frame period, as the stage measured it.
    mutating func noteSecond(framesDelivered: Int, clockAdvanceSeconds: Double, displayQueueFilled: Bool,
                             periodSeconds: Double) -> Trip? {
        // A period outside what a frame rate can be (`plausibleFramePeriod`) is not a period:
        // divided into a second it gives a count of frames that means nothing, or none at all.
        guard clockAdvanceSeconds.isFinite, Self.playingClockAdvance.contains(clockAdvanceSeconds),
              SuperResolutionPolicy.plausibleFramePeriod(periodSeconds), framesDelivered >= 0 else {
            voidSecond()
            return nil
        }
        // A queue that filled had every frame the display could take: nothing is owed.
        guard !displayQueueFilled else {
            voidSecond()
            return nil
        }
        // What the stream has for this stretch of clock, as it is and not to the nearest
        // frame: rounded, a 59.94 stream reads six hundredths of a frame short every second.
        let streamFrames = clockAdvanceSeconds / periodSeconds
        let shortBy = streamFrames - Double(framesDelivered)
        let allowance = max(streamFrames * (1 - Self.shortSecondShare), Self.shortSecondFrames)
        // (A millionth of a frame, so that exactly one frame under is not "more than one"
        // by the last bit of a division.)
        if shortBy > allowance + 1e-6 {
            lastSecondWasShort = true
            let picture = shortBy * periodSeconds
            behindCount += 1
            behindDelivered.append(framesDelivered)
            behindExpected.append(SuperResolutionPolicy.wholeNumber(streamFrames))
            if behindDelivered.count > Self.behindSecondsListed {
                behindDelivered.removeFirst()
                behindExpected.removeFirst()
            }
            // The worst second is the one left out: a worse one takes its place, and the
            // one it replaces is owed like the rest.
            if picture > behindExcused {
                behindOwed += behindExcused
                behindExcused = picture
            } else {
                behindOwed += picture
            }
        } else {
            lastSecondWasShort = false
            if shortBy < 0, behindCount > 0 {
                // More frames than the stream has: the picture caught up by that much.
                var madeUp = -shortBy * periodSeconds
                let offOwed = min(madeUp, behindOwed)
                behindOwed -= offOwed
                madeUp -= offOwed
                behindExcused = max(0, behindExcused - madeUp)
                if behindOwed + behindExcused < 1e-9 { voidSecond() }
            }
        }
        guard behindCount >= Self.behindSecondsToTrip, behindOwed > Self.behindPictureSeconds else { return nil }
        return .behind(delivered: behindDelivered, expected: behindExpected)
    }

    /// A second that says nothing about delivery (the session was not steady through it, or
    /// the display queue filled in it): the tally stands at nothing again.
    mutating func voidSecond() {
        behindCount = 0
        behindDelivered.removeAll()
        behindExpected.removeAll()
        behindExcused = 0
        behindOwed = 0
        lastSecondWasShort = false
    }

    /// How many short seconds the delivery tally holds, for a log line: those counted since
    /// it last stood at nothing.
    var behindSeconds: Int { behindCount }

    /// How much picture the delivery tally stands at, in seconds, the worst short second
    /// left out: what is held against `behindPictureSeconds`.
    var behindPictureOwed: Double { behindOwed }

    /// A percentile of the recent processing times (0.5 for the median), 0 before any frame:
    /// of the frames since the warm-up once there is one, of the warm-up frames until then.
    func percentile(_ p: Double) -> Double {
        Self.percentile(p, of: recentSeconds.isEmpty ? warmUpSeconds : recentSeconds)
    }

    /// The same percentile of what the frames cost the decode thread.
    func threadPercentile(_ p: Double) -> Double {
        Self.percentile(p, of: recentThreadSeconds.isEmpty ? warmUpThreadSeconds : recentThreadSeconds)
    }

    private static func percentile(_ p: Double, of values: [Double]) -> Double {
        guard !values.isEmpty else { return 0 }
        let sorted = values.sorted()
        // `p` is a share between nought and one; anything else (and a value that is not a
        // number) lands on the nearest end instead of in a trap.
        let rank = min(sorted.count - 1, max(0, SuperResolutionPolicy.wholeNumber(Double(sorted.count) * p, rounding: .up) - 1))
        return sorted[rank]
    }

    private static func figures(_ values: [Double], max: Double) -> String {
        String(format: "p50=%.1fms p95=%.1fms max=%.1fms",
               percentile(0.5, of: values) * 1000, percentile(0.95, of: values) * 1000, max * 1000)
    }

    /// One fragment for a diagnostic line: `n=300 p50=4.1ms p95=6.2ms max=9.0ms`, and for a
    /// processor whose frames are in flight ` thread p50=0.8ms p95=1.2ms max=3.0ms` after it:
    /// first what the frames cost the processor, then what they cost the decode thread. `n` is
    /// every frame processed; the times are the steady ones (see `percentile`).
    var summary: String {
        let steady = !recentSeconds.isEmpty
        var text = "n=\(processedFrames) " + Self.figures(steady ? recentSeconds : warmUpSeconds, max: maxSeconds)
        if measuresThread {
            text += " thread " + Self.figures(steady ? recentThreadSeconds : warmUpThreadSeconds, max: maxThreadSeconds)
        }
        return text
    }

    /// What the warm-up frames cost, for the line the stage logs when the warm-up ends:
    /// `n=30 p50=6.8ms p95=15.7ms max=17.4ms overLine=4` (with the decode thread's figures
    /// before `overLine` when they were measured apart). Reported only; no rule reads it.
    var warmUpSummary: String {
        var text = "n=\(warmUpSeconds.count) " + Self.figures(warmUpSeconds, max: warmUpSeconds.max() ?? 0)
        if measuresThread {
            text += " thread " + Self.figures(warmUpThreadSeconds, max: warmUpThreadSeconds.max() ?? 0)
        }
        return text + " overLine=\(warmUpOverLine)"
    }
}
