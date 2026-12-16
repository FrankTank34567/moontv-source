import AVFoundation
import AVKit
import MediaPlayer
import UIKit

/// The one picture a CarPlay or HomeView viewer chose from the Live,
/// Recordings or Library tab, played in an `AVPlayer` on the phone without
/// presenting anything on the phone.
///
/// CarPlay draws no video of an app's own. When the chosen item's
/// `CPPlaybackConfiguration.preferredPresentation` is `.video`, "CarPlay will
/// automatically attempt to present as video when playback starts" (Apple,
/// Developer Forums thread 831710), in Apple's own player, and "Audio apps
/// that also provide video playback services in CarPlay must support AirPlay
/// video streaming" (CarPlay Developer Guide p.5). So this is an ordinary
/// `AVPlayer` with external playback allowed, the same shape as the phone's
/// AirPlay hand-off (AirPlayController.presentPlayerForAirPlay) minus the
/// phone's view controller. Where video is not available at that moment the
/// system plays the same item as sound and shows Now Playing (thread 838529).
///
/// Now Playing (metadata, position, rate) and the remote commands are this
/// player's while it plays, and handed back when it stops. The Dart side
/// (carplay_video_playback.dart) hears every state change through the
/// bridge, for the server's resume place and the live channel's close.
@available(iOS 14.0, *)
final class CarPlayVideoPlayer: NSObject {
  enum State: String {
    case playing, paused, progress, ended, failed, stopped
  }

  struct Item {
    let mediaId: String
    let url: URL
    let headers: [String: String]
    let title: String
    let subtitle: String
    let description: String
    let artUri: String?
    let startSeconds: Double
    let durationSeconds: Double?
    let live: Bool

    init?(mediaId: String, json: [String: Any]) {
      guard let raw = json["url"] as? String, let url = URL(string: raw) else { return nil }
      self.mediaId = mediaId
      self.url = url
      self.headers = json["headers"] as? [String: String] ?? [:]
      self.title = json["title"] as? String ?? ""
      self.subtitle = json["subtitle"] as? String ?? ""
      self.description = json["description"] as? String ?? ""
      self.artUri = json["artUri"] as? String
      self.startSeconds = (json["startSeconds"] as? NSNumber)?.doubleValue ?? 0
      self.durationSeconds = (json["durationSeconds"] as? NSNumber)?.doubleValue
      self.live = json["live"] as? Bool ?? false
    }
  }

  /// Seconds the player gets to be actually playing, as the AirPlay
  /// hand-off allows: a live channel converted on the server takes a few
  /// seconds to open and a few more for its first pieces.
  private static let startDeadlineSeconds: TimeInterval = 25
  private static let progressIntervalSeconds: Double = 10
  private static let skipSeconds: Double = 15

  /// Told every state change, with the position in seconds.
  var onStateChange: ((Item, State, Double) -> Void)?

  private(set) var current: Item?
  private var player: AVPlayer?
  private var statusObserver: NSKeyValueObservation?
  private var controlObserver: NSKeyValueObservation?
  private var timeObserver: Any?
  private var endObserver: NSObjectProtocol?
  private var failObserver: NSObjectProtocol?
  private var remoteTargets: [(MPRemoteCommand, Any)] = []
  private var didSeekToStart = false
  private var lastReported: State?
  private var artwork: UIImage?
  private var activatedSession = false

  var isPlaying: Bool { player?.timeControlStatus == .playing }

  var positionSeconds: Double {
    guard let time = player?.currentTime(), time.isValid, !time.isIndefinite else { return 0 }
    return max(0, time.seconds)
  }

  // MARK: - Start and stop

  func play(_ item: Item) {
    // The Dart side ended the last picture when it opened this one; telling
    // it again would end this one.
    stop(.stopped, notify: false)
    current = item
    didSeekToStart = item.startSeconds <= 0
    lastReported = nil
    artwork = nil

    do {
      // Long-form video, as the phone's own AirPlay hand-off: the route that
      // carries this picture to another screen is a video route (Apple,
      // AVAudioSession.RouteSharingPolicy.longFormVideo).
      try AVAudioSession.sharedInstance().setCategory(
        .playback, mode: .moviePlayback, policy: .longFormVideo)
      try AVAudioSession.sharedInstance().setActive(true)
      activatedSession = true
    } catch {
      NSLog("MTV-CARPLAY audio session not set: %@", (error as NSError).domain)
    }

    // The app's connection home asks for one header on its loopback
    // address; the tvOS preview player hands headers to AVURLAsset the same
    // way (AppleTvPreviewChannel.swift).
    let options: [String: Any]? = item.headers.isEmpty
      ? nil : ["AVURLAssetHTTPHeaderFieldsKey": item.headers]
    let asset = AVURLAsset(url: item.url, options: options)
    let playerItem = AVPlayerItem(asset: asset)
    playerItem.externalMetadata = metadata(for: item)
    let player = AVPlayer(playerItem: playerItem)
    player.allowsExternalPlayback = true
    player.usesExternalPlaybackWhileExternalScreenIsActive = true
    self.player = player

    statusObserver = playerItem.observe(\.status, options: [.new]) { [weak self] observed, _ in
      DispatchQueue.main.async { self?.itemStatusChanged(observed) }
    }
    controlObserver = player.observe(\.timeControlStatus, options: [.new]) { [weak self] observed, _ in
      DispatchQueue.main.async { self?.controlStatusChanged(observed) }
    }
    timeObserver = player.addPeriodicTimeObserver(
      forInterval: CMTime(seconds: Self.progressIntervalSeconds, preferredTimescale: 600),
      queue: .main
    ) { [weak self] _ in
      guard let self, let item = self.current, self.isPlaying else { return }
      self.updateNowPlayingTime()
      if !item.live { self.report(.progress, force: true) }
    }
    endObserver = NotificationCenter.default.addObserver(
      forName: .AVPlayerItemDidPlayToEndTime, object: playerItem, queue: .main
    ) { [weak self] _ in
      self?.stop(.ended)
    }
    failObserver = NotificationCenter.default.addObserver(
      forName: .AVPlayerItemFailedToPlayToEndTime, object: playerItem, queue: .main
    ) { [weak self] _ in
      self?.stop(.failed)
    }

    setUpRemoteCommands(live: item.live)
    publishNowPlaying()
    loadArtwork(for: item)
    player.play()

    let mediaId = item.mediaId
    DispatchQueue.main.asyncAfter(deadline: .now() + Self.startDeadlineSeconds) { [weak self] in
      guard let self, let now = self.current, now.mediaId == mediaId,
            self.lastReported == nil else { return }
      NSLog("MTV-CARPLAY picture did not start in %.0f s", Self.startDeadlineSeconds)
      self.stop(.failed)
    }
  }

  /// Ends the picture and tells the Dart side once, with [reason].
  func stop(_ reason: State, notify: Bool = true) {
    guard let item = current else { return }
    let position = positionSeconds
    current = nil
    statusObserver?.invalidate()
    statusObserver = nil
    controlObserver?.invalidate()
    controlObserver = nil
    if let timeObserver { player?.removeTimeObserver(timeObserver) }
    timeObserver = nil
    if let endObserver { NotificationCenter.default.removeObserver(endObserver) }
    endObserver = nil
    if let failObserver { NotificationCenter.default.removeObserver(failObserver) }
    failObserver = nil
    player?.pause()
    player?.replaceCurrentItem(with: nil)
    player = nil
    tearDownRemoteCommands()
    MPNowPlayingInfoCenter.default().nowPlayingInfo = nil
    // A picture replaced by the next keeps the session: handing it back off
    // the main thread could land after the next one took it.
    if activatedSession && notify {
      activatedSession = false
      // Off main: setActive(false) is an IPC round trip.
      DispatchQueue.global(qos: .userInitiated).async {
        try? AVAudioSession.sharedInstance().setActive(false, options: .notifyOthersOnDeactivation)
      }
    }
    if notify { onStateChange?(item, reason, position) }
  }

  // MARK: - Transport

  func pause() {
    player?.pause()
  }

  func resume() {
    player?.play()
  }

  func togglePlayPause() {
    if isPlaying { pause() } else { resume() }
  }

  func seek(to seconds: Double) {
    guard let player, current?.live == false else { return }
    player.seek(to: CMTime(seconds: max(0, seconds), preferredTimescale: 600)) { [weak self] _ in
      self?.updateNowPlayingTime()
    }
  }

  // MARK: - Observers

  private func itemStatusChanged(_ item: AVPlayerItem) {
    switch item.status {
    case .readyToPlay:
      if !didSeekToStart, let start = current?.startSeconds, start > 0 {
        didSeekToStart = true
        player?.seek(to: CMTime(seconds: start, preferredTimescale: 600),
                     toleranceBefore: .zero, toleranceAfter: .positiveInfinity)
      }
    case .failed:
      let err = item.error as NSError?
      NSLog("MTV-CARPLAY item failed %@/%ld", err?.domain ?? "-", err?.code ?? 0)
      stop(.failed)
    default:
      break
    }
  }

  private func controlStatusChanged(_ player: AVPlayer) {
    switch player.timeControlStatus {
    case .playing:
      report(.playing)
    case .paused:
      // Paused before it ever played is the start, not the viewer.
      if lastReported != nil { report(.paused) }
    default:
      break
    }
    updateNowPlayingTime()
  }

  private func report(_ state: State, force: Bool = false) {
    guard let item = current else { return }
    if !force && lastReported == state { return }
    if state == .playing || state == .paused { lastReported = state }
    onStateChange?(item, state, positionSeconds)
  }

  // MARK: - Now Playing

  /// What Apple's player shows about the picture (AVPlayerItem
  /// .externalMetadata: title, subtitle, description, artwork). The app's
  /// Now Playing "also appears in the video player" (thread 831710).
  private func metadata(for item: Item) -> [AVMetadataItem] {
    var items: [AVMetadataItem] = []
    func add(_ identifier: AVMetadataIdentifier, _ value: NSCopying & NSObjectProtocol) {
      let entry = AVMutableMetadataItem()
      entry.identifier = identifier
      entry.value = value
      entry.extendedLanguageTag = "und"
      items.append(entry)
    }
    if !item.title.isEmpty { add(.commonIdentifierTitle, item.title as NSString) }
    if !item.subtitle.isEmpty { add(.iTunesMetadataTrackSubTitle, item.subtitle as NSString) }
    if !item.description.isEmpty { add(.commonIdentifierDescription, item.description as NSString) }
    if let artwork, let data = artwork.jpegData(compressionQuality: 0.9) {
      add(.commonIdentifierArtwork, data as NSData)
    }
    return items
  }

  private func publishNowPlaying() {
    guard let item = current else { return }
    var info: [String: Any] = [
      MPMediaItemPropertyTitle: item.title,
      MPNowPlayingInfoPropertyMediaType: MPNowPlayingInfoMediaType.video.rawValue,
      MPNowPlayingInfoPropertyIsLiveStream: item.live,
      MPNowPlayingInfoPropertyPlaybackRate: isPlaying ? 1.0 : 0.0,
      MPNowPlayingInfoPropertyElapsedPlaybackTime: item.live ? 0 : max(positionSeconds, item.startSeconds),
    ]
    if !item.subtitle.isEmpty { info[MPMediaItemPropertyArtist] = item.subtitle }
    if let duration = item.durationSeconds, duration > 0, !item.live {
      info[MPMediaItemPropertyPlaybackDuration] = duration
    }
    if let artwork {
      info[MPMediaItemPropertyArtwork] = MPMediaItemArtwork(boundsSize: artwork.size) { _ in artwork }
    }
    MPNowPlayingInfoCenter.default().nowPlayingInfo = info
  }

  private func updateNowPlayingTime() {
    guard let item = current else { return }
    var info = MPNowPlayingInfoCenter.default().nowPlayingInfo ?? [:]
    info[MPNowPlayingInfoPropertyPlaybackRate] = isPlaying ? 1.0 : 0.0
    if !item.live { info[MPNowPlayingInfoPropertyElapsedPlaybackTime] = positionSeconds }
    MPNowPlayingInfoCenter.default().nowPlayingInfo = info
  }

  private func loadArtwork(for item: Item) {
    guard let raw = item.artUri, let url = URL(string: raw) else { return }
    URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
      guard let data, data.count < 3 << 20, let image = UIImage(data: data) else { return }
      DispatchQueue.main.async {
        guard let self, self.current?.mediaId == item.mediaId else { return }
        self.artwork = image
        self.player?.currentItem?.externalMetadata = self.metadata(for: item)
        self.publishNowPlaying()
      }
    }.resume()
  }

  // MARK: - Remote commands

  /// The system's transport (the video player's controls, the Lock Screen,
  /// a car's buttons) while this picture plays. A live channel cannot be
  /// moved in time here, so it gets play and pause only.
  private func setUpRemoteCommands(live: Bool) {
    guard remoteTargets.isEmpty else { return }
    let center = MPRemoteCommandCenter.shared()
    func add(_ command: MPRemoteCommand, _ handler: @escaping (MPRemoteCommandEvent) -> MPRemoteCommandHandlerStatus) {
      command.isEnabled = true
      remoteTargets.append((command, command.addTarget(handler: handler)))
    }
    add(center.playCommand) { [weak self] _ in
      guard let self, self.current != nil else { return .noActionableNowPlayingItem }
      self.resume()
      return .success
    }
    add(center.pauseCommand) { [weak self] _ in
      guard let self, self.current != nil else { return .noActionableNowPlayingItem }
      self.pause()
      return .success
    }
    add(center.togglePlayPauseCommand) { [weak self] _ in
      guard let self, self.current != nil else { return .noActionableNowPlayingItem }
      self.togglePlayPause()
      return .success
    }
    guard !live else { return }
    add(center.changePlaybackPositionCommand) { [weak self] event in
      guard let self, let event = event as? MPChangePlaybackPositionCommandEvent else {
        return .commandFailed
      }
      self.seek(to: event.positionTime)
      return .success
    }
    center.skipForwardCommand.preferredIntervals = [NSNumber(value: Self.skipSeconds)]
    add(center.skipForwardCommand) { [weak self] _ in
      guard let self else { return .commandFailed }
      self.seek(to: self.positionSeconds + Self.skipSeconds)
      return .success
    }
    center.skipBackwardCommand.preferredIntervals = [NSNumber(value: Self.skipSeconds)]
    add(center.skipBackwardCommand) { [weak self] _ in
      guard let self else { return .commandFailed }
      self.seek(to: self.positionSeconds - Self.skipSeconds)
      return .success
    }
  }

  private func tearDownRemoteCommands() {
    for (command, token) in remoteTargets {
      command.removeTarget(token)
    }
    remoteTargets.removeAll()
  }
}
