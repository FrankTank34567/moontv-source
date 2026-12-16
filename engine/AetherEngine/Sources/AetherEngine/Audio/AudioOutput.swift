import Foundation
import AVFoundation
import CoreMedia

/// Audio output via AVSampleBufferAudioRenderer + AVSampleBufferRenderSynchronizer. The synchronizer is the
/// **master clock** for the whole player: video frames check synchronizer.currentTime() to decide presentation.
final class AudioOutput: @unchecked Sendable {

    let renderer: AVSampleBufferAudioRenderer
    let synchronizer: AVSampleBufferRenderSynchronizer

    private let lock = NSLock()

    /// Stage 2 of the tvOS 27 Receiver migration (`Audio/AudioReceiverPath.swift`), fixed at init:
    /// true only when `AetherEngine.experimentalReceiverAudio` was on AND the OS has the Receiver
    /// API. False: every statement below runs exactly as before.
    let receiverSelected: Bool
    /// The Receiver path's state; nil whenever `receiverSelected` is false.
    let receiverFeed: ReceiverFeed?

    /// The renderer's automatic flushes and output-configuration changes, for the thread that
    /// enqueues to take up (`AudioRefeed.swift`). Legacy path only: the Receiver path's rendering
    /// events carry the same two signals and are still log-only there (shipped dark).
    let refeedLatch = AudioRefeedLatch()
    private var rendererObservers: [NSObjectProtocol] = []

    /// `receiverDriverFactoryForTesting` holds an `AudioReceiverDriverFactory` (typed `Any` because
    /// the type is 27-only); production passes nil. `osSupportsReceiver` is injectable so a test on a
    /// 27 host can prove the fallback a pre-27 OS takes.
    init(receiverSwitch: Bool = AetherEngine.experimentalReceiverAudio,
         osSupportsReceiver: Bool = AudioOutput.osSupportsReceiver,
         receiverDriverFactoryForTesting: Any? = nil) {
        renderer = AVSampleBufferAudioRenderer()
        synchronizer = AVSampleBufferRenderSynchronizer()
        receiverSelected = Self.receiverPathSelected(switchOn: receiverSwitch, osSupportsReceiver: osSupportsReceiver)
        if receiverSelected, #available(macOS 27, iOS 27, tvOS 27, visionOS 27, *) {
            let feed = Self.makeReceiverFeed()
            receiverFeed = feed
            attachAudioReceiver(feed: feed, factory: receiverDriverFactoryForTesting)
        } else {
            receiverFeed = nil
            synchronizer.addRenderer(renderer)
            observeRendererRefeedSignals()
        }

        // Spatial audio for AirPods Pro/Max and HomePod: renderer spatializes multichannel when system-enabled.
        renderer.allowedAudioSpatializationFormats = .multichannel
    }

    deinit {
        for token in rendererObservers {
            NotificationCenter.default.removeObserver(token)
        }
        // The legacy renderer is released with the synchronizer and never removed. A receiver's
        // driver holds its own loop alive until it is detached, so it is removed here.
        if #available(macOS 27, iOS 27, tvOS 27, visionOS 27, *), let receiverFeed {
            receiverFeed.detachWithoutWaiting(at: synchronizer.currentTime())
        }
    }

    /// Apple, AVSampleBufferAudioRenderer.h: both notifications are "delivered on an arbitrary
    /// thread"; the answer (flush, then enqueue again) has to be "serialized with enqueueing sample
    /// buffers", so the observers only post to the latch, and the feeder thread acts on it.
    private func observeRendererRefeedSignals() {
        let latch = refeedLatch
        let synchronizer = self.synchronizer
        let nc = NotificationCenter.default
        rendererObservers.append(nc.addObserver(
            forName: .AVSampleBufferAudioRendererWasFlushedAutomatically,
            object: renderer, queue: nil
        ) { note in
            let flushTime = (note.userInfo?[AVSampleBufferAudioRendererFlushTimeKey] as? NSValue)?.timeValue
            let seconds = flushTime.flatMap { $0.isNumeric ? $0.seconds : nil } ?? .nan
            latch.post(.flushedAutomatically, flushTimeSeconds: seconds)
            EngineLog.emit(
                "[AudioOutput] renderer flushed automatically: flushTime="
                + "\(seconds.isFinite ? String(format: "%.3f", seconds) : "none") "
                + "clock=\(String(format: "%.3f", synchronizer.currentTime().seconds)) "
                + "rate=\(synchronizer.rate) \(AudioOutput.routeSummary())",
                category: .swPlayback)
        })
        rendererObservers.append(nc.addObserver(
            forName: .AVSampleBufferAudioRendererOutputConfigurationDidChange,
            object: renderer, queue: nil
        ) { _ in
            latch.post(.outputConfigurationChanged)
            EngineLog.emit(
                "[AudioOutput] renderer output configuration changed: "
                + "clock=\(String(format: "%.3f", synchronizer.currentTime().seconds)) "
                + "\(AudioOutput.routeSummary())",
                category: .swPlayback)
        })
    }

    /// The output route's port types and latency, for the two lines above: enough to tell an HDMI
    /// route from an AirPlay group in a report, and to see the latency the group settled at. Port
    /// types only, never the household's speaker names.
    static func routeSummary() -> String {
        #if os(iOS) || os(tvOS)
        let session = AVAudioSession.sharedInstance()
        let ports = session.currentRoute.outputs.map(\.portType.rawValue).joined(separator: "+")
        return "route=\(ports.isEmpty ? "none" : ports) outputs=\(session.currentRoute.outputs.count) "
            + "outputLatency=\(String(format: "%.3f", session.outputLatency))s"
        #else
        return "route=n/a"
        #endif
    }

    /// Stage 3 seam: attach the main video renderer. With its Receiver path selected
    /// (`SampleBufferRenderer.receiverSelected`) the renderer gets a receiver on this synchronizer;
    /// otherwise this is `attachVideoLayer(renderer.displayLayer)`, unchanged.
    func attachVideo(_ renderer: SampleBufferRenderer) {
        if renderer.receiverSelected, #available(macOS 27, iOS 27, tvOS 27, visionOS 27, *) {
            renderer.attachReceiver(to: synchronizer)
            return
        }
        attachVideoLayer(renderer.displayLayer)
    }

    /// Stage 3 seam: the counterpart of `attachVideo`. The Receiver path blocks on
    /// `removeReceiver` with the same one-second limit as the semaphore wait below, for the same
    /// -12080 reason.
    func detachVideo(_ renderer: SampleBufferRenderer) {
        if renderer.receiverSelected, #available(macOS 27, iOS 27, tvOS 27, visionOS 27, *) {
            renderer.detachReceiver(at: synchronizer.currentTime())
            return
        }
        detachVideoLayer(renderer.displayLayer)
    }

    /// Add the video display layer to the synchronizer for automatic A/V sync + frame pacing. On iOS18/tvOS18/
    /// macOS15+ Apple split the queue rendering surface onto displayLayer.sampleBufferRenderer; direct
    /// addRenderer(layer) still type-checks but on tvOS 26+ fails with FigVideoQueueRemote err=-12080 after the
    /// first enqueue, so attach the renderer instead.
    func attachVideoLayer(_ displayLayer: AVSampleBufferDisplayLayer) {
        if #available(tvOS 18.0, iOS 18.0, macOS 15.0, *) {
            synchronizer.addRenderer(displayLayer.sampleBufferRenderer)
        } else {
            synchronizer.addRenderer(displayLayer)
        }
    }

    /// Remove the video display layer and block until removal completes. The synchronizer detaches asynchronously;
    /// if the caller immediately assigns displayLayer.controlTimebase for a new Atmos session the layer is briefly
    /// owned by both (Apple-documented UB). Symptom: first PCM->Atmos switch after launch throws FigVideoQueueRemote
    /// err=-12080 and the display layer stops rendering (audio keeps going). The semaphore wait (sub-100ms) makes
    /// the handoff deterministic.
    func detachVideoLayer(_ displayLayer: AVSampleBufferDisplayLayer) {
        let semaphore = DispatchSemaphore(value: 0)
        if #available(tvOS 18.0, iOS 18.0, macOS 15.0, *) {
            synchronizer.removeRenderer(displayLayer.sampleBufferRenderer, at: synchronizer.currentTime()) { _ in
                semaphore.signal()
            }
        } else {
            synchronizer.removeRenderer(displayLayer, at: synchronizer.currentTime()) { _ in
                semaphore.signal()
            }
        }
        let result = semaphore.wait(timeout: .now() + .seconds(1))
        #if DEBUG
        if result == .timedOut {
            EngineLog.emit("[AudioOutput] detachVideoLayer: timed out waiting for synchronizer removal", category: .swPlayback)
        }
        #endif
    }

    var volume: Float {
        get { renderer.volume }
        set { renderer.volume = newValue }
    }

    /// Set playback speed (0.5-2.0). Hosts own rate state (lastRate/pausedByHost); this object is stateless about it.
    func setRate(_ rate: Float) {
        let at = synchronizer.currentTime()
        EngineLog.emit("[AudioOutput] setRate \(rate) at t=\(String(format: "%.3f", at.seconds))", category: .swPlayback)
        synchronizer.setRate(rate, time: at)
    }

    /// Pause audio (and the master clock). Hosts resume via setRate (pausedByHost pattern); deliberately no resume() here.
    func pause() {
        let at = synchronizer.currentTime()
        EngineLog.emit("[AudioOutput] pause at t=\(String(format: "%.3f", at.seconds))", category: .swPlayback)
        synchronizer.setRate(0.0, time: at)
    }

    /// Enqueue a decoded audio CMSampleBuffer. Always enqueues (renderer buffers internally); gating on
    /// isReadyForMoreMediaData dropped early samples before the synchronizer started, giving silence.
    func enqueue(sampleBuffer: CMSampleBuffer) {
        if let receiverFeed, #available(macOS 27, iOS 27, tvOS 27, visionOS 27, *) {
            // The mailbox is unbounded, so this never refuses a buffer while attached: the same
            // "always enqueue" as the legacy call. CMSampleBuffer is immutable once ready.
            nonisolated(unsafe) let handoff = sampleBuffer
            receiverFeed.submit(handoff)
        } else {
            renderer.enqueue(sampleBuffer)
        }

        let pts = CMSampleBufferGetPresentationTimeStamp(sampleBuffer)
        statsLock.lock()
        _enqueuedCount += 1
        if pts.isValid { _lastEnqueuedPTSSeconds = pts.seconds }
        let isFirst = _enqueuedCount == 1
        let rendererError = currentRendererError
        let logError = rendererError != nil && !isFirst && !_loggedRendererError
        if logError { _loggedRendererError = true }
        statsLock.unlock()

        // Once per session each, and release-visible (they were DEBUG-only until 2026-10-31, when a
        // profile build on the TV had a silent session and no line that said whether the renderer had
        // ever been handed a buffer): the first enqueue names the format the renderer accepted, and a
        // renderer error names the moment it stopped accepting.
        if isFirst {
            let fmt = CMSampleBufferGetFormatDescription(sampleBuffer).flatMap {
                CMAudioFormatDescriptionGetStreamBasicDescription($0)?.pointee
            }
            let sr = fmt.map { "\($0.mSampleRate)Hz" } ?? "?"
            let ch = fmt.map { "\($0.mChannelsPerFrame)ch" } ?? "?"
            let count = CMSampleBufferGetNumSamples(sampleBuffer)
            EngineLog.emit(
                "[AudioOutput] first enqueue: \(sr) \(ch), \(count) samples, "
                + "pts=\(pts.isValid ? String(format: "%.3f", pts.seconds) : "invalid") "
                + "volume=\(String(format: "%.2f", renderer.volume)) "
                + "renderer.error=\(String(describing: rendererError))",
                category: .swPlayback)
        } else if logError, let err = rendererError {
            EngineLog.emit("[AudioOutput] renderer error: \(err)", category: .swPlayback)
        }
    }

    // MARK: - Enqueue statistics (for the host's 1 Hz [SWDiag] line)

    private let statsLock = NSLock()
    private var _enqueuedCount = 0
    private var _lastEnqueuedPTSSeconds = Double.nan
    private var _loggedRendererError = false

    /// What the renderer has been handed since the session (or the last flush) began: how many
    /// buffers, the presentation time of the last one (the synchronizer's axis, so `lastPTSSeconds -
    /// currentTimeSeconds` is the renderer's lead over the clock), and the renderer's error code when it
    /// has one. The demux loops publish their own audio PTS only on the decoupled VOD path; the live
    /// paths (the DVR feeder's pump, the lockstep loop) never did, so the diagnostic line read
    /// `aLead=-` for every live session and was taken for "no audio clock" on 2026-10-31. This is the
    /// fallback the line uses, written on the feeder thread, read on the main actor.
    struct EnqueueStats: Equatable {
        let count: Int
        let lastPTSSeconds: Double
        let rendererErrorCode: Int?
    }

    var enqueueStats: EnqueueStats {
        statsLock.lock()
        let count = _enqueuedCount
        let last = _lastEnqueuedPTSSeconds
        statsLock.unlock()
        let code: Int?
        if let receiverFeed {
            code = receiverFeed.errorCode
        } else {
            code = (renderer.error as NSError?)?.code
        }
        return EnqueueStats(count: count, lastPTSSeconds: last, rendererErrorCode: code)
    }

    /// After a flush the renderer holds nothing, so the last PTS it was handed says nothing about its
    /// lead until the next enqueue. The count keeps running: the line prints deltas.
    private func forgetLastEnqueuedPTS() {
        statsLock.lock()
        _lastEnqueuedPTSSeconds = .nan
        statsLock.unlock()
    }

    var currentTime: CMTime {
        synchronizer.currentTime()
    }

    var currentTimeSeconds: Double {
        let t = CMTimeGetSeconds(currentTime)
        return t.isFinite ? t : 0
    }

    /// Whether the audio renderer can accept more samples. The combined demux loop normally paces on the
    /// video renderer; in background-audio-only mode (video dropped) it paces on this instead, so it does
    /// not buffer the rest of the file unbounded.
    var isReadyForMoreMediaData: Bool {
        if let receiverFeed {
            return receiverFeed.isReady
        }
        return renderer.isReadyForMoreMediaData
    }

    /// What the legacy `renderer.error` read says, on either path. The Receiver path reports the
    /// failure the last result or event named, cleared by a flush as the legacy status is.
    private var currentRendererError: Error? {
        if let receiverFeed {
            return receiverFeed.errorText.map { ReceiverPathError(description: $0) }
        }
        return renderer.error
    }

    /// Flushes the renderer on whichever path is attached. Callers hold `lock`.
    private func flushRendererLocked() {
        if let receiverFeed, #available(macOS 27, iOS 27, tvOS 27, visionOS 27, *) {
            receiverFeed.flush(removingDisplayedImage: false)
        } else {
            renderer.flush()
        }
    }

    /// Flush the audio renderer (call on seek). A refeed still pending is dropped with it: whoever
    /// flushes feeds again from its own position.
    func flush() {
        lock.lock()
        defer { lock.unlock() }
        flushRendererLocked()
        forgetLastEnqueuedPTS()
        refeedLatch.clear()
    }

    func stop() {
        lock.lock()
        defer { lock.unlock() }
        synchronizer.setRate(0.0, time: .zero)
        flushRendererLocked()
        forgetLastEnqueuedPTS()
        refeedLatch.clear()
    }

    /// Atomically jump the master clock to a time and resume at a rate. The ONLY way the clock is (re)anchored:
    /// demux loops call it once on the first decoded packet, seek paths call it directly. Avoids the
    /// falling-through-time races that pause -> flush -> setRate would expose.
    func seekClock(to time: CMTime, rate: Float) {
        lock.lock()
        defer { lock.unlock() }
        EngineLog.emit("[AudioOutput] seekClock to=\(String(format: "%.3f", time.seconds)) rate=\(rate)", category: .swPlayback)
        synchronizer.setRate(rate, time: time)
    }
}

/// The Receiver path's stand-in for `renderer.error` in the first-enqueue and error log lines.
struct ReceiverPathError: Error, CustomStringConvertible {
    let description: String
}
