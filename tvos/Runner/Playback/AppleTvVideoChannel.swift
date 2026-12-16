import AetherEngine
import Combine
import Flutter
import UIKit

/// FFmpeg decoder lines are rate limited before they cross to Dart
/// (CALM-STUTTER-2026-09-24.md fix C4, native half). A decoder fed the wrong
/// codec writes about 75 lines a second, each costing a main-queue hop and a
/// platform message, and they pushed everything else out of the 300-entry
/// crash dump. Same rule as the Dart LogService: the first 20 lines of each
/// FFmpeg context (`[h264 @ 0x...]`, and its "Last message repeated" form) in
/// each 10 s window go through, the rest are counted, and one line says how
/// many went. Engine and app lines are never limited. File scope, not nested
/// in the main-actor channel, because EngineLog calls its handler from
/// whatever thread emitted the line.
private final class FFmpegLineLimiter: @unchecked Sendable {
    private struct Window {
        let start: Date
        var kept = 0
        var dropped = 0
    }

    private static let perWindow = 20
    private static let windowSeconds: TimeInterval = 10
    private static let pattern = try! NSRegularExpression(
        pattern: #"^(?:Last message repeated \d+ times: )?\[([A-Za-z0-9_.\-]+) @ 0x[0-9a-fA-F]+\]"#)

    private let lock = NSLock()
    private var windows: [String: Window] = [:]

    /// The lines to forward for [line], in order: one summary for each window
    /// that has closed with drops, then the line itself unless it is dropped.
    func admit(_ line: String) -> [String] {
        let now = Date()
        lock.lock()
        defer { lock.unlock() }
        var out: [String] = []
        for (key, window) in windows
        where now.timeIntervalSince(window.start) >= Self.windowSeconds {
            windows[key] = nil
            if window.dropped > 0 {
                out.append(
                    "FFmpeg [\(key)]: \(window.dropped) more lines dropped on the device "
                        + "(keeping the first \(Self.perWindow) per \(Int(Self.windowSeconds)) s)")
            }
        }
        let range = NSRange(line.startIndex..., in: line)
        if let match = Self.pattern.firstMatch(in: line, range: range),
            let keyRange = Range(match.range(at: 1), in: line)
        {
            let key = String(line[keyRange])
            var window = windows[key] ?? Window(start: now)
            if window.kept >= Self.perWindow {
                window.dropped += 1
                windows[key] = window
                return out
            }
            window.kept += 1
            windows[key] = window
        }
        out.append(line)
        return out
    }
}

@MainActor
final class AppleTvVideoChannel: NSObject, FlutterStreamHandler {
    private let control: FlutterMethodChannel
    private let events: FlutterEventChannel
    private nonisolated(unsafe) var eventSink: FlutterEventSink?
    private weak var rootViewController: UIViewController?

    private var player: AetherPlayerWrapper?
    private var playerVC: AppleTvPlayerViewController?

    /// The pictures whose running engines `adoptPicture` can take ("stay connected", the owner
    /// 2026-11-14). Set by the app delegate.
    weak var gridChannel: AppleTvGridChannel?
    weak var secondPicture: AppleTvSecondPictureChannel?
    /// The guide's corner preview (`preview`): the channel the viewer picks while its preview is
    /// playing becomes the big picture on that engine (the owner 2026-11-21).
    weak var livePreview: AppleTvLivePreviewChannel?

    /// The volume Dart asked for, 0.0 to 1.0 (Dart sends 0 to 100).
    ///
    /// Until 2026-10-17 `setVolume` was a no-op on this channel (since the
    /// MPVKit port, facb9d326), so nothing Dart did to the sound reached the
    /// Apple TV: two pictures' muted big picture, the age limit's silence, and
    /// the last channel behind Home all played at full volume (the owner, 10-17:
    /// "The sound comes through, it should be silent on Home Screen"). Kept
    /// here as well as on the wrapper: a volume set before `present` (the
    /// channel behind Home is silenced before its first tune) has no wrapper
    /// to land on, so every new wrapper and every new source is given it.
    private var requestedVolume: Float = 1

    /// System Picture in Picture (Stage 0, the probe). Its channel lives as
    /// long as this one; it follows the player wrapper from `present` (or
    /// `wrapperForPlatformView`) to `dismiss`, because the wrapper is
    /// presentation-lifetime and the controller must be too.
    private let pip: AppleTvPiPController

    // MARK: - Live surface (unified overlay)
    //
    // The unified live TV overlay is Flutter drawn OVER the engine's picture.
    // Why not a Flutter texture: a bare AVPlayer cannot decode the antenna's
    // MPEG-2 transport stream and cannot start a fresh EVENT HLS transcode
    // (both measured 2026-09-12), and the engine's software route exposes no
    // decoded frames publicly (DecodedFrameHandler, SampleBufferRenderer and
    // the software host's display layer are all internal), so the picture
    // cannot be copied into a texture without forking the engine.
    //
    // Why not a native view under a transparent Flutter view: tried first,
    // measured 2026-09-12 on pid 62676. The engine rendered (layer ready for
    // display, enqueue counts climbing, audio audible) and `isViewOpaque` read
    // back false, yet the screen stayed black under the overlay: this Flutter
    // fork's Metal layer does not honour the runtime opacity toggle.
    //
    // So the picture is a platform view, the same `moonfin/aether_video`
    // UiKitView iOS and macOS already use for this engine. It lives inside
    // Flutter's own layer tree, composites correctly under Flutter content,
    // and as the guide's `liveVideo` widget it lands in the corner box by
    // layout, no frame maths. In surface mode `present` only creates the
    // wrapper (no player screen); the platform view attaches the wrapper's
    // render view when Flutter builds it. Same engine, same direct-play
    // transport stream, same display-criteria handling as the player screen.
    private var isSurfaceMode = false
    private var surfaceHeartbeat: Timer?
    private var surfaceFirstFrame: AnyCancellable?
    private var surfaceLoadStartedAt: CFTimeInterval = 0
    private var surfaceLastFramesEnqueued = 0
    private weak var surfacePlatformView: AppleTvAetherVideoPlatformView?
    private var stateTimer: Timer?
    private var lastTextTrackCount = -1
    private var lastClosedCaptionCount = -1
    private var lastAudioSignature = ""
    private var didComplete = false
    private var lastLoggedState: PlayerState?
    private var didReportTerminalError = false
    private var lastMetadata: [String: Any]?
    private var lastSubtitleStyle: [String: Any]?
    private var lastThemeConfig: [String: Any]?
    private var lastPromptStrings: [String: Any]?
    /// The Stage 2 detail panel's content (`setPlaybackInfo`), kept so a
    /// player presented after the push still gets it, the same way the
    /// prompt strings and theme are kept.
    private var lastPlaybackInfo: [String: Any]?
    /// Presents the Stage 2 detail panel over the player screen on the
    /// Down press it reports (Playback/Info, spec §4.1 to §4.6). Player-VC
    /// path only; the live surface path has its own Flutter overlay.
    private var infoCoordinator: PlaybackInfoCoordinator?

    /// True only while `dismiss()` is taking the player off screen because the
    /// app asked. `AppleTvPlayerViewController.viewDidDisappear` is the single
    /// call site of its `onExit`, and it fires for a Menu press and for an
    /// app-driven dismissal alike, so this is what separates the two. See the
    /// `onExit` assignment in `present(audioOnly:)`.
    private nonisolated(unsafe) var isDismissingProgrammatically = false

    static var lastCommand = "-"

    init(messenger: FlutterBinaryMessenger, rootViewController: UIViewController) {
        control = FlutterMethodChannel(
            name: "moonfin/appletv_video_control", binaryMessenger: messenger)
        events = FlutterEventChannel(
            name: "moonfin/appletv_video_events", binaryMessenger: messenger)
        self.rootViewController = rootViewController
        pip = AppleTvPiPController(messenger: messenger)
        super.init()
        control.setMethodCallHandler { [weak self] call, result in
            if call.method == "getCapabilities" {
                result(VideoCapabilityDetector.deviceProfileCapabilities())
                return
            }
            if call.method == "scrubStill" {
                // One still from the engine's OWN segment cache. No second
                // connection, no seek, no producer restart: the engine
                // decodes bytes it is already holding
                // (AetherEngine+ScrubThumbnail). This is the only picture
                // that exists for live television, which has no
                // pre-generated trickplay because the content did not exist
                // until now. nil is the ordinary "that part of the buffer is
                // not resident" answer and the Dart side keeps the last good
                // frame rather than blanking.
                let args = call.arguments as? [String: Any] ?? [:]
                let seconds = Double((args["positionMs"] as? NSNumber)?.intValue ?? 0) / 1000.0
                let maxWidth = (args["maxWidth"] as? NSNumber)?.intValue ?? 320
                let started = CFAbsoluteTimeGetCurrent()
                // One line per answer, with WHY a nil is nil. The report of
                // 2026-10-04 20:54 (a held 64x scan on a recording with no
                // trickplay) had no line at all from this path: the engine's
                // own `[ScrubStill] vod` line is `.verbose`, which the handler
                // never forwards. "not-resident" is the engine's segment
                // cache not holding that moment: it is produced only
                // `forwardWindowSegments` ahead of the parked playhead, so a
                // scan that has run a minute past it misses on every tick.
                func probe(_ outcome: String) {
                    let ms = Int((CFAbsoluteTimeGetCurrent() - started) * 1000)
                    MoonTvLog.probe("MTV-STILL native t=\(String(format: "%.2f", seconds)) w=\(maxWidth) \(outcome) ms=\(ms)")
                }
                Task { @MainActor in
                    guard let engine = AetherPlayerWrapper.sharedEngine() else {
                        probe("image=nil reason=no-engine")
                        result(nil)
                        return
                    }
                    guard engine.supportsCacheBackedStills else {
                        probe("image=nil reason=no-cache-backed-stills")
                        result(nil)
                        return
                    }
                    guard let cg = await engine.scrubThumbnail(atSeconds: seconds, maxWidth: maxWidth) else {
                        probe("image=nil reason=not-resident")
                        result(nil)
                        return
                    }
                    guard let jpeg = UIImage(cgImage: cg).jpegData(compressionQuality: 0.7) else {
                        probe("image=nil reason=jpeg")
                        result(nil)
                        return
                    }
                    probe("image=ok bytes=\(jpeg.count) px=\(cg.width)x\(cg.height)")
                    result(FlutterStandardTypedData(bytes: jpeg))
                }
                return
            }
            if call.method == "recordingSourceBudget" {
                // Asked by the Dart side BEFORE it routes a recording still
                // being written to the live host (timeshift Design R): the
                // bytes this device will give the recording's ring, or nil
                // when there is no room worth using, which sends the item
                // down today's path with nothing said on screen.
                let budget = AetherPlayerWrapper.recordingByteBudgetBytes()
                result(budget.map { NSNumber(value: $0) })
                return
            }
            if call.method == "adoptPicture" {
                let args = call.arguments as? [String: Any] ?? [:]
                Task { @MainActor in
                    result(self?.adoptPicture(args) ?? ["adopted": false, "handedBack": false])
                }
                return
            }
            if call.method == "showStillWatching" {
                // The Dart side blocks on the answer, so it must know whether
                // the modal is actually on screen before it starts waiting.
                Task { @MainActor in
                    result(self?.playerVC?.presentStillWatching() ?? false)
                }
                return
            }
            result(nil)
            Task { @MainActor in self?.handle(call) }
        }
        events.setStreamHandler(self)
    }

    nonisolated func onListen(withArguments arguments: Any?, eventSink: @escaping FlutterEventSink)
        -> FlutterError?
    {
        self.eventSink = eventSink
        return nil
    }

    nonisolated func onCancel(withArguments arguments: Any?) -> FlutterError? {
        eventSink = nil
        return nil
    }

    nonisolated private func send(_ payload: [String: Any]) {
        eventSink?(payload)
    }

    private func handle(_ call: FlutterMethodCall) {
        let args = call.arguments as? [String: Any] ?? [:]
        Self.lastCommand = call.method
        switch call.method {
        case "present":
            present(
                audioOnly: (args["audioOnly"] as? Bool) ?? false,
                surface: (args["surface"] as? Bool) ?? false)
        case "dismiss":
            dismiss()
        case "setSource":
            setSource(args)
        case "setEngineLogForwarding":
            setEngineLogForwarding((args["enabled"] as? Bool) == true)
        case "setAllowUntrustedTls":
            EngineTLS.applyHostTrust(args)
        case "setUiMetadata":
            lastMetadata = args
            playerVC?.applyUiMetadata(args)
            player?.applyNowPlayingMetadata(args)
        case "showNextUp":
            playerVC?.showNextUpCard(
                title: (args["title"] as? String) ?? "",
                episodeInfo: (args["episodeInfo"] as? String) ?? "",
                imageUrl: (args["imageUrl"] as? String) ?? "",
                isMinimal: (args["isMinimal"] as? Bool) ?? false,
                countdownStyle: (args["countdownStyle"] as? String) ?? "both",
                timeoutMs: (args["timeoutMs"] as? NSNumber)?.intValue ?? 0)
        case "hideNextUp":
            playerVC?.hideNextUpCard()
        case "showSkipSegment":
            playerVC?.showSkipSegment(
                label: (args["label"] as? String) ?? "Skip",
                countdownStyle: (args["countdownStyle"] as? String) ?? "both",
                segmentStartMs: (args["segmentStartMs"] as? NSNumber)?.intValue ?? 0,
                segmentEndMs: (args["segmentEndMs"] as? NSNumber)?.intValue ?? 0)
        case "hideSkipSegment":
            playerVC?.hideSkipSegment()
        case "showRemoteSubtitles":
            let results = (args["results"] as? [[String: Any]]) ?? []
            playerVC?.presentRemoteSubtitleResults(results)
        case "showSubtitleProgress":
            playerVC?.showSubtitleProgress((args["message"] as? String) ?? "Working\u{2026}")
        case "hideSubtitleProgress":
            playerVC?.hideSubtitleProgress(message: args["message"] as? String)
        case "configureSubtitleStyle":
            lastSubtitleStyle = args
            applySubtitleStyle(args)
        case "setThemeConfig":
            lastThemeConfig = args
            playerVC?.applyThemeConfig(args)
        case "setPromptStrings":
            lastPromptStrings = args
            playerVC?.applyPromptStrings(args)
        case "setPlaybackInfo":
            lastPlaybackInfo = args
            infoCoordinator?.apply(args)
        case "collapsePlaybackInfo":
            infoCoordinator?.collapse(cause: (args["cause"] as? String) ?? "host")
        case "play":
            player?.resume()
        case "pause":
            player?.pause()
        case "stop":
            player?.stop()
        case "seekToLiveEdge":
            // Live edge on whichever route is playing; a no-op when not live.
            Task { @MainActor in await AetherPlayerWrapper.sharedEngine()?.seekToLiveEdge() }
        case "withdrawGrowingSource":
            // The recording's timer has ended: the engine drains what it holds
            // to the true end and ends like any recording. No-op otherwise.
            player?.withdrawGrowingSource()
        case "seek":
            // Through the player screen when it is up, so a seek the app sends
            // (a remote skip, a segment skip) drops any scrub in progress.
            if let vc = playerVC {
                vc.seekFromHost(toSeconds: ms(args["positionMs"]))
            } else {
                player?.seek(to: ms(args["positionMs"]))
            }
            // State is otherwise only pushed by the 0.25s timer, so until the
            // next tick Dart still reads the pre-seek position with the player
            // reported as playing. Anything measuring how far behind we are
            // takes that sample as real and corrects against a position the
            // seek has already left. Android emits on the same discontinuity
            // for the same reason (Media3VideoView.onPositionDiscontinuity).
            markSeekInFlight()
        case "setSpeed":
            player?.setRate((args["speed"] as? NSNumber)?.floatValue ?? 1.0)
        case "setAudioTrack":
            player?.setAudioTrack((args["index"] as? NSNumber)?.int32Value ?? -1)
        case "setNightMode":
            // Settings > Audio > Night Mode changed while a programme is open.
            player?.setNightMode((args["on"] as? Bool) ?? false)
        case "setSpeakerGroupMode":
            // The Sound choice: standard | front | centre | surround; anything
            // else is standard (SpeakerGroupMode(wire:)).
            player?.setSpeakerGroupMode(SpeakerGroupMode(wire: args["mode"] as? String))
        case "setSubtitleTrack":
            let isExternal = (args["isExternalSubtitle"] as? Bool) == true
            let externalUrl = isExternal ? args["externalSubtitleUrl"] as? String : nil
            // The player keys its external tracks by the url addExternalSubtitle
            // built, so a selection takes the same conversion or the lookup misses
            // and selection falls back to guessing by position.
            player?.selectSubtitleTrack(
                (args["index"] as? NSNumber)?.int32Value ?? -1,
                externalUrl: externalUrl.flatMap { urlFrom($0)?.absoluteString } ?? externalUrl
            )
        case "addExternalSubtitle":
            addExternalSubtitle(args)
        case "setClosedCaptionTrack":
            player?.setClosedCaptionTrack((args["id"] as? NSNumber)?.int32Value ?? 0)
        case "disableSubtitleTrack":
            player?.disableSubtitles()
        case "setVolume":
            let volume = (args["volume"] as? NSNumber)?.floatValue ?? 100
            requestedVolume = min(max(volume / 100.0, 0), 1)
            player?.setUserVolume(requestedVolume)
        case "setAudioDelay":
            player?.setAudioDelay(ms(args["delayMs"]))
        case "setSubtitleDelay":
            player?.setSubtitleDelay(ms(args["delayMs"]))
        default:
            break
        }
    }

    private func ms(_ value: Any?) -> TimeInterval {
        ((value as? NSNumber)?.doubleValue ?? 0) / 1000.0
    }

    private func urlFrom(_ string: String) -> URL? {
        string.hasPrefix("/") ? URL(fileURLWithPath: string) : URL(string: string)
    }

    @discardableResult
    private func addExternalSubtitle(_ args: [String: Any]) -> Bool {
        guard let urlString = args["url"] as? String, let url = urlFrom(urlString) else {
            return false
        }
        // The name and language ride along, or the track lists as a bare entry
        // and nothing can match it by language.
        player?.addSubtitle(
            url: url,
            title: args["title"] as? String,
            language: args["language"] as? String)
        return true
    }

    private func applySubtitleStyle(_ args: [String: Any]) {
        guard let player = player else { return }
        applySubtitleStyle(args, on: player, vc: playerVC)
    }

    private func applySubtitleStyle(
        _ args: [String: Any], on player: AetherPlayerWrapper,
        vc: AppleTvPlayerViewController?
    ) {
        player.applySubtitleStyle(
            textColor: (args["textColor"] as? NSNumber)?.intValue,
            backgroundColor: (args["backgroundColor"] as? NSNumber)?.intValue,
            strokeColor: (args["strokeColor"] as? NSNumber)?.intValue,
            fontSize: (args["fontSize"] as? NSNumber)?.doubleValue,
            fontWeight: (args["fontWeight"] as? NSNumber)?.intValue,
            verticalOffset: (args["verticalOffset"] as? NSNumber)?.doubleValue,
            edgeStyle: (args["edgeStyle"] as? NSNumber)?.intValue,
            fontFamily: args["fontFamily"] as? String)
        vc?.baseSubtitlePos = player.baseSubtitlePos
    }

    private func present(audioOnly: Bool, surface: Bool = false) {
        if player != nil {
            // A platform view can create the wrapper before `present` runs
            // (`wrapperForPlatformView`), and then no branch below starts the
            // state timer: picture and sound, but no position, no `completed`
            // and a queue that never advances (audit SW-2).
            if stateTimer == nil { startStateTimer() }
            send(["event": "presented"])
            return
        }
        let created = AetherPlayerWrapper()
        player = created
        created.setUserVolume(requestedVolume)
        pip.bind(wrapper: created)
        created.onNowPlayingCommand = { [weak self] payload in
            self?.send(payload)
        }
        created.onPlayerError = { [weak self] payload in
            self?.send(payload)
        }
        created.onSharperPicture = { [weak self] payload in
            self?.send(payload)
        }
        created.onPlayingFormat = { [weak self] payload in
            self?.send(payload)
        }
        if surface, !audioOnly {
            isSurfaceMode = true
            startSurfaceProbes()
            MoonTvLog.probe("MTV-SURF presented headless (platform view will attach)")
            startStateTimer()
            send(["event": "presented"])
            return
        }
        if audioOnly {
            startStateTimer()
            send(["event": "presented"])
            return
        }
        let vc = AppleTvPlayerViewController(player: created)
        vc.modalPresentationStyle = .overFullScreen
        // A fresh controller is on screen, so any stale suppression from a
        // dismissal whose completion handler never ran must not silence it.
        isDismissingProgrammatically = false
        // `viewDidDisappear` fires for a Menu press and for `dismiss()` alike
        // and cannot tell them apart, so the flag below does. Without it the
        // live TV hosts, which present the native player only to swap it for a
        // texture, hear their own swap back as "the user left" and tear
        // themselves down mid-tune.
        vc.onExit = { [weak self] in
            guard let self, !self.isDismissingProgrammatically else { return }
            self.send(["event": "userExited"])
        }
        vc.onNext = { [weak self] in self?.send(["event": "next"]) }
        vc.onPrevious = { [weak self] in self?.send(["event": "previous"]) }
        vc.onSelectAudio = { [weak self] index in
            self?.send(["event": "selectAudio", "index": index])
        }
        vc.onSelectSubtitle = { [weak self] index in
            self?.send(["event": "selectSubtitle", "index": index])
        }
        // Keeps the stored delay on the Dart side in step with what the user
        // set here. Audio delay has no control on this path, so it stays zero.
        vc.onSubtitleDelayChanged = { [weak self] delayMs in
            self?.send([
                "event": "syncDelays",
                "audioDelayMs": 0,
                "subtitleDelayMs": delayMs,
            ])
        }
        vc.onSetSpeed = { [weak self] speed in
            self?.send(["event": "setSpeed", "speed": speed])
        }
        vc.onSetBitrate = { [weak self] mbps in
            self?.send(["event": "setBitrate", "mbps": mbps])
        }
        vc.onSelectChannel = { [weak self] channelId in
            self?.send(["event": "selectChannel", "channelId": channelId])
        }
        vc.onOpenGuide = { [weak self] in
            self?.send(["event": "openGuide"])
        }
        vc.onToggleFavorite = { [weak self] in
            self?.send(["event": "toggleFavorite"])
        }
        vc.onStillWatchingContinue = { [weak self] in
            self?.send(["event": "stillWatchingContinue"])
        }
        vc.onStillWatchingStop = { [weak self] in
            self?.send(["event": "stillWatchingStop"])
        }
        vc.onNextUpPlay = { [weak self] in
            self?.send(["event": "nextUpPlay"])
        }
        vc.onNextUpCancel = { [weak self] in
            self?.send(["event": "nextUpCancel"])
        }
        vc.onNextUpDismiss = { [weak self] in
            self?.send(["event": "nextUpDismiss"])
        }
        vc.onSkipSegmentSelect = { [weak self] in
            self?.send(["event": "skipSegment"])
        }
        vc.onUserSeek = { [weak self] positionMs in
            self?.send(["event": "userSeeked", "positionMs": positionMs])
        }
        vc.onSearchSubtitles = { [weak self] in
            self?.send(["event": "searchSubtitles"])
        }
        vc.onDownloadSubtitle = { [weak self] id in
            self?.send(["event": "downloadSubtitle", "id": id])
        }
        vc.onSyncplayLeave = { [weak self] in
            self?.send(["event": "syncplayLeave"])
        }
        vc.onSyncplayIgnoreWait = { [weak self] value in
            self?.send(["event": "syncplayIgnoreWait", "value": value])
        }
        vc.onOpenCastPerson = { [weak self] personId in
            self?.send(["event": "openCastPerson", "personId": personId])
        }
        // Spec §4: Down from the control row expands the detail panel; the
        // coordinator draws it over this screen and puts the status bar back
        // when it collapses.
        let coordinator = PlaybackInfoCoordinator(
            host: vc,
            progress: { [weak created] in
                PlaybackInfoPanelViewController.Progress(
                    positionSeconds: created?.currentTime ?? 0,
                    durationSeconds: created?.duration ?? 0,
                    rate: Double(created?.rate ?? 1))
            },
            togglePlayPause: { [weak created] in
                guard let created else { return }
                if created.state == .playing { created.pause() } else { created.resume() }
            },
            send: { [weak self] payload in self?.send(payload) })
        if let info = lastPlaybackInfo {
            coordinator.apply(info)
        }
        infoCoordinator = coordinator
        vc.onExpandInfo = { [weak coordinator] in coordinator?.expand(cause: "down") }
        if let meta = lastMetadata {
            vc.applyUiMetadata(meta)
        }
        if let style = lastSubtitleStyle {
            applySubtitleStyle(style, on: created, vc: vc)
        }
        if let theme = lastThemeConfig {
            vc.applyThemeConfig(theme)
        }
        if let strings = lastPromptStrings {
            vc.applyPromptStrings(strings)
        }
        playerVC = vc
        rootViewController?.present(vc, animated: false) { [weak self] in
            Task { @MainActor in
                self?.startStateTimer()
                self?.send(["event": "presented"])
            }
        }
    }

    private func dismiss() {
        #if MOONTV_DIAG_GRID
            MoonTvMemTrace.shared.mark("player dismiss begins", seconds: 8)
            defer { MoonTvMemTrace.shared.mark("player dismiss done") }
        #endif
        stopStateTimer()
        // Surface mode ends here; the platform view detaches itself on dispose.
        endSurfaceMode()
        infoCoordinator?.tearDown()
        infoCoordinator = nil
        // Before the shutdown, so a window still up is closed and the engine
        // is told while the session it describes still exists.
        pip.unbind()
        player?.shutdown()
        let vc = playerVC
        playerVC = nil
        player = nil
        lastTextTrackCount = -1
        lastClosedCaptionCount = -1
        didComplete = false
        if let vc {
            // Set before the dismissal, because `viewDidDisappear` (and so
            // `onExit`) runs inside it, ahead of this completion handler.
            isDismissingProgrammatically = true
            // Dismiss from the presenting side. Called on the player screen
            // itself, UIKit dismisses only whatever that screen is presenting
            // (a track sheet, a panel) and leaves the player screen up,
            // orphaned over Flutter (audit SW-1).
            (vc.presentingViewController ?? vc).dismiss(animated: false) { [weak self] in
                Task { @MainActor in
                    guard let self else { return }
                    self.isDismissingProgrammatically = false
                    self.send(["event": "dismissed"])
                }
            }
        } else {
            send(["event": "dismissed"])
        }
    }

    // MARK: - Live surface helpers

    /// The wrapper a `moonfin/aether_video` platform view should host. Normally
    /// the one `present(surface: true)` created a moment earlier; if Flutter
    /// builds the view first, create it here so the later `present` finds it.
    func wrapperForPlatformView() -> AetherPlayerWrapper {
        if let existing = player { return existing }
        let created = AetherPlayerWrapper()
        player = created
        created.setUserVolume(requestedVolume)
        pip.bind(wrapper: created)
        created.onNowPlayingCommand = { [weak self] payload in self?.send(payload) }
        created.onPlayerError = { [weak self] payload in self?.send(payload) }
        created.onSharperPicture = { [weak self] payload in self?.send(payload) }
        created.onPlayingFormat = { [weak self] payload in self?.send(payload) }
        isSurfaceMode = true
        startSurfaceProbes()
        MoonTvLog.probe("MTV-SURF wrapper created by platform view ahead of present")
        return created
    }

    func noteSurfacePlatformView(_ view: AppleTvAetherVideoPlatformView?) {
        surfacePlatformView = view
    }

    /// The wrapper playing now, for the still-frame channel to read the
    /// render view and the position from. Nil between presentations.
    func currentWrapper() -> AetherPlayerWrapper? { player }

    /// Called from setSource so the first-frame probe measures this load.
    private func markSurfaceLoadStart() {
        guard isSurfaceMode else { return }
        surfaceLoadStartedAt = CACurrentMediaTime()
        surfaceLastFramesEnqueued = AetherPlayerWrapper.sharedEngine()?.softwareHostFramesEnqueued ?? 0
    }

    // TEMPORARY PROBES: first frame per load and a slow heartbeat, so success
    // is a number in the log rather than an eyeball. `frameAhead` is not used:
    // the engine documents it as a native-producer diagnostic that is 0 on the
    // software route. `softwareHostFramesEnqueued` is the frame counter.
    private func startSurfaceProbes() {
        surfaceLoadStartedAt = CACurrentMediaTime()
        if let engine = AetherPlayerWrapper.sharedEngine() {
            bindSurfaceFirstFrame(to: engine, skipCurrent: false)
        }
        surfaceHeartbeat?.invalidate()
        // Debug builds only. This fired every 2 seconds for the whole time the
        // player was open, in release: roughly 1,800 NSLog lines per hour of
        // television, per household, unconditionally. Not scheduling the timer
        // at all is better than scheduling it and dropping the write, because
        // the body reads the engine and walks the layer tree on every tick.
        guard MoonTvLog.probesEnabled else { return }
        surfaceHeartbeat = Timer.scheduledTimer(withTimeInterval: 2.0, repeats: true) {
            [weak self] _ in
            Task { @MainActor in
                guard let self, self.isSurfaceMode else { return }
                let engine = AetherPlayerWrapper.sharedEngine()
                let enqueued = engine?.softwareHostFramesEnqueued ?? 0
                let delta = enqueued - self.surfaceLastFramesEnqueued
                self.surfaceLastFramesEnqueued = enqueued
                let pv = self.surfacePlatformView
                // `swRouteFrames` counts the SOFTWARE host only. On the
                // AVPlayer routes (.remoteBypass, .loopback) it is 0 while
                // the picture is perfectly healthy, and a reader who takes 0
                // for a failure chases a defect that is not there (measured
                // 2026-09-13). So the heartbeat also says whether the render
                // view is hosting a layer and what the engine's rate is,
                // which are the answers that mean the same thing on every
                // route.
                let renderView = self.player?.renderView
                let hosted = renderView?.layer.sublayers?.count ?? 0
                MoonTvLog.probe(
                    String(
                    format: "MTV-SURF heartbeat t+%.0fs state=%@ route=%@ firstFrame=%d swRouteFrames=%d (+%d/2s, counted on route=software only) rate=%.2f hostedLayers=%d renderView=%@ platformView=%@ inWindow=%d pic=big",
                    CACurrentMediaTime() - self.surfaceLoadStartedAt,
                    self.player.map { "\($0.state)" } ?? "nil",
                    engine?.videoRoute.rawValue ?? "-",
                    (engine?.hasFirstFrameReadyForDisplay ?? false) ? 1 : 0,
                    enqueued, delta,
                    Double(self.player?.rate ?? 0),
                    hosted,
                    renderView.map { NSCoder.string(for: $0.frame) } ?? "none",
                    pv.map { NSCoder.string(for: $0.view().frame) } ?? "none",
                    (pv?.view().window == nil) ? 0 : 1))
            }
        }
    }

    /// The first drawn frame of each load on [engine], sent to Dart as
    /// `firstFrame`: CALM!'s proof of life (2026-11-23), where a clip counts
    /// as playing only once a frame is on the surface, never on positions
    /// alone (the A19 beside a small picture: minutes of positions, no
    /// picture).
    ///
    /// BOUND TO THE ENGINE THE BIG PICTURE PLAYS ON, AND BOUND AGAIN WHEN
    /// THAT ENGINE CHANGES (2026-11-26, the A12: after a picture was adopted
    /// as the big one, `adoptPicture`, this still listened to the engine that
    /// had been handed away, so no `firstFrame` came again in that process;
    /// every CALM! clip drew within a second yet failed its 6 s proof, and
    /// the programme came back into the commercials). [skipCurrent]: an
    /// adopted engine is already drawing, so its present value is not this
    /// load's first frame; the next load's rise is.
    private func bindSurfaceFirstFrame(to engine: AetherEngine, skipCurrent: Bool) {
        let published = engine.$hasFirstFrameReadyForDisplay
        let values = skipCurrent
            ? published.dropFirst().eraseToAnyPublisher()
            : published.eraseToAnyPublisher()
        surfaceFirstFrame = values
            .removeDuplicates()
            .receive(on: DispatchQueue.main)
            .sink { [weak self, weak engine] ready in
                guard let self, ready else { return }
                MoonTvLog.probe(
                    String(
                        format: "MTV-SURF first frame ready for display t+%.2fs route=%@ pic=big",
                        CACurrentMediaTime() - self.surfaceLoadStartedAt,
                        engine?.videoRoute.rawValue ?? "-"))
                self.send(["event": "firstFrame"])
            }
    }

    private func endSurfaceMode() {
        guard isSurfaceMode else { return }
        surfaceHeartbeat?.invalidate()
        surfaceHeartbeat = nil
        surfaceFirstFrame = nil
        isSurfaceMode = false
        MoonTvLog.probe("MTV-SURF surface mode ended")
    }

    /// Engine lines otherwise only reach the device console, which a remote
    /// user can't capture, so a report says nothing about what the reader and
    /// demuxer saw before the failure.
    private func setEngineLogForwarding(_ enabled: Bool) {
        guard enabled else {
            EngineLog.handler = nil
            return
        }
        let limiter = FFmpegLineLimiter()
        EngineLog.handler = { [weak self] line in
            let lines = limiter.admit(line)
            guard !lines.isEmpty else { return }
            DispatchQueue.main.async {
                for forwarded in lines {
                    self?.send(["event": "engineLog", "line": forwarded])
                }
            }
        }
    }

    /// Rides the same event the engine lines use, so a report carries the open
    /// in order rather than as two separate streams.
    private func hostLog(_ line: String) {
        send(["event": "engineLog", "line": "[AppleTvVideoChannel] \(line)"])
    }

    /// The `preferredAudioLanguage` of a setSource payload as the engine's
    /// preference list: one ISO 639 code, or nothing for empty, "auto" and
    /// "none" (the Dart side's spellings of "no preference").
    static func preferredAudioLanguages(from raw: String?) -> [String] {
        let language = (raw ?? "").trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        if language.isEmpty || language == "auto" || language == "none" { return [] }
        return [language]
    }

    private func setSource(_ args: [String: Any]) {
        markSurfaceLoadStart()
        guard let player = player, let url = args["url"] as? String else { return }
        configureSource(args, on: player)
        let startMs = (args["startPositionMs"] as? NSNumber)?.doubleValue ?? 0
        let audioOnly = (args["mediaType"] as? String) == "audio"

        Task {
            let started = Date()
            await player.play(
                streamUrl: url, startPosition: startMs / 1000.0, audioOnly: audioOnly)
            let elapsed = Int(Date().timeIntervalSince(started) * 1000)
            hostLog(
                "play returned after \(elapsed)ms state=\(player.state) "
                    + "duration=\(Int(player.duration))s audioTracks=\(player.audioTracks.count) "
                    + "subtitleTracks=\(player.subtitleTracks.count)")
            if let speed = (args["speed"] as? NSNumber)?.floatValue, speed != 1.0 {
                player.setRate(speed)
            }
            if let delayMs = (args["subtitleDelayMs"] as? NSNumber)?.doubleValue,
                delayMs != 0
            {
                player.setSubtitleDelay(delayMs / 1000.0)
            }
        }
    }

    /// The grid picture, small picture or guide preview running on its own engine becomes the big
    /// picture with nothing loaded ("stay connected", the owner 2026-11-14; the preview 2026-11-21; Dart's
    /// `AppleTvBackend.adoptRunning`). `args` are `setSource`'s, for the source the engine is
    /// playing, plus `picture` (`grid`, `small` or `preview`) and `slot`. The picture's channel gives its engine up running (`surrenderEngine`),
    /// the wrapper takes it (`AetherPlayerWrapper.adopt`), and the engine that was the big
    /// picture's is stopped. All in one turn of the main loop, so no frame shows neither. False, and nothing
    /// changed, when there is no player, no such picture, or it has not drawn.
    func adoptPicture(_ args: [String: Any]) -> [String: Any] {
        let refused: [String: Any] = ["adopted": false, "handedBack": false]
        guard let player = player, args["url"] is String else { return refused }
        let kind = (args["picture"] as? String) ?? ""
        let slot = (args["slot"] as? NSNumber)?.intValue ?? 0
        // Where the big picture's own engine goes on running (the two-pictures swap, the big
        // picture kept hidden in the grid for "Back"), when Dart asks; it is stopped otherwise.
        let handBackTo = args["handBackTo"] as? String
        let handBackSlot = (args["handBackSlot"] as? NSNumber)?.intValue ?? 0
        let engine: AetherEngine?
        switch kind {
        case "grid": engine = gridChannel?.surrenderEngine(slot: slot)
        case "small": engine = secondPicture?.surrenderEngine()
        case "preview": engine = livePreview?.surrenderEngine()
        default: engine = nil
        }
        guard let engine else {
            hostLog("adopt \(kind)\(slot) refused: no running picture")
            return refused
        }
        // The sound stays where it was heard: the picture taking the big picture's place keeps
        // whichever level was audible of the two (the big picture keeps the sound in a swap).
        let bigVolume = AetherPlayerWrapper.sharedEngine()?.volume ?? 0
        configureSource(args, on: player)
        let (adopted, previous) = player.adopt(engine: engine)
        if adopted, isSurfaceMode {
            // The proof of life follows the engine (see bindSurfaceFirstFrame).
            bindSurfaceFirstFrame(to: engine, skipCurrent: true)
            hostLog("adopt \(kind)\(slot): first-frame proof bound to the adopted engine")
        }
        if adopted {
            // And so does Apple's Picture in Picture window (AppleTvPiPController.engineChanged).
            pip.engineChanged()
        }
        guard adopted else {
            // Retired wrapper: the picture's engine has nowhere to go and is stopped.
            AetherPlayerWrapper.stopReplaced(engine)
            if kind == "preview" { livePreview?.handOverEnded(adopted: false) }
            hostLog("adopt \(kind)\(slot) refused by the wrapper")
            return refused
        }
        if kind == "preview" {
            // The preview was silent by construction; it is the programme now, at the viewer's
            // level (setSource's volume, held in `requestedVolume`). Its squares go transparent in
            // this same turn of the main loop, so the guide's grown picture shows the big
            // picture's surface under it, drawing this engine, and never a black square.
            player.setUserVolume(requestedVolume)
            livePreview?.handOverEnded(adopted: true)
        }
        // A live picture the box paused (the HDMI output going, `BoxPauseWatch`) becomes the big
        // picture playing, as Dart takes it to be. Left paused, the big picture saw it not playing
        // for 5 s and tuned the channel again (2026-11-20 A19, full screen and Remove: tunes=1).
        // A grid or small picture is never paused by the viewer, so a paused one is the box's.
        if engine.state == .paused, (args["isLive"] as? Bool) == true, (args["autoPlay"] as? Bool) ?? true {
            LivePictureRouteResume.play(engine)
            hostLog("adopt \(kind)\(slot): the picture was paused by the box, played again state=\(engine.state)")
        }
        var handedBack = false
        if let previous {
            if handBackTo == "small", previous.hasFirstFrameReadyForDisplay, let secondPicture {
                engine.volume = max(engine.volume, bigVolume)
                secondPicture.takeRunning(engine: previous)
                handedBack = true
            } else if handBackTo == "grid", (1...3).contains(handBackSlot),
                previous.hasFirstFrameReadyForDisplay, let gridChannel
            {
                gridChannel.takeRunning(engine: previous, slot: handBackSlot)
                handedBack = true
            } else {
                AetherPlayerWrapper.stopReplaced(previous)
            }
        }
        didComplete = false
        didReportTerminalError = false
        lastTextTrackCount = -1
        lastClosedCaptionCount = -1
        lastAudioSignature = ""
        hostLog(
            "adopt \(kind)\(slot) done state=\(player.state) "
                + "handedBack=\(handedBack ? "\(handBackTo ?? "-")\(handBackSlot)" : "-")")
        return ["adopted": true, "handedBack": handedBack]
    }

    /// The source `args` describe (`setSource`'s), given to `player` without loading it.
    private func configureSource(_ args: [String: Any], on player: AetherPlayerWrapper) {
        // The load carries the volume Dart holds (AppleTvBackend._volume), so
        // a stream opens at it from its first sample, on the AVPlayer route
        // and the software route alike (the engine hands its volume to each
        // new host: AetherEngine.applyDesiredVolume).
        if let volume = (args["volume"] as? NSNumber)?.floatValue {
            requestedVolume = min(max(volume / 100.0, 0), 1)
        }
        player.setUserVolume(requestedVolume)
        didComplete = false
        didReportTerminalError = false
        lastTextTrackCount = -1
        lastClosedCaptionCount = -1
        lastAudioSignature = ""
        let autoPlay = (args["autoPlay"] as? Bool) ?? true

        var headers: [String: String] = [:]
        if let raw = args["headers"] as? [String: Any] {
            for (key, value) in raw { headers[key] = "\(value)" }
        }
        player.configureSource(
            AetherPlayerWrapper.SourceConfiguration(
                headers: headers,
                isLive: (args["isLive"] as? Bool) ?? false,
                autoPlay: autoPlay,
                audioStreamIndex: (args["audioStreamIndex"] as? NSNumber).flatMap {
                    $0.intValue >= 0 ? Int32($0.intValue) : nil
                },
                // One language today (the household's, or a channel's
                // remembered choice); the engine takes a list, best first.
                // Empty, "auto" and "none" mean no preference.
                preferredAudioLanguages: Self.preferredAudioLanguages(
                    from: args["preferredAudioLanguage"] as? String),
                liveStartupCushionSeconds:
                    (args["liveStartupCushionSeconds"] as? NSNumber)?.doubleValue,
                // An internet channel learned to deliver in bursts
                // (LiveDeliveryOffset, IPTV-LIVE-OFFSET-2026-09-27): its
                // delivery interval, sealed into the stream's target duration.
                liveTargetDurationFloorSeconds:
                    (args["liveTargetDurationFloorSeconds"] as? NSNumber)?.doubleValue,
                // Away from home (round 12): hold this far behind live on the
                // native remote-HLS path (LoadOptions.remoteLiveOffsetSeconds).
                remoteLiveOffsetSeconds:
                    (args["remoteLiveOffsetSeconds"] as? NSNumber)?.doubleValue,
                remoteLiveBufferSeconds:
                    (args["remoteLiveBufferSeconds"] as? NSNumber)?.doubleValue,
                remoteLiveStallStepSeconds:
                    (args["remoteLiveStallStepSeconds"] as? NSNumber)?.doubleValue,
                remoteLiveMaxOffsetSeconds:
                    (args["remoteLiveMaxOffsetSeconds"] as? NSNumber)?.doubleValue,
                // Timeshift Design R: a recording still being written, played
                // as a live session over its own growing file. Only the Dart
                // LiveRecordingSource route sets these; every other payload
                // carries false and nils (AppleTvBackend.play).
                growingSource: (args["growingSource"] as? Bool) ?? false,
                recordingBookedSeconds:
                    (args["recordingBookedMs"] as? NSNumber).map { $0.doubleValue / 1000.0 },
                recordingByteBudget:
                    (args["recordingByteBudget"] as? NSNumber).map { $0.int64Value },
                recordingInitialByteOffset:
                    (args["recordingInitialByteOffset"] as? NSNumber).map { $0.int64Value },
                recordingReadAheadSeconds:
                    (args["recordingReadAheadMs"] as? NSNumber).map { $0.doubleValue / 1000.0 },
                // "Sharper picture" (tvOS 27 plan E2). Only an explicit "off"
                // turns it off; absent or anything else is Automatic, the
                // default the owner chose, so an older Dart payload still asks.
                sharperPicture: (args["sharperPicture"] as? String) == "off" ? .off : .automatic,
                // The Sound choice for this channel from the first frame;
                // absent (every non-live payload) is Standard.
                speakerGroupMode: SpeakerGroupMode(wire: args["speakerGroupMode"] as? String),
                // Night Mode (Settings > Audio); absent is off.
                nightMode: (args["nightMode"] as? Bool) ?? false))
        player.setForceSubtitlesDisabledOnStart(
            (args["forceSubtitlesDisabledOnStart"] as? Bool) ?? false)
        player.setReplayGainDb((args["normalizationGainDb"] as? NSNumber)?.doubleValue)
    }

    private func startStateTimer() {
        stateTimer?.invalidate()
        stateTimer = Timer.scheduledTimer(withTimeInterval: 0.25, repeats: true) {
            [weak self] _ in
            Task { @MainActor in self?.pushState() }
        }
    }

    private func stopStateTimer() {
        stateTimer?.invalidate()
        stateTimer = nil
    }

    /// Reports the seek immediately rather than waiting for the next timer
    /// tick. The engine has not moved its clock yet, so the position is still
    /// the old one; what matters is that it goes out flagged as buffering, so
    /// nothing downstream mistakes it for a settled measurement.
    private func markSeekInFlight() {
        guard let p = player else { return }
        send(statePayload(p, isPlaying: false, isBuffering: true))
    }

    private func statePayload(_ p: AetherPlayerWrapper, isPlaying: Bool, isBuffering: Bool) -> [String: Any] {
        let engine = AetherPlayerWrapper.sharedEngine()
        var payload: [String: Any] = [
            "event": "state",
            "positionMs": Int((p.currentTime * 1000).rounded()),
            "durationMs": Int((p.duration * 1000).rounded()),
            "bufferedMs": Int((p.duration * Double(p.bufferProgress) * 1000).rounded()),
            // Live window (session axis, 0 = first decoded frame of this tune).
            // The engine publishes these for any live session with a DVR ring,
            // whatever the item; nil range means live without rewind.
            "isLive": engine?.isLive ?? false,
            "liveEdgeMs": Int(((engine?.liveEdgeTime ?? 0) * 1000).rounded()),
            "atLiveEdge": engine?.isAtLiveEdge ?? true,
            "behindLiveMs": Int(((engine?.behindLiveSeconds ?? 0) * 1000).rounded()),
            "isPlaying": isPlaying,
            "isBuffering": isBuffering,
            // How much the engine holds demuxed ahead of the playhead, on the
            // same session axis as positionMs (`clock.bufferedPosition`, the
            // software route's newest demuxed PTS). `bufferedMs` above is
            // zero on every live session (duration is 0 there). The failure
            // controller's FROZEN rule logs it; what decides between the
            // notice and the card is the engine's own word below.
            "bufferedAheadMs": Int(
                (max(0, (engine?.bufferedPosition ?? 0) - p.currentTime) * 1000).rounded()),
            // The engine's clock wedge as a level (review 2026-11-07, E-6 as
            // verified): the software route's clock armed and told to run,
            // no hold, sound queued ahead of it, the renderer fine, and the
            // clock still for 3 s, which is the 2026-11-06 reading (rate 1,
            // aLead 4.00, nothing moving). Evidence for the FROZEN rule's
            // notice, never a failure: a system audio interruption reads the
            // same and the engine resumes from that itself.
            "clockWedgeSuspected": engine?.softwareClockWedgeSuspected ?? false,
            // Frames handed to the renderer this session (software route
            // only; 0 on Apple's player, back to 0 with a new session). The
            // failure controller's STOPPED rule reads a count that stops
            // growing while the engine says it plays as a stopped picture
            // (the owner 2026-11-14), once it has seen the count grow on a tune.
            "framesEnqueued": engine?.softwareHostFramesEnqueued ?? 0,
            // The rate the wrapper last applied; the Dart MTV-RATE probe pairs
            // it with the measured playhead speed.
            "rate": p.rate,
            // Can the engine serve cache-backed scrub stills right now? This
            // is capability only (a native session with a SegmentCache
            // exists), never per-position availability: a nil from
            // `scrubStill` for a stretch the cache has evicted or not yet
            // produced is normal, and the Flutter overlay shows the time
            // alone in that case rather than a placeholder frame.
            "supportsScrubStills": engine?.supportsCacheBackedStills ?? false,
        ]
        if let range = engine?.seekableLiveRange {
            payload["seekableStartMs"] = Int((range.lowerBound * 1000).rounded())
            payload["seekableEndMs"] = Int((range.upperBound * 1000).rounded())
        }
        return payload
    }

    private func pushState() {
        guard let p = player else { return }
        if p.state != lastLoggedState {
            lastLoggedState = p.state
            hostLog(
                "state \(p.state) at \(String(format: "%.2f", p.currentTime))s "
                    + "buffered=\(Int(p.bufferProgress * 100))%")
        }
        var isPlaying = false
        var isBuffering = false
        switch p.state {
        case .playing:
            isPlaying = true
        case .opening, .buffering:
            isBuffering = true
        default:
            break
        }

        send(statePayload(p, isPlaying: isPlaying, isBuffering: isBuffering))

        // Captions can turn up part way through a live stream, so a change in
        // any list re-emits tracksChanged. The audio list is the engine's own
        // probe of the stream (on live television the only true one; see
        // SourceConfiguration.preferredAudioLanguages), with the track playing
        // now, so the Dart side can offer an Audio list and mark the row on.
        let textCount = p.subtitleTracks.count
        let ccCount = p.closedCaptionTracks.count
        let audioTracks = p.audioTracksForWire()
        let sound = p.soundForWire()
        let audioSignature = "\(audioTracks.count):\(p.currentAudioTrackIndex):"
            + audioTracks.map { "\($0["language"] ?? "")/\($0["channels"] ?? 0)" }.joined(separator: ",")
            + ":\(sound.mode)/\(sound.routing)"
        if mediaIsOpen(p.state),
            textCount != lastTextTrackCount || ccCount != lastClosedCaptionCount
                || audioSignature != lastAudioSignature
        {
            lastTextTrackCount = textCount
            lastClosedCaptionCount = ccCount
            lastAudioSignature = audioSignature
            send([
                "event": "tracksChanged",
                "textTrackCount": textCount,
                "closedCaptionTracks": p.closedCaptionTracks.map { track in
                    [
                        "id": Int(track.id),
                        "label": track.name,
                        "language": track.language ?? "",
                    ]
                },
                "audioTracks": audioTracks,
                "audioTrack": Int(p.currentAudioTrackIndex),
                // The Sound choice in force and whether it is routing the
                // soundtrack playing (false on stereo, on the AVPlayer bypass).
                "sound": sound.mode,
                "soundRouting": sound.routing,
            ])
        }

        if p.state == .ended, !didComplete {
            didComplete = true
            send(["event": "completed", "completed": true])
        }

        if p.state == .error, !didReportTerminalError {
            didReportTerminalError = true
            send(["event": "error", "error": "Playback error"])
        }
    }
}

// MARK: - Platform view for the unified live TV overlay

/// UiKitView factory for `moonfin/aether_video` on Apple TV, the same view
/// type iOS and macOS use. The platform view is route-lifetime while the
/// wrapper is presentation-lifetime, so the view only hosts the wrapper's
/// render view and subtitle overlay while it exists.
@MainActor
final class AppleTvAetherVideoViewFactory: NSObject, FlutterPlatformViewFactory {
    static let viewType = "moonfin/aether_video"

    private let messenger: FlutterBinaryMessenger
    private let wrapperProvider: @MainActor () -> AetherPlayerWrapper?
    private let onCreated: @MainActor (AppleTvAetherVideoPlatformView?) -> Void

    init(
        messenger: FlutterBinaryMessenger,
        wrapperProvider: @escaping @MainActor () -> AetherPlayerWrapper?,
        onCreated: @escaping @MainActor (AppleTvAetherVideoPlatformView?) -> Void
    ) {
        self.messenger = messenger
        self.wrapperProvider = wrapperProvider
        self.onCreated = onCreated
        super.init()
    }

    nonisolated func createArgsCodec() -> (FlutterMessageCodec & NSObjectProtocol) {
        FlutterStandardMessageCodec.sharedInstance()
    }

    func create(
        withFrame frame: CGRect, viewIdentifier viewId: Int64, arguments args: Any?
    ) -> FlutterPlatformView {
        let view = AppleTvAetherVideoPlatformView(
            frame: frame,
            viewId: viewId,
            arguments: args as? [String: Any] ?? [:],
            messenger: messenger,
            wrapper: wrapperProvider(),
            onGone: { [onCreated] in onCreated(nil) })
        onCreated(view)
        return view
    }
}

@MainActor
final class AppleTvAetherVideoPlatformView: NSObject, FlutterPlatformView {
    private let container: UIView
    private let channel: FlutterMethodChannel
    private weak var wrapper: AetherPlayerWrapper?
    private let viewId: Int64
    private let onGone: @MainActor () -> Void

    init(
        frame: CGRect, viewId: Int64, arguments: [String: Any],
        messenger: FlutterBinaryMessenger, wrapper: AetherPlayerWrapper?,
        onGone: @escaping @MainActor () -> Void
    ) {
        container = UIView(frame: frame)
        container.backgroundColor = .black
        // Gestures and focus belong to the Flutter overlay stacked above.
        container.isUserInteractionEnabled = false
        // Smart Invert leaves the picture and its subtitles in real colours.
        container.accessibilityIgnoresInvertColors = true
        channel = FlutterMethodChannel(
            name: "moonfin/aether_video_\(viewId)", binaryMessenger: messenger)
        self.wrapper = wrapper
        self.viewId = viewId
        self.onGone = onGone
        super.init()

        if let wrapper {
            wrapper.attachVideoView(container)
            if let zoom = arguments["zoomMode"] as? String,
                let mode = Self.zoomMode(fromWire: zoom)
            {
                wrapper.setZoomMode(mode)
            }
            wrapper.notifySurfaceReady()
        }
        MoonTvLog.probe(
            "MTV-SURF platform view created id=\(viewId) "
                + "frame=\(NSCoder.string(for: frame)) "
                + "wrapper=\(wrapper == nil ? 0 : 1)")

        channel.setMethodCallHandler { [weak self] call, result in
            Task { @MainActor in
                self?.handle(call)
                result(nil)
            }
        }
        channel.invokeMethod("onSurfaceReady", arguments: nil)
    }

    private func handle(_ call: FlutterMethodCall) {
        let args = call.arguments as? [String: Any] ?? [:]
        switch call.method {
        case "setZoomMode":
            if let zoom = args["mode"] as? String,
                let mode = Self.zoomMode(fromWire: zoom)
            {
                wrapper?.setZoomMode(mode)
            }
        default:
            break
        }
    }

    private static func zoomMode(fromWire value: String) -> ZoomMode? {
        switch value {
        case "fit", "Fit": return .fit
        case "autoCrop", "Auto Crop": return .autoCrop
        case "stretch", "Stretch": return .stretch
        default: return nil
        }
    }

    nonisolated func view() -> UIView {
        MainActor.assumeIsolated { container }
    }

    deinit {
        MainActor.assumeIsolated {
            MoonTvLog.probe("MTV-SURF platform view disposed id=\(viewId)")
            #if MOONTV_DIAG_GRID
                MoonTvMemTrace.shared.mark("platform view disposed")
            #endif
            channel.setMethodCallHandler(nil)
            wrapper?.detachVideoView(from: container)
            onGone()
        }
    }
}

#if os(tvOS)
extension EngineTLS {
    /// The app's "Allow self-signed certificates" for the engine (security
    /// review 2026-11-17, M2): the switch plus the saved servers' pinned
    /// certificates, `{"enabled": Bool, "pins": [{"host", "port", "sha256"}]}`
    /// from lib/util/server_certificate_trust.dart. With the switch on the
    /// engine accepts an untrusted certificate only for a pinned host and port
    /// with the same SHA-256; every other host keeps system trust. Shared by
    /// the iOS and tvOS channels (this copy is tvOS's: AetherVideoChannel.swift,
    /// which holds the iOS one, compiles only for iOS and macOS).
    static func applyHostTrust(_ args: [String: Any]) {
        let enabled = (args["enabled"] as? Bool) == true
        var pins: [EngineTLSPin] = []
        if enabled, let raw = args["pins"] as? [[String: Any]] {
            for p in raw {
                guard let host = p["host"] as? String, !host.isEmpty,
                      let sha = p["sha256"] as? String, sha.count == 64 else { continue }
                pins.append(EngineTLSPin(host: host, port: (p["port"] as? NSNumber)?.intValue,
                                         sha256: sha.lowercased()))
            }
        }
        // Pins first, so the switch never opens onto an empty or stale list.
        EngineTLS.pinnedCertificates = pins
        EngineTLS.allowUntrustedCertificates = enabled
    }
}
#endif
