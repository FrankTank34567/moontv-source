import Foundation
import AVFoundation
import CoreMedia

/// The owner-side half of a Receiver path for the two lock-based owners, the audio output (stage 2)
/// and the main video renderer (stage 3). `TrickPlaySurface` (stage 1) keeps its own main-actor copy
/// of this state; this one is lock-guarded because both owners are fed from decode and demux threads.
///
/// What it holds: the attached driver (type-erased, because a stored property cannot be
/// `@available`-gated), the flush generation stamped on every submission, the in-flight count that
/// stands in for `isReadyForMoreMediaData`, the status the legacy `status`/`error` reads gave, and
/// the recovery each result or event asks for. See `Renderer/VideoReceiverDriver.swift` for the SDK
/// citations and the driver's ordering and flush rules.
///
/// Nothing here is reached while the owner's switch is off: the owner only builds a feed when its
/// Receiver path is selected.
final class ReceiverFeed: @unchecked Sendable {

    /// How the legacy `AVQueuedSampleBufferRenderingStatus` read is answered on the Receiver path.
    enum Status: Equatable, Sendable {
        case unknown
        case rendering
        case failed
    }

    /// `[AudioOutput]` or `[Renderer]`: every line this feed prints starts with it plus ` receiver`.
    let logPrefix: String
    /// Submitted samples whose enqueue may still be outstanding before `isReady` goes false. The
    /// receiver's own `enqueue(_:)` suspension is the readiness signal (DocC: "Suspends until the
    /// receiver is ready for more media data"), so one waiting sample means the renderer is full.
    let maxInFlight: Int
    /// Whether a failed result or event runs a flush. True for video: the legacy path flushes a
    /// failed queue target before its next enqueue (`SampleBufferRenderer.flushFrame`, the -12080
    /// recovery), and the header prescribes it ("To resume rendering sample buffers using the video
    /// renderer after a failure, clients must first reset the status ... by invoking -flush",
    /// AVSampleBufferVideoRenderer.h). False for audio: the legacy audio output never flushes on a
    /// renderer error, it logs it and reports the code to `SWClockHold`, and the Receiver path keeps
    /// that behaviour.
    let recoversByFlush: Bool

    static let resultsLoggedPerAttach = 3
    static let nonEnqueuedLoggedPerAttach = 20
    static let logTailLimit = 64

    private let lock = NSLock()
    private var driverBox: AnyObject?
    private var epoch = 0
    private var _generation: UInt64 = 0
    private var _inFlight = 0
    private var _submitted = 0
    private var _recoveries = 0
    private var _nonEnqueued = 0
    private var _lastOutcome: ReceiverEnqueueOutcome?
    private var _status: Status = .unknown
    private var _errorText: String?
    private var _errorCode: Int?
    private var _pendingErrorCode: Int?
    private var _removed: Bool?
    private var _droppedUnattached = 0
    private var _logLines: [String] = []

    init(logPrefix: String, maxInFlight: Int, recoversByFlush: Bool) {
        self.logPrefix = logPrefix
        self.maxInFlight = maxInFlight
        self.recoversByFlush = recoversByFlush
    }

    // MARK: - Reads (any thread)

    var isAttached: Bool { lock.withLock { driverBox != nil } }
    var generation: UInt64 { lock.withLock { _generation } }
    var inFlight: Int { lock.withLock { _inFlight } }
    var submitted: Int { lock.withLock { _submitted } }
    var recoveries: Int { lock.withLock { _recoveries } }
    var lastOutcome: ReceiverEnqueueOutcome? { lock.withLock { _lastOutcome } }
    var status: Status { lock.withLock { _status } }
    var errorText: String? { lock.withLock { _errorText } }
    /// The `NSError` code of the failure the status reports, -1 when the receiver gave none. nil
    /// unless `status == .failed`, as the legacy `renderer.error` was nil unless the status failed.
    var errorCode: Int? { lock.withLock { _errorCode } }
    var removed: Bool? { lock.withLock { _removed } }
    var droppedUnattached: Int { lock.withLock { _droppedUnattached } }
    var logLines: [String] { lock.withLock { _logLines } }

    /// The Receiver path's `isReadyForMoreMediaData`. True while unattached, as an unattached
    /// legacy renderer answers: the owners attach before their feed loops start, and after a
    /// detach the loops are stopping.
    var isReady: Bool {
        lock.withLock { driverBox == nil || _inFlight < maxInFlight }
    }

    var statusName: String {
        switch status {
        case .unknown: return "unknown"
        case .rendering: return "rendering"
        case .failed: return "failed"
        }
    }

    // MARK: - Log

    func log(_ line: String) {
        let full = "\(logPrefix) receiver \(line)"
        lock.withLock {
            _logLines.append(full)
            if _logLines.count > Self.logTailLimit {
                _logLines.removeFirst(_logLines.count - Self.logTailLimit)
            }
        }
        EngineLog.emit(full, category: .swPlayback)
    }

    /// The code a live adapter saw before the mirror reduced the error to text.
    var errorCodeSink: @Sendable (Int) -> Void {
        { [weak self] code in
            guard let self else { return }
            self.lock.withLock { self._pendingErrorCode = code }
        }
    }
}

@available(macOS 27, iOS 27, tvOS 27, visionOS 27, *)
extension ReceiverFeed {

    private var driver: AnyVideoReceiverDriver? { driverBox as? AnyVideoReceiverDriver }

    /// The reporter a driver built for the next attach should report through. Reports from a driver
    /// of an earlier attach are ignored by epoch.
    func makeReporter() -> ReceiverDriverReporter {
        let epoch = lock.withLock { self.epoch + 1 }
        return { [weak self] report in self?.handle(report, epoch: epoch) }
    }

    /// Install a driver made with the reporter `makeReporter()` just returned, and start it.
    func attach(_ newDriver: AnyVideoReceiverDriver, via source: String) {
        let (epoch, generation) = lock.withLock { () -> (Int, UInt64) in
            self.epoch += 1
            driverBox = newDriver
            _inFlight = 0
            _submitted = 0
            _nonEnqueued = 0
            _removed = nil
            _status = .unknown
            _errorText = nil
            _errorCode = nil
            return (self.epoch, _generation)
        }
        Task { await newDriver.activate() }
        log("attached epoch=\(epoch) via=\(source) gen=\(generation)")
    }

    /// Hand a sample to the receiver. False (and counted) when no receiver is attached, which on the
    /// legacy path would have been an enqueue into a renderer no synchronizer drives.
    @discardableResult
    func submit(_ sample: sending CMSampleBuffer) -> Bool {
        let picked: (AnyVideoReceiverDriver, UInt64, Int)? = lock.withLock {
            guard let d = driverBox as? AnyVideoReceiverDriver else {
                _droppedUnattached += 1
                return nil
            }
            _submitted += 1
            _inFlight += 1
            return (d, _generation, _submitted)
        }
        guard let (driver, generation, ordinal) = picked else {
            let n = droppedUnattached
            if n == 1 || n % 500 == 0 {
                log("dropped \(n) sample(s) submitted with no receiver attached")
            }
            return false
        }
        driver.submit(ReceiverSubmission(
            sample: CMReadySampleBuffer<CMSampleBuffer.DynamicContent>(unsafeBuffer: sample),
            generation: generation,
            ordinal: ordinal))
        return true
    }

    /// Bump the generation and flush the receiver in line with the samples. Returns false when no
    /// receiver is attached, so the owner can run its legacy flush instead (the teardown flush that
    /// clears the picture runs after the receiver is removed, exactly as it runs after
    /// `removeRenderer` today).
    @discardableResult
    func flush(removingDisplayedImage: Bool) -> Bool {
        let picked: (AnyVideoReceiverDriver, UInt64)? = lock.withLock {
            _generation += 1
            // A flush resets the legacy status to unknown (AVSampleBufferVideoRenderer.h: "This can
            // be achieved by invoking -flush"), and the audio renderer's error with it.
            _status = .unknown
            _errorText = nil
            _errorCode = nil
            guard let d = driverBox as? AnyVideoReceiverDriver else { return nil }
            return (d, _generation)
        }
        guard let (driver, generation) = picked else { return false }
        driver.requestFlush(toGeneration: generation, removingDisplayedImage: removingDisplayedImage)
        return true
    }

    /// Remove the receiver at `time`, blocking the caller up to `timeout`, like the legacy
    /// `removeRenderer(_:at:completionHandler:)` semaphore wait it replaces (the -12080 handoff:
    /// a renderer briefly owned by two synchronizers stops rendering). The removal only exists as
    /// `async` (`removeReceiver(_:at:) async -> Bool`), so it runs on a detached task against the
    /// driver's actor, which never needs the caller's thread.
    func detach(at time: CMTime, timeout: DispatchTimeInterval = .seconds(1)) {
        let picked: (AnyVideoReceiverDriver, Int)? = lock.withLock {
            guard let d = driverBox as? AnyVideoReceiverDriver else { return nil }
            driverBox = nil
            _inFlight = 0
            return (d, epoch)
        }
        guard let (driver, epoch) = picked else {
            log("detach: no receiver attached")
            return
        }
        let semaphore = DispatchSemaphore(value: 0)
        let box = ReceiverFeedRemovalBox()
        // The removal runs on the Swift concurrency pool (the driver is an actor), unlike the legacy
        // `removeRenderer` completion, which AVFoundation calls on its own queue. A busy pool can
        // therefore outlast the wait. The task records its own answer either way, so a late removal
        // still reaches `removed` and the log ("detached late"), and the caller is never held past
        // `timeout`.
        Task.detached { [weak self] in
            let removed = await driver.detach(at: time)
            if box.complete(removed) == .late {
                self?.recordRemoval(removed, epoch: epoch, late: true)
            }
            semaphore.signal()
        }
        if semaphore.wait(timeout: .now() + timeout) == .timedOut, box.abandon() {
            log("detach timed out waiting for removeReceiver epoch=\(epoch); removal continues")
            return
        }
        recordRemoval(box.value, epoch: epoch, late: false)
    }

    private func recordRemoval(_ removed: Bool?, epoch: Int, late: Bool) {
        lock.withLock { _removed = removed }
        log("detached\(late ? " late" : "") epoch=\(epoch) removed=\(removed.map(String.init) ?? "nil") submitted=\(submitted) recoveries=\(recoveries)")
    }

    /// Fire-and-forget removal for an owner that is going away (`deinit`), where nothing waits.
    func detachWithoutWaiting(at time: CMTime) {
        let picked: AnyVideoReceiverDriver? = lock.withLock {
            let d = driverBox as? AnyVideoReceiverDriver
            driverBox = nil
            _inFlight = 0
            return d
        }
        guard let picked else { return }
        Task.detached { _ = await picked.detach(at: time) }
    }

    // MARK: - Reports

    func handle(_ report: ReceiverDriverReport, epoch reportEpoch: Int) {
        enum Action { case none, log(String), recover(ReceiverRecovery, UInt64, String, String?) }
        let action: Action = lock.withLock {
            guard reportEpoch == epoch else { return .none }
            switch report {
            case .enqueueFinished(let ordinal, let generation, let outcome):
                _inFlight = max(0, _inFlight - 1)
                _lastOutcome = outcome
                let current = generation == _generation
                switch outcome {
                case .enqueued, .enqueuedWithDecodeFailures, .enqueuedWithSuggestedFlush:
                    if current { _status = .rendering }
                case .cancelledDueToError(let e), .cancelledDueToFlushRequiredToResume(let e):
                    if current { markFailedLocked(e) }
                case .cancelledDueToFlush, .cancelledByTask:
                    break
                }
                var line: String?
                if outcome == .enqueued {
                    if ordinal <= Self.resultsLoggedPerAttach || [100, 1000, 10_000, 100_000].contains(ordinal) {
                        line = "enqueue #\(ordinal) gen=\(generation) result=\(outcome.logToken) inFlight=\(_inFlight)"
                    }
                } else {
                    _nonEnqueued += 1
                    if _nonEnqueued <= Self.nonEnqueuedLoggedPerAttach || _nonEnqueued % 500 == 0 {
                        line = "enqueue #\(ordinal) gen=\(generation) result=\(outcome.logToken) inFlight=\(_inFlight) nonEnqueued=\(_nonEnqueued)"
                    }
                }
                return .recover(ReceiverRecoveryPolicy.recovery(for: outcome), generation, outcome.logToken, line)
            case .skippedStale(let ordinal, let generation):
                _inFlight = max(0, _inFlight - 1)
                _nonEnqueued += 1
                if _nonEnqueued <= Self.nonEnqueuedLoggedPerAttach || _nonEnqueued % 500 == 0 {
                    return .log("skipped stale #\(ordinal) gen=\(generation) now=\(_generation)")
                }
                return .none
            case .renderingEvent(let signal):
                switch signal {
                case .failed(let e), .requiresFlushToResumeDecoding(let e):
                    markFailedLocked(e)
                case .didFailToDecode, .wasFlushedAutomatically, .outputConfigurationChanged:
                    break
                }
                return .recover(ReceiverRecoveryPolicy.recovery(for: signal), _generation, signal.logToken,
                                "event \(signal.logToken)")
            case .renderingEventsEnded(let cancelled):
                return .log("events ended cancelled=\(cancelled)")
            }
        }
        switch action {
        case .none:
            return
        case .log(let line):
            log(line)
        case .recover(let recovery, let generation, let cause, let line):
            if let line { log(line) }
            applyRecovery(recovery, generation: generation, cause: cause)
        }
    }

    private func markFailedLocked(_ text: String) {
        _status = .failed
        _errorText = text
        _errorCode = _pendingErrorCode ?? -1
        _pendingErrorCode = nil
    }

    /// At most once per flush generation: a failure reported for samples submitted before the
    /// latest flush was already answered by that flush.
    private func applyRecovery(_ recovery: ReceiverRecovery, generation: UInt64, cause: String) {
        guard recovery == .flush else { return }
        guard recoversByFlush else {
            log("recovery not run (legacy path does not flush on this) after \(cause)")
            return
        }
        let (attached, current, n): (Bool, UInt64, Int) = lock.withLock {
            let ok = driverBox != nil && generation == _generation
            if ok { _recoveries += 1 }
            return (driverBox != nil, _generation, _recoveries)
        }
        guard attached, generation == current else {
            log("recovery skipped (gen=\(generation) now=\(current) attached=\(attached)) after \(cause)")
            return
        }
        log("recovery flush #\(n) after \(cause)")
        // Keeps the picture, as the legacy recovery's `flush()` on the queue target does.
        flush(removingDisplayedImage: false)
    }
}

/// Carries `removeReceiver`'s answer from the detached task back to the blocked caller, and decides,
/// exactly once, whether the caller or the task reports it: whichever of `complete` and `abandon`
/// comes second loses the race and leaves the report to the other.
private final class ReceiverFeedRemovalBox: @unchecked Sendable {
    enum Completion { case inTime, late }
    private let lock = NSLock()
    private var _value: Bool?
    private var completed = false
    private var abandoned = false

    var value: Bool? { lock.withLock { _value } }

    /// The task finished. `.late` when the caller already gave up waiting, so the task must report.
    func complete(_ removed: Bool) -> Completion {
        lock.withLock {
            _value = removed
            completed = true
            return abandoned ? .late : .inTime
        }
    }

    /// The caller's wait timed out. True when the task has not finished, so the task will report;
    /// false when it finished in the gap, so the caller reports after all.
    func abandon() -> Bool {
        lock.withLock {
            guard !completed else { return false }
            abandoned = true
            return true
        }
    }
}
