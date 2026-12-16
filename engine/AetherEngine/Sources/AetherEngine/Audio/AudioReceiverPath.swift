import Foundation
import AVFoundation
import CoreMedia

// Stage 2 of the tvOS 27 Receiver migration, SHIPPED DARK: the audio output's own renderer.
//
// What the 27 SDK replaces (AppleTVOS27.2.sdk, AVSampleBufferAudioRenderer.h):
// - `enqueueSampleBuffer:`, `flush`, `isReadyForMoreMediaData`, `status` and `error` are deprecated
//   for Swift at 27.0: "Attach renderer to a render synchronizer with sampleBufferReceiver(adding:)
//   and use the receiver's enqueue(_:) async or enqueueImmediately(_:) methods instead", "use
//   EnqueueResult from enqueue(_:) ... and RenderingEvent from renderingEventsAfterFinishedEnqueuing".
// - AVSampleBufferRenderSynchronizer `addRenderer` likewise; the audio overloads are
//   `sampleBufferReceiver(adding: AVSampleBufferAudioRenderer) -> sending Receiver` and
//   `removeReceiver(_: sending Receiver, at:) async -> Bool` (AVFoundation swiftinterface).
// - The audio Receiver's result cases are `enqueued`, `enqueuedWithSuggestedFlush([Reason])`,
//   `cancelledDueToFlush`, `cancelledDueToError(Error)`; its events `wasFlushedAutomatically(at:)`,
//   `outputConfigurationChanged`, `failed(Error)`.
//
// The legacy audio path always enqueues ("gating on isReadyForMoreMediaData dropped early samples
// before the synchronizer started"). The Receiver path keeps that: every buffer is submitted to the
// driver's unbounded mailbox at once, and the driver's awaited `enqueue(_:)` hands it to the
// renderer when the renderer has room. `isReadyForMoreMediaData` (read only by the background
// audio-only pump) becomes the in-flight count. The legacy path does not act on a renderer error or
// on the automatic-flush and output-configuration notifications; neither does this one, it logs them
// and reports the error code where `renderer.error` was read.

/// The real audio receiver, mapped into the engine's mirrors so it drives through the same
/// `VideoReceiverDriver` as the video stages.
@available(macOS 27, iOS 27, tvOS 27, visionOS 27, *)
final class LiveAudioReceiver: VideoSampleReceiving {

    let receiver: AVSampleBufferAudioRenderer.Receiver
    private let errorCode: (@Sendable (Int) -> Void)?

    init(_ receiver: sending AVSampleBufferAudioRenderer.Receiver, errorCode: (@Sendable (Int) -> Void)? = nil) {
        self.receiver = receiver
        self.errorCode = errorCode
    }

    nonisolated(nonsending) func enqueue(_ sample: CMReadySampleBuffer<CMSampleBuffer.DynamicContent>) async throws -> ReceiverEnqueueOutcome {
        let result = try await receiver.enqueue(sample)
        if case .cancelledDueToError(let e) = result { errorCode?((e as NSError).code) }
        return Self.map(result)
    }

    func flush() {
        receiver.flush()
    }

    var renderingSignals: AsyncMapSequence<some Sendable & AsyncSequence<AVSampleBufferAudioRenderer.Receiver.RenderingEvent, Never>, ReceiverRenderingSignal> {
        let errorCode = self.errorCode
        return receiver.renderingEventsAfterFinishedEnqueuing.map { event in
            if case .failed(let e) = event { errorCode?((e as NSError).code) }
            return Self.map(event)
        }
    }

    static func map(_ result: AVSampleBufferAudioRenderer.Receiver.EnqueueResult) -> ReceiverEnqueueOutcome {
        switch result {
        case .enqueued:
            return .enqueued
        case .enqueuedWithSuggestedFlush(let reasons):
            return .enqueuedWithSuggestedFlush(reasons.map(token).joined(separator: ","))
        case .cancelledDueToFlush:
            return .cancelledDueToFlush
        case .cancelledDueToError(let error):
            return .cancelledDueToError("\(error)")
        @unknown default:
            return .cancelledDueToError("unknown EnqueueResult")
        }
    }

    static func map(_ event: AVSampleBufferAudioRenderer.Receiver.RenderingEvent) -> ReceiverRenderingSignal {
        switch event {
        case .wasFlushedAutomatically(let at):
            return .wasFlushedAutomatically(atSeconds: at.seconds)
        case .outputConfigurationChanged:
            return .outputConfigurationChanged
        case .failed(let error):
            return .failed("\(error)")
        @unknown default:
            return .failed("unknown RenderingEvent")
        }
    }

    static func token(_ reason: AVSampleBufferAudioRenderer.Receiver.SuggestedFlushReason) -> String {
        switch reason {
        case .wasFlushedAutomatically(let at):
            return "wasFlushedAutomatically(at=\(String(format: "%.3f", at.seconds)))"
        case .outputConfigurationChanged:
            return "outputConfigurationChanged"
        @unknown default:
            return "unknown"
        }
    }
}

/// Builds the driver a Receiver-path audio output attaches. TEST SEAM: a test hands one in at init
/// and gets a driver around a fake receiver; production builds the live one from the synchronizer.
@available(macOS 27, iOS 27, tvOS 27, visionOS 27, *)
typealias AudioReceiverDriverFactory = (_ report: @escaping ReceiverDriverReporter) -> AnyVideoReceiverDriver

extension AudioOutput {

    /// Pacing on the Receiver path: one buffer may wait on the receiver's `enqueue(_:)` before
    /// `isReadyForMoreMediaData` goes false. The legacy flag is read only by the background
    /// audio-only pump, and a suspended enqueue is the renderer saying it is full.
    static let receiverMaxInFlight = 1

    /// Whether this OS has `AVSampleBufferAudioRenderer.Receiver` (27 and later).
    static var osSupportsReceiver: Bool {
        if #available(macOS 27, iOS 27, tvOS 27, visionOS 27, *) {
            return true
        }
        return false
    }

    /// The switch first, then the OS. Pure, with the OS answer injectable, so both gates are pinned
    /// by tests on any host.
    static func receiverPathSelected(switchOn: Bool,
                                     osSupportsReceiver: Bool = AudioOutput.osSupportsReceiver) -> Bool {
        guard switchOn else { return false }
        guard osSupportsReceiver else { return false }
        return true
    }

    static func makeReceiverFeed() -> ReceiverFeed {
        ReceiverFeed(logPrefix: "[AudioOutput]", maxInFlight: receiverMaxInFlight, recoversByFlush: false)
    }

    /// Attach the audio renderer through `sampleBufferReceiver(adding:)` (or the test factory) and
    /// start feeding. Called once, from init, in place of `addRenderer(renderer)`.
    @available(macOS 27, iOS 27, tvOS 27, visionOS 27, *)
    func attachAudioReceiver(feed: ReceiverFeed, factory: Any?) {
        let report = feed.makeReporter()
        if let factory = factory as? AudioReceiverDriverFactory {
            feed.attach(factory(report), via: "test")
            return
        }
        let live = LiveAudioReceiver(synchronizer.sampleBufferReceiver(adding: renderer),
                                     errorCode: feed.errorCodeSink)
        let synchronizer = self.synchronizer
        let driver = VideoReceiverDriver(
            receiver: live,
            detacher: { receiver, time in
                await synchronizer.removeReceiver(receiver.receiver, at: time)
            },
            report: report)
        feed.attach(AnyVideoReceiverDriver(driver), via: "sampleBufferReceiver(adding:)")
    }
}
