import CarPlay
import Flutter
import UIKit

/// Coordinates the CarPlay template UI with the Dart browse/playback layer
/// over the com.moonfin/carplay method channel. Node and media ids are opaque
/// strings minted by Dart; Swift never parses them beyond the msg| prefix.
///
/// HomeView runs CarPlay audio and video apps unchanged, so this is also
/// Moon TV on HomeView (the server scripts docs/HOMEVIEW-CARPLAY-RESEARCH
/// -2026-11-12.md). On a screen that can show video (iOS 26.4
/// `CPSessionConfiguration.supportsVideoPlayback`) Dart serves the Live,
/// Recordings and Library tabs; their items carry a `CPPlaybackConfiguration`
/// with the video presentation, and play in CarPlayVideoPlayer. Which of
/// the two CarPlay entitlements the build carries is the Info.plist key
/// `MoonTVCarPlayCategory` (build setting MOONTV_CARPLAY_CATEGORY), handed
/// to Dart, which decides the tabs (lib/data/services/carplay/).
@available(iOS 14.0, *)
final class CarPlayBridge: NSObject {
  static let shared = CarPlayBridge()

  private enum NowPlayingMode: String {
    case music
    case audiobook
  }

  private static let callTimeout: TimeInterval = 10
  /// Opening a live channel waits for the server to open it (an antenna
  /// channel converted on the server takes a few seconds, the AirPlay
  /// hand-off allows twenty).
  private static let videoCallTimeout: TimeInterval = 30
  private static let rootNodeId = "root"

  private var channel: FlutterMethodChannel?
  private var interfaceController: CPInterfaceController?
  private var tabTemplates: [String: CPListTemplate] = [:]
  private let artworkCache = NSCache<NSString, UIImage>()
  private var nowPlayingMode = NowPlayingMode.music
  private var observingNowPlaying = false
  private var sessionConfiguration: CPSessionConfiguration?
  private let videoPlayer = CarPlayVideoPlayer()

  /// Every playable item on screen, by media id, so its playback
  /// configuration follows the picture (WWDC26 "Rev up your CarPlay app":
  /// keep it updated on every play state change).
  private var playables: [String: NSHashTable<AnyObject>] = [:]

  /// The tuner question on screen, by its id.
  private var alertQuestionId: String?

  /// The bridge's own lines, replaced by the viewer's language from Dart.
  private var words: [String: String] = [
    "loading": "Loading",
    "nothingHere": "Nothing here yet",
    "unreachable": "Your shows aren't available just now",
    "signIn": "Sign in to Moon TV on your phone",
    "upNext": "Up Next",
    "search": "Search",
    "play": "Play",
    "restart": "Restart",
    "ok": "OK",
    "wontPlay": "This won't play right now. Try again in a moment.",
  ]

  private override init() {
    super.init()
    videoPlayer.onStateChange = { [weak self] item, state, position in
      self?.videoStateChanged(item, state: state, position: position)
    }
  }

  /// The entitlement this build carries: "video" for the CarPlay video
  /// app, anything else the audio app (MoonTVCarPlayCategory).
  private static var category: String {
    let raw = Bundle.main.object(forInfoDictionaryKey: "MoonTVCarPlayCategory") as? String
    return raw?.trimmingCharacters(in: .whitespaces).lowercased() == "video" ? "video" : "audio"
  }

  /// Whether this screen can show video at all (it may still be
  /// unavailable at a given moment, which the system handles by playing
  /// the item as sound: Apple, Developer Forums thread 838529).
  private var videoSupported: Bool {
    if #available(iOS 26.4, *) {
      return sessionConfiguration?.supportsVideoPlayback ?? false
    }
    return false
  }

  // MARK: - Channel

  func attach(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(
      name: "com.moonfin/carplay",
      binaryMessenger: messenger
    )
    channel.setMethodCallHandler { [weak self] call, result in
      self?.handleDartCall(call, result: result)
    }
    self.channel = channel
  }

  private func handleDartCall(
    _ call: FlutterMethodCall, result: @escaping FlutterResult
  ) {
    let args = call.arguments as? [String: Any]
    switch call.method {
    case "invalidate", "signInStateChanged":
      reloadTabs()
      result(nil)
    case "nowPlayingContextChanged":
      if let mode = NowPlayingMode(rawValue: args?["mode"] as? String ?? "") {
        nowPlayingMode = mode
      }
      configureNowPlayingTemplate()
      result(nil)
    case "stopVideo":
      videoPlayer.stop(.stopped)
      result(nil)
    case "tunerQuestion":
      presentTunerQuestion(args ?? [:])
      result(nil)
    case "showAlert":
      presentMessage(
        titleVariants: args?["titleVariants"] as? [String] ?? [],
        okLabel: args?["okLabel"] as? String)
      result(nil)
    case "dismissAlert":
      dismissPresentedAlert()
      result(nil)
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  /// Calls into Dart with a timeout so a stalled engine leaves the car UI in
  /// its empty state instead of a permanent spinner.
  private func invokeDart(
    _ method: String,
    _ arguments: [String: Any],
    timeout: TimeInterval = CarPlayBridge.callTimeout,
    completion: @escaping (Any?) -> Void
  ) {
    guard let channel else {
      completion(nil)
      return
    }
    var completed = false
    let timeoutItem = DispatchWorkItem {
      guard !completed else { return }
      completed = true
      completion(nil)
    }
    DispatchQueue.main.asyncAfter(
      deadline: .now() + timeout, execute: timeoutItem)
    channel.invokeMethod(method, arguments: arguments) { response in
      DispatchQueue.main.async {
        guard !completed else { return }
        completed = true
        timeoutItem.cancel()
        if response is FlutterError
          || (response as? NSObject) === FlutterMethodNotImplemented
        {
          completion(nil)
        } else {
          completion(response)
        }
      }
    }
  }

  // MARK: - Scene lifecycle

  func connect(interfaceController: CPInterfaceController) {
    self.interfaceController = interfaceController
    sessionConfiguration = CPSessionConfiguration(delegate: self)
    invokeDart("getWords", [:]) { [weak self] response in
      if let map = response as? [String: String] {
        self?.words.merge(map) { _, new in new }
      }
    }
    buildRootTemplate()
    configureNowPlayingTemplate()
  }

  func disconnect() {
    // The picture was this screen's: it does not play on into a phone in a
    // pocket, holding a channel for nobody.
    videoPlayer.stop(.stopped)
    interfaceController = nil
    sessionConfiguration = nil
    tabTemplates.removeAll()
    playables.removeAll()
    alertQuestionId = nil
    if observingNowPlaying {
      CPNowPlayingTemplate.shared.remove(self)
      observingNowPlaying = false
    }
  }

  private func word(_ key: String) -> String { words[key] ?? key }

  // MARK: - Templates

  private func buildRootTemplate() {
    guard let interfaceController else { return }
    let args: [String: Any] = [
      "nodeId": Self.rootNodeId,
      "category": Self.category,
      "videoSupported": videoSupported,
    ]
    invokeDart("getChildren", args) { [weak self] response in
      guard let self, self.interfaceController === interfaceController else {
        return
      }
      let nodes = Self.browseItems(from: response)
      let maxTabs = max(1, CPTabBarTemplate.maximumTabCount)
      let tabNodes = Array(nodes.filter { $0.browsable }.prefix(min(4, maxTabs)))
      let templates = tabNodes.map { node in
        self.makeTabTemplate(for: node)
      }
      guard !templates.isEmpty else {
        // No session yet: show a single tab whose empty state explains the fix;
        // signInStateChanged rebuilds once the user signs in on the phone.
        let message = nodes.first(where: { $0.id.hasPrefix("msg|") })?.title
        let placeholder = CPListTemplate(title: "Moon TV", sections: [])
        placeholder.tabImage = UIImage(systemName: "play.tv")
        placeholder.tabTitle = "Moon TV"
        placeholder.emptyViewTitleVariants = [message ?? self.word("signIn")]
        let tabBar = CPTabBarTemplate(templates: [placeholder])
        interfaceController.setRootTemplate(tabBar, animated: false) { _, _ in }
        return
      }
      let tabBar = CPTabBarTemplate(templates: templates)
      interfaceController.setRootTemplate(tabBar, animated: false) { _, _ in }
      for (node, template) in zip(tabNodes, templates) {
        self.loadChildren(of: node.id, into: template)
      }
    }
  }

  private func makeTabTemplate(for node: BrowseItem) -> CPListTemplate {
    let template = CPListTemplate(title: node.title, sections: [])
    template.tabTitle = node.title
    template.tabImage = UIImage(systemName: Self.tabSymbol(for: node))
      ?? UIImage(systemName: "play.circle")
    template.emptyViewTitleVariants = [word("loading")]
    if node.id == "tab|library", #available(iOS 27.0, *) {
      // Search is a template audio and video apps may use from iOS 27
      // (CarPlay Developer Guide p.15).
      let button = CPBarButton(title: word("search")) { [weak self] _ in
        self?.pushSearch()
      }
      template.trailingNavigationBarButtons = [button]
    }
    tabTemplates[node.id] = template
    return template
  }

  private static func tabSymbol(for node: BrowseItem) -> String {
    if let iconName = node.iconName, !iconName.isEmpty {
      return iconName
    }
    switch node.id {
    case "tab|home": return "play.circle"
    case "tab|music": return "music.note"
    case "tab|books": return "book"
    case "tab|playlists": return "music.note.list"
    default: return "music.note"
    }
  }

  private func reloadTabs() {
    DispatchQueue.main.async { [weak self] in
      guard let self, self.interfaceController != nil else { return }
      // Signing in or out can change the tabs themselves, not only what is
      // in them: the root is rebuilt.
      self.tabTemplates.removeAll()
      self.buildRootTemplate()
    }
  }

  private func loadChildren(of nodeId: String, into template: CPListTemplate) {
    invokeDart("getChildren", ["nodeId": nodeId]) { [weak self] response in
      guard let self else { return }
      guard let response else {
        template.updateSections([])
        template.emptyViewTitleVariants = [self.word("unreachable")]
        return
      }
      let items = Self.browseItems(from: response)
      if items.count == 1, items[0].id.hasPrefix("msg|") {
        template.updateSections([])
        template.emptyViewTitleVariants = [items[0].title]
        return
      }
      let sections = self.makeSections(for: items)
      template.updateSections(sections)
      if sections.isEmpty {
        template.emptyViewTitleVariants = [self.word("nothingHere")]
      }
    }
  }

  /// Consecutive items with the same section heading share one section;
  /// card items of a section become one image row of cards (iOS 26.4,
  /// where a "LIVE" mark can sit on the picture). Within CarPlay's limits.
  private func makeSections(for items: [BrowseItem]) -> [CPListSection] {
    var groups: [(header: String?, items: [BrowseItem])] = []
    for item in items {
      if let last = groups.last, last.header == item.section {
        groups[groups.count - 1].items.append(item)
      } else {
        groups.append((item.section, [item]))
      }
    }
    var remaining = Int(CPListTemplate.maximumItemCount)
    var sections: [CPListSection] = []
    for group in groups.prefix(Int(CPListTemplate.maximumSectionCount)) {
      guard remaining > 0 else { break }
      var rows: [CPListTemplateItem] = []
      let cards = group.items.filter { $0.card }
      if !cards.isEmpty, #available(iOS 26.4, *) {
        rows.append(makeCardRow(title: group.header, cards: cards))
        remaining -= 1
      }
      let plain = group.items.filter { item in
        if #available(iOS 26.4, *) { return !item.card }
        return true
      }
      for item in plain.prefix(max(0, remaining)) {
        rows.append(makeListItem(for: item))
      }
      remaining -= min(plain.count, max(0, remaining))
      guard !rows.isEmpty else { continue }
      // A row of cards carries its own title; a heading over it would say
      // the same words twice.
      let onlyCards = rows.count == 1 && rows.first is CPListImageRowItem
      sections.append(CPListSection(
        items: rows, header: onlyCards ? nil : group.header, sectionIndexTitle: nil))
    }
    return sections
  }

  private func makeListItem(for item: BrowseItem) -> CPListItem {
    let listItem = CPListItem(text: item.title, detailText: item.subtitle)
    listItem.accessoryType = item.browsable ? .disclosureIndicator : .none
    if let progress = item.progress, progress > 0 {
      listItem.playbackProgress = CGFloat(progress)
    }
    if item.isVideo, #available(iOS 26.4, *) {
      listItem.playbackConfiguration = playbackConfiguration(for: item)
      register(listItem, for: item.id)
      listItem.isPlaying = videoPlayer.current?.mediaId == item.id && videoPlayer.isPlaying
    }
    listItem.handler = { [weak self] _, completion in
      guard let self else {
        completion()
        return
      }
      if item.browsable {
        self.pushChildList(for: item, completion: completion)
      } else if item.kind == "live" {
        self.selectVideo(item, restart: false, completion: completion)
      } else if item.kind == "video" {
        self.pushDetails(for: item, completion: completion)
      } else if item.playable {
        self.play(item: item, completion: completion)
      } else {
        completion()
      }
    }
    applyArtwork(from: item.artUri) { image in listItem.setImage(image) }
    return listItem
  }

  private func pushChildList(
    for item: BrowseItem, completion: @escaping () -> Void
  ) {
    guard let interfaceController else {
      completion()
      return
    }
    let template = CPListTemplate(title: item.title, sections: [])
    template.emptyViewTitleVariants = [word("loading")]
    interfaceController.pushTemplate(template, animated: true) { _, _ in
      completion()
    }
    loadChildren(of: item.id, into: template)
  }

  private func play(item: BrowseItem, completion: @escaping () -> Void) {
    invokeDart("playItem", ["mediaId": item.id]) { [weak self] response in
      completion()
      guard let self, let interfaceController = self.interfaceController else {
        return
      }
      let ok = (response as? [String: Any])?["ok"] as? Bool ?? false
      guard ok else { return }
      self.configureNowPlayingTemplate()
      if interfaceController.topTemplate !== CPNowPlayingTemplate.shared {
        interfaceController.pushTemplate(
          CPNowPlayingTemplate.shared, animated: true
        ) { _, _ in }
      }
    }
  }

  // MARK: - Video (Live, Recordings, Library)

  @available(iOS 26.4, *)
  private func makeCardRow(title: String?, cards: [BrowseItem]) -> CPListImageRowItem {
    let placeholder = UIImage(systemName: "tv") ?? UIImage()
    let elements = cards.prefix(Int(CPMaximumNumberOfGridImages)).map { card -> CPListImageRowItemCardElement in
      let element = CPListImageRowItemCardElement(
        thumbnail: thumbnail(placeholder, overlay: card.overlay),
        title: card.title,
        subtitle: card.subtitle,
        tintColor: nil)
      element.playbackConfiguration = playbackConfiguration(for: card)
      register(element, for: card.id)
      return element
    }
    let shown = Array(cards.prefix(elements.count))
    let row = CPListImageRowItem(text: title, cardElements: elements, allowsMultipleLines: false)
    row.listImageRowHandler = { [weak self] _, index, completion in
      guard let self, index >= 0, index < shown.count else {
        completion()
        return
      }
      self.selectVideo(shown[index], restart: false, completion: completion)
    }
    row.handler = { _, completion in completion() }
    for (card, element) in zip(shown, elements) {
      applyArtwork(from: card.artUri) { [weak self, weak row] image in
        guard let self, let row else { return }
        element.thumbnail = self.thumbnail(image, overlay: card.overlay)
        // Re-handing the elements is what redraws the row.
        row.elements = row.elements
      }
    }
    return row
  }

  @available(iOS 26.4, *)
  private func thumbnail(_ image: UIImage, overlay: String?) -> CPThumbnailImage {
    guard let overlay, !overlay.isEmpty else { return CPThumbnailImage(image: image) }
    let mark = CPImageOverlay(
      text: overlay, textColor: .white, backgroundColor: .systemRed, alignment: .leading)
    return CPThumbnailImage(image: image, imageOverlay: mark, sportsOverlay: nil)
  }

  /// A film, episode or recording: its details header with Play, and
  /// Restart when Play would resume part way (CPListTemplateDetailsHeader,
  /// iOS 26.4).
  private func pushDetails(for item: BrowseItem, completion: @escaping () -> Void) {
    guard let interfaceController else {
      completion()
      return
    }
    guard #available(iOS 26.4, *) else {
      selectVideo(item, restart: false, completion: completion)
      return
    }
    let template = CPListTemplate(title: item.title, sections: [])
    template.emptyViewTitleVariants = []
    let play = CPButton(image: UIImage(systemName: "play.fill") ?? UIImage()) { [weak self] _ in
      self?.selectVideo(item, restart: false) {}
    }
    play.title = word("play")
    var buttons: [CPButton] = [play]
    if item.canRestart {
      let restart = CPButton(image: UIImage(systemName: "arrow.counterclockwise") ?? UIImage()) {
        [weak self] _ in
        self?.selectVideo(item, restart: true) {}
      }
      restart.title = word("restart")
      buttons.append(restart)
    }
    let body = (item.body ?? "").isEmpty ? [] : [NSAttributedString(string: item.body!)]
    let header = CPListTemplateDetailsHeader(
      thumbnail: thumbnail(UIImage(systemName: "film") ?? UIImage(), overlay: item.overlay),
      title: item.title,
      subtitle: item.subtitle,
      bodyVariants: body,
      actionButtons: buttons)
    header.wantsAdaptiveBackgroundStyle = true
    header.playbackConfiguration = playbackConfiguration(for: item)
    register(header, for: item.id)
    template.listHeader = header
    applyArtwork(from: item.artUri) { [weak self, weak template] image in
      guard let self, let template, let header = template.listHeader else { return }
      header.thumbnail = self.thumbnail(image, overlay: item.overlay)
      template.listHeader = header
    }
    interfaceController.pushTemplate(template, animated: true) { _, _ in
      completion()
    }
  }

  /// Starts [item] as video. The same item again is play and pause.
  private func selectVideo(
    _ item: BrowseItem, restart: Bool, completion: @escaping () -> Void
  ) {
    if !restart, let current = videoPlayer.current, current.mediaId == item.id {
      videoPlayer.togglePlayPause()
      completion()
      return
    }
    invokeDart(
      "prepareVideo", ["mediaId": item.id, "restart": restart],
      timeout: Self.videoCallTimeout
    ) { [weak self] response in
      completion()
      guard let self, self.interfaceController != nil else { return }
      let map = response as? [String: Any] ?? [:]
      guard map["ok"] as? Bool == true,
            let video = CarPlayVideoPlayer.Item(mediaId: item.id, json: map) else {
        self.presentMessage(
          titleVariants: map["titleVariants"] as? [String] ?? [self.word("unreachable")],
          okLabel: map["okLabel"] as? String)
        return
      }
      // Up Next and the music buttons belong to the music.
      CPNowPlayingTemplate.shared.isUpNextButtonEnabled = false
      CPNowPlayingTemplate.shared.updateNowPlayingButtons([])
      self.videoPlayer.play(video)
      self.refreshPlayables()
    }
  }

  private func videoStateChanged(_ item: CarPlayVideoPlayer.Item, state: CarPlayVideoPlayer.State, position: Double) {
    invokeDart(
      "videoEvent",
      ["mediaId": item.mediaId, "state": state.rawValue, "positionSeconds": position]
    ) { _ in }
    refreshPlayables(lastPosition: (item.mediaId, position, state))
    if state == .failed, interfaceController != nil {
      presentMessage(titleVariants: [word("wontPlay")], okLabel: nil)
    }
  }

  @available(iOS 26.4, *)
  private func playbackConfiguration(
    for item: BrowseItem, action: CPPlaybackConfiguration.Action = .play, elapsed: Double? = nil
  ) -> CPPlaybackConfiguration {
    let duration = item.kind == "live" ? 0 : (item.durationSeconds ?? 0)
    return CPPlaybackConfiguration(
      preferredPresentation: .video,
      playbackAction: action,
      elapsedTime: CMTime(seconds: elapsed ?? item.positionSeconds ?? 0, preferredTimescale: 600),
      duration: CMTime(seconds: duration, preferredTimescale: 600))
  }

  private func register(_ object: AnyObject, for mediaId: String) {
    let table = playables[mediaId] ?? NSHashTable<AnyObject>.weakObjects()
    table.add(object)
    playables[mediaId] = table
  }

  /// Every playable on screen shows whether it is the one playing: the
  /// action its button offers (pause while it plays, play otherwise) and
  /// where it is.
  private func refreshPlayables(lastPosition: (String, Double, CarPlayVideoPlayer.State)? = nil) {
    guard #available(iOS 26.4, *) else { return }
    let currentId = videoPlayer.current?.mediaId
    let playing = videoPlayer.isPlaying
    for (mediaId, table) in playables {
      let isCurrent = mediaId == currentId
      for object in table.allObjects {
        guard let playable = object as? CPPlayableItem,
              let old = playable.playbackConfiguration else { continue }
        var elapsed = old.elapsedTime.seconds.isFinite ? old.elapsedTime.seconds : 0
        var action: CPPlaybackConfiguration.Action = .play
        if isCurrent {
          elapsed = videoPlayer.positionSeconds
          action = playing ? .pause : .play
        } else if let last = lastPosition, last.0 == mediaId {
          elapsed = last.1
          action = last.2 == .ended ? .replay : .play
        }
        playable.playbackConfiguration = CPPlaybackConfiguration(
          preferredPresentation: old.preferredPresentation,
          playbackAction: action,
          elapsedTime: CMTime(seconds: elapsed, preferredTimescale: 600),
          duration: old.duration)
        (object as? CPListItem)?.isPlaying = isCurrent && playing
      }
    }
  }

  // MARK: - Search (iOS 27)

  private var searchResults: [BrowseItem] = []

  private func pushSearch() {
    guard let interfaceController else { return }
    let search = CPSearchTemplate()
    search.delegate = self
    interfaceController.pushTemplate(search, animated: true) { _, _ in }
  }

  // MARK: - Alerts

  /// The server's "a recording needs this channel" question (TiVo's), with
  /// its two answers; no answer is Dart's to time out.
  private func presentTunerQuestion(_ args: [String: Any]) {
    guard let id = args["id"] as? String,
          let titles = args["titleVariants"] as? [String], !titles.isEmpty else { return }
    let record = CPAlertAction(
      title: args["recordLabel"] as? String ?? "OK", style: .default
    ) { [weak self] _ in
      self?.alertQuestionId = nil
      self?.dismissPresentedAlert()
      self?.invokeDart("tunerAnswer", ["id": id, "answer": "record"]) { _ in }
    }
    let keep = CPAlertAction(
      title: args["keepLabel"] as? String ?? "Cancel", style: .cancel
    ) { [weak self] _ in
      self?.alertQuestionId = nil
      self?.dismissPresentedAlert()
      self?.invokeDart("tunerAnswer", ["id": id, "answer": "keep"]) { _ in }
    }
    alertQuestionId = id
    present(CPAlertTemplate(titleVariants: titles, actions: [record, keep]))
  }

  private func presentMessage(titleVariants: [String], okLabel: String?) {
    guard !titleVariants.isEmpty else { return }
    let ok = CPAlertAction(title: okLabel ?? word("ok"), style: .default) { [weak self] _ in
      self?.dismissPresentedAlert()
    }
    present(CPAlertTemplate(titleVariants: titleVariants, actions: [ok]))
  }

  private func present(_ alert: CPAlertTemplate) {
    guard let interfaceController else { return }
    if interfaceController.presentedTemplate != nil {
      interfaceController.dismissTemplate(animated: false) { _, _ in
        interfaceController.presentTemplate(alert, animated: true) { _, _ in }
      }
    } else {
      interfaceController.presentTemplate(alert, animated: true) { _, _ in }
    }
  }

  private func dismissPresentedAlert() {
    guard let interfaceController, interfaceController.presentedTemplate is CPAlertTemplate else {
      return
    }
    interfaceController.dismissTemplate(animated: true) { _, _ in }
  }

  // MARK: - Now Playing

  private func configureNowPlayingTemplate() {
    let template = CPNowPlayingTemplate.shared
    if !observingNowPlaying {
      template.add(self)
      observingNowPlaying = true
    }
    template.isUpNextButtonEnabled = true

    switch nowPlayingMode {
    case .audiobook:
      let rateButton = CPNowPlayingPlaybackRateButton { [weak self] _ in
        self?.invokeDart("cyclePlaybackSpeed", [:]) { _ in }
      }
      template.updateNowPlayingButtons([rateButton])
    case .music:
      if #available(iOS 15.0, *) {
        // Shuffle and repeat route through MPRemoteCommandCenter, which
        // audio_service already handles.
        template.updateNowPlayingButtons([
          CPNowPlayingShuffleButton { _ in },
          CPNowPlayingRepeatButton { _ in },
        ])
      } else {
        template.updateNowPlayingButtons([])
      }
    }
  }

  // MARK: - Artwork

  private func applyArtwork(from urlString: String?, apply: @escaping (UIImage) -> Void) {
    guard let urlString, let url = URL(string: urlString) else { return }
    let key = urlString as NSString
    if let cached = artworkCache.object(forKey: key) {
      apply(cached)
      return
    }
    URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
      guard let self, let data, let image = UIImage(data: data) else { return }
      self.artworkCache.setObject(image, forKey: key)
      DispatchQueue.main.async {
        apply(image)
      }
    }.resume()
  }

  // MARK: - Parsing

  fileprivate struct BrowseItem {
    let id: String
    let title: String
    let subtitle: String?
    let artUri: String?
    let browsable: Bool
    let playable: Bool
    let iconName: String?
    /// "audio", "folder", "live", "video" or "message" (older audio rows
    /// carry none).
    let kind: String?
    let section: String?
    let card: Bool
    let overlay: String?
    let progress: Double?
    let positionSeconds: Double?
    let durationSeconds: Double?
    let body: String?
    let canRestart: Bool

    var isVideo: Bool { kind == "live" || kind == "video" }
  }

  fileprivate static func browseItems(from response: Any?) -> [BrowseItem] {
    guard let map = response as? [String: Any],
      let rawItems = map["items"] as? [Any]
    else { return [] }
    return rawItems.compactMap { raw in
      guard let dict = raw as? [String: Any],
        let id = dict["id"] as? String,
        let title = dict["title"] as? String
      else { return nil }
      return BrowseItem(
        id: id,
        title: title,
        subtitle: dict["subtitle"] as? String,
        artUri: dict["artUri"] as? String,
        browsable: dict["browsable"] as? Bool ?? false,
        playable: dict["playable"] as? Bool ?? false,
        iconName: dict["iconName"] as? String,
        kind: dict["kind"] as? String,
        section: dict["section"] as? String,
        card: dict["card"] as? Bool ?? false,
        overlay: dict["overlay"] as? String,
        progress: (dict["progress"] as? NSNumber)?.doubleValue,
        positionSeconds: (dict["positionSeconds"] as? NSNumber)?.doubleValue,
        durationSeconds: (dict["durationSeconds"] as? NSNumber)?.doubleValue,
        body: dict["body"] as? String,
        canRestart: dict["canRestart"] as? Bool ?? false
      )
    }
  }
}

@available(iOS 14.0, *)
extension CarPlayBridge: CPSessionConfigurationDelegate {}

@available(iOS 14.0, *)
extension CarPlayBridge: CPSearchTemplateDelegate {
  func searchTemplate(
    _ searchTemplate: CPSearchTemplate,
    updatedSearchText searchText: String,
    completionHandler: @escaping ([CPListItem]) -> Void
  ) {
    invokeDart("searchVideo", ["query": searchText]) { [weak self] response in
      guard let self else {
        completionHandler([])
        return
      }
      let items = Self.browseItems(from: response)
      self.searchResults = items
      completionHandler(items.prefix(Int(CPListTemplate.maximumItemCount)).map { item in
        let listItem = CPListItem(text: item.title, detailText: item.subtitle)
        listItem.userInfo = item.id
        listItem.accessoryType = item.browsable ? .disclosureIndicator : .none
        self.applyArtwork(from: item.artUri) { image in listItem.setImage(image) }
        return listItem
      })
    }
  }

  func searchTemplate(
    _ searchTemplate: CPSearchTemplate,
    selectedResult item: CPListItem,
    completionHandler: @escaping () -> Void
  ) {
    guard let id = item.userInfo as? String,
          let result = searchResults.first(where: { $0.id == id }) else {
      completionHandler()
      return
    }
    if result.browsable {
      pushChildList(for: result, completion: completionHandler)
    } else if result.kind == "video" {
      pushDetails(for: result, completion: completionHandler)
    } else {
      completionHandler()
    }
  }
}

@available(iOS 14.0, *)
extension CarPlayBridge: CPNowPlayingTemplateObserver {
  func nowPlayingTemplateUpNextButtonTapped(_ template: CPNowPlayingTemplate) {
    guard let interfaceController else { return }
    invokeDart("getQueue", [:]) { [weak self] response in
      guard let self, self.interfaceController === interfaceController else {
        return
      }
      guard let map = response as? [String: Any] else { return }
      let items = Self.browseItems(from: map)
      let currentIndex = map["currentIndex"] as? Int ?? -1
      let listItems = items.enumerated().map { index, item -> CPListItem in
        let listItem = CPListItem(text: item.title, detailText: item.subtitle)
        listItem.isPlaying = index == currentIndex
        listItem.handler = { [weak self] _, completion in
          self?.invokeDart("skipToQueueItem", ["index": index]) { _ in
            completion()
            self?.interfaceController?.popTemplate(animated: true) { _, _ in }
          }
        }
        self.applyArtwork(from: item.artUri) { image in listItem.setImage(image) }
        return listItem
      }
      let maxCount = CPListTemplate.maximumItemCount
      let queueTemplate = CPListTemplate(
        title: self.word("upNext"),
        sections: [CPListSection(items: Array(listItems.prefix(maxCount)))]
      )
      interfaceController.pushTemplate(queueTemplate, animated: true) { _, _ in }
    }
  }
}
