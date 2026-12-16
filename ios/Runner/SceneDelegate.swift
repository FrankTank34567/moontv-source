import Flutter
import UIKit

/// Shows in any extra window scene: the single shared FlutterEngine can only
/// render into one window at a time (multiple scenes are enabled for CarPlay,
/// which also enables iPad multi-window).
private final class SecondaryWindowViewController: UIViewController {
  override func viewDidLoad() {
    super.viewDidLoad()
    // The app's own ground (#101010, AppColors.black700), as the launch
    // screen is: the app is dark in every appearance, so a white window here
    // was the one light surface it ever showed.
    view.backgroundColor = UIColor(red: 16 / 255, green: 16 / 255, blue: 16 / 255, alpha: 1)
    overrideUserInterfaceStyle = .dark
    let label = UILabel()
    // In the app's language: Dart sends the words over
    // moonfin/ios_accessibility as soon as it has a locale, which is always
    // before a second window can exist (HIG audit H30).
    label.text = IosSystemChannel.secondWindowText
    label.textColor = .secondaryLabel
    label.adjustsFontForContentSizeCategory = true
    label.font = .preferredFont(forTextStyle: .body)
    label.numberOfLines = 0
    label.textAlignment = .center
    label.translatesAutoresizingMaskIntoConstraints = false
    view.addSubview(label)
    NSLayoutConstraint.activate([
      label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
      label.centerYAnchor.constraint(equalTo: view.centerYAnchor),
      label.leadingAnchor.constraint(
        greaterThanOrEqualTo: view.leadingAnchor, constant: 24),
      label.trailingAnchor.constraint(
        lessThanOrEqualTo: view.trailingAnchor, constant: -24),
    ])
  }
}

/// Reports the Flutter window scene's size classes to Dart over
/// `moonfin/size_class` (lib/platform/size_class_channel.dart), once on request
/// and again on every change: a rotation, an iPad window resized or tiled, an
/// iPhone Duo opened or closed.
///
/// Apple, HIG Layout: "Determine layout based on size classes, not device type
/// or orientation." Flutter does not carry UIKit's size classes, so the app's
/// AdaptiveLayout reads them from here (.spec/the design notes
/// section 4.1, option A). iPhone and iPad only: the tvOS Runner is a separate
/// project and has no copy of this.
@MainActor
final class SizeClassReporter {
  static let shared = SizeClassReporter()

  private var channel: FlutterMethodChannel?
  private weak var scene: UIWindowScene?
  private var lastSent: [String: Any]?
  private var geometryObservation: NSKeyValueObservation?

  /// Sets up the channel on the shared engine's messenger (AppDelegate).
  func attach(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(
      name: "moonfin/size_class", binaryMessenger: messenger)
    // Flutter calls method-channel handlers on the platform (main) thread.
    channel.setMethodCallHandler { call, result in
      MainActor.assumeIsolated {
        guard call.method == "getSizeClasses" else {
          result(FlutterMethodNotImplemented)
          return
        }
        result(SizeClassReporter.shared.currentPayload())
      }
    }
    self.channel = channel
  }

  /// Follows [scene], the one the Flutter view is in, from now on.
  func observe(_ scene: UIWindowScene) {
    self.scene = scene
    if #available(iOS 17.0, *) {
      scene.registerForTraitChanges(
        [UITraitHorizontalSizeClass.self, UITraitVerticalSizeClass.self]
      ) { [weak self] (changed: UIWindowScene, _: UITraitCollection) in
        self?.report(changed)
      }
    }
    // The scene's size goes with every report, and a new size is reported
    // even when the classes stay (iPhone Duo, 2026-11-21): the Dart side
    // trusts the classes only while the size they were sent with is the size
    // Flutter is drawing at. Opening or closing a Duo changes both, and the
    // two reach Dart separately (this channel, Flutter's own metrics), so for
    // a frame they can disagree; then the width decides, as off iOS.
    // Apple, UIWindowScene.effectiveGeometry: "This property is key-value
    // observing (KVO) compliant. Observing effectiveGeometry is the
    // recommended way to receive notifications of changes to the window
    // scene's geometry."
    geometryObservation = scene.observe(\.effectiveGeometry) {
      [weak self] changed, _ in
      MainActor.assumeIsolated { self?.report(changed) }
    }
    // Before iOS 17 there is no trait registration on a scene; the first
    // answer still arrives through getSizeClasses, and the Dart side falls
    // back to the window's width for anything later. Every household device
    // runs iOS 27 (the owner, 2026-10-05), so this branch is for the 16.0 floor only.
    report(scene)
  }

  private func currentPayload() -> [String: Any]? {
    guard let scene else { return nil }
    return Self.payload(scene)
  }

  private func report(_ scene: UIWindowScene) {
    guard let payload = Self.payload(scene) else { return }
    if let last = lastSent, NSDictionary(dictionary: last).isEqual(to: payload) {
      return
    }
    lastSent = payload
    channel?.invokeMethod("sizeClassChanged", arguments: payload)
  }

  /// Null while a class is still unspecified (a scene not yet laid out).
  private static func payload(_ scene: UIWindowScene) -> [String: Any]? {
    let traits = scene.traitCollection
    func name(_ sizeClass: UIUserInterfaceSizeClass) -> String? {
      switch sizeClass {
      case .compact: return "compact"
      case .regular: return "regular"
      default: return nil
      }
    }
    guard let horizontal = name(traits.horizontalSizeClass),
      let vertical = name(traits.verticalSizeClass)
    else { return nil }
    let size: CGSize
    if #available(iOS 26.0, *) {
      size = scene.effectiveGeometry.coordinateSpace.bounds.size
    } else {
      size = scene.coordinateSpace.bounds.size
    }
    return [
      "horizontal": horizontal,
      "vertical": vertical,
      "isPad": UIDevice.current.userInterfaceIdiom == .pad,
      "width": Double(size.width),
      "height": Double(size.height),
    ]
  }
}

class SceneDelegate: FlutterSceneDelegate {
  private var registeredEngine: FlutterEngine?

  override func scene(
    _ scene: UIScene,
    willConnectTo session: UISceneSession,
    options connectionOptions: UIScene.ConnectionOptions
  ) {
    guard let windowScene = scene as? UIWindowScene,
      let appDelegate = UIApplication.shared.delegate as? AppDelegate
    else {
      super.scene(scene, willConnectTo: session, options: connectionOptions)
      return
    }

    appDelegate.startEngineIfNeeded()
    let engine = appDelegate.sharedEngine

    let newWindow = UIWindow(windowScene: windowScene)
    if let attached = engine.viewController,
      attached.viewIfLoaded?.window != nil,
      attached.viewIfLoaded?.window?.windowScene !== windowScene
    {
      newWindow.rootViewController = SecondaryWindowViewController()
    } else {
      // Detach any view controller left over from a disconnected scene before
      // attaching a fresh one.
      engine.viewController = nil
      newWindow.rootViewController = FlutterViewController(
        engine: engine, nibName: nil, bundle: nil)
      // With multiple scenes enabled, Flutter cannot associate the engine with
      // the scene during the connection phase on its own; without this, launch
      // connection options (deep links, shortcuts) never reach plugins.
      registerSceneLifeCycle(with: engine)
      registeredEngine = engine
      SizeClassReporter.shared.observe(windowScene)
    }
    window = newWindow
    newWindow.makeKeyAndVisible()

    super.scene(scene, willConnectTo: session, options: connectionOptions)
  }

  override func sceneDidDisconnect(_ scene: UIScene) {
    if let engine = registeredEngine {
      unregisterSceneLifeCycle(with: engine)
      registeredEngine = nil
      if engine.viewController === window?.rootViewController {
        engine.viewController = nil
      }
    }
    super.sceneDidDisconnect(scene)
  }
}
