import AVFoundation
import AVKit
import Combine
import Flutter
import UIKit
import AetherEngine

/// Picture in Picture for the AetherEngine backend on iPhone and iPad.
///
/// Native path: the engine plays through AVPlayer inside the wrapper's render
/// view, so build `AVPictureInPictureController(playerLayer:)` around the
/// engine's `nativePlayerLayer` (found in the render view's layer tree when
/// the engine has not published it yet).
///
/// Software path (VP9 / MPEG-2 antenna / VC-1 / software AV1): the engine
/// publishes `softwarePiPSource` (an `AVSampleBufferDisplayLayer` + transport
/// answers) exactly for this, so build a sample-buffer content source around
/// it. Live sources answer an indefinite time range, so the window shows the
/// live controls and never a seek bar.
///
/// THE SYSTEM STARTS IT (Apple, "Adopting Picture in Picture in a custom
/// player"): `canStartPictureInPictureAutomaticallyFromInline` is set, so
/// going to the Home Screen or another app while the picture plays puts it in
/// the corner, subject to the person's own Settings. `startPiP` from Dart is
/// the in-player button, a viewer's action in the foreground; Apple refuses a
/// start from the background, so Dart never asks for one there.
///
/// THE REBUILD RULE (round 21, 2026-11-08). The engine republishes
/// `currentAVPlayer` on an internal reload (audio switch, recovery, a channel
/// or quality change that could not keep the player). A controller bound to
/// the previous player shows a black window, and tearing the controller down
/// while its window is up closes the window. Apple's answer is the one used
/// here: with the window up, the controller is kept and its `contentSource`
/// is swapped once the new layer is ready for display ("Can be changed while
/// Picture in Picture is active, but the new content source must be ready for
/// display ... otherwise Picture in Picture will stop", AVKit header). With
/// no window up the controller is simply rebuilt. Dart's own channel and
/// quality changes are a stop and then a load, and the engine publishes nil
/// between them: with the window up that nil is a reload seam, so the
/// controller is held for the next source (`sourceWentAway`), and only a hold
/// nothing fills closes the window.
///
/// WHAT DART HEARS, on `org.moonfin.ios/pip`: `onPipReady` once a controller
/// exists, `onPipPossible` (bool) as `isPictureInPicturePossible` changes,
/// `onPiPChanged` (bool) at will-start and did-stop, `onPipFailed`
/// ("domain:code") when a start fails, `onPiPAction` "restore" for the
/// window's full-screen button, and `onScreenLock` (bool).
///
/// `onPiPChanged true` is sent at WILL-start, not did-start: Dart's live
/// player stops the channel when the app leaves the screen unless the window
/// is up (`PlaybackArbiter.pipActive`), and did-start arrives after the
/// animation, when the app is already in the background and the stop has
/// gone. Will-start is before that.
///
/// ZERO TRACKING. The log lines carry booleans, counts and enum names only:
/// never a title, a URL or a channel. They go through `EngineLog`, which the
/// app's diagnostic report carries in release builds too, so the next device
/// report says what the window did.
@MainActor
final class IosPiPController: NSObject {
    private let channel: FlutterMethodChannel
    private weak var wrapper: AetherPlayerWrapper?
    private weak var engine: AetherEngine?
    private var cancellables = Set<AnyCancellable>()

    private var pipController: AVPictureInPictureController?
    private let closeHold = IosPiPCloseHold()
    private var boundPlayer: AVPlayer?
    private var boundSoftwareSource: SoftwarePiPSource?
    private var reportedReady = false
    private var possibleObservation: NSKeyValueObservation?
    private var lastPossible = false

    /// Set between will-start and did-stop, so `onPiPChanged true` goes out
    /// once per window however many delegate calls arrive.
    private var announcedActive = false

    /// A swap of the window's content waiting for the new layer to be ready
    /// for display. Cancelled by any newer republish.
    private var pendingSwap: AnyCancellable?
    private var pendingLayerReady: NSKeyValueObservation?

    init(
        messenger: FlutterBinaryMessenger,
        wrapper: AetherPlayerWrapper,
        engine: AetherEngine?
    ) {
        channel = FlutterMethodChannel(
            name: "org.moonfin.ios/pip", binaryMessenger: messenger)
        self.wrapper = wrapper
        self.engine = engine
        super.init()

        channel.setMethodCallHandler { [weak self] call, result in
            Task { @MainActor in
                self?.handle(call, result: result)
            }
        }

        guard let engine else {
            log("no engine: Picture in Picture is off")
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
        // The layer can be published before the render view hosts it (a
        // load that finishes before the Flutter surface is up). The first
        // frame is the latest moment it is certainly attached, so a bind
        // that found nothing is tried again then.
        engine.$hasFirstFrameReadyForDisplay
            .receive(on: DispatchQueue.main)
            .filter { $0 }
            .sink { [weak self] _ in self?.retryBindIfUnbound() }
            .store(in: &cancellables)

        NotificationCenter.default.addObserver(
            self, selector: #selector(onLock),
            name: UIApplication.protectedDataWillBecomeUnavailableNotification,
            object: nil)
        NotificationCenter.default.addObserver(
            self, selector: #selector(onUnlock),
            name: UIApplication.protectedDataDidBecomeAvailableNotification,
            object: nil)
    }

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "initialize", "configureSharedContextBridge":
            // No-ops kept for channel compatibility. Readiness arrives
            // through onPipReady.
            result(nil)
        case "startPiP":
            if let pip = pipController, pip.isPictureInPicturePossible {
                log("start")
                pip.startPictureInPicture()
                result(nil)
            } else {
                log("start-refused possible=\(pipController?.isPictureInPicturePossible ?? false) bound=\(boundName)")
                result(
                    FlutterError(
                        code: "pip_unavailable", message: "No PiP source", details: nil))
            }
        case "dismissPiP":
            if windowUp { log("stop") }
            pipController?.stopPictureInPicture()
            // Dart leaving the player during a reload hold: nothing is
            // coming, so the controller goes with the window.
            if boundPlayer == nil && boundSoftwareSource == nil { teardownController() }
            result(nil)
        case "expectReload":
            // Dart: a restart that asks the server first is coming (the away
            // ladder's restart after its end). The reload hold lasts until
            // then, not reloadHoldSeconds from the stop (review 2026-11-11,
            // finding 9).
            let seconds = ((call.arguments as? [String: Any])?["seconds"] as? NSNumber)?
                .doubleValue ?? 0
            if seconds > 0 {
                reloadExpectedUntil = Date().addingTimeInterval(min(seconds, Self.maxExpectedReloadSeconds))
                log("reload expected within=\(Int(seconds))s")
            }
            result(nil)
        case "updateTimeline", "updatePlaybackState":
            // AVPlayer owns the PiP timeline.
            result(nil)
        default:
            result(nil)
        }
    }

    // MARK: - Source binding

    private var boundName: String {
        if boundSoftwareSource != nil { return "software" }
        if boundPlayer != nil { return "native" }
        return "none"
    }

    private var windowUp: Bool { pipController?.isPictureInPictureActive == true }

    private func rebindNative(player: AVPlayer?) {
        guard let player else {
            if boundPlayer != nil {
                boundPlayer = nil
                sourceWentAway(kind: "native")
            }
            return
        }
        guard player !== boundPlayer || pipController == nil else { return }
        boundSoftwareSource = nil
        boundPlayer = player
        cancelPendingSwap()
        cancelReloadHold()

        guard let layer = findPlayerLayer(for: player) else {
            log("native-layer-not-found, waiting for the view")
            // The layer may not be hosted yet, so retry on the next runloop
            // turn after the engine attaches it (and again on the first frame).
            DispatchQueue.main.async { [weak self] in
                guard let self, self.boundPlayer === player else { return }
                if let layer = self.findPlayerLayer(for: player) {
                    self.present(playerLayer: layer)
                }
            }
            return
        }
        present(playerLayer: layer)
    }

    private func rebindSoftware(source: SoftwarePiPSource?) {
        guard let source else {
            if boundSoftwareSource != nil {
                boundSoftwareSource = nil
                sourceWentAway(kind: "software")
            }
            return
        }
        guard source !== boundSoftwareSource || pipController == nil else { return }
        boundPlayer = nil
        boundSoftwareSource = source
        cancelPendingSwap()
        cancelReloadHold()
        present(softwareSource: source)
    }

    /// The engine published nil for the bound source. A plain stop with no
    /// window up: the controller goes. With the window up it is a reload seam
    /// (Dart's channel or quality change is a stop and then a load; the
    /// engine's own native-to-native reloads keep the player and never come
    /// here), so the controller and its window are HELD for the next source,
    /// which swaps in when ready. A hold nothing fills within
    /// [reloadHoldSeconds] is a stop after all, and the window is closed.
    private func sourceWentAway(kind: String) {
        guard windowUp else {
            log("unbind \(kind)")
            teardownController()
            return
        }
        log("hold window through reload from=\(kind)")
        reloadHold?.cancel()
        reloadHold = Task { @MainActor [weak self] in
            try? await Task.sleep(nanoseconds: UInt64(Self.reloadHoldSeconds * 1_000_000_000))
            guard let self, !Task.isCancelled else { return }
            // A restart Dart said was coming may still be asking the server.
            while let until = self.reloadExpectedUntil, until.timeIntervalSinceNow > 0 {
                self.log("hold kept for the expected reload")
                try? await Task.sleep(nanoseconds: UInt64(until.timeIntervalSinceNow * 1_000_000_000))
                guard !Task.isCancelled else { return }
            }
            self.reloadExpectedUntil = nil
            self.reloadHold = nil
            guard self.boundPlayer == nil, self.boundSoftwareSource == nil else { return }
            self.log("hold expired, closing the window")
            self.pipController?.stopPictureInPicture()
            self.teardownController()
        }
    }

    /// Long enough for an antenna channel to lock and the server to start
    /// its stream (3 to 8 s measured) AND for a quality restart, which the
    /// Dart side allows 20 s before its first picture
    /// (kQualityRestartStallHold); a shorter hold closed the window and
    /// stopped the channel on a slow Automatic restart (review 2026-11-09
    /// PLAY-11). Short enough that a window left over a genuine stop does
    /// not sit frozen for long.
    static let reloadHoldSeconds: Double = 25
    private var reloadHold: Task<Void, Never>?

    /// Until when a reload Dart announced (`expectReload`) may still be on
    /// its way: the hold stands at least that long. Cleared by the next
    /// source, and by the hold's end.
    private var reloadExpectedUntil: Date?

    /// The longest `expectReload` is believed, so a fault cannot hold a
    /// frozen window for long.
    static let maxExpectedReloadSeconds: Double = 90

    private func cancelReloadHold() {
        reloadHold?.cancel()
        reloadHold = nil
        reloadExpectedUntil = nil
    }

    /// A bind that found no layer is tried once more when the engine has a
    /// first frame: by then the layer is hosted.
    private func retryBindIfUnbound() {
        guard pipController == nil, pendingSwap == nil, pendingLayerReady == nil else { return }
        if let player = boundPlayer, let layer = findPlayerLayer(for: player) {
            log("bind-retry native")
            present(playerLayer: layer)
        }
    }

    /// Native layer: a new controller, or (window up) a swap of the window's
    /// content once the layer is ready for display.
    private func present(playerLayer: AVPlayerLayer) {
        if let pip = pipController, pip.isPictureInPictureActive {
            let swap = { [weak self, weak pip] in
                guard let self, let pip, self.pipController === pip,
                    self.boundPlayer === playerLayer.player
                else { return }
                self.cancelPendingSwap()
                self.log("swap native ready=1")
                pip.contentSource = AVPictureInPictureController.ContentSource(
                    playerLayer: playerLayer)
            }
            if playerLayer.isReadyForDisplay {
                swap()
            } else {
                log("swap native ready=0, waiting")
                pendingLayerReady = playerLayer.observe(\.isReadyForDisplay, options: [.new]) {
                    layer, _ in
                    guard layer.isReadyForDisplay else { return }
                    Task { @MainActor in swap() }
                }
            }
            return
        }
        teardownController()
        guard AVPictureInPictureController.isPictureInPictureSupported() else {
            log("unsupported")
            return
        }
        guard let pip = AVPictureInPictureController(playerLayer: playerLayer) else {
            log("native-init-nil")
            return
        }
        configure(pip)
        log("bind native")
    }

    /// Software layer: a new controller, or (window up) a swap once the
    /// engine has drawn a first frame into the new layer.
    private func present(softwareSource source: SoftwarePiPSource) {
        if let pip = pipController, pip.isPictureInPictureActive {
            let swap = { [weak self, weak pip] in
                guard let self, let pip, self.pipController === pip,
                    self.boundSoftwareSource === source
                else { return }
                self.cancelPendingSwap()
                self.log("swap software ready=1")
                pip.contentSource = AVPictureInPictureController.ContentSource(
                    sampleBufferDisplayLayer: source.layer, playbackDelegate: self)
            }
            if engine?.hasFirstFrameReadyForDisplay == true {
                swap()
            } else if let engine {
                log("swap software ready=0, waiting")
                pendingSwap = engine.$hasFirstFrameReadyForDisplay
                    .receive(on: DispatchQueue.main)
                    .filter { $0 }
                    .first()
                    .sink { _ in swap() }
            }
            return
        }
        teardownController()
        guard AVPictureInPictureController.isPictureInPictureSupported() else {
            log("unsupported")
            return
        }
        let pip = AVPictureInPictureController(
            contentSource: AVPictureInPictureController.ContentSource(
                sampleBufferDisplayLayer: source.layer, playbackDelegate: self))
        configure(pip)
        log("bind software live=\(source.timeRange().duration.isPositiveInfinity ? 1 : 0)")
    }

    private func configure(_ pip: AVPictureInPictureController) {
        pip.delegate = self
        pip.canStartPictureInPictureAutomaticallyFromInline = true
        pipController = pip
        possibleObservation = pip.observe(
            \.isPictureInPicturePossible, options: [.initial, .new]
        ) { [weak self] pip, _ in
            let possible = pip.isPictureInPicturePossible
            Task { @MainActor in self?.sendPossible(possible) }
        }
        if !reportedReady {
            reportedReady = true
            channel.invokeMethod("onPipReady", arguments: nil)
        }
    }

    private func sendPossible(_ possible: Bool) {
        guard possible != lastPossible else { return }
        lastPossible = possible
        log("possible=\(possible ? 1 : 0) bound=\(boundName)")
        channel.invokeMethod("onPipPossible", arguments: possible)
    }

    private func teardownController() {
        cancelPendingSwap()
        cancelReloadHold()
        possibleObservation = nil
        pipController?.delegate = nil
        pipController = nil
        // With the delegate gone, the did-stop of a window closed here never
        // comes: Dart is told now, as did-stop would (review 2026-11-11,
        // finding 9: a hold that expired left the channel playing on in the
        // background with sound and no window).
        if announcedActive {
            engineForDelegate?.pictureInPictureActive = false
            let background = beginCloseHoldIfBackground()
            log("teardown with the window up: stop sent background=\(background ? 1 : 0)")
            announce(active: false)
        }
        sendPossible(false)
    }

    private func cancelPendingSwap() {
        pendingSwap?.cancel()
        pendingSwap = nil
        pendingLayerReady = nil
    }

    private func findPlayerLayer(for player: AVPlayer) -> AVPlayerLayer? {
        // The engine's own layer first (AetherEngine.nativePlayerLayer), then
        // the render view's tree, so moving where the engine hosts it cannot
        // quietly stop finding it. Either way it must be hosted: a layer in
        // no window is never "possible".
        if let layer = engine?.nativePlayerLayer, layer.player === player,
            layer.superlayer != nil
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

    // MARK: - Screen lock

    @objc private func onLock() {
        channel.invokeMethod("onScreenLock", arguments: true)
    }

    @objc private func onUnlock() {
        channel.invokeMethod("onScreenLock", arguments: false)
    }

    // MARK: - Log

    /// Through the engine's sink, so the app's diagnostic report carries it
    /// (release builds included). Booleans, counts and enum names only.
    private func log(_ event: String) {
        EngineLog.emit("[IosPiP] \(event)", category: .engine)
    }

    fileprivate func announce(active: Bool) {
        guard active != announcedActive else { return }
        announcedActive = active
        channel.invokeMethod("onPiPChanged", arguments: active)
    }

    fileprivate func send(_ method: String, _ arguments: Any?) {
        channel.invokeMethod(method, arguments: arguments)
    }

    fileprivate func beginCloseHoldIfBackground() -> Bool {
        let background = UIApplication.shared.applicationState == .background
        if background { closeHold.begin() }
        return background
    }

    fileprivate var engineForDelegate: AetherEngine? {
        engine ?? AetherPlayerWrapper.sharedEngine()
    }

    fileprivate var softwareSourceForDelegate: SoftwarePiPSource? { boundSoftwareSource }
}

/// A background task for the few seconds Dart needs to send the stop after a
/// Picture in Picture window closed while the app was behind another one.
/// The same shape as the Apple TV's `PiPCloseHold` (tvos/Runner/Playback/
/// Aether/AppleTvPiPController.swift): ended by its timer or by iOS,
/// whichever is first; nothing here waits on Dart's answer.
@MainActor
final class IosPiPCloseHold {
    /// Longer than Dart's own limit on the stop (6 s,
    /// `PlaybackBackgroundStop.answerWithin`), the margin the Apple TV gives.
    static let wait: TimeInterval = 8

    private var task: UIBackgroundTaskIdentifier = .invalid
    private var attempt = 0

    func begin() {
        if task != .invalid { finish(attempt) }
        attempt += 1
        let mine = attempt
        task = UIApplication.shared.beginBackgroundTask(
            withName: "MoonTV Picture in Picture close"
        ) { [weak self] in
            MainActor.assumeIsolated { self?.finish(mine) }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + Self.wait) { [weak self] in
            MainActor.assumeIsolated { self?.finish(mine) }
        }
    }

    private func finish(_ which: Int) {
        guard which == attempt, task != .invalid else { return }
        UIApplication.shared.endBackgroundTask(task)
        task = .invalid
    }
}

extension IosPiPController: AVPictureInPictureControllerDelegate {
    nonisolated func pictureInPictureControllerWillStartPictureInPicture(
        _ pictureInPictureController: AVPictureInPictureController
    ) {
        Task { @MainActor in
            // Arms the engine's keepalive and the in-place item handover
            // (AetherEngine `pictureInPictureActive`), and tells Dart before
            // the app's own leaving-the-screen stop can go out.
            engineForDelegate?.pictureInPictureActive = true
            log("will-start background=\(UIApplication.shared.applicationState == .background ? 1 : 0)")
            announce(active: true)
        }
    }

    nonisolated func pictureInPictureControllerDidStartPictureInPicture(
        _ pictureInPictureController: AVPictureInPictureController
    ) {
        Task { @MainActor in
            engineForDelegate?.pictureInPictureActive = true
            log("did-start")
            announce(active: true)
        }
    }

    nonisolated func pictureInPictureController(
        _ pictureInPictureController: AVPictureInPictureController,
        failedToStartPictureInPictureWithError error: Error
    ) {
        let code = (error as NSError).code
        let domain = (error as NSError).domain
        Task { @MainActor in
            engineForDelegate?.pictureInPictureActive = false
            log("failed domain=\(domain) code=\(code)")
            announce(active: false)
            // Domain and code only: an error's description is not ours to
            // forward, and Dart needs no more than "it did not start".
            send("onPipFailed", "\(domain):\(code)")
        }
    }

    nonisolated func pictureInPictureControllerDidStopPictureInPicture(
        _ pictureInPictureController: AVPictureInPictureController
    ) {
        Task { @MainActor in
            engineForDelegate?.pictureInPictureActive = false
            // A window closed while the app is behind another one (review
            // 2026-11-07, PLAY-5): nothing keeps the app running now, and
            // Dart still has to tell the server the session stopped
            // (lib/playback/pip_session_keeper.dart, and the live player's
            // own stop). Held BEFORE the send, as the Apple TV's PiPCloseHold
            // does, so the call reaches Dart and Dart's own background task
            // (moontv.pip-stop) can take over.
            let background = beginCloseHoldIfBackground()
            log("did-stop background=\(background ? 1 : 0)")
            announce(active: false)
        }
    }

    nonisolated func pictureInPictureController(
        _ pictureInPictureController: AVPictureInPictureController,
        restoreUserInterfaceForPictureInPictureStopWithCompletionHandler
            completionHandler: @escaping (Bool) -> Void
    ) {
        Task { @MainActor in
            // The player screen was never left (the app went to the
            // background with it on top), so there is nothing to rebuild:
            // Dart is told and the system brings the app forward.
            log("restore")
            send("onPiPAction", "restore")
            completionHandler(true)
        }
    }
}

extension IosPiPController: AVPictureInPictureSampleBufferPlaybackDelegate {
    nonisolated func pictureInPictureController(
        _ pictureInPictureController: AVPictureInPictureController, setPlaying playing: Bool
    ) {
        Task { @MainActor in
            softwareSourceForDelegate?.setPlaying(playing)
        }
    }

    nonisolated func pictureInPictureControllerTimeRangeForPlayback(
        _ pictureInPictureController: AVPictureInPictureController
    ) -> CMTimeRange {
        MainActor.assumeIsolated {
            softwareSourceForDelegate?.timeRange()
                ?? CMTimeRange(start: .negativeInfinity, duration: .positiveInfinity)
        }
    }

    nonisolated func pictureInPictureControllerIsPlaybackPaused(
        _ pictureInPictureController: AVPictureInPictureController
    ) -> Bool {
        MainActor.assumeIsolated {
            softwareSourceForDelegate?.isPaused ?? true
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
            softwareSourceForDelegate?.skip(by: skipInterval.seconds)
            completionHandler()
        }
    }
}
