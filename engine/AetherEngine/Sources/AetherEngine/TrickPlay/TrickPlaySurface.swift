import Foundation
import AVFoundation
import CoreMedia
import CoreVideo

/// The second render pipeline a scan draws to: one `AVSampleBufferDisplayLayer`
/// on its own `AVSampleBufferRenderSynchronizer`, with no audio renderer.
///
/// **Why a second pipeline at all.** The live picture's own layer belongs to the
/// playback host and is driven by the audio clock. A scan needs a clock it owns,
/// running at +1.0 regardless of the scan's rate, and it needs the live pipeline
/// left exactly as it was so returning from the scan is a resume rather than a
/// rebuild. Nothing here touches the playing layer.
///
/// **Reverse is descending content on an ascending clock.** The synchronizer rate
/// is NEVER negative. A reverse scan emits frames whose CONTENT time goes
/// backwards, but it stamps them with monotonically increasing presentation times
/// on this surface's own timeline, spaced by the interval it wants them shown at.
/// `AVSampleBufferRenderSynchronizer` has no reverse rate on this route and
/// asking for one is how a scan gets a frozen layer instead of a picture.
///
/// **SHIP GATE, UNPROVEN.** `tools/verify/stage4/README.md` records 8 of 8 clean
/// pairs and 0 of 4 controls fired, on the tvOS 26.5 SIMULATOR, and says of
/// itself: "A host that never fails and a host that cannot fail print the same
/// thing." Whether a second display layer on its own synchronizer works on a real
/// Apple TV is not established by anything in this tree. That is why
/// `AetherEngine.trickPlaySecondSurfaceEnabled` defaults to false and why a scan
/// refuses rather than falling back to a half-working picture.
///
/// **tvOS 27 Receiver path (stage 1 of the Receiver migration), SHIPPED DARK.** When
/// `AetherEngine.experimentalReceiverTrickPlay` is on AND the OS is 27 or later, the surface
/// attaches its renderer with `sampleBufferReceiver(adding:)` and feeds it through a
/// `VideoReceiverDriver` instead of `addRenderer`/`enqueue`/`isReadyForMoreMediaData`. Every
/// receiver-path branch sits in front of the legacy code and returns, so with the switch off the
/// legacy statements run exactly as before. See `Renderer/VideoReceiverDriver.swift` for the SDK
/// citations and the pacing, ordering and removal design.
@MainActor
final class TrickPlaySurface: NSObject, TrickPlayLifecycleResource {

    /// Receiver-path pacing: how many submitted samples may still be waiting on the receiver's
    /// `enqueue(_:)` before `wantsMoreFrames` goes false. One, because the receiver's own
    /// suspension is the readiness signal and the time gate already bounds queue depth.
    static let receiverMaxInFlight = 1

    /// Whether this OS has `AVSampleBufferVideoRenderer.Receiver` (27 and later).
    nonisolated static var osSupportsReceiver: Bool {
        if #available(macOS 27, iOS 27, tvOS 27, visionOS 27, *) {
            return true
        }
        return false
    }

    /// Whether a surface built with `switchOn` takes the Receiver path. The first gate is the
    /// runtime switch, the second the OS. Pure, with the OS answer injectable, so both gates are
    /// pinned by tests on any host.
    nonisolated static func receiverPathSelected(switchOn: Bool,
                                                 osSupportsReceiver: Bool = TrickPlaySurface.osSupportsReceiver) -> Bool {
        guard switchOn else { return false }
        guard osSupportsReceiver else { return false }
        return true
    }

    /// Presentation interval for a frame when the caller gives none. 1/20 s is
    /// the rate the scan position is published at, so a scan that produced no
    /// timing of its own still moves.
    static let defaultFrameInterval = CMTime(value: 1, timescale: 20)

    /// How far ahead of the synchronizer's own clock this surface is willing to
    /// queue. The enqueue gate, and deliberately a TIME gate rather than
    /// `isReadyForMoreMediaData`: that flag reports buffer capacity, which on
    /// this route is large enough that a scan fills seconds of queue before it
    /// goes false, and every one of those seconds is scan the viewer has already
    /// steered away from by the time it is shown.
    static let queueAheadLimit = CMTime(value: 1, timescale: 2)

    let displayLayer = AVSampleBufferDisplayLayer()
    private let synchronizer = AVSampleBufferRenderSynchronizer()

    /// Timeline position the next frame is stamped at.
    private var nextPresentation = CMTime.zero
    private var attached = false
    private var released = false
    private var formatDescription: CMFormatDescription?
    private var formatDimensions: (width: Int32, height: Int32) = (0, 0)

    // Receiver path state. Untouched while `receiverSelected` is false.
    /// Fixed at init: the switch is read once per surface, so a surface never changes path mid-scan.
    let receiverSelected: Bool
    /// An `AnyVideoReceiverDriver` while attached on the Receiver path. `AnyObject` because a
    /// stored property cannot be `@available`-gated.
    private var receiverDriverBox: AnyObject?
    /// TEST SEAM: when set, `start()` builds its driver from this instead of from the synchronizer.
    /// Holds a `ReceiverDriverFactory`; typed `Any` for the same availability reason.
    var receiverDriverFactoryForTesting: Any?
    /// Bumped by every flush; stamped on each submission (see `VideoReceiverDriver`).
    private(set) var receiverGeneration: UInt64 = 0
    /// Submitted samples whose enqueue has not reported back yet. The "wants more" flag.
    private(set) var receiverInFlight = 0
    private(set) var receiverSubmitted = 0
    private(set) var receiverRecoveries = 0
    private(set) var receiverLastOutcome: ReceiverEnqueueOutcome?
    private(set) var receiverRemoved: Bool?
    /// Reports from a driver of an earlier attach are ignored.
    private var receiverEpoch = 0
    /// The last `receiverLogTailLimit` receiver-path log lines this surface printed.
    fileprivate(set) var receiverLogLines: [String] = []

    override convenience init() {
        self.init(receiverSwitch: AetherEngine.experimentalReceiverTrickPlay)
    }

    init(receiverSwitch: Bool) {
        receiverSelected = Self.receiverPathSelected(switchOn: receiverSwitch)
        super.init()
        // The scan's clock must not wait on the queue to fill before it starts:
        // a scan is steered continuously and a rate change that is deferred until
        // "sufficient media data" arrives is a control that appears not to
        // respond. The enqueue gate above is what keeps the queue honest instead.
        synchronizer.delaysRateChangeUntilHasSufficientMediaData = false
        displayLayer.videoGravity = .resizeAspect
    }

    // MARK: - Attach / detach

    /// Attach the layer to this surface's own synchronizer and start its clock at
    /// +1.0. Idempotent.
    func start() {
        guard !attached, !released else { return }
        if receiverSelected, #available(macOS 27, iOS 27, tvOS 27, visionOS 27, *) {
            startReceiverPath()
            return
        }
        if #available(tvOS 18.0, iOS 18.0, macOS 15.0, *) {
            synchronizer.addRenderer(displayLayer.sampleBufferRenderer)
        } else {
            synchronizer.addRenderer(displayLayer)
        }
        attached = true
        nextPresentation = synchronizer.currentTime()
        synchronizer.setRate(1.0, time: nextPresentation)
    }

    /// Detach and stop, blocking until the synchronizer has actually let the
    /// renderer go.
    ///
    /// The semaphore wait is `AudioOutput.detachVideoLayer`'s
    /// (Audio/AudioOutput.swift:39-57) and is copied for the symptom recorded
    /// there: the synchronizer detaches asynchronously, and a layer briefly owned
    /// by two synchronizers throws FigVideoQueueRemote err=-12080 and then stops
    /// rendering while audio keeps going. A scan attaches and detaches this layer
    /// on every begin/end, so this handoff happens far more often here than it
    /// ever did on the audio path.
    ///
    /// Synchronous on purpose. It is called from `releaseForLifecycle`, which is
    /// synchronous by contract; see `TrickPlayLifecycleResource`.
    func stop() {
        guard attached else { return }
        if receiverSelected, #available(macOS 27, iOS 27, tvOS 27, visionOS 27, *) {
            stopReceiverPath()
            return
        }
        attached = false
        let at = synchronizer.currentTime()
        synchronizer.setRate(0.0, time: at)

        let semaphore = DispatchSemaphore(value: 0)
        if #available(tvOS 18.0, iOS 18.0, macOS 15.0, *) {
            synchronizer.removeRenderer(displayLayer.sampleBufferRenderer, at: at) { _ in
                semaphore.signal()
            }
        } else {
            synchronizer.removeRenderer(displayLayer, at: at) { _ in
                semaphore.signal()
            }
        }
        if semaphore.wait(timeout: .now() + .seconds(1)) == .timedOut {
            // Release-visible, not DEBUG-only as on the audio path. This exact
            // timeout is the state that leaves a dead layer behind, and on this
            // route it happens during a scan the viewer is watching.
            EngineLog.emit("[TrickPlay] surface detach timed out waiting for synchronizer removal",
                           category: .swPlayback)
        }
    }

    // MARK: - Enqueue

    /// True while this surface wants more frames.
    ///
    /// Gated on the synchronizer's own clock rather than on
    /// `isReadyForMoreMediaData`; see `queueAheadLimit` for why. The pre-18
    /// fallback reads the deprecated layer property because
    /// `sampleBufferRenderer` does not exist there.
    var wantsMoreFrames: Bool {
        guard attached, !released else { return false }
        let ahead = nextPresentation - synchronizer.currentTime()
        guard ahead < Self.queueAheadLimit else { return false }
        if receiverSelected {
            return receiverInFlight < Self.receiverMaxInFlight
        }
        if #available(tvOS 18.0, iOS 18.0, macOS 15.0, *) {
            return displayLayer.sampleBufferRenderer.isReadyForMoreMediaData
        } else {
            return displayLayer.isReadyForMoreMediaData
        }
    }

    /// Show one decoded picture for `interval` of this surface's own timeline.
    ///
    /// Returns false when the frame could not be wrapped or enqueued, which the
    /// caller counts: a surface that accepts nothing is the failure mode the
    /// Stage 4 control was meant to catch and did not.
    @discardableResult
    func enqueue(_ pixelBuffer: CVPixelBuffer,
                 interval: CMTime = TrickPlaySurface.defaultFrameInterval) -> Bool {
        guard attached, !released else { return false }
        guard let format = ensureFormat(for: pixelBuffer) else { return false }

        // Re-anchor whenever the timeline has run past what has been queued. It
        // happens whenever the decoder falls behind for a moment, and without
        // this every later frame is stamped in the clock's PAST, which the
        // renderer drops silently: the picture freezes and nothing reports an
        // error.
        let now = synchronizer.currentTime()
        if nextPresentation < now { nextPresentation = now }

        var timing = CMSampleTimingInfo(duration: interval,
                                        presentationTimeStamp: nextPresentation,
                                        decodeTimeStamp: .invalid)
        var sample: CMSampleBuffer?
        let status = CMSampleBufferCreateReadyWithImageBuffer(
            allocator: kCFAllocatorDefault,
            imageBuffer: pixelBuffer,
            formatDescription: format,
            sampleTiming: &timing,
            sampleBufferOut: &sample
        )
        guard status == noErr, let sample else { return false }

        // Display immediately: a scan picture is wanted the moment it exists and
        // the renderer must not hold it for its own pacing.
        if let attachments = CMSampleBufferGetSampleAttachmentsArray(sample, createIfNecessary: true),
           CFArrayGetCount(attachments) > 0 {
            let dict = unsafeBitCast(CFArrayGetValueAtIndex(attachments, 0), to: CFMutableDictionary.self)
            CFDictionarySetValue(dict,
                                 Unmanaged.passUnretained(kCMSampleAttachmentKey_DisplayImmediately).toOpaque(),
                                 Unmanaged.passUnretained(kCFBooleanTrue).toOpaque())
        }

        if receiverSelected {
            guard #available(macOS 27, iOS 27, tvOS 27, visionOS 27, *) else { return false }
            guard submitToReceiver(sample) else { return false }
            nextPresentation = nextPresentation + interval
            return true
        }
        if #available(tvOS 18.0, iOS 18.0, macOS 15.0, *) {
            displayLayer.sampleBufferRenderer.enqueue(sample)
        } else {
            displayLayer.enqueue(sample)
        }
        nextPresentation = nextPresentation + interval
        return true
    }

    /// Drop everything queued but keep the last picture on screen. What a rate
    /// change uses: the frames already queued describe a scan speed the viewer has
    /// just changed, and showing them anyway is the lag a scan control must not
    /// have.
    func flushKeepingLastImage() {
        if receiverSelected {
            if #available(macOS 27, iOS 27, tvOS 27, visionOS 27, *) {
                flushReceiverPath()
            }
            nextPresentation = synchronizer.currentTime()
            return
        }
        if #available(tvOS 18.0, iOS 18.0, macOS 15.0, *) {
            displayLayer.sampleBufferRenderer.flush()
        } else {
            displayLayer.flush()
        }
        nextPresentation = synchronizer.currentTime()
    }

    // MARK: - TrickPlayLifecycleResource

    /// SYNCHRONOUS, with no `await` anywhere in it or in anything it calls.
    ///
    /// That is the contract `TrickPlayLifecycleResource` states and the reason
    /// E2.1 exists: this runs on a path that itself runs during
    /// `didEnterBackground`, and a suspension point there is exactly where the
    /// system is free to suspend the app, leaving the release scheduled but not
    /// done. `stop()` above blocks on a semaphore rather than awaiting for the
    /// same reason.
    func releaseForLifecycle(_ reason: TrickPlayTeardownReason) {
        guard !released else { return }
        stop()
        released = true
        displayLayer.removeFromSuperlayer()
        formatDescription = nil
        formatDimensions = (0, 0)
        EngineLog.emit("[TrickPlay] surface released (\(reason.rawValue))", category: .swPlayback)
    }

    // MARK: - Internal

    /// One `CMFormatDescription` per geometry. Rebuilt when the governor's
    /// half-resolution rung changes the picture size mid-scan; a stale
    /// description there is a silently rejected enqueue.
    private func ensureFormat(for pixelBuffer: CVPixelBuffer) -> CMFormatDescription? {
        let w = Int32(CVPixelBufferGetWidth(pixelBuffer))
        let h = Int32(CVPixelBufferGetHeight(pixelBuffer))
        if let formatDescription, formatDimensions == (w, h) { return formatDescription }
        var created: CMFormatDescription?
        guard CMVideoFormatDescriptionCreateForImageBuffer(
            allocator: kCFAllocatorDefault,
            imageBuffer: pixelBuffer,
            formatDescriptionOut: &created) == noErr, let created else { return nil }
        formatDescription = created
        formatDimensions = (w, h)
        return created
    }
}

// MARK: - tvOS 27 Receiver path

/// Builds the driver a Receiver-path `start()` attaches. Given the reporter the surface wants its
/// reports on; returns a driver whose receiver is already attached to the surface's synchronizer
/// (or, in tests, to nothing).
@available(macOS 27, iOS 27, tvOS 27, visionOS 27, *)
typealias ReceiverDriverFactory = @MainActor (_ report: @escaping ReceiverDriverReporter) -> AnyVideoReceiverDriver

@available(macOS 27, iOS 27, tvOS 27, visionOS 27, *)
extension TrickPlaySurface {

    /// How many enqueue results are logged at the start of each attach, before logging drops to
    /// anything that is not `.enqueued` plus every 100th.
    static let receiverResultsLoggedPerAttach = 3

    /// Every `[TrickPlay] receiver` line goes through here: to EngineLog, and to the surface's own
    /// short tail so a test can read what THIS surface printed without the process-wide handler.
    func receiverLog(_ line: String) {
        receiverLogLines.append(line)
        if receiverLogLines.count > Self.receiverLogTailLimit {
            receiverLogLines.removeFirst(receiverLogLines.count - Self.receiverLogTailLimit)
        }
        EngineLog.emit(line, category: .swPlayback)
    }

    static let receiverLogTailLimit = 64

    private var receiverDriver: AnyVideoReceiverDriver? {
        receiverDriverBox as? AnyVideoReceiverDriver
    }

    /// The live driver: the receiver comes from `sampleBufferReceiver(adding:)` on this surface's
    /// own synchronizer, created here on the main actor from the layer's renderer, and goes back
    /// through `removeReceiver(_:at:)`.
    private func makeLiveReceiverDriver(report: @escaping ReceiverDriverReporter) -> AnyVideoReceiverDriver {
        let live = LiveVideoReceiver(synchronizer.sampleBufferReceiver(adding: displayLayer.sampleBufferRenderer))
        let synchronizer = self.synchronizer
        let driver = VideoReceiverDriver(
            receiver: live,
            detacher: { receiver, time in
                await synchronizer.removeReceiver(receiver.receiver, at: time)
            },
            report: report)
        return AnyVideoReceiverDriver(driver)
    }

    fileprivate func startReceiverPath() {
        receiverEpoch += 1
        let epoch = receiverEpoch
        receiverInFlight = 0
        receiverSubmitted = 0
        receiverRemoved = nil
        let report: ReceiverDriverReporter = { [weak self] report in
            // FIFO onto main, so counters see reports in the order the driver made them.
            DispatchQueue.main.async {
                MainActor.assumeIsolated {
                    self?.handleReceiverReport(report, epoch: epoch)
                }
            }
        }
        let driver: AnyVideoReceiverDriver
        let source: String
        if let factory = receiverDriverFactoryForTesting as? ReceiverDriverFactory {
            driver = factory(report)
            source = "test"
        } else {
            driver = makeLiveReceiverDriver(report: report)
            source = "sampleBufferReceiver(adding:)"
        }
        receiverDriverBox = driver
        attached = true
        nextPresentation = synchronizer.currentTime()
        synchronizer.setRate(1.0, time: nextPresentation)
        Task { await driver.activate() }
        receiverLog("[TrickPlay] receiver attached epoch=\(epoch) via=\(source) gen=\(receiverGeneration)")
    }

    /// Synchronous, like the legacy `stop()`, because `releaseForLifecycle` is. The removal itself
    /// only exists as `async` (`removeReceiver(_:at:) async -> Bool`), so the main thread blocks
    /// on it with the legacy path's one-second limit, and the detach runs on a detached task
    /// against the driver's actor, which never needs the main thread.
    fileprivate func stopReceiverPath() {
        attached = false
        let at = synchronizer.currentTime()
        synchronizer.setRate(0.0, time: at)
        let epoch = receiverEpoch
        guard let driver = receiverDriver else {
            receiverLog("[TrickPlay] receiver detach epoch=\(epoch): no driver")
            return
        }
        receiverDriverBox = nil
        receiverInFlight = 0

        let semaphore = DispatchSemaphore(value: 0)
        let removed = ReceiverRemovalBox()
        Task.detached {
            removed.set(await driver.detach(at: at))
            semaphore.signal()
        }
        if semaphore.wait(timeout: .now() + .seconds(1)) == .timedOut {
            receiverLog("[TrickPlay] receiver detach timed out waiting for removeReceiver epoch=\(epoch)")
        } else {
            receiverRemoved = removed.get()
            receiverLog("[TrickPlay] receiver detached epoch=\(epoch) removed=\(removed.get().map(String.init) ?? "nil") submitted=\(receiverSubmitted) recoveries=\(receiverRecoveries)")
        }
    }

    fileprivate func submitToReceiver(_ sample: sending CMSampleBuffer) -> Bool {
        guard let driver = receiverDriver else { return false }
        receiverSubmitted += 1
        receiverInFlight += 1
        driver.submit(ReceiverSubmission(
            sample: CMReadySampleBuffer<CMSampleBuffer.DynamicContent>(unsafeBuffer: sample),
            generation: receiverGeneration,
            ordinal: receiverSubmitted))
        return true
    }

    fileprivate func flushReceiverPath() {
        receiverGeneration += 1
        guard let driver = receiverDriver else { return }
        let generation = receiverGeneration
        Task { await driver.flush(toGeneration: generation) }
    }

    func handleReceiverReport(_ report: ReceiverDriverReport, epoch: Int) {
        guard epoch == receiverEpoch else { return }
        switch report {
        case .enqueueFinished(let ordinal, let generation, let outcome):
            receiverInFlight = max(0, receiverInFlight - 1)
            receiverLastOutcome = outcome
            if outcome != .enqueued || ordinal <= Self.receiverResultsLoggedPerAttach || ordinal % 100 == 0 {
                receiverLog("[TrickPlay] receiver enqueue #\(ordinal) gen=\(generation) result=\(outcome.logToken) inFlight=\(receiverInFlight)")
            }
            applyReceiverRecovery(ReceiverRecoveryPolicy.recovery(for: outcome),
                                  generation: generation, cause: outcome.logToken)
        case .skippedStale(let ordinal, let generation):
            receiverInFlight = max(0, receiverInFlight - 1)
            receiverLog("[TrickPlay] receiver skipped stale #\(ordinal) gen=\(generation) now=\(receiverGeneration)")
        case .renderingEvent(let signal):
            receiverLog("[TrickPlay] receiver event \(signal.logToken)")
            applyReceiverRecovery(ReceiverRecoveryPolicy.recovery(for: signal),
                                  generation: receiverGeneration, cause: signal.logToken)
        case .renderingEventsEnded(let cancelled):
            receiverLog("[TrickPlay] receiver events ended cancelled=\(cancelled)")
        }
    }

    /// Recovery is the surface's existing flush (`flushKeepingLastImage`), and at most once per
    /// flush generation: a failure reported for frames submitted before the latest flush was
    /// already answered by that flush.
    private func applyReceiverRecovery(_ recovery: ReceiverRecovery, generation: UInt64, cause: String) {
        guard recovery == .flush else { return }
        guard attached, !released, generation == receiverGeneration else {
            receiverLog("[TrickPlay] receiver recovery skipped (gen=\(generation) now=\(receiverGeneration) attached=\(attached)) after \(cause)")
            return
        }
        receiverRecoveries += 1
        receiverLog("[TrickPlay] receiver recovery flush #\(receiverRecoveries) after \(cause)")
        flushKeepingLastImage()
    }
}

/// Carries `removeReceiver`'s answer from the detached task back to the blocked main thread.
private final class ReceiverRemovalBox: @unchecked Sendable {
    private let lock = NSLock()
    private var value: Bool?
    func set(_ newValue: Bool) { lock.lock(); value = newValue; lock.unlock() }
    func get() -> Bool? { lock.lock(); defer { lock.unlock() }; return value }
}
