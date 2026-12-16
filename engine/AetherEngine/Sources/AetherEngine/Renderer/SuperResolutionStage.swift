import Foundation
import CoreGraphics
import CoreMedia
import CoreVideo
#if canImport(VideoToolbox)
    import VideoToolbox
#endif
#if canImport(UIKit)
    import UIKit
#elseif canImport(AppKit)
    import AppKit
#endif

// MARK: - Backend protocol

/// What one call to the processor came back with.
enum SuperResolutionProcessResult {
    /// The scaled frame, with the source's propagating attachments (pixel aspect, colour) copied over.
    case output(CVPixelBuffer)
    /// The processor did not answer within the timeout. The stage treats this as a hang.
    case timeout
    /// No destination buffer could be taken from the pool: the display still holds the last ones.
    case noDestinationBuffer
    /// The source buffer is not IOSurface-backed, which the processor requires.
    case sourceNotIOSurface
    /// The processor reported an error for this frame. `domain` tells which layer refused:
    /// `VTFrameProcessorErrorDomain` is VideoToolbox's own check (its codes are the -197xx set in
    /// VTFrameProcessorErrors.h), anything else came from inside the processor.
    case error(code: Int, domain: String, description: String)
    /// The processor cannot work on this frame for a reason that says nothing about the box or
    /// about its speed: the app is in the background, say, where the GPU is off limits. The
    /// frame passes through unscaled, nothing is counted against the watchdog, and no verdict
    /// is reached; the next frame is offered as usual.
    case skipped(reason: String)
}

/// A frame a pipelined processor has taken and not finished yet: the GPU has the work, and the
/// thread that handed it over has gone back to decoding. The backend makes one in `submit` and
/// calls `finish` exactly once, from any thread, when the frame is done or has failed; the stage
/// asks for the answer from the decode side, and waits for it only when it has to.
final class SuperResolutionPendingFrame: @unchecked Sendable {
    /// What the frame came back as, and what it cost the processor itself (for a GPU: the time
    /// between the GPU starting and finishing the frame's commands), nil when the backend has
    /// no such figure; the frame is then judged by the decode thread's time alone. It is never
    /// the time the frame spent in flight: a frame the GPU finished long ago and nobody
    /// collected (a pause) cost nothing more for that.
    typealias Outcome = (result: SuperResolutionProcessResult, processingSeconds: Double?)

    private let condition = NSCondition()
    private var answer: Outcome?

    init() {}

    /// The frame is done. The first call is the answer; a later one is ignored.
    func finish(_ result: SuperResolutionProcessResult, processingSeconds: Double? = nil) {
        condition.lock()
        if answer == nil { answer = (result, processingSeconds) }
        condition.broadcast()
        condition.unlock()
    }

    /// The answer if the frame is done, without waiting.
    var outcome: Outcome? {
        condition.lock(); defer { condition.unlock() }
        return answer
    }

    /// The answer, waited for up to `timeoutSeconds`; nil when it did not come in that time.
    func wait(timeoutSeconds: Double) -> Outcome? {
        let deadline = Date(timeIntervalSinceNow: timeoutSeconds)
        condition.lock(); defer { condition.unlock() }
        while answer == nil {
            if !condition.wait(until: deadline) { break }
        }
        return answer
    }
}

/// What handing a frame to a backend came back with.
enum SuperResolutionSubmission {
    /// Answered inside the call: a processor that works synchronously, or a refusal that needed
    /// no GPU to reach (no destination buffer, a frame of the wrong shape).
    case finished(SuperResolutionProcessResult)
    /// Taken, and in flight.
    case pending(SuperResolutionPendingFrame)
}

/// The processor-facing half of the stage: a session for one source size, one factor and one
/// pixel format. `SuperResolutionStage` owns the decisions; this only does what it is told, so a
/// test can stand in a fake and drive the decisions without VideoToolbox.
protocol SuperResolutionBackend: AnyObject, Sendable {
    var outputWidth: Int { get }
    var outputHeight: Int { get }
    /// Starts the session. May take longer than a frame time (Apple: model loading), so the stage
    /// calls it off the decode thread and passes frames through until it returns.
    func start() throws
    /// Processes one frame synchronously, bounded by `timeoutSeconds`.
    func process(_ source: CVPixelBuffer, pts: CMTime, timeoutSeconds: Double) -> SuperResolutionProcessResult
    /// Hands one frame over without waiting for it where the processor can work that way (a GPU
    /// command buffer, committed): the stage keeps the frame's place in line and collects the
    /// answer later. The default is `process`, answered inside the call, which is every
    /// processor that has no such way. Frames are answered in the order they were handed over
    /// or not; the stage keeps the order either way.
    func submit(_ source: CVPixelBuffer, pts: CMTime, timeoutSeconds: Double) -> SuperResolutionSubmission
    /// Ends the session. Called at most once, never while `process` or `submit` is running.
    /// Frames a pipelined backend still has in flight may finish after it: each must still be
    /// answered (`SuperResolutionPendingFrame.finish`), and nothing the GPU still needs for
    /// them may be torn down under it.
    func end()
    /// What the backend knows that a failure report needs: the formats the configuration accepts,
    /// its source attributes, and whether frames are being copied to conform. Empty by default.
    var diagnostics: String { get }
}

extension SuperResolutionBackend {
    var diagnostics: String { "" }

    func submit(_ source: CVPixelBuffer, pts: CMTime, timeoutSeconds: Double) -> SuperResolutionSubmission {
        .finished(process(source, pts: pts, timeoutSeconds: timeoutSeconds))
    }
}

/// One frame on its way from the stage to the renderer, with the presentation time and the
/// HDR10+ payload it came in with: a frame that was in flight comes out of a later call than
/// the one that brought it, so its time and payload travel with it.
struct SuperResolutionFrame {
    let pixelBuffer: CVPixelBuffer
    let pts: CMTime
    let hdr10PlusData: Data?
    /// True when the stage held the frame back: it comes out of a later call than the one that
    /// brought it in. Such a frame was decoded some time before it is handed on, and a seek
    /// may have flushed the renderer in between, so whoever enqueues it says which flush
    /// generation it was decoded in (`SampleBufferRenderer.enqueue(decoded:...)`).
    var held = false
}

extension SampleBufferRenderer {
    /// A decoded frame on its way to the display queue, through the session's super resolution
    /// stage when there is one: what the software host's decoder callback calls. The stage
    /// answers with the frames that are ready, which is this frame at once while it is not
    /// scaling and may be none, one or several while it holds frames in flight
    /// (`SuperResolutionStage.feed`); each goes into the reorder buffer with its own time.
    ///
    /// The renderer's flush generation is read once, before the stage sees the frame. The
    /// stage drops what it still holds from an earlier generation (a seek flushed the
    /// renderer), and a frame it did hold back is enqueued only if that generation still
    /// stands at the moment it goes in, so no picture of the position before a seek is put in
    /// front of the pictures after it. A frame that passes straight through is enqueued as it
    /// always was.
    func enqueue(decoded pixelBuffer: CVPixelBuffer, pts: CMTime, hdr10PlusData: Data?,
                 through stage: SuperResolutionStage?) {
        guard let stage else {
            enqueue(pixelBuffer: pixelBuffer, pts: pts, hdr10PlusData: hdr10PlusData)
            return
        }
        let generation = flushGeneration
        for frame in stage.feed(pixelBuffer, pts: pts, hdr10PlusData: hdr10PlusData, epoch: generation) {
            enqueue(pixelBuffer: frame.pixelBuffer, pts: frame.pts, hdr10PlusData: frame.hdr10PlusData,
                    onlyInGeneration: frame.held ? generation : nil)
        }
    }

    /// Ties the stage's tail to the renderer's drain: at the end of media
    /// `drainReorderBuffer` first takes what the stage still holds (`SuperResolutionStage.drain`),
    /// so the last frames are shown and in order. nil unties it (teardown).
    func attach(superResolution stage: SuperResolutionStage?) {
        guard let stage else {
            setUpstreamTail(nil)
            return
        }
        setUpstreamTail { [weak stage] generation in
            stage?.drain(epoch: generation) ?? []
        }
    }
}

/// How a stage asks for a backend: the capability questions and the constructor, as closures so
/// the VideoToolbox family and a test's fake are the same shape.
struct SuperResolutionBackendFamily: Sendable {
    let name: String
    /// The runtime answer to "does this device have the processor at all".
    let isAvailable: @Sendable () -> Bool
    /// The runtime answer to "which factors exist for this exact source size". Empty means none.
    let supportedFactors: @Sendable (_ width: Int, _ height: Int) -> [Float]
    /// A backend for the size, factor and source pixel format, or nil when the processor does not
    /// accept that pixel format at that size (the stage reports `pixfmt`).
    let make: @Sendable (_ width: Int, _ height: Int, _ factor: Float, _ sourcePixelFormat: OSType)
        -> (any SuperResolutionBackend)?
    /// Whether `make` would hand back a backend for this size, factor and pixel format. Asked
    /// where the answer is wanted and a session is not: of a family that refused earlier, when
    /// the plan has to say why nothing runs, and of the next family when one gives a picture
    /// up. By default it is `make` itself, with what it built let go unstarted (a backend
    /// that is built and not started holds no session).
    let canMake: @Sendable (_ width: Int, _ height: Int, _ factor: Float, _ sourcePixelFormat: OSType) -> Bool
    /// Bytes a session holds beyond the destination and conforming pools that
    /// `SuperResolutionPolicy.poolBytes` already charges (intermediate textures, say). Added to
    /// the pool charge before the memory rule is asked, so the rule itself is the same for all.
    let workingBytes: @Sendable (_ width: Int, _ height: Int, _ factor: Float) -> Int64
    /// Why `isAvailable` answered no, for the log (an OS floor, no GPU); empty when it has
    /// nothing to add.
    let availabilityNote: @Sendable () -> String
    /// Whether a refusal with this error is the processor itself saying the picture's
    /// resolution is the reason (VideoToolbox: `VTFrameProcessorError.unsupportedResolution`).
    /// Such a refusal is remembered for the size alone, even from a family that has never
    /// scaled a frame here (`SuperResolutionPolicy.refusalCoversEverySize`). No by default.
    let refusalNamesSize: @Sendable (_ domain: String, _ code: Int) -> Bool
    /// What the family claims for itself on this box, for one `[SuperRes] capability:` line at
    /// the start of a session: the limits its own queries state, the GPU it runs on. Said so
    /// that a report from a box nobody has measured shows the answers behind the decisions;
    /// no decision reads it. Empty when it has nothing to add.
    let capabilityNote: @Sendable () -> String

    init(name: String,
         isAvailable: @escaping @Sendable () -> Bool,
         supportedFactors: @escaping @Sendable (_ width: Int, _ height: Int) -> [Float],
         make: @escaping @Sendable (_ width: Int, _ height: Int, _ factor: Float, _ sourcePixelFormat: OSType)
             -> (any SuperResolutionBackend)?,
         canMake: (@Sendable (_ width: Int, _ height: Int, _ factor: Float, _ sourcePixelFormat: OSType) -> Bool)? = nil,
         workingBytes: @escaping @Sendable (_ width: Int, _ height: Int, _ factor: Float) -> Int64 = { _, _, _ in 0 },
         availabilityNote: @escaping @Sendable () -> String = { "" },
         refusalNamesSize: @escaping @Sendable (_ domain: String, _ code: Int) -> Bool = { _, _ in false },
         capabilityNote: @escaping @Sendable () -> String = { "" }) {
        self.name = name
        self.isAvailable = isAvailable
        self.supportedFactors = supportedFactors
        self.make = make
        self.canMake = canMake ?? { make($0, $1, $2, $3) != nil }
        self.workingBytes = workingBytes
        self.availabilityNote = availabilityNote
        self.refusalNamesSize = refusalNamesSize
        self.capabilityNote = capabilityNote
    }

    /// The families a stage tries, in order: VideoToolbox's machine-learned scaler first, because
    /// where it runs it is the better picture, then MetalFX's spatial scaler, which runs on GPUs
    /// the first one refuses (the Apple TV 4K's A12 advertises the VideoToolbox scaler and then
    /// refuses every frame; see `VTSuperResolutionBackend`). The second is used when the first is
    /// absent, when it refused every attempt (`unusable`, in the same session and remembered for
    /// the process), or when its session failed to start.
    static var platformDefault: [SuperResolutionBackendFamily] {
        [videoToolbox, metalFXSpatial].compactMap { $0 }
    }

    /// VideoToolbox's low-latency super resolution scaler, where the OS has it. nil below the 26
    /// SDK floors, on the simulator (Apple wraps the classes in `#if !TARGET_OS_SIMULATOR`) and on
    /// platforms without VideoToolbox.
    static var videoToolbox: SuperResolutionBackendFamily? {
        #if canImport(VideoToolbox) && !targetEnvironment(simulator)
            if #available(tvOS 26.0, iOS 26.0, macOS 26.0, visionOS 26.0, *) {
                return SuperResolutionBackendFamily(
                    name: "VTLowLatencySuperResolutionScaler",
                    isAvailable: { VTSuperResolutionBackend.isAvailable },
                    supportedFactors: { VTSuperResolutionBackend.supportedFactors(width: $0, height: $1) },
                    make: { VTSuperResolutionBackend(width: $0, height: $1, factor: $2, sourcePixelFormat: $3) },
                    refusalNamesSize: { VTSuperResolutionBackend.refusalNamesSize(domain: $0, code: $1) },
                    capabilityNote: { VTSuperResolutionBackend.capabilityNote })
            }
        #endif
        return nil
    }
}

// MARK: - Stage

/// The software path's super resolution stage: sits between the decoder callback and
/// `SampleBufferRenderer.enqueue`, and either hands back a scaled frame or the frame it was given.
///
/// Decisions, in order, each from a runtime answer and never from a device list:
/// 1. the host asked (`LoadOptions.superResolution == .automatic`), else `off(setting)`;
/// 2. a processor family exists here, else `off(unavailable)`; where more than one does, each
///    that has not refused this picture this process (`SuperResolutionRefusalMemory`: every
///    size while the family has never scaled a frame here, this size once it has) is asked 3
///    to 5 about the picture, in order, and the first that has a session for it is used: a
///    family that lists nothing for a size, or only what the display, the memory left or the
///    pixel format rules out, hands that size to the next. The next also takes over in the
///    same session when the first refuses its first frame at every factor;
/// 3. the runtime query offers a factor for the source's exact size, else `off(no-factor)`;
/// 4. a factor's output fits the display (`SuperResolutionPolicy.chooseFactor`), else
///    `off(fits-display)`, and its pools fit the memory left, else `off(memory)`;
/// 5. the processor accepts the decoder's pixel format at that size, else `off(pixfmt)`;
/// 6. the box is not already thermally serious, else `off(thermal)`.
///
/// When no family has a session for the picture, the reason is the most any of them could say
/// (the first in order that is not `no-factor`), and the line names every family asked.
///
/// Before any of 3 to 6: a picture whose transfer function says HDR (PQ or HLG) is `off(pixfmt)`.
///
/// Then the session starts off the decode thread (frames pass through meanwhile), and once it is
/// up every frame is handed to the processor from the decode thread (`feed`). A processor that
/// can take a frame without being waited for (the MetalFX family: a command buffer, committed)
/// keeps it in flight while the decode thread goes back to decoding; the stage holds the frame's
/// place and hands it to the renderer, in order and with its own timestamp, from a later call,
/// at most `SuperResolutionPolicy.maxFramesInFlight` frames behind. A processor that cannot is
/// waited for inside the call, with a hard timeout, as before. Either way a session's first
/// frame is waited for: its answer is what says whether the processor works on this box.
///
/// A session that does not keep up (`slow`: the processor's median over its line for long
/// enough, or the decode thread kept waiting over the last half second; its first thirty
/// frames, the warm-up, are not judged) is replaced once by a session at the next factor down, where one is on offer; when
/// that one is slow too or there is none, the picture goes to the next family that lists its
/// size, which gets its own largest factor and its own one step. A factor that was slow by the
/// processor's figure alone, with the decode thread never kept and every frame delivered, is
/// not given up for that: the GPU may only have been busy with something else for a while. It
/// is stepped away from as above and tried again after a cool-off of 30 s, then 60 s, then
/// 120 s (`SuperResolutionPolicy.slowRetryCoolOffSeconds`), each time with its own warm-up,
/// and given up for the session when it is slow after the last. The stage turns itself off
/// for the rest of the session (`SuperResolutionWatchdog`) when no family is left that keeps
/// up, when a frame stalls or does not come back, when the display
/// layer reports sustained drops, on a processor error, on a thermal-state change to serious or
/// critical, and when the engine is asked to shed memory. Every exit is plain playback: the
/// frames in hand go to the renderer, scaled if the processor finished them and as they came if
/// not, and the picture changes size once, back to the source size.
///
/// Thread model: `feed`, `drain` and `process` are the decode side, one caller at a time
/// (`feedLock`). Everything else may come from any thread and only flips state under `lock`; a
/// backend is ended either by the caller that finds the decode side outside a backend call or by
/// the decode side after the call that was running, and in both cases possibly with frames
/// still in flight on the GPU, which the stage then only hands on (or, at `shutdown`, drops).
final class SuperResolutionStage: @unchecked Sendable {

    private enum State {
        /// No frame seen yet, or a size change just reset the plan.
        case idle
        /// A session is starting for this size; frames pass through.
        case planning(width: Int, height: Int)
        /// Processing.
        case active(backend: any SuperResolutionBackend, family: SuperResolutionBackendFamily,
                    factor: Float, width: Int, height: Int)
        /// Off. For the rest of the session, with one exception: off as `slow` with a factor
        /// waiting to be tried again (`slowRetry`), which the decode side ends when the
        /// cool-off is over. Nothing else restarts it.
        case off(reason: String)
    }

    let mode: SuperResolutionMode
    let path: String
    /// The display's pixel size the factor is chosen against. Conservative when unknown: 1080p
    /// never over-scales for any HD set, and still admits 720p at 1.5 and SD at 2.
    let displaySize: CGSize
    static let fallbackDisplaySize = CGSize(width: 1920, height: 1080)
    /// `displaySize` in whole pixels, for the factor choice and the log
    /// (`SuperResolutionPolicy.wholeNumber`: a size however large is still a whole number).
    private var displayPixels: (width: Int, height: Int) {
        (SuperResolutionPolicy.wholeNumber(Double(displaySize.width)),
         SuperResolutionPolicy.wholeNumber(Double(displaySize.height)))
    }

    /// Every family handed in, in the order they are tried, and whether each exists on this
    /// device (asked once, when the stage is built).
    private let families: [SuperResolutionBackendFamily]
    private let availability: [Bool]
    private let memory: SuperResolutionRefusalMemory
    private let thermalState: @Sendable () -> ProcessInfo.ThermalState
    private let availableMemory: @Sendable () -> UInt64?
    private let onStatus: (@Sendable (SuperResolutionStatus) -> Void)?
    /// Where the stage's `[SuperRes]` lines go: the engine log, unless a test wants to read them.
    private let emit: @Sendable (String) -> Void
    /// The time, in seconds on a clock that only goes forward: what a cool-off is counted on
    /// (`SuperResolutionPolicy.slowRetryCoolOffSeconds`), and when a try came on. The machine's
    /// uptime, unless a test wants to move it: it stops while the box sleeps, and so does the
    /// picture.
    private let clock: @Sendable () -> Double
    /// What the memory's "until" is counted on (`SuperResolutionRefusalMemory.rememberSlow`):
    /// a clock that runs while the box sleeps (`sleepCountingSeconds`), unless a test wants to
    /// move it. The memory outlives the session and the hour is an hour of the evening: an
    /// Apple TV asleep for the night has not spent it, by uptime, and would have woken with
    /// the factor still held for the time it had left.
    private let memoryClock: @Sendable () -> Double

    private let lock = NSLock()
    private var state: State = .idle
    private var watchdog = SuperResolutionWatchdog()
    /// True while the decode side is inside a call to the backend (`submit`). A backend is
    /// never ended under such a call; it may be ended with frames in flight on the GPU.
    private var backendBusy = false
    /// A backend that must be ended once the call it is in returns.
    private var pendingEnd: (any SuperResolutionBackend)?
    /// A slow verdict reached from outside the decode side (`notePlaybackSecond`), for the
    /// session that is scaling: carried out by the next frame that session settles. It
    /// stands for one second at most, and only while the picture goes on: the next second
    /// the host reports either reaches it again or takes it back, and a flush of the
    /// renderer seen from the decode side takes it back at once.
    private var pendingVerdict: SuperResolutionWatchdog.Trip?
    /// Which session was scaling, past its warm-up, at the host's last 1 Hz sample, the
    /// renderer's flush generation then, and whether any frame was offered to the session
    /// in the second that ended there; nil when none was scaling. A second is judged for
    /// delivery only between two samples that agree and that both saw frames offered.
    private var secondMark: (session: UInt64, generation: UInt64?, offered: Bool)?
    /// Frames handed to the scaling session since the host's last sample. A second in which
    /// this stayed at nothing is one the stage was not fed in, whatever the clock did.
    private var offeredSinceSample = 0
    /// The renderer's flush generation of the last frame fed, to see a flush from the decode
    /// side (`dropFramesFromBefore`). Guarded by `lock`.
    private var lastFedEpoch: UInt64?
    /// Whether this session's first judged second has been logged.
    private var loggedDelivery = false
    /// A frame handed to the processor and not yet handed on to the renderer.
    private struct InFlightFrame {
        let id: UInt64
        /// The frame as it came in: what goes out if the processor does not answer with one.
        let frame: SuperResolutionFrame
        /// The renderer's flush generation when it was decoded (`feed`).
        let epoch: UInt64?
        /// Which session took it (`sessionSerial` then).
        let session: UInt64
        let submission: SuperResolutionSubmission
        /// What handing it over cost the calling thread.
        let submitSeconds: Double
        /// The decode thread's budget and the frame period in force when it went in.
        let budgetSeconds: Double
        let periodSeconds: Double
    }
    /// The frames the stage holds, oldest first. Appended and removed from the front on the
    /// decode side only; emptied from any thread by `shutdown`. Guarded by `lock`.
    private var inFlightFrames: [InFlightFrame] = []
    private var nextInFlightID: UInt64 = 0
    /// Counts sessions as they come up, so a frame knows whether the session that took it is
    /// still the one scaling.
    private var sessionSerial: UInt64 = 0
    /// Serialises the decode-side entries (`feed`, `drain`, `process`). They come from one
    /// thread at a time by the host's design (the decoder's lock, and the hardware decoder's
    /// flush before a drain); this makes that a fact of the stage instead of an assumption.
    /// Never taken by the outside signals, so none of them can wait behind the GPU.
    private let feedLock = NSLock()
    /// The id of the frame the decode-side call now running handed to the processor, 0 when it
    /// handed none: a frame settled under any other id was held back (`SuperResolutionFrame.held`).
    /// Decode side only, under `feedLock`.
    private var entryOfThisCall: UInt64 = 0
    private var lastPTSSeconds: Double?
    private var framePeriodSeconds: Double?
    /// Factors the processor refused on the first frame for the current source size, so the
    /// next plan tries the next one down. Cleared when the source changes size.
    private var triedFactors: [Float] = []
    /// The family `triedFactors` were refused by (or stepped down in). The list is that
    /// family's own: another family asked about the same picture starts from its largest factor.
    private var triedFamily = ""
    /// Whether a session for the current source size was already replaced by one at a lower
    /// factor because it was slow. One step is all a picture size gets; cleared with
    /// `triedFactors` when the source changes size.
    private var steppedDown = false
    /// Families judged slow at the current source size in this playback session, after their
    /// one step down: not asked about this size again in it. Not remembered beyond the session
    /// (slow is a measurement of this session, not a refusal); cleared when the source changes
    /// size, because a family too slow for one picture may keep up with a smaller one.
    private var slowFamilies: [String] = []
    /// Families whose session failed to start in this playback session; not tried again in it.
    private var failedFamilies: [String] = []
    /// A level (a family at a factor) that was slow by the processor's figure alone and is
    /// waiting to be tried again (`SuperResolutionPolicy.slowRetryCoolOffSeconds`).
    private struct SlowRetry {
        let family: String
        let factor: Float
        let width: Int
        let height: Int
        /// Which retry of this level it will be (1 is the first).
        let attempt: Int
        /// When its verdict was reached and what it said, for the line.
        let verdictAt: Double
        let verdict: String
        /// When it may be tried: the cool-off after the last slow verdict by the processor's
        /// figure alone at this picture size, put off while the display drops frames.
        var dueAt: Double
        /// The walk as it stood while the level was scaling, put back when it is tried again.
        let triedFactors: [Float]
        let steppedDown: Bool
        let slowFamilies: [String]
    }
    /// The level waiting to be tried again, nil when none is. One at a time: when a level
    /// below it is slow by the processor's figure alone as well (a spell heavy enough for
    /// both), the one waiting is still the one tried, and no sooner than that verdict's own
    /// cool-off. Cleared by anything that ends the retries: any other kind of slow, any
    /// other reason to be off, a new picture size. Guarded by `lock`.
    private var slowRetry: SlowRetry?
    /// How often each level has been tried again for the current picture size.
    private var slowRetries = SuperResolutionSlowRetries()
    /// Levels given up for good for the current picture size in this session: slow by more
    /// than the processor's figure, or slow by that figure on every try. Never planned and
    /// never stepped to again, whatever walk a retry puts back. Cleared with the walk.
    private var givenUpLevels: [(family: String, factor: Float)] = []
    /// Whether the session now scaling (or starting) is a level being tried again.
    private var sessionIsRetry = false
    /// When the warm-up of the try now running ended, on `clock`; nil until it has. A try is
    /// the session that came on for this picture size, or the one a retry started; a step
    /// down or hand-over it leads to is part of the same try. A slow verdict by the
    /// processor's figure alone is counted against its factor only when it came soon after
    /// this (`SuperResolutionPolicy.slowVerdictCountsWithinSeconds`).
    private var tryWarmUpAt: Double?
    /// Whether the next session to end its warm-up starts a try: set for a new picture size
    /// and for a retry, cleared when that session's warm-up ends.
    private var tryWarmUpPending = true
    private var passthroughWhilePlanning = 0
    private var noDestinationCount = 0
    private var loggedNoDestination = false
    private var loggedSkipped = false
    /// Whether the session that is active has published `on`. It is published when the session's
    /// first scaled frame comes back, not when the session starts: a session that has started
    /// has scaled nothing yet, and on a box whose first family refuses every frame three
    /// sessions start (two factors, then the next family) before one frame is scaled.
    private var publishedOn = false
    private var thermalObserver: NSObjectProtocol?
    private let startQueue = DispatchQueue(label: "aether.superres.start", qos: .userInitiated)

    /// - Parameters:
    ///   - mode: the host's request.
    ///   - displaySize: the presenting display in pixels, nil when unknown.
    ///   - path: the route name for status lines (`VideoRoute.rawValue`).
    ///   - families: the processor families in the order they are tried; defaults to
    ///     `SuperResolutionBackendFamily.platformDefault`.
    ///   - memory: which families refused everything earlier in this process; injected for
    ///     tests, defaults to the process-wide one.
    ///   - thermalState: injected for tests; defaults to the process's own.
    ///   - availableMemory: what the process may still dirty, charged before a pool is built
    ///     (`SuperResolutionPolicy.poolFits`); injected for tests, defaults to `os_proc_available_memory`.
    ///   - onStatus: receives every status change, on the calling thread.
    ///   - log: receives every `[SuperRes]` line the stage writes; defaults to the engine log.
    ///   - clock: seconds on a clock that only goes forward, for the cool-off before a factor
    ///     is tried again; injected for tests, defaults to the machine's uptime.
    ///   - memoryClock: seconds on a clock that runs while the box sleeps, for how long a
    ///     factor slow on every try is remembered; injected for tests, defaults to
    ///     `sleepCountingSeconds`.
    init(mode: SuperResolutionMode,
         displaySize: CGSize?,
         path: String = VideoRoute.software.rawValue,
         families: [SuperResolutionBackendFamily] = SuperResolutionBackendFamily.platformDefault,
         memory: SuperResolutionRefusalMemory = .process,
         thermalState: @escaping @Sendable () -> ProcessInfo.ThermalState = { ProcessInfo.processInfo.thermalState },
         availableMemory: @escaping @Sendable () -> UInt64? = { AetherEngine.availableMemoryBytes() },
         onStatus: (@Sendable (SuperResolutionStatus) -> Void)? = nil,
         log: @escaping @Sendable (String) -> Void = { EngineLog.emit($0, category: .swPlayback) },
         clock: @escaping @Sendable () -> Double = { Double(DispatchTime.now().uptimeNanoseconds) / 1_000_000_000 },
         memoryClock: @escaping @Sendable () -> Double = SuperResolutionStage.sleepCountingSeconds) {
        self.mode = mode
        self.emit = log
        self.clock = clock
        self.memoryClock = memoryClock
        self.path = path
        // A size that is not a pair of finite, positive numbers is no size: the stage assumes
        // the fallback, as for a display it was told nothing about.
        self.displaySize = displaySize.flatMap {
            $0.width.isFinite && $0.height.isFinite && $0.width > 0 && $0.height > 0 ? $0 : nil
        } ?? Self.fallbackDisplaySize
        self.families = families
        // A stage that is off by setting asks no processor anything.
        let availability = mode == .off ? families.map { _ in false } : families.map { $0.isAvailable() }
        self.availability = availability
        self.memory = memory
        self.thermalState = thermalState
        self.availableMemory = availableMemory
        self.onStatus = onStatus
        if mode == .off {
            state = .off(reason: "setting")
            publish(.off(reason: "setting", path: path))
            return
        }
        let roll = zip(families, availability).map { family, available -> String in
            if !available {
                let note = family.availabilityNote()
                return "\(family.name)=unavailable" + (note.isEmpty ? "" : "(\(note))")
            }
            if memory.refusal(for: family.name) != nil {
                return "\(family.name)=unusable(refused earlier this app session)"
            }
            // Refused for some picture sizes only: still asked about every other size. And
            // slow on every try at some factor of some size, earlier: not started for a while.
            let sizes = memory.refusedSizes(for: family.name)
            let slow = memory.slowLevels(for: family.name, now: memoryClock())
            var notes: [String] = []
            if !sizes.isEmpty { notes.append("refused \(sizes.joined(separator: ",")) earlier this app session") }
            if !slow.isEmpty { notes.append("slow at \(slow.joined(separator: ", "))") }
            return "\(family.name)=available" + (notes.isEmpty ? "" : "(\(notes.joined(separator: "; ")))")
        }.joined(separator: " ")
        guard availability.contains(true) else {
            state = .off(reason: "unavailable")
            emit("[SuperRes] off reason=unavailable (no super resolution processor on this OS or device) backends: \(roll.isEmpty ? "none" : roll)")
            publish(.off(reason: "unavailable", path: path))
            return
        }
        emit("[SuperRes] backends: \(roll)")
        // What each family that exists here claims for itself, one line each: the first report
        // from a box nobody has measured has to show the answers, not only the decisions.
        for (family, available) in zip(families, availability) where available {
            let note = family.capabilityNote()
            if !note.isEmpty { emit("[SuperRes] capability: \(family.name) \(note)") }
        }
        thermalObserver = NotificationCenter.default.addObserver(
            forName: ProcessInfo.thermalStateDidChangeNotification, object: nil, queue: nil
        ) { [weak self] _ in
            guard let self else { return }
            let now = self.thermalState()
            if SuperResolutionPolicy.thermalStateStopsProcessing(now) {
                self.disable(reason: "thermal", detail: "state=\(Self.thermalName(now))")
            }
        }
    }

    /// A stage with one family or none: what a test with a single fake wants.
    convenience init(mode: SuperResolutionMode,
                     displaySize: CGSize?,
                     path: String = VideoRoute.software.rawValue,
                     family: SuperResolutionBackendFamily?,
                     memory: SuperResolutionRefusalMemory = .process,
                     thermalState: @escaping @Sendable () -> ProcessInfo.ThermalState = { ProcessInfo.processInfo.thermalState },
                     availableMemory: @escaping @Sendable () -> UInt64? = { AetherEngine.availableMemoryBytes() },
                     onStatus: (@Sendable (SuperResolutionStatus) -> Void)? = nil) {
        self.init(mode: mode, displaySize: displaySize, path: path, families: family.map { [$0] } ?? [],
                  memory: memory, thermalState: thermalState, availableMemory: availableMemory, onStatus: onStatus)
    }

    /// Seconds on a clock that keeps counting while the machine sleeps and is not adjusted:
    /// `CLOCK_MONOTONIC_RAW`, which is `mach_continuous_time` in nanoseconds. (`CLOCK_MONOTONIC`
    /// counts sleep too, but is subject to the system's time adjustments: on the Mac that ran
    /// the suite it read 7 s behind the uptime.) What the memory of a factor slow on every try
    /// is counted on.
    static func sleepCountingSeconds() -> Double {
        Double(clock_gettime_nsec_np(CLOCK_MONOTONIC_RAW)) / 1_000_000_000
    }

    deinit {
        if let thermalObserver { NotificationCenter.default.removeObserver(thermalObserver) }
        // A backend left active is ended here; `stop()` normally beat us to it.
        if case let .active(backend, _, _, _, _) = state, !backendBusy { backend.end() }
        pendingEnd?.end()
    }

    // MARK: Decode-side entries

    /// One decoded frame in; out come the frames that are ready for the renderer, oldest first,
    /// each with the presentation time and HDR10+ payload it came in with. What the host calls
    /// for every frame the decoder delivers.
    ///
    /// While the stage is not scaling (starting, off) that is the frame itself, at once. While
    /// it is, the frame is handed to the processor and the call returns without waiting where
    /// the processor works that way (`SuperResolutionBackend.submit`): the frames that have
    /// come back since the last call are returned, in the order they went in, and the rest
    /// stay with the stage, at most `SuperResolutionPolicy.maxFramesInFlight` of them. A call
    /// that would leave more waits for the oldest. So the answer is none, one or several
    /// frames, never one out of order, and every frame handed in comes out exactly once: of a
    /// later `feed`, of `drain`, or not at all when it was in flight across a flush (`epoch`)
    /// or the session was torn down (`shutdown`).
    ///
    /// - Parameter epoch: the renderer's flush generation as the frame was decoded, nil when
    ///   the caller has no renderer to flush. When it moves on, the frames still held belong
    ///   to a position the viewer has left (a seek flushed the renderer) and are dropped
    ///   instead of being handed over after the flush.
    func feed(_ pixelBuffer: CVPixelBuffer, pts: CMTime, hdr10PlusData: Data? = nil,
              epoch: UInt64? = nil) -> [SuperResolutionFrame] {
        feedLock.lock(); defer { feedLock.unlock() }
        entryOfThisCall = 0
        var out: [SuperResolutionFrame] = []
        dropFramesFromBefore(epoch)
        accept(SuperResolutionFrame(pixelBuffer: pixelBuffer, pts: pts, hdr10PlusData: hdr10PlusData),
               epoch: epoch, into: &out)
        return out
    }

    /// Every frame the stage still holds, waited for and handed over in order: for the end of
    /// media, before the renderer drains its own reorder buffer. Frames from before a flush
    /// are dropped as in `feed`. Each wait is bounded by the processing timeout.
    func drain(epoch: UInt64? = nil) -> [SuperResolutionFrame] {
        feedLock.lock(); defer { feedLock.unlock() }
        entryOfThisCall = 0
        var out: [SuperResolutionFrame] = []
        dropFramesFromBefore(epoch)
        collect(into: &out, everything: true)
        return out
    }

    /// The one-in, one-out form: the frame to show for this decoded frame, scaled when the
    /// stage is active and the processor answered, otherwise the frame that came in. The frame
    /// is waited for, so the whole of its processing is the caller's time and is judged as
    /// such. Not to be mixed with `feed` on one stage: a frame `feed` left in flight would be
    /// collected here and not returned.
    func process(_ pixelBuffer: CVPixelBuffer, pts: CMTime) -> CVPixelBuffer {
        feedLock.lock(); defer { feedLock.unlock() }
        entryOfThisCall = 0
        var out: [SuperResolutionFrame] = []
        accept(SuperResolutionFrame(pixelBuffer: pixelBuffer, pts: pts, hdr10PlusData: nil), epoch: nil, into: &out)
        collect(into: &out, everything: true)
        return out.last?.pixelBuffer ?? pixelBuffer
    }

    /// Frames in flight that were decoded before the renderer's last flush are let go: they
    /// are pictures of the position before a seek, and the renderer has already thrown away
    /// everything else from there. The GPU finishes them into buffers nobody holds.
    private func dropFramesFromBefore(_ epoch: UInt64?) {
        guard let epoch else { return }
        lock.lock()
        if let last = lastFedEpoch, last != epoch {
            // The renderer was flushed since the last frame: what the host's seconds had
            // come to was about the position the viewer has left. A verdict that was
            // waiting for its next frame is not carried out by the first frame after a
            // seek, and the second the flush fell in is not judged.
            pendingVerdict = nil
            secondMark = nil
            watchdog.voidSecond()
        }
        lastFedEpoch = epoch
        let before = inFlightFrames.count
        inFlightFrames.removeAll { $0.epoch != nil && $0.epoch != epoch }
        let dropped = before - inFlightFrames.count
        lock.unlock()
        if dropped > 0 {
            emit("[SuperRes] \(dropped) frame(s) in flight dropped: the renderer was flushed (a seek) before they came back")
        }
    }

    /// Takes one decoded frame: straight to `out` when the stage is not scaling, to the
    /// processor when it is. Called with `feedLock` held.
    private func accept(_ frame: SuperResolutionFrame, epoch: UInt64?, into out: inout [SuperResolutionFrame]) {
        let pixelBuffer = frame.pixelBuffer
        let pts = frame.pts
        let width = CVPixelBufferGetWidth(pixelBuffer)
        let height = CVPixelBufferGetHeight(pixelBuffer)

        lock.lock()
        if slowRetry != nil {
            lock.unlock()
            tryAgainIfDue(width: width, height: height, into: &out)
            lock.lock()
        }
        switch state {
        case .off:
            // Frames a session still had in flight when it was turned off from outside go
            // out first, so the order is the decoder's.
            let leftovers = !inFlightFrames.isEmpty
            lock.unlock()
            if leftovers { collect(into: &out, everything: true) }
            out.append(frame)

        case let .planning(pw, ph):
            if pw == width, ph == height {
                passthroughWhilePlanning += 1
                let leftovers = !inFlightFrames.isEmpty
                lock.unlock()
                if leftovers { collect(into: &out, everything: true) }
                out.append(frame)
                return
            }
            // The picture changed shape before the session came up; plan again for the new one.
            state = .idle
            resetWalk()
            lock.unlock()
            emit("[SuperRes] size changed while starting (\(pw)x\(ph) -> \(width)x\(height)); replanning")
            accept(frame, epoch: epoch, into: &out)

        case .idle:
            let tried = triedFactors
            let leftovers = !inFlightFrames.isEmpty
            lock.unlock()
            if leftovers { collect(into: &out, everything: true) }
            // HDR is left alone, by every family and at every size (`isHDRTransfer`). The app
            // reads `pixfmt` as "not a kind of video this works on", which is the right word.
            let transfer = CVBufferCopyAttachment(pixelBuffer, kCVImageBufferTransferFunctionKey, nil) as? String
            if SuperResolutionPolicy.isHDRTransfer(transfer) {
                setOff(reason: "pixfmt", width: width, height: height,
                       detail: "src=\(width)x\(height) pixfmt=\(Self.fourCC(CVPixelBufferGetPixelFormatType(pixelBuffer))) transfer=\(transfer ?? "") (HDR pictures are not scaled)",
                       carryDetail: true)
                out.append(frame)
                return
            }
            plan(width: width, height: height, pixelFormat: CVPixelBufferGetPixelFormatType(pixelBuffer),
                 excluding: tried)
            out.append(frame)

        case let .active(backend, _, _, aw, ah):
            if aw != width || ah != height {
                // A live channel changed resolution. End this session and plan for the new size;
                // a keep-up verdict already reached stays (it would have set `.off`).
                state = .idle
                resetWalk()
                resetKeepUp()
                lock.unlock()
                // What the old size's session still has in flight goes out first, as it comes
                // back; then the session ends.
                collect(into: &out, everything: true)
                backend.end()
                emit("[SuperRes] source size changed \(aw)x\(ah) -> \(width)x\(height); ending session and replanning")
                accept(frame, epoch: epoch, into: &out)
                return
            }
            let period = updateFramePeriod(pts: pts)
            let budget = SuperResolutionPolicy.frameBudgetSeconds(framePeriod: period)
            let periodSeconds = period ?? SuperResolutionPolicy.assumedFramePeriodSeconds
            let session = sessionSerial
            backendBusy = true
            offeredSinceSample += 1
            lock.unlock()

            let started = DispatchTime.now().uptimeNanoseconds
            let submission = backend.submit(pixelBuffer, pts: pts,
                                            timeoutSeconds: SuperResolutionWatchdog.processTimeoutSeconds)
            let submitSeconds = Double(DispatchTime.now().uptimeNanoseconds - started) / 1_000_000_000

            lock.lock()
            backendBusy = false
            let toEnd = pendingEnd
            pendingEnd = nil
            nextInFlightID += 1
            entryOfThisCall = nextInFlightID
            inFlightFrames.append(InFlightFrame(
                id: nextInFlightID, frame: frame, epoch: epoch, session: session, submission: submission,
                submitSeconds: submitSeconds, budgetSeconds: budget, periodSeconds: periodSeconds))
            lock.unlock()
            // Turned off from outside while the backend had the call: ended here, after it.
            toEnd?.end()
            // A buffer on loan is rewritten by its pool as soon as this call returns, so the
            // GPU must have read it by then: that frame is waited for, with those ahead of it.
            collect(into: &out, everything: Self.isBorrowed(pixelBuffer))
        }
    }

    /// A new session's figures start from nothing: the watchdog, the frame period, and what
    /// the host's seconds had come to. Called under `lock`.
    private func resetKeepUp() {
        watchdog = SuperResolutionWatchdog()
        lastPTSSeconds = nil
        framePeriodSeconds = nil
        pendingVerdict = nil
        secondMark = nil
        offeredSinceSample = 0
        loggedDelivery = false
        sessionIsRetry = false
    }

    /// A new picture size is asked from the top: every family, every factor, and nothing
    /// waiting to be tried again. Called under `lock`.
    private func resetWalk() {
        triedFactors = []
        triedFamily = ""
        steppedDown = false
        slowFamilies = []
        slowRetry = nil
        slowRetries = SuperResolutionSlowRetries()
        givenUpLevels = []
        tryWarmUpAt = nil
        tryWarmUpPending = true
    }

    /// The level names the retry count is kept by.
    private static func level(_ family: String, _ factor: Float) -> String {
        "\(family)@\(factorText(factor))"
    }

    /// The factors of `family` that are not to be planned or stepped to for a picture of
    /// this size: given up in this session, or slow on every try of an earlier one and still
    /// remembered (`SuperResolutionRefusalMemory.rememberSlow`). Called under `lock` (the
    /// memory has its own lock and calls nothing).
    private func givenUpFactors(_ family: String, width: Int, height: Int) -> [Float] {
        givenUpLevels.filter { $0.family == family }.map(\.factor)
            + memory.slowFactors(for: family, width: width, height: height, now: memoryClock())
    }

    /// How long until the level that is waiting is tried again, in whole seconds, for a line.
    /// Called under `lock`.
    private func secondsUntil(_ time: Double, from now: Double) -> Int {
        max(0, SuperResolutionPolicy.wholeNumber(time - now, rounding: .up))
    }

    /// Tries the level that is waiting again when its cool-off is over: the session scaling
    /// below it (or the family that took the picture over) is ended as for any change of
    /// plan, the walk is put back as it stood while that level was scaling, and the frame in
    /// hand plans it. The new session is judged afresh, with its own warm-up. Asked on every
    /// frame while a level is waiting, from the decode side. Called with `feedLock` held and
    /// `lock` not held.
    private func tryAgainIfDue(width: Int, height: Int, into out: inout [SuperResolutionFrame]) {
        lock.lock()
        guard let retry = slowRetry else { lock.unlock(); return }
        let now = clock()
        guard now >= retry.dueAt else { lock.unlock(); return }
        var ending: (any SuperResolutionBackend)?
        var from = "off"
        switch state {
        case .off:
            break
        case let .active(backend, family, factor, _, _):
            if family.name == retry.family, abs(factor - retry.factor) < 0.001 {
                // Already scaling at that level: nothing to try again.
                slowRetry = nil
                lock.unlock()
                return
            }
            ending = backend
            from = "at \(Self.factorText(factor))x" + (family.name == retry.family ? "" : " on backend=\(family.name)")
        case .idle, .planning:
            // A session is on its way up (the step down's own start): asked again on a later frame.
            lock.unlock()
            return
        }
        slowRetry = nil
        state = .idle
        let samePicture = retry.width == width && retry.height == height
        if samePicture {
            // The walk as it stood while the level was scaling, and nothing above the level:
            // what is tried again is the factor that was slow, never a larger one the memory
            // rule had passed over on the way to it.
            var tried = retry.triedFactors
            if let family = families.first(where: { $0.name == retry.family }) {
                for candidate in family.supportedFactors(width, height)
                where candidate > retry.factor + 0.001 && !tried.contains(where: { abs($0 - candidate) < 0.001 }) {
                    tried.append(candidate)
                }
            }
            triedFactors = tried
            triedFamily = retry.family
            steppedDown = retry.steppedDown
            slowFamilies = retry.slowFamilies
            // A new try: its verdicts are timed from this session's warm-up.
            tryWarmUpAt = nil
            tryWarmUpPending = true
        } else {
            // The picture changed size while the stage was off: it is planned from the top.
            resetWalk()
        }
        resetKeepUp()
        sessionIsRetry = samePicture
        lock.unlock()
        if let ending {
            // What the session being ended still has in flight goes out first, as it comes back.
            collect(into: &out, everything: true)
            ending.end()
        }
        let waited = SuperResolutionPolicy.wholeNumber(now - retry.verdictAt)
        emit("[SuperRes] retry: \(Self.factorText(retry.factor))x again after \(waited)s \(from) (retry \(retry.attempt) of \(SuperResolutionPolicy.slowRetryCoolOffSeconds.count); it was slow by the GPU's figure alone: \(retry.verdict)) src=\(width)x\(height) backend=\(retry.family)"
            + (samePicture ? "" : " (the picture was \(retry.width)x\(retry.height) then; planned afresh)"))
    }

    /// Takes answered frames off the front of the line, in order, and settles each. The front
    /// frame is waited for (bounded by the processing timeout) when `everything` is wanted (a
    /// drain, the one-in-one-out entry); when its session has not had a frame back yet (the
    /// first answer is what says whether the processor works here at all, so nothing runs
    /// ahead of it); when its session has ended (so what it left goes out before anything
    /// newer); and when more than `maxFramesInFlight` are held. (`accept` asks for everything
    /// when the frame it just handed over is in a buffer on loan, `isBorrowed`.) Otherwise an
    /// unanswered front frame ends the pass: nothing behind it may overtake it. Called with
    /// `feedLock` held.
    private func collect(into out: inout [SuperResolutionFrame], everything: Bool) {
        // One timeout is waited out in a pass, not one a frame: a GPU that did not answer
        // for the first is not asked to be waited for again.
        var patient = true
        while true {
            lock.lock()
            guard let head = inFlightFrames.first else { lock.unlock(); return }
            var sessionIsScaling = false
            if case .active = state, head.session == sessionSerial { sessionIsScaling = true }
            let mustWait = everything || !sessionIsScaling || watchdog.processedFrames == 0
                || inFlightFrames.count > SuperResolutionPolicy.maxFramesInFlight
            lock.unlock()

            var outcome: SuperResolutionPendingFrame.Outcome?
            var waitedSeconds = 0.0
            switch head.submission {
            case let .finished(result):
                outcome = (result, nil)
            case let .pending(pending):
                outcome = pending.outcome
                if outcome == nil {
                    guard mustWait else { return }
                    if patient {
                        let started = DispatchTime.now().uptimeNanoseconds
                        outcome = pending.wait(timeoutSeconds: SuperResolutionWatchdog.processTimeoutSeconds)
                        waitedSeconds = Double(DispatchTime.now().uptimeNanoseconds - started) / 1_000_000_000
                        if outcome == nil { patient = false }
                    }
                }
            }
            settle(head, result: outcome?.result ?? .timeout, processingSeconds: outcome?.processingSeconds,
                   waitedSeconds: waitedSeconds, into: &out)
        }
    }

    /// One answered frame: counted, judged, and handed to `out`; and whatever its answer means
    /// for the session (the next factor after a first-frame refusal, the next family, a step
    /// down, off). A frame whose session has ended meanwhile is only handed on: scaled if the
    /// processor finished it, as it came if not. Called with `feedLock` held.
    private func settle(_ entry: InFlightFrame, result: SuperResolutionProcessResult, processingSeconds: Double?,
                        waitedSeconds: Double, into out: inout [SuperResolutionFrame]) {
        let pixelBuffer = entry.frame.pixelBuffer
        // Held back: handed on by a later call than the one that brought it in.
        let held = entry.id != entryOfThisCall
        func outgoing(_ buffer: CVPixelBuffer) -> SuperResolutionFrame {
            SuperResolutionFrame(pixelBuffer: buffer, pts: entry.frame.pts, hdr10PlusData: entry.frame.hdr10PlusData,
                                 held: held)
        }

        lock.lock()
        // Gone meanwhile: the session was torn down from another thread while this frame was
        // being waited for, and what it held was dropped.
        guard inFlightFrames.first?.id == entry.id else { lock.unlock(); return }
        inFlightFrames.removeFirst()
        guard case let .active(backend, family, factor, width, height) = state, entry.session == sessionSerial else {
            lock.unlock()
            if case let .output(scaled) = result { out.append(outgoing(scaled)) } else { out.append(outgoing(pixelBuffer)) }
            return
        }
        let budget = entry.budgetSeconds
        let periodSeconds = entry.periodSeconds
        // What the frame cost the processor itself, and what it cost this thread: handing it
        // over, plus any wait for it. A processor that answers inside the call has one figure.
        let threadSeconds = entry.submitSeconds + waitedSeconds
        let processedBefore = watchdog.processedFrames
        var output = pixelBuffer
        var stopReason: (reason: String, detail: String)?
        /// Set when the processor refused the very first frame and another factor is left.
        var replanFactor: Float?
        /// Set when this family refused the first frame at every factor and another family
        /// is left: (the factors it was tried at, the family that takes over).
        var fallback: (tried: String, next: String, everySize: Bool)?
        /// Set on the session's first scaled frame: the moment the status may say `on`.
        var firstScaledFrame = false
        /// Set when the session was judged slow and a lower factor is left to try: (that
        /// factor, the verdict). The session is replaced by one at that factor, once.
        var stepDown: (to: Float, detail: String)?
        /// Set when the session was judged slow with no step down left in its family and
        /// another family lists this picture: (that family, the verdict). The picture goes
        /// to that family.
        var handOver: (to: String, detail: String)?
        /// What the line that reports a slow verdict adds about trying again.
        var retryNote = ""
        /// The frame that ends the warm-up of a session that starts a try marks when the try
        /// came on (`tryWarmUpAt`).
        func noteTryWarmUp() {
            guard tryWarmUpPending, processedBefore < SuperResolutionWatchdog.warmUpFrames,
                  watchdog.processedFrames >= SuperResolutionWatchdog.warmUpFrames else { return }
            tryWarmUpPending = false
            tryWarmUpAt = clock()
        }
        /// A keep-up verdict on this frame. `slow` gets one step down a factor
        /// (`SuperResolutionPolicy.stepDownFactor`), then the next family that lists the
        /// picture, before it is the end; a stall is the end at once.
        ///
        /// `byProcessorAlone`: the verdict is the processor's figure and nothing else
        /// (`SuperResolutionPolicy.slowIsTheProcessorsAlone`). The session is answered in
        /// the same way, and the level it leaves is tried again after a cool-off, unless it
        /// has had its retries. Any other slow ends the retries for this picture size: the
        /// level it was reached at is given up, and so is one that was waiting, because a
        /// picture that was late with fewer pixels is not helped by more.
        func verdict(_ trip: SuperResolutionWatchdog.Trip, extra: String = "", byProcessorAlone: Bool = false) {
            // Every kind of slow (the processor's median, the thread held, refused buffers)
            // is answered the same way; a stall is the end at once.
            guard trip.reason == "slow" else {
                stopReason = (trip.reason, trip.detail + extra)
                return
            }
            let retries = SuperResolutionPolicy.slowRetryCoolOffSeconds.count
            if byProcessorAlone {
                let now = clock()
                let intoTry = tryWarmUpAt.map { now - $0 } ?? 0
                if let again = slowRetries.noteSlow(level: Self.level(family.name, factor), secondsIntoTry: intoTry) {
                    if !again.counted {
                        // Long after this try came on: something began after the factor had
                        // kept up, which is a spell. Answered with the first cool-off, and
                        // nothing before it counts.
                        retryNote = "; \(SuperResolutionPolicy.wholeNumber(intoTry))s into this try, so taken for a spell and not counted against \(Self.factorText(factor))x"
                    }
                    if var waiting = slowRetry {
                        waiting.dueAt = max(waiting.dueAt, now + again.coolOffSeconds)
                        slowRetry = waiting
                    } else {
                        slowRetry = SlowRetry(
                            family: family.name, factor: factor, width: width, height: height,
                            attempt: again.attempt, verdictAt: now, verdict: trip.detail,
                            dueAt: now + again.coolOffSeconds, triedFactors: triedFactors,
                            steppedDown: steppedDown, slowFamilies: slowFamilies)
                    }
                } else {
                    // Slow soon after coming on, on the first try and on each retry: given up
                    // for this session, and not started for this picture size by the next ones
                    // for a while, so the next tune does not pay the same trials to hear the
                    // same answer. Only a verdict counted gets here: one taken for a spell
                    // starts the count again, so a spell is never remembered.
                    givenUpLevels.append((family.name, factor))
                    let held = memory.rememberSlow(backend: family.name, width: width, height: height,
                                                   factor: factor, now: memoryClock())
                    retryNote = "; slow on each of its \(retries + 1) tries, \(Self.factorText(factor))x is given up for this session and not started again for \(SuperResolutionPolicy.wholeMinutes(held)) min"
                }
                if let waiting = slowRetry {
                    retryNote += "; \(Self.factorText(waiting.factor))x is tried again in \(secondsUntil(waiting.dueAt, from: now))s (retry \(waiting.attempt) of \(retries))"
                }
            } else {
                givenUpLevels.append((family.name, factor))
                if let waiting = slowRetry {
                    slowRetry = nil
                    givenUpLevels.append((waiting.family, waiting.factor))
                    retryNote = "; \(Self.factorText(waiting.factor))x is not tried again (this verdict is not the GPU's figure alone)"
                }
            }
            if !steppedDown,
               let lower = SuperResolutionPolicy.stepDownFactor(
                   current: factor, sourceWidth: width, sourceHeight: height,
                   supportedFactors: family.supportedFactors(width, height),
                   tried: triedFactors + givenUpFactors(family.name, width: width, height: height),
                   displayWidth: displayPixels.width, displayHeight: displayPixels.height) {
                stepDown = (lower, trip.detail + extra)
                return
            }
            // Slow with no step left here: this family is not asked about this picture size
            // again in this session. A machine-learned scaler that cannot keep up at field
            // rate says nothing about a plain GPU pass, so a family that lists the size and
            // has not been tried on it takes over; only with none is slow the end.
            slowFamilies.append(family.name)
            if let next = successor(width: width, height: height,
                                    pixelFormat: CVPixelBufferGetPixelFormatType(pixelBuffer)) {
                handOver = (next.name, trip.detail + extra)
            } else {
                stopReason = (trip.reason, trip.detail + extra)
            }
        }
        switch result {
        case let .output(scaled):
            output = scaled
            if !publishedOn {
                publishedOn = true
                firstScaledFrame = true
                // The family runs on this box: what it refuses from here is about the picture
                // it was handed (`SuperResolutionPolicy.refusalCoversEverySize`).
                memory.noteScaled(backend: family.name)
            }
            // The frame's own verdict, or one the host's seconds reached for this session
            // meanwhile (`notePlaybackSecond`), which is acted on here, on the decode side.
            let outside = pendingVerdict
            pendingVerdict = nil
            let trip = watchdog.noteProcessed(
                seconds: processingSeconds ?? threadSeconds,
                threadSeconds: processingSeconds == nil ? nil : threadSeconds,
                budgetSeconds: budget, periodSeconds: periodSeconds)
            noteTryWarmUp()
            if let trip = trip ?? outside {
                verdict(trip, byProcessorAlone: SuperResolutionPolicy.slowIsTheProcessorsAlone(
                    trip, processorMeasuredApart: watchdog.measuresThread,
                    deliveryVerdictStanding: outside != nil, buffersRefusedInWindow: watchdog.refusedInWindow))
            }
        case .noDestinationBuffer:
            // The display still holds every buffer the pool has: this frame is late by
            // definition, so it counts as a full period by both figures, and as a frame
            // that went out unscaled among scaled ones.
            noDestinationCount += 1
            let trip = watchdog.noteProcessed(seconds: periodSeconds, refused: true,
                                              budgetSeconds: budget, periodSeconds: periodSeconds)
            noteTryWarmUp()
            if let trip {
                if case .refused = trip { verdict(trip) } else { verdict(trip, extra: " noDestination=\(noDestinationCount)") }
            }
        case .timeout:
            stopReason = ("timeout", String(format: "frame did not return within %.0fms",
                                            SuperResolutionWatchdog.processTimeoutSeconds * 1000))
        case .sourceNotIOSurface:
            stopReason = ("no-iosurface", "decoder buffer is not IOSurface-backed src=\(Self.describe(pixelBuffer))")
        case let .error(code, domain, description):
            // Name both sides: what was offered (the decoder frame as it is) and what the
            // configuration accepts, so the report says which one to change.
            let detail = "domain=\(domain) code=\(code) \(description) src=\(Self.describe(pixelBuffer)) \(backend.diagnostics)"
            if watchdog.processedFrames == 0, steppedDown || sessionIsRetry {
                // This family scaled this picture at the factor above and was only too
                // slow there (or at this very factor, which is being tried again).
                // Refusing the factor it stepped down to ends the session, but it is
                // not the box refusing everything: nothing is remembered.
                stopReason = ("error", detail)
            } else if watchdog.processedFrames == 0 {
                // The processor refused the session's first frame after every offer the
                // backend makes (as decoded, a conforming copy, a copy with colour). Try
                // the next factor the query offered for this size; when none is left this
                // family cannot run for this picture, which is remembered for the process so
                // no later tune pays its start again (for every size while the family has
                // never scaled a frame here, for this size once it has), and the next family
                // that lists the size takes over in this same session. Only when none does is
                // the stage off.
                let allTried = triedFactors + [factor]
                let next = SuperResolutionPolicy.nextFactor(
                    sourceWidth: width, sourceHeight: height,
                    supportedFactors: family.supportedFactors(width, height), tried: allTried,
                    displayWidth: displayPixels.width, displayHeight: displayPixels.height)
                if let next {
                    replanFactor = next
                } else {
                    let tried = "[" + allTried.map(Self.factorText).joined(separator: ",") + "]"
                    let everySize = SuperResolutionPolicy.refusalCoversEverySize(
                        hasScaledHere: memory.hasScaled(backend: family.name),
                        refusalNamesTheSize: family.refusalNamesSize(domain, code))
                    let report = "backend=\(family.name) src=\(width)x\(height) factorsTried=\(tried) \(detail)"
                    if everySize {
                        memory.remember(backend: family.name, detail: report)
                    } else {
                        memory.remember(backend: family.name, width: width, height: height, detail: report)
                    }
                    if let next = successor(width: width, height: height,
                                            pixelFormat: CVPixelBufferGetPixelFormatType(pixelBuffer)) {
                        fallback = (tried, next.name, everySize)
                    } else {
                        stopReason = ("unusable", "processor refused the first frame at every factor factorsTried=\(tried) \(detail)")
                    }
                }
            } else {
                stopReason = ("error", detail)
            }
        case .skipped:
            // Not the processor's doing and not its speed (the GPU is off limits while the
            // app is in the background): the frame goes on as it came, nothing is counted
            // and nothing is decided. In particular a session's first frame meeting this
            // is not a refusal, so it can never be remembered as `unusable`.
            break
        }
        let processed = watchdog.processedFrames
        let summary = watchdog.summary
        let standing = watchdog.overLineStanding
        /// Set on a frame that writes the line reporting the session's figures (two seconds
        /// in, twenty seconds in, and every five minutes): how the frames over the line
        /// have come since the last such line.
        let figures = processed != processedBefore
            && (processed == SuperResolutionWatchdog.windowFrames || processed == 1200 || processed % 18000 == 0)
            ? watchdog.takeOverLineFigures() : nil
        let inWindow = watchdog.overLineInWindow
        /// The two lines the session is held to, for the lines that report its figures.
        let lines = String(format: "line=%.1fms thread=%.1fms",
                           periodSeconds * SuperResolutionPolicy.processorShareOfFramePeriod * 1000, budget * 1000)
        /// Set on the frame that ends the warm-up: what those frames cost, for one line.
        let warmUpEnded = processed != processedBefore && processed == SuperResolutionWatchdog.warmUpFrames
            ? watchdog.warmUpSummary : nil
        let pixelFormat = CVPixelBufferGetPixelFormatType(pixelBuffer)
        if let replanFactor {
            triedFactors.append(factor)
            triedFamily = family.name
            let tried = triedFactors
            state = .idle
            resetKeepUp()
            lock.unlock()
            backend.end()
            var refused = ""
            if case let .error(code, domain, _) = result { refused = " (domain=\(domain) code=\(code) \(backend.diagnostics))" }
            emit("[SuperRes] first frame refused at \(Self.factorText(factor))x\(refused); trying \(Self.factorText(replanFactor))x src=\(width)x\(height) backend=\(family.name)")
            out.append(outgoing(pixelBuffer))
            plan(width: width, height: height, pixelFormat: pixelFormat, excluding: tried)
            return
        }
        if let fallback {
            // Same shape as a replan, but for the next family: its own factors, from the top.
            triedFactors = []
            triedFamily = ""
            state = .idle
            resetKeepUp()
            lock.unlock()
            backend.end()
            var refused = ""
            if case let .error(code, domain, _) = result { refused = " domain=\(domain) code=\(code) \(backend.diagnostics)" }
            if fallback.everySize {
                emit("[SuperRes] backend=\(family.name) unusable: refused the first frame at every factor factorsTried=\(fallback.tried)\(refused); remembered for this app session; falling back to backend=\(fallback.next) src=\(width)x\(height)")
            } else {
                emit("[SuperRes] backend=\(family.name) refused the first frame at every factor for \(width)x\(height) factorsTried=\(fallback.tried)\(refused); remembered for this picture size for this app session; falling back to backend=\(fallback.next) src=\(width)x\(height)")
            }
            out.append(outgoing(pixelBuffer))
            // The memory rule is asked from here, with this session's pools given back. Should
            // the next family's not fit, the plan says so: `memory`.
            plan(width: width, height: height, pixelFormat: pixelFormat)
            return
        }
        if let stepDown {
            // Same shape as a replan after a refusal, for a session that ran and was slow.
            // Everything not below the factor being stepped to is out for this picture
            // size: the one that was slow, and any larger one still on offer.
            for candidate in family.supportedFactors(width, height)
            where candidate > stepDown.to + 0.001 && !triedFactors.contains(where: { abs($0 - candidate) < 0.001 }) {
                triedFactors.append(candidate)
            }
            triedFamily = family.name
            steppedDown = true
            let tried = triedFactors
            state = .idle
            resetKeepUp()
            lock.unlock()
            backend.end()
            // No status: the last one published says on, and the next says on at the
            // lower factor when its first frame has been scaled. Frames pass through at
            // source size for as long as the new session takes to start; the frames this
            // session still has in flight follow this one out as the pass goes on.
            emit("[SuperRes] slow at \(Self.factorText(factor))x: \(stepDown.detail) \(summary); stepping down to \(Self.factorText(stepDown.to))x src=\(width)x\(height) backend=\(family.name)\(retryNote)")
            out.append(outgoing(output))
            plan(width: width, height: height, pixelFormat: pixelFormat, excluding: tried)
            return
        }
        if let handOver {
            // The same shape again, for the next family: its own factors from the top, its own
            // one step down. Nothing is remembered beyond this session: slow is a measurement,
            // not a refusal, and the next channel asks this family again.
            triedFactors = []
            triedFamily = ""
            steppedDown = false
            state = .idle
            resetKeepUp()
            lock.unlock()
            backend.end()
            // No status, as for a step down: the last one says on, and the next says on for
            // the family that takes over once it has scaled a frame.
            emit("[SuperRes] slow at \(Self.factorText(factor))x: \(handOver.detail) \(summary); backend=\(family.name) is not asked about \(width)x\(height) again this session; falling back to backend=\(handOver.to) src=\(width)x\(height)\(retryNote)")
            out.append(outgoing(output))
            // Should the family that was to take over have no session after all (its pools do
            // not fit the memory left, which is asked only now that this session has ended),
            // what ended this one is still the answer: slow.
            plan(width: width, height: height, pixelFormat: pixelFormat,
                 otherwise: (reason: "slow",
                             detail: "\(handOver.detail) \(summary) factor=\(Self.factorText(factor)) src=\(width)x\(height) backend=\(family.name)",
                             backend: family.name))
            return
        }
        if let stopReason {
            // Off as slow may still have a level waiting to be tried again; off for any
            // other reason is off for the session.
            if stopReason.reason != "slow", let waiting = slowRetry {
                slowRetry = nil
                retryNote = "; \(Self.factorText(waiting.factor))x is not tried again"
            }
            state = .off(reason: stopReason.reason)
            lock.unlock()
            backend.end()
            emit("[SuperRes] off reason=\(stopReason.reason) \(stopReason.detail) \(summary) factor=\(Self.factorText(factor)) src=\(width)x\(height) backend=\(family.name)\(retryNote)")
            let carriesDetail = stopReason.reason == "error" || stopReason.reason == "no-iosurface"
                || stopReason.reason == "unusable"
            publish(.off(reason: stopReason.reason, path: path, width: width, height: height,
                         detail: carriesDetail ? stopReason.detail + " factor=\(Self.factorText(factor))" : "",
                         backend: family.name))
            // The frame in hand is still good; a scaled frame followed by source-size frames
            // is one size change, which the renderer handles like any other.
            out.append(outgoing(output))
            return
        }
        lock.unlock()
        if firstScaledFrame {
            publish(.on(width: width, height: height, factor: factor, path: path, backend: family.name))
        }
        if case let .skipped(reason) = result, !loggedSkipped {
            loggedSkipped = true
            emit("[SuperRes] frame passed through unscaled and not counted: \(reason) backend=\(family.name)")
        }
        if case .noDestinationBuffer = result, !loggedNoDestination {
            loggedNoDestination = true
            emit("[SuperRes] destination pool exhausted; frame passed through unscaled")
        }
        if let warmUpEnded {
            // The session's first frames, which no rule judges (`SuperResolutionWatchdog`):
            // said once, so a report shows what they cost next to the steady figures.
            emit("[SuperRes] warm-up over: \(warmUpEnded) (not judged) \(lines) factor=\(Self.factorText(factor)) src=\(width)x\(height) backend=\(family.name)")
        }
        if let figures {
            // The figures, two seconds in and now and then after, with how the frames over
            // the line came (`SuperResolutionWatchdog.takeOverLineFigures`). A session whose
            // frames over the line are more than half way to a verdict is not said to be
            // keeping up: a picture that is slow after two and a half seconds (720p on the
            // A12) passes this line on its way there. Nor is one with more than half of
            // the window's frames over the line, wherever the tallies stand at this one
            // frame: with the 720p frames in random order one session in six had a tally
            // just paid down by a few frames inside the line, said it was keeping up, and
            // was off a second and a half later.
            if standing.lead * 2 > standing.limit || inWindow.over * 2 > inWindow.frames {
                emit("[SuperRes] over its line so far: overLine=\(standing.over)/\(standing.frames) lead=\(standing.lead) (slow past \(standing.limit)) \(summary) \(figures) \(lines) factor=\(Self.factorText(factor)) src=\(width)x\(height) backend=\(family.name)")
            } else {
                emit("[SuperRes] keeping up: \(summary) \(figures) \(lines) factor=\(Self.factorText(factor)) src=\(width)x\(height) backend=\(family.name)")
            }
        }
        out.append(outgoing(output))
    }

    // MARK: Planning

    /// The families a session for a picture of this size may be built from, in the order they
    /// are asked: those that exist here, have not refused this picture earlier in this process
    /// (as a family, or at this size), have not failed to start in this session and have not
    /// been too slow for this size in it. Called under `lock` (the memory has its own lock and
    /// calls nothing).
    private func usableFamilies(width: Int, height: Int, alsoExcluding failed: [String]? = nil) -> [SuperResolutionBackendFamily] {
        let failedNow = failed ?? failedFamilies
        let candidates = zip(families, availability).map { family, available in
            SuperResolutionPolicy.BackendCandidate(
                name: family.name, isAvailable: available,
                isRememberedUnusable: memory.refusal(for: family.name, width: width, height: height) != nil,
                failedThisSession: failedNow.contains(family.name),
                slowAtThisSize: slowFamilies.contains(family.name))
        }
        return SuperResolutionPolicy.backendOrder(candidates).map { families[$0] }
    }

    /// The first usable family that could take this picture over: it lists a factor that fits
    /// the display and has a backend for the pixel format. Asked when a family gives a picture
    /// up, after that family has been written off for it, so it is not among the usable ones.
    /// A family that is usable and lists nothing for the size, or does not take the pixel
    /// format, is no successor: the stage then says what ended the session, not that nothing
    /// lists the size, and no line names a family that has no session for the picture.
    ///
    /// The memory rule is not asked here. The session being given up is still alive with its
    /// pools, so what is left reads short by what that session is about to give back, and a
    /// box with little to spare would turn the next family down for memory it is about to
    /// have. The plan asks it, after the session has ended, and says `memory` (or, for a
    /// picture handed over as slow, `slow`) if the pools do not fit even then.
    /// Called under `lock`.
    private func successor(width: Int, height: Int, pixelFormat: OSType) -> SuperResolutionBackendFamily? {
        usableFamilies(width: width, height: height).first { family in
            // No figure for the memory left: the largest factor listed that fits the display.
            guard let factor = affordableFactor(of: family, width: width, height: height, pixelFormat: pixelFormat,
                                                excluding: givenUpFactors(family.name, width: width, height: height),
                                                available: nil).factor else { return false }
            return family.canMake(width, height, factor, pixelFormat)
        }
    }

    /// What one family answered when the plan asked it about a picture it has no session for.
    private struct FamilyAnswer {
        let family: String
        /// `no-factor`, `fits-display`, `memory` or `pixfmt`.
        let reason: String
        let detail: String
        let carryDetail: Bool
    }

    /// The largest factor `family` lists for the picture that fits the display and whose pools
    /// fit `available`, with every larger one the memory rule turned down on the way. Asks the
    /// family and does arithmetic; nothing is built and nothing is logged.
    private func affordableFactor(of family: SuperResolutionBackendFamily, width: Int, height: Int,
                                  pixelFormat: OSType, excluding tried: [Float], available: UInt64?)
        -> (factor: Float?, bytes: Int64, listed: [Float], refusedForMemory: [(factor: Float, bytes: Int64)]) {
        let listed = family.supportedFactors(width, height)
        var excluded = tried
        var refused: [(factor: Float, bytes: Int64)] = []
        while let candidate = SuperResolutionPolicy.nextFactor(
            sourceWidth: width, sourceHeight: height, supportedFactors: listed, tried: excluded,
            displayWidth: displayPixels.width, displayHeight: displayPixels.height) {
            let bytes = SuperResolutionPolicy.totalBytes(
                SuperResolutionPolicy.poolBytes(sourceWidth: width, sourceHeight: height, factor: candidate,
                                                pixelFormat: pixelFormat),
                family.workingBytes(width, height, candidate))
            if SuperResolutionPolicy.poolFits(poolBytes: bytes, availableBytes: available) {
                return (candidate, bytes, listed, refused)
            }
            refused.append((candidate, bytes))
            excluded.append(candidate)
        }
        return (nil, 0, listed, refused)
    }

    /// Plans a session for a picture of this size: each usable family is asked, in order, for
    /// the largest factor it lists that fits the display and whose pools fit the memory left,
    /// and then for a backend that takes the pixel format; the first family with all of that
    /// is started. A family with no session for this picture hands it to the next: listing
    /// nothing for a size is an answer about that size, not about the box (Apple, DTS forum
    /// thread 821701: a device that reports the scaler as supported can still list nothing
    /// for a resolution). `tried` are factors already refused or stepped away from, and belong
    /// to the family that earned them (`triedFamily`). `verdict` is what to say instead when no
    /// family has a session and the plan was a hand-over from a session that ended slow.
    private func plan(width: Int, height: Int, pixelFormat: OSType, excluding tried: [Float] = [],
                      otherwise verdict: (reason: String, detail: String, backend: String)? = nil) {
        lock.lock()
        let usable = usableFamilies(width: width, height: height)
        let triedBy = triedFamily
        let givenUp = givenUpLevels
        lock.unlock()
        let now = memoryClock()
        // With every family refused, the first that exists still answers the questions about the
        // size, so a source nothing could have scaled keeps its own honest reason.
        let asked = usable.isEmpty ? Array(zip(families, availability).filter { $0.1 }.map { $0.0 }.prefix(1)) : usable
        guard !asked.isEmpty else { return }
        let available = availableMemory()
        var answers: [FamilyAnswer] = []
        var session: (family: SuperResolutionBackendFamily, factor: Float, backend: any SuperResolutionBackend, factorList: String)?
        for family in asked {
            // E-2: the pools are charged to the process's remaining memory BEFORE they exist. A factor
            // whose pools do not fit is refused like a processor refusal: the next factor down is tried,
            // and when none fits this family has no session for the picture (`memory`).
            // Factors this family was slow at on every try of an earlier session, for this
            // picture size, are not started while that is remembered.
            let slowEarlier = memory.slowFactors(for: family.name, width: width, height: height, now: now)
            let choice = affordableFactor(of: family, width: width, height: height, pixelFormat: pixelFormat,
                                          excluding: (family.name == triedBy ? tried : [])
                                              + givenUp.filter { $0.family == family.name }.map(\.factor)
                                              + slowEarlier,
                                          available: available)
            let factorList = "[" + choice.listed.map(Self.factorText).joined(separator: ",") + "]"
            for refused in choice.refusedForMemory {
                emit(
                    "[SuperRes] factor \(Self.factorText(refused.factor))x refused: its pools would take "
                    + "\(refused.bytes >> 20)MB of \(available.map { String($0 >> 20) } ?? "?")MB the process may still use "
                    + "(share \(Int(SuperResolutionPolicy.poolShareOfAvailable * 100))%, floor "
                    + "\(SuperResolutionPolicy.poolFloorBytes >> 20)MB); trying the next factor")
            }
            guard let factor = choice.factor else {
                let refusedForMemory = choice.refusedForMemory.count
                // A factor that fits the display and was passed over only for having been
                // slow on every try earlier: the answer is `slow`, with how long for, not
                // that nothing fits.
                let slowListed = choice.listed.filter { listed in slowEarlier.contains { abs($0 - listed) < 0.001 } }
                let wasSlowEarlier = refusedForMemory == 0 && SuperResolutionPolicy.chooseFactor(
                    sourceWidth: width, sourceHeight: height, supportedFactors: slowListed,
                    displayWidth: displayPixels.width, displayHeight: displayPixels.height) != nil
                let reason = choice.listed.isEmpty ? "no-factor"
                    : (refusedForMemory > 0 ? "memory" : (wasSlowEarlier ? "slow" : "fits-display"))
                var detail = "src=\(width)x\(height) factors=\(factorList) display=\(displayPixels.width)x\(displayPixels.height) backend=\(family.name)"
                if refusedForMemory > 0 {
                    detail += " availableMB=\(available.map { String($0 >> 20) } ?? "?") (every factor's pools refused)"
                } else if wasSlowEarlier {
                    let remaining = memory.slowRemainingSeconds(for: family.name, width: width, height: height, now: now) ?? 0
                    detail += ": slow on every try at \(slowListed.map { Self.factorText($0) + "x" }.joined(separator: ",")) earlier this app session; not started again for \(SuperResolutionPolicy.wholeMinutes(remaining)) min"
                }
                answers.append(FamilyAnswer(family: family.name, reason: reason, detail: detail,
                                            carryDetail: refusedForMemory > 0 || wasSlowEarlier))
                continue
            }
            guard !usable.isEmpty else {
                // Every family on this box already refused every attempt once this app session; do
                // not pay another start to hear it again. A relaunch asks afresh.
                let earlier = families.compactMap { memory.refusal(for: $0.name, width: width, height: height) }
                    .joined(separator: " | ")
                setOff(reason: "unusable", width: width, height: height,
                       detail: "processor refused every attempt earlier this app session: \(earlier)", carryDetail: true)
                return
            }
            let thermalNow = thermalState()
            if SuperResolutionPolicy.thermalStateStopsProcessing(thermalNow) {
                setOff(reason: "thermal", width: width, height: height, detail: "state=\(Self.thermalName(thermalNow)) at start")
                return
            }
            guard let backend = family.make(width, height, factor, pixelFormat) else {
                answers.append(FamilyAnswer(
                    family: family.name, reason: "pixfmt",
                    detail: "src=\(width)x\(height) pixfmt=\(Self.fourCC(pixelFormat)) factor=\(Self.factorText(factor)) backend=\(family.name)",
                    carryDetail: false))
                continue
            }
            session = (family, factor, backend, factorList)
            break
        }
        guard let session else {
            // The plan was to hand a picture on from a session that had ended with a verdict
            // of its own: with nobody to take it, that verdict is the answer.
            if let verdict {
                setOff(reason: verdict.reason, width: width, height: height, detail: verdict.detail,
                       backend: verdict.backend)
                return
            }
            // No family has a session for this picture. When every family asked lists nothing
            // for the size, a family that refused the picture earlier this app session, and so
            // was not asked again, may be the one that lists it: if it would have had a session
            // for this very picture (a factor that fits the display and the memory left, a
            // backend for the pixel format), what the viewer is told is that the processor
            // cannot run for it, not that nothing on the box lists it. A family asked that said
            // more than "I list nothing" (the pixel format, the memory left, the display) said
            // it about this picture, and that is the answer: a refusal of an earlier picture is
            // not, or one film would be answered two ways depending on what was watched before.
            let nobodyAskedListsIt = !usable.isEmpty && answers.allSatisfy { $0.reason == "no-factor" }
            let refusals = !nobodyAskedListsIt ? [] : zip(families, availability).compactMap { family, exists -> String? in
                guard exists,
                      let refusal = memory.refusal(for: family.name, width: width, height: height),
                      let factor = affordableFactor(of: family, width: width, height: height, pixelFormat: pixelFormat,
                                                    excluding: [], available: available).factor,
                      family.canMake(width, height, factor, pixelFormat) else { return nil }
                return refusal
            }
            if !refusals.isEmpty {
                setOff(reason: "unusable", width: width, height: height,
                       detail: "processor refused every attempt earlier this app session: \(refusals.joined(separator: " | "))",
                       carryDetail: true)
                return
            }
            // Otherwise the reason is the most any family asked could say: the first in order
            // that is more than "I list nothing for this size".
            guard let said = answers.first(where: { $0.reason != "no-factor" }) ?? answers.first else { return }
            let others = answers.filter { $0.family != said.family }.map { "backend=\($0.family): \($0.reason)" }
            setOff(reason: said.reason, width: width, height: height,
                   detail: said.detail + (others.isEmpty ? "" : "; also asked " + others.joined(separator: ", ")),
                   carryDetail: said.carryDetail, backend: said.reason == "slow" ? said.family : "")
            return
        }
        let family = session.family
        let factor = session.factor
        let backend = session.backend
        let factorList = session.factorList
        lock.lock()
        guard case .idle = state else { lock.unlock(); return }
        state = .planning(width: width, height: height)
        passthroughWhilePlanning = 0
        lock.unlock()
        let out = SuperResolutionPolicy.scaledSize(width: width, height: height, factor: factor)
        // What the memory rule charged for this session before anything was allocated, and
        // against what: the whole of both pools, plus what the family holds beyond them.
        let working = family.workingBytes(width, height, factor)
        let pools = SuperResolutionPolicy.poolBytes(sourceWidth: width, sourceHeight: height, factor: factor,
                                                    pixelFormat: pixelFormat)
        emit("[SuperRes] memory: pools=\(pools >> 20)MB working=\(working >> 20)MB "
            + "available=\(available.map { String($0 >> 20) } ?? "?")MB "
            + "(share \(Int(SuperResolutionPolicy.poolShareOfAvailable * 100))%, floor \(SuperResolutionPolicy.poolFloorBytes >> 20)MB) "
            + "factor=\(Self.factorText(factor)) src=\(width)x\(height) backend=\(family.name)")
        emit("[SuperRes] planned src=\(width)x\(height) pixfmt=\(Self.fourCC(pixelFormat)) factors=\(factorList) display=\(displayPixels.width)x\(displayPixels.height) -> factor=\(Self.factorText(factor)) out=\(backend.outputWidth)x\(backend.outputHeight) (policy \(out.width)x\(out.height)) backend=\(family.name); starting session")
        startQueue.async { [weak self] in
            guard let self else { backend.end(); return }
            let started = DispatchTime.now().uptimeNanoseconds
            do {
                try backend.start()
            } catch {
                let nsError = error as NSError
                let detail = "backend=\(family.name) domain=\(nsError.domain) code=\(nsError.code) \(error.localizedDescription) \(backend.diagnostics)"
                // A family whose session will not start is left alone for the rest of this
                // playback session (not remembered: a start can fail for a passing reason), and
                // the next family in order is planned from the next frame.
                self.lock.lock()
                if case let .planning(pw, ph) = self.state, pw == width, ph == height,
                   let successor = self.usableFamilies(width: width, height: height,
                                                       alsoExcluding: self.failedFamilies + [family.name]).first {
                    self.failedFamilies.append(family.name)
                    self.triedFactors = []
                    self.triedFamily = ""
                    self.state = .idle
                    self.lock.unlock()
                    emit("[SuperRes] session failed to start \(detail); falling back to backend=\(successor.name) src=\(width)x\(height)")
                    return
                }
                self.lock.unlock()
                self.setOff(reason: "start-failed", width: width, height: height, detail: detail,
                            carryDetail: true, backend: family.name)
                return
            }
            let ms = Double(DispatchTime.now().uptimeNanoseconds - started) / 1_000_000
            self.lock.lock()
            guard case let .planning(pw, ph) = self.state, pw == width, ph == height else {
                // Turned off or replanned while the model loaded.
                self.lock.unlock()
                backend.end()
                return
            }
            self.state = .active(backend: backend, family: family, factor: factor, width: width, height: height)
            self.sessionSerial += 1
            self.publishedOn = false
            let passed = self.passthroughWhilePlanning
            self.lock.unlock()
            // The log says the session is up. The STATUS says `on` when its first frame has been
            // scaled (`process`): until then every frame has gone out as it came, and the
            // processor may yet refuse this session's first frame.
            emit("[SuperRes] on src=\(width)x\(height) factor=\(Self.factorText(factor)) out=\(backend.outputWidth)x\(backend.outputHeight) startSession=\(String(format: "%.0f", ms))ms passthroughFrames=\(passed) path=\(self.path) backend=\(family.name)")
        }
    }

    private func setOff(reason: String, width: Int, height: Int, detail: String, carryDetail: Bool = false,
                        backend: String = "") {
        lock.lock()
        if case .off = state { lock.unlock(); return }
        // Off for any reason but slow is off for the session: nothing is tried again.
        if reason != "slow" { slowRetry = nil }
        state = .off(reason: reason)
        lock.unlock()
        emit("[SuperRes] off reason=\(reason) \(detail)")
        publish(.off(reason: reason, path: path, width: width, height: height, detail: carryDetail ? detail : "",
                     backend: backend))
    }

    // MARK: Outside signals

    /// Turn the stage off for the rest of the session: thermal, memory shed, or the host's choice.
    func disable(reason: String, detail: String = "") {
        lock.lock()
        var backendToEnd: (any SuperResolutionBackend)?
        var size = (0, 0)
        var backendName = ""
        switch state {
        case .off:
            // Off already, and for good, unless a factor is waiting to be tried again: then
            // that wait is over as well, and this is why the stage stays off.
            guard let waiting = slowRetry else {
                lock.unlock()
                return
            }
            size = (waiting.width, waiting.height)
            backendName = waiting.family
            state = .off(reason: reason)
        case .idle, .planning:
            if case let .planning(w, h) = state { size = (w, h) }
            state = .off(reason: reason)
        case let .active(backend, family, _, w, h):
            size = (w, h)
            backendName = family.name
            state = .off(reason: reason)
            if backendBusy { pendingEnd = backend } else { backendToEnd = backend }
        }
        slowRetry = nil
        let summary = watchdog.summary
        lock.unlock()
        backendToEnd?.end()
        emit("[SuperRes] off reason=\(reason) \(detail) \(summary)" + (backendName.isEmpty ? "" : " backend=\(backendName)"))
        publish(.off(reason: reason, path: path, width: size.0, height: size.1, backend: backendName))
    }

    /// The display layer's dropped-frame delta for the last second, from the host's 1 Hz sampler.
    func noteDisplayDrops(_ delta: Int) {
        lock.lock()
        // A factor waiting to be tried again waits until the display has gone a few seconds
        // without dropping a frame: a trial begun while it is still dropping them would be
        // judged by whatever is making it late.
        if delta > 0, var waiting = slowRetry {
            waiting.dueAt = max(waiting.dueAt, clock() + SuperResolutionPolicy.slowRetryQuietSeconds)
            slowRetry = waiting
        }
        guard case let .active(backend, family, factor, w, h) = state,
              watchdog.processedFrames > SuperResolutionWatchdog.warmUpFrames else {
            lock.unlock()
            return
        }
        guard let trip = watchdog.noteDisplayDrops(delta) else { lock.unlock(); return }
        slowRetry = nil
        state = .off(reason: trip.reason)
        var backendToEnd: (any SuperResolutionBackend)?
        if backendBusy { pendingEnd = backend } else { backendToEnd = backend }
        let summary = watchdog.summary
        lock.unlock()
        backendToEnd?.end()
        emit("[SuperRes] off reason=\(trip.reason) \(trip.detail) \(summary) factor=\(Self.factorText(factor)) src=\(w)x\(h) backend=\(family.name)")
        publish(.off(reason: trip.reason, path: path, width: w, height: h, backend: family.name))
    }

    /// One second of playback as the host's 1 Hz sampler saw it: the frames it decoded, how far
    /// the clock moved, and whether the display queue was found full at any time in it
    /// (`SuperResolutionWatchdog.noteSecond` has the rule). The stage adds what only it knows:
    /// a second counts only if one session was scaling, past its warm-up, from the sample
    /// before this one to this one, with no flush of the renderer between them, and frames
    /// were offered to that session both in this second and in the one before it. A channel's
    /// first seconds, a session's own start, a step down and a seek are therefore never judged,
    /// and neither is a second in which the stage was not fed: the clock runs on with no
    /// picture being decoded while an app plays sound in the background (the video packets are
    /// dropped before the decoder), while a keyframe is awaited, and through a break in a
    /// channel's picture, and such a second reads no frames and a display queue that never
    /// filled only because the gate that counts a full queue is asked by a loop that is
    /// feeding video. The second in which the picture comes back began in the gap and is not
    /// judged either.
    ///
    /// A verdict is not acted on here. This comes from the host's sampler, not the decode side,
    /// and what a slow verdict asks for (a step down, the next family) is planned from the
    /// decode side: the verdict is kept and the next frame the session settles carries it out.
    /// It is kept for one second: every later second either reaches it again or takes it back,
    /// so a verdict never waits through a gap for whatever frame comes next.
    ///
    /// - Parameter flushGeneration: the renderer's flush generation at the sample
    ///   (`SampleBufferRenderer.flushGeneration`), nil when the caller has no renderer.
    func notePlaybackSecond(framesDelivered: Int, clockAdvanceSeconds: Double, displayQueueFilled: Bool,
                            flushGeneration: UInt64? = nil) {
        lock.lock()
        // The second the 1 Hz fragment reports on ends here, judged or not.
        watchdog.closeSecond()
        let offered = offeredSinceSample > 0
        offeredSinceSample = 0
        var mark: (session: UInt64, generation: UInt64?, offered: Bool)?
        var session: (family: String, factor: Float, width: Int, height: Int)?
        if case let .active(_, family, factor, width, height) = state,
           watchdog.processedFrames > SuperResolutionWatchdog.warmUpFrames {
            mark = (sessionSerial, flushGeneration, offered)
            session = (family.name, factor, width, height)
        }
        let previous = secondMark
        secondMark = mark
        guard let mark, let previous, let session, previous.session == mark.session,
              previous.generation == mark.generation, mark.offered, previous.offered,
              let period = framePeriodSeconds else {
            watchdog.voidSecond()
            pendingVerdict = nil
            lock.unlock()
            return
        }
        let trip = watchdog.noteSecond(framesDelivered: framesDelivered, clockAdvanceSeconds: clockAdvanceSeconds,
                                       displayQueueFilled: displayQueueFilled, periodSeconds: period)
        pendingVerdict = trip
        // A clock that did not move by about a second (held, or not a number at all) is a
        // second the watchdog did not judge, and there is nothing to say about it: no count
        // of frames can be made of an advance that is not a number.
        guard clockAdvanceSeconds.isFinite,
              SuperResolutionWatchdog.playingClockAdvance.contains(clockAdvanceSeconds) else {
            lock.unlock()
            return
        }
        let behind = watchdog.behindSeconds
        let owed = watchdog.behindPictureOwed
        let wasShort = watchdog.lastSecondWasShort
        let firstJudged = !loggedDelivery
        loggedDelivery = true
        lock.unlock()
        let streamFrames = clockAdvanceSeconds / period
        let expected = SuperResolutionPolicy.wholeNumber(streamFrames)
        let about = "factor=\(Self.factorText(session.factor)) src=\(session.width)x\(session.height) backend=\(session.family)"
        // A short second is said when it is not the only one the tally holds, or is short
        // enough on its own to be half of a verdict (a tenth of a second of picture). A lone
        // second two frames under is what a healthy stream does now and then, and is not
        // worth a line; nor is a second that kept pace while the tally stands.
        let wellShort = (streamFrames - Double(framesDelivered)) * period > SuperResolutionWatchdog.behindPictureSeconds
        if trip == nil, wasShort, behind > 1 || wellShort {
            let standing = String(format: "%.1f frames behind with the worst left out, slow past %.1f",
                                  owed / period, SuperResolutionWatchdog.behindPictureSeconds / period)
            emit("[SuperRes] behind: delivered=\(framesDelivered)/\(expected) this second with the display queue never full (\(behind) short second\(behind == 1 ? "" : "s") counted, \(standing)) \(about)")
        } else if firstJudged, trip == nil {
            // Said once a session, so a report shows what the delivery rule goes by.
            emit("[SuperRes] delivery: \(framesDelivered)/\(expected) frames in the first steady second, clock +\(String(format: "%.2f", clockAdvanceSeconds))s, display queue \(displayQueueFilled ? "filled" : "never full") \(about)")
        }
    }

    /// Session teardown. Ends any session quietly: the engine clears the published status itself.
    func shutdown() {
        lock.lock()
        var backendToEnd: (any SuperResolutionBackend)?
        if case let .active(backend, _, _, _, _) = state {
            if backendBusy { pendingEnd = backend } else { backendToEnd = backend }
        }
        if case .off = state {} else { state = .off(reason: "session-ended") }
        slowRetry = nil
        // What is still in flight is dropped, not handed on: the renderer is flushed next and
        // the decoder is already closed. The GPU finishes those frames into buffers that go
        // straight back to their pool.
        inFlightFrames.removeAll()
        lock.unlock()
        backendToEnd?.end()
    }

    // MARK: Diagnostics

    /// True while frames are being scaled.
    var isActive: Bool {
        lock.lock(); defer { lock.unlock() }
        if case .active = state { return true }
        return false
    }

    /// The off reason, nil while idle, planning or active.
    var offReason: String? {
        lock.lock(); defer { lock.unlock() }
        if case let .off(reason) = state { return reason }
        return nil
    }

    /// One fragment for the host's 1 Hz `[SWDiag]` line.
    var diagFragment: String {
        lock.lock(); defer { lock.unlock() }
        // A factor waiting to be tried again, and in how long: `retry=2x in 24s`.
        let again = slowRetry.map {
            " retry=\(Self.factorText($0.factor))x in \(secondsUntil($0.dueAt, from: clock()))s"
        } ?? ""
        switch state {
        case .idle: return "sr=idle"
        case .planning: return "sr=starting"
        case let .off(reason): return "sr=off(\(reason)\(again))"
        case let .active(_, family, factor, w, h):
            // `thread95` only for a processor whose frames are in flight: there the first two
            // figures are the processor's own time and this is the decode thread's. Then how
            // the frames over the line came: how many of the window's, and the longest run
            // and the highest each tally stood in the second the host last closed.
            let thread = watchdog.measuresThread
                ? String(format: " thread95=%.1fms", watchdog.threadPercentile(0.95) * 1000) : ""
            return String(format: "sr=on(%@x %dx%d p50=%.1fms p95=%.1fms%@ %@%@ %@)",
                          Self.factorText(factor), w, h,
                          watchdog.percentile(0.5) * 1000, watchdog.percentile(0.95) * 1000, thread,
                          watchdog.overLineLastSecond, again, family.name)
        }
    }

    /// The session's keep-up figures as they stand, for a test or a probe.
    var keepUpFigures: SuperResolutionWatchdog {
        lock.lock(); defer { lock.unlock() }
        return watchdog
    }

    // MARK: Helpers

    private func publish(_ status: SuperResolutionStatus) {
        onStatus?(status)
    }

    /// Frame period from consecutive presentation timestamps, smoothed; nil until two frames.
    /// Called under `lock`.
    private func updateFramePeriod(pts: CMTime) -> Double? {
        guard pts.isNumeric else { return framePeriodSeconds }
        let seconds = pts.seconds
        defer { lastPTSSeconds = seconds }
        guard let last = lastPTSSeconds else { return framePeriodSeconds }
        let delta = seconds - last
        guard SuperResolutionPolicy.plausibleFramePeriod(delta) else { return framePeriodSeconds }
        if let current = framePeriodSeconds {
            framePeriodSeconds = current * 0.9 + delta * 0.1
        } else {
            framePeriodSeconds = delta
        }
        return framePeriodSeconds
    }

    /// The presenting display's pixel size, read on the main actor when the stage is built. The
    /// window the display-criteria handshake was given answers first, then any foreground scene;
    /// nil when neither exists (the stage then assumes `fallbackDisplaySize`).
    @MainActor
    static func currentDisplayPixelSize() -> CGSize? {
        #if canImport(UIKit)
            if let provider = DisplayCriteriaController.windowProvider,
               let window = provider() as? UIWindow {
                return window.screen.nativeBounds.size
            }
            let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
            let scene = scenes.first { $0.activationState == .foregroundActive } ?? scenes.first
            return scene?.screen.nativeBounds.size
        #elseif canImport(AppKit)
            guard let screen = NSScreen.main else { return nil }
            return CGSize(width: screen.frame.width * screen.backingScaleFactor,
                          height: screen.frame.height * screen.backingScaleFactor)
        #else
            return nil
        #endif
    }

    /// The attachment that says a decoded frame's buffer is on loan: it belongs to a pool that
    /// will hand the same buffer out again as soon as the decoder's callback returns, whoever
    /// still holds a reference (FFmpeg's hardware frame pool does; the software decoder passes
    /// such a buffer on only when its own copy failed, `SoftwareVideoDecoder.emitInner`).
    static let borrowedBufferKey = "AetherEngine.SuperResolution.BorrowedBuffer"

    /// Marks `buffer` as on loan for the length of the decoder's callback only.
    static func markBorrowed(_ buffer: CVPixelBuffer) {
        CVBufferSetAttachment(buffer, borrowedBufferKey as CFString, kCFBooleanTrue, .shouldNotPropagate)
    }

    static func isBorrowed(_ buffer: CVPixelBuffer) -> Bool {
        CVBufferCopyAttachment(buffer, borrowedBufferKey as CFString, nil) != nil
    }

    static func factorText(_ factor: Float) -> String {
        String(format: "%g", Double(factor))
    }

    static func thermalName(_ state: ProcessInfo.ThermalState) -> String {
        switch state {
        case .nominal: return "nominal"
        case .fair: return "fair"
        case .serious: return "serious"
        case .critical: return "critical"
        @unknown default: return "unknown"
        }
    }

    static func fourCC(_ code: OSType) -> String {
        let bytes = [24, 16, 8, 0].map { UInt8((code >> UInt32($0)) & 0xFF) }
        guard bytes.allSatisfy({ $0 >= 0x20 && $0 < 0x7F }) else { return "0x" + String(code, radix: 16) }
        return String(decoding: bytes, as: UTF8.self)
    }

    /// Colour attachments for a frame whose stream declared none, by the SOURCE picture's height
    /// (`SuperResolutionPolicy.colourStandard`). Only absent keys are set: what the stream did
    /// say, the decoder already attached and a copy already carries.
    ///
    /// For the conforming copy the VideoToolbox family OFFERS its processor (the ladder's third
    /// rung), never for a frame that goes to the display. A displayed frame says what its source
    /// said and nothing more, scaled or not, so the frames of one session are all read the same
    /// way. The system does not go by size for an untagged 4:2:0 buffer (measured on macOS 27,
    /// 2026-11-10: Core Animation and VTPixelTransferSession read it as 601 and Core Image as
    /// 709 at every size from 704x480 to 1920x1080), so a tag on scaled frames only was a
    /// colour change at the moment the stage came on. Stating a default for every undeclared
    /// picture belongs in the decoders, for every frame, as its own change.
    static func addDefaultColour(to buffer: CVPixelBuffer, sourceHeight: Int) {
        let matrix: CFString
        let primaries: CFString
        switch SuperResolutionPolicy.colourStandard(forHeight: sourceHeight) {
        case .ntsc:
            matrix = kCVImageBufferYCbCrMatrix_ITU_R_601_4
            primaries = kCVImageBufferColorPrimaries_SMPTE_C
        case .pal:
            matrix = kCVImageBufferYCbCrMatrix_ITU_R_601_4
            primaries = kCVImageBufferColorPrimaries_EBU_3213
        case .hd:
            matrix = kCVImageBufferYCbCrMatrix_ITU_R_709_2
            primaries = kCVImageBufferColorPrimaries_ITU_R_709_2
        }
        let wanted: [(CFString, CFString)] = [
            (kCVImageBufferYCbCrMatrixKey, matrix),
            (kCVImageBufferColorPrimariesKey, primaries),
            (kCVImageBufferTransferFunctionKey, kCVImageBufferTransferFunction_ITU_R_709_2),
        ]
        for (key, value) in wanted where CVBufferCopyAttachment(buffer, key, nil) == nil {
            CVBufferSetAttachment(buffer, key, value, .shouldPropagate)
        }
    }

    /// The source frame's shape as the processor's contract sees it.
    static func shape(of pixelBuffer: CVPixelBuffer) -> SuperResolutionPolicy.SourceShape {
        var left = 0, right = 0, top = 0, bottom = 0
        CVPixelBufferGetExtendedPixels(pixelBuffer, &left, &right, &top, &bottom)
        return SuperResolutionPolicy.SourceShape(
            pixelFormat: CVPixelBufferGetPixelFormatType(pixelBuffer),
            width: CVPixelBufferGetWidth(pixelBuffer),
            height: CVPixelBufferGetHeight(pixelBuffer),
            isIOSurfaceBacked: CVPixelBufferGetIOSurface(pixelBuffer) != nil,
            extendedPixels: [left, right, top, bottom])
    }

    /// One fragment naming a frame for a report: `420v 704x480 iosurface=yes planes=2
    /// bpr=704/704 ext=0/0/0/0 attachments=[ColorPrimaries,YCbCrMatrix,PixelAspectRatio]`.
    static func describe(_ pixelBuffer: CVPixelBuffer) -> String {
        let shape = shape(of: pixelBuffer)
        let planes = max(1, CVPixelBufferGetPlaneCount(pixelBuffer))
        let bytesPerRow = (0..<planes).map { String(CVPixelBufferGetBytesPerRowOfPlane(pixelBuffer, $0)) }
        var attachments: [String] = []
        if let all = CVBufferCopyAttachments(pixelBuffer, .shouldPropagate) as? [String: Any] {
            attachments = all.keys.map { $0.replacingOccurrences(of: "CVImageBuffer", with: "")
                                            .replacingOccurrences(of: "CVPixel", with: "") }.sorted()
        }
        return "\(fourCC(shape.pixelFormat)) \(shape.width)x\(shape.height)"
            + " iosurface=\(shape.isIOSurfaceBacked ? "yes" : "no") planes=\(planes)"
            + " bpr=\(bytesPerRow.joined(separator: "/"))"
            + " ext=\(shape.extendedPixels.map(String.init).joined(separator: "/"))"
            + " attachments=[\(attachments.joined(separator: ","))]"
    }

    /// A pixel buffer attributes dictionary as one sorted fragment, pixel formats as four
    /// characters: `{ExtendedPixelsBottom=0,ExtendedPixelsRight=0,Height=480,IOSurfaceProperties={},PixelFormatType=420v,Width=704}`.
    static func attributesText(_ attributes: [String: Any]) -> String {
        let parts = attributes.keys.sorted().map { key -> String in
            let value = attributes[key]
            let text: String
            if key == kCVPixelBufferPixelFormatTypeKey as String, let number = value as? NSNumber {
                text = fourCC(number.uint32Value)
            } else if let nested = value as? [String: Any] {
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
}

// MARK: - VideoToolbox backend

#if canImport(VideoToolbox) && !targetEnvironment(simulator)
    /// `VTLowLatencySuperResolutionScalerConfiguration` plus a `VTFrameProcessor` session, for one
    /// source size, factor and pixel format. Destination buffers come from a pool built from the
    /// configuration's own `destinationPixelBufferAttributes`, IOSurface-backed and Metal-compatible
    /// like the decoder's, so the renderer takes them the way it takes decoder output.
    ///
    /// Source frames are offered as the decoder made them when they satisfy the configuration's
    /// `sourcePixelBufferAttributes` (`SuperResolutionPolicy.sourceMismatch`); a frame that does not
    /// is first copied, GPU-side through a `VTPixelTransferSession`, into a pool built from those
    /// attributes. The same copy is tried once more as a retry when the processor refuses the very
    /// first frame of a session even though the frame looked conforming: on one box
    /// (Apple TV 4K A12, tvOS 27.0, 2026-09-25) every session failed on frame one with a generic
    /// error from inside the processor while the identical recipe processes on macOS 27, and a
    /// copy through VideoToolbox's own transfer is the one variable left on this side of the API.
    /// If the retry works the session stays on the copy (one transfer per frame, well inside the
    /// budget); if it fails too, the stage turns off as before and the report names both attempts.
    @available(tvOS 26.0, iOS 26.0, macOS 26.0, visionOS 26.0, *)
    final class VTSuperResolutionBackend: SuperResolutionBackend, @unchecked Sendable {
        typealias Configuration = VTLowLatencySuperResolutionScalerConfiguration

        static var isAvailable: Bool { Configuration.isSupported }

        static func supportedFactors(width: Int, height: Int) -> [Float] {
            Configuration.supportedScaleFactors(frameWidth: width, frameHeight: height)
        }

        /// The one refusal the processor itself puts down to the picture's size: its own error
        /// domain with `unsupportedResolution` (VTFrameProcessorErrors.h). The generic error
        /// the Apple TV 4K's A12 answers every frame with (`com.apple.VideoProcessing`, -1,
        /// from a layer below) is not one.
        static func refusalNamesSize(domain: String, code: Int) -> Bool {
            domain == VTFrameProcessorErrorDomain && code == VTFrameProcessorError.Code.unsupportedResolution.rawValue
        }

        /// What the processor claims for itself, for one line of a report: the smallest and
        /// largest source it takes and, where the OS has the queries (27.0), the scale factors
        /// it knows, each with the largest side and the largest pixel count it takes at that
        /// factor. Said, not used: the question that decides is `supportedFactors` for the
        /// picture's exact size, and Apple's own word is that even a listed size can be
        /// refused (which the stage finds out on the first frame).
        static var capabilityNote: String {
            var parts: [String] = []
            let minimum: CMVideoDimensions? = Configuration.minimumDimensions
            let maximum: CMVideoDimensions? = Configuration.maximumDimensions
            parts.append("min=" + (minimum.map { "\($0.width)x\($0.height)" } ?? "?"))
            parts.append("max=" + (maximum.map { "\($0.width)x\($0.height)" } ?? "?"))
            if #available(tvOS 27.0, iOS 27.0, macOS 27.0, visionOS 27.0, *) {
                let factors = Configuration.supportedScaleFactors
                parts.append("factors=[" + factors.map(SuperResolutionStage.factorText).joined(separator: ",") + "]")
                for factor in factors {
                    let side: Int? = Configuration.maximumDimension(forSpatialScaleFactor: factor)
                    let pixels: Int? = Configuration.maximumPixelCount(forSpatialScaleFactor: factor)
                    parts.append("\(SuperResolutionStage.factorText(factor))x<=\(side.map { String($0) } ?? "?")px/\(pixels.map { String($0) } ?? "?")px")
                }
            }
            return parts.joined(separator: " ")
        }

        /// The most destination buffers the pool will hand out at once: what the reorder buffer,
        /// the display queue and the screen hold between them, with the frames of one packet on
        /// top (`SuperResolutionPolicy.destinationPoolLimit` has the sum). Past this the frame
        /// passes through rather than growing the pool without bound.
        static let destinationPoolLimit = SuperResolutionPolicy.destinationPoolLimit

        /// How the source reaches the processor: as decoded, or copied to conform (with why).
        private enum ConformMode {
            case direct
            case copy(reason: String)
        }

        let outputWidth: Int
        let outputHeight: Int
        private let width: Int
        private let height: Int
        private let sourcePixelFormat: OSType
        private let configuration: Configuration
        private let acceptedFormats: [OSType]
        private let sourceAttributes: [String: Any]
        /// Left, right, top, bottom as the contract states them; -1 for a side it does not name.
        private let requiredExtendedPixels: [Int]
        private let processor = VTFrameProcessor()
        private var pool: CVPixelBufferPool?

        // Conformance copy state. Touched only on the decode thread (`process`, `diagnostics`).
        private var conformMode: ConformMode = .direct
        private var transferSession: VTPixelTransferSession?
        private var sourcePool: CVPixelBufferPool?
        private var retriedWithCopy = false
        private var retryNote = ""
        private var framesOutput = 0
        /// Whether copies get default colour attachments where the frame carries none (the
        /// ladder's third rung was the one accepted).
        private var colourCopies = false

        init?(width: Int, height: Int, factor: Float, sourcePixelFormat: OSType) {
            let configuration = Configuration(frameWidth: width, frameHeight: height, scaleFactor: factor)
            let accepted = configuration.supportedPixelFormats
            guard accepted.contains(sourcePixelFormat) else { return nil }
            self.configuration = configuration
            self.width = width
            self.height = height
            self.sourcePixelFormat = sourcePixelFormat
            acceptedFormats = accepted
            // The SDK types the attributes `[String: any Sendable]`; the pools want plain
            // dictionaries they can hold CF values in, so copy the entries across.
            var source: [String: Any] = [:]
            for (key, value) in configuration.sourcePixelBufferAttributes { source[key] = value }
            sourceAttributes = source
            requiredExtendedPixels = [
                kCVPixelBufferExtendedPixelsLeftKey, kCVPixelBufferExtendedPixelsRightKey,
                kCVPixelBufferExtendedPixelsTopKey, kCVPixelBufferExtendedPixelsBottomKey,
            ].map { (source[$0 as String] as? NSNumber)?.intValue ?? -1 }

            var attributes: [String: Any] = [:]
            for (key, value) in configuration.destinationPixelBufferAttributes { attributes[key] = value }
            let scaled = SuperResolutionPolicy.scaledSize(width: width, height: height, factor: factor)
            let outW = (attributes[kCVPixelBufferWidthKey as String] as? NSNumber)?.intValue ?? scaled.width
            let outH = (attributes[kCVPixelBufferHeightKey as String] as? NSNumber)?.intValue ?? scaled.height
            // Only keys the configuration left out are added, so this merge is what
            // CVPixelBufferCreateResolvedAttributesDictionary would resolve to, with no conflict.
            attributes[kCVPixelBufferWidthKey as String] = outW
            attributes[kCVPixelBufferHeightKey as String] = outH
            if attributes[kCVPixelBufferPixelFormatTypeKey as String] == nil {
                attributes[kCVPixelBufferPixelFormatTypeKey as String] = sourcePixelFormat
            }
            if attributes[kCVPixelBufferIOSurfacePropertiesKey as String] == nil {
                attributes[kCVPixelBufferIOSurfacePropertiesKey as String] = [String: Any]()
            }
            attributes[kCVPixelBufferMetalCompatibilityKey as String] = true
            outputWidth = outW
            outputHeight = outH
            let poolAttributes: NSDictionary = [kCVPixelBufferPoolMinimumBufferCountKey: 4]
            var pool: CVPixelBufferPool?
            let status = CVPixelBufferPoolCreate(kCFAllocatorDefault, poolAttributes,
                                                 attributes as CFDictionary, &pool)
            guard status == kCVReturnSuccess, let pool else { return nil }
            self.pool = pool
        }

        func start() throws {
            try processor.startSession(configuration: configuration)
        }

        var diagnostics: String {
            let accepted = "[" + acceptedFormats.map(SuperResolutionStage.fourCC).joined(separator: ",") + "]"
            let conform: String
            switch conformMode {
            case .direct: conform = "direct"
            case let .copy(reason): conform = "copy(\(reason))"
            }
            return "accepted=\(accepted) srcAttrs=\(SuperResolutionStage.attributesText(sourceAttributes))"
                + " offered=\(conform)" + (retryNote.isEmpty ? "" : " \(retryNote)")
        }

        func process(_ source: CVPixelBuffer, pts: CMTime, timeoutSeconds: Double) -> SuperResolutionProcessResult {
            var offered = source
            var copied = false
            switch conformMode {
            case .copy:
                if let copy = conformedCopy(of: source, colour: colourCopies) { offered = copy; copied = true }
            case .direct:
                let shape = SuperResolutionStage.shape(of: source)
                if let mismatch = SuperResolutionPolicy.sourceMismatch(
                    shape, acceptedFormats: acceptedFormats, requiredWidth: width, requiredHeight: height,
                    requiredExtendedPixels: requiredExtendedPixels) {
                    if let copy = conformedCopy(of: source) {
                        offered = copy
                        copied = true
                        conformMode = .copy(reason: mismatch)
                        EngineLog.emit("[SuperRes] source does not match the configuration (\(mismatch)); copying each frame to conform: src=\(SuperResolutionStage.describe(source)) \(diagnostics)",
                                       category: .swPlayback)
                    } else if mismatch == "no-iosurface" {
                        return .sourceNotIOSurface
                    }
                }
            }

            let started = DispatchTime.now().uptimeNanoseconds
            var result = run(offered, original: source, pts: pts, timeoutSeconds: timeoutSeconds)

            if case let .error(code, domain, description) = result, !copied, !retriedWithCopy, framesOutput == 0 {
                // The processor refused the first frame of the session as decoded. Climb the
                // ladder once, inside the stage's timeout: a copy through VideoToolbox's own
                // transfer into a pool built from the configuration's source attributes, then
                // the same copy carrying colour attachments where the frame had none (an SD
                // subchannel whose stream declares no colour arrives with only its aspect
                // ratio). The first rung that is accepted is used for the rest of the session.
                retriedWithCopy = true
                var attempts = "direct:refused(\(domain)/\(code))"
                let rungs: [(name: String, colour: Bool)] = [("copy", false), ("copy+colour", true)]
                for rung in rungs {
                    let elapsed = Double(DispatchTime.now().uptimeNanoseconds - started) / 1_000_000_000
                    let remaining = timeoutSeconds - elapsed
                    guard remaining > 0.02 else { attempts += ",\(rung.name):no-time"; break }
                    if rung.colour, !Self.lacksColour(source) {
                        attempts += ",copy+colour:skipped(frame carries full colour)"
                        continue
                    }
                    guard let copy = conformedCopy(of: source, colour: rung.colour) else {
                        attempts += ",\(rung.name):copy-failed"
                        continue
                    }
                    let again = run(copy, original: source, pts: pts, timeoutSeconds: remaining)
                    switch again {
                    case .output:
                        attempts += ",\(rung.name):accepted"
                        conformMode = .copy(reason: rung.name)
                        colourCopies = rung.colour
                        retryNote = "attempts=" + attempts
                        EngineLog.emit("[SuperRes] first frame refused as decoded (domain=\(domain) code=\(code) \(description)); accepted as \(rung.name), offering every frame that way from here: src=\(SuperResolutionStage.describe(source)) \(diagnostics)",
                                       category: .swPlayback)
                        result = again
                    case let .error(code2, domain2, _):
                        attempts += ",\(rung.name):refused(\(domain2)/\(code2))"
                    case .timeout:
                        attempts += ",\(rung.name):timeout"
                    case .noDestinationBuffer:
                        attempts += ",\(rung.name):no-destination"
                    case .sourceNotIOSurface:
                        attempts += ",\(rung.name):no-iosurface"
                    case .skipped:
                        attempts += ",\(rung.name):skipped"
                    }
                    if case .output = result { break }
                }
                retryNote = "attempts=" + attempts
            }
            if case .output = result { framesOutput += 1 }
            return result
        }

        /// One processor call: a destination from the pool, both frames wrapped, the answer
        /// waited for, and the source's propagating attachments carried onto the output.
        private func run(_ offered: CVPixelBuffer, original: CVPixelBuffer, pts: CMTime,
                         timeoutSeconds: Double) -> SuperResolutionProcessResult {
            guard let pool else { return .noDestinationBuffer }
            var destination: CVPixelBuffer?
            let aux: NSDictionary = [kCVPixelBufferPoolAllocationThresholdKey: Self.destinationPoolLimit]
            let status = CVPixelBufferPoolCreatePixelBufferWithAuxAttributes(
                kCFAllocatorDefault, pool, aux, &destination)
            guard status == kCVReturnSuccess, let destination else { return .noDestinationBuffer }
            guard let sourceFrame = VTFrameProcessorFrame(buffer: offered, presentationTimeStamp: pts),
                  let destinationFrame = VTFrameProcessorFrame(buffer: destination, presentationTimeStamp: pts)
            else { return .sourceNotIOSurface }
            let parameters = VTLowLatencySuperResolutionScalerParameters(
                sourceFrame: sourceFrame, destinationFrame: destinationFrame)
            let done = DispatchSemaphore(value: 0)
            let outcome = Outcome()
            processor.process(parameters: parameters) { _, error in
                outcome.error = error
                done.signal()
            }
            guard done.wait(timeout: .now() + timeoutSeconds) == .success else { return .timeout }
            if let error = outcome.error as NSError? {
                var description = error.localizedDescription
                if let underlying = error.userInfo[NSUnderlyingErrorKey] as? NSError {
                    description += " underlying=\(underlying.domain)/\(underlying.code) \(underlying.localizedDescription)"
                }
                return .error(code: error.code, domain: error.domain, description: description)
            }
            // Pixel aspect and colour ride on the source as propagating attachments (the decoders
            // set them `.shouldPropagate`); the renderer keys its format description on them.
            CVBufferPropagateAttachments(original, destination)
            return .output(destination)
        }

        /// A GPU-side copy of `source` into a buffer that satisfies `sourcePixelBufferAttributes`
        /// (plus IOSurface and Metal compatibility, which the contract also wants), with the
        /// source's propagating attachments; nil when the session, pool or transfer fails.
        /// True when the frame lacks any of the three colour attachments (matrix, primaries,
        /// transfer); the colour rung fills only the missing ones.
        static func lacksColour(_ buffer: CVPixelBuffer) -> Bool {
            [kCVImageBufferYCbCrMatrixKey, kCVImageBufferColorPrimariesKey, kCVImageBufferTransferFunctionKey]
                .contains { CVBufferCopyAttachment(buffer, $0, nil) == nil }
        }

        /// Colour attachments for a frame whose stream declared none, by the picture's height
        /// (`SuperResolutionPolicy.colourStandard`). Only absent keys are set: what the stream
        /// did say, the decoder already attached and the copy already carries.
        private func addDefaultColour(to buffer: CVPixelBuffer) {
            SuperResolutionStage.addDefaultColour(to: buffer, sourceHeight: height)
        }

        private func conformedCopy(of source: CVPixelBuffer, colour: Bool = false) -> CVPixelBuffer? {
            if transferSession == nil {
                var session: VTPixelTransferSession?
                guard VTPixelTransferSessionCreate(allocator: kCFAllocatorDefault, pixelTransferSessionOut: &session) == noErr,
                      let session else { return nil }
                transferSession = session
            }
            if sourcePool == nil {
                var attributes = sourceAttributes
                attributes[kCVPixelBufferWidthKey as String] = width
                attributes[kCVPixelBufferHeightKey as String] = height
                if attributes[kCVPixelBufferPixelFormatTypeKey as String] == nil {
                    attributes[kCVPixelBufferPixelFormatTypeKey as String] = sourcePixelFormat
                }
                if attributes[kCVPixelBufferIOSurfacePropertiesKey as String] == nil {
                    attributes[kCVPixelBufferIOSurfacePropertiesKey as String] = [String: Any]()
                }
                attributes[kCVPixelBufferMetalCompatibilityKey as String] = true
                var created: CVPixelBufferPool?
                let poolAttributes: NSDictionary = [kCVPixelBufferPoolMinimumBufferCountKey: 2]
                guard CVPixelBufferPoolCreate(kCFAllocatorDefault, poolAttributes, attributes as CFDictionary, &created) == kCVReturnSuccess,
                      let created else { return nil }
                sourcePool = created
            }
            guard let transferSession, let sourcePool else { return nil }
            var copy: CVPixelBuffer?
            // Two are in play at most (one being processed, one being filled); past four the
            // decoder is outrunning the processor and the frame is offered as it came.
            let aux: NSDictionary = [kCVPixelBufferPoolAllocationThresholdKey: SuperResolutionPolicy.sourceConformPoolLimit]
            guard CVPixelBufferPoolCreatePixelBufferWithAuxAttributes(kCFAllocatorDefault, sourcePool, aux, &copy) == kCVReturnSuccess,
                  let copy else { return nil }
            guard VTPixelTransferSessionTransferImage(transferSession, from: source, to: copy) == noErr else { return nil }
            CVBufferPropagateAttachments(source, copy)
            if colour { addDefaultColour(to: copy) }
            return copy
        }

        func end() {
            processor.endSession()
            pool = nil
            sourcePool = nil
            if let transferSession {
                VTPixelTransferSessionInvalidate(transferSession)
                self.transferSession = nil
            }
        }

        private final class Outcome: @unchecked Sendable {
            var error: Error?
        }
    }
#endif
