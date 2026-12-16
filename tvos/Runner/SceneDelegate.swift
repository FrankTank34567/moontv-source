import Flutter
import UIKit

/// Owns the window on Apple TV.
///
/// tvOS 27 refuses to launch an app that was built against the 27 SDK and still
/// makes its own window in the app delegate, so the four lines that used to do
/// that in `AppDelegate.application(_:didFinishLaunchingWithOptions:)` live
/// here now. Nothing else moved with them.
///
/// The launch sequence is unchanged in order and in reasoning. This file does
/// the first two steps, the ones that decide what is inside the window: make
/// the `FlutterViewController`, then wrap it in the gamepad host, which has to
/// be an ancestor of the Flutter view rather than a sibling for its one switch
/// to reach it. Put that on screen, then hand the controller back to the app
/// delegate, which still installs the press gate, registers the plugins and
/// builds the channels, in that order and for the reasons written against those
/// lines.
///
/// Single scene. Apple TV has one screen, one window, and this app should never
/// have two, so unlike the iOS side there is no second-window handling here.
class SceneDelegate: FlutterSceneDelegate {
    private var registeredEngine: FlutterEngine?
    private var lastGasp: PlaybackLastGasp?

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

        // The subclass adds one thing: the "123" and "four colours" presses
        // the engine would otherwise swallow (MoonTvFlutterViewController).
        // Every other press reaches the engine unchanged.
        let flutterViewController = MoonTvFlutterViewController(
            project: nil, nibName: nil, bundle: nil)
        let gamepadHost = GamepadNavigationHostViewController(
            flutterViewController: flutterViewController)

        let newWindow = UIWindow(windowScene: windowScene)
        newWindow.rootViewController = gamepadHost
        newWindow.makeKeyAndVisible()
        window = newWindow

        // Flutter can attach an engine to a scene by itself only when the
        // window's root is the FlutterViewController, and the gamepad host sits
        // there instead, so say so. Without this the plugins registered below
        // stop being told the app went to the background, and a plugin that
        // misses that fails without saying anything.
        registerSceneLifeCycle(with: flutterViewController.engine)
        registeredEngine = flutterViewController.engine

        appDelegate.attachFlutter(
            controller: flutterViewController, gamepadHost: gamepadHost)
        lastGasp = PlaybackLastGasp(messenger: flutterViewController.binaryMessenger)

        // A launch deep link used to arrive in launchOptions and now arrives
        // here. Top Shelf is the only sender: this is what makes picking a show
        // out of the Apple TV home row open that show rather than the home
        // screen, and dropping it logs nothing and crashes nothing.
        for context in connectionOptions.urlContexts {
            ShelfLinkSender.log(context, isLaunch: true)
            appDelegate.deliverDeepLink(context.url, isLaunch: true)
        }

        // A Guide press that launched the app arrives here rather than in
        // scene(_:continue:). The bridge holds it until Dart is listening.
        for activity in connectionOptions.userActivities {
            MoonTvRemoteCommandBridge.shared?.deliver(userActivity: activity)
        }

        super.scene(scene, willConnectTo: session, options: connectionOptions)
    }

    /// The replacement for `application(_:open:options:)`, which UIKit stops
    /// calling once scenes are adopted. Same single caller: Top Shelf, while
    /// the app is already running.
    override func scene(
        _ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>
    ) {
        if let appDelegate = UIApplication.shared.delegate as? AppDelegate {
            for context in URLContexts {
                ShelfLinkSender.log(context, isLaunch: false)
                appDelegate.deliverDeepLink(context.url, isLaunch: false)
            }
        }
        super.scene(scene, openURLContexts: URLContexts)
    }

    /// The Guide button on a remote that has one, while the app is running.
    ///
    /// Apple, "Providing channel navigation": when the app declares
    /// `TVUserActivityTypeBrowsingChannelGuide` in `NSUserActivityTypes` and
    /// is active, the system sends it that activity instead of opening the
    /// default guide app. Info.plist declares it; this is where it lands.
    /// Anything else is left to Flutter's own scene handling, as before.
    override func scene(_ scene: UIScene, continue userActivity: NSUserActivity) {
        if MoonTvRemoteCommandBridge.shared?.deliver(userActivity: userActivity) == true {
            return
        }
        super.scene(scene, continue: userActivity)
    }

    /// The app is leaving the screen: the viewer pressed the TV button,
    /// opened another app, or the Apple TV went to sleep. Ask Dart for the
    /// playing session's final stop while the process is still scheduled
    /// (see `PlaybackLastGasp`). Deliberately not `sceneWillResignActive`,
    /// which also fires for a passing overlay the viewer comes straight back
    /// from.
    override func sceneDidEnterBackground(_ scene: UIScene) {
        lastGasp?.sceneDidEnterBackground()
        super.sceneDidEnterBackground(scene)
    }

    override func sceneDidDisconnect(_ scene: UIScene) {
        if let engine = registeredEngine {
            unregisterSceneLifeCycle(with: engine)
            registeredEngine = nil
        }
        super.sceneDidDisconnect(scene)
    }
}

/// The playing session's last word to the server when the app goes to the
/// background.
///
/// Why. tvOS suspends a backgrounded app within seconds and may end it later
/// without running any more of it. Until this existed nothing was sent on the
/// way out, so the server kept the session "playing" until its idle sweep and
/// held the live stream behind a channel open (measured 2026-09-24: a CALM!
/// TV stream copied to disk for five hours).
///
/// How. The report is Dart's (`lib/playback/playback_background_stop.dart`):
/// it knows the session, whether Picture in Picture or background audio is
/// keeping it playing, and how the live stream is let go. This only buys the
/// time: a `beginBackgroundTask` window, one `finalStop` call on
/// `moontv/playback_background`, and the task ended on Dart's answer, on
/// [dartWait], or when tvOS says time is up, whichever is first. Nothing is
/// retried here. A stop that does not make it is sent on the next launch
/// from the record the play session service keeps.
///
/// ZERO TRACKING. The probe line carries the outcome and a duration only.
@MainActor
final class PlaybackLastGasp {
    /// Shared with `PlaybackBackgroundStop` in Dart (pinned by
    /// test/playback/playback_background_stop_test.dart).
    enum Wire {
        static let channel = "moontv/playback_background"
        static let finalStop = "finalStop"
    }

    /// Longer than Dart's own limit (6 s), so the task normally ends on an
    /// answer; well inside the time tvOS gives a background task.
    static let dartWait: TimeInterval = 8

    private let channel: FlutterMethodChannel
    private var task: UIBackgroundTaskIdentifier = .invalid
    private var attempt = 0
    private var startedAt: Date?

    init(messenger: FlutterBinaryMessenger) {
        channel = FlutterMethodChannel(name: Wire.channel, binaryMessenger: messenger)
    }

    func sceneDidEnterBackground() {
        if task != .invalid {
            finish(attempt, outcome: "superseded")
        }
        attempt += 1
        let mine = attempt
        startedAt = Date()
        task = UIApplication.shared.beginBackgroundTask(withName: "MoonTV final stop") {
            [weak self] in
            MainActor.assumeIsolated {
                self?.finish(mine, outcome: "expired")
            }
        }
        channel.invokeMethod(Wire.finalStop, arguments: nil) { [weak self] reply in
            let sent = (reply as? Bool) == true
            Task { @MainActor in
                self?.finish(mine, outcome: sent ? "sent" : "not-sent")
            }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + Self.dartWait) { [weak self] in
            MainActor.assumeIsolated {
                self?.finish(mine, outcome: "timeout")
            }
        }
    }

    private func finish(_ which: Int, outcome: String) {
        guard which == attempt, task != .invalid else { return }
        let ms = startedAt.map { Int(Date().timeIntervalSince($0) * 1000) } ?? -1
        MoonTvLog.probe("MTV-LASTGASP end outcome=\(outcome) ms=\(ms)")
        UIApplication.shared.endBackgroundTask(task)
        task = .invalid
        startedAt = nil
    }
}

/// Who sent a `moonfin://` link, written to the log and nothing more
/// (review Low on 2fd08211b, 2026-12-06).
///
/// THE POLICY IS NOT ENFORCED, AND WHY. The plan was to accept a play or
/// profile link only from the system's Top Shelf sender, from nil (the Top
/// Shelf extension) or from this app's own bundle, and to open only the
/// item page, never playback or a profile switch, for anything else. What
/// `sourceApplication` actually holds for a Top Shelf tile could not be
/// confirmed from Apple's documentation:
///
///  * UISceneOptions.h (tvOS 27.2 SDK), `UISceneOpenURLOptions`: "A
///    NSString containing the bundle ID of the originating application.
///    non-nil if the originating application and this application share the
///    same team identifier."
///  * UIApplication.OpenURLOptionsKey.sourceApplication, developer.apple.com:
///    "If the team identifier of the originating app is different than the
///    team identifier of the current app, the value of the key is nil."
///  * TVTopShelfAction.h says only "The URL that will be opened when the
///    action is selected", not which process opens it.
///
/// So a Top Shelf tile may arrive as nil (opened by the system, another
/// team) or as `com.moontv.app.topshelf` (our extension, our team), and
/// any app on the box from another team also arrives as nil: nil cannot
/// tell a tile from a stranger. Until a device log shows what a tile
/// sends, this only writes the sender and what the policy would have done.
enum ShelfLinkSender {
    /// This app and its Top Shelf extension.
    static let ownBundles: Set<String> = ["com.moontv.app", "com.moontv.app.topshelf"]

    /// What the policy would decide for [source]: "accept" for nil or one
    /// of [ownBundles], "refuse" for any other sender.
    static func verdict(source: String?) -> String {
        guard let source else { return "accept" }
        if ownBundles.contains(source) || source == Bundle.main.bundleIdentifier {
            return "accept"
        }
        return "refuse"
    }

    /// Logs the sender of a `moonfin://` link: the host (`play`, `item`),
    /// never the query, which carries the item and the profile.
    @MainActor
    static func log(_ context: UIOpenURLContext, isLaunch: Bool) {
        let url = context.url
        guard url.scheme?.lowercased() == "moonfin" else { return }
        let source = context.options.sourceApplication
        MoonTvLog.probe(
            "MTV-LINK sender launch=\(isLaunch) host=\(url.host ?? "-") "
                + "source=\(source ?? "nil") "
                + "policy=\(verdict(source: source)) enforced=false")
    }
}
