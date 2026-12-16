import AVFoundation
import AetherEngine
import Combine
import os
#if canImport(Flutter)
    import Flutter
#elseif canImport(FlutterMacOS)
    import FlutterMacOS
#endif

@MainActor
protocol PreviewBackend: AnyObject {
    var textureId: Int64 { get }
    func open(
        url: String, headers: [String: String], volume: Float, live: Bool,
        completion: @escaping (Bool) -> Void)
    func resume()
    func pause()
    func stop()
    func seek(seconds: Double)
    func setVolume(_ volume: Float)
    func teardown()
}

@MainActor
final class AppleTvPreviewChannel: NSObject, FlutterStreamHandler {
    private let control: FlutterMethodChannel
    private let events: FlutterEventChannel
    private let textures: FlutterTextureRegistry
    nonisolated(unsafe) private var eventSink: FlutterEventSink?
    private var players: [Int: PreviewBackend] = [:]

    init(messenger: FlutterBinaryMessenger, textures: FlutterTextureRegistry) {
        control = FlutterMethodChannel(
            name: "moonfin/appletv_preview", binaryMessenger: messenger)
        events = FlutterEventChannel(
            name: "moonfin/appletv_preview_events", binaryMessenger: messenger)
        self.textures = textures
        super.init()
        control.setMethodCallHandler { [weak self] call, result in
            guard let self else {
                result(nil)
                return
            }
            Task { @MainActor in self.handle(call, result: result) }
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

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        let args = call.arguments as? [String: Any] ?? [:]
        let playerId = (args["playerId"] as? NSNumber)?.intValue ?? -1
        switch call.method {
        case "open":
            guard let url = args["url"] as? String, playerId >= 0 else {
                result(FlutterError(code: "bad_args", message: nil, details: nil))
                return
            }
            let headers = (args["headers"] as? [String: String]) ?? [:]
            let volume = (args["volume"] as? NSNumber)?.floatValue ?? 0
            let live = (args["live"] as? Bool) ?? false
            disposePlayer(playerId)
            let onEvent: ([String: Any]) -> Void = { [weak self] payload in
                self?.send(payload)
            }
            let player: PreviewBackend = PreviewPlayer(
                playerId: playerId, textures: textures, onEvent: onEvent)
            players[playerId] = player
            player.open(url: url, headers: headers, volume: volume, live: live) { ok in
                if ok {
                    result(["textureId": player.textureId])
                } else {
                    result(FlutterError(code: "open_failed", message: nil, details: nil))
                }
            }
        case "resume":
            players[playerId]?.resume()
            result(nil)
        case "pause":
            players[playerId]?.pause()
            result(nil)
        case "stop":
            players[playerId]?.stop()
            result(nil)
        case "seek":
            let seconds = (args["seconds"] as? NSNumber)?.doubleValue ?? 0
            players[playerId]?.seek(seconds: seconds)
            result(nil)
        case "setVolume":
            let volume = (args["volume"] as? NSNumber)?.floatValue ?? 0
            players[playerId]?.setVolume(volume)
            result(nil)
        case "dispose":
            disposePlayer(playerId)
            result(nil)
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    private func disposePlayer(_ playerId: Int) {
        guard let player = players.removeValue(forKey: playerId) else { return }
        player.teardown()
    }
}

@MainActor
private final class PreviewPlayer: NSObject, FlutterTexture, PreviewBackend {
    private let playerId: Int
    private let textures: FlutterTextureRegistry
    private let onEvent: ([String: Any]) -> Void
    private(set) var textureId: Int64 = -1

    private var player: AVPlayer?
    private var item: AVPlayerItem?
    nonisolated(unsafe) private var output: AVPlayerItemVideoOutput?
    /// Guards `output` between the main thread, which sets and clears it, and
    /// Flutter's raster thread, which reads it in `copyPixelBuffer`. Without
    /// it a copy in flight could load the reference while `teardown` drops
    /// the last strong one (audit SW-3).
    nonisolated(unsafe) private let outputLock = NSLock()
    /// Bumped by each `open`, so a watchdog left over from an earlier open
    /// cannot fail a later one.
    private var openGeneration = 0
    #if os(macOS)
        private var frameTimer: Timer?
    #else
        private var displayLink: CADisplayLink?
    #endif
    private var statusObservation: NSKeyValueObservation?
    private var endObserver: NSObjectProtocol?
    /// What the player is doing (playing, waiting, paused) and why, and the
    /// item's own stall, fault and error-log notices. Added 2026-11-13: the owner's
    /// Odyssey trailer froze at 1:00 and the report held only the heartbeat's
    /// rate dropping to 0, nothing saying it was waiting, on what, or that a
    /// segment had been refused. Each change is a probe line and an event to
    /// Dart (`state`, `error` with a reason), which the trailer screen's stall
    /// watch acts on.
    private var timeControlObservation: NSKeyValueObservation?
    private var itemObservers: [NSObjectProtocol] = []
    private var errorLogEntries = 0
    private var openCompletion: ((Bool) -> Void)?
    private var isLive = false

    // TEMPORARY PROBES (black live TV texture, 2026-09-12). Counters rather
    // than per-call logs: copyPixelBuffer runs at display rate on the raster
    // thread, so only transitions and a slow heartbeat are reported.
    nonisolated(unsafe) private var probeFramesOffered = 0
    nonisolated(unsafe) private var probeFramesCopied = 0
    nonisolated(unsafe) private var probeCopyMisses = 0
    nonisolated(unsafe) private var probeLoggedFirstCopy = false
    private var probeLoggedFirstOffer = false
    private var probeTick = 0

    init(
        playerId: Int, textures: FlutterTextureRegistry,
        onEvent: @escaping ([String: Any]) -> Void
    ) {
        self.playerId = playerId
        self.textures = textures
        self.onEvent = onEvent
        super.init()
        textureId = textures.register(self)
    }

    func open(
        url urlString: String, headers: [String: String], volume: Float, live: Bool,
        completion: @escaping (Bool) -> Void
    ) {
        guard let url = URL(string: urlString) else {
            MoonTvLog.probe("MTV-PIP open rejected, unparsable url")
            completion(false)
            return
        }
        // The host and the path say what the viewer is watching and where
        // their server lives, so this one goes through Logger rather than
        // NSLog. Apple, Generating log messages from your code: "By default,
        // the system doesn't redact integer, floating-point and Boolean
        // values, but it does redact the contents of dynamic strings." NSLog
        // has no such protection and formats everything in the clear.
        MoonTvLog.media.debug(
            """
            MTV-PIP open id=\(self.playerId, privacy: .public) \
            live=\(live, privacy: .public) \
            scheme=\(url.scheme ?? "-", privacy: .public) \
            host=\(url.host ?? "-", privacy: .private) \
            path=\(url.path, privacy: .private)
            """)
        openCompletion = completion
        isLive = live
        openGeneration += 1
        let generation = openGeneration
        // An item can sit at .unknown for good (the fresh live transcode case
        // measured above), and then `open` would never answer. Ten seconds is
        // well past a healthy preview's first readyToPlay (audit SW-5).
        Task { @MainActor [weak self] in
            try? await Task.sleep(nanoseconds: 10_000_000_000)
            guard let self, self.openGeneration == generation,
                self.openCompletion != nil
            else { return }
            MoonTvLog.probe("MTV-PIP open timed out id=\(self.playerId)")
            self.finishOpen(success: false)
        }

        var options: [String: Any] = [:]
        if !headers.isEmpty {
            options["AVURLAssetHTTPHeaderFieldsKey"] = headers
        }
        let asset = AVURLAsset(url: url, options: options)
        let item = AVPlayerItem(asset: asset)
        // Previews should start fast, not buffer deep.
        item.preferredForwardBufferDuration = live ? 0 : 5
        let attrs: [String: Any] = [
            kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA,
            kCVPixelBufferIOSurfacePropertiesKey as String: [:] as [String: Any],
        ]
        let output = AVPlayerItemVideoOutput(pixelBufferAttributes: attrs)
        item.add(output)
        self.item = item
        outputLock.lock()
        self.output = output
        outputLock.unlock()

        // KNOWN GAP: this texture path sets no preferredDisplayCriteria on the
        // window's AVDisplayManager, so the Apple TV Settings > Video and Audio
        // "Match Frame Rate" and "Match Dynamic Range" options do not apply to
        // anything played here. A 24 or 59.94 fps source is shown at the panel's
        // current mode (judder), and HDR content is not switched into an HDR
        // mode. The native AVPlayerViewController path handles this (the engine
        // is the sole writer of display criteria); the texture player has no
        // UIWindow handle here and is not wired for it. Apple's mechanism:
        // https://developer.apple.com/documentation/avkit/avdisplaymanager/preferreddisplaycriteria
        // (criteria must be set before the AVPlayerItem is assigned). Not
        // implemented here by decision, tracked as a follow-up.
        //
        // Also measured 2026-09-12: a bare AVPlayer like this will not START a
        // freshly spawned Jellyfin live HLS transcode. It sits at
        // AVPlayerItemStatusUnknown with reasonForWaitingToPlay
        // AVPlayerWaitingToMinimizeStalls and seekableTimeRanges collapsed to a
        // zero-width point at recommendedTimeOffsetFromLive; it never downloads
        // a media segment. Tested on the tvOS 26.5 simulator and macOS and none
        // of the documented player flags fixed it:
        // automaticallyWaitsToMinimizeStalling=false, configuredTimeOffsetFromLive
        // at 0 and 3s (3s returns CoreMediaErrorDomain -12640 "Cannot get that
        // close to live"), preferredForwardBufferDuration=1, and their
        // combinations. Only a transcode already carrying a long EVENT playlist
        // (60s+ of prior content) plays. The working live path in this app is
        // the native one; routing live TV through _fallbackToNativePlayer is the
        // architectural fix, not a flag on this player.
        let player = AVPlayer(playerItem: item)
        player.volume = max(0, min(1, volume / 100.0))
        player.isMuted = volume <= 0
        player.actionAtItemEnd = .pause
        player.preventsDisplaySleepDuringVideoPlayback = false
        self.player = player
        updateSystemAudioConnection(muted: volume <= 0)

        // `.initial` matters: an item that is already readyToPlay by the time
        // this observer attaches would otherwise never report, and `open`
        // would await a completion that can no longer arrive.
        statusObservation = item.observe(\.status, options: [.new, .initial]) {
            [weak self] observedItem, _ in
            let status = observedItem.status
            let error = observedItem.error
            Task { @MainActor in
                guard let self else { return }
                switch status {
                case .readyToPlay:
                    MoonTvLog.probe("MTV-PIP status readyToPlay id=\(self.playerId)")
                    self.finishOpen(success: true)
                case .failed:
                    MoonTvLog.probe(
                        "MTV-PIP status failed id=\(self.playerId) "
                            + "err=\((error as NSError?)?.description ?? "-")")
                    self.finishOpen(success: false)
                    self.onEvent(["playerId": self.playerId, "event": "error"])
                default:
                    MoonTvLog.probe("MTV-PIP status unknown id=\(self.playerId)")
                }
            }
        }

        endObserver = NotificationCenter.default.addObserver(
            forName: .AVPlayerItemDidPlayToEndTime, object: item, queue: .main
        ) { [weak self] _ in
            Task { @MainActor in
                guard let self, !self.isLive else { return }
                MoonTvLog.probe(
                    "MTV-PIP ended id=\(self.playerId) pos=\(self.positionText)")
                self.onEvent(["playerId": self.playerId, "event": "completed"])
            }
        }

        observePlayback(player: player, item: item)
        startFramePump()
    }

    /// The item's position in seconds, or -1 when it has none yet.
    private var positionSeconds: Double {
        guard let item else { return -1 }
        let seconds = CMTimeGetSeconds(item.currentTime())
        return seconds.isFinite ? seconds : -1
    }

    private var positionText: String { String(format: "%.1f", positionSeconds) }

    private static func name(_ status: AVPlayer.TimeControlStatus) -> String {
        switch status {
        case .playing: return "playing"
        case .waitingToPlayAtSpecifiedRate: return "waiting"
        case .paused: return "paused"
        @unknown default: return "unknown"
        }
    }

    /// Apple, AVPlayer.timeControlStatus: "indicates whether playback is
    /// currently in progress, paused indefinitely, or suspended while waiting
    /// for appropriate network conditions", with reasonForWaitingToPlay
    /// saying why while it waits. AVPlayerItemFailedToPlayToEndTime carries
    /// the error that ended playback early (the item's status can stay
    /// readyToPlay), AVPlayerItemPlaybackStalled says the buffer ran dry, and
    /// AVPlayerItemNewErrorLogEntry carries each refused or failed request
    /// with its HTTP status.
    private func observePlayback(player: AVPlayer, item: AVPlayerItem) {
        timeControlObservation = player.observe(\.timeControlStatus, options: [.new]) {
            [weak self] observed, _ in
            let status = observed.timeControlStatus
            let reason = observed.reasonForWaitingToPlay?.rawValue ?? "-"
            let rate = observed.rate
            Task { @MainActor in
                guard let self else { return }
                let state = Self.name(status)
                MoonTvLog.probe(
                    "MTV-PIP state=\(state) id=\(self.playerId) pos=\(self.positionText) "
                        + "reason=\(reason) rate=\(String(format: "%.2f", rate))")
                self.onEvent([
                    "playerId": self.playerId, "event": "state", "state": state,
                    "position": self.positionSeconds, "reason": reason,
                ])
            }
        }
        let center = NotificationCenter.default
        itemObservers.append(
            center.addObserver(
                forName: AVPlayerItem.playbackStalledNotification, object: item, queue: .main
            ) { [weak self] _ in
                Task { @MainActor in
                    guard let self else { return }
                    MoonTvLog.probe(
                        "MTV-PIP stalled id=\(self.playerId) pos=\(self.positionText)")
                    self.onEvent([
                        "playerId": self.playerId, "event": "state", "state": "stalled",
                        "position": self.positionSeconds, "reason": "stalled",
                    ])
                }
            })
        itemObservers.append(
            center.addObserver(
                forName: AVPlayerItem.failedToPlayToEndTimeNotification, object: item, queue: .main
            ) { [weak self] note in
                let error = note.userInfo?[AVPlayerItemFailedToPlayToEndTimeErrorKey] as? NSError
                let reason = error.map { "\($0.domain) \($0.code)" } ?? "-"
                Task { @MainActor in
                    guard let self else { return }
                    MoonTvLog.probe(
                        "MTV-PIP failedToEnd id=\(self.playerId) pos=\(self.positionText) "
                            + "err=\(reason)")
                    self.onEvent([
                        "playerId": self.playerId, "event": "error",
                        "reason": "failedToEnd \(reason)", "position": self.positionSeconds,
                    ])
                }
            })
        itemObservers.append(
            center.addObserver(
                forName: AVPlayerItem.newErrorLogEntryNotification, object: item, queue: .main
            ) { [weak self] note in
                let source = note.object as? AVPlayerItem
                let entry = source?.errorLog()?.events.last
                let status = entry?.errorStatusCode ?? 0
                let domain = entry?.errorDomain ?? "-"
                let host = entry?.uri.flatMap { URL(string: $0)?.host } ?? "-"
                Task { @MainActor in
                    guard let self else { return }
                    self.errorLogEntries += 1
                    // A live preview can log a refused segment now and then
                    // for hours; the first few and then every 20th say enough.
                    guard self.errorLogEntries <= 5 || self.errorLogEntries % 20 == 0
                    else { return }
                    // The host says whose server refused (YouTube's, the
                    // household's) without the path; the household's own
                    // address stays private in the unified log.
                    let isYouTube = host.hasSuffix("googlevideo.com")
                    MoonTvLog.probe(
                        "MTV-PIP errorLog id=\(self.playerId) n=\(self.errorLogEntries) "
                            + "status=\(status) domain=\(domain) "
                            + "host=\(isYouTube ? "googlevideo" : "other") "
                            + "pos=\(self.positionText)")
                }
            })
    }

    private func finishOpen(success: Bool) {
        guard let completion = openCompletion else { return }
        openCompletion = nil
        completion(success)
    }

    /// Polls the output for a new frame at display rate. macOS has no
    /// CADisplayLink initializer that takes a target, so it runs a main runloop
    /// timer at the same interval.
    private func startFramePump() {
        #if os(macOS)
            let timer = Timer(timeInterval: 1.0 / 60.0, repeats: true) { [weak self] _ in
                Task { @MainActor in self?.onFrame() }
            }
            RunLoop.main.add(timer, forMode: .common)
            frameTimer = timer
        #else
            let link = CADisplayLink(target: self, selector: #selector(onFrame))
            link.add(to: .main, forMode: .common)
            displayLink = link
        #endif
    }

    private func stopFramePump() {
        #if os(macOS)
            frameTimer?.invalidate()
            frameTimer = nil
        #else
            displayLink?.invalidate()
            displayLink = nil
        #endif
    }

    @objc private func onFrame() {
        guard let output else { return }
        probeTick += 1
        if probeTick % 120 == 0 {
            MoonTvLog.probe(
                String(
                    format:
                        "MTV-PIP heartbeat id=%d offered=%d copied=%d misses=%d rate=%@ status=%d pos=%@ tcs=%@",
                    playerId, probeFramesOffered, probeFramesCopied, probeCopyMisses,
                    String(format: "%.2f", player?.rate ?? -1),
                    item?.status.rawValue ?? -1, positionText,
                    player.map { Self.name($0.timeControlStatus) } ?? "-"))
        }
        #if os(macOS)
            // Ask on the same clock copyPixelBuffer fetches on. A display link
            // keeps the item clock close to host time, but a plain timer does
            // not, and the mismatch means a frame is never reported ready.
            let time = output.itemTime(forHostTime: CACurrentMediaTime())
        #else
            guard let item else { return }
            let time = item.currentTime()
        #endif
        if output.hasNewPixelBuffer(forItemTime: time) {
            probeFramesOffered += 1
            if !probeLoggedFirstOffer {
                probeLoggedFirstOffer = true
                MoonTvLog.probe("MTV-PIP first frame offered id=\(playerId)")
            }
            textures.textureFrameAvailable(textureId)
        }
    }

    nonisolated func copyPixelBuffer() -> Unmanaged<CVPixelBuffer>? {
        // A strong local copy taken under the lock, so a concurrent teardown
        // cannot release the output while this copy uses it.
        outputLock.lock()
        let current = output
        outputLock.unlock()
        guard let output = current else { return nil }
        let time = output.itemTime(forHostTime: CACurrentMediaTime())
        guard output.hasNewPixelBuffer(forItemTime: time),
            let buffer = output.copyPixelBuffer(forItemTime: time, itemTimeForDisplay: nil)
        else {
            probeCopyMisses += 1
            return nil
        }
        probeFramesCopied += 1
        if !probeLoggedFirstCopy {
            probeLoggedFirstCopy = true
            MoonTvLog.probe("MTV-PIP first frame copied")
        }
        return Unmanaged.passRetained(buffer)
    }

    func resume() {
        player?.play()
    }

    func pause() {
        player?.pause()
    }

    func stop() {
        player?.pause()
        if !isLive {
            player?.seek(to: .zero)
        }
    }

    func seek(seconds: Double) {
        guard let player, seconds.isFinite, seconds >= 0 else { return }
        MoonTvLog.probe(
            "MTV-PIP seek id=\(playerId) to=\(String(format: "%.1f", seconds))")
        player.seek(to: CMTime(seconds: seconds, preferredTimescale: 600))
    }

    func setVolume(_ volume: Float) {
        player?.volume = max(0, min(1, volume / 100.0))
        player?.isMuted = volume <= 0
        updateSystemAudioConnection(muted: volume <= 0)
    }

    /// A preview at volume 0 (the home media bar, a trailer, the cold open)
    /// is taken off the system audio, so a picture nobody hears cannot
    /// activate the audio session or react to a route change while the main
    /// player or the guide is making the sound (plan
    /// .spec/TVOS27-FULL-ADOPTION-PLAN-2026-09-24.md section 4.5, batch H5).
    /// It is connected again the moment Dart gives it a volume.
    ///
    /// Apple, AVPlayer.setDisconnectedFromSystemAudio(_:completionHandler:)
    /// (tvOS 27.0): "Changes whether the player is disconnected from system
    /// audio ... The operation is asynchronous."
    /// https://developer.apple.com/documentation/avfoundation/avplayer/setdisconnectedfromsystemaudio(_:completionhandler:)
    /// AVPlayer.h (27 SDK), disconnectedFromSystemAudio: "When YES, the
    /// player is disconnected from system audio and will not interact with
    /// the audio session. It will not activate the audio session when
    /// starting and it does not reconfigure after route changes.
    /// Specifically, this implies that such a player will not play audio
    /// until the property changes back to NO."
    ///
    /// Apple's example deactivates the audio session in the completion
    /// handler "to allow other audio to resume". This deliberately does NOT:
    /// the session is shared with the main player and the guide's preview
    /// engine, which may be playing. Below tvOS 27 nothing changes. Not yet
    /// seen on the box: whether a disconnected, muted preview still starts
    /// and draws exactly as before.
    private func updateSystemAudioConnection(muted: Bool) {
        // The iOS Runner compiles this file too (iPhone/iPad Phase 0,
        // 2026-09-27), and there the API is iOS 27 only; `*` alone lets an
        // iOS 16 floor through. The tvOS line is unchanged.
        #if os(iOS)
        guard #available(iOS 27.0, *), let player else { return }
        #elseif os(tvOS)
        guard #available(tvOS 27.0, *), let player else { return }
        #endif
        #if !os(macOS)
        // The Mac target compiles this file for AppleTvPreviewChannel; the
        // API is not on macOS, and a Mac has no Apple TV audio route to keep.
        guard player.disconnectedFromSystemAudio != muted else { return }
        let id = playerId
        player.setDisconnectedFromSystemAudio(muted) {
            MoonTvLog.probe("MTV-PIP systemAudio disconnected=\(muted ? 1 : 0) id=\(id)")
        }
        #endif
    }

    func teardown() {
        finishOpen(success: false)
        stopFramePump()
        statusObservation?.invalidate()
        statusObservation = nil
        timeControlObservation?.invalidate()
        timeControlObservation = nil
        for observer in itemObservers {
            NotificationCenter.default.removeObserver(observer)
        }
        itemObservers.removeAll()
        if let endObserver {
            NotificationCenter.default.removeObserver(endObserver)
            self.endObserver = nil
        }
        player?.pause()
        player?.replaceCurrentItem(with: nil)
        player = nil
        item = nil
        // Unregister first so Flutter stops asking for frames, then drop the
        // output under the lock the raster thread reads it with.
        if textureId >= 0 {
            textures.unregisterTexture(textureId)
            textureId = -1
        }
        outputLock.lock()
        output = nil
        outputLock.unlock()
    }
}

// MARK: - Live preview: a second, muted engine instance in its own platform view

// Not on the Mac (round 9): the Mac target compiles this file for
// AppleTvPreviewChannel above only. Everything below hosts UIKit platform
// views for the guide's corner preview and the small picture, which the Mac
// app does not have; built there they were the only reason the Mac target
// stopped compiling.
#if !os(macOS)

/// The guide's corner preview of a highlighted channel, playing IN ADDITION to
/// the channel behind the guide. It is a second `AetherEngine` instance, not
/// the app-lifetime one the wrapper shares: the engine's `init()` is public
/// and nothing in it is a process singleton (its statics are test knobs, a
/// deinterlace warm-up cache and a display-criteria window provider that a
/// suppressed load never touches), so two sessions decode independently.
/// Why not an AVPlayer texture: it cannot decode the antenna's MPEG-2 stream
/// and cannot start a freshly spawned HLS transcode (both measured
/// 2026-09-12), the same reasons the main surface moved to the engine.
///
/// Kept as cheap as the engine allows: muted, no DVR ring, display criteria
/// suppressed, frame-rate deinterlace cadence, fastZap join. It is still a full software
/// decode of a second channel; MTV-PREV lines carry the first-frame time so
/// the cost is visible. The stream itself comes from the host through
/// LiveStreamLease (purpose guidePreview), which is what keeps this client at
/// two tuners at most.
@MainActor
final class AppleTvLivePreviewChannel: NSObject {
    static let viewType = "moonfin/aether_preview"

    private let control: FlutterMethodChannel
    private var engine: AetherEngine?
    private let renderView = AetherPlayerView()
    /// The squares Flutter makes for the corner window (and for the guide's grown picture, which
    /// is the same platform view moved), hidden in the turn the big picture takes this engine.
    private let squares: AppleTvPictureSquares
    private var generation = 0
    private var loadTask: Task<Void, Never>?
    private var firstFrame: AnyCancellable?
    private var openedAt: CFTimeInterval = 0

    init(messenger: FlutterBinaryMessenger, registrar: FlutterPluginRegistrar?) {
        control = FlutterMethodChannel(
            name: "moonfin/appletv_live_preview", binaryMessenger: messenger)
        squares = AppleTvPictureSquares(renderView: renderView)
        super.init()
        control.setMethodCallHandler { [weak self] call, result in
            Task { @MainActor in self?.handle(call, result: result) }
        }
        registrar?.register(
            AppleTvLivePreviewViewFactory(squares: squares, probeName: "MTV-PREV"),
            withId: Self.viewType)
    }

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        let args = call.arguments as? [String: Any] ?? [:]
        switch call.method {
        case "open":
            guard let urlString = args["url"] as? String, let url = URL(string: urlString) else {
                result(false)
                return
            }
            let headers = (args["headers"] as? [String: String]) ?? [:]
            open(url: url, headers: headers)
            result(true)
        case "close":
            close()
            result(nil)
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    private func open(url: URL, headers: [String: String]) {
        generation += 1
        let gen = generation
        loadTask?.cancel()
        if engine == nil {
            engine = try? AetherEngine()
        }
        guard let engine else {
            MoonTvLog.probe("MTV-PREV engine init failed")
            return
        }
        // A square hidden by the last hand-over shows this preview again.
        for square in squares.alive where square.isHidden { square.isHidden = false }
        engine.volume = 0
        // Its engine lines end in ` pic=preview` (AetherEngine.diagnosticsTag),
        // so a report with the guide open can tell them from the main
        // picture's (` pic=big`) and a small picture's (` pic=small`).
        engine.diagnosticsTag = "preview"
        engine.bind(view: renderView)
        openedAt = CACurrentMediaTime()
        firstFrame = engine.$hasFirstFrameReadyForDisplay
            .removeDuplicates()
            .receive(on: DispatchQueue.main)
            .sink { [weak self] ready in
                guard let self, ready, self.generation == gen else { return }
                MoonTvLog.probe(
                    String(
                        format: "MTV-PREV first frame t+%.2fs route=%@ inWindow=%d availMB=%lld pic=preview",
                        CACurrentMediaTime() - self.openedAt, engine.videoRoute.rawValue,
                        self.renderView.window == nil ? 0 : 1,
                        MoonTvMemoryMonitor.availableBytes() >> 20))
            }
        // The media path is the viewer's own. Logger redacts an
        // interpolated String by default and this says so explicitly.
        // One interpolation, not two joined with +. An os_log message is an
        // OSLogMessage literal, not a String, so the two halves cannot be
        // concatenated: the compiler rejects it with "binary operator '+'
        // cannot be applied to two 'OSLogMessage' operands".
        MoonTvLog.media.debug(
            "MTV-PREV open \(url.path, privacy: .private) headers=\(headers.count, privacy: .public)")
        let options = LoadOptions(
            suppressDisplayCriteria: true,
            httpHeaders: headers,
            matchContentEnabled: false,
            isLive: true,
            audioOnly: false,
            dvrWindowSeconds: nil,
            liveJoinProfile: .fastZap,
            nativeRemoteHLS: url.path.lowercased().hasSuffix(".m3u8"),
            autoplay: true,
            // The engine has no "off" for deinterlacing (cases are auto and
            // software). Frame-rate output is the cheapest cadence it offers
            // when the hardware graph engages; the corner is too small for
            // field rate to matter.
            deinterlaceMode: .auto,
            deinterlaceFieldRate: .frame)
        loadTask = Task { @MainActor [weak self] in
            do {
                _ = try await engine.load(url: url, options: options)
                guard let self, self.generation == gen else { return }
                engine.volume = 0
                engine.play()
                MoonTvLog.probe("MTV-PREV playing state=\(engine.state)")
            } catch {
                MoonTvLog.probe("MTV-PREV load failed: \(error)")
            }
        }
    }

    /// Stops the preview on the host's own initiative, and tells Dart.
    ///
    /// Called by `MoonTvMemoryMonitor` on a memory warning
    /// (APP-MEMORY-LIMITS-AUDIT-2026-09-24 row P17, fix F12): the preview is a
    /// second decode, a second reader and its own segment cache, and it can
    /// go without touching the programme being watched. Stopping the engine
    /// is only half of it. The stream is a tuner the Dart side holds through
    /// `LiveStreamLease`, so `closedByHost` goes to Dart, whose owner of the
    /// preview releases the lease (`AppleTvLivePreview._onNativeCall`). A
    /// no-op when nothing is open.
    func closeForHost(reason: String) {
        guard engine != nil else { return }
        close()
        MoonTvLog.probe("MTV-PREV closed by host reason=\(reason)")
        control.invokeMethod("closedByHost", arguments: ["reason": reason])
    }

    /// The guide's take-over without a re-open (the owner 2026-11-21: "the preview picture (if selected)
    /// should just get bigger and take over the screen smoothly without retuning"): the big
    /// picture takes this engine RUNNING (`AppleTvVideoChannel.adoptPicture`, `preview`). Nothing
    /// is stopped, unbound or cancelled here: the big picture binds the engine to its own render
    /// view (which detaches this one, `AetherEngine.bind`) and this channel forgets it, so no close
    /// of the preview's can reach it again. Nil when nothing is open or it has not drawn yet (a
    /// preview still starting is not a picture worth keeping: the channel is tuned as before).
    func surrenderEngine() -> AetherEngine? {
        guard let engine, engine.hasFirstFrameReadyForDisplay else {
            MoonTvLog.probe("MTV-PREV take-over refused: \(engine == nil ? "nothing open" : "not drawn yet")")
            return nil
        }
        generation += 1
        // Not cancelled: a load that has drawn has finished, and the generation keeps its tail
        // (play, the playing line) from running.
        loadTask = nil
        firstFrame = nil
        self.engine = nil
        MoonTvLog.probe(
            String(
                format: "MTV-PREV engine handed to the big picture after %.1fs, running state=%@ squares=%@",
                CACurrentMediaTime() - openedAt, "\(engine.state)", squares.summary))
        return engine
    }

    /// The end of a take-over `surrenderEngine` began, in the same turn of the main loop as the
    /// big picture's bind: on `adopted` the corner's squares are hidden, so the grown picture over
    /// the guide shows the big picture's surface (now this engine) through it rather than this
    /// render view's black. The next `open` shows them again.
    func handOverEnded(adopted: Bool) {
        guard adopted else { return }
        for square in squares.alive { square.isHidden = true }
        MoonTvLog.probe("MTV-PREV squares hidden for the take-over squares=\(squares.summary)")
    }

    /// Stops the preview and lets its engine go.
    ///
    /// CHANGED 2026-09-24 (APP-MEMORY-LIMITS-AUDIT-2026-09-24 row P17, fix
    /// F13): the instance used to be kept after a stop, so a second engine
    /// and whatever it still held stayed resident for the rest of the
    /// process once the guide had shown one preview. It is released now and
    /// the next `open` makes a new one (`open` already did that when
    /// `engine` was nil). `finalTeardown` stays false: the main engine is
    /// usually still playing, and a final teardown is the one stop allowed
    /// to deactivate the shared audio session.
    private func close() {
        generation += 1
        loadTask?.cancel()
        loadTask = nil
        firstFrame = nil
        guard let engine else { return }
        engine.stop(resetDisplayCriteria: false, finalTeardown: false)
        engine.unbind(view: renderView)
        self.engine = nil
        MoonTvLog.probe(
            String(
                format: "MTV-PREV closed after %.1fs, engine released availMB=%lld",
                CACurrentMediaTime() - openedAt, MoonTvMemoryMonitor.availableBytes() >> 20))
    }
}

@MainActor
final class AppleTvLivePreviewViewFactory: NSObject, FlutterPlatformViewFactory {
    /// The render view and every square made for it, shared with the
    /// picture's channel, which checks that the picture is in one on screen.
    let squares: AppleTvPictureSquares
    /// The probe prefix its views log under: `MTV-PREV` for the guide's
    /// corner preview, `MTV-2PIC` for the second picture, which reuses this
    /// factory for its own view type.
    private let probeName: String
    init(renderView: AetherPlayerView, probeName: String = "MTV-PREV") {
        self.squares = AppleTvPictureSquares(renderView: renderView)
        self.probeName = probeName
        super.init()
    }
    init(squares: AppleTvPictureSquares, probeName: String) {
        self.squares = squares
        self.probeName = probeName
        super.init()
    }
    func create(
        withFrame frame: CGRect, viewIdentifier viewId: Int64, arguments args: Any?
    ) -> FlutterPlatformView {
        AppleTvLivePreviewPlatformView(
            frame: frame, viewId: viewId, squares: squares, probeName: probeName)
    }
}

/// One picture's render view and the squares (platform view containers) made
/// for it. The render view is ONE view and can be in one square only; this
/// says which squares are alive and which are on screen, and moves the render
/// view into one on screen when it has been left out of the window
/// (`reattach`). The second picture's channel asks it every second
/// (`AppleTvSecondPictureChannel.watchWindow`, 2026-11-14).
@MainActor
final class AppleTvPictureSquares {
    let renderView: AetherPlayerView
    private let squares = NSHashTable<AppleTvPictureSquare>.weakObjects()

    init(renderView: AetherPlayerView) {
        self.renderView = renderView
    }

    func add(_ square: AppleTvPictureSquare) {
        squares.add(square)
    }

    /// The squares Flutter has made and not yet disposed.
    var alive: [AppleTvPictureSquare] { squares.allObjects }

    /// The squares in the window, not hidden, with a size.
    var onScreen: [AppleTvPictureSquare] {
        alive.filter { $0.window != nil && !$0.isHidden && $0.bounds.width > 0 && $0.bounds.height > 0 }
    }

    /// `squares=<on screen>/<alive>` for the picture's lines.
    var summary: String { "\(onScreen.count)/\(alive.count)" }

    /// The render view's size, `WxH`, for the picture's lines.
    var renderSize: String {
        String(format: "%.0fx%.0f", renderView.bounds.width, renderView.bounds.height)
    }

    /// Moves the render view into a square on screen when it is out of the
    /// window. Returns that square's view id, or nil when the render view is
    /// in the window already or no square is on screen (nothing drawn: the
    /// box asleep, or the app in the background).
    func reattach() -> Int64? {
        guard renderView.window == nil, let square = onScreen.last else { return nil }
        square.take(renderView)
        return square.viewId
    }
}

/// The square Flutter places for a picture's platform view: the render view
/// goes in it when it comes on screen (2026-11-14, the owner: the small picture's
/// square black while its picture played). It used to go to whichever
/// platform view was made last, so a second platform view of the same type
/// made off screen (a player under the one on top drawing its own small
/// picture layer) left the one on screen with nothing in it. Now a square in
/// the window keeps it, one that comes into the window takes it, and it is
/// laid out to the square's size whenever the square is.
@MainActor
final class AppleTvPictureSquare: UIView {
    let viewId: Int64
    weak var renderView: AetherPlayerView?
    var onTake: (() -> Void)?

    init(frame: CGRect, viewId: Int64, renderView: AetherPlayerView) {
        self.viewId = viewId
        self.renderView = renderView
        super.init(frame: frame)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { fatalError("not from a nib") }

    override func didMoveToWindow() {
        super.didMoveToWindow()
        guard window != nil, let renderView, renderView.superview !== self else { return }
        take(renderView)
        onTake?()
    }

    /// Flutter sizes the square after it is made (it is made at a zero
    /// frame); the render view follows it here as well as by its mask.
    override func layoutSubviews() {
        super.layoutSubviews()
        if let renderView, renderView.superview === self, renderView.frame != bounds {
            renderView.frame = bounds
        }
    }

    func take(_ renderView: AetherPlayerView) {
        renderView.removeFromSuperview()
        renderView.frame = bounds
        renderView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        addSubview(renderView)
    }
}

/// Hosts the preview engine's render view while Flutter shows the corner box.
/// One render view, re-hosted by whichever platform view is alive.
@MainActor
final class AppleTvLivePreviewPlatformView: NSObject, FlutterPlatformView {
    private let container: AppleTvPictureSquare
    private let renderView: AetherPlayerView
    private let viewId: Int64
    private let probeName: String

    init(
        frame: CGRect, viewId: Int64, squares: AppleTvPictureSquares,
        probeName: String = "MTV-PREV"
    ) {
        let renderView = squares.renderView
        self.probeName = probeName
        container = AppleTvPictureSquare(frame: frame, viewId: viewId, renderView: renderView)
        container.backgroundColor = .black
        container.isUserInteractionEnabled = false
        // Smart Invert leaves the preview picture in real colours.
        container.accessibilityIgnoresInvertColors = true
        self.renderView = renderView
        self.viewId = viewId
        super.init()
        squares.add(container)
        // Taken at once unless a container on screen has it; one made off
        // screen takes it when it comes into the window.
        let heldOnScreen = renderView.superview != nil && renderView.window != nil
        if !heldOnScreen { container.take(renderView) }
        container.onTake = { [probeName, viewId] in
            MoonTvLog.probe("\(probeName) platform view id=\(viewId) took the picture on screen")
        }
        MoonTvLog.probe(
            "\(probeName) platform view created id=\(viewId) frame=\(NSCoder.string(for: frame)) "
                + "took=\(heldOnScreen ? 0 : 1)")
    }

    nonisolated func view() -> UIView {
        MainActor.assumeIsolated { container }
    }

    deinit {
        MainActor.assumeIsolated {
            if renderView.superview === container { renderView.removeFromSuperview() }
            MoonTvLog.probe("\(probeName) platform view disposed id=\(viewId)")
        }
    }
}

// MARK: - Live pictures the box paused: played again when the sound and the front come back

/// Which pause of a live picture's engine was the box's own. The small picture and the grid never
/// pause their engines (the small picture's `kick` pauses and plays in the same breath), so a
/// `playing -> paused` they see is the system's: the HDMI output going (2026-11-20 A19, 21:07:08
/// and 21:07:22: `MTV-MUTE route outputs=` empty, the app off the front, every engine's
/// `AVAudioSession interruption BEGAN reason=4`, routeDisconnected, and each AVPlayer `rate=0.0`).
/// No end of that interruption ever came, so the engine's own resume (armed, `resumeArmed=true`)
/// never ran: grid picture g1 sat `state=paused` for two minutes, and when Select and Remove
/// made a paused one the big picture, the big picture saw it not playing for 5 s and tuned the
/// channel again (`MTV-TUNE start` after `adopt done`; the overnight proof's tunes=1, twice).
/// An engine that arrives paused (a hidden big picture kept for "Back", paused by the viewer) is
/// not the box's pause and is left alone.
struct BoxPauseWatch {
    private(set) var pausedByTheBox = false
    private var last: PlaybackState?

    mutating func saw(_ state: PlaybackState) {
        switch state {
        case .playing: pausedByTheBox = false
        case .paused: if last == .playing { pausedByTheBox = true }
        case .idle, .ended, .error: pausedByTheBox = false
        case .loading, .seeking: break
        }
        last = state
    }

    mutating func resumed() { pausedByTheBox = false }

    /// Played again: paused by the box, still paused, and still loaded (a torn-down engine is
    /// reopened by its owner, not played).
    static func shouldResume(state: PlaybackState, backend: PlaybackBackend, watch: BoxPauseWatch) -> Bool {
        watch.pausedByTheBox && state == .paused && backend != .none
    }
}

/// Calls `chance` on the main actor whenever the sound may have come back: an audio route change
/// (the HDMI output returning) and the app coming back to the front, but only while the app is in
/// front with an output to play to. The owner plays each engine `BoxPauseWatch` says the box paused.
@MainActor
final class LivePictureRouteResume {
    nonisolated(unsafe) private var observers: [NSObjectProtocol] = []
    private let chance: @MainActor (String) -> Void

    init(chance: @escaping @MainActor (String) -> Void) {
        self.chance = chance
        let center = NotificationCenter.default
        observers.append(
            center.addObserver(
                forName: AVAudioSession.routeChangeNotification, object: nil, queue: .main
            ) { [weak self] _ in
                MainActor.assumeIsolated { self?.offer("route") }
            })
        observers.append(
            center.addObserver(
                forName: UIApplication.didBecomeActiveNotification, object: nil, queue: .main
            ) { [weak self] _ in
                MainActor.assumeIsolated { self?.offer("front") }
            })
    }

    deinit {
        for observer in observers { NotificationCenter.default.removeObserver(observer) }
    }

    private func offer(_ why: String) {
        guard UIApplication.shared.applicationState == .active,
            !AVAudioSession.sharedInstance().currentRoute.outputs.isEmpty
        else { return }
        chance(why)
    }

    /// Plays an engine the box paused: `play()` on Apple's player; on the software route the
    /// small picture's `kick` (its `play()` alone does not set the box's clock rate again).
    static func play(_ engine: AetherEngine) {
        if engine.videoRoute == .software { engine.pause() }
        engine.play()
    }
}

// MARK: - Two pictures: a second, silent, long-running engine in its own platform view

/// "Two pictures" (.spec/PICTURE-IN-PICTURE-UX-2026-09-26.md, decided by the owner
/// 2026-09-27): a second live channel playing small and silent over the big
/// picture, for as long as the viewer keeps it there, which for a game is
/// hours. Dart's `TwoPicturesController` owns the stream (a `LiveStreamLease`
/// handle, purpose "Small picture") and the sound; this owns the engine.
///
/// Built like the guide's corner preview above (a second `AetherEngine`, not
/// the app-lifetime one the wrapper shares; display criteria suppressed; no
/// rewind ring; frame-rate deinterlace), with three differences for a picture
/// that stays up:
///  * the `standard` live join, not `fastZap`: a deeper start cushion is
///    worth a second at the start of a game that is watched for hours;
///  * a volume Dart can change (side by side: the sound follows the
///    highlight), starting at 0;
///  * it says when it stops on its own (`failed`, `closedByHost`), so Dart
///    gives the channel back and says so in one line.
///
/// Every line is `MTV-2PIC ... pic=small`, and the engine's own lines carry
/// ` pic=small` (AetherEngine.diagnosticsTag), so a report says which
/// picture each line is about. The heartbeat has the same shape as the main
/// picture's `MTV-SURF heartbeat`, for the Stage 0 comparison.
@MainActor
final class AppleTvSecondPictureChannel: NSObject {
    /// Shared with lib/playback/two_pictures/second_picture_native.dart
    /// (`SecondPictureWire`), pinned by
    /// test/two_pictures/second_picture_wire_test.dart.
    enum Wire {
        static let channel = "moonfin/appletv_second_picture"
        static let viewType = "moonfin/aether_second_picture"
        static let open = "open"
        static let setVolume = "setVolume"
        static let close = "close"
        static let kick = "kick"
        static let firstFrame = "firstFrame"
        static let failed = "failed"
        static let closedByHost = "closedByHost"
        static let stalled = "stalled"
    }

    private let control: FlutterMethodChannel
    private var engine: AetherEngine?
    private let renderView: AetherPlayerView
    /// The squares Flutter makes for this picture's view type, and which of
    /// them is on screen (`watchWindow`).
    private let squares: AppleTvPictureSquares
    private var generation = 0
    private var loadTask: Task<Void, Never>?
    private var firstFrameSink: AnyCancellable?
    private var stateSink: AnyCancellable?
    private var stallSink: AnyCancellable?
    private var heartbeat: Timer?
    /// Every half second while a picture is open, on every build: is the
    /// picture in the window (`watchWindow`)?
    private var windowWatch: Timer?
    private var outOfWindowSince: CFTimeInterval?
    private var reportedNoSquare = false
    /// How long a playing picture may be out of the window before its view is
    /// moved into the square on screen.
    static let outOfWindowGrace: CFTimeInterval = 2.0
    private var openedAt: CFTimeInterval = 0
    private var lastFramesEnqueued = 0
    private var volume: Float = 0
    private var tag = "small"
    /// A stop has been reported for this open; the engine says `.error` and
    /// then `.idle`, and Dart needs one message, not two.
    private var reportedStop = false
    /// The box's own pause of this picture (`BoxPauseWatch`), played again by `routeResume`.
    private var pauseWatch = BoxPauseWatch()
    private var routeResume: LivePictureRouteResume?

    init(messenger: FlutterBinaryMessenger, registrar: FlutterPluginRegistrar?) {
        control = FlutterMethodChannel(name: Wire.channel, binaryMessenger: messenger)
        let renderView = AetherPlayerView()
        self.renderView = renderView
        squares = AppleTvPictureSquares(renderView: renderView)
        super.init()
        routeResume = LivePictureRouteResume { [weak self] why in self?.resumeBoxPaused(why) }
        control.setMethodCallHandler { [weak self] call, result in
            Task { @MainActor in
                guard let self else {
                    result(nil)
                    return
                }
                self.handle(call, result: result)
            }
        }
        registrar?.register(
            AppleTvLivePreviewViewFactory(squares: squares, probeName: "MTV-2PIC"),
            withId: Wire.viewType)
    }

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        let args = call.arguments as? [String: Any] ?? [:]
        switch call.method {
        case Wire.open:
            guard let urlString = args["url"] as? String, let url = URL(string: urlString) else {
                result(false)
                return
            }
            let headers = (args["headers"] as? [String: String]) ?? [:]
            let volume = (args["volume"] as? NSNumber)?.floatValue ?? 0
            let tag = (args["tag"] as? String) ?? "small"
            result(open(url: url, headers: headers, volume: volume, tag: tag))
        case Wire.setVolume:
            let volume = (args["volume"] as? NSNumber)?.floatValue ?? 0
            setVolume(volume)
            result(nil)
        case Wire.close:
            close(reason: "dart")
            result(nil)
        case Wire.kick:
            kick()
            result(nil)
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    /// Dart's volume is 0 to 100; the engine's is 0 to 1.
    private static func engineVolume(_ volume: Float) -> Float {
        max(0, min(1, volume / 100))
    }

    private func probe(_ line: String) {
        MoonTvLog.probe("MTV-2PIC \(line) pic=\(tag)")
    }

    /// `active`, `inactive` or `background`: a box asleep launches the app in
    /// the background, where nothing is drawn and no square is on screen.
    static func appState() -> String {
        switch UIApplication.shared.applicationState {
        case .active: return "active"
        case .inactive: return "inactive"
        case .background: return "background"
        @unknown default: return "unknown"
        }
    }

    /// Where the picture's view is, for its lines: `inWindow=1` when its
    /// render view is in the window, `squares=<on screen>/<alive>`, the
    /// render view's size and the app's state.
    private func placement() -> String {
        "inWindow=\(renderView.window == nil ? 0 : 1) squares=\(squares.summary) "
            + "size=\(squares.renderSize) app=\(Self.appState())"
    }

    private func open(url: URL, headers: [String: String], volume: Float, tag: String) -> Bool {
        generation += 1
        let gen = generation
        loadTask?.cancel()
        reportedStop = false
        pauseWatch = BoxPauseWatch()
        self.tag = tag
        self.volume = volume
        if engine == nil {
            engine = try? AetherEngine()
        }
        guard let engine else {
            probe("engine init failed")
            return false
        }
        engine.diagnosticsTag = tag
        // The small picture can be the heard one, and nothing else stops its
        // sound behind the Home Screen (BackgroundSoundGuard, 2026-12-01).
        #if os(tvOS)   // the guard lives in tvos/Runner/MoonTvAudioSession.swift, not in the iOS target
        BackgroundSoundGuard.shared.watch(engine, tag: tag) { false }
        #endif
        // At volume 0 Apple's player is taken off the system audio (tvOS 27; the
        // engine's switch, the same as this file's corner previews): a muted
        // small picture still connected reconfigured itself for every AirPlay
        // speaker added beside the main picture's sound (A19, 2026-11-26).
        engine.disconnectsFromSystemAudioWhileSilent = true
        engine.volume = Self.engineVolume(volume)
        engine.bind(view: renderView)
        openedAt = CACurrentMediaTime()
        lastFramesEnqueued = engine.softwareHostFramesEnqueued
        firstFrameSink = engine.$hasFirstFrameReadyForDisplay
            .removeDuplicates()
            .receive(on: DispatchQueue.main)
            .sink { [weak self] ready in
                guard let self, ready, self.generation == gen else { return }
                let route = engine.videoRoute.rawValue
                self.probe(
                    String(
                        format: "first frame t+%.2fs route=%@ %@",
                        CACurrentMediaTime() - self.openedAt, route, self.placement()))
                self.control.invokeMethod(Wire.firstFrame, arguments: ["route": route])
            }
        // The clock stopped while told to play (`softwareClockWedgeSuspected`:
        // armed, audio queued, no renderer error, still for 3 s; the grid's
        // `watchStall`, 2026-11-14). Only the rise is sent; the engine clears
        // the reading the tick its clock moves. Always false on Apple's player.
        stallSink = engine.$softwareClockWedgeSuspected
            .removeDuplicates()
            .drop(while: { !$0 })
            .receive(on: DispatchQueue.main)
            .sink { [weak self] stalled in
                guard let self, self.generation == gen else { return }
                self.probe("clock stalled=\(stalled ? 1 : 0) route=\(engine.videoRoute.rawValue)")
                if stalled {
                    self.control.invokeMethod(
                        Wire.stalled, arguments: ["route": engine.videoRoute.rawValue])
                }
            }
        stateSink = engine.$state
            .removeDuplicates()
            .receive(on: DispatchQueue.main)
            .sink { [weak self] state in
                guard let self, self.generation == gen else { return }
                self.pauseWatch.saw(state)
                switch state {
                case .error:
                    self.reportStop(reason: "error")
                case .ended:
                    // A live channel does not end; one that says so has
                    // stopped coming in.
                    self.reportStop(reason: "ended")
                default:
                    break
                }
            }
        // The media path is the viewer's own; Logger redacts it.
        MoonTvLog.media.debug(
            "MTV-2PIC open \(url.path, privacy: .private) headers=\(headers.count, privacy: .public)")
        let options = LoadOptions(
            suppressDisplayCriteria: true,
            httpHeaders: headers,
            matchContentEnabled: false,
            isLive: true,
            audioOnly: false,
            dvrWindowSeconds: nil,
            liveJoinProfile: .standard,
            nativeRemoteHLS: url.path.lowercased().hasSuffix(".m3u8"),
            autoplay: true,
            // The small picture is at most half the screen: frame-rate
            // output is the cheapest cadence the engine offers, and the big
            // picture keeps its field rate. A swap re-tunes, so the big
            // picture is never this engine.
            deinterlaceMode: .auto,
            deinterlaceFieldRate: .frame)
        loadTask = Task { @MainActor [weak self] in
            do {
                _ = try await engine.load(url: url, options: options)
                guard let self, self.generation == gen else { return }
                engine.volume = Self.engineVolume(self.volume)
                engine.play()
                self.probe("playing state=\(engine.state)")
            } catch {
                guard let self, self.generation == gen else { return }
                self.probe("load failed: \(error)")
                self.reportStop(reason: "load")
            }
        }
        startHeartbeat(generation: gen)
        startWindowWatch(generation: gen)
        probe("open volume=\(Int(volume)) tag=\(tag)")
        return true
    }

    /// The viewer's pause and play, in place: the engine's `pause()` stops the
    /// box's master clock and its `play()` sets the rate again, which a plain
    /// `play()` does not (`SoftwarePlaybackHost.play` restores the rate only
    /// after a pause). Nothing is closed or fetched.
    private func kick() {
        guard let engine else { return }
        probe("kick: pause and play in place state=\(engine.state)")
        engine.pause()
        engine.play()
    }

    /// The sound and the front are back (`LivePictureRouteResume`): the picture the box paused
    /// plays again, in place, nothing fetched.
    private func resumeBoxPaused(_ why: String) {
        guard let engine,
            BoxPauseWatch.shouldResume(state: engine.state, backend: engine.playbackBackend, watch: pauseWatch)
        else { return }
        pauseWatch.resumed()
        LivePictureRouteResume.play(engine)
        probe("played again after the box paused it (\(why)) route=\(engine.videoRoute.rawValue)")
    }

    private func setVolume(_ volume: Float) {
        self.volume = volume
        engine?.volume = Self.engineVolume(volume)
        probe("volume=\(Int(volume))")
    }

    /// The engine stopped on its own. Dart closes the picture and gives the
    /// channel back; the engine is let go here so it stops reading.
    private func reportStop(reason: String) {
        guard !reportedStop else { return }
        reportedStop = true
        probe("stopped by itself reason=\(reason)")
        control.invokeMethod(Wire.failed, arguments: ["reason": reason])
        close(reason: "failed:\(reason)")
    }

    /// Stops the picture on the host's own initiative (a memory warning;
    /// `MoonTvMemoryMonitor`), and tells Dart, which gives the channel back
    /// and says so in one line. A no-op when nothing is open.
    func closeForHost(reason: String) {
        guard engine != nil else { return }
        close(reason: "host:\(reason)")
        control.invokeMethod(Wire.closedByHost, arguments: ["reason": reason])
    }

    /// The 2 -> 3 handover without a re-open (round 12): the grid's native view takes this
    /// picture's engine RUNNING (`AppleTvGridChannel.adopt`). Nothing is stopped, unbound or
    /// cancelled here: the grid binds the engine to its own tile's render view (which detaches this
    /// one, `AetherEngine.bind`), and this channel forgets it, its lines and its sinks, so no stop of
    /// this picture's can reach the engine or Dart again. Nil when nothing is open, or the engine
    /// has not finished loading (a picture still starting is opened by the grid the usual way).
    func surrenderEngine() -> AetherEngine? {
        guard let engine, loadTask == nil || engine.hasFirstFrameReadyForDisplay else { return nil }
        generation += 1
        loadTask = nil
        firstFrameSink = nil
        stateSink = nil
        stallSink = nil
        heartbeat?.invalidate()
        heartbeat = nil
        stopWindowWatch()
        engine.volume = 0
        self.engine = nil
        probe(String(format: "engine handed to the grid after %.1fs, running", CACurrentMediaTime() - openedAt))
        return engine
    }

    /// The two-pictures swap with nothing reopened ("stay connected", the owner 2026-11-14;
    /// `AppleTvVideoChannel.adoptPicture` with `handBackTo: small`): the big picture's engine,
    /// RUNNING, becomes this picture's, right after this picture's own went to the big picture
    /// (`surrenderEngine`). Bound to this picture's render view (which detaches the big picture's,
    /// `AetherEngine.bind`), silent, watched as an open one is (its stop, its clock), its lines
    /// `pic=small`. It is drawing already, so no `firstFrame` follows until it draws anew. Its
    /// load options stay the big picture's (field-rate deinterlace, its rewind window) until its
    /// next ordinary open.
    func takeRunning(engine: AetherEngine) {
        if self.engine != nil { close(reason: "replaced") }
        generation += 1
        let gen = generation
        loadTask = nil
        reportedStop = false
        pauseWatch = BoxPauseWatch()
        tag = "small"
        volume = 0
        self.engine = engine
        engine.diagnosticsTag = tag
        engine.volume = 0
        engine.bind(view: renderView)
        openedAt = CACurrentMediaTime()
        lastFramesEnqueued = engine.softwareHostFramesEnqueued
        let drawing = engine.hasFirstFrameReadyForDisplay
        firstFrameSink = engine.$hasFirstFrameReadyForDisplay
            .removeDuplicates()
            .dropFirst(drawing ? 1 : 0)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] ready in
                guard let self, ready, self.generation == gen else { return }
                let route = engine.videoRoute.rawValue
                self.probe("first frame route=\(route) taken=1 \(self.placement())")
                self.control.invokeMethod(Wire.firstFrame, arguments: ["route": route])
            }
        stallSink = engine.$softwareClockWedgeSuspected
            .removeDuplicates()
            .drop(while: { !$0 })
            .receive(on: DispatchQueue.main)
            .sink { [weak self] stalled in
                guard let self, self.generation == gen else { return }
                self.probe("clock stalled=\(stalled ? 1 : 0) route=\(engine.videoRoute.rawValue)")
                if stalled {
                    self.control.invokeMethod(
                        Wire.stalled, arguments: ["route": engine.videoRoute.rawValue])
                }
            }
        stateSink = engine.$state
            .removeDuplicates()
            .receive(on: DispatchQueue.main)
            .sink { [weak self] state in
                guard let self, self.generation == gen else { return }
                self.pauseWatch.saw(state)
                switch state {
                case .error: self.reportStop(reason: "error")
                case .ended: self.reportStop(reason: "ended")
                default: break
                }
            }
        startHeartbeat(generation: gen)
        startWindowWatch(generation: gen)
        probe("took the big picture's engine running drawing=\(drawing ? 1 : 0) state=\(engine.state)")
    }

    /// Stops the engine and lets it go. `finalTeardown` stays false: the main
    /// engine is still playing, and a final teardown is the one stop allowed
    /// to deactivate the shared audio session.
    private func close(reason: String) {
        generation += 1
        loadTask?.cancel()
        loadTask = nil
        firstFrameSink = nil
        stateSink = nil
        stallSink = nil
        heartbeat?.invalidate()
        heartbeat = nil
        stopWindowWatch()
        guard let engine else { return }
        engine.volume = 0
        engine.stop(resetDisplayCriteria: false, finalTeardown: false)
        engine.unbind(view: renderView)
        self.engine = nil
        probe(
            String(
                format: "closed after %.1fs reason=%@, engine released",
                CACurrentMediaTime() - openedAt, reason))
    }

    /// Debug and profile builds only, like the main picture's heartbeat
    /// (`AppleTvVideoChannel.startSurfaceProbes`). Two seconds, the same
    /// fields in the same order, so the two can be read side by side.
    private func startHeartbeat(generation gen: Int) {
        heartbeat?.invalidate()
        heartbeat = nil
        guard MoonTvLog.probesEnabled else { return }
        heartbeat = Timer.scheduledTimer(withTimeInterval: 2.0, repeats: true) {
            [weak self] _ in
            Task { @MainActor in
                guard let self, self.generation == gen, let engine = self.engine else { return }
                let enqueued = engine.softwareHostFramesEnqueued
                let delta = enqueued - self.lastFramesEnqueued
                self.lastFramesEnqueued = enqueued
                self.probe(
                    String(
                        format:
                            "heartbeat t+%.0fs state=%@ route=%@ firstFrame=%d swRouteFrames=%d (+%d/2s, counted on route=software only) volume=%d inWindow=%d availMB=%lld physFP=%lld squares=%@ size=%@ app=%@",
                        CACurrentMediaTime() - self.openedAt,
                        "\(engine.state)",
                        engine.videoRoute.rawValue,
                        engine.hasFirstFrameReadyForDisplay ? 1 : 0,
                        enqueued, delta,
                        Int(self.volume),
                        self.renderView.window == nil ? 0 : 1,
                        // Memory beside the picture's pace, for the Stage 0
                        // comparison and the small picture's measured cost.
                        MoonTvMemoryMonitor.availableBytes() >> 20,
                        (MoonTvMemoryMonitor.footprintBytes() ?? -(1 << 20)) >> 20,
                        self.squares.summary, self.squares.renderSize, Self.appState()))
            }
        }
    }

    // THE PICTURE IS IN ITS SQUARE (2026-11-14). A small picture that plays
    // with its render view out of the window is a black square over a stream
    // that plays. Its square takes the view when it comes into the window
    // (`AppleTvPictureSquare.didMoveToWindow`); this is the check behind that,
    // on every build: a picture playing out of the window for more than
    // `outOfWindowGrace` is moved into the square on screen ("re-attached").
    // With no square on screen (nothing drawn: the box asleep, the app in the
    // background, the layer not built) it says so once, and again when the
    // picture is back in the window.
    private func startWindowWatch(generation gen: Int) {
        stopWindowWatch()
        windowWatch = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { [weak self] _ in
            Task { @MainActor in
                guard let self, self.generation == gen, let engine = self.engine else { return }
                self.watchWindow(engine: engine)
            }
        }
    }

    private func stopWindowWatch() {
        windowWatch?.invalidate()
        windowWatch = nil
        outOfWindowSince = nil
        reportedNoSquare = false
    }

    private func watchWindow(engine: AetherEngine) {
        let now = CACurrentMediaTime()
        guard renderView.window == nil, engine.state == .playing else {
            if renderView.window != nil, let since = outOfWindowSince, reportedNoSquare {
                probe(String(format: "back in the window after %.1fs %@", now - since, placement()))
            }
            outOfWindowSince = nil
            reportedNoSquare = false
            return
        }
        let since = outOfWindowSince ?? now
        outOfWindowSince = since
        let out = now - since
        guard out > Self.outOfWindowGrace else { return }
        if let id = squares.reattach() {
            probe(
                String(
                    format: "re-attached to the square on screen id=%lld after %.1fs out of the window %@",
                    id, out, placement()))
            outOfWindowSince = nil
            reportedNoSquare = false
        } else if !reportedNoSquare {
            reportedNoSquare = true
            probe(String(format: "out of the window %.1fs, no square on screen %@", out, placement()))
        }
    }
}

// MARK: - The multi-picture grid (Phase 1): one platform view, an engine per grid picture

/// The multi-picture grid (the server scripts the design notes, Phase 1;
/// Dart's `GridController`, lib/playback/grid/grid_controller.dart). Up to three grid pictures beside
/// the big one, each its own `AetherEngine` built like the small picture's (display criteria
/// suppressed, no rewind ring, `standard` live join, frame-rate deinterlace, silent unless Dart gives
/// it the sound), each drawn in a tile inside ONE container view at the frames Dart sends (design
/// 10.2: one native view rather than one Flutter platform view per tile).
///
/// The container is hosted by a Flutter platform view (`Wire.viewType`), so the grid sits UNDER the
/// app's own UI: Phase 0's diagnostic slots, added straight to the window, covered the guide
/// (finding 2). The container is clear; the host's big picture shows through it at tile 0.
///
/// Dart owns each picture's stream (a lease handle) and its sound; this owns the engines. An engine
/// that stops on its own says so once (`failed`), and Dart gives the channel back and turns the tile
/// into a programme card.
///
/// STANDARD RANGE (decision 7): while Dart asks for it the engine holds the panel in SDR
/// (`AetherEngine.holdStandardRange`, engine moon-tv/grid1-1031): the big picture's HDR load is
/// written as SDR at its rate and kept, and written for real when the hold ends, so a picture taken
/// full screen gets its own range back.
///
/// Lines: `MTV-GRID ... pic=g<n>` (open, first frame, stop, heartbeat every 2 s on debug and profile
/// builds) and `MTV-GRID mem` every 10 s with the box's memory and the thermal state.
@MainActor
final class AppleTvGridChannel: NSObject {
    /// Shared with lib/playback/grid/grid_native.dart (`GridWire`), pinned by
    /// test/playback/grid/grid_wire_test.dart.
    enum Wire {
        static let channel = "moonfin/appletv_grid"
        static let viewType = "moonfin/aether_grid"
        static let open = "open"
        static let setVolume = "setVolume"
        static let setFrames = "setFrames"
        static let animateFrames = "animateFrames"
        static let close = "close"
        static let closeAll = "closeAll"
        static let standardRange = "standardRange"
        static let highlight = "highlight"
        static let adoptSmall = "adoptSmall"
        static let firstFrame = "firstFrame"
        static let failed = "failed"
        static let stalled = "stalled"
    }

    /// The small picture's channel, whose running engine `adoptSmall` takes over (round 12).
    weak var secondPicture: AppleTvSecondPictureChannel?

    private final class Slot {
        let id: Int
        let tag: String
        let engine: AetherEngine
        let renderView = AetherPlayerView()
        let tile: UIView
        var loadTask: Task<Void, Never>?
        var firstFrameSink: AnyCancellable?
        var stateSink: AnyCancellable?
        var stallSink: AnyCancellable?
        var heartbeat: Timer?
        let openedAt = CACurrentMediaTime()
        var lastFrames = 0
        var volume: Float = 0
        var reportedStop = false
        /// The box's own pause of this picture (`BoxPauseWatch`), played again by `routeResume`.
        var pauseWatch = BoxPauseWatch()

        init(id: Int, tag: String, engine: AetherEngine) {
            self.id = id
            self.tag = tag
            self.engine = engine
            tile = UIView(frame: .zero)
            tile.backgroundColor = .black
            // Edge to edge (the owner 2026-10-31: "the pictures should fill the screen"): square corners,
            // a hairline apart. Clipping is on the render view, so the tile's lift shadow shows.
            tile.layer.cornerRadius = 0
            tile.isUserInteractionEnabled = false
            // Smart Invert leaves the pictures in real colours.
            tile.accessibilityIgnoresInvertColors = true
            tile.isHidden = true
            renderView.frame = tile.bounds
            renderView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
            renderView.clipsToBounds = true
            tile.addSubview(renderView)
        }
    }

    private let control: FlutterMethodChannel

    /// Every grid picture's tile, re-hosted by whichever platform view is alive (the view goes while
    /// the guide is drawn in place; the engines keep playing, silent).
    let container: UIView = {
        let view = UIView(frame: .zero)
        view.backgroundColor = .clear
        view.isOpaque = false
        view.isUserInteractionEnabled = false
        return view
    }()

    private var slots: [Int: Slot] = [:]
    private var frames: [Int: CGRect] = [:]
    private var memTimer: Timer?
    /// The highlighted grid picture, lifted (the tvOS focus effect: a little larger, above its
    /// neighbours, with a shadow; Apple, HIG, Focus and selection). Nil: none.
    private var highlighted: Int?
    /// Tiles mid-motion (`animateFrames`): the lift leaves their transform alone until it ends.
    private var inMotion: Set<Int> = []
    /// Shared with `GridLayer.liftScale`, which draws the focus edge round the lifted picture.
    static let liftScale: CGFloat = 1.04
    private var routeResume: LivePictureRouteResume?

    init(messenger: FlutterBinaryMessenger, registrar: FlutterPluginRegistrar?) {
        control = FlutterMethodChannel(name: Wire.channel, binaryMessenger: messenger)
        super.init()
        routeResume = LivePictureRouteResume { [weak self] why in self?.resumeBoxPaused(why) }
        control.setMethodCallHandler { [weak self] call, result in
            Task { @MainActor in
                guard let self else {
                    result(nil)
                    return
                }
                self.handle(call, result: result)
            }
        }
        registrar?.register(AppleTvGridViewFactory(channel: self), withId: Wire.viewType)
    }

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        let args = call.arguments as? [String: Any] ?? [:]
        let slot = (args["slot"] as? NSNumber)?.intValue ?? 0
        switch call.method {
        case Wire.open:
            guard (1...3).contains(slot),
                  let urlString = args["url"] as? String, let url = URL(string: urlString)
            else {
                result(false)
                return
            }
            let headers = (args["headers"] as? [String: String]) ?? [:]
            let volume = (args["volume"] as? NSNumber)?.floatValue ?? 0
            let lowres = (args["lowres"] as? NSNumber)?.intValue ?? 0
            let tag = (args["tag"] as? String) ?? "g\(slot)"
            let cushion = (args["liveStartupCushionSeconds"] as? NSNumber)?.doubleValue
            result(open(slot: slot, url: url, headers: headers, volume: volume, lowres: lowres, tag: tag,
                        liveStartupCushionSeconds: cushion))
        case Wire.setVolume:
            setVolume(slot: slot, volume: (args["volume"] as? NSNumber)?.floatValue ?? 0)
            result(nil)
        case Wire.setFrames:
            setFrames(Self.parseFrames(args["frames"] as? [String: Any] ?? [:]))
            result(nil)
        case Wire.animateFrames:
            animateFrames(
                Self.parseFrames(args["frames"] as? [String: Any] ?? [:]),
                durationMs: (args["durationMs"] as? NSNumber)?.doubleValue ?? 400,
                crossfade: (args["crossfade"] as? NSNumber)?.boolValue ?? false
            ) { result(nil) }
        case Wire.adoptSmall:
            guard (1...3).contains(slot), let engine = secondPicture?.surrenderEngine() else {
                result(nil)
                return
            }
            var frame: CGRect?
            if let list = args["frame"] as? [NSNumber], list.count == 4 {
                frame = CGRect(
                    x: list[0].doubleValue, y: list[1].doubleValue,
                    width: list[2].doubleValue, height: list[3].doubleValue)
            }
            result(adopt(slot: slot, engine: engine, tag: (args["tag"] as? String) ?? "g\(slot)", frame: frame))
        case Wire.close:
            close(slot: slot, reason: "dart")
            result(nil)
        case Wire.closeAll:
            for id in Array(slots.keys) { close(slot: id, reason: "dart:all") }
            // Nothing is placed: the next grid's tiles are shown by their own motion, not
            // at a square left over from this one (black until their first frame).
            frames = [:]
            result(nil)
        case Wire.standardRange:
            setStandardRange((args["on"] as? NSNumber)?.boolValue ?? false)
            result(nil)
        case Wire.highlight:
            highlighted = slot == 0 ? nil : slot
            applyHighlight(animated: true)
            result(nil)
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    private static func engineVolume(_ volume: Float) -> Float { max(0, min(1, volume / 100)) }

    private func probe(_ line: String, slot: Int) {
        MoonTvLog.probe("MTV-GRID \(line) pic=g\(slot)")
    }

    private func open(
        slot id: Int, url: URL, headers: [String: String], volume: Float, lowres: Int, tag: String,
        liveStartupCushionSeconds: Double? = nil
    ) -> Bool {
        close(slot: id, reason: "replaced")
        guard let engine = try? AetherEngine() else {
            probe("engine init failed", slot: id)
            return false
        }
        // A grid picture can be the heard one (BackgroundSoundGuard).
        #if os(tvOS)   // the guard lives in tvos/Runner/MoonTvAudioSession.swift, not in the iOS target
        BackgroundSoundGuard.shared.watch(engine, tag: tag) { false }
        #endif
        let slot = Slot(id: id, tag: tag, engine: engine)
        slot.volume = volume
        slots[id] = slot
        container.addSubview(slot.tile)
        if let frame = frames[id] {
            Self.place(slot.tile, frame)
            slot.tile.isHidden = false
        }
        applyHighlight(animated: false)
        engine.diagnosticsTag = tag
        engine.volume = Self.engineVolume(volume)
        engine.bind(view: slot.renderView)
        slot.lastFrames = engine.softwareHostFramesEnqueued
        slot.firstFrameSink = engine.$hasFirstFrameReadyForDisplay
            .removeDuplicates()
            .receive(on: DispatchQueue.main)
            .sink { [weak self, weak slot] ready in
                guard let self, let slot, ready, self.slots[id] === slot else { return }
                let route = slot.engine.videoRoute.rawValue
                self.probe(
                    String(format: "first frame t+%.2fs route=%@", CACurrentMediaTime() - slot.openedAt, route),
                    slot: id)
                self.control.invokeMethod(Wire.firstFrame, arguments: ["slot": id, "route": route])
            }
        slot.stateSink = engine.$state
            .removeDuplicates()
            .receive(on: DispatchQueue.main)
            .sink { [weak self, weak slot] state in
                guard let self, let slot, self.slots[id] === slot else { return }
                slot.pauseWatch.saw(state)
                switch state {
                case .error: self.reportStop(slot: id, reason: "error")
                // A live channel does not end; one that says so has stopped coming in.
                case .ended: self.reportStop(slot: id, reason: "ended")
                default: break
                }
            }
        watchStall(slot)
        MoonTvLog.media.debug(
            "MTV-GRID open \(url.path, privacy: .private) headers=\(headers.count, privacy: .public)")
        var options = LoadOptions(
            suppressDisplayCriteria: true,
            httpHeaders: headers,
            matchContentEnabled: false,
            isLive: true,
            audioOnly: false,
            dvrWindowSeconds: nil,
            liveJoinProfile: .standard,
            nativeRemoteHLS: url.path.lowercased().hasSuffix(".m3u8"),
            autoplay: true,
            // A grid picture is at most two thirds of the screen: frame-rate output is the cheapest
            // cadence the engine offers. The big picture keeps its field rate.
            deinterlaceMode: .auto,
            deinterlaceFieldRate: .frame)
        options.softwareDecodeLowres = lowres
        // Round 10: the channel's startup cushion (CALM! TV's 8 s), the same value the full-screen
        // live payload carries; nil keeps the engine's own start. Without it a CALM! slot took the
        // 3 x TARGETDURATION holdback and the 30 s gate timeout (2026-10-31 grid run).
        options.liveStartupCushionSeconds = liveStartupCushionSeconds
        slot.loadTask = Task { @MainActor [weak self, weak slot] in
            do {
                _ = try await engine.load(url: url, options: options)
                guard let self, let slot, self.slots[id] === slot else { return }
                engine.volume = Self.engineVolume(slot.volume)
                engine.play()
                self.probe("playing state=\(engine.state)", slot: id)
            } catch {
                guard let self, let slot, self.slots[id] === slot else { return }
                self.probe("load failed: \(error)", slot: id)
                self.reportStop(slot: id, reason: "load")
            }
        }
        startHeartbeat(slot)
        startMemTimer()
        probe("open volume=\(Int(volume)) lowres=\(lowres) slots=\(slots.count)", slot: id)
        return true
    }

    /// The small picture's running engine becomes grid picture `id`'s (round 12, the 2 -> 3
    /// handover): bound to the tile's own render view (the layer moves, the decode and the stream
    /// go on), shown at `frame`, where the small picture is on screen, so the grid's reveal motion
    /// moves it from there into its square; hidden until that motion when no frame is known. Its
    /// lines become `pic=g<id>`. Dart is answered with whether a frame is up already (then no
    /// `firstFrame` follows) and the route.
    private func adopt(slot id: Int, engine: AetherEngine, tag: String, frame: CGRect?) -> [String: Any] {
        close(slot: id, reason: "replaced")
        let slot = Slot(id: id, tag: tag, engine: engine)
        slot.volume = 0
        slots[id] = slot
        container.addSubview(slot.tile)
        if let frame, frame.width > 0, frame.height > 0 {
            frames[id] = frame
            Self.place(slot.tile, frame)
            slot.tile.isHidden = false
        }
        applyHighlight(animated: false)
        engine.diagnosticsTag = tag
        engine.volume = 0
        engine.bind(view: slot.renderView)
        slot.lastFrames = engine.softwareHostFramesEnqueued
        let drawing = engine.hasFirstFrameReadyForDisplay
        slot.firstFrameSink = engine.$hasFirstFrameReadyForDisplay
            .removeDuplicates()
            .dropFirst(drawing ? 1 : 0)
            .receive(on: DispatchQueue.main)
            .sink { [weak self, weak slot] ready in
                guard let self, let slot, ready, self.slots[id] === slot else { return }
                let route = slot.engine.videoRoute.rawValue
                self.probe(
                    String(format: "first frame t+%.2fs route=%@ adopted=1", CACurrentMediaTime() - slot.openedAt, route),
                    slot: id)
                self.control.invokeMethod(Wire.firstFrame, arguments: ["slot": id, "route": route])
            }
        slot.stateSink = engine.$state
            .removeDuplicates()
            .receive(on: DispatchQueue.main)
            .sink { [weak self, weak slot] state in
                guard let self, let slot, self.slots[id] === slot else { return }
                slot.pauseWatch.saw(state)
                switch state {
                case .error: self.reportStop(slot: id, reason: "error")
                case .ended: self.reportStop(slot: id, reason: "ended")
                default: break
                }
            }
        watchStall(slot)
        startHeartbeat(slot)
        startMemTimer()
        probe(
            "adopted the small picture's engine drawing=\(drawing ? 1 : 0) shown=\(slot.tile.isHidden ? 0 : 1) state=\(engine.state) slots=\(slots.count)",
            slot: id)
        return ["firstFrame": drawing, "route": engine.videoRoute.rawValue]
    }

    /// A picture decoded on the box whose clock has stopped (`softwareClockWedgeSuspected`: armed,
    /// told to run, audio queued, no renderer error, not moved for 3 s) tells Dart, which fetches
    /// it again converted so Apple's player draws it and plays its sound (2026-11-14 TV report:
    /// g1 froze at 08:50:58 beside a converted picture that had just started, picture and sound
    /// clock both, and nothing noticed). The engine clears the reading the tick its clock moves
    /// again; only the rise is sent. Always false on Apple's player.
    private func watchStall(_ slot: Slot) {
        let id = slot.id
        slot.stallSink = slot.engine.$softwareClockWedgeSuspected
            .removeDuplicates()
            .drop(while: { !$0 })
            .receive(on: DispatchQueue.main)
            .sink { [weak self, weak slot] stalled in
                guard let self, let slot, self.slots[id] === slot else { return }
                let route = slot.engine.videoRoute.rawValue
                self.probe("clock stalled=\(stalled ? 1 : 0) route=\(route) volume=\(Int(slot.volume))", slot: id)
                if stalled {
                    self.control.invokeMethod(Wire.stalled, arguments: ["slot": id, "route": route])
                }
            }
    }

    /// The sound and the front are back (`LivePictureRouteResume`): every grid picture the box
    /// paused plays again, in place, nothing fetched.
    private func resumeBoxPaused(_ why: String) {
        for id in slots.keys.sorted() {
            guard let slot = slots[id],
                BoxPauseWatch.shouldResume(
                    state: slot.engine.state, backend: slot.engine.playbackBackend, watch: slot.pauseWatch)
            else { continue }
            slot.pauseWatch.resumed()
            LivePictureRouteResume.play(slot.engine)
            probe("played again after the box paused it (\(why)) route=\(slot.engine.videoRoute.rawValue)", slot: id)
        }
    }

    private func setVolume(slot id: Int, volume: Float) {
        guard let slot = slots[id] else { return }
        slot.volume = volume
        slot.engine.volume = Self.engineVolume(volume)
        probe("volume=\(Int(volume))", slot: id)
    }

    /// `{"2": [x, y, w, h]}` in the grid view's points.
    private static func parseFrames(_ raw: [String: Any]) -> [Int: CGRect] {
        var next: [Int: CGRect] = [:]
        for (key, value) in raw {
            guard let id = Int(key), let list = value as? [NSNumber], list.count == 4 else { continue }
            next[id] = CGRect(
                x: list[0].doubleValue, y: list[1].doubleValue,
                width: list[2].doubleValue, height: list[3].doubleValue)
        }
        return next
    }

    /// Every tile at its frame at once. A slot not named is hidden, not stopped.
    private func setFrames(_ next: [Int: CGRect]) {
        frames = next
        for (id, slot) in slots {
            if let frame = next[id] {
                Self.place(slot.tile, frame)
                slot.tile.isHidden = false
                slot.tile.alpha = 1
            } else {
                slot.tile.isHidden = true
            }
        }
        applyHighlight(animated: false)
    }

    /// ONE MOTION for every change of layout (the owner 2026-11-01): each tile named moves from where it
    /// is on the screen to its frame, ease in and out (UIKit's curve; Apple, HIG, Motion), on its own
    /// layer; a tile not named fades out and is hidden; a tile not shown before fades in at its
    /// frame. The move is a transform from the new frame back to the old one animated to identity:
    /// every tile is 16:9 in every layout, so a uniform scale and a translation are exact, the
    /// engine keeps drawing into the same render view throughout (no re-open, no black frame, the
    /// sound untouched), and a motion begun while another runs starts from where the tile is
    /// presented (`beginFromCurrentState`, the presentation layer's frame), not where it was going.
    /// `crossfade` (Dart's Reduce Motion read) or the system's Reduce Motion: no motion, the tiles
    /// take their frames at once and only the fades remain, short. Dart is answered when the motion
    /// has ended (at once when nothing moves), so a swap under a grown tile waits for it. Before
    /// this Dart sent six `setFrames` 30 ms apart, which an A12 showed as steps.
    private func animateFrames(
        _ next: [Int: CGRect], durationMs: Double, crossfade: Bool, completion: @escaping () -> Void
    ) {
        let previous = frames
        frames = next
        let still = crossfade || UIAccessibility.isReduceMotionEnabled
        var moving: [Slot] = []
        var fadingIn: [Slot] = []
        var fadingOut: [Slot] = []
        for (id, slot) in slots {
            let tile = slot.tile
            if let frame = next[id] {
                let shown = !tile.isHidden && previous[id] != nil
                // Where the tile is presented now (mid-motion included; the lift's scale included).
                let before = (tile.layer.presentation() ?? tile.layer).frame
                tile.layer.removeAllAnimations()
                Self.place(tile, frame)
                tile.transform = .identity
                if shown {
                    if !still && before.width > 0 && before.height > 0 && before != frame {
                        tile.transform = Self.transform(placing: frame, over: before)
                        moving.append(slot)
                    }
                    tile.alpha = 1
                } else {
                    tile.isHidden = false
                    tile.alpha = 0
                    fadingIn.append(slot)
                }
            } else if !tile.isHidden {
                fadingOut.append(slot)
            }
        }
        if moving.isEmpty && fadingIn.isEmpty && fadingOut.isEmpty {
            applyHighlight(animated: false)
            completion()
            return
        }
        let duration = (still ? min(durationMs, 150) : durationMs) / 1000
        inMotion = Set(moving.map(\.id))
        MoonTvLog.probe(
            "MTV-GRID motion move=\(moving.map(\.id).sorted()) in=\(fadingIn.map(\.id).sorted()) out=\(fadingOut.map(\.id).sorted()) ms=\(Int(duration * 1000)) still=\(still ? 1 : 0)")
        UIView.animate(
            withDuration: duration, delay: 0,
            options: [.curveEaseInOut, .beginFromCurrentState, .allowUserInteraction],
            animations: {
                for slot in moving { slot.tile.transform = .identity }
                for slot in fadingIn { slot.tile.alpha = 1 }
                for slot in fadingOut { slot.tile.alpha = 0 }
            },
            completion: { [weak self] _ in
                guard let self else { completion(); return }
                for slot in moving { self.inMotion.remove(slot.id) }
                for slot in fadingOut where self.frames[slot.id] == nil {
                    slot.tile.isHidden = true
                    slot.tile.alpha = 1
                }
                self.applyHighlight(animated: false)
                completion()
            })
    }

    /// The transform that shows a tile placed at `frame` where `before` was: identity animated
    /// from it is the move.
    private static func transform(placing frame: CGRect, over before: CGRect) -> CGAffineTransform {
        CGAffineTransform(translationX: before.midX - frame.midX, y: before.midY - frame.midY)
            .scaledBy(x: before.width / frame.width, y: before.height / frame.height)
    }

    /// A tile's frame by bounds and centre, so the lift's transform never distorts it.
    private static func place(_ tile: UIView, _ frame: CGRect) {
        tile.bounds = CGRect(origin: .zero, size: frame.size)
        tile.center = CGPoint(x: frame.midX, y: frame.midY)
    }

    /// Lift the highlighted picture and settle the rest. No motion under Reduce Motion: the lift
    /// is applied at once (the focus edge Flutter draws still says which one it is).
    private func applyHighlight(animated: Bool) {
        let apply = {
            for (id, slot) in self.slots {
                let lifted = id == self.highlighted && !slot.tile.isHidden
                if !self.inMotion.contains(id) {
                    slot.tile.transform = lifted
                        ? CGAffineTransform(scaleX: Self.liftScale, y: Self.liftScale) : .identity
                }
                slot.tile.layer.zPosition = lifted ? 1 : 0
                slot.tile.layer.shadowColor = UIColor.black.cgColor
                slot.tile.layer.shadowOpacity = lifted ? 0.55 : 0
                slot.tile.layer.shadowRadius = lifted ? 24 : 0
                slot.tile.layer.shadowOffset = CGSize(width: 0, height: lifted ? 14 : 0)
                // An explicit path: without one Core Animation renders the shadow from the video's
                // own pixels offscreen on every frame, a cost the A12 cannot spare with four pictures.
                slot.tile.layer.shadowPath = lifted ? UIBezierPath(rect: slot.tile.bounds).cgPath : nil
            }
        }
        if animated && !UIAccessibility.isReduceMotionEnabled {
            UIView.animate(withDuration: 0.15, delay: 0, options: [.beginFromCurrentState], animations: apply)
        } else {
            apply()
        }
    }

    /// The engine stopped on its own: Dart is told once and gives the channel back.
    private func reportStop(slot id: Int, reason: String) {
        guard let slot = slots[id], !slot.reportedStop else { return }
        slot.reportedStop = true
        probe("stopped by itself reason=\(reason)", slot: id)
        control.invokeMethod(Wire.failed, arguments: ["slot": id, "reason": reason])
        close(slot: id, reason: "failed:\(reason)")
    }

    /// `finalTeardown` stays false: the main engine is still playing, and a final teardown is the one
    /// stop allowed to deactivate the shared audio session.
    /// "Stay connected" (the owner 2026-11-14): the big picture's own engine, RUNNING, becomes grid picture
    /// `id`'s, hidden (no frame until Dart places it) and silent, right after that slot's engine went
    /// to the big picture (`surrenderEngine`): Select keeps the big picture for "Back to N pictures".
    /// Watched as an adopted picture is (`adopt`).
    func takeRunning(engine: AetherEngine, slot id: Int) {
        _ = adopt(slot: id, engine: engine, tag: "g\(id)", frame: nil)
        slots[id]?.tile.isHidden = true
    }

    /// "Stay connected" (the owner 2026-11-14): the big picture takes grid picture `id`'s engine RUNNING
    /// (`AetherPlayerWrapper.adopt`, from `AppleTvVideoChannel`'s `adoptPicture`). Nothing is
    /// stopped or unbound here: the big picture binds the engine to its own render view in this
    /// same turn of the main loop (which detaches the tile's, `AetherEngine.bind`), so the frame
    /// that drops the tile is the frame that shows the big picture drawing. This channel forgets
    /// the slot, its lines and its sinks, so no stop of this grid's can reach the engine or Dart
    /// again. Nil when there is no such picture or it has not drawn yet (it is then opened the
    /// usual way by the big picture).
    func surrenderEngine(slot id: Int) -> AetherEngine? {
        guard let slot = slots[id], slot.engine.hasFirstFrameReadyForDisplay else { return nil }
        slots.removeValue(forKey: id)
        frames.removeValue(forKey: id)
        inMotion.remove(id)
        if highlighted == id { highlighted = nil }
        slot.heartbeat?.invalidate()
        slot.heartbeat = nil
        slot.loadTask = nil
        slot.firstFrameSink = nil
        slot.stateSink = nil
        slot.stallSink = nil
        slot.tile.removeFromSuperview()
        probe(
            String(format: "engine handed to the big picture after %.1fs, running slots=%d",
                   CACurrentMediaTime() - slot.openedAt, slots.count),
            slot: id)
        if slots.isEmpty {
            memTimer?.invalidate()
            memTimer = nil
        }
        return slot.engine
    }

    private func close(slot id: Int, reason: String) {
        guard let slot = slots.removeValue(forKey: id) else { return }
        // A closed tile's square is forgotten on both sides (Dart's `_letGo`): one opened
        // again in it is placed by the next motion, once it draws.
        frames.removeValue(forKey: id)
        inMotion.remove(id)
        slot.heartbeat?.invalidate()
        slot.loadTask?.cancel()
        slot.firstFrameSink = nil
        slot.stateSink = nil
        slot.stallSink = nil
        slot.engine.volume = 0
        slot.engine.stop(resetDisplayCriteria: false, finalTeardown: false)
        slot.engine.unbind(view: slot.renderView)
        slot.tile.removeFromSuperview()
        probe(
            String(format: "closed after %.1fs reason=%@, engine released slots=%d",
                   CACurrentMediaTime() - slot.openedAt, reason, slots.count),
            slot: id)
        if slots.isEmpty {
            memTimer?.invalidate()
            memTimer = nil
        }
    }

    // MARK: Standard range

    /// Decision 7: the engine holds every engine's criteria in SDR while the grid is up, and gives the
    /// big picture's own back when it closes (`AetherEngine.holdStandardRange`).
    private func setStandardRange(_ on: Bool) {
        AetherEngine.holdStandardRange(on)
        MoonTvLog.probe("MTV-GRID standard range hold=\(on ? 1 : 0)")
    }

    // MARK: Lines

    /// Debug and profile builds only, like the small picture's heartbeat.
    private func startHeartbeat(_ slot: Slot) {
        guard MoonTvLog.probesEnabled else { return }
        let id = slot.id
        slot.heartbeat = Timer.scheduledTimer(withTimeInterval: 2.0, repeats: true) { [weak self, weak slot] _ in
            Task { @MainActor in
                guard let self, let slot, self.slots[id] === slot else { return }
                let enqueued = slot.engine.softwareHostFramesEnqueued
                let delta = enqueued - slot.lastFrames
                slot.lastFrames = enqueued
                self.probe(
                    String(
                        format:
                            "heartbeat t+%.0fs state=%@ route=%@ firstFrame=%d swRouteFrames=%d (+%d/2s) volume=%d shown=%d",
                        CACurrentMediaTime() - slot.openedAt, "\(slot.engine.state)",
                        slot.engine.videoRoute.rawValue,
                        slot.engine.hasFirstFrameReadyForDisplay ? 1 : 0, enqueued, delta,
                        Int(slot.volume), slot.tile.isHidden || slot.tile.window == nil ? 0 : 1),
                    slot: id)
            }
        }
    }

    private func startMemTimer() {
        // The timer only writes a probe line, and a release build writes none:
        // no timer there, like the heartbeats above.
        guard memTimer == nil, MoonTvLog.probesEnabled else { return }
        memTimer = Timer.scheduledTimer(withTimeInterval: 10.0, repeats: true) { [weak self] _ in
            Task { @MainActor in
                guard let self else { return }
                let fp = (MoonTvMemoryMonitor.footprintBytes() ?? -(1 << 20)) >> 20
                #if os(tvOS)
                let box = MoonTvMemoryMonitor.boxFragment(MoonTvMemoryMonitor.boxMemory())
                let thermal = MoonTvMemoryMonitor.thermalWord(ProcessInfo.processInfo.thermalState)
                #else
                // The iOS twin of the monitor reads neither (the grid is an Apple TV feature).
                let box = "boxAvailMB=-"
                let thermal = "\(ProcessInfo.processInfo.thermalState.rawValue)"
                #endif
                let list = self.slots.keys.sorted().map {
                    "g\($0):\(self.slots[$0]!.engine.videoRoute.rawValue)"
                }
                MoonTvLog.probe(
                    "MTV-GRID mem slots=\(self.slots.count) [\(list.joined(separator: " "))] footprintMB=\(fp) \(box) thermal=\(thermal)")
            }
        }
    }
}

@MainActor
final class AppleTvGridViewFactory: NSObject, FlutterPlatformViewFactory {
    private weak var channel: AppleTvGridChannel?
    init(channel: AppleTvGridChannel) {
        self.channel = channel
        super.init()
    }
    func create(
        withFrame frame: CGRect, viewIdentifier viewId: Int64, arguments args: Any?
    ) -> FlutterPlatformView {
        AppleTvGridPlatformView(frame: frame, viewId: viewId, container: channel?.container ?? UIView())
    }
}

/// Hosts the grid's container while Flutter shows the grid.
@MainActor
final class AppleTvGridPlatformView: NSObject, FlutterPlatformView {
    private let wrapper: UIView
    private let container: UIView
    private let viewId: Int64

    init(frame: CGRect, viewId: Int64, container: UIView) {
        wrapper = UIView(frame: frame)
        wrapper.backgroundColor = .clear
        wrapper.isOpaque = false
        wrapper.isUserInteractionEnabled = false
        self.container = container
        self.viewId = viewId
        super.init()
        container.removeFromSuperview()
        container.frame = wrapper.bounds
        container.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        wrapper.addSubview(container)
        MoonTvLog.probe("MTV-GRID platform view created id=\(viewId) frame=\(NSCoder.string(for: frame))")
    }

    nonisolated func view() -> UIView {
        MainActor.assumeIsolated { wrapper }
    }

    deinit {
        MainActor.assumeIsolated {
            if container.superview === wrapper { container.removeFromSuperview() }
            MoonTvLog.probe("MTV-GRID platform view disposed id=\(viewId)")
        }
    }
}

// MARK: - DIAGNOSTIC ONLY: up to three more engines, no grid UI (multi-picture Phase 0)

#if MOONTV_DIAG_GRID
/// NEVER IN A RELEASE. Compiled only into a diagnostic profile build: build-tvos.sh adds
/// MOONTV_DIAG_GRID to the Swift conditions on the same profile line that carries the test remote,
/// and proves its absence from every other binary (the "moonfin/diag_grid" string). Its only caller
/// is the test remote's `/grid` endpoint (lib/util/debug_grid.dart).
///
/// What it is for (the server scripts the design notes, section 11, Phase 0):
/// measuring what each extra moving picture costs the Apple TV before any grid is designed around
/// a guess. It duplicates the small picture's engine (`AppleTvSecondPictureChannel`: its own
/// `AetherEngine`, display criteria suppressed, no rewind ring, `standard` live join, frame-rate
/// deinterlace, silent) into numbered slots 1 to 3, each drawn straight into the window at a fixed
/// quarter of the screen over the big picture: no Flutter platform view, no focus, no controls.
/// Dart owns each slot's stream (a lease handle); this owns the engines.
///
/// Lines: `MTV-GRID ... pic=g<slot>` every 2 s per slot (the small picture's heartbeat fields),
/// and one `MTV-GRID mem` line every 10 s with the process and box memory and the thermal state.
@MainActor
final class AppleTvDiagGridChannel: NSObject {
    static let channelName = "moonfin/diag_grid"

    private final class Slot {
        let index: Int
        let engine: AetherEngine
        let renderView = AetherPlayerView()
        let container: UIView
        var heartbeat: Timer?
        var loadTask: Task<Void, Never>?
        var firstFrameSink: AnyCancellable?
        var lastFrames = 0
        let openedAt = CACurrentMediaTime()
        let label: String
        init(index: Int, engine: AetherEngine, frame: CGRect, label: String) {
            self.index = index
            self.engine = engine
            self.label = label
            container = UIView(frame: frame)
            container.backgroundColor = .black
            container.isUserInteractionEnabled = false
            container.accessibilityIgnoresInvertColors = true
            renderView.frame = container.bounds
            renderView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
            container.addSubview(renderView)
        }
    }

    private let control: FlutterMethodChannel
    private var slots: [Int: Slot] = [:]
    private var memTimer: Timer?

    init(messenger: FlutterBinaryMessenger) {
        control = FlutterMethodChannel(name: Self.channelName, binaryMessenger: messenger)
        super.init()
        control.setMethodCallHandler { [weak self] call, result in
            Task { @MainActor in
                guard let self else { result(nil); return }
                self.handle(call, result: result)
            }
        }
        MoonTvLog.probe("MTV-GRID diagnostic grid channel registered (diagnostic build only)")
    }

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        let args = call.arguments as? [String: Any] ?? [:]
        let slot = (args["slot"] as? NSNumber)?.intValue ?? 0
        switch call.method {
        case "open":
            guard (1...3).contains(slot),
                  let s = args["url"] as? String, let url = URL(string: s) else {
                result("bad arguments")
                return
            }
            let headers = (args["headers"] as? [String: String]) ?? [:]
            let lowres = (args["lowres"] as? NSNumber)?.intValue ?? 0
            let label = (args["label"] as? String) ?? "-"
            let cushion = (args["liveStartupCushionSeconds"] as? NSNumber)?.doubleValue
            result(open(slot: slot, url: url, headers: headers, lowres: lowres, label: label,
                        liveStartupCushionSeconds: cushion))
        case "close":
            close(slot: slot, reason: "dart")
            result("closed \(slot)")
        case "closeAll":
            for index in Array(slots.keys) { close(slot: index, reason: "dart:all") }
            result("closed all")
        case "status":
            result(statusLine())
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    /// Slot 1 top right, 2 bottom left, 3 bottom right: a 2 x 2 with the big picture showing
    /// through the top-left quarter.
    private static func frame(for slot: Int, in bounds: CGRect) -> CGRect {
        let w = bounds.width / 2, h = bounds.height / 2
        switch slot {
        case 1: return CGRect(x: w, y: 0, width: w, height: h)
        case 2: return CGRect(x: 0, y: h, width: w, height: h)
        default: return CGRect(x: w, y: h, width: w, height: h)
        }
    }

    private static func window() -> UIWindow? {
        for scene in UIApplication.shared.connectedScenes {
            guard let ws = scene as? UIWindowScene else { continue }
            if let key = ws.keyWindow { return key }
            if let first = ws.windows.first { return first }
        }
        return nil
    }

    private func probe(_ line: String, slot: Int) {
        MoonTvLog.probe("MTV-GRID \(line) pic=g\(slot)")
    }

    private func open(slot index: Int, url: URL, headers: [String: String], lowres: Int, label: String,
                      liveStartupCushionSeconds: Double? = nil) -> String {
        close(slot: index, reason: "replaced")
        guard let window = Self.window() else { return "no window" }
        guard let engine = try? AetherEngine() else { return "engine init failed" }
        #if os(tvOS)   // the guard lives in tvos/Runner/MoonTvAudioSession.swift, not in the iOS target
        BackgroundSoundGuard.shared.watch(engine, tag: "g\(index)") { false }
        #endif
        let slot = Slot(index: index, engine: engine,
                        frame: Self.frame(for: index, in: window.bounds), label: label)
        window.addSubview(slot.container)
        slots[index] = slot
        engine.diagnosticsTag = "g\(index)"
        engine.volume = 0
        engine.bind(view: slot.renderView)
        slot.firstFrameSink = engine.$hasFirstFrameReadyForDisplay
            .removeDuplicates()
            .receive(on: DispatchQueue.main)
            .sink { [weak self, weak slot] ready in
                guard let self, let slot, ready, self.slots[index] === slot else { return }
                self.probe(String(format: "first frame t+%.2fs route=%@ channel=%@",
                                  CACurrentMediaTime() - slot.openedAt,
                                  slot.engine.videoRoute.rawValue, slot.label), slot: index)
            }
        var options = LoadOptions(
            suppressDisplayCriteria: true,
            httpHeaders: headers,
            matchContentEnabled: false,
            isLive: true,
            audioOnly: false,
            dvrWindowSeconds: nil,
            liveJoinProfile: .standard,
            nativeRemoteHLS: url.path.lowercased().hasSuffix(".m3u8"),
            autoplay: true,
            deinterlaceMode: .auto,
            deinterlaceFieldRate: .frame)
        options.softwareDecodeLowres = lowres
        // Round 10: the caller's startup cushion (the remote's cushion=8 for CALM! TV); nil keeps
        // the engine's own start.
        options.liveStartupCushionSeconds = liveStartupCushionSeconds
        slot.loadTask = Task { @MainActor [weak self, weak slot] in
            do {
                _ = try await engine.load(url: url, options: options)
                guard let self, let slot, self.slots[index] === slot else { return }
                engine.volume = 0
                engine.play()
                self.probe("playing state=\(engine.state)", slot: index)
            } catch {
                guard let self, self.slots[index] != nil else { return }
                self.probe("load failed: \(error)", slot: index)
            }
        }
        slot.lastFrames = engine.softwareHostFramesEnqueued
        slot.heartbeat = Timer.scheduledTimer(withTimeInterval: 2.0, repeats: true) { [weak self, weak slot] _ in
            Task { @MainActor in
                guard let self, let slot, self.slots[index] === slot else { return }
                let enq = slot.engine.softwareHostFramesEnqueued
                let delta = enq - slot.lastFrames
                slot.lastFrames = enq
                self.probe(String(
                    format: "heartbeat t+%.0fs state=%@ route=%@ firstFrame=%d swRouteFrames=%d (+%d/2s) lowres=%d channel=%@",
                    CACurrentMediaTime() - slot.openedAt, "\(slot.engine.state)",
                    slot.engine.videoRoute.rawValue,
                    slot.engine.hasFirstFrameReadyForDisplay ? 1 : 0, enq, delta, lowres, slot.label),
                    slot: index)
            }
        }
        startMemTimer()
        probe("open lowres=\(lowres) nativeHLS=\(options.nativeRemoteHLS ? 1 : 0) channel=\(label) slots=\(slots.count)", slot: index)
        return "ok slot \(index)"
    }

    private func close(slot index: Int, reason: String) {
        guard let slot = slots.removeValue(forKey: index) else { return }
        slot.heartbeat?.invalidate()
        slot.loadTask?.cancel()
        slot.firstFrameSink = nil
        slot.engine.volume = 0
        slot.engine.stop(resetDisplayCriteria: false, finalTeardown: false)
        slot.engine.unbind(view: slot.renderView)
        slot.container.removeFromSuperview()
        probe(String(format: "closed after %.1fs reason=%@ slots=%d",
                     CACurrentMediaTime() - slot.openedAt, reason, slots.count), slot: index)
        if slots.isEmpty { memTimer?.invalidate(); memTimer = nil }
    }

    private func startMemTimer() {
        // The timer only writes a probe line, and a release build writes none:
        // no timer there, like the heartbeats above.
        guard memTimer == nil, MoonTvLog.probesEnabled else { return }
        memTimer = Timer.scheduledTimer(withTimeInterval: 10.0, repeats: true) { [weak self] _ in
            Task { @MainActor in
                guard let self else { return }
                MoonTvLog.probe("MTV-GRID mem \(self.statusLine())")
            }
        }
    }

    private func statusLine() -> String {
        let fp = (MoonTvMemoryMonitor.footprintBytes() ?? -(1 << 20)) >> 20
        let avail = MoonTvMemoryMonitor.availableBytes() >> 20
        let box = MoonTvMemoryMonitor.boxFragment(MoonTvMemoryMonitor.boxMemory())
        let thermal = MoonTvMemoryMonitor.thermalWord(ProcessInfo.processInfo.thermalState)
        let list = slots.keys.sorted().map { "g\($0)=\(slots[$0]!.label):\(slots[$0]!.engine.videoRoute.rawValue)" }
        return "slots=\(slots.count) [\(list.joined(separator: " "))] footprintMB=\(fp) availMB=\(avail) \(box) thermal=\(thermal)"
    }
}
#endif // MOONTV_DIAG_GRID
#endif // !os(macOS)
