import Foundation
import AVFoundation
import CoreMedia

// Stage 3 of the tvOS 27 Receiver migration, SHIPPED DARK: the main video renderer.
//
// What the 27 SDK replaces (AppleTVOS27.2.sdk, AVSampleBufferVideoRenderer.h): `enqueueSampleBuffer:`,
// `flush`, `flushWithRemovalOfDisplayedImage:completionHandler:`, `isReadyForMoreMediaData`,
// `status` and `error` are deprecated for Swift at 27.0 in favour of the Receiver from
// `AVSampleBufferRenderSynchronizer.sampleBufferReceiver(adding:)`; `addRenderer` and
// `removeRenderer(_:at:completionHandler:)` in favour of that call and `removeReceiver(_:at:) async`.
//
// How each legacy behaviour maps (see `ReceiverFeed` and `VideoReceiverDriver`):
// - attach: `AudioOutput.attachVideo(_:)` calls `attachReceiver(to:)` in place of
//   `addRenderer(displayLayer.sampleBufferRenderer)`, at the same moment in `play()` (after the layer
//   is in the view hierarchy, which is what the free-floating -12080 note in the host is about).
// - enqueue: `flushFrame` submits to the driver's mailbox; the driver awaits `enqueue(_:)`.
// - pacing: `isReadyForMoreMediaData` is the in-flight count (one sample waiting on the receiver
//   means the renderer is full), still counted by `noteReadiness` for the super resolution watchdog.
// - flush / seek: `flush(removingDisplayedImage:)` bumps the feed's generation and flushes in line
//   with the samples; a seek's hold-the-picture flush is the receiver's plain `flush()`, a clearing
//   flush is `flush(removingDisplayedImage: true)` run in order inside the driver's loop.
// - the -12080 recovery: the legacy path flushes a `.failed` queue target before its next enqueue;
//   here a failed or flush-required result or event flushes once per generation.
// - detach / teardown: `AudioOutput.detachVideo(_:)` removes the receiver with the same one-second
//   blocking wait as the legacy semaphore; the teardown flush that follows finds no receiver and runs
//   the legacy flush, which clears the picture exactly as today.
// - rate changes go to the synchronizer on both paths and are not touched.

/// Builds the driver a Receiver-path renderer attaches. TEST SEAM, as `ReceiverDriverFactory` is for
/// the trick-play surface.
@available(macOS 27, iOS 27, tvOS 27, visionOS 27, *)
typealias VideoReceiverDriverFactory = (_ report: @escaping ReceiverDriverReporter) -> AnyVideoReceiverDriver

extension SampleBufferRenderer {

    /// One sample may wait on the receiver's `enqueue(_:)` before the demux loops are told to hold.
    static let receiverMaxInFlight = 1

    static var osSupportsReceiver: Bool {
        if #available(macOS 27, iOS 27, tvOS 27, visionOS 27, *) {
            return true
        }
        return false
    }

    /// The switch first, then the OS. Pure, with the OS answer injectable.
    static func receiverPathSelected(switchOn: Bool,
                                     osSupportsReceiver: Bool = SampleBufferRenderer.osSupportsReceiver) -> Bool {
        guard switchOn else { return false }
        guard osSupportsReceiver else { return false }
        return true
    }

    static func makeReceiverFeed() -> ReceiverFeed {
        ReceiverFeed(logPrefix: "[Renderer]", maxInFlight: receiverMaxInFlight, recoversByFlush: true)
    }

    /// Attach this renderer's layer to `synchronizer` through a Receiver. Idempotent while attached.
    @available(macOS 27, iOS 27, tvOS 27, visionOS 27, *)
    func attachReceiver(to synchronizer: AVSampleBufferRenderSynchronizer) {
        guard let feed = receiverFeed, !feed.isAttached else { return }
        let report = feed.makeReporter()
        if let factory = receiverDriverFactoryForTesting as? VideoReceiverDriverFactory {
            feed.attach(factory(report), via: "test")
            return
        }
        let live = LiveVideoReceiver(synchronizer.sampleBufferReceiver(adding: displayLayer.sampleBufferRenderer),
                                     errorCode: feed.errorCodeSink)
        let driver = VideoReceiverDriver(
            receiver: live,
            detacher: { receiver, time in
                await synchronizer.removeReceiver(receiver.receiver, at: time)
            },
            report: report)
        feed.attach(AnyVideoReceiverDriver(driver), via: "sampleBufferReceiver(adding:)")
    }

    /// Remove the receiver at `time`, blocking up to one second (see `ReceiverFeed.detach`).
    @available(macOS 27, iOS 27, tvOS 27, visionOS 27, *)
    func detachReceiver(at time: CMTime) {
        receiverFeed?.detach(at: time)
    }
}
