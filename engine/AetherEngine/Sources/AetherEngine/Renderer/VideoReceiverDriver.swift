import Foundation
import AVFoundation
import CoreMedia

// The tvOS 27 Receiver model for AVSampleBufferVideoRenderer and AVSampleBufferAudioRenderer,
// shared by every stage of the migration (stage 1: trick play; stage 2: the audio output's own
// renderer, `Audio/AudioReceiverPath.swift`; stage 3: the main video renderer,
// `Renderer/SampleBufferRendererReceiverPath.swift`). The driver below is media-agnostic: the
// audio Receiver has the same `enqueue(_:) async throws`, `flush()` and rendering-event shape
// (AVFoundation swiftinterface, `extension AVSampleBufferAudioRenderer { class Receiver }`), so a
// `LiveAudioReceiver` conforms to the same seam and maps its own result and event cases into the
// mirrors below.
//
// What the 27 SDK replaces, and with what (Xcode 27, AppleTVOS27.0.sdk):
// - AVSampleBufferVideoRenderer.h:125-165: `enqueueSampleBuffer:`, `flush` and
//   `isReadyForMoreMediaData` are deprecated for Swift at 27.0 in favour of a Receiver obtained
//   with `sampleBufferReceiver(adding:)`, whose `enqueue(_:) async` "suspend[s] until it is ready
//   for more media data".
// - AVSampleBufferRenderSynchronizer.h:119 and :138: `addRenderer` and
//   `removeRenderer(_:at:completionHandler:)` are deprecated for Swift at 27.0.
// - AVFoundation.swiftmodule/arm64-apple-tvos.swiftinterface:1453-1491: the Swift-only surface.
//   `sampleBufferReceiver(adding:) -> sending Receiver`, `removeReceiver(_: sending Receiver, at:)
//   async -> Bool` (no completion-handler or synchronous form), a Receiver that is a plain
//   non-Sendable class, `enqueue(_:) async throws -> EnqueueResult` and `flush(removingDisplayedImage:)
//   async` (both `nonisolated(nonsending)`), `enqueueImmediately(_:) -> EnqueueResult`, `flush()`,
//   and `renderingEventsAfterFinishedEnqueuing`, a Sendable AsyncSequence of RenderingEvent.
// - The sample type is `CMReadySampleBuffer<CMSampleBuffer.DynamicContent>` (CoreMedia
//   swiftinterface:2470-2476, available 26.0), built here with `init(unsafeBuffer:)` from the same
//   CMSampleBuffer the legacy path enqueues.
//
// Everything in this file above the `@available` line is plain Swift with no AVFoundation 27
// dependency, so the result and event mapping (and the recovery each one asks for) is testable
// on every OS the package builds for.

// MARK: - Engine-level mirrors of the Receiver's result and event types

/// `AVSampleBufferVideoRenderer.Receiver.EnqueueResult` (swiftinterface:1467-1473) mirrored with
/// the errors reduced to text, so it is `Equatable`, loggable and available below 27.
///
/// DocC (developer.apple.com/documentation/avfoundation/avsamplebuffervideorenderer/receiver/enqueueresult):
/// - enqueued: "The sample buffer was enqueued successfully."
/// - enqueuedWithDecodeFailures: "enqueued successfully, but the receiver failed to decode one or
///   more previously enqueued sample buffers."
/// - cancelledDueToFlush: "not enqueued because the Receiver was flushed while the enqueue was
///   suspended."
/// - cancelledDueToFlushRequiredToResume: "not enqueued because the Receiver requires a flush to
///   continue enqueuing samples."
/// - cancelledDueToError: "not enqueued because the Receiver failed."
///
/// `enqueue(_:)` also throws `CancellationError` "if the Task was cancelled" (DocC enqueue(_:)); the
/// driver reports that as `.cancelledByTask`, which has no SDK counterpart.
enum ReceiverEnqueueOutcome: Sendable, Equatable {
    case enqueued
    case enqueuedWithDecodeFailures(count: Int, first: String)
    case cancelledDueToFlush
    case cancelledDueToFlushRequiredToResume(String)
    case cancelledDueToError(String)
    case cancelledByTask
    /// Audio only. `AVSampleBufferAudioRenderer.Receiver.EnqueueResult.enqueuedWithSuggestedFlush`:
    /// "The sample buffer was enqueued successfully, but the receiver suggests that the client flush
    /// and re-enqueue." The reasons (`wasFlushedAutomatically(at:)`, `outputConfigurationChanged`)
    /// replace the deprecated `AVSampleBufferAudioRendererWasFlushedAutomaticallyNotification` and
    /// `...OutputConfigurationDidChangeNotification` (AVSampleBufferAudioRenderer.h), reduced to text.
    case enqueuedWithSuggestedFlush(String)
}

/// `AVSampleBufferVideoRenderer.Receiver.RenderingEvent` (swiftinterface:1481-1485) mirrored the
/// same way. DocC: "Events that might require intervention after there are no more samples to
/// enqueue, but before rendering has finished."
enum ReceiverRenderingSignal: Sendable, Equatable {
    case didFailToDecode(count: Int, first: String)
    case requiresFlushToResumeDecoding(String)
    case failed(String)
    /// Audio only: `RenderingEvent.wasFlushedAutomatically(at:)`, the time in seconds.
    case wasFlushedAutomatically(atSeconds: Double)
    /// Audio only: `RenderingEvent.outputConfigurationChanged`.
    case outputConfigurationChanged
}

/// What a result or event asks the owner to do.
enum ReceiverRecovery: Sendable, Equatable {
    case none
    /// Run the owner's existing flush recovery. On the legacy path that recovery is the one the
    /// header prescribes for a failed renderer: "To resume rendering sample buffers using the video
    /// renderer after a failure, clients must first reset the status ... by invoking -flush"
    /// (AVSampleBufferVideoRenderer.h:61), and the same for `requiresFlushToResumeDecoding`
    /// ("clients must first reset the video renderer by calling flush", :87).
    case flush
}

/// The one place results and events are mapped to a recovery. Pure, so the mapping is pinned by
/// tests on every OS and a mutation of it is caught without a device.
enum ReceiverRecoveryPolicy {

    static func recovery(for outcome: ReceiverEnqueueOutcome) -> ReceiverRecovery {
        switch outcome {
        case .enqueued:
            return .none
        case .enqueuedWithDecodeFailures:
            // The sample WAS enqueued; the failures are about earlier samples. The legacy
            // equivalent is AVSampleBufferVideoRendererDidFailToDecodeNotification, which no
            // engine path answers with a flush. Reported, not recovered.
            return .none
        case .cancelledDueToFlush, .cancelledByTask:
            // We caused it (a flush we issued, or a detach cancelling the enqueue). Recovering
            // from our own flush with another flush would loop.
            return .none
        case .cancelledDueToFlushRequiredToResume, .cancelledDueToError:
            return .flush
        case .enqueuedWithSuggestedFlush:
            // Enqueued. The legacy equivalents are notifications no engine path observes, so the
            // Receiver path reports the suggestion and, like today, does not act on it.
            return .none
        }
    }

    static func recovery(for signal: ReceiverRenderingSignal) -> ReceiverRecovery {
        switch signal {
        case .didFailToDecode:
            return .none
        case .requiresFlushToResumeDecoding, .failed:
            return .flush
        case .wasFlushedAutomatically, .outputConfigurationChanged:
            // Same reasoning as `.enqueuedWithSuggestedFlush`: no legacy path answers these.
            return .none
        }
    }
}

extension ReceiverEnqueueOutcome {
    /// Stable token for `[... ] receiver` log lines, so a TV log can be grepped for one value.
    var logToken: String {
        switch self {
        case .enqueued: return "enqueued"
        case .enqueuedWithDecodeFailures(let n, let first): return "enqueuedWithDecodeFailures(n=\(n) first=\(first))"
        case .cancelledDueToFlush: return "cancelledDueToFlush"
        case .cancelledDueToFlushRequiredToResume(let e): return "cancelledDueToFlushRequiredToResume(\(e))"
        case .cancelledDueToError(let e): return "cancelledDueToError(\(e))"
        case .cancelledByTask: return "cancelledByTask"
        case .enqueuedWithSuggestedFlush(let reasons): return "enqueuedWithSuggestedFlush(\(reasons))"
        }
    }
}

extension ReceiverRenderingSignal {
    var logToken: String {
        switch self {
        case .didFailToDecode(let n, let first): return "didFailToDecode(n=\(n) first=\(first))"
        case .requiresFlushToResumeDecoding(let e): return "requiresFlushToResumeDecoding(\(e))"
        case .failed(let e): return "failed(\(e))"
        case .wasFlushedAutomatically(let t): return "wasFlushedAutomatically(at=\(String(format: "%.3f", t)))"
        case .outputConfigurationChanged: return "outputConfigurationChanged"
        }
    }
}

/// What the driver tells its owner. Delivered through a `@Sendable` callback from the driver's
/// actor; the owner hops to its own isolation to act on it.
enum ReceiverDriverReport: Sendable, Equatable {
    /// One enqueue finished. `generation` is the flush generation the sample was submitted in, so
    /// the owner can ignore a failure that belongs to frames it has already flushed away.
    case enqueueFinished(ordinal: Int, generation: UInt64, outcome: ReceiverEnqueueOutcome)
    /// A sample was dropped before reaching the receiver because a later flush superseded it.
    case skippedStale(ordinal: Int, generation: UInt64)
    case renderingEvent(ReceiverRenderingSignal)
    /// The rendering-event sequence ended (it has `Failure == Never`, so this is either the
    /// sequence finishing on its own or the monitor task being cancelled at detach).
    case renderingEventsEnded(cancelled: Bool)
}

/// The callback a driver reports through. Called on the driver's actor; the owner hops.
typealias ReceiverDriverReporter = @Sendable (ReceiverDriverReport) -> Void

// MARK: - The receiver seam and its live adapter

/// The test seam: everything the driver does to a receiver. The live conformer wraps
/// `AVSampleBufferVideoRenderer.Receiver`; tests use a fake that scripts results, suspends like
/// the real `enqueue`, and records the order of calls.
///
/// `AnyObject` and deliberately NOT `Sendable`: the real Receiver is a non-Sendable class, so the
/// driver keeps its conformer on one actor and only ever touches it there.
@available(macOS 27, iOS 27, tvOS 27, visionOS 27, *)
protocol VideoSampleReceiving: AnyObject, SendableMetatype {
    associatedtype Signals: AsyncSequence & Sendable
        where Signals.Element == ReceiverRenderingSignal, Signals.Failure == Never

    /// Suspends until the receiver is ready, then enqueues. Runs on the caller's actor
    /// (`nonisolated(nonsending)`, as the SDK's own `enqueue(_:)` is), which is what lets the
    /// driver keep the receiver actor-isolated without sending it anywhere.
    nonisolated(nonsending) func enqueue(_ sample: CMReadySampleBuffer<CMSampleBuffer.DynamicContent>) async throws -> ReceiverEnqueueOutcome

    /// Discards pending samples; a suspended `enqueue` returns `.cancelledDueToFlush`.
    func flush()

    /// Video: `Receiver.flush(removingDisplayedImage:) async` ("Instructs the receiver to discard
    /// pending enqueued sample buffers ... This method suspends until the flush is complete"), the
    /// replacement for the deprecated `flushWithRemovalOfDisplayedImage:completionHandler:`.
    /// Audio has no displayed image; the default is the plain `flush()`.
    nonisolated(nonsending) func flush(removingDisplayedImage: Bool) async

    var renderingSignals: Signals { get }
}

@available(macOS 27, iOS 27, tvOS 27, visionOS 27, *)
extension VideoSampleReceiving {
    nonisolated(nonsending) func flush(removingDisplayedImage: Bool) async {
        flush()
    }
}

/// The real receiver. Holds the SDK object and maps its enums into the engine mirrors.
@available(macOS 27, iOS 27, tvOS 27, visionOS 27, *)
final class LiveVideoReceiver: VideoSampleReceiving {

    let receiver: AVSampleBufferVideoRenderer.Receiver
    /// Told the `NSError` code of every failure the receiver reports, before the mirror reduces the
    /// error to text (the owner's `[SWDiag]` line prints the code, as it did from `renderer.error`).
    private let errorCode: (@Sendable (Int) -> Void)?

    init(_ receiver: sending AVSampleBufferVideoRenderer.Receiver, errorCode: (@Sendable (Int) -> Void)? = nil) {
        self.receiver = receiver
        self.errorCode = errorCode
    }

    nonisolated(nonsending) func enqueue(_ sample: CMReadySampleBuffer<CMSampleBuffer.DynamicContent>) async throws -> ReceiverEnqueueOutcome {
        let result = try await receiver.enqueue(sample)
        switch result {
        case .cancelledDueToError(let e), .cancelledDueToFlushRequiredToResume(let e):
            errorCode?((e as NSError).code)
        default:
            break
        }
        return Self.map(result)
    }

    func flush() {
        receiver.flush()
    }

    nonisolated(nonsending) func flush(removingDisplayedImage: Bool) async {
        await receiver.flush(removingDisplayedImage: removingDisplayedImage)
    }

    var renderingSignals: AsyncMapSequence<some Sendable & AsyncSequence<AVSampleBufferVideoRenderer.Receiver.RenderingEvent, Never>, ReceiverRenderingSignal> {
        let errorCode = self.errorCode
        return receiver.renderingEventsAfterFinishedEnqueuing.map { event in
            switch event {
            case .failed(let e), .requiresFlushToResumeDecoding(let e):
                errorCode?((e as NSError).code)
            default:
                break
            }
            return Self.map(event)
        }
    }

    static func map(_ result: AVSampleBufferVideoRenderer.Receiver.EnqueueResult) -> ReceiverEnqueueOutcome {
        switch result {
        case .enqueued:
            return .enqueued
        case .enqueuedWithDecodeFailures(let errors):
            return .enqueuedWithDecodeFailures(count: errors.count, first: errors.first.map { "\($0)" } ?? "none")
        case .cancelledDueToFlush:
            return .cancelledDueToFlush
        case .cancelledDueToFlushRequiredToResume(let error):
            return .cancelledDueToFlushRequiredToResume("\(error)")
        case .cancelledDueToError(let error):
            return .cancelledDueToError("\(error)")
        @unknown default:
            return .cancelledDueToError("unknown EnqueueResult")
        }
    }

    static func map(_ event: AVSampleBufferVideoRenderer.Receiver.RenderingEvent) -> ReceiverRenderingSignal {
        switch event {
        case .didFailToDecode(let errors):
            return .didFailToDecode(count: errors.count, first: errors.first.map { "\($0)" } ?? "none")
        case .requiresFlushToResumeDecoding(let error):
            return .requiresFlushToResumeDecoding("\(error)")
        case .failed(let error):
            return .failed("\(error)")
        @unknown default:
            return .failed("unknown RenderingEvent")
        }
    }
}

// MARK: - The driver

/// One sample on its way to a receiver: the sample, the owner's flush generation when it was
/// submitted, and a 1-based ordinal for logs.
@available(macOS 27, iOS 27, tvOS 27, visionOS 27, *)
struct ReceiverSubmission: Sendable {
    let sample: CMReadySampleBuffer<CMSampleBuffer.DynamicContent>
    let generation: UInt64
    let ordinal: Int
}

/// What travels through a driver's mailbox: a sample, or a flush the owner requested in line with
/// its samples (`requestFlush`), so the flush lands after every sample submitted before it and
/// before every sample submitted after it.
@available(macOS 27, iOS 27, tvOS 27, visionOS 27, *)
enum ReceiverMailboxItem: Sendable {
    case sample(ReceiverSubmission)
    case flush(generation: UInt64, removingDisplayedImage: Bool)
}


/// Owns one receiver on one serial actor, feeds it in submission order, and reports every result
/// and rendering event to its owner.
///
/// **Pacing.** The legacy paths poll `isReadyForMoreMediaData`. Here readiness is the SDK's own
/// `enqueue(_:)` suspending ("Suspends until the receiver is ready for more media data", DocC), and
/// the owner keeps a count of samples it has submitted whose enqueue has not finished yet; that
/// count is its "wants more" flag.
///
/// **Order.** Samples go through an `AsyncStream` mailbox drained by one loop, so they reach the
/// receiver in exactly the order they were submitted, never interleaved.
///
/// **Flush generations.** A flush has to do two things: cancel an enqueue that is suspended right
/// now (only a direct `flush()` on the receiver does that; the mailbox loop is the thing that is
/// suspended), and drop samples submitted before it that have not reached the receiver yet. The
/// owner stamps each sample with its flush generation and bumps the generation when it flushes.
/// The receiver is flushed exactly once per generation, by whichever gets there first: the direct
/// `flush(toGeneration:)` call, or the loop meeting the first sample of the new generation. A
/// sample from an older generation is skipped. So a frame submitted after a flush is never wiped by
/// that flush arriving late, and a frame submitted before it never reaches the screen after it.
///
/// **Removal.** `removeReceiver(_:at:)` takes the receiver as `sending` and has no synchronous form
/// (swiftinterface:1457). The driver first flushes (so a suspended enqueue returns
/// `.cancelledDueToFlush`), waits for its loop to exit so nothing else holds the receiver, and only
/// then hands it over. Owners with a synchronous teardown contract block on `detach` with a timeout.
@available(macOS 27, iOS 27, tvOS 27, visionOS 27, *)
actor VideoReceiverDriver<Receiver: VideoSampleReceiving> {

    typealias Detacher = @Sendable (sending Receiver, CMTime) async -> Bool
    typealias Reporter = ReceiverDriverReporter

    private var receiver: Receiver?
    private let detacher: Detacher
    private let report: Reporter
    private let continuation: AsyncStream<ReceiverMailboxItem>.Continuation
    private let mailbox: AsyncStream<ReceiverMailboxItem>
    private var loopTask: Task<Void, Never>?
    private var eventsTask: Task<Void, Never>?
    private var appliedGeneration: UInt64 = 0
    private var detached = false

    init(receiver: sending Receiver, detacher: @escaping Detacher, report: @escaping Reporter) {
        self.receiver = receiver
        self.detacher = detacher
        self.report = report
        let (stream, continuation) = AsyncStream<ReceiverMailboxItem>.makeStream(bufferingPolicy: .unbounded)
        self.mailbox = stream
        self.continuation = continuation
    }

    /// Nonisolated and synchronous so the owner can submit without a hop; the mailbox keeps order.
    nonisolated func submit(_ submission: ReceiverSubmission) {
        continuation.yield(.sample(submission))
    }

    /// Flush to `generation` in line with the samples (stages 2 and 3). Synchronous and
    /// nonisolated like `submit`, so an owner that flushes and then submits from one thread gets
    /// that order at the receiver. Two halves, exactly one of which flushes the receiver per
    /// generation (the `appliedGeneration` rule): a marker in the mailbox, which the loop meets
    /// after every earlier sample, and a direct `flush(toGeneration:)` on the actor, which is the
    /// only thing that can cancel an enqueue suspended right now. Removing the displayed image is
    /// only ever done by the marker, inside the loop, so it can never wipe a later sample.
    nonisolated func requestFlush(toGeneration generation: UInt64, removingDisplayedImage: Bool) {
        continuation.yield(.flush(generation: generation, removingDisplayedImage: removingDisplayedImage))
        Task { await self.flush(toGeneration: generation) }
    }

    /// Start the enqueue loop and the rendering-event monitor. Idempotent.
    func activate() {
        guard loopTask == nil, !detached, let receiver else { return }
        let signals = receiver.renderingSignals
        let report = self.report
        eventsTask = Task {
            for await signal in signals {
                report(.renderingEvent(signal))
            }
            report(.renderingEventsEnded(cancelled: Task.isCancelled))
        }
        loopTask = Task { await self.drain() }
    }

    private func drain() async {
        for await item in mailbox {
            guard !detached, let receiver else { break }
            let submission: ReceiverSubmission
            switch item {
            case .flush(let generation, let removingDisplayedImage):
                if generation > appliedGeneration {
                    appliedGeneration = generation
                    receiver.flush()
                }
                // Only for the generation that still stands: a newer flush already superseded it.
                if removingDisplayedImage, generation == appliedGeneration {
                    await receiver.flush(removingDisplayedImage: true)
                }
                continue
            case .sample(let s):
                submission = s
            }
            if submission.generation < appliedGeneration {
                report(.skippedStale(ordinal: submission.ordinal, generation: submission.generation))
                continue
            }
            if submission.generation > appliedGeneration {
                // The owner flushed after the previous sample and the direct flush has not landed
                // yet. Apply it here, before this sample, so the late flush cannot wipe it.
                appliedGeneration = submission.generation
                receiver.flush()
            }
            let outcome: ReceiverEnqueueOutcome
            do {
                outcome = try await receiver.enqueue(submission.sample)
            } catch {
                outcome = .cancelledByTask
            }
            report(.enqueueFinished(ordinal: submission.ordinal, generation: submission.generation, outcome: outcome))
        }
    }

    /// Flush up to `generation`. A no-op when the loop already applied it.
    func flush(toGeneration generation: UInt64) {
        guard !detached, let receiver, generation > appliedGeneration else { return }
        appliedGeneration = generation
        receiver.flush()
    }

    /// Stop feeding, cancel any suspended enqueue, wait for the loop to let go of the receiver, then
    /// remove it at `time`. Returns what `removeReceiver` returned, or false when already detached.
    func detach(at time: CMTime) async -> Bool {
        guard !detached, let current = receiver else { return false }
        detached = true
        continuation.finish()
        current.flush()
        await loopTask?.value
        loopTask = nil
        eventsTask?.cancel()
        eventsTask = nil
        receiver = nil
        // The loop has exited and `receiver` is cleared, so this is the only reference the driver
        // holds. The compiler cannot see that a value read out of actor state is no longer shared,
        // hence the unsafe local; the invariant is the two lines above.
        nonisolated(unsafe) let handoff = current
        return await detacher(handoff, time)
    }
}

/// A driver with its receiver type erased, so an owner whose stored properties cannot name a
/// 27-only generic (a stored property cannot be `@available`-gated) can hold one as `AnyObject`
/// and a test can hand it a driver built around a fake receiver.
@available(macOS 27, iOS 27, tvOS 27, visionOS 27, *)
final class AnyVideoReceiverDriver: Sendable {

    private let submitSample: @Sendable (ReceiverSubmission) -> Void
    private let activateDriver: @Sendable () async -> Void
    private let flushDriver: @Sendable (UInt64) async -> Void
    private let requestFlushDriver: @Sendable (UInt64, Bool) -> Void
    private let detachDriver: @Sendable (CMTime) async -> Bool

    init<Receiver: VideoSampleReceiving>(_ driver: VideoReceiverDriver<Receiver>) {
        submitSample = { driver.submit($0) }
        activateDriver = { await driver.activate() }
        flushDriver = { await driver.flush(toGeneration: $0) }
        requestFlushDriver = { driver.requestFlush(toGeneration: $0, removingDisplayedImage: $1) }
        detachDriver = { await driver.detach(at: $0) }
    }

    func submit(_ submission: ReceiverSubmission) { submitSample(submission) }
    func activate() async { await activateDriver() }
    func flush(toGeneration generation: UInt64) async { await flushDriver(generation) }
    func requestFlush(toGeneration generation: UInt64, removingDisplayedImage: Bool) {
        requestFlushDriver(generation, removingDisplayedImage)
    }
    func detach(at time: CMTime) async -> Bool { await detachDriver(time) }
}
