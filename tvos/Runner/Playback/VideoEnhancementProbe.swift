import AVFAudio
import Foundation

#if (DEBUG || MOONTV_PROBES) && !targetEnvironment(simulator)
    import CoreMedia
    import CoreVideo
    import Metal
    import MetalFX
    import VideoToolbox
#endif

/// A launch-time probe of what the Apple TV itself can do for the picture,
/// written for one question each (plan
/// .spec/TVOS27-FULL-ADOPTION-PLAN-2026-09-24.md, section 4.1, batch H1).
/// It creates no frame-processing session and changes nothing the viewer sees
/// or hears; it only asks and logs.
///
/// - `MTV-VTSR`: VideoToolbox low-latency super resolution. Could it sharpen
///   the 720p and SD antenna channels (MPEG-2, software route)? tvOS 27
///   Release Notes, VideoToolbox (177635243): super resolution "now supports
///   a 1.5x scale factor. Call +supportedScaleFactorsForFrameWidth:
///   frameHeight: to discover the scale factors available for your source
///   dimensions." Apple says nothing about which Apple TV supports it, so
///   only the box can answer.
/// - `MTV-VTFI`: VideoToolbox low-latency frame interpolation (27 notes,
///   179040806: "now supports arbitrary source dimensions up to 1080p").
///   Recorded for completeness; the plan does not expect to use it.
/// - `MTV-MFX`: whether MetalFX's spatial scaler (tvOS 16, non-ML) runs on
///   this GPU, the fallback if super resolution is missing or slow.
/// - `MTV-VOL`: the system output volume at launch and on every change, to
///   learn whether muting the TV with the Siri Remote is visible to an app
///   at all (plan section 4.2, "show subtitles when muted").
///
/// Debug and profile builds on a real Apple TV only. Apple's headers wrap
/// both VideoToolbox processors in `#if ! TARGET_OS_SIMULATOR`
/// (VTFrameProcessor_LowLatencySuperResolutionScaler.h:15,
/// VTFrameProcessor_LowLatencyFrameInterpolation.h:15), so the classes do
/// not exist on the simulator; release builds carry none of it
/// (`MOONTV_PROBES` comes from build-tvos.sh's profile build and the Profile
/// configurations, see the MoonTvLog.probe comment). Lines go
/// through `MoonTvLog.probe`, which writes to `Logger` with `privacy:
/// .public` (subsystem `com.moontv.app`, category `probe`).
///
/// How to read: `log collect --device` or Console.app filtered to subsystem
/// `com.moontv.app`, category `probe`, text `MTV-VTSR`, `MTV-VTFI`,
/// `MTV-MFX`, `MTV-VOL`.
enum VideoEnhancementProbe {
    /// Called once from `application(_:didFinishLaunchingWithOptions:)`.
    @MainActor
    static func runAtLaunch() {
        #if (DEBUG || MOONTV_PROBES) && !targetEnvironment(simulator)
            observeOutputVolume()
            // The capability questions are class-level reads and config
            // objects only (no session), but they still go off the main
            // thread so launch never waits on VideoToolbox or Metal.
            DispatchQueue.global(qos: .utility).async {
                for line in capabilityLines() {
                    MoonTvLog.probe(line)
                }
            }
        #endif
    }

    #if (DEBUG || MOONTV_PROBES) && !targetEnvironment(simulator)

        // MARK: - MTV-VOL

        /// Kept for the process lifetime so the observation stays armed.
        @MainActor private static var volumeObservation: NSKeyValueObservation?

        /// Apple, AVAudioSession.outputVolume (tvOS 9.0): "The systemwide
        /// output volume set by the user", "a value in the range 0.0 to 1.0",
        /// and "You can observe changes to the value of this property by using
        /// Key-value observing."
        /// https://developer.apple.com/documentation/avfaudio/avaudiosession/outputvolume
        /// Whether it moves when the TV's own volume or mute is driven over
        /// HDMI-CEC is not documented anywhere found; that is the question.
        @MainActor
        private static func observeOutputVolume() {
            let session = AVAudioSession.sharedInstance()
            MoonTvLog.probe(
                "MTV-VOL outputVolume=\(String(format: "%.3f", session.outputVolume)) at=launch")
            volumeObservation = session.observe(\.outputVolume, options: [.new]) { observed, _ in
                MoonTvLog.probe(
                    "MTV-VOL outputVolume=\(String(format: "%.3f", observed.outputVolume)) at=change")
            }
        }

        // MARK: - MTV-VTSR, MTV-VTFI, MTV-MFX

        /// Source sizes the remote site actually plays: SD subchannels (704 and 720
        /// wide, 480 lines), 720p antenna channels, 1080i antenna channels
        /// (coded 1920x1088, shown 1920x1080), and the Calm clip (2560x1440).
        private static let sourceSizes: [(width: Int, height: Int)] = [
            (720, 480), (704, 480), (1280, 720), (1920, 1080), (1920, 1088), (2560, 1440),
        ]

        /// Availability, from Apple's DocC JSON
        /// (developer.apple.com/tutorials/data/documentation/videotoolbox/<symbol>.json,
        /// read 2026-09-24):
        ///
        /// tvOS 26.0, so callable without a check at this target
        /// (TVOS_DEPLOYMENT_TARGET = 26.0):
        /// - vtlowlatencysuperresolutionscalerconfiguration (the class)
        /// - .../issupported
        /// - .../minimumdimensions, .../maximumdimensions
        /// - .../supportedscalefactors(framewidth:frameheight:)
        /// - .../init(framewidth:frameheight:scalefactor:)
        /// - .../supportedpixelformats
        /// - vtlowlatencyframeinterpolationconfiguration (the class)
        /// - .../issupported
        /// - .../init(framewidth:frameheight:numberofinterpolatedframes:)
        /// - .../init(framewidth:frameheight:spatialscalefactor:)
        ///
        /// tvOS 27.0, so behind `#available(tvOS 27.0, *)`:
        /// - vtlowlatencysuperresolutionscalerconfiguration/supportedscalefactors-27vjh
        ///   (the class-level `supportedScaleFactors`)
        /// - vtlowlatencysuperresolutionscalerconfiguration/maximumdimension(forspatialscalefactor:)
        /// - vtlowlatencysuperresolutionscalerconfiguration/maximumpixelcount(forspatialscalefactor:)
        /// - vtlowlatencyframeinterpolationconfiguration/maximumdimension(forspatialscalefactor:)
        /// - vtlowlatencyframeinterpolationconfiguration/maximumpixelcount(forspatialscalefactor:)
        ///
        /// So a box still on tvOS 26 answers every per-size question and logs
        /// `below27` in place of the 27-only class answers.
        private static func capabilityLines() -> [String] {
            var lines: [String] = []
            lines += superResolutionLines()
            lines += frameInterpolationLines()
            lines.append(metalFXLine())
            return lines
        }

        /// VTLowLatencySuperResolutionScalerConfiguration, tvOS 26.0 (DocC);
        /// the class-level `supportedScaleFactors`,
        /// `maximumDimension(forSpatialScaleFactor:)` and
        /// `maximumPixelCount(forSpatialScaleFactor:)` are tvOS 27.0
        /// (VTFrameProcessor_LowLatencySuperResolutionScaler.h, 27 SDK:
        /// "Returns `0` if an unsupported scale factor is provided or if
        /// processor is unsupported"; in Swift both return `Int?`, logged as nil).
        /// `supportedScaleFactors(frameWidth:frameHeight:)` "Returns an array
        /// of supported scale factors values, or an empty list if the
        /// processor doesn't support the dimensions."
        /// https://developer.apple.com/documentation/videotoolbox/vtlowlatencysuperresolutionscalerconfiguration
        private static func superResolutionLines() -> [String] {
            typealias SR = VTLowLatencySuperResolutionScalerConfiguration
            var head = "MTV-VTSR supported=\(SR.isSupported ? 1 : 0)"
            head += " min=\(dimensions(SR.minimumDimensions)) max=\(dimensions(SR.maximumDimensions))"
            if #available(tvOS 27.0, *) {
                head += " factors=\(factorList(SR.supportedScaleFactors))"
                for factor: Float in [1.5, 2] {
                    let text = factorText(factor)
                    head += " maxDim(\(text))=\(number(SR.maximumDimension(forSpatialScaleFactor: factor)))"
                    head += " maxPx(\(text))=\(number(SR.maximumPixelCount(forSpatialScaleFactor: factor)))"
                }
            } else {
                head += " factors=below27 maxDim=below27 maxPx=below27"
            }
            var lines = [head]
            for size in sourceSizes {
                let factors = SR.supportedScaleFactors(frameWidth: size.width, frameHeight: size.height)
                var line = "MTV-VTSR size=\(size.width)x\(size.height) factors=\(factorList(factors))"
                // The pixel formats a config accepts and the source buffer
                // attributes it requires, read from a config built at every
                // factor the processor offered for this size (the engine's
                // stage builds the same config for the factor it chooses).
                // The initialiser is not failable and its header says the
                // factor "must be a supported value that
                // supportedScaleFactorsForFrameWidth:frameHeight: returns",
                // so no config is built when that list is empty.
                for factor in factors {
                    let config = SR(frameWidth: size.width, frameHeight: size.height, scaleFactor: factor)
                    let formats = config.supportedPixelFormats.map(fourCC).joined(separator: ",")
                    line += " pixfmts(\(factorText(factor)))=[\(formats)]"
                    line += " srcAttrs(\(factorText(factor)))=\(attributesText(config.sourcePixelBufferAttributes))"
                    line += " dstAttrs(\(factorText(factor)))=\(attributesText(config.destinationPixelBufferAttributes))"
                }
                lines.append(line)
            }
            return lines
        }

        /// VTLowLatencyFrameInterpolationConfiguration, tvOS 26.0 (DocC); its
        /// initialisers are failable, and the two class maxima are tvOS 27.0
        /// ("Pass `1` for `spatialScaleFactor` when using the processor for
        /// temporal interpolation without spatial scaling",
        /// VTFrameProcessor_LowLatencyFrameInterpolation.h, 27 SDK). Building
        /// a configuration loads no model; only starting a session does
        /// ("When calling startSessionWithConfiguration:error: ... ML model
        /// loading may take longer than a frame time"), and this starts none.
        /// https://developer.apple.com/documentation/videotoolbox/vtlowlatencyframeinterpolationconfiguration
        private static func frameInterpolationLines() -> [String] {
            typealias FI = VTLowLatencyFrameInterpolationConfiguration
            let frames720 = FI(frameWidth: 1280, frameHeight: 720, numberOfInterpolatedFrames: 1)
            let scale720 = FI(frameWidth: 1280, frameHeight: 720, spatialScaleFactor: 2)
            let frames1080 = FI(frameWidth: 1920, frameHeight: 1080, numberOfInterpolatedFrames: 1)
            var head = "MTV-VTFI supported=\(FI.isSupported ? 1 : 0)"
            if #available(tvOS 27.0, *) {
                for factor in [1, 2] {
                    head += " maxDim(\(factor))=\(number(FI.maximumDimension(forSpatialScaleFactor: factor)))"
                    head += " maxPx(\(factor))=\(number(FI.maximumPixelCount(forSpatialScaleFactor: factor)))"
                }
            } else {
                head += " maxDim=below27 maxPx=below27"
            }
            var inits = "MTV-VTFI"
            inits += " init(1280x720, frames=1)=\(frames720 == nil ? "nil" : "ok")"
            inits += " init(1280x720, scale=2)=\(scale720 == nil ? "nil" : "ok")"
            inits += " init(1920x1080, frames=1)=\(frames1080 == nil ? "nil" : "ok")"
            return [head, inits]
        }

        /// MTLFXSpatialScalerDescriptor.supportsDevice(_:), tvOS 16.0:
        /// "Returns a Boolean value that indicates whether the spatial scaler
        /// works with a GPU."
        /// https://developer.apple.com/documentation/metalfx/mtlfxspatialscalerdescriptor/supportsdevice(_:)
        private static func metalFXLine() -> String {
            guard let device = MTLCreateSystemDefaultDevice() else {
                return "MTV-MFX spatialScaler supportsDevice=n/a (no Metal device)"
            }
            // The tvOS 27.2 SDK marks the class 27.1; older SDKs said 16.0.
            guard #available(tvOS 27.1, *) else {
                return "MTV-MFX spatialScaler supportsDevice=n/a (tvOS before 27.1) gpu=\"\(device.name)\""
            }
            let supported = MTLFXSpatialScalerDescriptor.supportsDevice(device)
            return "MTV-MFX spatialScaler supportsDevice=\(supported ? 1 : 0) gpu=\"\(device.name)\""
        }

        // MARK: - Formatting

        private static func factorList(_ factors: [Float]) -> String {
            "[" + factors.map(factorText).joined(separator: ",") + "]"
        }

        private static func factorText(_ factor: Float) -> String {
            String(format: "%g", Double(factor))
        }

        /// The Swift overlay imports the class dimensions as optional.
        private static func dimensions(_ value: CMVideoDimensions?) -> String {
            value.map { "\($0.width)x\($0.height)" } ?? "nil"
        }

        private static func number(_ value: Int?) -> String {
            value.map(String.init) ?? "nil"
        }

        /// A pixel format code as its four characters (`420v`, `x420`), or
        /// the number when it is not printable.
        private static func fourCC(_ code: OSType) -> String {
            let bytes = [24, 16, 8, 0].map { UInt8((code >> UInt32($0)) & 0xFF) }
            guard bytes.allSatisfy({ $0 >= 0x20 && $0 < 0x7F }) else { return String(code) }
            return String(decoding: bytes, as: UTF8.self)
        }

        /// A pixel buffer attributes dictionary as one sorted fragment, the
        /// pixel format as four characters, nested dictionaries in braces:
        /// `{ExtendedPixelsBottom=0,ExtendedPixelsRight=0,Height=480,IOSurfaceProperties={},PixelFormatType=420v,Width=704}`.
        private static func attributesText(_ attributes: [String: any Sendable]) -> String {
            let parts = attributes.keys.sorted().map { key -> String in
                let value = attributes[key]
                let text: String
                if key == kCVPixelBufferPixelFormatTypeKey as String, let number = value as? NSNumber {
                    text = fourCC(number.uint32Value)
                } else if let nested = value as? [String: any Sendable] {
                    text = attributesText(nested)
                } else if let number = value as? NSNumber {
                    text = number.stringValue
                } else {
                    text = String(describing: value ?? "nil")
                }
                return "\(key)=\(text)"
            }
            return "{" + parts.joined(separator: ",") + "}"
        }
    #endif
}
