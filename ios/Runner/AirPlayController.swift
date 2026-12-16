import AVFoundation
import AVKit
import Flutter
import MediaPlayer
import Network
import UIKit

final class AirPlayController {
    /// Which interface is Wi-Fi right now, for the relay (round 19). Apple
    /// TN3179, "Identify the Wi-Fi interface correctly": never assume en0;
    /// a path monitor that requires Wi-Fi names the interface itself.
    private let wifiMonitor = NWPathMonitor(requiredInterfaceType: .wifi)
    private let wifiQueue = DispatchQueue(label: "moontv.airplay.wifi")

    /// The Wi-Fi interface's name and IPv4 address, or nil when the system
    /// has no Wi-Fi path (Wi-Fi off, cellular only). A VPN's utun and the
    /// peer-to-peer radio are never Wi-Fi here, so neither is ever answered.
    func relayInterface() -> [String: Any]? {
        let path = wifiMonitor.currentPath
        guard path.status == .satisfied,
              let iface = path.availableInterfaces.first(where: { $0.type == .wifi }) else {
            emitProbe("relayInterface", "none status=\(path.status)")
            return nil
        }
        let address = Self.ipv4Address(ofInterfaceNamed: iface.name)
        emitProbe("relayInterface", "name=\(iface.name) hasAddress=\(address != nil)")
        var out: [String: Any] = ["name": iface.name]
        if let address { out["address"] = address }
        return out
    }

    private static func ipv4Address(ofInterfaceNamed name: String) -> String? {
        var list: UnsafeMutablePointer<ifaddrs>?
        guard getifaddrs(&list) == 0 else { return nil }
        defer { freeifaddrs(list) }
        var cursor = list
        while let entry = cursor {
            let ifa = entry.pointee
            cursor = ifa.ifa_next
            guard let addr = ifa.ifa_addr, addr.pointee.sa_family == UInt8(AF_INET),
                  String(cString: ifa.ifa_name) == name else { continue }
            var host = [CChar](repeating: 0, count: Int(NI_MAXHOST))
            if getnameinfo(addr, socklen_t(addr.pointee.sa_len), &host, socklen_t(host.count),
                           nil, 0, NI_NUMERICHOST) == 0 {
                return String(cString: host)
            }
        }
        return nil
    }

    private var eventSink: FlutterEventSink?
    private(set) var isActive = false
    private var playbackState = "idle"
    private var latestPositionTicks: Int64 = 0

    private var avPlayer: AVPlayer?
    private var playerViewController: AVPlayerViewController?
    private var avPlayerTimeObserver: Any?
    private var externalPlaybackObserver: NSKeyValueObservation?
    private var playerItemStatusObserver: NSKeyValueObservation?
    private var playerItemFailedObserver: NSObjectProtocol?
    /// True while this controller activated the shared session for a cast,
    /// so `stop()` can hand it back (audit 2026-10-11 B-7).
    private var activatedAudioSession = false
    private var currentStreamURL: URL?
    private var hasRetriedCurrentStream = false
    private var streamStartPositionSeconds: Double = 0
    private var pendingTitle: String = ""
    private var pendingPositionSeconds: Double = 0
    private var remoteCommandTargets: [(MPRemoteCommand, Any)] = []
    private var routePickerView: AVRoutePickerView?
    private var pendingRoutePickerRequest = false
    /// Set when the viewer closes the sheet of the player's own AirPlay
    /// button (AirPlayRouteButtonView): until then, a route that turns out to
    /// be AirPlay is reported to Flutter as `routePicked` so the item is
    /// handed to the system player on it. The route can land a moment after
    /// the sheet closes, hence a deadline rather than one look.
    private var pickedRouteDeadline: Date?

    init() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleRouteChange(_:)),
            name: AVAudioSession.routeChangeNotification,
            object: nil
        )
        refreshRouteStatus()
        wifiMonitor.start(queue: wifiQueue)
    }

    deinit {
        wifiMonitor.cancel()
        stopNativePlayer()
        NotificationCenter.default.removeObserver(self)
        teardownRemoteCommands()
    }

    // MARK: - Native AirPlay playback (detail-screen cast)

    func presentPlayerForAirPlay(
        urlString: String,
        title: String,
        subtitle: String = "",
        description: String = "",
        positionSeconds: Double,
        from presenter: UIViewController
    ) {
        pendingTitle = title
        pendingSubtitle = subtitle
        pendingDescription = description
        pendingArtwork = nil
        pendingPositionSeconds = positionSeconds

        // Take over the system transport controls only while casting.
        setupRemoteCommands()

        guard let url = URL(string: urlString) else { return }

        stopNativePlayer()
        currentStreamURL = url
        hasRetriedCurrentStream = false
        streamStartPositionSeconds = positionSeconds

        emitProbe("present", "host=\(url.host ?? "-") scheme=\(url.scheme ?? "-") "
            + "position=\(Int(positionSeconds))s presenter=\(type(of: presenter)) "
            + "route=\(routeSummary())")
        do {
            // Long-form video: this app's AirPlay is a video route, which is
            // what the picker's TV list and external playback are for (Apple,
            // AVAudioSession.RouteSharingPolicy.longFormVideo).
            try AVAudioSession.sharedInstance().setCategory(
                .playback, mode: .moviePlayback, policy: .longFormVideo)
            try AVAudioSession.sharedInstance().setActive(true)
            activatedAudioSession = true
        } catch {
            let nsError = error as NSError
            emitProbe("audioSession", "failed \(nsError.domain)/\(nsError.code)")
        }

        let playerItem = AVPlayerItem(url: url)
        playerItem.externalMetadata = showMetadata()
        let player = AVPlayer(playerItem: playerItem)
        player.allowsExternalPlayback = true
        player.usesExternalPlaybackWhileExternalScreenIsActive = true
        avPlayer = player
        attachPlayerItemDebugObservers(playerItem)

        let pvc = AVPlayerViewController()
        pvc.player = player
        pvc.allowsPictureInPicturePlayback = false
        pvc.modalPresentationStyle = .fullScreen
        // Now Playing (Lock Screen, Control Center) is this controller's:
        // the show's words and picture with the position, one writer.
        pvc.updatesNowPlayingInfoCenter = false
        playerViewController = pvc

        externalPlaybackObserver = player.observe(\.isExternalPlaybackActive, options: [.new]) { [weak self] player, _ in
            guard let self else { return }
            DispatchQueue.main.async {
                self.emitProbe("externalPlayback", "active=\(player.isExternalPlaybackActive) "
                    + "rate=\(player.rate) route=\(self.routeSummary())")
                if player.isExternalPlaybackActive {
                    self.onVideoAirPlayActivated()
                } else {
                    self.onVideoAirPlayDeactivated()
                }
            }
        }

        avPlayerTimeObserver = player.addPeriodicTimeObserver(
            forInterval: CMTime(seconds: 1, preferredTimescale: 600),
            queue: .main
        ) { [weak self] time in
            guard let self, self.avPlayer != nil else { return }
            // An invalid or indefinite time is not a number, and `Int64(_:)`
            // of that traps.
            guard time.seconds.isFinite else { return }
            let absoluteSeconds = time.seconds + self.streamStartPositionSeconds
            self.latestPositionTicks = Int64(absoluteSeconds * 10_000_000)
            if self.isActive {
                self.emitCurrentPlaybackEvent(force: false)
            }
        }

        var presented = false
        presenter.present(pvc, animated: true) { [weak self, weak player] in
            presented = true
            self?.emitProbe("presented", "playing rate=\(player?.rate ?? -1) "
                + "status=\(player?.currentItem?.status.rawValue ?? -1)")
            player?.play()
            guard let self, self.pendingRoutePickerRequest else { return }
            self.pendingRoutePickerRequest = false
            self.openRoutePicker(in: pvc)
        }
        // A presentation UIKit refuses (another presentation in flight, the
        // presenter off screen) never calls its completion, and the player
        // then never started: play anyway, and say so.
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) { [weak self, weak player, weak pvc] in
            guard let self, !presented, let player, self.avPlayer === player else { return }
            self.emitProbe("presentTimeout", "no completion in 2 s; "
                + "presented=\(pvc?.presentingViewController != nil) playing anyway")
            player.play()
        }
        // Actually playing on the route within the deadline, or the film
        // comes back to the phone with a word about it.
        DispatchQueue.main.asyncAfter(deadline: .now() + Self.startDeadlineSeconds) { [weak self, weak player] in
            guard let self, let player, self.avPlayer === player else { return }
            let playing = player.rate > 0 && player.currentItem?.status == .readyToPlay
            if !playing { self.handOffDidNotStart(player) }
        }
    }

    /// The current audio route's output port types, for the probes
    /// ("airPlay", "speaker"); nothing of the viewer's.
    private func routeSummary() -> String {
        AVAudioSession.sharedInstance().currentRoute.outputs
            .map { $0.portType.rawValue }
            .joined(separator: ",")
    }

    /// One `probe` event per step of a hand-off, logged by the Dart side
    /// into the diagnostic report as `MTV-AIRPLAY <step> <detail>`, in every
    /// build: the OS log is not in a report, and a release build keeps no
    /// Dart probes. The detail never carries a URL's query or a title.
    private func emitProbe(_ step: String, _ detail: String) {
        eventSink?([
            "kind": "airPlay",
            "state": "probe",
            "step": step,
            "detail": detail,
        ])
    }

    /// Opens the system AirPlay device sheet so the user picks the TV right
    /// away instead of hunting for the AirPlay glyph in the player's transport
    /// bar. The request can arrive while the player is still animating in, so
    /// it waits for the presentation to finish in that case.
    func presentRoutePicker() {
        // The route was already chosen with the player's AirPlay button (or
        // in Control Center): AVPlayer plays on it without asking again.
        if detectAirPlay() {
            pendingRoutePickerRequest = false
            return
        }
        guard let pvc = playerViewController else { return }
        guard pvc.viewIfLoaded?.window != nil else {
            pendingRoutePickerRequest = true
            return
        }
        openRoutePicker(in: pvc)
    }

    /// There is no API to open the picker directly, so host an
    /// `AVRoutePickerView` and tap its button. It has to be in the hierarchy
    /// and visible to work, hence the near transparent single point frame.
    private func openRoutePicker(in host: UIViewController) {
        let picker = routePickerView ?? AVRoutePickerView(
            frame: CGRect(x: 0, y: 0, width: 1, height: 1))
        picker.alpha = 0.02
        if picker.superview !== host.view {
            picker.removeFromSuperview()
            host.view.addSubview(picker)
        }
        routePickerView = picker
        picker.subviews.compactMap { $0 as? UIButton }.first?
            .sendActions(for: .touchUpInside)
    }

    private func onVideoAirPlayActivated() {
        guard !isActive else { return }
        isActive = true
        playbackState = "playing"

        var nowPlayingInfo: [String: Any] = [
            MPMediaItemPropertyTitle: pendingTitle,
            MPNowPlayingInfoPropertyPlaybackRate: 1.0,
            MPNowPlayingInfoPropertyElapsedPlaybackTime: pendingPositionSeconds,
            MPNowPlayingInfoPropertyMediaType: MPNowPlayingInfoMediaType.video.rawValue,
        ]
        if !pendingSubtitle.isEmpty { nowPlayingInfo[MPMediaItemPropertyArtist] = pendingSubtitle }
        if let artwork = pendingArtwork {
            nowPlayingInfo[MPMediaItemPropertyArtwork] = MPMediaItemArtwork(boundsSize: artwork.size) { _ in artwork }
        }
        MPNowPlayingInfoCenter.default().nowPlayingInfo = nowPlayingInfo
        pendingPositionSeconds = 0

        emitEvent(state: "connected")
        emitCurrentPlaybackEvent(force: true)
    }

    // MARK: - What the phone's player shows while the Apple TV plays

    /// The line under the title (S1:E3 and the episode, the year, the
    /// channel) and a few words about the show, from Dart
    /// (airplay_now_playing.dart). the owner 2026-11-07: the hand-off worked but
    /// the phone's player "just says Moon TV with no picture".
    private var pendingSubtitle: String = ""
    private var pendingDescription: String = ""
    private var pendingArtwork: UIImage?

    /// AVPlayerViewController shows a player item's external metadata while
    /// the picture is elsewhere (Apple, AVPlayerItem.externalMetadata:
    /// "AVPlayerViewController supports displaying the following metadata
    /// identifiers: commonKeyTitle, iTunesMetadataTrackSubTitle,
    /// commonIdentifierArtwork, commonKeyDescription, ...").
    private func showMetadata() -> [AVMetadataItem] {
        var items: [AVMetadataItem] = []
        func add(_ identifier: AVMetadataIdentifier, _ value: NSCopying & NSObjectProtocol) {
            let item = AVMutableMetadataItem()
            item.identifier = identifier
            item.value = value
            item.extendedLanguageTag = "und"
            items.append(item)
        }
        if !pendingTitle.isEmpty { add(.commonIdentifierTitle, pendingTitle as NSString) }
        if !pendingSubtitle.isEmpty { add(.iTunesMetadataTrackSubTitle, pendingSubtitle as NSString) }
        if !pendingDescription.isEmpty { add(.commonIdentifierDescription, pendingDescription as NSString) }
        if let artwork = pendingArtwork, let data = artwork.jpegData(compressionQuality: 0.9) {
            add(.commonIdentifierArtwork, data as NSData)
        }
        return items
    }

    /// The show's picture, fetched by Dart through the app's own
    /// connection, after the player is up: onto the item and Now Playing.
    /// Dropped when no hand-off is in play (it ended before the picture
    /// came) or the bytes are not an image.
    func setArtwork(_ data: Data) {
        guard let player = avPlayer, let image = UIImage(data: data) else {
            emitProbe("artwork", "dropped bytes=\(data.count) player=\(avPlayer != nil)")
            return
        }
        pendingArtwork = image
        player.currentItem?.externalMetadata = showMetadata()
        if isActive {
            var info = MPNowPlayingInfoCenter.default().nowPlayingInfo ?? [:]
            info[MPMediaItemPropertyArtwork] = MPMediaItemArtwork(boundsSize: image.size) { _ in image }
            MPNowPlayingInfoCenter.default().nowPlayingInfo = info
        }
        emitProbe("artwork", "set \(Int(image.size.width))x\(Int(image.size.height)) bytes=\(data.count)")
    }

    private func onVideoAirPlayDeactivated() {
        guard isActive else { return }
        isActive = false
        emitEvent(state: "disconnected")
    }

    private func stopNativePlayer() {
        if let observer = playerItemFailedObserver {
            NotificationCenter.default.removeObserver(observer)
            playerItemFailedObserver = nil
        }
        playerItemStatusObserver?.invalidate()
        playerItemStatusObserver = nil
        externalPlaybackObserver?.invalidate()
        externalPlaybackObserver = nil
        if let observer = avPlayerTimeObserver {
            avPlayer?.removeTimeObserver(observer)
            avPlayerTimeObserver = nil
        }
        avPlayer?.pause()
        avPlayer = nil
        if let pvc = playerViewController {
            pvc.player = nil
            if pvc.presentingViewController != nil {
                pvc.dismiss(animated: true)
            }
            playerViewController = nil
        }
        routePickerView?.removeFromSuperview()
        routePickerView = nil
        pendingRoutePickerRequest = false
        currentStreamURL = nil
        hasRetriedCurrentStream = false
        streamStartPositionSeconds = 0
        pendingArtwork = nil
    }

    private func attachPlayerItemDebugObservers(_ playerItem: AVPlayerItem) {
        // Remove and invalidate the previous pair first: the retry path used
        // to overwrite both tokens, leaking the failed-item observer of the
        // item being replaced (audit 2026-10-11 B-6).
        if let observer = playerItemFailedObserver {
            NotificationCenter.default.removeObserver(observer)
            playerItemFailedObserver = nil
        }
        playerItemStatusObserver?.invalidate()
        playerItemStatusObserver = nil
        playerItemFailedObserver = NotificationCenter.default.addObserver(
            forName: .AVPlayerItemFailedToPlayToEndTime,
            object: playerItem,
            queue: .main
        ) { [weak self] notification in
            let err = notification.userInfo?[AVPlayerItemFailedToPlayToEndTimeErrorKey] as? NSError
            self?.emitProbe("itemFailedToEnd", "\(err?.domain ?? "-")/\(err?.code ?? 0)")
            self?.retryCurrentStreamOnceIfNeeded()
        }

        playerItemStatusObserver = playerItem.observe(\.status, options: [.new]) { [weak self] item, _ in
            // Key-value observing answers on whichever thread made the change.
            DispatchQueue.main.async {
                let err = item.error as NSError?
                self?.emitProbe("itemStatus", "\(item.status.rawValue) "
                    + "\(err.map { "\($0.domain)/\($0.code)" } ?? "ok") "
                    + "external=\(self?.avPlayer?.isExternalPlaybackActive ?? false)")
                if item.status == .failed {
                    self?.retryCurrentStreamOnceIfNeeded()
                }
            }
        }
    }

    private func retryCurrentStreamOnceIfNeeded() {
        guard !hasRetriedCurrentStream else { return }
        guard let player = avPlayer, let url = currentStreamURL else { return }
        hasRetriedCurrentStream = true
        streamStartPositionSeconds = 0

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self, weak player] in
            guard let self, let player else { return }
            let retryURL = self.urlWithoutStartTimeTicks(url)
            let retryItem = AVPlayerItem(url: retryURL)
            retryItem.externalMetadata = self.showMetadata()
            self.attachPlayerItemDebugObservers(retryItem)
            player.replaceCurrentItem(with: retryItem)
            player.play()
        }
    }

    private func urlWithoutStartTimeTicks(_ url: URL) -> URL {
        guard var components = URLComponents(url: url, resolvingAgainstBaseURL: false),
              let items = components.queryItems, !items.isEmpty else {
            return url
        }

        let filtered = items.filter { $0.name.caseInsensitiveCompare("StartTimeTicks") != .orderedSame }
        guard filtered.count != items.count else { return url }
        components.queryItems = filtered
        return components.url ?? url
    }

    func setEventSink(_ sink: FlutterEventSink?) {
        eventSink = sink
        guard sink != nil else { return }
        emitEvent(state: isActive ? "connected" : "disconnected")
        emitCurrentPlaybackEvent(force: true)
    }

    // MARK: - Transport control (called from Flutter method channel)

    func pause() {
        avPlayer?.pause()
        updateNowPlayingRate(0.0)
        playbackState = "paused"
        emitCurrentPlaybackEvent(force: true)
    }

    func play() {
        avPlayer?.play()
        updateNowPlayingRate(1.0)
        playbackState = "playing"
        emitCurrentPlaybackEvent(force: true)
    }

    func seek(positionTicks: Int64) {
        latestPositionTicks = max(0, positionTicks)
        if let player = avPlayer {
            let seconds = Double(max(0, positionTicks)) / 10_000_000.0
            player.seek(to: CMTime(seconds: seconds, preferredTimescale: 600))
        }
        updateNowPlayingElapsed(positionTicks)
        emitCurrentPlaybackEvent(force: true)
    }

    func updatePlaybackState(isPlaying: Bool, isBuffering: Bool, positionTicks: Int64) {
        if avPlayer != nil {
            stopNativePlayer()
        }
        latestPositionTicks = max(0, positionTicks)
        if isBuffering {
            playbackState = "buffering"
        } else if isPlaying {
            playbackState = "playing"
        } else {
            playbackState = "paused"
        }

        updateNowPlayingElapsed(latestPositionTicks)
        updateNowPlayingRate(isPlaying && !isBuffering ? 1.0 : 0.0)
        emitCurrentPlaybackEvent(force: false)
    }

    func stop() {
        // The route may still be AirPlay: no new hand-off until it changes.
        if detectAirPlay() { holdOff = true }
        stopNativePlayer()
        teardownRemoteCommands()
        MPNowPlayingInfoCenter.default().nowPlayingInfo = nil
        // Hand the session back when the cast ends, so audio this cast
        // interrupted can resume; only when this controller activated it
        // (audit 2026-10-11 B-7). Off main: setActive(false) is an XPC round
        // trip (the engine measured about half a second on an Atmos route).
        if activatedAudioSession {
            activatedAudioSession = false
            DispatchQueue.global(qos: .userInitiated).async {
                try? AVAudioSession.sharedInstance().setActive(
                    false, options: .notifyOthersOnDeactivation)
            }
        }
        if isActive {
            isActive = false
            emitEvent(state: "disconnected")
        }
        playbackState = "idle"
        latestPositionTicks = 0
        emitCurrentPlaybackEvent(force: true)
    }

    // MARK: - Private

    private func detectAirPlay() -> Bool {
        return AVAudioSession.sharedInstance().currentRoute.outputs.contains {
            $0.portType == .airPlay
        }
    }

    private func refreshRouteStatus() {
        let nextActive = detectAirPlay()
        let wasActive = isActive

        guard avPlayer == nil else { return }

        isActive = nextActive
        guard wasActive != isActive else { return }

        DispatchQueue.main.async {
            self.emitEvent(state: self.isActive ? "connected" : "disconnected")
            self.emitCurrentPlaybackEvent(force: true)
        }
    }

    @objc private func handleRouteChange(_ notification: Notification) {
        let reason = (notification.userInfo?[AVAudioSessionRouteChangeReasonKey] as? NSNumber)?.uintValue ?? 0
        // The system posts this off the main thread. Everything below reads
        // and writes state the main thread owns and sends on the Flutter
        // event sink, which must only be used there (Fable review
        // 2026-11-29, N-L5).
        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            self.emitProbe("routeChange", "reason=\(reason) route=\(self.routeSummary()) "
                + "handOffPlayer=\(self.avPlayer != nil) armed=\(self.pickedRouteDeadline != nil) "
                + "wanted=\(self.handOffWanted) holdOff=\(self.holdOff)")
            if !self.detectAirPlay() { self.holdOff = false }
            self.refreshRouteStatus()
            self.reportPickedRouteIfAirPlay()
        }
    }

    // MARK: - The player's AirPlay button (HIG audit 2026-10-05, H25)

    /// Whether a video screen of the app is up and wants the picture handed
    /// over the moment the route becomes an Apple TV, from the button's
    /// sheet or from Control Center alike. Set by Flutter
    /// (`setAirPlayHandOffWanted`) as its player screens come and go.
    ///
    /// the owner 2026-11-07 07:54 local time: he picked the Apple TV in the sheet at
    /// :41 (routeChange reason=8, AirPlay) and the sheet stayed open until
    /// :54; the hand-off was armed only when the sheet CLOSED, so for those
    /// thirteen seconds the engine's own sound went to the television alone
    /// and the picture stayed on the phone ("first press only sends audio").
    private var handOffWanted = false

    func setHandOffWanted(_ wanted: Bool) {
        handOffWanted = wanted
        emitProbe("handOffWanted", "\(wanted) route=\(routeSummary())")
        if wanted { reportPickedRouteIfAirPlay() }
    }

    /// The sheet of an AirPlayRouteButtonView is opening: armed from here,
    /// so a route picked inside it is acted on at once.
    func routeButtonWillBeginPresentingRoutes() {
        pickedRouteDeadline = Date().addingTimeInterval(10 * 60)
        emitProbe("sheetOpened", "route=\(routeSummary()) handOffPlayer=\(avPlayer != nil)")
    }

    /// The sheet of an AirPlayRouteButtonView closed.
    func routeButtonDidEndPresentingRoutes() {
        // Thirty seconds: an Apple TV can take a good few seconds to connect
        // after the sheet closes, and the five of the first cut could miss it.
        pickedRouteDeadline = Date().addingTimeInterval(30)
        emitProbe("sheetClosed", "route=\(routeSummary()) handOffPlayer=\(avPlayer != nil)")
        reportPickedRouteIfAirPlay()
    }

    private func reportPickedRouteIfAirPlay() {
        var armed = handOffWanted
        if let deadline = pickedRouteDeadline {
            if Date() < deadline {
                armed = true
            } else {
                pickedRouteDeadline = nil
            }
        }
        guard armed, !holdOff else { return }
        // A hand-off already playing on the route needs nothing more.
        guard avPlayer == nil, detectAirPlay() else { return }
        pickedRouteDeadline = nil
        emitProbe("routePicked", "route=\(routeSummary())")
        emitEvent(state: "routePicked")
    }

    /// True after a hand-off ended on a route that is still AirPlay (the
    /// viewer closed the system player, or it never started): no new
    /// hand-off until the route leaves AirPlay, or the loop would be instant.
    private var holdOff = false

    /// Seconds the system player gets to be actually playing on the route.
    /// Jellyfin opens an HLS transcode in a few seconds and the Apple TV
    /// fetches its first segments in a few more; twenty is twice that.
    static let startDeadlineSeconds: TimeInterval = 20

    /// The player presented for the route never got going (the owner 2026-11-07:
    /// rate 0, item status 0, for seventy seconds, nothing said): say so,
    /// take the system player down and hand the film back to the phone at
    /// its place (`handOffFailed` carries it).
    private func handOffDidNotStart(_ player: AVPlayer) {
        guard avPlayer === player else { return }
        let item = player.currentItem
        let err = item?.error as NSError?
        emitProbe("handOffTimeout", "rate=\(player.rate) status=\(item?.status.rawValue ?? -1) "
            + "external=\(player.isExternalPlaybackActive) "
            + "error=\(err.map { "\($0.domain)/\($0.code)" } ?? "none") route=\(routeSummary())")
        let ticks = Int64(streamStartPositionSeconds * 10_000_000)
        holdOff = true
        stop()
        emitEvent(state: "handOffFailed", positionTicks: ticks)
    }

    private func setupRemoteCommands() {
        guard remoteCommandTargets.isEmpty else { return }
        let cc = MPRemoteCommandCenter.shared()

        cc.playCommand.isEnabled = true
        let playToken = cc.playCommand.addTarget { [weak self] _ in
            self?.playbackState = "playing"
            self?.emitEvent(state: "command", command: "play")
            return .success
        }
        remoteCommandTargets.append((cc.playCommand, playToken))

        cc.pauseCommand.isEnabled = true
        let pauseToken = cc.pauseCommand.addTarget { [weak self] _ in
            self?.playbackState = "paused"
            self?.emitEvent(state: "command", command: "pause")
            return .success
        }
        remoteCommandTargets.append((cc.pauseCommand, pauseToken))

        cc.changePlaybackPositionCommand.isEnabled = true
        let seekToken = cc.changePlaybackPositionCommand.addTarget { [weak self] event in
            guard let posEvent = event as? MPChangePlaybackPositionCommandEvent else {
                return .commandFailed
            }
            let ticks = Int64(posEvent.positionTime * 10_000_000)
            self?.emitEvent(state: "command", command: "seek", positionTicks: ticks)
            return .success
        }
        remoteCommandTargets.append((cc.changePlaybackPositionCommand, seekToken))
    }

    private func teardownRemoteCommands() {
        for (command, token) in remoteCommandTargets {
            command.removeTarget(token)
        }
        remoteCommandTargets.removeAll()
    }

    private func emitCurrentPlaybackEvent(force: Bool) {
        guard isActive || force else { return }
        emitEvent(state: playbackState, positionTicks: latestPositionTicks)
    }

    private func updateNowPlayingRate(_ rate: Double) {
        var info = MPNowPlayingInfoCenter.default().nowPlayingInfo ?? [:]
        info[MPNowPlayingInfoPropertyPlaybackRate] = rate
        MPNowPlayingInfoCenter.default().nowPlayingInfo = info
    }

    private func updateNowPlayingElapsed(_ positionTicks: Int64) {
        let seconds = Double(max(0, positionTicks)) / 10_000_000.0
        var info = MPNowPlayingInfoCenter.default().nowPlayingInfo ?? [:]
        info[MPNowPlayingInfoPropertyElapsedPlaybackTime] = seconds
        MPNowPlayingInfoCenter.default().nowPlayingInfo = info
    }

    private func emitEvent(state: String, command: String? = nil, positionTicks: Int64? = nil) {
        var event: [String: Any] = [
            "kind": "airPlay",
            "state": state,
        ]
        if let command { event["command"] = command }
        if let positionTicks, positionTicks > 0 { event["positionTicks"] = positionTicks }
        eventSink?(event)
    }
}

// MARK: - The system AirPlay button as a Flutter platform view

/// Apple's own AirPlay button (`AVRoutePickerView`) for the films and
/// recordings player's control row on iPhone and iPad: the glyph, the active
/// tint, the VoiceOver name and the device sheet are the system's (HIG
/// AirPlay: "Don't use the AirPlay icon or name in custom buttons"). Dart side:
/// lib/ui/widgets/playback/airplay_route_button.dart, view type
/// `moonfin/airplay_route_button`, registered in AppDelegate.
final class AirPlayRouteButtonFactory: NSObject, FlutterPlatformViewFactory {
    static let viewType = "moonfin/airplay_route_button"

    private weak var controller: AirPlayController?

    init(controller: AirPlayController) {
        self.controller = controller
        super.init()
    }

    func create(
        withFrame frame: CGRect,
        viewIdentifier viewId: Int64,
        arguments args: Any?
    ) -> FlutterPlatformView {
        AirPlayRouteButtonView(frame: frame, controller: controller)
    }

    func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol {
        FlutterStandardMessageCodec.sharedInstance()
    }
}

final class AirPlayRouteButtonView: NSObject, FlutterPlatformView, AVRoutePickerViewDelegate {
    private let picker: AVRoutePickerView
    private weak var controller: AirPlayController?

    init(frame: CGRect, controller: AirPlayController?) {
        picker = AVRoutePickerView(frame: frame)
        self.controller = controller
        super.init()
        // Apple TVs first: this button is for sending the picture.
        picker.prioritizesVideoDevices = true
        picker.tintColor = .white
        picker.activeTintColor = .systemBlue
        picker.backgroundColor = .clear
        picker.delegate = self
    }

    func view() -> UIView { picker }

    func routePickerViewWillBeginPresentingRoutes(_ routePickerView: AVRoutePickerView) {
        controller?.routeButtonWillBeginPresentingRoutes()
    }

    func routePickerViewDidEndPresentingRoutes(_ routePickerView: AVRoutePickerView) {
        controller?.routeButtonDidEndPresentingRoutes()
    }
}
