import AVFoundation
import AVKit
import AetherEngine
import Combine
import Flutter
import MediaPlayer
import UIKit

/// System Picture in Picture on Apple TV, Stage 0 of
/// `.spec/TVOS-CAPABILITIES-AND-PIP-2026-09-24.md` section 1.7: the probe.
///
/// A port of `ios/Runner/Playback/IosPiPController.swift`, built for the same
/// engine, with the tvOS differences the design names (1.5):
///
///  * No `canStartPictureInPictureAutomaticallyFromInline`. The 27 SDK marks it
///    `API_UNAVAILABLE(tvos)`: on Apple TV the viewer always starts it.
///  * No screen-lock observers. There is no lock screen.
///  * `canStopPictureInPicture` (tvOS only) is observed and sent to Dart, so a
///    control can switch between start and stop the way Apple asks ("Apps
///    should re-inspect the system-provided picture in picture start button
///    image when this property changes").
///  * `isPictureInPicturePossible` is observed and sent to Dart, so nothing is
///    offered that cannot work.
///  * Its own channel, `moonfin/appletv_pip`, so the iOS contract on
///    `org.moonfin.ios/pip` is left exactly as it is. Pinned on both sides by
///    `test/platform/pip_channel_protocol_drift_test.dart`.
///
/// Two bindings, both kept because Stage 0 exists to measure them:
///
///  * Native route (IPTV/HLS and every source the engine remuxes for
///    AVPlayer): `AVPictureInPictureController(playerLayer:)` around the
///    engine's `nativePlayerLayer`, rebuilt on every `currentAVPlayer`
///    republish because a controller bound to the previous player shows a
///    black window (the iOS controller's finding).
///  * Software route (MPEG-2 antenna, VP9, software AV1): a sample-buffer
///    `ContentSource` around `softwarePiPSource`. Every report found says
///    `isPictureInPicturePossible` stays false for this on tvOS (FB9751461,
///    tvOS 15.1.1; Apple forum 706722). Nobody has measured tvOS 27. This does.
///
/// LIFETIME. The channel lives as long as the app (one per
/// `AppleTvVideoChannel`), so a Dart call made while nothing is playing gets a
/// plain "not possible" rather than a missing-plugin error. The binding lives
/// exactly as long as the player wrapper: `bind(wrapper:)` from the video
/// channel's `present`/`wrapperForPlatformView`, `unbind()` from `dismiss`.
///
/// ZERO TRACKING. Nothing here leaves the box. The probe line carries booleans
/// and enum names only: never a title, a URL or a channel.
@MainActor
final class AppleTvPiPController: NSObject {
    /// The wire, shared with `lib/platform/pip_service.dart` (`AppleTvPipWire`).
    enum Wire {
        static let channel = "moonfin/appletv_pip"
        // Dart to native.
        static let ready = "ready"
        static let start = "startPiP"
        static let stop = "stopPiP"
        // Native to Dart.
        static let possible = "onPipPossible"
        static let canStop = "onPipCanStop"
        static let changed = "onPiPChanged"
        static let action = "onPiPAction"
        static let failed = "onPipFailed"
        static let restore = "restore"
        static let unavailable = "pip_unavailable"
    }

    private let channel: FlutterMethodChannel
    private weak var wrapper: AetherPlayerWrapper?
    private var cancellables = Set<AnyCancellable>()

    private var pipController: AVPictureInPictureController?
    private var possibleObservation: NSKeyValueObservation?
    private var canStopObservation: NSKeyValueObservation?

    private var boundPlayer: AVPlayer?
    private var boundSoftwareSource: SoftwarePiPSource?

    /// How many times a native binding has looked for its layer and not found
    /// it. The platform view can attach after the engine republishes the
    /// player, so a miss is retried on a short timer, and given up after
    /// [Self.layerSearchLimit] tries (logged).
    private var layerSearchAttempts = 0
    private static let layerSearchLimit = 10
    private static let layerSearchInterval: TimeInterval = 0.3

    /// Last values sent to Dart, so a repeat is not sent twice.
    private var sentPossible: Bool?
    private var sentCanStop: Bool?
    private var isActive = false

    /// Dart has said it is listening. Nothing is pushed before that.
    private var dartReady = false

    /// Stage 2: holds the app awake for the stop after a window closes in
    /// the background (see `PiPCloseHold`).
    private let closeHold = PiPCloseHold()

    /// Whether the sample-buffer delegate's time range has been asked for on
    /// this binding (logged once).
    private var loggedTimeRangeCall = false

    init(messenger: FlutterBinaryMessenger) {
        channel = FlutterMethodChannel(name: Wire.channel, binaryMessenger: messenger)
        super.init()
        channel.setMethodCallHandler { [weak self] call, result in
            Task { @MainActor in
                guard let self else {
                    result(nil)
                    return
                }
                self.handle(call, result: result)
            }
        }
    }

    // MARK: - Dart

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case Wire.ready:
            dartReady = true
            // Re-send the current state even if it was sent before Dart was
            // listening; this is how a restarted isolate catches up.
            sentPossible = nil
            sentCanStop = nil
            publishState(reason: "ready")
            result(nil)
        case Wire.start:
            guard let pip = pipController, pip.isPictureInPicturePossible else {
                probe("start-refused")
                result(
                    FlutterError(
                        code: Wire.unavailable,
                        message: "Picture in Picture is not possible right now",
                        details: nil))
                return
            }
            probe("start")
            pip.startPictureInPicture()
            result(nil)
        case Wire.stop:
            probe("stop")
            pipController?.stopPictureInPicture()
            result(nil)
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    private func send(_ method: String, _ arguments: Any?) {
        guard dartReady else { return }
        channel.invokeMethod(method, arguments: arguments)
    }

    /// Sends `possible` and `canStop` if either changed, and writes the probe
    /// line either way.
    private func publishState(reason: String) {
        let possible = pipController?.isPictureInPicturePossible ?? false
        let canStop = pipController?.canStopPictureInPicture ?? false
        probe(reason)
        if possible != sentPossible {
            sentPossible = possible
            send(Wire.possible, possible)
        }
        if canStop != sentCanStop {
            sentCanStop = canStop
            send(Wire.canStop, canStop)
        }
    }

    // MARK: - Binding

    /// Starts following [wrapper]'s engine. Called once per presentation.
    func bind(wrapper: AetherPlayerWrapper) {
        if self.wrapper === wrapper { return }
        unbind()
        self.wrapper = wrapper
        guard let engine = AetherPlayerWrapper.sharedEngine() else {
            probe("bind-no-engine")
            return
        }
        engine.$currentAVPlayer
            .receive(on: DispatchQueue.main)
            .sink { [weak self] player in self?.rebindNative(player: player) }
            .store(in: &cancellables)
        engine.$softwarePiPSource
            .receive(on: DispatchQueue.main)
            .sink { [weak self] source in self?.rebindSoftware(source: source) }
            .store(in: &cancellables)
        // The sample-buffer delegate is asked about paused and the time range
        // only when told to look again: "should always be called whenever
        // playback is paused or unpaused" (AVPictureInPictureController_
        // AVSampleBufferDisplayLayerSupport.h, invalidatePlaybackState).
        wrapper.$state
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                guard let self, self.boundSoftwareSource != nil else { return }
                self.pipController?.invalidatePlaybackState()
            }
            .store(in: &cancellables)
        probe("bind")
    }

    /// The wrapper's engine was replaced under it (`adoptPicture`: the
    /// two-pictures swap, a grid picture made big, the guide's preview
    /// becoming the programme). [bind] follows the engine that was shared
    /// when it was called, once per presentation, so until 2026-11-27 the
    /// window went on following the engine that had been handed away: after
    /// any hand-over Picture in Picture was offered for (or refused because
    /// of) a picture that was no longer the big one, until the player was
    /// next presented. Bound again here to the engine the big picture plays
    /// on now. A window that is up shows the engine handed away, so it
    /// closes, as [unbind] closes one.
    func engineChanged() {
        guard let current = wrapper else { return }
        unbind()
        bind(wrapper: current)
        probe("engine-changed")
    }

    /// Stops following the wrapper. The player is going away; a window that
    /// is still up closes with it, and the engine is told so here as well as
    /// by the delegate, because the delegate may never be called for a
    /// controller that is being released.
    func unbind() {
        cancellables.removeAll()
        if isActive {
            pipController?.stopPictureInPicture()
            AetherPlayerWrapper.sharedEngine()?.pictureInPictureActive = false
            isActive = false
            send(Wire.changed, false)
        }
        teardownController()
        boundPlayer = nil
        boundSoftwareSource = nil
        wrapper = nil
        publishState(reason: "unbind")
    }

    private func rebindNative(player: AVPlayer?) {
        guard let player else {
            if boundPlayer != nil {
                teardownController()
                boundPlayer = nil
                publishState(reason: "native-gone")
            }
            return
        }
        boundSoftwareSource = nil
        guard player !== boundPlayer || pipController == nil else { return }
        boundPlayer = player
        teardownController()
        layerSearchAttempts = 0
        bindNativeLayer(for: player)
    }

    /// Finds the layer for [player] and builds the controller, retrying while
    /// the platform view has not attached it yet.
    private func bindNativeLayer(for player: AVPlayer) {
        guard boundPlayer === player, pipController == nil else { return }
        if let layer = playerLayer(for: player) {
            buildController(playerLayer: layer)
            return
        }
        layerSearchAttempts += 1
        guard layerSearchAttempts < Self.layerSearchLimit else {
            probe("native-layer-not-found")
            return
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + Self.layerSearchInterval) {
            [weak self] in
            self?.bindNativeLayer(for: player)
        }
    }

    private func rebindSoftware(source: SoftwarePiPSource?) {
        guard let source else {
            if boundSoftwareSource != nil {
                teardownController()
                boundSoftwareSource = nil
                publishState(reason: "software-gone")
            }
            return
        }
        guard source !== boundSoftwareSource || pipController == nil else { return }
        boundPlayer = nil
        boundSoftwareSource = source
        loggedTimeRangeCall = false
        teardownController()
        guard AVPictureInPictureController.isPictureInPictureSupported() else {
            probe("unsupported")
            return
        }
        let contentSource = AVPictureInPictureController.ContentSource(
            sampleBufferDisplayLayer: source.layer, playbackDelegate: self)
        configure(AVPictureInPictureController(contentSource: contentSource))
    }

    private func buildController(playerLayer: AVPlayerLayer) {
        guard AVPictureInPictureController.isPictureInPictureSupported() else {
            probe("unsupported")
            return
        }
        guard let pip = AVPictureInPictureController(playerLayer: playerLayer) else {
            probe("native-init-nil")
            return
        }
        configure(pip)
    }

    private func configure(_ pip: AVPictureInPictureController) {
        pip.delegate = self
        pipController = pip
        // `.initial` so a controller that is possible the moment it is built
        // still reports once.
        possibleObservation = pip.observe(
            \.isPictureInPicturePossible, options: [.initial, .new]
        ) { [weak self] _, _ in
            Task { @MainActor in self?.publishState(reason: "possible-changed") }
        }
        canStopObservation = pip.observe(
            \.canStopPictureInPicture, options: [.initial, .new]
        ) { [weak self] _, _ in
            Task { @MainActor in self?.publishState(reason: "canstop-changed") }
        }
        publishState(reason: "built")
    }

    private func teardownController() {
        possibleObservation?.invalidate()
        possibleObservation = nil
        canStopObservation?.invalidate()
        canStopObservation = nil
        pipController?.delegate = nil
        pipController = nil
    }

    /// The engine's own layer first (`nativePlayerLayer`, "the honest signal
    /// for hiding a PiP button"), then a search of the wrapper's render view,
    /// which is what the iOS controller does.
    private func playerLayer(for player: AVPlayer) -> AVPlayerLayer? {
        if let layer = AetherPlayerWrapper.sharedEngine()?.nativePlayerLayer,
            layer.player === player
        {
            return layer
        }
        guard let root = wrapper?.renderView.layer else { return nil }
        return Self.firstPlayerLayer(in: root, matching: player)
    }

    private static func firstPlayerLayer(
        in layer: CALayer, matching player: AVPlayer
    ) -> AVPlayerLayer? {
        if let playerLayer = layer as? AVPlayerLayer, playerLayer.player === player {
            return playerLayer
        }
        for sublayer in layer.sublayers ?? [] {
            if let found = firstPlayerLayer(in: sublayer, matching: player) {
                return found
            }
        }
        return nil
    }

    // MARK: - Probe

    /// One line per state change, start, stop and failure:
    ///
    /// `MTV-PIP system <event> possible=<bool> canStop=<bool> active=<bool>
    /// supported=<bool> bound=<native|software|none> backend=<engine backend>
    /// policy=<longForm|default|other> session=<wrapper|engine|both|none>`
    ///
    /// Filter on `MTV-PIP system`: the Top Shelf preview player already writes
    /// `MTV-PIP status ...` lines (AppleTvPreviewChannel), which are about a
    /// different player and not this feature.
    ///
    /// Written in debug and profile builds (MOONTV_PROBES), never in release.
    private func probe(_ event: String) {
        guard MoonTvLog.probesEnabled else { return }
        let engine = AetherPlayerWrapper.sharedEngine()
        let bound: String =
            boundSoftwareSource != nil ? "software" : (boundPlayer != nil ? "native" : "none")
        let policy: String
        switch AVAudioSession.sharedInstance().routeSharingPolicy {
        case .longFormAudio: policy = "longForm"
        case .default: policy = "default"
        default:
            policy = "other(\(AVAudioSession.sharedInstance().routeSharingPolicy.rawValue))"
        }
        // Two writers on one player is undefined (design 1.5 hard part 6), so
        // the line names both: the wrapper's NowPlayingController session and
        // the engine's own (only when `ownsVideoNowPlayingSession` was set).
        let wrapperSession =
            boundPlayer != nil && wrapper?.nowPlaying.attachedPlayer === boundPlayer
        let engineSession = engine?.videoNowPlayingSession != nil
        let session: String
        switch (wrapperSession, engineSession) {
        case (true, true): session = "both"
        case (true, false): session = "wrapper"
        case (false, true): session = "engine"
        case (false, false): session = "none"
        }
        MoonTvLog.probe(
            "MTV-PIP system \(event)"
                + " possible=\(pipController?.isPictureInPicturePossible ?? false)"
                + " canStop=\(pipController?.canStopPictureInPicture ?? false)"
                + " active=\(isActive)"
                + " supported=\(AVPictureInPictureController.isPictureInPictureSupported())"
                + " bound=\(bound)"
                + " backend=\(engine?.playbackBackend.rawValue ?? "noengine")"
                + " policy=\(policy)"
                + " session=\(session)")
    }
}

// MARK: - Stage 2: the stop after a window closed in the background

/// A background task for the few seconds Dart needs to send the stop after a
/// Picture in Picture window closed while the app was behind another one.
/// Built like `PlaybackLastGasp` (SceneDelegate.swift): state on an object,
/// ended by its timer or by tvOS, whichever is first. Nothing waits on Dart's
/// answer here; the stop is the Dart keeper's, and its outcome is Dart's
/// probe line (`MTV-PIP keeper`).
@MainActor
final class PiPCloseHold {
    /// Longer than Dart's own limit on the stop (6 s,
    /// `PlaybackBackgroundStop.answerWithin`), the same margin
    /// `PlaybackLastGasp.dartWait` gives.
    static let wait: TimeInterval = 8

    private var task: UIBackgroundTaskIdentifier = .invalid
    private var attempt = 0
    private var startedAt: Date?

    func begin() {
        if task != .invalid { finish(attempt, outcome: "superseded") }
        attempt += 1
        let mine = attempt
        startedAt = Date()
        task = UIApplication.shared.beginBackgroundTask(
            withName: "MoonTV Picture in Picture close"
        ) { [weak self] in
            MainActor.assumeIsolated {
                self?.finish(mine, outcome: "expired")
            }
        }
        MoonTvLog.probe("MTV-PIP close hold begin")
        DispatchQueue.main.asyncAfter(deadline: .now() + Self.wait) { [weak self] in
            MainActor.assumeIsolated {
                self?.finish(mine, outcome: "timer")
            }
        }
    }

    private func finish(_ which: Int, outcome: String) {
        guard which == attempt, task != .invalid else { return }
        let ms = startedAt.map { Int(Date().timeIntervalSince($0) * 1000) } ?? -1
        MoonTvLog.probe("MTV-PIP close hold end outcome=\(outcome) ms=\(ms)")
        UIApplication.shared.endBackgroundTask(task)
        task = .invalid
    }
}

// MARK: - AVPictureInPictureControllerDelegate

extension AppleTvPiPController: AVPictureInPictureControllerDelegate {
    nonisolated func pictureInPictureControllerDidStartPictureInPicture(
        _ pictureInPictureController: AVPictureInPictureController
    ) {
        Task { @MainActor in
            // Arms the engine's keepalive and the in-place item handover
            // (AetherEngine `pictureInPictureActive`, `nativePlayerLayer` docs).
            AetherPlayerWrapper.sharedEngine()?.pictureInPictureActive = true
            isActive = true
            probe("did-start")
            send(Wire.changed, true)
        }
    }

    nonisolated func pictureInPictureController(
        _ pictureInPictureController: AVPictureInPictureController,
        failedToStartPictureInPictureWithError error: Error
    ) {
        let code = (error as NSError).code
        let domain = (error as NSError).domain
        Task { @MainActor in
            probe("failed domain=\(domain) code=\(code)")
            // Domain and code only: an error's description is not ours to
            // forward, and Dart needs no more than "it did not start".
            send(Wire.failed, "\(domain):\(code)")
        }
    }

    nonisolated func pictureInPictureControllerDidStopPictureInPicture(
        _ pictureInPictureController: AVPictureInPictureController
    ) {
        Task { @MainActor in
            AetherPlayerWrapper.sharedEngine()?.pictureInPictureActive = false
            isActive = false
            // Stage 2 (.spec/PICTURE-IN-PICTURE-UX-2026-09-26.md): a window
            // closed while the app is behind another one leaves nothing
            // keeping the app running, and Dart still has to tell the server
            // to let the channel go (lib/playback/pip_session_keeper.dart,
            // which sends the same stop leaving the app would have). This
            // buys it the time, as PlaybackLastGasp does for a plain trip
            // to the Home Screen. Before `send`, so the time is held before
            // Dart hears.
            let background = UIApplication.shared.applicationState == .background
            if background { closeHold.begin() }
            probe("did-stop background=\(background ? 1 : 0)")
            send(Wire.changed, false)
        }
    }

    nonisolated func pictureInPictureController(
        _ pictureInPictureController: AVPictureInPictureController,
        restoreUserInterfaceForPictureInPictureStopWithCompletionHandler
            completionHandler: @escaping (Bool) -> Void
    ) {
        Task { @MainActor in
            probe("restore")
            send(Wire.action, Wire.restore)
            // Stage 0 never leaves the player host, so the interface to
            // restore is already on screen. Apple: "If your application takes
            // too long, the restoring player will be terminated."
            completionHandler(true)
        }
    }
}

// MARK: - AVPictureInPictureSampleBufferPlaybackDelegate

extension AppleTvPiPController: AVPictureInPictureSampleBufferPlaybackDelegate {
    nonisolated func pictureInPictureController(
        _ pictureInPictureController: AVPictureInPictureController, setPlaying playing: Bool
    ) {
        Task { @MainActor in
            probe("sb-setPlaying \(playing)")
            boundSoftwareSource?.setPlaying(playing)
        }
    }

    nonisolated func pictureInPictureControllerTimeRangeForPlayback(
        _ pictureInPictureController: AVPictureInPictureController
    ) -> CMTimeRange {
        MainActor.assumeIsolated {
            // The reports say this is NEVER CALLED on tvOS. The probe line is
            // how Stage 0 finds out whether that still holds on 27. Once per
            // binding: if it IS called, it is called often.
            if !loggedTimeRangeCall {
                loggedTimeRangeCall = true
                probe("sb-timeRange-called")
            }
            return boundSoftwareSource?.timeRange()
                ?? CMTimeRange(start: .negativeInfinity, duration: .positiveInfinity)
        }
    }

    nonisolated func pictureInPictureControllerIsPlaybackPaused(
        _ pictureInPictureController: AVPictureInPictureController
    ) -> Bool {
        MainActor.assumeIsolated {
            boundSoftwareSource?.isPaused ?? true
        }
    }

    nonisolated func pictureInPictureController(
        _ pictureInPictureController: AVPictureInPictureController,
        didTransitionToRenderSize newRenderSize: CMVideoDimensions
    ) {}

    nonisolated func pictureInPictureController(
        _ pictureInPictureController: AVPictureInPictureController,
        skipByInterval skipInterval: CMTime,
        completion completionHandler: @escaping () -> Void
    ) {
        Task { @MainActor in
            boundSoftwareSource?.skip(by: skipInterval.seconds)
            // "Failure to invoke this completion handler ... will result in
            // playback UI permanently stuck in a 'seeking' state."
            completionHandler()
        }
    }
}
