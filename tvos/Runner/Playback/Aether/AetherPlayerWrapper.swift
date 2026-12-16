import AVFoundation
import AetherEngine
import Combine
import Foundation
import MediaPlayer
import QuartzCore
#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif

/// Playback wrapper backed by AetherEngine. Reproduces the polled member
/// surface the previous mpv wrapper exposed, so `AppleTvVideoChannel`
/// (0.25 s state timer) and `AppleTvPlayerViewController` (OSD timer) keep
/// reading the same `@Published` properties.
///
/// Lifecycle: the wrapper is per-presentation (the channel drops it on
/// dismiss). The engine is app-lifetime. `shutdown()` is the only place the
/// display criteria are reset. Plain `stop()` keeps the panel mode so
/// episode to episode playback doesn't bounce through SDR.
@MainActor
final class AetherPlayerWrapper: NSObject, ObservableObject {

    // MARK: - Polled contract (names match the previous wrapper)

    @Published var state: PlayerState = .idle
    @Published var position: Float = 0
    @Published var currentTime: TimeInterval = 0
    @Published var duration: TimeInterval = 0
    @Published var bufferProgress: Float = 0
    @Published var audioTracks: [PlayerTrack] = []
    @Published var subtitleTracks: [PlayerTrack] = []
    /// Broadcast captions the engine found inside the video, offered
    /// separately from the server-declared subtitle streams. A PlayerTrack id
    /// here is a 1-based position in this list, not a subtitle ordinal.
    @Published var closedCaptionTracks: [PlayerTrack] = []
    @Published var currentAudioTrackIndex: Int32 = -1
    @Published var currentSubtitleTrackIndex: Int32 = -1
    @Published var rate: Float = 1.0
    @Published internal(set) var zoomMode: ZoomMode = .fit

    private(set) var videoView: PlatformView?

    var isPlaying: Bool { state == .playing }

    let nowPlaying = NowPlayingController()

    /// The picture address the audio card was last given, so a picture that
    /// arrives after the track changed is dropped rather than put on the
    /// next track's card.
    private var audioArtworkURL: String?

    /// Remote transport commands (Siri Remote, Control Center, AirPods stem)
    /// forwarded to Flutter so PlaybackManager stays the transport authority.
    var onNowPlayingCommand: (([String: Any]) -> Void)?

    /// Structured playback errors for the Dart transcode-fallback machinery.
    /// Payloads: `{"event": "playerError", "kind": ..., "recoverable": ...,
    /// "message": ...}`.
    var onPlayerError: (([String: Any]) -> Void)?

    /// "Sharper picture" (tvOS 27 plan E2): every change of the engine's
    /// `$superResolutionStatus`, for the plain-words line in the live TV
    /// detail (the owner, 2026-09-25: "How will we know it's working?"). Payload:
    /// `{"event": "sharperPicture", "state": "on" | "off" | "none",
    /// "reason": <engine token>, "factor": Float, "sourceWidth": Int,
    /// "sourceHeight": Int}`; `none` is teardown (nothing loaded).
    var onSharperPicture: (([String: Any]) -> Void)?

    /// What the engine has open, for the library players' quality line
    /// (the owner, 2026-10-17: films and episodes should show their picture and
    /// sound the way live TV does). Payload: `{"event": "playingFormat",
    /// "state": "playing" | "none", "width": Int, "height": Int,
    /// "dynamicRange": "sdr" | "hdr10" | "hdr10Plus" | "dolbyVision" |
    /// "hlg", "videoCodec": String, "audioChannels": Int, "audioAtmos": Bool,
    /// "audioCodec": String, "audioLanguage": String}`. The size is the
    /// picture that ARRIVED (0 when the engine measured none), the range is
    /// what the SCREEN shows (`videoFormat`, SDR on a television not in an
    /// HDR mode), the audio is the opened track. `none` while loading, idle,
    /// audio only or torn down: the engine resets every one of these at a
    /// stop, so a value read then would describe nothing.
    var onPlayingFormat: (([String: Any]) -> Void)?
    private var lastPlayingFormat: NSDictionary?

    // MARK: - Engine

    /// One engine for the app's lifetime. It owns the audio-session
    /// declaration, the loopback server, and the display-criteria controller,
    /// so re-creating it per playback would re-handshake all three.
    private static var _sharedEngine: AetherEngine?
    static func sharedEngine() -> AetherEngine? {
        if let engine = _sharedEngine { return engine }
        _sharedEngine = try? AetherEngine()
        #if os(tvOS)
            // The Apple TV app owns the audio session (MoonTvAudioSession,
            // audit B-1), so the engine releases it on a genuine final
            // teardown, off main and once every render path has quiesced (its
            // #215 path). The wrapper used to deactivate inline on the main
            // actor as well: half a second on an Atmos route and two
            // deactivations per dismiss (B-5). The iPhone Runner compiles this
            // file too and has no such owner yet; it keeps its own activation
            // and release below, unchanged.
            _sharedEngine?.deactivatesAudioSessionOnStop = true
        #endif
        // The main picture's engine lines end in ` pic=big`, so a report from
        // a process that also runs the small picture of "Two pictures"
        // (` pic=small`) or the guide's corner preview (` pic=preview`) says
        // which engine each line is about (AetherEngine.diagnosticsTag).
        _sharedEngine?.diagnosticsTag = "big"
        return _sharedEngine
    }

    private let playerView = AetherPlayerView()
    let subtitleOverlay = SubtitleOverlay()
    private var cancellables = Set<AnyCancellable>()
    private var surfaceAttachedContinuations: [CheckedContinuation<Void, Never>] = []
    private var audioSessionActive = false
    private var isAudioOnlySession = false
    private var isLiveSession = false

    private var forceSubtitlesDisabledOnStart = false
    private var didEmitLoadError = false
    private var lastErrorMessage: String?

    /// Ties the load watchdog and the load's own continuation to the load
    /// that started them, so neither acts after a newer load has taken over.
    private var loadGeneration: UInt64 = 0
    private static let loadWatchdogNanoseconds: UInt64 = 30_000_000_000
    private var baseSubtitlePosition: Int = 100

    // Track mapping: Dart speaks 1-based per-type ordinals while the engine
    // speaks TrackInfo.id, the FFmpeg stream index (synthetic 100000+ for
    // externals).
    private var audioTable: [TrackInfo] = []
    private var subtitleTable: [TrackInfo] = []
    private var closedCaptionTable: [TrackInfo] = []
    private var externalSubIDsByURL: [String: Int] = [:]

    // ASS rendering (only active when a libass build is linked).
    private let assRenderer = AssRenderer()
    private var assConfiguredForTrackID: Int?
    private var assSeenCueIDs = Set<Int>()

    // ASS render cadence: engine.clock.$sourceTime arrives on the engine's
    // 100 ms AVPlayer time observer, which drives a scrub bar, so rendering on
    // that tick alone leaves animated ASS (\move, \fad, \k) stepping. A
    // display-rate ticker renders and the engine tick only re-anchors it.
    #if canImport(UIKit)
        private var assDisplayLink: CADisplayLink?
    #elseif canImport(AppKit)
        private var assDisplayLink: Timer?
    #endif
    private var lastKnownSourceTime: Double = 0
    private var lastKnownSourceTimeHostTime: CFTimeInterval = 0

    /// On iOS, `audio_service` (Flutter) owns MPRemoteCommandCenter and the
    /// Now Playing card, and the wrapper driving them too would
    /// double-register handlers. Only tvOS drives Now Playing natively.
    private static var drivesNowPlaying: Bool {
        #if os(tvOS)
            return true
        #else
            return false
        #endif
    }

    override init() {
        super.init()
        if Self.drivesNowPlaying {
            wireNowPlaying()
        }
        subscribeToEngine()
        observeForegroundReturn()
    }

    /// Every drop today goes through `shutdown()`, which removes the
    /// foreground observer and the Now Playing command targets. A wrapper
    /// released without it would leave both registered, so the release does
    /// the same removal (audit SW-4). Isolated, because both are main-actor
    /// state.
    isolated deinit {
        guard !isRetired else { return }
        stopObservingForegroundReturn()
        nowPlaying.teardown()
        // A wrapper dropped without `shutdown()` otherwise leaves a 60 Hz
        // no-op tick behind (audit 2026-10-11 B-11).
        #if canImport(Libass)
            stopAssDisplayLink()
        #endif
    }

    // MARK: - Background teardown recovery

    private var foregroundObserver: NSObjectProtocol?

    /// The engine tears the video pipeline down when the app is suspended
    /// without PiP or background playback keeping it alive, and by its own
    /// contract the host reloads and repauses on foreground return. Without
    /// this the picture comes back black and play does nothing until the
    /// player is reopened. macOS never suspends the app this way, so there is
    /// nothing to observe there.
    private func observeForegroundReturn() {
        #if canImport(UIKit)
            foregroundObserver = NotificationCenter.default.addObserver(
                forName: UIApplication.didBecomeActiveNotification,
                object: nil, queue: .main
            ) { [weak self] _ in
                // Queued as a task so the engine's own activation handler,
                // which registered first, has already run by the time this
                // executes.
                Task { @MainActor in
                    await self?.reloadAfterBackgroundTeardownIfNeeded()
                }
            }
        #endif
    }

    private func stopObservingForegroundReturn() {
        if let observer = foregroundObserver {
            NotificationCenter.default.removeObserver(observer)
            foregroundObserver = nil
        }
    }

    private func reloadAfterBackgroundTeardownIfNeeded() async {
        guard !isAudioOnlySession else { return }
        // The teardown leaves the session paused with no backend, which is
        // the one state an ordinary pause never produces.
        guard state == .paused else { return }
        guard let engine = Self.sharedEngine(),
            engine.playbackBackend == .none
        else { return }
        do {
            try await engine.reloadAtCurrentPosition()
            engine.pause()
        } catch {
            // Every recovery downstream re-resolves against the server, which
            // the manager refuses for local media, so a recoverable failure
            // here is dropped and the player spins on.
            onPlayerError?([
                "event": "playerError",
                "kind": "backgroundReload",
                "recoverable": false,
                "message": "Reload after background return failed: \(error)",
            ])
        }
    }

    // MARK: - Engine subscriptions

    /// The `sharperPicture` event for one engine status; nil (nothing loaded,
    /// or torn down) is `state: none`, which clears the Dart side's line.
    static func sharperPicturePayload(_ status: SuperResolutionStatus?) -> [String: Any] {
        guard let status else { return ["event": "sharperPicture", "state": "none"] }
        return [
            "event": "sharperPicture",
            "state": status.state == .on ? "on" : "off",
            "reason": status.reason,
            "factor": status.scaleFactor,
            "sourceWidth": status.sourceWidth,
            "sourceHeight": status.sourceHeight,
        ]
    }

    /// The engine's range as the `playingFormat` event names it.
    static func dynamicRangeToken(_ format: VideoFormat) -> String {
        switch format {
        case .sdr: return "sdr"
        case .hdr10: return "hdr10"
        case .hdr10Plus: return "hdr10Plus"
        case .dolbyVision: return "dolbyVision"
        case .hlg: return "hlg"
        }
    }

    /// The `playingFormat` event for the engine's current state. Pure in its
    /// inputs, so it reads the same however many publishers fired.
    static func playingFormatPayload(
        loaded: Bool, onScreen: VideoFormat, width: Int32, height: Int32,
        videoCodec: String?, audio: TrackInfo?,
        route: String? = nil, source: VideoFormat? = nil,
        matchDynamicRange: Bool? = nil, panelHDR: Bool? = nil,
        displayHDR: Bool? = nil, displayDolbyVision: Bool? = nil
    ) -> [String: Any] {
        guard loaded else { return ["event": "playingFormat", "state": "none"] }
        var payload: [String: Any] = [
            "event": "playingFormat",
            "state": "playing",
            "width": Int(width),
            "height": Int(height),
            "dynamicRange": dynamicRangeToken(onScreen),
        ]
        // WHY the screen shows what it shows (the owner, 2026-10-29: "or the info
        // screen says exactly what plays and why"): the engine's route
        // (`software` decodes the soundtrack to PCM, so no Atmos), the range
        // the stream carries, and the Apple TV's own Match Dynamic Range
        // switch and whether the panel is in an HDR mode now.
        if let route { payload["route"] = route }
        if let source { payload["sourceRange"] = dynamicRangeToken(source) }
        if let matchDynamicRange { payload["matchDynamicRange"] = matchDynamicRange }
        if let panelHDR { payload["panelHDR"] = panelHDR }
        // What the television can show at all, so a Dolby Vision film shown
        // as HDR10, or HDR shown as SDR, can name the TV rather than a
        // setting when the TV is the reason.
        if let displayHDR { payload["displayHDR"] = displayHDR }
        if let displayDolbyVision { payload["displayDolbyVision"] = displayDolbyVision }
        if let videoCodec { payload["videoCodec"] = videoCodec }
        if let audio {
            payload["audioChannels"] = audio.channels
            payload["audioAtmos"] = audio.isAtmos
            payload["audioCodec"] = audio.codec
            if let language = audio.language { payload["audioLanguage"] = language }
        }
        return payload
    }

    /// Whether the screen can show Dolby Vision, for the info line. The
    /// engine reads the per-mode split on tvOS and iOS only; on macOS it
    /// reports false whatever the display is, so it is not said there.
    private static func displayDolbyVisionForInfoLine() -> Bool? {
        #if os(macOS)
            return nil
        #else
            return AetherEngine.displayCapabilities.supportsDolbyVision
        #endif
    }

    /// Sends `playingFormat` when what the engine has open changed. Nothing
    /// is remembered until someone listens, so the first listener gets the
    /// current state on the next change rather than never.
    private func publishPlayingFormat() {
        guard let send = onPlayingFormat, let engine = Self.sharedEngine() else { return }
        let loaded: Bool
        switch engine.playbackPhase {
        case .playing, .paused, .seeking, .rebuffering, .stalled:
            loaded = engine.playbackBackend == .native || engine.playbackBackend == .software
        default:
            loaded = false
        }
        let audio = engine.audioTracks.first { $0.id == engine.activeAudioTrackIndex }
        let payload = Self.playingFormatPayload(
            loaded: loaded, onScreen: engine.videoFormat,
            width: engine.sourceVideoWidth, height: engine.sourceVideoHeight,
            videoCodec: engine.sourceVideoCodecName, audio: audio,
            route: engine.videoRoute.rawValue, source: engine.sourceVideoFormat,
            matchDynamicRange: displayCriteriaMatchingEnabled(),
            // The engine's own verdict, the one that chose the playlist and
            // the range above. The screen's headroom is not it: on tvOS the
            // potential headroom reads 1.00 in every mode, and the current
            // one is 1.00 on an HDR or Dolby Vision output until HDR has
            // been on screen (new Apple TV 2026-11-13: the info line blamed
            // Match Content on a box set to 4K Dolby Vision).
            panelHDR: engine.panelPresentsHDR ?? panelIsInHDRMode(),
            displayHDR: AetherEngine.displayCapabilities.supportsHDR,
            displayDolbyVision: Self.displayDolbyVisionForInfoLine())
        let boxed = payload as NSDictionary
        if let last = lastPlayingFormat, last.isEqual(boxed) { return }
        lastPlayingFormat = boxed
        send(payload)
    }

    private func subscribeToEngine() {
        guard let engine = Self.sharedEngine() else { return }

        // No sound behind the Home Screen or a sleeping Apple TV unless this
        // is music or an audiobook (Dart's `mediaType: audio`), and nothing
        // back by itself after an interruption the app was away for
        // (BackgroundSoundGuard, the A12's weather radio 2026-12-01). Again on every adopt, so
        // the engine that is the big picture now is the one watched.
        #if os(tvOS)
            BackgroundSoundGuard.shared.watch(engine, tag: "big") { [weak self] in
                self?.isAudioOnlySession == true
            }
        #endif

        // `playingFormat`: any of these moving can change what the line
        // says. @Published fires before the property is written, so the read
        // happens after the hop to the main queue, when every value is in.
        let formatTriggers: [AnyPublisher<Void, Never>] = [
            engine.$playbackPhase.map { _ in () }.eraseToAnyPublisher(),
            engine.$playbackBackend.map { _ in () }.eraseToAnyPublisher(),
            engine.$videoFormat.map { _ in () }.eraseToAnyPublisher(),
            engine.$sourceVideoWidth.map { _ in () }.eraseToAnyPublisher(),
            engine.$sourceVideoHeight.map { _ in () }.eraseToAnyPublisher(),
            engine.$sourceVideoCodecName.map { _ in () }.eraseToAnyPublisher(),
            engine.$audioTracks.map { _ in () }.eraseToAnyPublisher(),
            engine.$activeAudioTrackIndex.map { _ in () }.eraseToAnyPublisher(),
        ]
        Publishers.MergeMany(formatTriggers)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in self?.publishPlayingFormat() }
            .store(in: &cancellables)

        engine.$playbackPhase
            .receive(on: DispatchQueue.main)
            .sink { [weak self] phase in self?.applyPhase(phase) }
            .store(in: &cancellables)

        // "Sharper picture" (tvOS 27 plan E2): one `MTV-SR` probe line per
        // decision, so a report from the television says which sources were
        // sharpened and why the others were not. `on` carries the source size
        // and factor; `off` carries the engine's reason token (setting,
        // native-route, no-factor, fits-display, pixfmt, unavailable, or a
        // self-disable: slow, stall, display-drops, timeout, error, thermal,
        // memory). nil is teardown and is not a line. Probe-gated:
        // MoonTvLog.probe prints nothing in a release build.
        engine.$superResolutionStatus
            .receive(on: DispatchQueue.main)
            .removeDuplicates()
            .sink { [weak self] status in
                // Every value, nil included, goes up to Dart as the
                // `sharperPicture` event: the detail line reads it live rather
                // than guessing from the setting, and nil clears it.
                self?.onSharperPicture?(Self.sharperPicturePayload(status))
                guard let status else { return }
                #if os(tvOS)
                    switch status.state {
                    case .on:
                        MoonTvLog.probe(
                            "MTV-SR on src=\(status.sourceWidth)x\(status.sourceHeight) "
                                + "factor=\(String(format: "%g", Double(status.scaleFactor))) "
                                + "path=\(status.path)"
                                + (status.backend.isEmpty ? "" : " backend=\(status.backend)"))
                    case .off:
                        let size = status.sourceWidth > 0
                            ? " src=\(status.sourceWidth)x\(status.sourceHeight)" : ""
                        // `detail` is empty except for `error`, `start-failed`
                        // and `no-iosurface`, where it names the error domain
                        // and code, the frame as offered (pixel format, size,
                        // IOSurface, planes, padding, attachments) and the
                        // formats the configuration accepts.
                        let detail = status.detail.isEmpty ? "" : " \(status.detail)"
                        MoonTvLog.probe(
                            "MTV-SR off reason=\(status.reason)\(size) path=\(status.path)"
                                + (status.backend.isEmpty ? "" : " backend=\(status.backend)")
                                + detail)
                    }
                #endif
            }
            .store(in: &cancellables)

        engine.$duration
            .receive(on: DispatchQueue.main)
            .sink { [weak self] value in
                guard let self else { return }
                self.duration = self.isLiveSession ? 0 : value
            }
            .store(in: &cancellables)

        engine.clock.$currentTime
            .receive(on: DispatchQueue.main)
            .sink { [weak self] value in
                guard let self else { return }
                self.currentTime = value
                self.position =
                    self.duration > 0 ? Float(value / self.duration) : 0
                // A seek that landed, a stepped scan or a rate change
                // between phase changes: the card's position and rate are
                // written again only when they have left the line the
                // system extrapolates along (NowPlayingController).
                if Self.drivesNowPlaying, !self.isAudioOnlySession,
                    self.isPlaying || self.state == .paused
                {
                    self.nowPlaying.noteProgress(
                        isPlaying: self.isPlaying, elapsed: value, duration: self.duration,
                        rate: self.rate)
                }
            }
            .store(in: &cancellables)

        engine.clock.$bufferedPosition
            .receive(on: DispatchQueue.main)
            .sink { [weak self] value in
                guard let self else { return }
                self.bufferProgress =
                    self.duration > 0
                    ? Float(min(max(value / self.duration, 0), 1)) : 0
            }
            .store(in: &cancellables)

        // Subtitle cues are rendered against the source clock: cue PTS are
        // raw source timestamps, and `currentTime` holds the seek target
        // while `sourceTime` tracks the rendered frame.
        engine.clock.$sourceTime
            .receive(on: DispatchQueue.main)
            .sink { [weak self] value in
                guard let self else { return }
                self.tickSubtitles(at: value)
            }
            .store(in: &cancellables)

        engine.$audioTracks
            .receive(on: DispatchQueue.main)
            .sink { [weak self] tracks in self?.rebuildAudioTable(tracks) }
            .store(in: &cancellables)

        engine.$subtitleTracks
            .receive(on: DispatchQueue.main)
            .sink { [weak self] tracks in self?.rebuildSubtitleTable(tracks) }
            .store(in: &cancellables)

        engine.$activeAudioTrackIndex
            .receive(on: DispatchQueue.main)
            .sink { [weak self] id in
                guard let self else { return }
                self.currentAudioTrackIndex = self.ordinal(for: id, in: self.audioTable)
            }
            .store(in: &cancellables)

        engine.$activeSubtitleTrackIndex
            .receive(on: DispatchQueue.main)
            .sink { [weak self] id in
                guard let self else { return }
                self.currentSubtitleTrackIndex = self.ordinal(for: id, in: self.subtitleTable)
                if id == nil { self.resetAssState() }
            }
            .store(in: &cancellables)

        engine.$subtitleCues
            .receive(on: DispatchQueue.main)
            .sink { [weak self] cues in self?.applySubtitleCues(cues) }
            .store(in: &cancellables)

        // Rebind Now Playing on EVERY player republish: the engine swaps
        // AVPlayer instances on internal reloads (audio switch, AirPlay,
        // recovery) and a stale MPNowPlayingSession binding reintroduces the
        // tvOS 26 info-center race.
        engine.$currentAVPlayer
            .receive(on: DispatchQueue.main)
            .sink { [weak self] player in
                guard let self, Self.drivesNowPlaying, !self.isAudioOnlySession else {
                    return
                }
                self.nowPlaying.attach(player: player)
            }
            .store(in: &cancellables)

        engine.liveSourceReset
            .receive(on: DispatchQueue.main)
            .sink { [weak self] in
                self?.emitError(kind: "live_source_reset", recoverable: true, message: "Live source reset")
            }
            .store(in: &cancellables)
    }

    private func applyPhase(_ phase: PlaybackPhase) {
        switch phase {
        case .idle: state = .idle
        case .loading: state = .opening
        case .playing: state = .playing
        case .paused: state = .paused
        case .seeking, .rebuffering: state = .buffering(bufferProgress)
        case .stalled: state = .buffering(bufferProgress)
        case .ended: state = .ended
        case .error(let message):
            state = .error
            lastErrorMessage = message
            if !didEmitLoadError {
                // Mid-play failures rarely name a codec, so classify at the
                // container level and let the Dart side retry via server transcode.
                emitError(kind: "unsupported_container", recoverable: true, message: message)
            }
        }
        if Self.drivesNowPlaying, isPlaying || state == .paused {
            nowPlaying.updatePlaybackState(
                isPlaying: isPlaying, elapsed: currentTime, duration: duration, rate: rate)
        }
    }

    // MARK: - Now Playing

    #if os(tvOS)
        /// A Play from the remote (the Siri Remote's button on the Home
        /// Screen, a television's CEC remote, Control Center) is routed by tvOS
        /// to the app that last held Now Playing. Behind the Home Screen only
        /// music and audiobooks may start from it; a channel the viewer left
        /// (the weather radio, 2026-12-01) stays paused until they come back.
        private func mayPlayFromRemote() -> Bool {
            let pip = Self.sharedEngine()?.pictureInPictureActive ?? false
            if BackgroundSoundGuard.shared.mayPlay(
                keepsPlayingInBackground: isAudioOnlySession, pictureInPicture: pip)
            {
                // The viewer's own Play: any interruption still counted ends.
                BackgroundSoundGuard.shared.viewerPlayed()
                return true
            }
            MoonTvLog.probe("MTV-BGSOUND remote play refused: the app is not on screen")
            return false
        }
    #endif

    private func wireNowPlaying() {
        // The same MTV-CMD line the named commands below print, for the four
        // that still travel as plain events (audit 2026-09-24, gap 9). A
        // profile build's log then names the door for every Now Playing
        // command, which is the only way to tell a Play press that came in
        // through here from one the engine turned into a key. Probe-gated:
        // MoonTvLog.probe prints nothing in a release build.
        nowPlaying.onPlay = { [weak self] in
            #if os(tvOS)
                MoonTvLog.probe("MTV-CMD native nowPlaying play -")
                guard self?.mayPlayFromRemote() == true else { return }
            #endif
            self?.onNowPlayingCommand?(["event": "play"])
        }
        nowPlaying.onPause = { [weak self] in
            #if os(tvOS)
                MoonTvLog.probe("MTV-CMD native nowPlaying pause -")
            #endif
            self?.onNowPlayingCommand?(["event": "pause"])
        }
        nowPlaying.onToggle = { [weak self] in
            guard let self else { return }
            // The toggle is decided here from the state at delivery, so the
            // line says what it became: the double-delivery question (audit
            // gap 2) is read from exactly this.
            let decided = self.isPlaying ? "pause" : "play"
            #if os(tvOS)
                MoonTvLog.probe("MTV-CMD native nowPlaying togglePlayPause - sent=\(decided)")
                // A pause always goes through; a play only where it may sound.
                if decided == "play", !self.mayPlayFromRemote() { return }
            #endif
            self.onNowPlayingCommand?(["event": decided])
        }
        nowPlaying.onSeek = { [weak self] seconds in
            #if os(tvOS)
                MoonTvLog.probe(
                    "MTV-CMD native nowPlaying changePlaybackPosition - positionMs=\(Int((seconds * 1000).rounded()))"
                )
            #endif
            self?.onNowPlayingCommand?([
                "event": "seek",
                "positionMs": Int((seconds * 1000).rounded()),
            ])
        }
        // Skip, fast forward, rewind, next and previous track, and stop are
        // sent as COMMANDS, by name, and the Dart host decides what each one
        // means (`.spec/REMOTE-COMMANDS-DESIGN.md` 4.2, 4.6). Until 2026-09-23
        // a skip became an absolute `seek` worked out here from `currentTime`,
        // which bypassed the host's SeekChain, and next/previous jumped to
        // another episode. The Dart side routes `remoteCommand` events to
        // `RemoteCommandRouter` (lib/playback/appletv_backend.dart).
        nowPlaying.onCommand = { [weak self] name, phase, interval in
            var payload: [String: Any] = [
                "event": "remoteCommand",
                "source": "nowPlaying",
                "name": name,
            ]
            if let phase { payload["phase"] = phase }
            if let interval { payload["raw"] = Int(interval.rounded()) }
            #if os(tvOS)
                MoonTvLog.probe("MTV-CMD native nowPlaying \(name) \(phase ?? "-")")
            #endif
            self?.onNowPlayingCommand?(payload)
        }
        // A tap of a dedicated fast forward or rewind button
        // (`changePlaybackRateCommand`). It has no end of its own, unlike the
        // held press (seek begin ... seek end), so it is sent as a begin and
        // an immediate end: the begin is one rung of the scan, and the end
        // stops the host's hold timer turning a tap into a grab after
        // `RemoteCommandDefaults.heldThreshold`. The begin carries the facts
        // (`rate`, `previousRate`, `cardRate`) and Dart decides the direction
        // (`RemoteCommandMap.scanForRate`).
        nowPlaying.onRateCommand = { [weak self] rate, previous, cardRate in
            var begin: [String: Any] = [
                "event": "remoteCommand",
                "source": "nowPlaying",
                "name": "changePlaybackRate",
                "phase": "begin",
                "rate": Double(rate),
                "cardRate": cardRate,
            ]
            if rate.isFinite { begin["raw"] = Int(rate.rounded()) }
            if let previous { begin["previousRate"] = Double(previous) }
            let end: [String: Any] = [
                "event": "remoteCommand",
                "source": "nowPlaying",
                "name": "changePlaybackRate",
                "phase": "end",
            ]
            #if os(tvOS)
                MoonTvLog.probe("MTV-CMD native nowPlaying changePlaybackRate begin+end")
            #endif
            self?.onNowPlayingCommand?(begin)
            self?.onNowPlayingCommand?(end)
        }
        // Subtitles or audio on or off from Siri, the iPhone and iPad Remote
        // or Control Center. Its own event, `languageOption`: the Dart side
        // hands it to the player on screen, which applies it with its own
        // Subtitles or Audio list (`lib/input/remote_language_option.dart`).
        nowPlaying.onLanguageCommand = { [weak self] command in
            var payload = command
            payload["event"] = "languageOption"
            self?.onNowPlayingCommand?(payload)
        }
        nowPlaying.registerCommands()
    }

    /// Populate the system Now Playing card from the UI metadata Flutter
    /// pushes for the on-screen overlay. In audio-only mode the engine's own
    /// audio host owns the Now Playing session, so route through it instead of
    /// creating a competing session.
    func applyNowPlayingMetadata(_ args: [String: Any]) {
        guard Self.drivesNowPlaying else { return }
        // The card's own fields (lib/playback/now_playing_metadata.dart):
        // its picture, its collection, its identifiers, and its two lines
        // where they differ from the on-screen header's. Absent from an
        // older caller, which leaves the card as it was.
        let card = args["nowPlaying"] as? [String: Any]
        let title = (card?["title"] as? String) ?? (args["topTitle"] as? String) ?? ""
        let subtitle = (card?["subtitle"] as? String) ?? (args["topSubtitle"] as? String) ?? ""
        let cardArtwork = card?["artworkUrl"] as? String
        let logo = (cardArtwork?.isEmpty == false) ? cardArtwork : args["logoUrl"] as? String
        // The engine's audio Now Playing bridge is an iOS/tvOS API. This whole
        // method is a no-op off tvOS through drivesNowPlaying, but the call
        // still has to compile out on macOS.
        #if os(iOS) || os(tvOS)
            if isAudioOnlySession, let engine = Self.sharedEngine() {
                var info: [String: Any] = [
                    MPMediaItemPropertyTitle: title,
                    MPMediaItemPropertyArtist: subtitle,
                    MPMediaItemPropertyAlbumTitle: subtitle,
                    MPNowPlayingInfoPropertyMediaType:
                        MPNowPlayingInfoMediaType.audio.rawValue,
                ]
                if duration > 0 {
                    info[MPMediaItemPropertyPlaybackDuration] = duration
                }
                // The picture: at once when it is cached, else it joins the
                // card after the fetch, and only if this is still the track
                // the card describes. Until 2026-09-24 this path sent no
                // picture at all, although the music feeder passes one.
                let art = (logo?.isEmpty ?? true) ? nil : logo
                let artKey = (cardArtwork?.isEmpty == false) ? card?["artworkKey"] as? String : nil
                audioArtworkURL = art
                if let art, let cached = nowPlaying.cachedArtworkObject(for: art, key: artKey) {
                    info[MPMediaItemPropertyArtwork] = cached
                }
                engine.setAudioNowPlayingInfo(info)
                if let art, info[MPMediaItemPropertyArtwork] == nil {
                    nowPlaying.artworkObject(for: art, key: artKey) { [weak self] artwork in
                        guard let self, let artwork, self.isAudioOnlySession,
                            self.audioArtworkURL == art
                        else { return }
                        var withArt = info
                        withArt[MPMediaItemPropertyArtwork] = artwork
                        engine.setAudioNowPlayingInfo(withArt)
                    }
                }
                return
            }
        #endif
        nowPlaying.updateMetadata(
            title: title,
            subtitle: subtitle,
            durationSeconds: duration,
            artworkURL: (logo?.isEmpty ?? true) ? nil : logo,
            isLive: isLiveSession,
            albumTitle: card?["albumTitle"] as? String,
            artworkKey: (cardArtwork?.isEmpty == false) ? card?["artworkKey"] as? String : nil,
            contentID: card?["contentId"] as? String,
            collectionID: card?["collectionId"] as? String)
        if let card {
            // The skip lengths the host actually skips by, so the system's
            // skip commands (Siri's "skip ahead", the phone's skip buttons)
            // are labelled with them. Only the full-screen player screen used
            // to set these, and the film and live hosts never present it.
            if let forward = (card["skipForwardSeconds"] as? NSNumber)?.doubleValue,
                let backward = (card["skipBackSeconds"] as? NSNumber)?.doubleValue
            {
                nowPlaying.setSkipIntervals(forward: forward, backward: backward)
            }
            // The host's subtitle (and on films audio) choices; a card
            // without them offers none.
            nowPlaying.updateLanguageOptions(card["languageOptions"] as? [String: Any])
        }
        nowPlaying.setQueueCapabilities(
            hasNext: (args["hasNext"] as? Bool) ?? false,
            hasPrevious: (args["hasPrevious"] as? Bool) ?? false)
        nowPlaying.updatePlaybackState(
            isPlaying: isPlaying, elapsed: currentTime, duration: duration, rate: rate)
    }

    // MARK: - Surface

    func attachVideoView(_ view: PlatformView) {
        // Overwriting `videoView` releases whatever was attached before it.
        // When this drops the last reference, the old container view's deinit
        // runs *synchronously inside that assignment* and calls back into
        // detachVideoView(from:), which reads `videoView` while this write
        // still holds exclusive access to it. Swift's exclusivity checker sees
        // the overlapping accesses and traps (abort in
        // swift::runtime::AccessSet::insert).
        //
        // Reproduced on macOS by tuning a live channel: Flutter creates the
        // replacement platform view before disposing the old one, so the old
        // view really is released here rather than earlier. Holding it in a
        // local defers the release to the end of this function, when no access
        // to `videoView` is in flight; the deferred deinit then no-ops because
        // its `videoView === view` guard no longer matches.
        let previouslyAttached = videoView
        defer { withExtendedLifetime(previouslyAttached) {} }
        videoView = view
        playerView.frame = view.bounds
        subtitleOverlay.frame = view.bounds
        #if canImport(UIKit)
            playerView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
            view.insertSubview(playerView, at: 0)
            subtitleOverlay.autoresizingMask = [.flexibleWidth, .flexibleHeight]
            view.insertSubview(subtitleOverlay, aboveSubview: playerView)
        #elseif canImport(AppKit)
            playerView.autoresizingMask = [.width, .height]
            view.addSubview(playerView, positioned: .below, relativeTo: nil)
            subtitleOverlay.autoresizingMask = [.width, .height]
            view.addSubview(subtitleOverlay, positioned: .above, relativeTo: playerView)
        #endif
        subtitleOverlay.videoRectProvider = { [weak self] in
            self?.currentVideoRect() ?? .zero
        }
        Self.sharedEngine()?.bind(view: playerView)
        if view.window != nil {
            resumeSurfaceWaiters()
        }
    }

    /// The video rect AVPlayerLayer measures, letterbox included. Empty before
    /// the first frame and on the software path, which has no equivalent.
    private func currentVideoRect() -> CGRect {
        let root: CALayer? = playerView.layer
        guard let root, let rect = Self.firstPlayerLayer(in: root)?.videoRect,
            !rect.isEmpty
        else { return .zero }
        #if canImport(UIKit)
            return rect
        #else
            // The overlay measures from the top while a layer-backed NSView
            // measures from the bottom, so the box has to be flipped to line up.
            return CGRect(
                x: rect.minX, y: playerView.bounds.height - rect.maxY,
                width: rect.width, height: rect.height)
        #endif
    }

    /// Searched for rather than read off a known sublayer, so moving where the
    /// engine hosts it cannot quietly stop finding it.
    private static func firstPlayerLayer(in layer: CALayer) -> AVPlayerLayer? {
        if let playerLayer = layer as? AVPlayerLayer { return playerLayer }
        for sublayer in layer.sublayers ?? [] {
            if let found = firstPlayerLayer(in: sublayer) { return found }
        }
        return nil
    }

    func notifySurfaceReady() {
        resumeSurfaceWaiters()
    }

    /// Platform-view lifecycle (iOS): the Flutter view is disposed on route
    /// pop while playback may continue (background audio, PiP). Remove the
    /// render subviews but keep the engine binding, the next attach re-hosts
    /// the same playerView. No-op if another view has attached since.
    func detachVideoView(from view: PlatformView) {
        guard videoView === view else { return }
        playerView.removeFromSuperview()
        subtitleOverlay.removeFromSuperview()
        subtitleOverlay.videoRectProvider = nil
        videoView = nil
    }

    /// The engine-bound render view. PiP introspects it for the active
    /// AVPlayerLayer.
    var renderView: PlatformView { playerView }

    private func resumeSurfaceWaiters() {
        for continuation in surfaceAttachedContinuations {
            continuation.resume()
        }
        surfaceAttachedContinuations.removeAll()
    }

    /// Seconds to wait for a hosted render surface before loading anyway.
    private static let surfaceWaitTimeout: Double = 2

    /// Rewind depth requested for a live session, in seconds.
    ///
    /// Not a taste setting: it is the largest window the engine's storage can
    /// actually keep. `HLSVideoEngine.sessionRetentionBudgetBytes` caps the
    /// on-disk history of a live loopback session at min(2 GiB, a quarter of the
    /// tmp volume's free space). This household's own 1080p captures measure
    /// 3.15 to 4.29 GB per hour, i.e. 0.88 to 1.19 MB of buffer per second, so
    /// 2 GiB holds 1802 s at the top of that bitrate range and 2454 s at the
    /// bottom. 1800 s is the figure that survives the worst measured bitrate.
    ///
    /// Asking for more does not buy more. The served playlist and
    /// `seekableLiveRange` would advertise the wider span while
    /// `SegmentCache.pruneOutsideWindow` deleted the bytes behind it, and a live
    /// session has no restart handler to re-produce a segment it has dropped
    /// (HLSVideoEngine.swift:639). On the software path `PacketRingBuffer`
    /// spools one file per packet at roughly 80 packets/s, so this window is
    /// already ~144k files and ~144k resident index entries, the scale its
    /// eviction scan was tuned against. Four hours would be ~1.15M of each and
    /// ~14 GB of scratch.
    ///
    /// CHANGED 2026-09-24: the software ring used to have no byte bound, only
    /// this window, so half an hour at 8 to 19.4 Mbps was 1.8 to 4.4 GB of
    /// tmp on a volume the diagnostic uploads put at about 8 to 9 GB free,
    /// and a full disk freezes the picture (APP-MEMORY-LIMITS-AUDIT-2026-09-24
    /// row P2). It is now also held under `liveByteBudgetBytes()`, and the
    /// engine evicts on whichever bound cuts deeper.
    ///
    /// SINCE 2026-09-24 THIS IS THE LOOPBACK ROUTE'S WINDOW ONLY. Everything
    /// above about the segment cache still holds there, so it stays half an
    /// hour. The software route (every antenna channel: ATSC is MPEG-2, which
    /// only the software path decodes) keeps its own, longer window,
    /// `liveSoftwareDvrWindowSeconds`, bounded by `liveByteBudgetBytes()`.
    private static let liveDvrWindowSeconds: Double = 1800

    /// An ordinary live channel's rewind on the software route (the packet
    /// ring, `LoadOptions.softwareDvrWindowSeconds`): an hour. the owner,
    /// 2026-09-24: "Why 30m only? Can we safely do more given the hardware?"
    /// What it costs, measured: the ring's index keeps 32 bytes per packet
    /// (`MemoryLayout` stride of its entry) at about 80 packets a second, so
    /// 8.8 MB of RAM for the hour (up to 17.6 MB just before a compaction),
    /// against 4.4 MB for the half hour; the bytes live on disk under
    /// `liveByteBudgetBytes()`. At the household's 7.0 to 9.5 Mbps captures an
    /// hour is 3.2 to 4.3 GB.
    static let liveSoftwareDvrWindowSeconds: Double = 3600

    /// The most an ordinary live channel's ring may keep on disk (fix F14,
    /// raised 2026-09-24 with the hour's window): the whole hour at 13 Mbps,
    /// about 41 minutes at the top measured bitrate (19.4 Mbps).
    nonisolated static let liveByteBudgetCeiling: Int64 = 6_000_000_000

    /// Free space the ring leaves on the tmp volume whenever the old rule
    /// allows it. Two gigabytes: room for the loopback route's own segment
    /// cache at its 2 GiB cap (the corner preview or a channel on that route
    /// can be open at the same time), and for the system's own writes, so a
    /// long rewind never becomes the reason the TV runs out of space. A
    /// judgement, not a measured figure: Apple publishes no number for it.
    nonisolated static let liveFreeSpaceReserve: Int64 = 2_000_000_000

    /// The byte cap for an ordinary live channel's ring: half the tmp
    /// volume's free space, under `liveByteBudgetCeiling`, leaving at least
    /// `liveFreeSpaceReserve` free. nil when the free space cannot be read,
    /// which keeps the time-only retention that shipped before. A recording's
    /// ring is sized by `recordingByteBudgetBytes()` instead and is not
    /// affected.
    nonisolated static func liveByteBudgetBytes() -> Int64? {
        guard let free = tmpVolumeAvailableBytes(), free > 0 else { return nil }
        return liveByteBudgetBytes(freeBytes: free)
    }

    /// `liveByteBudgetBytes()` for a given amount of free space:
    /// min(6 GB, free / 2, free - 2 GB), except that it never falls below the
    /// rule that shipped before (a quarter of free space): on a nearly full
    /// device the reserve would otherwise leave the ring too small to rewind
    /// at all, so there it is exactly as it was. Never zero (the engine clamps
    /// a cap to at least one byte anyway, `PacketRingBuffer.init`).
    ///
    /// the owner's TV, 8.8 GB free: min(6, 4.4, 6.8) = 4.4 GB, the whole hour up to
    /// 9.7 Mbps. 3 GB free: 1 GB (the reserve). 2 GB free: 0.5 GB (the old
    /// quarter, the reserve cannot be kept).
    nonisolated static func liveByteBudgetBytes(freeBytes free: Int64) -> Int64 {
        let quarter = free / 4
        let keepingReserve = max(free - liveFreeSpaceReserve, quarter)
        return max(1, min(liveByteBudgetCeiling, free / 2, keepingReserve))
    }

    // MARK: - Recording source (timeshift Design R)

    /// The byte budget for a recording's ring: two hours at 10 Mbps, the top of
    /// the household's measured 7.0 to 9.5 Mbps captures, which is the "2 hours
    /// of buffer on the Apple TV" the owner allowed (TIMESHIFT-PHASE1-BAR-SPEC 4.1).
    /// The engine evicts from the head, keyframe-aligned, on whichever of the
    /// time window and this cuts deeper (`LoadOptions.dvrByteBudget`).
    static let recordingByteBudgetCeiling: Int64 = 9_000_000_000

    /// Below this the recording source is not opened at all and the item goes
    /// down today's path; the Dart side asks before it chooses the route.
    /// A gigabyte is about a quarter of an hour at the measured bitrates: less
    /// than that and the recording could not be moved around in.
    static let recordingByteBudgetFloor: Int64 = 1 << 30

    /// Slack past the booked length for the ring's time window, so an overrun
    /// and the pipeline's lag never evict at the booked end. The byte budget
    /// is the real bound.
    static let recordingDvrWindowSlackSeconds: Double = 1800

    /// The budget this device can give a recording's ring now, or nil when it
    /// cannot say or the room is under `recordingByteBudgetFloor`. A quarter
    /// of the tmp volume's free space, the same clamp the engine applies to
    /// its own segment cache (`HLSVideoEngine.sessionRetentionBudgetBytes`),
    /// under the ceiling.
    nonisolated static func recordingByteBudgetBytes() -> Int64? {
        guard let free = tmpVolumeAvailableBytes(), free > 0 else { return nil }
        let budget = min(recordingByteBudgetCeiling, free / 4)
        return budget >= recordingByteBudgetFloor ? budget : nil
    }

    /// Free bytes on the volume the engine spools its ring to. The same probe
    /// as HLSVideoEngine's: `volumeAvailableCapacityForImportantUsage` is
    /// unavailable on tvOS, the plain capacity key exists everywhere.
    nonisolated static func tmpVolumeAvailableBytes() -> Int64? {
        let url = URL(fileURLWithPath: NSTemporaryDirectory())
        #if os(tvOS)
            return (try? url.resourceValues(forKeys: [.volumeAvailableCapacityKey]))?
                .volumeAvailableCapacity.map(Int64.init)
        #else
            return (try? url.resourceValues(forKeys: [.volumeAvailableCapacityForImportantUsageKey]))?
                .volumeAvailableCapacityForImportantUsage
        #endif
    }

    /// The ring's time window for a recording: the whole booked length plus
    /// slack, never less than an ordinary live channel gets. With the window
    /// this long the byte budget decides how far back the viewer can reach,
    /// and the engine publishes the honest start of the ring as the
    /// seekable start, which the bar draws as the dim head.
    static func recordingDvrWindowSeconds(bookedSeconds: Double?) -> Double {
        max(liveDvrWindowSeconds, (bookedSeconds ?? 0) + recordingDvrWindowSlackSeconds)
    }

    /// Waits for the render view to be in a window so the first frame has
    /// somewhere to land. Bounded, because the surface only signals again on a
    /// fresh attach: a view briefly out of its window with no re-attach coming
    /// would park the load forever on a black screen. Loading without it is
    /// recoverable, since the engine binds the view whenever it turns up.
    private func waitForSurface() async {
        if videoView?.window != nil { return }
        Task { @MainActor [weak self] in
            try? await Task.sleep(
                nanoseconds: UInt64(Self.surfaceWaitTimeout * 1_000_000_000))
            self?.resumeSurfaceWaiters()
        }
        await withCheckedContinuation { continuation in
            if videoView?.window != nil {
                continuation.resume()
            } else {
                surfaceAttachedContinuations.append(continuation)
            }
        }
    }

    // MARK: - Playback

    struct SourceConfiguration {
        var headers: [String: String] = [:]
        var isLive = false
        var autoPlay = true
        var audioStreamIndex: Int32?
        /// The languages the viewer wants to hear, best first, as ISO 639
        /// codes (`LoadOptions.preferredAudioLanguages`). Read when
        /// `audioStreamIndex` is nil: on live television the server's stream
        /// list is not the stream's (Jellyfin's probe of an antenna channel
        /// lists one audio stream with no language even when the multiplex
        /// carries English and a Spanish SAP), so the engine's own probe picks
        /// the track by language, and failing that the broadcaster's main
        /// programme (`AetherEngine.mainProgrammeAudioIndex`). Empty keeps
        /// the engine's default.
        var preferredAudioLanguages: [String] = []
        var audioBridgeLossless = false
        /// Seconds of content the engine holds the first live manifest for
        /// (LoadOptions.liveStartupCushionSeconds); nil keeps fastZap's own
        /// gate. Sent for CALM! TV only (GuideChannel.liveStartupCushionSeconds,
        /// CALM-STUTTER-2026-09-24.md fixes C1 and C2).
        var liveStartupCushionSeconds: Double?
        /// The source's delivery interval in seconds, for an internet channel
        /// the app has learned delivers in bursts: the engine seals a
        /// TARGETDURATION of at least this into the loopback stream
        /// (LoadOptions.liveTargetDurationFloorSeconds), so the player joins
        /// three deliveries back and its held playlist request outlasts the
        /// gap. nil for every other channel (IPTV-LIVE-OFFSET-2026-09-27).
        var liveTargetDurationFloorSeconds: Double?
        /// Away from home (Moon TV round 12, DIAG-PHONE-CELLULAR 4.4): seconds the player holds behind
        /// live and keeps ahead on the native remote-HLS path (LoadOptions.remoteLiveOffsetSeconds).
        var remoteLiveOffsetSeconds: Double?
        /// With it: the forward buffer, the step back per stall, and the furthest behind live
        /// (LoadOptions.remoteLiveBufferSeconds, remoteLiveStallStepSeconds, remoteLiveMaxOffsetSeconds).
        var remoteLiveBufferSeconds: Double?
        var remoteLiveStallStepSeconds: Double?
        var remoteLiveMaxOffsetSeconds: Double?
        /// Timeshift Design R (TIMESHIFT-PHASE1-BAR-SPEC 4.2, Stage 3): the
        /// live source is a recording still being written, served whole with
        /// byte ranges, and the recording is the buffer. Read only with
        /// `isLive`; the Dart side sets it from `LiveRecordingSource`.
        var growingSource = false
        /// The recording's booked length in seconds. The ring is asked to hold
        /// the whole of it plus slack (`recordingDvrWindowSeconds`).
        var recordingBookedSeconds: Double?
        /// The ring's byte budget the Dart side was given by
        /// `recordingSourceBudget` when it chose this route; nil asks again.
        var recordingByteBudget: Int64?
        /// The byte to open the file at (a head start beyond the budget, or a
        /// saved place), nil for the start. Worked out on the Dart side, which
        /// knows the file size, the budget and the saved place
        /// (`LiveRecordingSource.initialByteOffset`).
        var recordingInitialByteOffset: Int64?
        /// Recording joins only (`LiveRecordingJoin.readAhead` on the Dart
        /// side): the most seconds of programme the reader may run ahead of
        /// the viewer (`LoadOptions.growingReadAheadSeconds`). nil keeps the
        /// reader free to run to the file's end, as a recording opened from
        /// Recordings needs.
        var recordingReadAheadSeconds: Double?
        /// "Sharper picture" (tvOS 27 plan E2): `LoadOptions.superResolution`.
        /// `.automatic` asks the engine to scale lower-resolution sources on
        /// its software route with VideoToolbox's low-latency super
        /// resolution when the box says it can; the engine answers per source
        /// on `$superResolutionStatus`, which `subscribeToEngine` turns into
        /// the `MTV-SR` probe line. Read at every open from the Dart
        /// preference `sharperPictureMode`.
        var sharperPicture: SuperResolutionMode = .automatic
        /// The Sound choice (MIXED-LANGUAGE-AUDIO-2026-10-05 section 14):
        /// which speakers of a multichannel soundtrack play, from the first
        /// frame (`LoadOptions.speakerGroupMode`). The Dart side sends the
        /// server's instruction for the channel, or nothing (Standard).
        var speakerGroupMode: SpeakerGroupMode = .standard
        /// Night Mode (Settings > Audio): softens loud passages
        /// (`LoadOptions.nightMode`). The Dart side sends the viewer's
        /// `audioNightMode` with every open and again when it changes.
        var nightMode: Bool = false
    }

    private var sourceConfiguration = SourceConfiguration()

    func configureSource(_ configuration: SourceConfiguration) {
        sourceConfiguration = configuration
    }

    func setForceSubtitlesDisabledOnStart(_ force: Bool) {
        forceSubtitlesDisabledOnStart = force
    }

    func play(streamUrl: String, startPosition: TimeInterval = 0, audioOnly: Bool = false) async {
        let url: URL
        if streamUrl.hasPrefix("/") {
            url = URL(fileURLWithPath: streamUrl)
        } else if let parsed = URL(string: streamUrl) {
            url = parsed
        } else {
            emitError(kind: "unsupported_container", recoverable: false, message: "Invalid URL")
            state = .error
            return
        }
        await play(url: url, startPosition: startPosition, audioOnly: audioOnly)
    }

    func play(url: URL, startPosition: TimeInterval = 0, audioOnly: Bool = false) async {
        guard let engine = Self.sharedEngine() else {
            emitError(
                kind: "engine_unavailable", recoverable: false,
                message: "Playback engine unavailable")
            state = .error
            return
        }
        // A load from a healthy or just ended session goes straight to
        // engine.load, whose internal supersede keeps the AVPlayer instance
        // and current item alive across the seam for PiP and Control Center.
        // The states below have no session worth keeping: a fresh engine, a
        // load that never finished, or a failure. Resetting first is what a
        // stop before play has always done, and skipping it here is what left
        // the first tap of a session spinning while the second tap worked.
        if state == .idle || state == .opening || state == .error {
            engine.stop(resetDisplayCriteria: false)
        }
        isAudioOnlySession = audioOnly
        isLiveSession = sourceConfiguration.isLive
        didEmitLoadError = false
        resetAssState()
        subtitleOverlay.clear()
        state = .opening
        loadGeneration &+= 1
        let generation = loadGeneration

        if !audioOnly {
            await waitForSurface()
        }
        // The wait can last up to `surfaceWaitTimeout`. A stop, a dismiss or a
        // newer load in that time owns the engine now: loading here would
        // start this picture with sound and no screen, and nothing would be
        // left watching it (Fable review 2026-11-29, N-M1).
        guard !isRetired, loadGeneration == generation else { return }
        activateAudioSession()

        let isRemotePlaylist = url.path.lowercased().hasSuffix(".m3u8")
        #if canImport(Libass)
            let preserveASS = true
        #else
            let preserveASS = false
        #endif
        // A recording still being written, opened as the live session's own
        // buffer (timeshift Design R). Live in every respect the engine cares
        // about: the ring, `seekLiveDVR`, the edge published every 0.25 s, the
        // feeder waiting at the edge for appends, the drain to the true end
        // when the source is withdrawn. What differs is the ring's size (the
        // whole programme, under a byte budget), the growing-source reader,
        // and that it is never the AVPlayer bypass: the URL is a plain file.
        // Its seeks are on the session axis `seekLiveDVR` maps, and the
        // duration rule above keeps reporting 0, so the app never sees a total
        // for a recording still being made.
        let isRecordingSource = isLiveSession && sourceConfiguration.growingSource
        let recordingByteBudget: Int64? =
            isRecordingSource
            ? (sourceConfiguration.recordingByteBudget ?? Self.recordingByteBudgetBytes())
            : nil
        // An ordinary live channel's ring gets a byte cap too (fix F14). The
        // recording source keeps its own budget above, unchanged. Ignored by
        // the engine on the AVPlayer bypass, which keeps no ring of its own
        // (`LoadOptions.dvrByteBudget` is software path only).
        let liveByteBudget: Int64? =
            isLiveSession && !isRecordingSource ? Self.liveByteBudgetBytes() : nil
        var options = LoadOptions(
            httpHeaders: sourceConfiguration.headers,
            matchContentEnabled: displayCriteriaMatchingEnabled(),
            panelIsInHDRMode: panelIsInHDRMode(),
            audioBridgeMode: sourceConfiguration.audioBridgeLossless ? .lossless : .surroundCompat,
            isLive: isLiveSession,
            audioOnly: audioOnly,
            // dvrWindowSeconds is inert on the nativeRemoteHLS bypass: the engine
            // substitutes .greatestFiniteMagnitude before it is ever read
            // (AetherEngine.swift:2784), because AVPlayer talks to the origin and
            // clamps seeks to the origin's own seekable range. It stops being inert
            // the moment the engine reroutes an m3u8 onto the live-ingest loopback
            // (AetherEngine+Loading.swift:585-589, AetherEngine.swift:3046-3047),
            // which carries these options forward with nativeRemoteHLS cleared.
            // Passing nil there is what left a rerouted channel with no rewind at
            // all, and it also pinned the live-subtitle cue horizon to the engine's
            // 600 s default (AetherEngine+LiveSubtitleRenditions.swift:178).
            dvrWindowSeconds: isLiveSession
                ? (isRecordingSource
                    ? Self.recordingDvrWindowSeconds(
                        bookedSeconds: sourceConfiguration.recordingBookedSeconds)
                    : Self.liveDvrWindowSeconds)
                : nil,
            liveJoinProfile: .fastZap,
            liveStartupCushionSeconds: isLiveSession
                ? sourceConfiguration.liveStartupCushionSeconds : nil,
            liveTargetDurationFloorSeconds: isLiveSession
                ? sourceConfiguration.liveTargetDurationFloorSeconds : nil,
            nativeRemoteHLS: isLiveSession && isRemotePlaylist && !isRecordingSource,
            preserveASSMarkup: preserveASS,
            // The household's language (and a per-channel choice) decide the
            // track when the Dart side sends no stream index; see
            // SourceConfiguration.preferredAudioLanguages.
            preferredAudioLanguages: sourceConfiguration.preferredAudioLanguages,
            autoplay: sourceConfiguration.autoPlay,
            dvrByteBudget: recordingByteBudget ?? liveByteBudget,
            growingSource: isRecordingSource,
            initialByteOffset: isRecordingSource
                ? sourceConfiguration.recordingInitialByteOffset : nil,
            growingReadAheadSeconds: isRecordingSource
                ? sourceConfiguration.recordingReadAheadSeconds : nil,
            // An ordinary live channel's hour, on the software route only;
            // the loopback route keeps `liveDvrWindowSeconds` (see there).
            softwareDvrWindowSeconds: isLiveSession && !isRecordingSource
                ? Self.liveSoftwareDvrWindowSeconds : nil,
            // "Sharper picture" (E2). Inert on the AVPlayer routes, which the
            // engine reports as `off reason=native-route`; real on the
            // software route (MPEG-2 antenna channels, SD subchannels,
            // interlaced H.264 and their recordings).
            superResolution: sourceConfiguration.sharperPicture
        )
        // The Sound choice. Not on the AVPlayer bypass (an internet
        // channel's own playlist), where AVPlayer decodes the audio and
        // the engine has no soundtrack list for the Dart side to offer the
        // row on; everywhere else a mode that changes the soundtrack routes
        // the session to the software path (SpeakerGroupRouting).
        options.speakerGroupMode = sourceConfiguration.speakerGroupMode
        // Night Mode: the engine softens loud passages on the software
        // path and moves a native session there where the picture allows.
        options.nightMode = sourceConfiguration.nightMode
        options.remoteLiveOffsetSeconds = isLiveSession ? sourceConfiguration.remoteLiveOffsetSeconds : nil
        options.remoteLiveBufferSeconds = isLiveSession ? sourceConfiguration.remoteLiveBufferSeconds : nil
        options.remoteLiveStallStepSeconds = isLiveSession ? sourceConfiguration.remoteLiveStallStepSeconds : nil
        options.remoteLiveMaxOffsetSeconds = isLiveSession ? sourceConfiguration.remoteLiveMaxOffsetSeconds : nil
        if isRecordingSource {
            EngineLog.emit(
                "[AetherPlayerWrapper] recording source: window="
                    + "\(Int(options.dvrWindowSeconds ?? 0))s "
                    + "budget=\(recordingByteBudget.map { String($0) } ?? "nil") "
                    + "offset=\(sourceConfiguration.recordingInitialByteOffset.map { String($0) } ?? "0") "
                    + "readAhead=\(sourceConfiguration.recordingReadAheadSeconds.map { "\(Int($0))s" } ?? "off")",
                category: .engine)
        }

        // Nothing else bounds the open. A load wedged on the network keeps
        // the wrapper at opening, which the state poll reports as buffering
        // forever, and the host shows a spinner with no way out.
        let watchdog = Task { [weak self] in
            try? await Task.sleep(nanoseconds: Self.loadWatchdogNanoseconds)
            guard !Task.isCancelled, let self, self.loadGeneration == generation,
                self.state == .opening
            else { return }
            self.didEmitLoadError = true
            self.state = .error
            Self.sharedEngine()?.stop(resetDisplayCriteria: false)
            self.emitError(
                kind: "startup_timeout", recoverable: false,
                message: "The stream did not start in time")
        }
        defer { watchdog.cancel() }

        do {
            _ = try await engine.load(
                url: url,
                startPosition: startPosition > 0 ? startPosition : nil,
                options: options,
                audioSourceStreamIndex: sourceConfiguration.audioStreamIndex)
            // A load that outlived its watchdog or was superseded finished
            // against an engine that has already been stopped or reloaded.
            guard loadGeneration == generation, !didEmitLoadError else { return }
            if forceSubtitlesDisabledOnStart {
                engine.clearSubtitle()
            }
        } catch {
            guard loadGeneration == generation, !didEmitLoadError else { return }
            didEmitLoadError = true
            state = .error
            let (kind, message) = Self.classifyLoadError(error)
            emitError(kind: kind, recoverable: true, message: message)
        }
    }

    static func classifyLoadError(_ error: Error) -> (kind: String, message: String) {
        let message = (error as? LocalizedError)?.errorDescription ?? String(describing: error)
        // A transport failure is not a container the engine cannot read, and
        // labeling it as one sends the host into a transcode retry that meets
        // the same network and fails the same way.
        var cursor: NSError? = error as NSError
        while let current = cursor {
            if current.domain == NSURLErrorDomain {
                return ("network", message)
            }
            cursor = current.userInfo[NSUnderlyingErrorKey] as? NSError
        }
        if let engineError = error as? AetherEngineError {
            switch engineError {
            case .dolbyVisionUnplayableOnSoftwarePath:
                return ("unsupported_video", message)
            case .noAudioStream:
                return ("unsupported_audio", message)
            case .noVideoStream, .hlsPlaylistOnRawLivePath:
                return ("unsupported_container", message)
            }
        }
        let description = String(describing: error)
        if description.contains("unsupportedCodec") || description.contains("unsupportedDVProfile") {
            return ("unsupported_video", message)
        }
        return ("unsupported_container", message)
    }

    /// The failure's own classification goes with it. `kind` is this
    /// wrapper's coarse bucket; `engineKind`, `domain` and `code` are the
    /// engine's `PlaybackErrorInfo` (assigned before its state, so they
    /// are this failure's), and `deathDomain` / `deathCode` the
    /// failedToPlayToEndTime error the engine remembered for the current
    /// load, which AVPlayer can fire with no `item.error` at all. The Dart
    /// side matches CoreMediaErrorDomain 1852797029 ('nope') on either pair
    /// (AppleTvCannotPlay, the owner 2026-11-02).
    private func emitError(kind: String, recoverable: Bool, message: String) {
        var payload: [String: Any] = [
            "event": "playerError",
            "kind": kind,
            "recoverable": recoverable,
            "message": message,
        ]
        if let engine = Self.sharedEngine() {
            if let info = engine.errorInfo {
                payload["engineKind"] = info.kind.rawValue
                if let domain = info.underlyingDomain { payload["domain"] = domain }
                if let code = info.underlyingCode { payload["code"] = code }
            }
            if let death = engine.lastNativeEndFailure {
                payload["deathDomain"] = death.domain
                payload["deathCode"] = death.code
            }
        }
        onPlayerError?(payload)
    }

    /// Set by `shutdown()`. The engine is shared, so a wrapper that has been
    /// retired must never drive it again: a stale player screen still holding
    /// this wrapper would otherwise stop or seek the NEXT session (audit SW-1).
    private(set) var isRetired = false

    func pause() {
        guard !isRetired else { return }
        Self.sharedEngine()?.pause()
    }

    func resume() {
        guard !isRetired else { return }
        #if os(tvOS)
            // The viewer's Play ends any interruption the guard still counts.
            BackgroundSoundGuard.shared.viewerPlayed()
        #endif
        Self.sharedEngine()?.play()
    }

    /// Stops playback but keeps the panel's display mode: queue advance and
    /// Dart-initiated stops go through here so back to back DV episodes don't bounce
    /// through SDR.
    func stop() {
        guard !isRetired else { return }
        // A load still waiting for its surface is disowned, and let go now
        // rather than at the wait's timeout.
        loadGeneration &+= 1
        resumeSurfaceWaiters()
        Self.sharedEngine()?.stop(resetDisplayCriteria: false)
        state = .stopped
        subtitleOverlay.clear()
        resetAssState()
    }

    /// "Stay connected" (the owner 2026-11-14: "Can we have it stay connected to
    /// move and resize the pictures around smoothly without noticeable drop
    /// out and reconnect"): `engine`, already playing a grid picture or the
    /// small picture, becomes the big picture's engine, RUNNING. Nothing is
    /// loaded or stopped here. The engine is bound to this wrapper's render
    /// view (which detaches it from the tile's; `AetherEngine.bind`), named
    /// `big` in the lines, given the audio-session release on a final
    /// teardown, and every subscription is made again on it, so the state,
    /// the tracks, the captions, the failure events and Now Playing
    /// (`$currentAVPlayer` republishes at once) are its from this turn of
    /// the main loop. Its volume is left as it is: the heard picture's sound
    /// goes on, and Dart gives the big picture its level after.
    ///
    /// The engine that was here is returned still running, unbound from the
    /// view and silent, with no subscription of this wrapper's left on it:
    /// the caller stops it or hands it on (the two-pictures swap). Every
    /// load in flight against it is disowned (`loadGeneration`). `adopted`
    /// false, and nothing changed, when this wrapper is retired or `engine`
    /// is this one's already.
    ///
    /// The source the engine plays is `configureSource`'s, set by the caller
    /// first; the engine keeps its own load options (no rewind window when
    /// the picture was opened without one; `LoadOptions.dvrWindowSeconds` is
    /// fixed at load) until its next ordinary load.
    func adopt(engine: AetherEngine) -> (adopted: Bool, previous: AetherEngine?) {
        guard !isRetired, engine !== Self._sharedEngine else { return (false, nil) }
        let previous = Self._sharedEngine
        cancellables.removeAll()
        loadGeneration &+= 1
        if let previous {
            previous.unbind(view: playerView)
            previous.volume = 0
            // Only the big picture's final teardown may release the session.
            previous.deactivatesAudioSessionOnStop = false
        }
        Self._sharedEngine = engine
        #if os(tvOS)
            engine.deactivatesAudioSessionOnStop = true
        #endif
        engine.diagnosticsTag = "big"
        isAudioOnlySession = false
        isLiveSession = sourceConfiguration.isLive
        didEmitLoadError = false
        lastErrorMessage = nil
        resetAssState()
        subtitleOverlay.clear()
        activateAudioSession()
        engine.bind(view: playerView)
        subscribeToEngine()
        MoonTvLog.probe(
            "MTV-SURF adopted a running engine route=\(engine.videoRoute.rawValue) "
                + "state=\(engine.state) live=\(isLiveSession ? 1 : 0) "
                + "previous=\(previous == nil ? 0 : 1)")
        return (true, previous)
    }

    /// The engine `adopt` gave back, stopped as a channel change stops the
    /// outgoing one: the panel's mode is kept, the audio session is not
    /// released (the adopted engine is playing on it).
    static func stopReplaced(_ engine: AetherEngine) {
        engine.volume = 0
        engine.stop(resetDisplayCriteria: false, finalTeardown: false)
    }

    /// Full teardown on dismiss: resets display criteria, releases the view
    /// binding and the audio session. The engine itself stays alive.
    func shutdown() {
        isRetired = true
        loadGeneration &+= 1
        resumeSurfaceWaiters()
        stopObservingForegroundReturn()
        guard let engine = Self.sharedEngine() else { return }
        engine.stop(resetDisplayCriteria: true)
        cancellables.removeAll()
        engine.unbind(view: playerView)
        subtitleOverlay.clear()
        resetAssState()
        nowPlaying.teardown()
        deactivateAudioSession()
        state = .stopped
    }

    func seek(to seconds: TimeInterval) {
        guard !isRetired else { return }
        // On the published 0-based axis on every route. The software host moves
        // it onto a raw recording's source axis itself (AetherEngine
        // `SWSessionAxis`, 2026-09-27); the app-side correction that used to do
        // it here was clamped to the duration first and became a seek to the end.
        Task { await Self.sharedEngine()?.seek(to: seconds) }
    }

    /// The recording being played as a live session is no longer expected to
    /// grow (its timer ended): the engine drains the ring to the true end and
    /// reaches `.ended` the way any recording does. No-op on any other
    /// session, safe to repeat (`AetherEngine.withdrawGrowingSource`).
    func withdrawGrowingSource() {
        Self.sharedEngine()?.withdrawGrowingSource()
    }

    func seekBy(_ delta: TimeInterval) {
        seek(to: max(0, currentTime + delta))
    }

    func seekToPosition(_ pos: Float) {
        guard duration > 0 else { return }
        seek(to: Double(pos) * duration)
    }

    func setRate(_ newRate: Float) {
        guard !isRetired, let engine = Self.sharedEngine() else { return }
        // The floor and the ceiling both live in the engine now
        // (AetherEngine.setRate clamps to 0...maxSupportedRate as of
        // 2026-09-14), so this no longer does its own. One place decides, and
        // the engine logs what it refused. Still read back below, because this
        // wrapper's `rate` is what the UI shows.
        engine.setRate(newRate)
        let clamped = engine.lastRequestedRate
        rate = clamped == 0 ? rate : clamped
    }

    // MARK: - Volume / ReplayGain

    private var userVolume: Float = 1
    private var replayGainScalar: Float = 1

    /// 0.0 to 1.0. On iOS the Dart side pins this to 1.0 and drives the
    /// system volume instead. It still participates so ReplayGain composes.
    func setUserVolume(_ volume: Float) {
        userVolume = min(max(volume, 0), 1)
        applyVolume()
    }

    /// ReplayGain from the server (`normalizationGainDb`). Negative gains map
    /// exactly and positive gains clamp at unity, since there is no pre-amp
    /// headroom on the AVPlayer path. Pass nil to reset.
    func setReplayGainDb(_ db: Double?) {
        if let db {
            replayGainScalar = Float(min(1.0, pow(10.0, db / 20.0)))
        } else {
            replayGainScalar = 1
        }
        applyVolume()
    }

    private func applyVolume() {
        Self.sharedEngine()?.volume = userVolume * replayGainScalar
    }

    // MARK: - Tracks

    private func rebuildAudioTable(_ tracks: [TrackInfo]) {
        audioTable = tracks
        audioTracks = tracks.enumerated().map { index, info in
            PlayerTrack(
                id: Int32(index + 1),
                name: info.name,
                language: info.language,
                title: info.isAtmos ? "\(info.name) (Atmos)" : nil,
                isDefault: info.isDefault,
                isForced: info.isForced,
                codec: info.codec,
                isExternal: info.isExternal,
                externalFilename: nil)
        }
        if let engine = Self.sharedEngine() {
            currentAudioTrackIndex = ordinal(for: engine.activeAudioTrackIndex, in: audioTable)
        }
    }

    /// True for the in-band CEA-608/708 caption tracks the engine discovers
    /// inside the video. The engine has the same check but doesn't expose it.
    private static func isClosedCaptionCodec(_ codec: String?) -> Bool {
        guard let c = codec?.lowercased() else { return false }
        return c == "eia_608" || c == "eia_708" || c == "cea708" || c == "cea_708"
    }

    private func rebuildSubtitleTable(_ allTracks: [TrackInfo]) {
        // The engine reports broadcast captions in the same list as the
        // demuxed subtitle streams. They have no place in the server's stream
        // list, so they are kept out of the positions that list is matched
        // against and offered separately through closedCaptionTracks.
        let tracks = allTracks.filter { !Self.isClosedCaptionCodec($0.codec) }
        closedCaptionTable = allTracks.filter { Self.isClosedCaptionCodec($0.codec) }
        closedCaptionTracks = closedCaptionTable.enumerated().map { index, info in
            PlayerTrack(
                id: Int32(index + 1),
                name: info.name.isEmpty ? "CC\(index + 1)" : info.name,
                language: info.language,
                codec: info.codec)
        }
        subtitleTable = tracks
        subtitleTracks = tracks.enumerated().map { index, info in
            PlayerTrack(
                id: Int32(index + 1),
                name: info.name,
                language: info.language,
                title: nil,
                isDefault: info.isDefault,
                isForced: info.isForced,
                codec: info.codec,
                isExternal: info.isExternal,
                externalFilename: externalFilename(forTrackID: info.id))
        }
        if let engine = Self.sharedEngine() {
            currentSubtitleTrackIndex = ordinal(
                for: engine.activeSubtitleTrackIndex, in: subtitleTable)
        }
    }

    private func externalFilename(forTrackID id: Int) -> String? {
        externalSubIDsByURL.first { $0.value == id }?.key
    }

    private func ordinal(for trackID: Int?, in table: [TrackInfo]) -> Int32 {
        guard let trackID, let index = table.firstIndex(where: { $0.id == trackID }) else {
            return -1
        }
        return Int32(index + 1)
    }

    /// The engine's audio tracks for the Dart side, as `{id, language,
    /// channels, isDefault, hearingImpaired, visualImpaired, commentary}` with
    /// `id` the 1-based ordinal `setAudioTrack` takes. No codec and no name:
    /// the Dart side builds the words a viewer reads from the language and
    /// the flags (rule 13), and the engine's name is "ENG (ac3)".
    func audioTracksForWire() -> [[String: Any]] {
        audioTable.enumerated().map { index, info in
            [
                "id": index + 1,
                "language": info.language ?? "",
                "channels": info.channels,
                // A centre speaker the Sound choice can use (5.1, 7.1; not
                // stereo): the Dart side shows the Sound row only then.
                "hasCentre": AetherEngine.soundtrackHasCentre(channels: info.channels),
                "isDefault": info.isDefault,
                "hearingImpaired": info.isHearingImpaired,
                "visualImpaired": info.isVisualImpaired,
                "commentary": info.isCommentary,
            ]
        }
    }

    /// The Sound choice mid-session: applied by the engine from its next
    /// decoded audio on the software path, or by moving a loopback session
    /// to the software path (`AetherEngine.setSpeakerGroupMode`). Kept in the
    /// source configuration so the wrapper's own re-opens carry it.
    func setSpeakerGroupMode(_ mode: SpeakerGroupMode) {
        sourceConfiguration.speakerGroupMode = mode
        Self.sharedEngine()?.setSpeakerGroupMode(mode)
    }

    /// Night Mode mid-session (Settings > Audio, opened over a paused
    /// programme): from the engine's next decoded audio on the software
    /// path, or by moving a native session there (`AetherEngine.setNightMode`).
    /// Kept in the source configuration so the wrapper's own re-opens carry it.
    func setNightMode(_ on: Bool) {
        sourceConfiguration.nightMode = on
        Self.sharedEngine()?.setNightMode(on)
    }

    /// The Sound state for the wire: the mode asked for, and whether the
    /// soundtrack playing is being routed by it now.
    func soundForWire() -> (mode: String, routing: Bool) {
        guard let engine = Self.sharedEngine() else { return ("standard", false) }
        return (engine.speakerGroupMode.rawValue, engine.isRoutingSpeakerGroups)
    }

    func setAudioTrack(_ trackIndex: Int32) {
        let index = Int(trackIndex) - 1
        guard index >= 0, index < audioTable.count else { return }
        Self.sharedEngine()?.selectAudioTrack(index: audioTable[index].id)
    }

    func setSubtitleTrack(_ trackIndex: Int32) {
        selectSubtitleTrack(trackIndex, externalUrl: nil)
    }

    func selectSubtitleTrack(_ trackIndex: Int32, externalUrl: String?) {
        guard let engine = Self.sharedEngine() else { return }
        if trackIndex < 0 {
            disableSubtitles()
            return
        }
        resetAssState()
        if let externalUrl, let id = externalSubIDsByURL[externalUrl] {
            engine.selectSubtitleTrack(index: id)
            return
        }
        if let externalUrl,
            let match = subtitleTable.first(where: { info in
                info.isExternal
                    && externalFilename(forTrackID: info.id)?.hasSuffix(
                        URL(string: externalUrl)?.lastPathComponent ?? externalUrl) == true
            })
        {
            engine.selectSubtitleTrack(index: match.id)
            return
        }
        let index = Int(trackIndex) - 1
        guard index >= 0, index < subtitleTable.count else { return }
        engine.selectSubtitleTrack(index: subtitleTable[index].id)
    }

    /// Turns on one of `closedCaptionTracks` by its 1-based position. Turning
    /// captions back off goes through `disableSubtitles`, the same as any
    /// other subtitle.
    func setClosedCaptionTrack(_ id: Int32) {
        guard let engine = Self.sharedEngine() else { return }
        let index = Int(id) - 1
        guard index >= 0, index < closedCaptionTable.count else { return }
        resetAssState()
        engine.selectSubtitleTrack(index: closedCaptionTable[index].id)
    }

    func disableSubtitles() {
        Self.sharedEngine()?.clearSubtitle()
        subtitleOverlay.clear()
        resetAssState()
    }

    func addSubtitle(url: URL) {
        addSubtitle(url: url, title: nil, language: nil)
    }

    func addSubtitle(url: URL, title: String?, language: String?) {
        guard let engine = Self.sharedEngine() else { return }
        let track = engine.addExternalSubtitleTrack(
            ExternalSubtitleTrack(url: url, name: title, language: language))
        externalSubIDsByURL[url.absoluteString] = track.id
    }

    // MARK: - Subtitles (cues, ASS, style)

    private func applySubtitleCues(_ cues: [SubtitleCue]) {
        guard let engine = Self.sharedEngine() else { return }
        let activeTrack = subtitleTable.first { $0.id == engine.activeSubtitleTrackIndex }

        #if canImport(Libass)
            if let track = activeTrack, track.assHeader != nil {
                configureAssIfNeeded(for: track, engine: engine)
                for cue in cues where !assSeenCueIDs.contains(cue.id) {
                    assSeenCueIDs.insert(cue.id)
                    if let line = cue.text {
                        assRenderer.processEvent(
                            line,
                            startMs: Int64((cue.startTime * 1000).rounded()),
                            durationMs: Int64(
                                (max(0, cue.endTime - cue.startTime) * 1000).rounded()))
                    }
                }
                return
            }
        #endif

        let events = cues.map { cue -> SubtitleEvent in
            switch cue.body {
            case .text(let text):
                return SubtitleEvent(
                    startTime: cue.startTime, endTime: cue.endTime,
                    text: plainTextFromAssMarkup(text),
                    bitmap: nil, bitmapWidth: 0, bitmapHeight: 0)
            case .richText(let runs):
                return SubtitleEvent(
                    startTime: cue.startTime, endTime: cue.endTime,
                    text: plainTextFromAssMarkup(runs.map(\.text).joined()),
                    bitmap: nil, bitmapWidth: 0, bitmapHeight: 0)
            case .image(let image):
                return SubtitleEvent(
                    startTime: cue.startTime, endTime: cue.endTime, text: nil,
                    bitmap: image.cgImage,
                    bitmapWidth: image.cgImage.width, bitmapHeight: image.cgImage.height,
                    normalizedRect: image.position,
                    canvasSize: image.canvasSize == .zero ? nil : image.canvasSize)
            }
        }
        subtitleOverlay.setEvents(events)
    }

    private func tickSubtitles(at sourceTime: Double) {
        subtitleOverlay.update(currentTime: sourceTime)
        #if canImport(Libass)
            lastKnownSourceTime = sourceTime
            lastKnownSourceTimeHostTime = CACurrentMediaTime()
            if assConfiguredForTrackID != nil {
                renderAss(atSeconds: extrapolatedAssSeconds())
            }
        #endif
    }

    #if canImport(Libass)
        /// Extrapolates past the last engine tick using wall-clock elapsed
        /// time, scaled by the rate so a second of wall clock is not taken for
        /// a second of source. Frozen while not playing.
        private func extrapolatedAssSeconds() -> Double {
            let base = lastKnownSourceTime - subtitleOverlay.delaySeconds
            guard isPlaying else { return base }
            let elapsed = CACurrentMediaTime() - lastKnownSourceTimeHostTime
            guard elapsed > 0 else { return base }
            return base + elapsed * Double(rate)
        }
    #endif

    #if canImport(Libass)
        private func configureAssIfNeeded(for track: TrackInfo, engine: AetherEngine) {
            guard assConfiguredForTrackID != track.id else { return }
            let attachments = engine.fontAttachments.map { ($0.filename, $0.data) }
            let fontsDir = SubtitleFontLocator.materializeFontsDirectory(attachments: attachments)
            if assRenderer.configure(
                header: track.assHeader.flatMap { $0.data(using: .utf8) },
                fontsDir: fontsDir
            ) {
                assConfiguredForTrackID = track.id
                startAssDisplayLinkIfNeeded()
            }
        }

        /// Drives libass at display rate. See comment on `assDisplayLink`.
        private func startAssDisplayLinkIfNeeded() {
            guard assDisplayLink == nil else { return }
            #if canImport(UIKit)
                let link = CADisplayLink(
                    target: AssTickProxy(owner: self),
                    selector: #selector(AssTickProxy.tick))
                link.add(to: .main, forMode: .common)
                assDisplayLink = link
            #elseif canImport(AppKit)
                let timer = Timer(timeInterval: 1.0 / 60.0, repeats: true) { [weak self] _ in
                    self?.handleAssDisplayLinkTick()
                }
                RunLoop.main.add(timer, forMode: .common)
                assDisplayLink = timer
            #endif
        }

        private func stopAssDisplayLink() {
            assDisplayLink?.invalidate()
            assDisplayLink = nil
        }

        fileprivate func handleAssDisplayLinkTick() {
            guard assConfiguredForTrackID != nil else { return }
            // Paused, the extrapolation is frozen and the engine tick still
            // draws, seeks included, so there is no gap left to fill.
            guard isPlaying else { return }
            renderAss(atSeconds: extrapolatedAssSeconds())
        }

        private func renderAss(atSeconds seconds: Double) {
            guard let view = videoView else { return }
            #if canImport(UIKit)
                let scale = view.window?.screen.scale ?? 1
            #else
                let scale = view.window?.screen?.backingScaleFactor ?? 1
            #endif
            assRenderer.setFrameSize(
                width: Int32(view.bounds.width * scale),
                height: Int32(view.bounds.height * scale))
            switch assRenderer.render(atTimeMs: Int64((seconds * 1000).rounded())) {
            case .unchanged:
                break
            case .cleared:
                subtitleOverlay.showAssImage(nil)
            case .image(let image):
                subtitleOverlay.showAssImage(image)
            }
        }
    #endif

    private func resetAssState() {
        #if canImport(Libass)
            assRenderer.reset()
            stopAssDisplayLink()
        #endif
        assConfiguredForTrackID = nil
        assSeenCueIDs.removeAll()
        subtitleOverlay.showAssImage(nil)
    }

    func applySubtitleStyle(
        textColor: Int?, backgroundColor: Int?, strokeColor: Int?,
        fontSize: Double?, fontWeight: Int?, verticalOffset: Double?,
        edgeStyle: Int? = nil, fontFamily: String? = nil
    ) {
        subtitleOverlay.applyStyle(
            textColor: textColor, backgroundColor: backgroundColor,
            strokeColor: strokeColor, fontSize: fontSize,
            fontWeight: fontWeight, verticalOffset: verticalOffset,
            edgeStyle: edgeStyle, fontFamily: fontFamily)
        if let verticalOffset {
            baseSubtitlePosition = 100 - Int((verticalOffset * 60).rounded())
        }
    }

    /// mpv-style sub-pos (40…100). The OSD raise path passes min(base, 70)
    /// while transport controls are visible.
    func setSubtitlePosition(_ pos: Int) {
        subtitleOverlay.setSubtitlePosition(basePosition: pos)
    }

    var baseSubtitlePos: Int { baseSubtitlePosition }

    func setSubtitleDelay(_ interval: TimeInterval) {
        subtitleOverlay.delaySeconds = interval
    }

    /// No audio-delay control exists on the AVFoundation path.
    func setAudioDelay(_ interval: TimeInterval) {}

    // MARK: - Zoom

    func setZoomMode(_ mode: ZoomMode) {
        zoomMode = mode
        guard let engine = Self.sharedEngine() else { return }
        switch mode {
        case .fit: engine.videoGravity = .resizeAspect
        case .autoCrop: engine.videoGravity = .resizeAspectFill
        case .stretch: engine.videoGravity = .resize
        }
    }

    func cycleZoomMode() {
        setZoomMode(zoomMode.next)
    }

    // MARK: - Audio session

    private func activateAudioSession() {
        // macOS has no AVAudioSession, audio routing is system managed.
        #if os(iOS) || os(tvOS)
            guard !audioSessionActive else { return }
            audioSessionActive = true
            // One owner for the session (MoonTvAudioSession, audit 2026-10-11
            // B-1). It re-asserts the app's category here rather than only at
            // launch, because on-device voice search swaps the session to
            // .playAndRecord while it listens and hands it back through the
            // same owner; if the viewer spoke before the first playback, this
            // is what guarantees the category at the moment it matters.
            //
            // Apple, AVAudioSession.category: "An audio session category
            // defines a set of audio behaviors for your app. The default
            // category assigned to an audio session is soloAmbient."
            // https://developer.apple.com/documentation/avfaudio/avaudiosession/category-swift.property
            // A television app belongs in .playback and was running in
            // soloAmbient until this call existed. The XPC round trips run on
            // the owner's serial queue, off main (B-2).
            #if os(tvOS)
                MoonTvAudioSession.shared.activateForPlayback()
            #else
                // iPhone/iPad: no single owner yet (the iOS audit items are
                // B-6/B-7/B-12 only); this is the pre-audit behaviour.
                do {
                    try AVAudioSession.sharedInstance().setCategory(
                        .playback, mode: .moviePlayback)
                    try AVAudioSession.sharedInstance().setActive(true)
                } catch {
                    // Non-fatal: the engine's AVPlayer host can still activate.
                }
            #endif
        #endif
    }

    private func deactivateAudioSession() {
        #if os(iOS) || os(tvOS)
            guard audioSessionActive else { return }
            audioSessionActive = false
            #if os(tvOS)
                // The release itself is the engine's, on this final teardown
                // (`deactivatesAudioSessionOnStop`, set where the shared engine
                // is created); this only lets the owner know the next playback
                // must activate again.
                MoonTvAudioSession.shared.playbackEnded()
            #else
                try? AVAudioSession.sharedInstance().setActive(
                    false, options: .notifyOthersOnDeactivation)
            #endif
        #endif
    }

    // MARK: - Display criteria inputs

    private func displayCriteriaMatchingEnabled() -> Bool {
        #if os(tvOS)
            guard
                let windowScene = UIApplication.shared.connectedScenes
                    .compactMap({ $0 as? UIWindowScene }).first,
                let window = windowScene.windows.first(where: { $0.isKeyWindow })
                    ?? windowScene.windows.first
            else { return false }
            return window.avDisplayManager.isDisplayCriteriaMatchingEnabled
        #else
            // Display-criteria matching is a tvOS concept. iOS panels manage
            // EDR themselves.
            return false
        #endif
    }

    #if canImport(UIKit)
        /// The screen this app is actually presenting on.
        ///
        /// `UIScreen.main` answers for the device's built-in screen, not for
        /// the window scene the app is showing in, so under the scene-based
        /// life cycle it is the wrong question. `VideoCapabilityDetector
        /// .activeWindowScene()` already does this lookup, but it lives in the tvOS
        /// target only and this file also compiles into the iOS and macOS
        /// Runners, so the lookup is repeated here rather than shared.
        ///
        /// The video view's own scene comes first: closest to the picture, and
        /// on an iPad with a second window it is the one the video is in. It is
        /// often not in a window yet when a load asks, so the connected scenes
        /// follow, as before. Apple TV has one scene, so it gets the same
        /// screen either way.
        ///
        /// No `UIScreen.main` fallback any more (Xcode 27 audit, 2026-10-05,
        /// applied 2026-11-19): the 26 SDKs deprecate it ("Use a UIScreen
        /// instance found through context instead"), and the scene delegate
        /// attaches Flutter, so a window scene is always connected before a
        /// load can be asked for. nil, meaning "not HDR", is the honest answer
        /// if one ever is not; `VideoCapabilityDetector.activeWindowScene()`
        /// made the same change.
        private func activeScreen() -> UIScreen? {
            if let screen = videoView?.window?.windowScene?.screen {
                return screen
            }
            let windowScenes = UIApplication.shared.connectedScenes
                .compactMap { $0 as? UIWindowScene }
            let scene =
                windowScenes.first { $0.activationState == .foregroundActive }
                ?? windowScenes.first
            return scene?.screen
        }
    #endif

    private func panelIsInHDRMode() -> Bool {
        #if canImport(UIKit)
            guard let screen = activeScreen() else { return false }
            return screen.potentialEDRHeadroom > 1.0
                && screen.currentEDRHeadroom > 1.0
        #else
            guard let screen = NSScreen.main else { return false }
            return screen.maximumPotentialExtendedDynamicRangeColorComponentValue > 1.0
                && screen.maximumExtendedDynamicRangeColorComponentValue > 1.0
        #endif
    }

    // MARK: - Telemetry

    func dynamicRangeTelemetrySnapshot() -> [String: String] {
        guard let engine = Self.sharedEngine() else { return [:] }
        var snapshot: [String: String] = [
            "engine": "AetherEngine",
            "backend": String(describing: engine.playbackBackend),
            "video_format": String(describing: engine.videoFormat),
            "source_format": String(describing: engine.sourceVideoFormat),
            "is_live": isLiveSession ? "yes" : "no",
        ]
        if let profile = engine.sourceDVProfile {
            snapshot["dv_profile"] = profile == 7 ? "P7 converted to P8.1" : "P\(profile)"
        }
        if let fps = engine.sourceVideoFrameRate {
            snapshot["source_fps"] = String(format: "%.3f", fps)
        }
        if engine.sourceVideoBitrate > 0 {
            snapshot["source_bitrate"] = String(
                format: "%.1f Mbps", Double(engine.sourceVideoBitrate) / 1_000_000)
        }
        if let decoder = engine.activeVideoDecoder {
            snapshot["video_decoder"] = decoder
        }
        if let decoder = engine.activeAudioDecoder {
            snapshot["audio_decoder"] = decoder
        }
        if let telemetry = engine.diagnostics.liveTelemetry {
            let mirror = Mirror(reflecting: telemetry)
            for child in mirror.children {
                guard let label = child.label else { continue }
                snapshot["telemetry_\(label)"] = "\(child.value)"
            }
        }
        if let item = engine.currentAVPlayer?.currentItem,
            let access = item.accessLog()?.events.last
        {
            snapshot["indicated_bitrate"] = String(
                format: "%.1f Mbps", access.indicatedBitrate / 1_000_000)
            snapshot["observed_bitrate"] = String(
                format: "%.1f Mbps", access.observedBitrateStandardDeviation.isNaN
                    ? access.indicatedBitrate / 1_000_000
                    : access.averageVideoBitrate / 1_000_000)
            snapshot["dropped_frames"] = "\(access.numberOfDroppedVideoFrames)"
            snapshot["stalls"] = "\(access.numberOfStalls)"
        }
        if let message = lastErrorMessage {
            snapshot["last_error"] = message
        }
        return snapshot
    }
}

#if canImport(UIKit) && canImport(Libass)
    /// CADisplayLink retains its target, so it gets a proxy instead of the
    /// wrapper. A link outliving its stop would otherwise hold the wrapper
    /// alive and rendering.
    private final class AssTickProxy: NSObject {
        private weak var owner: AetherPlayerWrapper?

        init(owner: AetherPlayerWrapper) {
            self.owner = owner
        }

        @objc func tick() {
            MainActor.assumeIsolated {
                owner?.handleAssDisplayLinkTick()
            }
        }
    }
#endif
