import Flutter
import UIKit
import AVKit
import BackgroundTasks
import UserNotifications
import moonfin_game_host

private final class NativeDlnaEventStreamHandler: NSObject, FlutterStreamHandler {
  weak var appDelegate: AppDelegate?

  func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
    appDelegate?.dlnaController.setEventSink { event in events(event) }
    return nil
  }

  func onCancel(withArguments arguments: Any?) -> FlutterError? {
    appDelegate?.dlnaController.setEventSink(nil)
    return nil
  }
}

private final class NativeAirPlayEventStreamHandler: NSObject, FlutterStreamHandler {
  weak var appDelegate: AppDelegate?

  func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
    appDelegate?.airPlayController.setEventSink { event in events(event) }
    return nil
  }

  func onCancel(withArguments arguments: Any?) -> FlutterError? {
    appDelegate?.airPlayController.setEventSink(nil)
    return nil
  }
}

@main
@objc class AppDelegate: FlutterAppDelegate {
  private static let isSimulator: Bool = {
    #if targetEnvironment(simulator)
      return true
    #else
      return false
    #endif
  }()

  private let dlnaEventStreamHandler = NativeDlnaEventStreamHandler()
  private let airPlayEventStreamHandler = NativeAirPlayEventStreamHandler()
  fileprivate let dlnaController = DlnaController()
  fileprivate let airPlayController = AirPlayController()

  private var aetherVideoChannel: AetherVideoChannel?
  private var pipController: IosPiPController?
  private var themeMusicChannel: AppleTvThemeMusicChannel?
  private var previewChannel: AppleTvPreviewChannel?
  private var sfSymbolChannel: FlutterMethodChannel?
  private var shortcutsChannel: MoonTvShortcutsChannel?
  private var systemChannel: IosSystemChannel?
  private var homeWidgetChannel: HomeWidgetChannel?
  /// The icon's number and the one notification prompt (AppBadgeChannel),
  /// and emergency alerts outside the app: the push token, the home's
  /// pushes and their clean-up (AlertsOutsideChannel).
  private var appBadgeChannel: AppBadgeChannel?
  private var alertsOutsideChannel: AlertsOutsideChannel?
  private var appTunnelChannel: AppTunnelChannel?
  /// The phone's own search understanding (SearchUnderstandingChannel).
  private var searchUnderstandingChannel: SearchUnderstandingChannel?
  private var playbackBackgroundTasks: PlaybackBackgroundTasks?

  /// Resolves the root `FlutterViewController` from the active window scene.
  ///
  /// Under the UIScene lifecycle the window is owned by `SceneDelegate`, so the
  /// controller is no longer reachable via `self.window` at launch time and
  /// must be looked up from the connected scenes when a channel call needs it.
  private var flutterViewController: FlutterViewController? {
    // Prefer the foreground-active scene so a background or placeholder scene can't
    // shadow the live Flutter window and leave PiP without a host view.
    let scenes = UIApplication.shared.connectedScenes
      .compactMap { $0 as? UIWindowScene }
      .sorted {
        Self.sceneActivationRank($0.activationState) < Self.sceneActivationRank($1.activationState)
      }
    for windowScene in scenes {
      let windows = windowScene.windows
      let keyed = windows.first(where: { $0.isKeyWindow }) ?? windows.first
      if let controller = keyed?.rootViewController as? FlutterViewController {
        return controller
      }
    }
    // Fallback for the legacy (non-scene) path.
    return window?.rootViewController as? FlutterViewController
  }

  private static func sceneActivationRank(_ state: UIScene.ActivationState) -> Int {
    switch state {
    case .foregroundActive: return 0
    case .foregroundInactive: return 1
    case .background: return 2
    case .unattached: return 3
    @unknown default: return 4
    }
  }

  private func topViewController(from root: UIViewController?) -> UIViewController? {
    guard let root else { return nil }
    if let nav = root as? UINavigationController {
      return topViewController(from: nav.visibleViewController)
    }
    if let tab = root as? UITabBarController {
      return topViewController(from: tab.selectedViewController)
    }
    if let presented = root.presentedViewController {
      return topViewController(from: presented)
    }
    return root
  }

  // One explicit engine for the whole app. The phone UI scene and the CarPlay
  // scene both use it, and starting it in didFinishLaunchingWithOptions makes
  // Dart run even when iOS launches the app for CarPlay only (no window scene,
  // so a storyboard-created implicit engine would never exist).
  let sharedEngine = FlutterEngine(name: "moonfin")
  private var engineStarted = false
  private var gameChannel: NativeGameChannel?

  func startEngineIfNeeded() {
    guard !engineStarted else { return }
    engineStarted = true
    // The paired home server's loopback address must answer before Dart's
    // first request to it (APP-TUNNEL-DESIGN-2026-10-10). No pairing: no-op.
    AppTunnelController.shared.startIfPaired()
    sharedEngine.run()
    GeneratedPluginRegistrant.register(with: sharedEngine)
    if let registrar = sharedEngine.registrar(forPlugin: "moonfin_game_host") {
      gameChannel = NativeGameChannel(registrar: registrar)
    }
    setUpPlatformChannels(messenger: sharedEngine.binaryMessenger)
  }

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    startEngineIfNeeded()

    let launched = super.application(application, didFinishLaunchingWithOptions: launchOptions)
    // Siri (household builds, MOONTV_SIRI) needs nothing here: App Intents and
    // App Shortcuts ask for no permission. Round 10's media handler and its
    // Siri permission ask were removed 2026-11-17: SiriKit's play-media intent is
    // "Siri Intents (audio only)", so a live TV app gets nothing from it.

    // Make sure the notification-center delegate is FlutterAppDelegate, which
    // forwards to flutter_local_notifications so it can present while the app
    // is foreground and receive action taps. This originally undid swizzling by
    // firebase_messaging, which is gone; it is kept because any plugin that
    // claims the delegate would break local notifications the same way.
    if #available(iOS 10.0, *), let delegate = self as? UNUserNotificationCenterDelegate {
      UNUserNotificationCenter.current().delegate = delegate
    }

    return launched
  }

  // MARK: - Emergency alerts outside the app (AlertsOutsideChannel)
  //
  // The notification-center delegate stays FlutterAppDelegate (above), so
  // flutter_local_notifications keeps working: each of these handles the
  // home's alert notifications (userInfo `moontv`) and hands everything else
  // to super, which forwards to the plugins as before.

  override func application(
    _ application: UIApplication,
    didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data
  ) {
    AlertsOutsideChannel.didRegister(deviceToken: deviceToken)
    super.application(application, didRegisterForRemoteNotificationsWithDeviceToken: deviceToken)
  }

  override func application(
    _ application: UIApplication,
    didFailToRegisterForRemoteNotificationsWithError error: Error
  ) {
    AlertsOutsideChannel.didFailToRegister(error)
    super.application(application, didFailToRegisterForRemoteNotificationsWithError: error)
  }

  /// The home's background pushes: `ended` (those notifications go now)
  /// and `refresh`.
  override func application(
    _ application: UIApplication,
    didReceiveRemoteNotification userInfo: [AnyHashable: Any],
    fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void
  ) {
    if AlertsOutsideChannel.handleRemote(userInfo, completion: completionHandler) { return }
    super.application(
      application, didReceiveRemoteNotification: userInfo,
      fetchCompletionHandler: completionHandler)
  }

  /// In front, an alert's notification goes to the list only: the app is
  /// already showing the alert.
  override func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    willPresent notification: UNNotification,
    withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void
  ) {
    if let options = AlertsOutsideChannel.presentationInFront(notification) {
      completionHandler(options)
      return
    }
    super.userNotificationCenter(
      center, willPresent: notification, withCompletionHandler: completionHandler)
  }

  /// A tap on an alert's notification opens that alert's details.
  override func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    didReceive response: UNNotificationResponse,
    withCompletionHandler completionHandler: @escaping () -> Void
  ) {
    if AlertsOutsideChannel.handleTap(response) {
      completionHandler()
      return
    }
    super.userNotificationCenter(
      center, didReceive: response, withCompletionHandler: completionHandler)
  }

  private func setUpPlatformChannels(messenger: FlutterBinaryMessenger) {
    // The by-name shortcuts. Set up before anything that can fail, so a
    // request made while the app was closed is never dropped.
    self.shortcutsChannel = MoonTvShortcutsChannel(messenger: messenger)
    // The window scene's size classes, for the app's AdaptiveLayout.
    SizeClassReporter.shared.attach(messenger: messenger)
    // Reduce Transparency, Differentiate Without Colour, Button Shapes, Dim
    // Flashing Lights and the caption style, which Flutter does not forward
    // (HIG audit 2026-10-05, H5).
    self.systemChannel = IosSystemChannel(messenger: messenger)
    // Pairing with and status of the built-in way home.
    self.appTunnelChannel = AppTunnelChannel(messenger: messenger)
    // Time for a playback stop to reach the server after the app leaves the
    // screen (lib/playback/ios_background_task.dart).
    self.playbackBackgroundTasks = PlaybackBackgroundTasks(messenger: messenger)
    // The Home Screen widgets' snapshot and authorisation (ios/MoonTVWidgets).
    self.homeWidgetChannel = HomeWidgetChannel(messenger: messenger)
    // Emergency alerts outside the app (docs/EMERGENCY-ALERTS-API.md 7).
    self.appBadgeChannel = AppBadgeChannel(messenger: messenger)
    self.alertsOutsideChannel = AlertsOutsideChannel(messenger: messenger)
    // Searches understood on the phone with Apple's on-device model, where
    // there is one (lib/data/services/search_understanding.dart).
    self.searchUnderstandingChannel = SearchUnderstandingChannel(messenger: messenger)

    let storageChannel = FlutterMethodChannel(
      name: "com.moonfin/ios_storage",
      binaryMessenger: messenger
    )
    ContinuedDownloads.shared.channel = storageChannel

    let sfSymbolChannel = FlutterMethodChannel(
      name: "moonfin/sf_symbols",
      binaryMessenger: messenger
    )
    self.sfSymbolChannel = sfSymbolChannel
    sfSymbolChannel.setMethodCallHandler { (call, result) in
      guard call.method == "render",
        let args = call.arguments as? [String: Any],
        let name = args["name"] as? String
      else {
        result(FlutterMethodNotImplemented)
        return
      }
      let size = CGFloat(args["size"] as? Double ?? 18)
      let scale = CGFloat(args["scale"] as? Double ?? 2)
      let color = UIColor(
        red: CGFloat(args["r"] as? Double ?? 1),
        green: CGFloat(args["g"] as? Double ?? 1),
        blue: CGFloat(args["b"] as? Double ?? 1),
        alpha: CGFloat(args["a"] as? Double ?? 1)
      )
      let config = UIImage.SymbolConfiguration(pointSize: size, weight: .regular)
      guard let symbol = UIImage(systemName: name, withConfiguration: config) else {
        result(nil)
        return
      }
      let tinted = symbol.withTintColor(color, renderingMode: .alwaysOriginal)
      let format = UIGraphicsImageRendererFormat()
      format.scale = scale
      let renderer = UIGraphicsImageRenderer(size: tinted.size, format: format)
      let data = renderer.pngData { _ in tinted.draw(at: .zero) }
      result(FlutterStandardTypedData(bytes: data))
    }

      // Theme music + inline previews: AVFoundation channels shared with tvOS
      // (same channel names, so the Dart callers work unchanged on iOS).
      self.themeMusicChannel = AppleTvThemeMusicChannel(messenger: messenger)
      // FlutterEngine isn't a FlutterTextureRegistry on iOS, so the registry
      // has to come off a plugin registrar.
      if let previewRegistrar = sharedEngine.registrar(forPlugin: "moonfin_appletv_preview") {
        self.previewChannel = AppleTvPreviewChannel(
          messenger: messenger, textures: previewRegistrar.textures())
      }

      // AetherEngine playback: control/event channels, the UiKitView video
      // surface factory, and PiP (which owns the org.moonfin.ios/pip channel).
      let aetherChannel = AetherVideoChannel(messenger: messenger)
      self.aetherVideoChannel = aetherChannel
      self.pipController = IosPiPController(
        messenger: messenger,
        wrapper: aetherChannel.player,
        engine: AetherPlayerWrapper.sharedEngine())
      if let registrar = sharedEngine.registrar(forPlugin: "moonfin_aether_video") {
        registrar.register(
          AetherVideoViewFactory(
            messenger: messenger,
            wrapperProvider: { [weak aetherChannel] in
              aetherChannel?.player ?? AetherPlayerWrapper()
            }),
          withId: AetherVideoViewFactory.viewType)
      }

      // The player's AirPlay button is the system's own AVRoutePickerView
      // (HIG audit 2026-10-05, H25; lib/ui/widgets/playback/airplay_route_button.dart).
      if let routeButtonRegistrar = sharedEngine.registrar(forPlugin: "moonfin_airplay_route_button") {
        routeButtonRegistrar.register(
          AirPlayRouteButtonFactory(controller: self.airPlayController),
          withId: AirPlayRouteButtonFactory.viewType)
      }

    let castChannel = FlutterMethodChannel(
      name: "com.moonfin/native_cast",
      binaryMessenger: messenger
    )
    let dlnaChannel = FlutterMethodChannel(
      name: "com.moonfin/native_dlna",
      binaryMessenger: messenger
    )
    let dlnaEventsChannel = FlutterEventChannel(
      name: "com.moonfin/native_dlna_events",
      binaryMessenger: messenger
    )
    dlnaEventStreamHandler.appDelegate = self
    dlnaEventsChannel.setStreamHandler(dlnaEventStreamHandler)

    let airPlayEventsChannel = FlutterEventChannel(
      name: "com.moonfin/native_airplay_events",
      binaryMessenger: messenger
    )
    airPlayEventStreamHandler.appDelegate = self
    airPlayEventsChannel.setStreamHandler(airPlayEventStreamHandler)

    dlnaChannel.setMethodCallHandler { [weak self] (call, result) in
      guard let self else {
        result(
          FlutterError(
            code: "DLNA_UNAVAILABLE",
            message: "AppDelegate not available.",
            details: nil
          )
        )
        return
      }

      switch call.method {
      case "discoverDlnaTargets":
        self.dlnaController.discoverTargets { targets in
          result(targets)
        }
      case "startDlnaDiscovery":
        self.dlnaController.startContinuousDiscovery()
        result(nil)
      case "stopDlnaDiscovery":
        self.dlnaController.stopContinuousDiscovery()
        result(nil)
      case "playToDlnaDevice":
        guard let args = call.arguments as? [String: Any],
              let targetId = args["targetId"] as? String,
              let streamUrl = args["streamUrl"] as? String,
              let title = args["title"] as? String else {
          result(
            FlutterError(
              code: "BAD_ARGS",
              message: "Missing or invalid DLNA playback arguments.",
              details: nil
            )
          )
          return
        }
        let startPositionTicks = (args["startPositionTicks"] as? NSNumber)?.int64Value
        self.dlnaController.playToDevice(
          targetId: targetId,
          streamUrl: streamUrl,
          title: title,
          startPositionTicks: startPositionTicks
        ) { error in
          if let error {
            result(
              FlutterError(
                code: "DLNA_PLAY_FAILED",
                message: error.localizedDescription,
                details: nil
              )
            )
          } else {
            result(nil)
          }
        }
      case "pauseDlna":
        self.dlnaController.pause { error in
          if let error {
            result(
              FlutterError(
                code: "DLNA_ACTION_FAILED",
                message: error.localizedDescription,
                details: nil
              )
            )
          } else {
            result(nil)
          }
        }
      case "playDlna":
        self.dlnaController.play { error in
          if let error {
            result(
              FlutterError(
                code: "DLNA_ACTION_FAILED",
                message: error.localizedDescription,
                details: nil
              )
            )
          } else {
            result(nil)
          }
        }
      case "seekDlna":
        guard let args = call.arguments as? [String: Any],
              let positionTicks = (args["positionTicks"] as? NSNumber)?.int64Value,
              positionTicks >= 0 else {
          result(
            FlutterError(
              code: "BAD_ARGS",
              message: "Missing or invalid positionTicks.",
              details: nil
            )
          )
          return
        }
        self.dlnaController.seek(positionTicks: positionTicks) { error in
          if let error {
            result(
              FlutterError(
                code: "DLNA_ACTION_FAILED",
                message: error.localizedDescription,
                details: nil
              )
            )
          } else {
            result(nil)
          }
        }
      case "stopDlna":
        self.dlnaController.stop { error in
          if let error {
            result(
              FlutterError(
                code: "DLNA_ACTION_FAILED",
                message: error.localizedDescription,
                details: nil
              )
            )
          } else {
            result(nil)
          }
        }
      case "getDlnaVolume":
        self.dlnaController.getVolume { volume, error in
          if let error {
            result(
              FlutterError(
                code: "DLNA_ACTION_FAILED",
                message: error.localizedDescription,
                details: nil
              )
            )
          } else {
            result(volume)
          }
        }
      case "setDlnaVolume":
        guard let args = call.arguments as? [String: Any],
              let volume = (args["volume"] as? NSNumber)?.doubleValue else {
          result(
            FlutterError(
              code: "BAD_ARGS",
              message: "Missing or invalid volume.",
              details: nil
            )
          )
          return
        }
        self.dlnaController.setVolume(volume) { error in
          if let error {
            result(
              FlutterError(
                code: "DLNA_ACTION_FAILED",
                message: error.localizedDescription,
                details: nil
              )
            )
          } else {
            result(nil)
          }
        }
      default:
        result(FlutterMethodNotImplemented)
      }
    }
    storageChannel.setMethodCallHandler { (call, result) in
      if call.method == "deviceName" {
        // The name the server's device list shows (lib/util/device_display_name.dart),
        // read here instead of through device_info_plus, whose iosInfo also
        // reads identifierForVendor (privacy audit 2026-11-15 (e)). Since
        // iOS 16, without the user-assigned-device-name entitlement, `name`
        // is the generic model name ("iPhone"); that is what goes.
        result([
          "name": UIDevice.current.name,
          "model": UIDevice.current.model,
        ])
        return
      }
      if call.method == "excludeFromBackup" {
        guard let args = call.arguments as? [String: Any],
              let path = args["path"] as? String else {
          result(FlutterError(code: "BAD_ARGS", message: "Missing path", details: nil))
          return
        }
        var fileUrl = URL(fileURLWithPath: path)
        var resourceValues = URLResourceValues()
        resourceValues.isExcludedFromBackup = true
        do {
          try fileUrl.setResourceValues(resourceValues)
          result(nil)
        } catch {
          result(FlutterError(code: "FAILED", message: error.localizedDescription, details: nil))
        }
      } else if call.method == "volumeSpace" {
        // Downloads (DOWNLOADS-2026-10-10 section 6): the device's size and the
        // space for something the person asked for, the figure Apple asks an
        // app to check before such a download.
        let home = URL(fileURLWithPath: NSHomeDirectory())
        do {
          let values = try home.resourceValues(forKeys: [
            .volumeTotalCapacityKey,
            .volumeAvailableCapacityForImportantUsageKey,
            .volumeAvailableCapacityKey,
          ])
          result([
            "total": Int64(values.volumeTotalCapacity ?? 0),
            "important": values.volumeAvailableCapacityForImportantUsage ?? 0,
            "available": Int64(values.volumeAvailableCapacity ?? 0),
            "model": UIDevice.current.model,
          ])
        } catch {
          result(FlutterError(code: "FAILED", message: error.localizedDescription, details: nil))
        }
      } else if call.method == "beginBackgroundGrace" {
        DownloadBackgroundGrace.shared.begin()
        result(nil)
      } else if call.method == "endBackgroundGrace" {
        DownloadBackgroundGrace.shared.end()
        result(nil)
      } else if call.method == "beginContinuedDownload" {
        let args = call.arguments as? [String: Any] ?? [:]
        ContinuedDownloads.shared.begin(
          title: args["title"] as? String ?? "Moon TV downloads",
          subtitle: args["subtitle"] as? String ?? ""
        ) { state in result(["state": state]) }
      } else if call.method == "continuedDownloadProgress" {
        let args = call.arguments as? [String: Any] ?? [:]
        ContinuedDownloads.shared.progress(
          completed: (args["completed"] as? NSNumber)?.int64Value ?? 0,
          total: (args["total"] as? NSNumber)?.int64Value ?? 0,
          subtitle: args["subtitle"] as? String
        )
        result(nil)
      } else if call.method == "endContinuedDownload" {
        let args = call.arguments as? [String: Any] ?? [:]
        ContinuedDownloads.shared.end(success: args["success"] as? Bool ?? false)
        result(nil)
      } else {
        result(FlutterMethodNotImplemented)
      }
    }

    castChannel.setMethodCallHandler { (call, result) in
      switch call.method {
      case "showAirPlayRoutePicker":
        guard self.flutterViewController != nil else {
          result(
            FlutterError(
              code: "NO_VIEW_CONTROLLER",
              message: "Missing root FlutterViewController.",
              details: nil
            )
          )
          return
        }

        guard !Self.isSimulator else {
          result(
            FlutterError(
              code: "AIRPLAY_UNAVAILABLE",
              message: "AirPlay route picking is unavailable in the iOS simulator.",
              details: nil
            )
          )
          return
        }

        // loadAirPlay presented the native player. Open the device sheet on
        // top of it so the user picks the TV without hunting for the AirPlay
        // glyph in the transport bar.
        self.airPlayController.presentRoutePicker()
        result(nil)
      case "isAirPlayRoutePickerAvailable":
        result(!Self.isSimulator)
      case "airPlayRelayInterface":
        result(self.airPlayController.relayInterface())
      case "setAirPlayHandOffWanted":
        let wanted = (call.arguments as? [String: Any])?["wanted"] as? Bool ?? false
        self.airPlayController.setHandOffWanted(wanted)
        result(nil)
      case "pauseAirPlay":
        self.airPlayController.pause()
        result(nil)
      case "playAirPlay":
        self.airPlayController.play()
        result(nil)
      case "seekAirPlay":
        guard let args = call.arguments as? [String: Any],
              let positionTicks = (args["positionTicks"] as? NSNumber)?.int64Value,
              positionTicks >= 0 else {
          result(
            FlutterError(
              code: "BAD_ARGS",
              message: "Missing or invalid positionTicks.",
              details: nil
            )
          )
          return
        }
        self.airPlayController.seek(positionTicks: positionTicks)
        result(nil)
      case "stopAirPlay":
        self.airPlayController.stop()
        result(nil)
      case "loadAirPlay":
        guard let args = call.arguments as? [String: Any],
              let url = args["url"] as? String else {
          result(
            FlutterError(
              code: "BAD_ARGS",
              message: "Missing url for loadAirPlay.",
              details: nil
            )
          )
          return
        }
        guard let vc = self.topViewController(from: self.flutterViewController) else {
          result(
            FlutterError(
              code: "NO_VIEW_CONTROLLER",
              message: "Missing root FlutterViewController.",
              details: nil
            )
          )
          return
        }
        let title = args["title"] as? String ?? ""
        let subtitle = args["subtitle"] as? String ?? ""
        let description = args["description"] as? String ?? ""
        let positionTicks = (args["positionTicks"] as? NSNumber)?.int64Value ?? 0
        let positionSeconds = Double(positionTicks) / 10_000_000.0
        DispatchQueue.main.async {
          self.airPlayController.presentPlayerForAirPlay(
            urlString: url,
            title: title,
            subtitle: subtitle,
            description: description,
            positionSeconds: positionSeconds,
            from: vc
          )
        }
        result(nil)
      case "setAirPlayArtwork":
        guard let args = call.arguments as? [String: Any],
              let bytes = args["bytes"] as? FlutterStandardTypedData else {
          result(FlutterError(code: "BAD_ARGS", message: "Missing artwork bytes.", details: nil))
          return
        }
        DispatchQueue.main.async {
          self.airPlayController.setArtwork(bytes.data)
        }
        result(nil)
      case "updateAirPlayPlaybackState":
        guard let args = call.arguments as? [String: Any],
              let isPlaying = args["isPlaying"] as? Bool,
              let isBuffering = args["isBuffering"] as? Bool,
              let positionTicks = (args["positionTicks"] as? NSNumber)?.int64Value else {
          result(
            FlutterError(
              code: "BAD_ARGS",
              message: "Missing or invalid AirPlay playback state arguments.",
              details: nil
            )
          )
          return
        }
        self.airPlayController.updatePlaybackState(
          isPlaying: isPlaying,
          isBuffering: isBuffering,
          positionTicks: positionTicks
        )
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }

    if #available(iOS 14.0, *) {
      CarPlayBridge.shared.attach(messenger: messenger)
    }
  }
}

/// iOS's short grace period after the app leaves the screen, held while a
/// download runs through the in-app tunnel (which cannot be handed to the
/// system's background downloads: DOWNLOADS-2026-10-10 section 3). One task
/// at a time; iOS's expiry ends it so the app is never killed for holding it.
final class DownloadBackgroundGrace {
  static let shared = DownloadBackgroundGrace()
  private var task: UIBackgroundTaskIdentifier = .invalid

  func begin() {
    DispatchQueue.main.async {
      guard self.task == .invalid else { return }
      self.task = UIApplication.shared.beginBackgroundTask(withName: "moontv.downloads") {
        self.endNow()
      }
    }
  }

  func end() {
    DispatchQueue.main.async { self.endNow() }
  }

  private func endNow() {
    guard task != .invalid else { return }
    UIApplication.shared.endBackgroundTask(task)
    task = .invalid
  }
}

/// Short background tasks Dart asks for by name, over
/// `moontv/ios_background_task` (lib/playback/ios_background_task.dart):
/// the time a playback stop needs to reach the server after the app leaves
/// the screen (the Stopped report and the live stream close; round 11).
///
/// `begin` answers the task's id (nil when iOS refuses one), `end` takes it
/// back. iOS's expiry ends the task here, as iOS requires, and tells Dart
/// (`expired`) so Dart never ends it twice. No entitlement, background mode
/// or BGTaskScheduler identifier is involved. All state is on main: Flutter
/// calls method-channel handlers on the main thread, and iOS calls expiry
/// handlers there.
@MainActor
final class PlaybackBackgroundTasks {
  static let channelName = "moontv/ios_background_task"

  private let channel: FlutterMethodChannel
  private var tasks: [Int: UIBackgroundTaskIdentifier] = [:]

  init(messenger: FlutterBinaryMessenger) {
    channel = FlutterMethodChannel(name: Self.channelName, binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self] call, result in
      // Flutter calls method-channel handlers on the platform (main) thread.
      MainActor.assumeIsolated {
        guard let self else {
          result(nil)
          return
        }
        switch call.method {
        case "begin":
          let args = call.arguments as? [String: Any]
          let name = args?["name"] as? String ?? "moontv.playback"
          result(self.begin(name: name))
        case "end":
          if let id = call.arguments as? Int { self.end(id) }
          result(nil)
        default:
          result(FlutterMethodNotImplemented)
        }
      }
    }
  }

  private func begin(name: String) -> Int? {
    let box = TaskBox()
    let task = UIApplication.shared.beginBackgroundTask(withName: name) { [weak self] in
      // iOS calls expiry handlers on the main thread.
      MainActor.assumeIsolated {
        guard let self, let id = box.id else { return }
        self.expire(id)
      }
    }
    guard task != .invalid else { return nil }
    let id = task.rawValue
    box.id = id
    tasks[id] = task
    return id
  }

  private func end(_ id: Int) {
    guard let task = tasks.removeValue(forKey: id) else { return }
    UIApplication.shared.endBackgroundTask(task)
  }

  private func expire(_ id: Int) {
    guard let task = tasks.removeValue(forKey: id) else { return }
    UIApplication.shared.endBackgroundTask(task)
    channel.invokeMethod("expired", arguments: id)
  }

  /// The id the expiry handler needs, known only once beginBackgroundTask
  /// has returned.
  @MainActor
  private final class TaskBox {
    var id: Int?
  }
}

/// Away-from-home downloads carried on in the background as a
/// `BGContinuedProcessingTask` (iOS 26+; the owner 2026-10-17: "downloads away from
/// home can be a background task"). Dart side and the limits Apple documents:
/// lib/data/services/tunnel_download_continuation.dart.
///
/// While the task runs iOS does not suspend Moon TV, so the in-app tunnel
/// (AppTunnelController), its loopback listener and the in-process download
/// keep going; iOS shows the title, subtitle and progress in a Live Activity
/// where the person can stop it. One task carries every such download; each
/// gets a fresh identifier under the wildcard in Info.plist
/// (`$(PRODUCT_BUNDLE_IDENTIFIER).downloads.*`), registered once just before
/// it is submitted (continued tasks are exempt from registering at launch;
/// registering one identifier twice kills the app). All state is on main.
final class ContinuedDownloads {
  static let shared = ContinuedDownloads()
  weak var channel: FlutterMethodChannel?

  private var task: BGTask?
  private var submittedId: String?
  private var endedBeforeStart: Bool?
  private var completed: Int64 = 0
  private var total: Int64 = 0
  private var title = ""
  private var subtitle = ""

  static var identifierPrefix: String {
    (Bundle.main.bundleIdentifier ?? "moontv") + ".downloads."
  }

  /// Answers `submitted`, `running`, `unsupported` or `refused`.
  func begin(title: String, subtitle: String, answer: @escaping (String) -> Void) {
    DispatchQueue.main.async {
      self.title = title
      self.subtitle = subtitle
      guard #available(iOS 26.0, *) else {
        answer("unsupported")
        return
      }
      if self.task != nil || self.submittedId != nil {
        self.applyProgress()
        answer("running")
        return
      }
      let id = Self.identifierPrefix + UUID().uuidString.replacingOccurrences(of: "-", with: "")
      let registered = BGTaskScheduler.shared.register(forTaskWithIdentifier: id, using: nil) {
        [weak self] t in
        DispatchQueue.main.async { self?.started(t, id: id) }
      }
      guard registered else {
        NSLog("MTV-DL continued task: identifier not permitted (Info.plist)")
        answer("refused")
        return
      }
      let request = BGContinuedProcessingTaskRequest(identifier: id, title: title, subtitle: subtitle)
      // Run now or say no: a queued task could start after Moon TV has
      // already been suspended, and the row would promise what iOS did not do.
      request.strategy = .fail
      self.submittedId = id
      self.endedBeforeStart = nil
      let done: (Error?) -> Void = { error in
        DispatchQueue.main.async {
          if let error {
            NSLog("MTV-DL continued task refused: %@", "\((error as NSError).code)")
            if self.submittedId == id { self.submittedId = nil }
            answer("refused")
          } else {
            answer("submitted")
          }
        }
      }
      // Apple: not on the main thread (BGTaskScheduler.h, iOS 27 SDK).
      DispatchQueue.global(qos: .userInitiated).async {
        if #available(iOS 27.0, *) {
          BGTaskScheduler.shared.submitTaskRequest(request) { error in done(error) }
        } else {
          do {
            try BGTaskScheduler.shared.submit(request)
            done(nil)
          } catch {
            done(error)
          }
        }
      }
    }
  }

  private func started(_ t: BGTask, id: String) {
    guard submittedId == id else {
      // Ended (or replaced) before iOS ran it: give it straight back.
      t.setTaskCompleted(success: true)
      return
    }
    if let success = endedBeforeStart {
      t.setTaskCompleted(success: success)
      submittedId = nil
      endedBeforeStart = nil
      return
    }
    task = t
    t.expirationHandler = { [weak self] in
      // The person stopped it in the Live Activity, or iOS needed the room.
      DispatchQueue.main.async {
        guard let self, self.task === t else { return }
        self.task = nil
        self.submittedId = nil
        t.setTaskCompleted(success: false)
        NSLog("MTV-DL continued task stopped by the system or the person")
        self.channel?.invokeMethod("continuedDownloadStopped", arguments: nil)
      }
    }
    applyProgress()
    NSLog("MTV-DL continued task running")
  }

  func progress(completed: Int64, total: Int64, subtitle: String?) {
    DispatchQueue.main.async {
      self.completed = max(0, completed)
      self.total = max(0, total)
      if let subtitle { self.subtitle = subtitle }
      self.applyProgress()
    }
  }

  private func applyProgress() {
    guard #available(iOS 26.0, *), let t = task as? BGContinuedProcessingTask else { return }
    t.progress.totalUnitCount = max(total, 1)
    t.progress.completedUnitCount = min(completed, max(total, 1))
    if t.subtitle != subtitle || t.title != title {
      t.updateTitle(title, subtitle: subtitle)
    }
  }

  func end(success: Bool) {
    DispatchQueue.main.async {
      if let t = self.task {
        if success, #available(iOS 26.0, *), let c = t as? BGContinuedProcessingTask {
          c.progress.completedUnitCount = c.progress.totalUnitCount
        }
        t.setTaskCompleted(success: success)
        self.task = nil
        self.submittedId = nil
      } else if self.submittedId != nil {
        // Submitted, not started yet: finish it the moment it starts.
        self.endedBeforeStart = success
      }
    }
  }
}
