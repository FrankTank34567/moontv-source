import AVFAudio
import AetherEngine
import Flutter
import GameController
import UIKit
import os

/// Where the tvOS layer writes diagnostics.
///
/// Two separate problems are answered here, both raised by the audit on
/// 2026-09-13.
///
/// One: ninety-nine probes survived a release build. `NSLog` is not compiled
/// out of anything, so a two second heartbeat in the player and a line on every
/// arrow press ran on every television, forever. [probe] is `#if DEBUG` only.
/// `SWIFT_ACTIVE_COMPILATION_CONDITIONS = DEBUG` is set on the project's Debug
/// configuration, and `flutter build tvos --debug` builds that configuration,
/// so the probes stay exactly as loud as they are today while the diagnosis
/// they belong to is still running. Since 2026-09-25 a profile build sets
/// `MOONTV_PROBES` as well (see [probe]); release sets neither and writes
/// none. The message is an `@autoclosure`, so in a release build the string
/// is never built either.
///
/// Two: two of those probes wrote a viewer's own data in the clear, one of them
/// here in the native layer (the media path in AppleTvPreviewChannel). Apple,
/// Generating log messages from your code: "Log messages that contain sensitive
/// user data present a potential problem for users, because anyone with access
/// to the logs or the user's computer can see the information... If you must
/// include dynamically generated data in your messages, redact any values that
/// contain sensitive user information," and "By default, the system doesn't
/// redact integer, floating-point and Boolean values, but it does redact the
/// contents of dynamic strings."
/// https://developer.apple.com/documentation/os/generating-log-messages-from-your-code
/// That default redaction belongs to `Logger`/`os_log` and NSLog has none of
/// it, so anything that could carry a path, a query or a title goes through
/// [media] with the sensitive parts left at Logger's default privacy, which is
/// private for an interpolated String.
enum MoonTvLog {
    /// For messages that can carry something of the viewer's: a file path, a
    /// URL, a title, a search query.
    static let media = Logger(subsystem: "com.moontv.app", category: "media")

    /// Diagnostic probes. Debug and profile builds, absent from release.
    ///
    /// CHANGED 2026-09-23: profile builds write them too. The profile build is
    /// the one that goes on the Apple TV while something is being diagnosed
    /// (build-tvos.sh), and it compiled every native probe out, so a probe
    /// added for the television was silent on exactly the build the owner installs
    /// to read it. The Dart side made the same choice for the same reason
    /// (`lib/util/mtv_probe.dart`: `mtvProbes = !kReleaseMode`).
    ///
    /// CORRECTED 2026-09-25: the 09-23 change put `MOONTV_PROBES` on the two
    /// Profile configurations of Runner.xcodeproj, and flutter-tvos never
    /// builds those. It builds the Xcode configuration `Release` for both
    /// `--release` and `--profile` (which is why a profile build lands in
    /// build/tvos/Release-appletvos), so every profile build still compiled
    /// every native probe out and no report ever carried a `[native]` line.
    /// Now build-tvos.sh writes Flutter/MoonTvProfileBuild.xcconfig for the
    /// length of a profile build, the project's Release configuration
    /// includes it through Flutter/MoonTvRelease.xcconfig, and the script
    /// then asserts the forwarder's channel string is in the binary (and
    /// absent from a release one). The Profile configurations keep the
    /// setting for Xcode's own Profile action.
    ///
    /// CHANGED 2026-09-24: written through `probeLogger` with `privacy:
    /// .public`, no longer `NSLog("%@", ...)`. tvOS 26 Release Notes, NSLog
    /// (137129180): "Dynamic string data in format arguments for NSLog will
    /// be redacted to <private> in the Unified Logging System ... If you wish
    /// to log un-redacted data to the Unified Logging System please use the
    /// os_log or Logger interfaces." So every probe read with `log collect`,
    /// Console.app or a sysdiagnose showed `<private>` instead of its text.
    /// `.public` is right here because this function is compiled out of
    /// release (the gate below) and callers already keep a viewer's data out
    /// of probes (anything that can carry it goes to [media]).
    ///
    /// The line is also written to standard error, as NSLog did. The same
    /// release note says the redaction does not touch "NSLog's stdout
    /// output"; measured on this Mac 2026-09-24 (macOS 27), that copy goes to
    /// stderr, and `Logger` makes none. Without it, a capture that reads the
    /// process's output (`devicectl device process launch --console`) would
    /// lose every probe. Under Xcode the line may appear twice.
    ///
    /// Read on the box with `log collect --device` or Console.app filtered to
    /// subsystem `com.moontv.app`, category `probe`; the simulator harness
    /// predicate `eventMessage CONTAINS "MTV-"` still matches.
    ///
    /// CHANGED 2026-09-24 (later): neither copy above could be read off the
    /// Apple TV, so each line also goes to Dart through
    /// [MoonTvProbeForwarder] and lands in the app's log, tagged `[native]`,
    /// where the uploaded diagnostic report carries it.
    @inline(__always)
    static func probe(_ message: @autoclosure () -> String) {
        #if DEBUG || MOONTV_PROBES
            let line = message()
            probeLogger.log("\(line, privacy: .public)")
            FileHandle.standardError.write(Data((line + "\n").utf8))
            MoonTvProbeForwarder.shared.enqueue(line)
        #endif
    }

    /// Where [probe] writes. Its own category, so a probe read can leave out
    /// [media] and [memory].
    static let probeLogger = Logger(subsystem: "com.moontv.app", category: "probe")

    /// Memory warnings, in every build including release: numbers only, so
    /// nothing of the viewer's. Read with `log show --predicate 'subsystem ==
    /// "com.moontv.app" AND category == "memory"'` from a sysdiagnose.
    static let memory = Logger(subsystem: "com.moontv.app", category: "memory")

    /// True when [probe] writes anything, so a caller can skip work that only
    /// exists to feed a probe.
    static var probesEnabled: Bool {
        #if DEBUG || MOONTV_PROBES
            return true
        #else
            return false
        #endif
    }
}

#if DEBUG || MOONTV_PROBES
    /// Carries every [MoonTvLog.probe] line to Dart, which appends it to the
    /// app's log (`lib/util/native_probe_channel.dart`), so the diagnostic
    /// report uploaded from the television carries the native probes too.
    ///
    /// WHY (measured 2026-09-24 on the profile build): the unified-log and
    /// stderr copies [MoonTvLog.probe] writes reach nothing the build machine
    /// can read. `devicectl device process launch --console` captured only
    /// "Launched application ... Waiting for the application to terminate",
    /// and the uploaded report, built from the Dart LogService ring, had no
    /// native `MTV-` line, so MTV-VTSR, MTV-VTFI, MTV-MFX, MTV-VOL, MTV-MEM
    /// and the rest could not be read off the device at all.
    ///
    /// Debug and profile builds only, the same gate as [MoonTvLog.probe]; a
    /// release build has neither this class nor its channel.
    ///
    /// Lines written before Dart says `ready` (the launch probe runs from
    /// `didFinishLaunching`, before the scene makes the Flutter controller)
    /// wait here, the newest [capacity] of them. After that each burst goes
    /// in one `lines` call, still through the same bounded array, so a main
    /// thread that is busy for a while costs the oldest lines and a count,
    /// never memory without bound.
    ///
    /// Threads: [enqueue] runs on whatever thread wrote the probe and only
    /// holds the lock long enough to append; every channel call happens on
    /// the main queue, where Flutter requires it, from [drain]. Drains run in
    /// main-queue order and each takes everything waiting, so lines reach
    /// Dart in the order they were written. Nothing is sent until Dart has
    /// asked, so no line is pushed at an isolate with no handler.
    final class MoonTvProbeForwarder: @unchecked Sendable {
        static let shared = MoonTvProbeForwarder()

        /// Shared with `lib/util/native_probe_channel.dart`
        /// (NativeProbeChannel.channelName).
        static let channelName = "moontv/native_probe"

        /// The most lines kept waiting for Dart.
        static let capacity = 200

        private let lock = NSLock()
        private var pending: [String] = []
        private var dropped = 0
        private var dartReady = false
        private var drainScheduled = false
        private var channel: FlutterMethodChannel?

        /// Any thread. Never waits for the main thread.
        func enqueue(_ line: String) {
            lock.lock()
            pending.append(line)
            if pending.count > Self.capacity {
                let excess = pending.count - Self.capacity
                pending.removeFirst(excess)
                dropped += excess
            }
            let schedule = dartReady && !drainScheduled
            if schedule { drainScheduled = true }
            lock.unlock()
            if schedule {
                DispatchQueue.main.async { self.drain() }
            }
        }

        /// Registers the channel. Called once from `attachFlutter`, with the
        /// other channels.
        @MainActor
        func attach(messenger: FlutterBinaryMessenger) {
            let channel = FlutterMethodChannel(
                name: Self.channelName, binaryMessenger: messenger)
            channel.setMethodCallHandler { [weak self] call, result in
                guard call.method == "ready" else {
                    result(FlutterMethodNotImplemented)
                    return
                }
                result(nil)
                self?.dartAttached()
            }
            lock.lock()
            self.channel = channel
            lock.unlock()
        }

        /// Main queue (the channel handler). Also covers a hot restart: the
        /// new isolate asks again and gets whatever is waiting.
        private func dartAttached() {
            lock.lock()
            dartReady = true
            lock.unlock()
            drain()
        }

        /// Main queue only.
        private func drain() {
            lock.lock()
            let lines = pending
            let lost = dropped
            pending = []
            dropped = 0
            drainScheduled = false
            let channel = self.channel
            lock.unlock()
            guard let channel, !lines.isEmpty || lost > 0 else { return }
            channel.invokeMethod("lines", arguments: ["lines": lines, "dropped": lost])
        }
    }
#endif

/// Hosts the Flutter view so a game controller can be kept away from the UI.
///
/// tvOS turns an extended gamepad's d-pad and face buttons into the same
/// presses the Siri Remote sends, and nothing below the OS can tell the two
/// apart. The one switch it offers is this view controller's
/// `controllerUserInteractionEnabled`, honoured for whatever sits in its
/// responder chain, so it has to be an ancestor of the Flutter view rather
/// than a sibling. The Siri Remote isn't a game controller to it and keeps
/// working either way. Starts ON, matching the preference default, until Dart
/// sends the stored value.
///
/// It started OFF until 2026-09-12. That meant a controller could not move
/// focus until somebody found the setting, and on the simulator it swallowed
/// keyboard input the moment you left the tvOS home screen, which looks like
/// an app that has frozen. Gameplay is unaffected either way:
/// AppleTvGameInputViewController is its own capture layer over the Flutter
/// view and sets this false for itself while a game runs.
final class GamepadNavigationHostViewController: GCEventViewController {
    let flutterViewController: FlutterViewController

    init(flutterViewController: FlutterViewController) {
        self.flutterViewController = flutterViewController
        super.init(nibName: nil, bundle: nil)
        controllerUserInteractionEnabled = true
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { nil }

    override func viewDidLoad() {
        super.viewDidLoad()
        addChild(flutterViewController)
        flutterViewController.view.frame = view.bounds
        flutterViewController.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(flutterViewController.view)
        flutterViewController.didMove(toParent: self)
    }
}

@main
class AppDelegate: FlutterAppDelegate {
    private var appleTvVideoChannel: AppleTvVideoChannel?
    private var livePreviewChannel: AppleTvLivePreviewChannel?
    /// "Two pictures": the second, silent picture (AppleTvSecondPictureChannel).
    private var secondPictureChannel: AppleTvSecondPictureChannel?
    /// The multi-picture grid's pictures (AppleTvGridChannel).
    private var gridChannel: AppleTvGridChannel?
    #if MOONTV_DIAG_GRID
    /// DIAGNOSTIC ONLY (multi-picture Phase 0): see AppleTvDiagGridChannel.
    private var diagGridChannel: AppleTvDiagGridChannel?
    #endif
    private var topShelfChannel: TopShelfChannel?
    /// Siri's requests (round 9): the App Intents shared with the phone,
    /// ios/Runner/Intents (MoonTvIntents.swift has the phrases).
    /// Siri is ON in household builds only (the owner 2026-11-17): the intents
    /// compile only with MOONTV_SIRI (build-tvos.sh debug and profile); in
    /// the App Store build this channel only keeps the store.
    private var shortcutsChannel: MoonTvShortcutsChannel?
    private var previewChannel: AppleTvPreviewChannel?
    /// The paused picture as one Flutter texture (see AppleTvStillFrameChannel).
    private var stillFrameChannel: AppleTvStillFrameChannel?
    private var systemChannel: AppleTvSystemChannel?
    private var audioChannel: AppleTvAudioChannel?
    /// What the screen can show may have changed (AppleTvDisplayEvents).
    private var displayEvents: AppleTvDisplayEvents?
    private var themeMusicChannel: AppleTvThemeMusicChannel?
    private var sfSymbolChannel: AppleTvSfSymbolChannel?
    private var gameChannel: AppleTvGameChannel?
    private var voiceSearchChannel: AppleTvVoiceSearchChannel?
    private var pressGate: SiriRemotePressGate?
    private var remoteCommandBridge: MoonTvRemoteCommandBridge?
    private var appBadgeChannel: AppBadgeChannel?
    /// Emergency alerts outside the app: the push token, the home's
    /// background refresh push and the Top Shelf's alerts file.
    private var alertsOutsideChannel: AlertsOutsideChannel?
    private var memoryMonitor: MoonTvMemoryMonitor?
    private var systemMuteChannel: MoonTvSystemMuteChannel?

    /// Registers the background refresh task, which Apple requires before
    /// launch finishes (BackgroundRefresh.registerLaunchHandler). Everything
    /// else launch does still happens in `attachFlutter`, from the scene.
    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        BackgroundRefresh.registerLaunchHandler()
        MoonTvMemoryMonitor.sweepEngineScratchAtLaunch()
        #if MOONTV_DIAG_GRID
            // Diagnostic build only: what the launch handed the process, so a proof can tell
            // whether `devicectl ... -e '{"MOONTV_TEST_MUTE":"1"}'` (or the argument) arrived.
            // Dart reads it itself (lib/util/launch_test_mute.dart).
            let launchInfo = ProcessInfo.processInfo
            MoonTvLog.probe(
                "MTV-REMOTE launch mute ask env=\(launchInfo.environment["MOONTV_TEST_MUTE"] ?? "-") "
                    + "argument=\(launchInfo.arguments.contains("MOONTV_TEST_MUTE=1") ? 1 : 0) "
                    + "arguments=\(launchInfo.arguments.count)")
        #endif
        EngineTrialSwitches.applyAtLaunch()
        let launched = super.application(application, didFinishLaunchingWithOptions: launchOptions)
        // Debug and profile builds on a real Apple TV only; an empty call in
        // release and on the simulator (see VideoEnhancementProbe).
        VideoEnhancementProbe.runAtLaunch()
        return launched
    }

    /// Everything launch used to do apart from building the window.
    ///
    /// The window moved to `SceneDelegate`, because tvOS 27 will not launch an
    /// app that was built against the 27 SDK and still makes its own window
    /// here. Only the window moved. The scene delegate creates the Flutter
    /// controller and the gamepad host that wraps it, puts them on screen, and
    /// calls straight back into this, so the press gate, the plugin
    /// registration and the channels below still run in the same order as
    /// before and each of them still holds for the reason written against it.
    @MainActor
    func attachFlutter(
        controller flutterViewController: FlutterViewController,
        gamepadHost: GamepadNavigationHostViewController
    ) {
        configureAudioSession()

        // DISABLED 2026-09-13. The gate is provably between the viewer's presses
        // and the app, and its own diagnostic says it guards nothing.
        //
        // Measured on the owner's simulator while he was trying to use the app: in one
        // ten minute window **78 arrow presses reached this gate and zero became
        // Flutter key events.** Every sample read `padIsTouched=0 clicked=0`, so
        // the gate's own stated blocking rule never fired. Something in the
        // delegate substitution is dropping them anyway.
        //
        // The likely mechanism, though the ruling does not depend on it: `upstream`
        // is a weak reference and UIKit holds its delegates weakly too, so if the
        // engine's delegate is retained only by these recognizers it is already
        // gone. Every forwarded call then silently takes the `??` default, and
        // three of those defaults are `false`, including
        // `shouldRecognizeSimultaneouslyWith`. Refusing simultaneous recognition
        // is a very plausible way to stop an arrow ever being delivered.
        // `install` also mutates the engine's own recognizers by setting
        // `minimumPressDuration`, which is a second way to change behaviour we do
        // not own.
        //
        // What the gate was for: blocking arrow presses tvOS synthesises from a
        // swipe on the Siri Remote touch surface. Its own comment set the test,
        // that lines with `padIsTouched=true` during a swipe would prove it load
        // bearing. Every line ever logged reads 0. On the evidence it guards
        // nothing and costs everything, so it is off until someone can show a
        // real swipe producing a press it needs to stop. That test needs a
        // physical Siri Remote, which nobody has had yet.
        //
        // The class and its tests are kept, not deleted, so re-enabling is one
        // line once there is hardware to settle the question on.
        _ = pressGate

        // FlutterAppDelegate only hands out registrars when the window's root
        // is a FlutterViewController, and the host sits there now, so plugins
        // register against the controller directly.
        GeneratedPluginRegistrant.register(with: flutterViewController)

        // Native probe lines to the app's log (debug and profile builds only;
        // see MoonTvProbeForwarder).
        #if DEBUG || MOONTV_PROBES
            MoonTvProbeForwarder.shared.attach(
                messenger: flutterViewController.binaryMessenger)
        #endif

        appleTvVideoChannel = AppleTvVideoChannel(
            messenger: flutterViewController.binaryMessenger,
            rootViewController: flutterViewController)
        // The unified live TV overlay's picture: the engine's render view as a
        // UiKitView, the same view type iOS and macOS use (see the surface
        // notes in AppleTvVideoChannel).
        if let registrar = flutterViewController.registrar(forPlugin: "moontv_aether_video") {
            registrar.register(
                AppleTvAetherVideoViewFactory(
                    messenger: flutterViewController.binaryMessenger,
                    wrapperProvider: { [weak self] in
                        self?.appleTvVideoChannel?.wrapperForPlatformView()
                    },
                    onCreated: { [weak self] view in
                        self?.appleTvVideoChannel?.noteSurfacePlatformView(view)
                    }),
                withId: AppleTvAetherVideoViewFactory.viewType)
        }
        topShelfChannel = TopShelfChannel(
            messenger: flutterViewController.binaryMessenger)
        shortcutsChannel = MoonTvShortcutsChannel(
            messenger: flutterViewController.binaryMessenger)
        previewChannel = AppleTvPreviewChannel(
            messenger: flutterViewController.binaryMessenger,
            textures: flutterViewController)
        // The paused frame handed to Flutter as a texture, so the panels that
        // open over a paused picture can draw real glass over it
        // (.spec/PANELS-OVER-PAUSED-PICTURE-2026-09-26.md).
        stillFrameChannel = AppleTvStillFrameChannel(
            messenger: flutterViewController.binaryMessenger,
            textures: flutterViewController,
            wrapperProvider: { [weak self] in
                self?.appleTvVideoChannel?.currentWrapper()
            })
        // The guide's corner preview: a second, muted engine instance in its
        // own platform view (see AppleTvLivePreviewChannel).
        livePreviewChannel = AppleTvLivePreviewChannel(
            messenger: flutterViewController.binaryMessenger,
            registrar: flutterViewController.registrar(forPlugin: "moontv_live_preview"))
        // "Two pictures": a second, silent, long-running engine in its own
        // platform view, beside the main picture (see
        // AppleTvSecondPictureChannel).
        secondPictureChannel = AppleTvSecondPictureChannel(
            messenger: flutterViewController.binaryMessenger,
            registrar: flutterViewController.registrar(forPlugin: "moontv_second_picture"))
        // The multi-picture grid: up to three more engines in one platform view, under the app's
        // UI (see AppleTvGridChannel).
        gridChannel = AppleTvGridChannel(
            messenger: flutterViewController.binaryMessenger,
            registrar: flutterViewController.registrar(forPlugin: "moontv_grid"))
        // Round 12: at 2 -> 3 the grid takes the small picture's running engine (no re-open).
        gridChannel?.secondPicture = secondPictureChannel
        // "Stay connected" (the owner 2026-11-14): the big picture takes a grid picture's or the small
        // picture's running engine (`AppleTvVideoChannel.adoptPicture`).
        appleTvVideoChannel?.gridChannel = gridChannel
        appleTvVideoChannel?.secondPicture = secondPictureChannel
        // And the guide's corner preview's (the owner 2026-11-21: "the preview picture ... should just
        // get bigger and take over the screen smoothly without retuning").
        appleTvVideoChannel?.livePreview = livePreviewChannel
        #if MOONTV_DIAG_GRID
        diagGridChannel = AppleTvDiagGridChannel(
            messenger: flutterViewController.binaryMessenger)
        // The exit memory trace's context: what Flutter's surface is drawn in (MTLPixelFormat 80
        // BGRA8Unorm, 8 bytes a pixel for 554 BGRA10_XR, wide gamut) and at what size.
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) { [weak flutterViewController] in
            guard let view = flutterViewController?.view else { return }
            let metal = view.layer as? CAMetalLayer
            MoonTvLog.probe(
                "MTV-MEMTRACE surface pixelFormat=\(metal.map { String($0.pixelFormat.rawValue) } ?? "-") "
                    + "drawable=\(metal.map { "\(Int($0.drawableSize.width))x\(Int($0.drawableSize.height))" } ?? "-") "
                    + "scale=\(view.contentScaleFactor) gamut=\(view.traitCollection.displayGamut.rawValue)")
        }
        #endif
        // Memory warnings: stop the corner preview and the small picture,
        // tell Dart to shed, and answer the Dart heartbeat's questions (see
        // MoonTvMemoryMonitor).
        memoryMonitor = MoonTvMemoryMonitor(
            messenger: flutterViewController.binaryMessenger,
            livePreview: livePreviewChannel,
            secondPicture: secondPictureChannel)
        systemChannel = AppleTvSystemChannel(
            messenger: flutterViewController.binaryMessenger,
            gamepadHost: gamepadHost)
        audioChannel = AppleTvAudioChannel(
            messenger: flutterViewController.binaryMessenger)
        displayEvents = AppleTvDisplayEvents(
            messenger: flutterViewController.binaryMessenger)
        // The sound going to nothing and back, for "Subtitles when muted"
        // (see MoonTvSystemMuteChannel).
        systemMuteChannel = MoonTvSystemMuteChannel(
            messenger: flutterViewController.binaryMessenger)
        themeMusicChannel = AppleTvThemeMusicChannel(
            messenger: flutterViewController.binaryMessenger)
        sfSymbolChannel = AppleTvSfSymbolChannel(
            messenger: flutterViewController.binaryMessenger)
        // Remote buttons Flutter does not deliver as keys: the "123" and
        // "four colours" presses and the Guide button's user activity. Built
        // before the scene delegate reads any launch activity, which it does
        // after this method returns.
        remoteCommandBridge = MoonTvRemoteCommandBridge(
            messenger: flutterViewController.binaryMessenger)
        installVoiceSearch(messenger: flutterViewController.binaryMessenger)
        // The number on the app icon (badge only; see AppBadgeChannel) and
        // the background refresh that keeps it and the Top Shelf current.
        appBadgeChannel = AppBadgeChannel(
            messenger: flutterViewController.binaryMessenger)
        alertsOutsideChannel = AlertsOutsideChannel(
            messenger: flutterViewController.binaryMessenger)
        BackgroundRefresh.shared.attach(messenger: flutterViewController.binaryMessenger)
        gameChannel = AppleTvGameChannel(
            messenger: flutterViewController.binaryMessenger,
            textures: flutterViewController,
            rootViewController: flutterViewController)
    }

    /// Puts the process in the audio session category Apple designates for
    /// media, once, before anything can make a sound.
    ///
    /// Apple, AVAudioSession.category: "An audio session category defines a set
    /// of audio behaviors for your app. The default category assigned to an
    /// audio session is soloAmbient."
    /// https://developer.apple.com/documentation/avfaudio/avaudiosession/category-swift.property
    /// The tvOS 26.5 SDK header AVFAudio.framework/Headers/
    /// AVAudioSessionTypes.h describes soloAmbient as "Use this category for
    /// background sounds. Other music will stop playing" and playback as "Use
    /// this category for music tracks." Until this call the app had no
    /// setCategory anywhere, so a television app played through the category
    /// meant for incidental sound.
    ///
    /// Since the 2026-10-11 audit (B-1) this is the ONLY launch-time writer and
    /// it goes through `MoonTvAudioSession`, the one owner of the session's
    /// configuration: the wrapper re-asserts through the same owner on each
    /// playback (voice search borrows the session and hands it back through
    /// it too), and the engine is told here, before the first `AetherEngine()`
    /// in the process, that the host owns the session, so it never writes the
    /// category itself. The paths that never reach the wrapper (the Top Shelf
    /// preview player, the guide's corner preview, the theme music channel)
    /// are covered by this declaration as before.
    ///
    /// The session is not activated here. Activation is owned by whatever
    /// starts making sound, which is the existing behaviour and is left alone.
    @MainActor
    private func configureAudioSession() {
        MoonTvAudioSession.shared.claimOwnership()
        // No sound behind the Home Screen or a sleeping Apple TV except music
        // and audiobooks, and nothing back by itself after an interruption
        // the app was away for, sleep included (the A12's weather
        // radio, 2026-12-01; BackgroundSoundGuard).
        BackgroundSoundGuard.shared.start()
    }

    /// Top Shelf's only way in, from either of the two places a URL can arrive
    /// now that scenes own the life cycle: the scene's connection options at
    /// launch, and `scene(_:openURLContexts:)` afterwards. UIKit no longer
    /// calls `application(_:open:options:)`, and nothing else on the box sends
    /// this app a URL, so a link dropped on this path is a show that quietly
    /// opens the home screen instead.
    @MainActor
    func deliverDeepLink(_ url: URL, isLaunch: Bool) {
        topShelfChannel?.deliverDeepLink(url, isLaunch: isLaunch)
    }

    /// The app-delegate form of the Guide activity.
    ///
    /// A scene-based app is sent `scene(_:continue:)` instead (SceneDelegate),
    /// and the 27 SDK marks this one deprecated from tvOS 26. It is here
    /// because Apple's "Providing channel navigation" article shows this form,
    /// and answering both costs one line. Anything that is not the guide goes
    /// to Flutter's own handling, as before.
    override func application(
        _ application: UIApplication,
        continue userActivity: NSUserActivity,
        restorationHandler: @escaping ([any UIUserActivityRestoring]?) -> Void
    ) -> Bool {
        if MoonTvRemoteCommandBridge.shared?.deliver(userActivity: userActivity) == true {
            return true
        }
        return super.application(
            application, continue: userActivity, restorationHandler: restorationHandler)
    }

    // MARK: - Emergency alerts outside the app (AlertsOutsideChannel)

    /// The push token, for the home's alert pushes (badge and the background
    /// refresh of the Top Shelf). Handed on to the plugins too.
    override func application(
        _ application: UIApplication,
        didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data
    ) {
        AlertsOutsideChannel.didRegister(deviceToken: deviceToken)
        super.application(
            application, didRegisterForRemoteNotificationsWithDeviceToken: deviceToken)
    }

    override func application(
        _ application: UIApplication,
        didFailToRegisterForRemoteNotificationsWithError error: Error
    ) {
        AlertsOutsideChannel.didFailToRegister(error)
        super.application(application, didFailToRegisterForRemoteNotificationsWithError: error)
    }

    /// The home's background push (`moontv.kind == "refresh"`): the alerts
    /// are asked for again and the shelf and the number rewritten. Anything
    /// else goes to the plugins as before.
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

    /// On-device voice search for the search screen. Self-contained on purpose:
    /// it needs nothing but a messenger, touches no window and no view
    /// controller, and can be called from wherever the app happens to set its
    /// channels up. Removing this one call removes the whole feature.
    private func installVoiceSearch(messenger: FlutterBinaryMessenger) {
        voiceSearchChannel = AppleTvVoiceSearchChannel(messenger: messenger)
    }
}

@MainActor
final class AppleTvSfSymbolChannel: NSObject {
    private let channel: FlutterMethodChannel

    init(messenger: FlutterBinaryMessenger) {
        channel = FlutterMethodChannel(
            name: "moonfin/sf_symbols", binaryMessenger: messenger)
        super.init()
        channel.setMethodCallHandler { [weak self] call, result in
            self?.handle(call, result: result)
        }
    }

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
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
            alpha: CGFloat(args["a"] as? Double ?? 1))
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
}

/// What the Swift host does when tvOS says memory is short.
///
/// Why. the owner, 2026-09-24: "There should be mechanisms to prevent runaway memory
/// usage." The app runs all evening on an Apple TV 4K (2nd gen), measured at
/// 842 to 974 MB during playback, and nothing in it answered a memory warning
/// (APP-MEMORY-LIMITS-AUDIT-2026-09-24 row M1). Fix F12 is this class.
///
/// On `UIApplication.didReceiveMemoryWarningNotification` it:
/// 1. logs the process's available memory (`os_proc_available_memory`) and
///    its footprint (`phys_footprint`, the figure the system judges), as a
///    probe and to `MoonTvLog.memory`, which release builds keep too;
/// 2. stops the guide's corner preview, a second engine
///    (`AppleTvLivePreviewChannel.closeForHost`, which also tells Dart so the
///    preview's tuner is given back);
///    and the small picture of "Two pictures", another
///    (`AppleTvSecondPictureChannel.closeForHost`);
/// 3. tells every engine in the process to shed
///    (`AetherEngine.shedMemoryInAllEngines()`, fix F16; see below);
/// 4. tells Dart (`memoryWarning` on `moontv/memory`), whose `MemoryPressure`
///    empties the image cache and broadcasts the shed to the rest of the app.
///    Flutter very likely forwards the same warning to its own observers as
///    well, which nobody has seen happen on tvOS 27; Dart treats the two as
///    one warning when they arrive within two seconds.
///
/// It also answers `snapshot` for the Dart memory heartbeat (fix F19's app
/// half; see `snapshot()`).
@MainActor
final class MoonTvMemoryMonitor {
    /// Shared with `lib/util/memory_pressure.dart` (MemoryPressure.channelName
    /// and its method names).
    enum Wire {
        static let channel = "moontv/memory"
        static let warning = "memoryWarning"
        static let snapshot = "snapshot"
        /// Dart asks: the current reduced-resource preference. Answers a
        /// Bool, or null below tvOS 27 where the preference does not exist.
        static let reducedResources = "reducedResources"
        /// The host tells Dart the preference changed:
        /// `{"reducedResources": Bool}`. Dart's handler ignores methods it
        /// does not know, so this is harmless until batch D2 listens for it.
        static let reducedResourcesChanged = "reducedResourcesChanged"
        /// Dart asks: how hot the box is now. Answers "nominal", "fair",
        /// "serious" or "critical" (audit A2; see `observeThermalState()`).
        static let thermalState = "thermalState"
        /// The host tells Dart the thermal state changed:
        /// `{"thermalState": String}`, one of the four words above.
        static let thermalStateChanged = "thermalStateChanged"
        /// Dart asks: available memory and footprint now, without the disk
        /// read `snapshot` makes (`MemoryPressure.availableMethod`). The
        /// room check for a second picture and the small picture's once a
        /// second watch ask it.
        static let available = "available"
        /// Dart asks every engine to give back what it can without stopping
        /// (`MemoryPressure.shedEnginesMethod`), before a second picture
        /// starts when memory is close. Arguments `{"reason": String}`.
        static let shedEngines = "shedEngines"
    }

    private let channel: FlutterMethodChannel
    private weak var livePreview: AppleTvLivePreviewChannel?
    private weak var secondPicture: AppleTvSecondPictureChannel?
    private var observer: NSObjectProtocol?
    private var reducedResourcesObserver: NSObjectProtocol?
    private var thermalObserver: NSObjectProtocol?
    private var warnings = 0

    /// App-lifetime today, but a block observer is removed with its token
    /// whatever the lifetime (audit 2026-10-11 B-14; the rule the project
    /// wrote down at SiriRemotePressGate).
    deinit {
        for token in [observer, reducedResourcesObserver, thermalObserver] {
            if let token { NotificationCenter.default.removeObserver(token) }
        }
    }

    init(
        messenger: FlutterBinaryMessenger, livePreview: AppleTvLivePreviewChannel?,
        secondPicture: AppleTvSecondPictureChannel? = nil
    ) {
        channel = FlutterMethodChannel(name: Wire.channel, binaryMessenger: messenger)
        self.livePreview = livePreview
        self.secondPicture = secondPicture
        channel.setMethodCallHandler { call, result in
            switch call.method {
            case Wire.snapshot:
                result(MoonTvMemoryMonitor.snapshot())
            case Wire.reducedResources:
                // Flutter delivers method calls on the platform thread,
                // which is the main thread.
                result(MainActor.assumeIsolated { MoonTvMemoryMonitor.reducedResources() })
            case Wire.thermalState:
                result(MoonTvMemoryMonitor.thermalWord(ProcessInfo.processInfo.thermalState))
            case Wire.available:
                var reading: [String: Any] = [
                    "availableBytes": NSNumber(value: MoonTvMemoryMonitor.availableBytes()),
                    "footprintBytes": MoonTvMemoryMonitor.footprintBytes()
                        .map { NSNumber(value: $0) } ?? NSNull(),
                ]
                // The box's own figures ride along (2026-10-24): the room
                // check and the small picture's watch judge on them too.
                if let box = MoonTvMemoryMonitor.boxMemory() {
                    reading.merge(box) { current, _ in current }
                }
                result(reading)
            #if MOONTV_DIAG_GRID
            case "memTrace":
                // Diagnostic build only: Dart's marks on the exit trace (MoonTvMemTrace).
                let args = call.arguments as? [String: Any]
                MoonTvMemTrace.shared.mark(
                    args?["what"] as? String ?? "dart",
                    seconds: (args?["seconds"] as? NSNumber)?.doubleValue ?? 6)
                result(nil)
            #endif
            case Wire.shedEngines:
                let args = call.arguments as? [String: Any]
                let reason = args?["reason"] as? String ?? "-"
                let shed = MainActor.assumeIsolated { MoonTvMemoryMonitor.shedEngines(reason: reason) }
                result([
                    "engines": NSNumber(value: shed.engines),
                    "scrubExtractors": NSNumber(value: shed.scrubExtractors),
                    "lookBehindStills": NSNumber(value: shed.lookBehindStills),
                ])
            default:
                result(FlutterMethodNotImplemented)
            }
        }
        observer = NotificationCenter.default.addObserver(
            forName: UIApplication.didReceiveMemoryWarningNotification,
            object: nil, queue: .main
        ) { [weak self] _ in
            MainActor.assumeIsolated {
                self?.didReceiveMemoryWarning()
            }
        }
        observeReducedResourceUsage()
        observeThermalState()
    }

    // MARK: - Thermal state (audit A2)

    /// How hot the box is, so the optional video (the home screen's trailer
    /// and the guide's corner preview, each a second decoder) backs off
    /// before the system has to slow everything down.
    ///
    /// Apple, ProcessInfo.thermalState (tvOS 11.0): "At higher thermal states
    /// your app should reduce usage of system resources."
    /// https://developer.apple.com/documentation/foundation/processinfo/thermalstate-swift.property
    /// NSProcessInfo.h, 27 SDK, of thermalStateDidChangeNotification: "To
    /// receive this notification, you must access the `thermalState` property
    /// prior to registering for the notification", and "This notification is
    /// posted on the global dispatch queue", so the state is read (and
    /// logged) first and the observer asks for the main queue.
    ///
    /// Host half only, as the reduced-resource preference above is: the
    /// state is logged at launch and on every change, and sent to Dart as
    /// `thermalStateChanged`. `MemoryPressure` (lib/util/memory_pressure.dart)
    /// counts serious and critical as short of room, which holds trailers and
    /// closes the corner preview. The engine's own super-resolution stage
    /// already stops on heat (SuperResolutionStage.swift); nothing here
    /// touches the programme being watched.
    private func observeThermalState() {
        logThermalState(ProcessInfo.processInfo.thermalState, at: "launch")
        thermalObserver = NotificationCenter.default.addObserver(
            forName: ProcessInfo.thermalStateDidChangeNotification,
            object: nil, queue: .main
        ) { [weak self] _ in
            MainActor.assumeIsolated {
                self?.thermalStateDidChange()
            }
        }
    }

    private func thermalStateDidChange() {
        let state = ProcessInfo.processInfo.thermalState
        logThermalState(state, at: "change")
        channel.invokeMethod(
            Wire.thermalStateChanged,
            arguments: ["thermalState": Self.thermalWord(state)])
    }

    private func logThermalState(_ state: ProcessInfo.ThermalState, at moment: String) {
        let word = Self.thermalWord(state)
        MoonTvLog.probe("MTV-MEM thermal=\(word) at=\(moment)")
        MoonTvLog.memory.notice(
            "thermal=\(word, privacy: .public) at=\(moment, privacy: .public)")
    }

    /// The state as the word Dart reads (`MemoryPressure.thermalStateMethod`).
    /// An unknown future case reads as "nominal", which changes nothing.
    nonisolated static func thermalWord(_ state: ProcessInfo.ThermalState) -> String {
        switch state {
        case .nominal: return "nominal"
        case .fair: return "fair"
        case .serious: return "serious"
        case .critical: return "critical"
        @unknown default: return "nominal"
        }
    }

    // MARK: - Reduced resource usage (tvOS 27)

    /// tvOS 27's "please do less" preference (plan batch H4, section 4.5).
    ///
    /// Apple, UIApplication.systemPrefersReducedResourceUsage (tvOS 27.0):
    /// "When this value is YES, the system has entered a state where it would
    /// prefer apps to scale back resource-intensive work", for example
    /// "lower-resolution assets or fewer simultaneous operations" and "Defer
    /// or shrink non-essential background work, such as prefetching"; "From
    /// other contexts, observe
    /// UIApplication/systemPrefersReducedResourceUsageDidChangeNotification
    /// and re-read this property" (UIApplication.h, 27 SDK;
    /// developer.apple.com/documentation/uikit/uiapplication/systemprefersreducedresourceusage).
    /// The notification's "userInfo dictionary is empty. Re-read
    /// systemPrefersReducedResourceUsage to get the new value", and "Avoid
    /// performing or scheduling expensive work directly in the handler"
    /// (developer.apple.com/documentation/uikit/uiapplication/systemprefersreducedresourceusagedidchangenotification),
    /// so the handler here only reads, logs and sends one message.
    ///
    /// When tvOS sets it on an Apple TV is not documented, so the value is
    /// logged at launch and on every change, in every build (to
    /// `MoonTvLog.memory`, a Boolean only) and as an `MTV-MEM` probe.
    ///
    /// Host half only. The Dart half (batch D2: `MemoryPressure` treating it
    /// as constrained) reads `reducedResources` at start and listens for
    /// `reducedResourcesChanged`; until then nothing acts on it.
    private func observeReducedResourceUsage() {
        guard #available(tvOS 27.0, *) else {
            MoonTvLog.probe("MTV-MEM reducedResources=n/a at=launch (below tvOS 27)")
            return
        }
        logReducedResources(UIApplication.shared.systemPrefersReducedResourceUsage, at: "launch")
        reducedResourcesObserver = NotificationCenter.default.addObserver(
            forName: UIApplication.systemPrefersReducedResourceUsageDidChangeNotification,
            object: nil, queue: .main
        ) { [weak self] _ in
            MainActor.assumeIsolated {
                self?.reducedResourceUsageDidChange()
            }
        }
    }

    @available(tvOS 27.0, *)
    private func reducedResourceUsageDidChange() {
        let reduced = UIApplication.shared.systemPrefersReducedResourceUsage
        logReducedResources(reduced, at: "change")
        channel.invokeMethod(
            Wire.reducedResourcesChanged,
            arguments: ["reducedResources": NSNumber(value: reduced)])
    }

    private func logReducedResources(_ reduced: Bool, at moment: String) {
        MoonTvLog.probe("MTV-MEM reducedResources=\(reduced ? 1 : 0) at=\(moment)")
        MoonTvLog.memory.notice(
            "reducedResources=\(reduced, privacy: .public) at=\(moment, privacy: .public)")
    }

    /// The preference now, or nil below tvOS 27.
    static func reducedResources() -> Bool? {
        if #available(tvOS 27.0, *) {
            return UIApplication.shared.systemPrefersReducedResourceUsage
        }
        return nil
    }

    private func didReceiveMemoryWarning() {
        warnings += 1
        let available = Self.availableBytes()
        let footprint = Self.footprintBytes()
        let availableMB = available >> 20
        let footprintMB = footprint.map { $0 >> 20 } ?? -1
        // The box's figures too (2026-10-24): a warning with the process
        // still at 1,100 MB available and the box at 150 is the HDR case.
        let box = Self.boxMemory()
        let boxAvailMB = (box?["boxAvailableBytes"] as? NSNumber).map { $0.int64Value >> 20 } ?? -1
        MoonTvLog.probe(
            "MTV-MEM warning n=\(warnings) availMB=\(availableMB) footprintMB=\(footprintMB) "
                + Self.ledgerFragment() + " " + Self.boxFragment(box))
        MoonTvLog.memory.notice(
            """
            memory warning n=\(self.warnings, privacy: .public) \
            availMB=\(availableMB, privacy: .public) \
            footprintMB=\(footprintMB, privacy: .public) \
            boxAvailMB=\(boxAvailMB, privacy: .public)
            """)

        livePreview?.closeForHost(reason: "memory")
        // The small picture of "Two pictures" is the same kind of second
        // decode, and it goes before anything the viewer is watching big;
        // Dart gives its channel back and says so in one line.
        secondPicture?.closeForHost(reason: "memory")

        // Fix F16: every engine alive in the process drops its scrub
        // extractors (and their FrameCaches) and the BypassSampler's
        // look-behind stills, and live reader connections that start in the
        // next 10 minutes run at a 32 MB window instead of 64 MB. Nothing is
        // stopped or reloaded. Called through the engine's own registry, not
        // `AetherPlayerWrapper.sharedEngine()`, because that accessor CREATES
        // an engine when there is none, which is the last thing to do during
        // a memory warning. The engine logs its own `shedMemory:` line.
        let shed = AetherEngine.shedMemoryInAllEngines()
        let extractors = shed.reduce(0) { $0 + $1.scrubExtractors }
        let stills = shed.reduce(0) { $0 + $1.lookBehindStills }
        MoonTvLog.probe(
            "MTV-MEM engine shed engines=\(shed.count) scrubExtractors=\(extractors) lookBehindStills=\(stills)")
        MoonTvLog.memory.notice(
            """
            engine shed engines=\(shed.count, privacy: .public) \
            scrubExtractors=\(extractors, privacy: .public) \
            lookBehindStills=\(stills, privacy: .public)
            """)

        var arguments: [String: Any] = [
            "availableBytes": NSNumber(value: available),
            "footprintBytes": footprint.map { NSNumber(value: $0) } ?? NSNull(),
            "count": NSNumber(value: warnings),
        ]
        if let box { arguments.merge(box) { current, _ in current } }
        channel.invokeMethod(Wire.warning, arguments: arguments)
    }

    /// Every engine gives back what it can without stopping, on Dart's
    /// request before a second picture starts (the room check in
    /// `MemoryPressure.roomForSecondDecode`). The same engine call as a
    /// warning's step 3; the guide's preview is closed by Dart itself.
    static func shedEngines(reason: String)
        -> (engines: Int, scrubExtractors: Int, lookBehindStills: Int)
    {
        let shed = AetherEngine.shedMemoryInAllEngines()
        let extractors = shed.reduce(0) { $0 + $1.scrubExtractors }
        let stills = shed.reduce(0) { $0 + $1.lookBehindStills }
        MoonTvLog.probe(
            "MTV-MEM engine shed reason=\(reason) engines=\(shed.count) "
                + "scrubExtractors=\(extractors) lookBehindStills=\(stills)")
        return (shed.count, extractors, stills)
    }

    /// What the footprint is made of, from the kernel's `task_vm_info`
    /// ledgers (2026-09-27): memory tagged graphics and media, and the
    /// process's peak footprint. Which allocations the system tags which way
    /// is Apple's; GPU and video memory is the expectation, not verified.
    /// The one-live-picture footprint on this box was about 1.1 GB with only
    /// about 450 MB of it malloc, compressed and file-backed memory
    /// (memprobe 2026-09-27 20:20:54: physFP=1096 vmInt=234 vmCmp=155
    /// vmExt=62), so the rest has never had a name.
    nonisolated static func ledgers() -> (graphics: Int64, media: Int64, peak: Int64)? {
        var info = task_vm_info_data_t()
        var count = mach_msg_type_number_t(
            MemoryLayout<task_vm_info_data_t>.size / MemoryLayout<integer_t>.size)
        let kr = withUnsafeMutablePointer(to: &info) {
            $0.withMemoryRebound(to: integer_t.self, capacity: Int(count)) {
                task_info(mach_task_self_, task_flavor_t(TASK_VM_INFO), $0, &count)
            }
        }
        guard kr == KERN_SUCCESS else { return nil }
        return (
            graphics: info.ledger_tag_graphics_footprint
                + info.ledger_tag_graphics_footprint_compressed,
            media: info.ledger_tag_media_footprint + info.ledger_tag_media_footprint_compressed,
            peak: info.ledger_phys_footprint_peak)
    }

    /// `gfxMB=.. mediaMB=.. peakMB=..` for a probe line, or empty.
    nonisolated static func ledgerFragment() -> String {
        guard let l = ledgers() else { return "" }
        return "gfxMB=\(l.graphics >> 20) mediaMB=\(l.media >> 20) peakMB=\(l.peak >> 20)"
    }

    /// The numbers the Dart memory heartbeat logs every five minutes (fix
    /// F19's app half, `MemoryPressure.writeHeartbeat`): available memory,
    /// footprint, and the free space on the volume the live rewind buffer
    /// spools to. Footprint plus available is roughly the limit the system
    /// kills this app at, which has never been measured on the Apple TV.
    /// Asked only while diagnostic logging is on.
    nonisolated static func snapshot() -> [String: Any] {
        var map: [String: Any] = [
            "availableBytes": NSNumber(value: availableBytes()),
            "footprintBytes": footprintBytes().map { NSNumber(value: $0) } ?? NSNull(),
            "freeDiskBytes": AetherPlayerWrapper.tmpVolumeAvailableBytes()
                .map { NSNumber(value: $0) } ?? NSNull(),
        ]
        if let l = ledgers() {
            map["graphicsBytes"] = NSNumber(value: l.graphics)
            map["mediaBytes"] = NSNumber(value: l.media)
            map["peakFootprintBytes"] = NSNumber(value: l.peak)
        }
        // The box's figures (2026-10-24); an older Dart side ignores keys it
        // does not know.
        if let box = boxMemory() {
            map.merge(box) { current, _ in current }
        }
        return map
    }

    // MARK: - Box-wide memory (2026-10-24)

    /// What the whole Apple TV has left, not just this process.
    ///
    /// WHY. The kill of 2026-10-24 12:35:45 local time (JetsamEvent, reason
    /// vm-pageshortage, largest process Runner) came with
    /// `os_proc_available_memory()` still answering 1,150 to 1,300 MB for
    /// this process: the box had 19 MB free, because the system render server
    /// (backboardd, about 900 MB with a 4K HDR clip on the CALM! channel
    /// against about 450 with an SDR one) and the AVPlayer daemons (about
    /// 750 MB) held the rest of the A12's 3 GB. The process figure cannot see
    /// that. `host_statistics64(HOST_VM_INFO64)` can: it reads the same page
    /// counters the kernel's memorystatus (jetsam) judges on.
    ///
    /// `boxAvailableBytes` is INFERRED from XNU's source, not yet measured
    /// against a kill on this box. osfmk/vm/vm_page.h, `VM_CHECK_MEMORYSTATUS`
    /// under CONFIG_JETSAM, hands memorystatus
    /// `vm_page_pageable_external_count + vm_page_free_count +
    /// VM_PAGE_SECLUDED_COUNT_OVER_TARGET() + (VM_DYNAMIC_PAGING_ENABLED() ?
    /// 0 : vm_page_purgeable_count)`. In the host statistics (osfmk/kern/
    /// host.c) `free_count` is `vm_page_free_count + speculative_count` and
    /// `external_page_count` is the pageable external count, so the figure
    /// here is: free less speculative, plus file-backed (external), plus
    /// purgeable only while the compressor holds no pages (dynamic paging off
    /// is the no-compressor case; on this box the compressor is always on, so
    /// purgeable is not counted). Secluded pages are not readable from user
    /// space and are left out. The kill line is 5 % of RAM
    /// (bsd/kern/kern_memorystatus.c, MEMORYSTATUS_CRITICAL_PERCENTAGE_SMALL
    /// 5), about 150 MB here, and the pressure (warning) line three times
    /// that. The one kill on record fits: free 1,226 + fileBacked 8,884 pages
    /// of 16 KB = 158 MB at the kill. Every part is sent as well, so the
    /// device log can show which one moved.
    ///
    /// Keys, all bytes as NSNumber: boxAvailableBytes (the derived figure),
    /// boxFreeBytes (free less speculative), boxSpeculativeBytes,
    /// boxFileBytes (external, file-backed), boxPurgeableBytes, boxWiredBytes,
    /// boxCompressedBytes (pages held by the compressor), boxActiveBytes,
    /// boxInactiveBytes, boxTotalBytes (ProcessInfo.physicalMemory) and
    /// boxPageSize. Nil if the kernel call fails.
    nonisolated static func boxMemory() -> [String: Any]? {
        var stats = vm_statistics64_data_t()
        var count = mach_msg_type_number_t(
            MemoryLayout<vm_statistics64_data_t>.size / MemoryLayout<integer_t>.size)
        let host = mach_host_self()
        defer { _ = mach_port_deallocate(mach_task_self_, host) }
        let kr = withUnsafeMutablePointer(to: &stats) {
            $0.withMemoryRebound(to: integer_t.self, capacity: Int(count)) {
                host_statistics64(host, host_flavor_t(HOST_VM_INFO64), $0, &count)
            }
        }
        guard kr == KERN_SUCCESS else { return nil }
        let page = Int64(vm_kernel_page_size)
        let speculative = Int64(stats.speculative_count)
        let free = max(Int64(stats.free_count) - speculative, 0)
        let file = Int64(stats.external_page_count)
        let purgeable = Int64(stats.purgeable_count)
        let compressed = Int64(stats.compressor_page_count)
        let available = free + file + (compressed == 0 ? purgeable : 0)
        return [
            "boxAvailableBytes": NSNumber(value: available * page),
            "boxFreeBytes": NSNumber(value: free * page),
            "boxSpeculativeBytes": NSNumber(value: speculative * page),
            "boxFileBytes": NSNumber(value: file * page),
            "boxPurgeableBytes": NSNumber(value: purgeable * page),
            "boxWiredBytes": NSNumber(value: Int64(stats.wire_count) * page),
            "boxCompressedBytes": NSNumber(value: compressed * page),
            "boxActiveBytes": NSNumber(value: Int64(stats.active_count) * page),
            "boxInactiveBytes": NSNumber(value: Int64(stats.inactive_count) * page),
            "boxTotalBytes": NSNumber(value: Int64(ProcessInfo.processInfo.physicalMemory)),
            "boxPageSize": NSNumber(value: page),
        ]
    }

    /// `boxAvailMB=.. boxFreeMB=.. boxFileMB=.. boxWiredMB=.. boxCompressedMB=..`
    /// for a probe line, or `box=n/a`.
    nonisolated static func boxFragment(_ box: [String: Any]?) -> String {
        guard let box else { return "box=n/a" }
        func mb(_ key: String) -> Int64 {
            ((box[key] as? NSNumber)?.int64Value ?? -1) >> 20
        }
        return "boxAvailMB=\(mb("boxAvailableBytes")) boxFreeMB=\(mb("boxFreeBytes")) "
            + "boxFileMB=\(mb("boxFileBytes")) boxWiredMB=\(mb("boxWiredBytes")) "
            + "boxCompressedMB=\(mb("boxCompressedBytes"))"
    }

    /// Fix F17: delete the engine scratch (`<tmp>/aether-segments/`) that a
    /// crash or a memory kill left behind: loopback segment caches and DVR
    /// rings, a recording's ring being up to several GB. Called from
    /// `application(_:didFinishLaunchingWithOptions:)`, before the scene
    /// connects and so before any engine exists.
    ///
    /// Off the main thread, so launch does not wait on file deletion. That is
    /// safe even if an engine loads while it runs: engines claim a scratch
    /// directory before creating it, and `AetherEngine.sweepScratch()` never
    /// deletes a claimed one. The engine logs `[AetherEngine] scratch sweep:`
    /// and repeats it once at the first playback, where the diagnostic log's
    /// engine-line forwarding (on only while diagnostic logging is on) can
    /// carry it into an upload; at launch no forwarding handler exists yet.
    nonisolated static func sweepEngineScratchAtLaunch() {
        DispatchQueue.global(qos: .utility).async {
            let result = AetherEngine.sweepScratch()
            let removedMB = result.removedBytes >> 20
            MoonTvLog.probe(
                "MTV-MEM scratch sweep removed=\(result.removedEntries) removedMB=\(removedMB) "
                    + "kept=\(result.keptOwnedEntries) failed=\(result.failedEntries)")
            MoonTvLog.memory.notice(
                """
                scratch sweep removed=\(result.removedEntries, privacy: .public) \
                removedMB=\(removedMB, privacy: .public) \
                kept=\(result.keptOwnedEntries, privacy: .public) \
                failed=\(result.failedEntries, privacy: .public)
                """)
        }
    }

    /// `os_proc_available_memory()`: how much more this process may use
    /// before the system limit, in bytes. tvOS 13 and later.
    nonisolated static func availableBytes() -> Int64 {
        Int64(os_proc_available_memory())
    }

    /// The process's `phys_footprint` in bytes, the figure the system's
    /// memory limit is judged against; nil if the kernel call fails. The same
    /// `task_vm_info` read the engine's own probe makes
    /// (AetherEngine+Diagnostics.swift `vmBreakdownMB`), which the host cannot
    /// call because it is internal to the engine.
    nonisolated static func footprintBytes() -> Int64? {
        var info = task_vm_info_data_t()
        var count = mach_msg_type_number_t(
            MemoryLayout<task_vm_info_data_t>.size / MemoryLayout<integer_t>.size)
        let kr = withUnsafeMutablePointer(to: &info) {
            $0.withMemoryRebound(to: integer_t.self, capacity: Int(count)) {
                task_info(mach_task_self_, task_flavor_t(TASK_VM_INFO), $0, &count)
            }
        }
        guard kr == KERN_SUCCESS else { return nil }
        return Int64(info.phys_footprint)
    }
}

#if MOONTV_DIAG_GRID
    /// DIAGNOSTIC BUILD ONLY (the test remote's build; MOONTV_DIAG_GRID is never on a real or
    /// store build). Where the footprint goes while a player screen closes (2026-11-21, the A12
    /// leaving a 4K Dolby Vision film: 1,692 MB with gfxMB=909 1.3 s after Back, against about
    /// 950 MB all through the film; the app gone at that moment on 11-20). The heartbeat and the
    /// memory warning say only the total, once; this samples the footprint and the graphics
    /// ledger every 40 ms off the main thread for a few seconds after each `mark`, says which VM
    /// tags grew when the footprint jumps (IOSurface 88, IOAccelerator 100, IOKit 21, malloc 1 to
    /// 13, CoreAnimation 51...), and keeps the peak. Every line is `MTV-MEMTRACE`.
    final class MoonTvMemTrace: @unchecked Sendable {
        static let shared = MoonTvMemTrace()
        private let queue = DispatchQueue(label: "moontv.memtrace", qos: .userInitiated)
        private var timer: DispatchSourceTimer?
        private var started = 0.0
        private var deadline = 0.0
        private var lastLoggedMB: Int64 = -1
        private var lastLoggedAt = -1.0
        private var lastWalkMB: Int64 = -1
        private var walks = 0
        private var peakMB: Int64 = 0
        private var peakLine = ""

        /// Any thread. Starts a window of `seconds`, or stretches the running one, and logs
        /// `what` with the figures at this instant.
        func mark(_ what: String, seconds: Double = 6) {
            queue.async { self.markOnQueue(what, seconds: seconds) }
        }

        private func markOnQueue(_ what: String, seconds: Double) {
            let now = CACurrentMediaTime()
            if timer == nil {
                started = now
                lastLoggedMB = -1
                lastLoggedAt = -1
                lastWalkMB = -1
                walks = 0
                peakMB = 0
                peakLine = ""
                let t = DispatchSource.makeTimerSource(queue: queue)
                t.schedule(deadline: .now(), repeating: .milliseconds(40))
                t.setEventHandler { [weak self] in self?.tick() }
                timer = t
                t.resume()
            }
            deadline = max(deadline, now + seconds)
            let (fp, gfx) = Self.reading()
            MoonTvLog.probe(
                "MTV-MEMTRACE mark \(what) t+\(Int((now - started) * 1000))ms fpMB=\(fp) gfxMB=\(gfx) "
                    + "availMB=\(MoonTvMemoryMonitor.availableBytes() >> 20)")
        }

        private func tick() {
            let now = CACurrentMediaTime()
            let (fp, gfx) = Self.reading()
            let ms = Int((now - started) * 1000)
            if fp > peakMB {
                peakMB = fp
                peakLine = "t+\(ms)ms fpMB=\(fp) gfxMB=\(gfx)"
            }
            let jumped = lastLoggedMB >= 0 && abs(fp - lastLoggedMB) >= 24
            if lastLoggedMB < 0 || jumped || now - lastLoggedAt >= 0.5 {
                var tags = ""
                // A region walk costs a few milliseconds: only when the footprint has grown
                // 48 MB past the last walk, at most 12 times a window.
                if lastWalkMB < 0 || (fp - lastWalkMB >= 48 && walks < 12) {
                    tags = " tags=" + Self.tagSummary()
                    lastWalkMB = fp
                    walks += 1
                    if fp >= peakMB { peakLine = "t+\(ms)ms fpMB=\(fp) gfxMB=\(gfx)\(tags)" }
                }
                MoonTvLog.probe(
                    "MTV-MEMTRACE t+\(ms)ms fpMB=\(fp) gfxMB=\(gfx) "
                        + "availMB=\(MoonTvMemoryMonitor.availableBytes() >> 20)\(tags)")
                lastLoggedMB = fp
                lastLoggedAt = now
            }
            if now >= deadline {
                timer?.cancel()
                timer = nil
                MoonTvLog.probe("MTV-MEMTRACE end after \(ms)ms peak \(peakLine)")
            }
        }

        private static func reading() -> (fp: Int64, gfx: Int64) {
            let fp = (MoonTvMemoryMonitor.footprintBytes() ?? 0) >> 20
            let gfx = (MoonTvMemoryMonitor.ledgers()?.graphics ?? 0) >> 20
            return (fp, gfx)
        }

        /// Resident and swapped-out (compressed) pages of the whole address space by VM user
        /// tag, the six largest in MB: `88:612,100:120,1-13:180,...` (1-13 is every malloc zone).
        static func tagSummary() -> String {
            var totals: [Int: UInt64] = [:]
            var address: vm_address_t = 0
            var depth: natural_t = 0
            let page = UInt64(vm_kernel_page_size)
            for _ in 0..<20_000 {
                var size: vm_size_t = 0
                var info = vm_region_submap_info_data_64_t()
                var count = mach_msg_type_number_t(
                    MemoryLayout<vm_region_submap_info_data_64_t>.size / MemoryLayout<natural_t>.size)
                let kr = withUnsafeMutablePointer(to: &info) {
                    $0.withMemoryRebound(to: Int32.self, capacity: Int(count)) {
                        vm_region_recurse_64(mach_task_self_, &address, &size, &depth, $0, &count)
                    }
                }
                if kr != KERN_SUCCESS { break }
                // A submap is the shared library cache: the same pages in every process, not
                // this one's footprint. Stepped over, not entered.
                if info.is_submap != 0 {
                    address += size
                    continue
                }
                let tag = Int(info.user_tag)
                let key = (1...13).contains(tag) ? 1 : tag
                let pages = UInt64(info.pages_resident) + UInt64(info.pages_swapped_out)
                if Int32(info.share_mode) != SM_EMPTY, pages > 0 {
                    totals[key, default: 0] += pages * page
                }
                address += size
            }
            return totals.sorted { $0.value > $1.value }.prefix(6)
                .map { "\($0.key == 1 ? "1-13" : String($0.key)):\($0.value >> 20)" }
                .joined(separator: ",")
        }
    }
#endif

/// The engine's dark-shipped trials (the tvOS 27 Receiver stages 1 to 3 and
/// Dim Flashing Lights on the software route, .spec/TVOS27-FULL-ADOPTION-PLAN
/// section 4.5) are each one Bool in `UserDefaults.standard` that the engine
/// reads when it is made, default off. tvOS has no `defaults write`, so the
/// diag build's test remote sets them (`/engine-switch`, which writes through
/// shared_preferences, so under the "flutter." prefix) and this copies them
/// to the engine's own keys at launch, before any engine exists. A key the
/// remote never wrote is left alone, so a real or store build (no remote)
/// changes nothing. Takes effect at the next launch.
enum EngineTrialSwitches {
    static let keys = [
        "AetherEngineExperimentalReceiverTrickPlay",
        "AetherEngineExperimentalReceiverAudio",
        "AetherEngineExperimentalReceiverVideo",
        "AetherEngineExperimentalFlashingLights",
    ]

    static func applyAtLaunch(_ defaults: UserDefaults = .standard) {
        for key in keys {
            guard let on = defaults.object(forKey: "flutter." + key) as? Bool else { continue }
            defaults.set(on, forKey: key)
            NSLog("MTV-ENGINE-SWITCH %@=%@", key, on ? "on" : "off")
        }
    }
}
