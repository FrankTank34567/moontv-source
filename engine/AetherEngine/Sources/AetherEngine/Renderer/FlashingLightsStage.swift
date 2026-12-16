import Foundation
import CoreVideo
import IOSurface
import MediaAccessibility

/// Dim Flashing Lights on the software route (audit 2026-09-25 D7), SHIPPED DARK.
///
/// Apple: "If your app performs custom video drawing instead of using AVFoundation APIs, you can
/// use the MAFlashingLightsProcessor class to detect and mitigate sequences of flashing effects in
/// your video content" (developer.apple.com/documentation/mediaaccessibility/flashing-lights). The
/// native route needs nothing: AVPlayer mitigates itself. The software route (MPEG-2 antenna
/// channels and everything else `SoftwarePlaybackHost` draws through `SampleBufferRenderer`) got
/// nothing until this stage.
///
/// SDK (MediaAccessibility/MAFlashingLightsProcessing.h, tvOS/iOS 17, macOS 14):
/// `canProcessSurface:` ("might be false on unsupported hardware or unsupported color spaces") and
/// `processSurface(_:outSurface:timestamp:options:)` ("analyzing pixels for sequences of flashing
/// lights and then darkens content ... The outSurface will contain the mitigated content ... FPS
/// will be determined based on the values of the timestamps"), whose result says whether the
/// surface was processed. The setting is `MADimFlashingLightsEnabled()` (MAVideoAccommodations.h).
///
/// **Passthrough on any miss.** The stage returns the frame it was given unless ALL hold: its
/// switch is on, the system setting is on, the processor is warmed up, the frame is
/// IOSurface-backed, `canProcessSurface` says yes for the frame's geometry and format, an output
/// buffer could be had, the result says `surfaceProcessed`, and the session has not tripped the
/// cost guard.
///
/// **Why its own default-off switch.** Measured on the Mac (2026-11-19, macOS 27.2, 240 frames of
/// 15 Hz full-swing flashing, after warm-up): 0.39-0.60 ms per 720x480 frame, 1.0-1.2 ms per
/// 1920x1080 frame, every 4:2:0 and BGRA format accepted, mitigation 100 on that content. The very
/// first call in a process took 377 ms. The A12 Apple TV is several times slower than that Mac and
/// already decodes MPEG-2 in software and deinterlaces on this thread, so the cost there is not
/// known and could drop frames. Hence: the warm-up runs once on a utility queue and the stage
/// passes frames through until it finishes, the session's own per-frame cost is logged, and a
/// session whose mean cost passes `costGuardMeanMs` turns itself off. And the whole stage stays off
/// until `AetherEngine.experimentalFlashingLights` is set, after a measurement on both TVs.
final class FlashingLightsStage: @unchecked Sendable {

    /// A session whose mean per-frame cost over `costGuardWindow` frames passes this turns the
    /// stage off for the rest of the session. A quarter of a 59.94 fps frame.
    static let costGuardMeanMs = 4.0
    static let costGuardWindow = 120
    /// How often the system setting is read again, in frames (about two seconds at 60 fps).
    static let settingRecheckFrames = 120
    /// When the session's cost line is printed.
    static let reportAtFrames: Set<Int> = [1, 300, 3000, 30000]

    /// The stage's state, for the log and tests.
    enum State: Equatable, Sendable {
        case off(String)        // why it is passing everything through
        case warming
        case active
        case tripped(meanMs: Double)
    }

    private let lock = NSLock()
    private let switchOn: Bool
    private let settingEnabled: @Sendable () -> Bool
    private let guardMeanMs: Double
    private var _state: State
    private var processorBox: AnyObject?
    private var canProcessCache: (key: FormatKey, answer: Bool)?
    private var pool: CVPixelBufferPool?
    private var poolKey: FormatKey?
    private var framesSeen = 0
    private var settingOn = false
    private var processedCount = 0
    private var passedCount = 0
    private var windowCostMs = 0.0
    private var windowFrames = 0
    private var totalCostMs = 0.0
    private var maxCostMs = 0.0
    private var maxMitigation: Float = 0

    struct FormatKey: Equatable {
        let width: Int
        let height: Int
        let pixelFormat: OSType
    }

    /// `settingEnabled` defaults to the system's Dim Flashing Lights; tests inject their own.
    /// `warmSynchronously` is for tests: production warms on a utility queue.
    init(switchOn: Bool = AetherEngine.experimentalFlashingLights,
         settingEnabled: @escaping @Sendable () -> Bool = { FlashingLightsStage.systemSettingEnabled() },
         warmSynchronously: Bool = false,
         costGuardMeanMs: Double = FlashingLightsStage.costGuardMeanMs) {
        self.switchOn = switchOn
        self.settingEnabled = settingEnabled
        self.guardMeanMs = costGuardMeanMs
        guard switchOn else {
            _state = .off("switch off")
            return
        }
        guard #available(iOS 17.0, tvOS 17.0, macOS 14.0, *) else {
            _state = .off("OS below 17")
            return
        }
        settingOn = settingEnabled()
        _state = .warming
        let warm: @Sendable () -> Void = { [weak self] in self?.warmUp() }
        if warmSynchronously {
            warm()
        } else {
            DispatchQueue.global(qos: .utility).async(execute: warm)
        }
    }

    var state: State { lock.withLock { _state } }
    var processed: Int { lock.withLock { processedCount } }
    var passedThrough: Int { lock.withLock { passedCount } }

    /// Builds the processor and runs it once on a small surface, off the decode thread: the first
    /// call in a process is the expensive one (377 ms on the Mac).
    private func warmUp() {
        guard #available(iOS 17.0, tvOS 17.0, macOS 14.0, *) else { return }
        let processor = MAFlashingLightsProcessor()
        let start = DispatchTime.now().uptimeNanoseconds
        if let a = Self.makeSurfaceBuffer(64, 64), let b = Self.makeSurfaceBuffer(64, 64),
           let inSurface = CVPixelBufferGetIOSurface(a)?.takeUnretainedValue(),
           var outSurface = CVPixelBufferGetIOSurface(b)?.takeUnretainedValue(),
           processor.canProcessSurface(inSurface) {
            _ = processor.processSurface(inSurface, outSurface: &outSurface, timestamp: 0)
        }
        let ms = Double(DispatchTime.now().uptimeNanoseconds - start) / 1e6
        let setting = lock.withLock { () -> Bool in
            processorBox = processor
            if _state == .warming { _state = .active }
            return settingOn
        }
        EngineLog.emit("[FlashingLights] warmed in \(String(format: "%.1f", ms)) ms; system setting=\(setting ? "on" : "off")",
                       category: .swPlayback)
    }

    /// The frame to show: the mitigated copy, or `buffer` itself on any miss. Decode thread.
    func process(_ buffer: CVPixelBuffer, ptsSeconds: Double) -> CVPixelBuffer {
        guard switchOn else { return buffer }
        guard #available(iOS 17.0, tvOS 17.0, macOS 14.0, *) else { return buffer }
        lock.lock()
        defer { lock.unlock() }
        framesSeen += 1
        if framesSeen % Self.settingRecheckFrames == 0 {
            settingOn = settingEnabled()
        }
        guard _state == .active, settingOn, let processor = processorBox as? MAFlashingLightsProcessor,
              ptsSeconds.isFinite,
              let inSurface = CVPixelBufferGetIOSurface(buffer)?.takeUnretainedValue() else {
            passedCount += 1
            return buffer
        }
        let key = FormatKey(width: CVPixelBufferGetWidth(buffer), height: CVPixelBufferGetHeight(buffer),
                            pixelFormat: CVPixelBufferGetPixelFormatType(buffer))
        let canProcess: Bool
        if let cached = canProcessCache, cached.key == key {
            canProcess = cached.answer
        } else {
            canProcess = processor.canProcessSurface(inSurface)
            canProcessCache = (key, canProcess)
            EngineLog.emit("[FlashingLights] canProcessSurface=\(canProcess) for \(key.width)x\(key.height) \(Self.fourCC(key.pixelFormat))",
                           category: .swPlayback)
        }
        guard canProcess, let output = dequeue(key),
              var outSurface = CVPixelBufferGetIOSurface(output)?.takeUnretainedValue() else {
            passedCount += 1
            return buffer
        }
        // Same picture: aspect, clean aperture and colour ride across, as the subtitle compositor does.
        CVBufferPropagateAttachments(buffer, output)

        let start = DispatchTime.now().uptimeNanoseconds
        let result = processor.processSurface(inSurface, outSurface: &outSurface, timestamp: ptsSeconds)
        let costMs = Double(DispatchTime.now().uptimeNanoseconds - start) / 1e6
        account(costMs: costMs, mitigation: result.mitigationLevel, key: key)
        guard result.surfaceProcessed else {
            passedCount += 1
            return buffer
        }
        processedCount += 1
        return output
    }

    /// Called with `lock` held.
    private func account(costMs: Double, mitigation: Float, key: FormatKey) {
        totalCostMs += costMs
        maxCostMs = max(maxCostMs, costMs)
        maxMitigation = max(maxMitigation, mitigation)
        windowCostMs += costMs
        windowFrames += 1
        let n = processedCount + passedCount + 1
        if Self.reportAtFrames.contains(n) {
            EngineLog.emit("[FlashingLights] frames=\(n) \(key.width)x\(key.height) mean=\(String(format: "%.2f", totalCostMs / Double(max(1, n)))) ms "
                           + "max=\(String(format: "%.2f", maxCostMs)) ms maxMitigation=\(String(format: "%.0f", maxMitigation))",
                           category: .swPlayback)
        }
        if windowFrames >= Self.costGuardWindow {
            let mean = windowCostMs / Double(windowFrames)
            windowCostMs = 0
            windowFrames = 0
            if mean > guardMeanMs {
                _state = .tripped(meanMs: mean)
                EngineLog.emit("[FlashingLights] off for this session: mean cost \(String(format: "%.2f", mean)) ms over "
                               + "\(Self.costGuardWindow) frames passes \(guardMeanMs) ms",
                               category: .swPlayback)
            }
        }
    }

    /// Called with `lock` held.
    private func dequeue(_ key: FormatKey) -> CVPixelBuffer? {
        if poolKey != key {
            let attrs: [CFString: Any] = [
                kCVPixelBufferWidthKey: key.width,
                kCVPixelBufferHeightKey: key.height,
                kCVPixelBufferPixelFormatTypeKey: key.pixelFormat,
                kCVPixelBufferIOSurfacePropertiesKey: [:] as CFDictionary
            ]
            var newPool: CVPixelBufferPool?
            CVPixelBufferPoolCreate(kCFAllocatorDefault, [kCVPixelBufferPoolMinimumBufferCountKey: 3] as CFDictionary,
                                    attrs as CFDictionary, &newPool)
            pool = newPool
            poolKey = key
        }
        guard let pool else { return nil }
        var out: CVPixelBuffer?
        CVPixelBufferPoolCreatePixelBuffer(kCFAllocatorDefault, pool, &out)
        return out
    }

    /// The system's Dim Flashing Lights (Settings > Accessibility > Motion on tvOS).
    /// `CF_AVAILABLE(13_3, 16_4)`: below iOS 16.4 (the package's iOS floor is 16) it reads as off.
    static func systemSettingEnabled() -> Bool {
        if #available(iOS 16.4, *) {
            return MADimFlashingLightsEnabled()
        }
        return false
    }

    static func makeSurfaceBuffer(_ width: Int, _ height: Int,
                                  _ format: OSType = kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange) -> CVPixelBuffer? {
        var pb: CVPixelBuffer?
        CVPixelBufferCreate(kCFAllocatorDefault, width, height, format,
                            [kCVPixelBufferIOSurfacePropertiesKey: [:]] as CFDictionary, &pb)
        return pb
    }

    static func fourCC(_ code: OSType) -> String {
        let bytes = [24, 16, 8, 0].map { UInt8((code >> UInt32($0)) & 0xFF) }
        return String(bytes: bytes, encoding: .ascii) ?? String(code)
    }
}
