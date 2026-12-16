import Flutter
import UIKit

/// The Flutter view controller, with one addition: the remote buttons the
/// engine has no way to deliver.
///
/// The fluttertv engine installs a press recognizer for each press type it
/// knows (the four arrows, Select, Menu, Play/Pause, Page Up and Page Down)
/// and forwards key presses from a hardware keyboard through its keymap. A
/// press of any OTHER type, with no keyboard key behind it, falls through the
/// engine as a key with code 0 and is swallowed (measured for a key-less Menu
/// press on 2026-09-13, `.spec/REMOTE-BUTTON-MAP.md`). tvOS 18.1 added two
/// such types, the "123" button (32) and the "four colours" button (33), and
/// this is the only place they are still visible: after `super` they are
/// gone.
///
/// So a press of that kind is taken here and sent to Dart through
/// `MoonTvRemoteCommandBridge`, and is NOT passed to `super`. Every other
/// press is passed to `super` exactly as it arrived: the same set, the same
/// event, the same call. The Siri Remote only ever sends types the engine
/// owns, so for it this class is a pass-through (plus a probe line in a
/// diagnostic build).
///
/// UNVERIFIED ON HARDWARE. That this override is reached at all for a type 32
/// or 33 press is inferred from the responder chain (FlutterView, then this
/// controller). If the probe shows no `MTV-CMD native press type=32` line
/// when the 123 button is pressed, the fallback the design names is a
/// `UITapGestureRecognizer` with `allowedPressTypes = [32, 33]` on the
/// gamepad host's view.
///
/// It also finishes the engine's own way out at the app's root: see
/// [dismiss(animated:completion:)].
final class MoonTvFlutterViewController: FlutterViewController {
    /// Press types the engine has a recognizer for. Anything outside this set
    /// with no keyboard key is one the engine would swallow.
    static let engineOwnedPressTypes: Set<Int> = [0, 1, 2, 3, 4, 5, 6, 30, 31]

    /// Presses this controller took on `pressesBegan`, so their later phases
    /// are taken too. Half a press reaching the engine (an end with no begin)
    /// is exactly the kind of thing that confuses a key state machine.
    private var bridgedPresses = Set<UIPress>()

    static func isBridged(_ press: UIPress) -> Bool {
        press.key == nil && !engineOwnedPressTypes.contains(press.type.rawValue)
    }

    override func pressesBegan(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        if MoonTvLog.probesEnabled {
            for press in presses { Self.probe(press, phase: "begin") }
        }
        let own = presses.filter { Self.isBridged($0) }
        if own.isEmpty {
            super.pressesBegan(presses, with: event)
            return
        }
        for press in own {
            bridgedPresses.insert(press)
            MoonTvRemoteCommandBridge.shared?.send(
                source: "press", name: "press", raw: press.type.rawValue, phase: "begin")
        }
        let rest = presses.subtracting(own)
        if !rest.isEmpty { super.pressesBegan(rest, with: event) }
    }

    override func pressesChanged(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        let own = presses.intersection(bridgedPresses)
        if own.isEmpty {
            super.pressesChanged(presses, with: event)
            return
        }
        let rest = presses.subtracting(own)
        if !rest.isEmpty { super.pressesChanged(rest, with: event) }
    }

    override func pressesEnded(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        if MoonTvLog.probesEnabled {
            for press in presses { Self.probe(press, phase: "end") }
        }
        let own = presses.intersection(bridgedPresses)
        if own.isEmpty {
            super.pressesEnded(presses, with: event)
            return
        }
        finishBridged(own, phase: "end")
        let rest = presses.subtracting(own)
        if !rest.isEmpty { super.pressesEnded(rest, with: event) }
    }

    override func pressesCancelled(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        let own = presses.intersection(bridgedPresses)
        if own.isEmpty {
            super.pressesCancelled(presses, with: event)
            return
        }
        finishBridged(own, phase: "cancel")
        let rest = presses.subtracting(own)
        if !rest.isEmpty { super.pressesCancelled(rest, with: event) }
    }

    /// The end or cancel of presses this controller took: sent, and forgotten.
    private func finishBridged(_ own: Set<UIPress>, phase: String) {
        for press in own {
            bridgedPresses.remove(press)
            MoonTvRemoteCommandBridge.shared?.send(
                source: "press", name: "press", raw: press.type.rawValue, phase: phase)
        }
    }

    // MARK: Back at the app's first screen

    /// The channel the root-Back fallback is reported on. Shared with
    /// `lib/app.dart` (`_rootBackChannel`).
    static let rootBackChannelName = "moontv/root_back"

    /// How long after asking tvOS for the Home Screen the app may still be in
    /// front before the ask counts as not taken. tvOS resigns the app active
    /// as the suspend begins, well inside this.
    static let rootBackGrace: TimeInterval = 1.5

    /// Set when the app resigns active, so a check that runs after the app
    /// came back from the Home Screen never mistakes that for a failure.
    private var resignedSinceRootBack = false
    private var resignObserver: NSObjectProtocol?

    /// THE TVOS WAY OUT, finished. the owner, 2026-09-26: "Exit straight no hold
    /// back sheet" (audit C2).
    ///
    /// Back on the app's first screen reaches Dart as a popRoute. Dart
    /// declines it there (`RemoteButtonMap.interceptsBackAtRoot`), and the
    /// framework then calls `SystemNavigator.pop`. What the flutter-tvos
    /// engine does with that was read from the engine binary this app ships
    /// (v1.0.0-flutter3.44.1, `-[FlutterPlatformPlugin popSystemNavigator:]`,
    /// disassembled 2026-09-26; the engine's tvOS source is not published):
    ///
    ///  * no navigation controller, and the engine's FlutterViewController IS
    ///    the key window's root: `[UIApplication.sharedApplication
    ///    performSelector:NSSelectorFromString(@"suspend")]`, the selector
    ///    assembled from "su", "spe" and "nd". That is the system's own
    ///    return to the Home Screen, the animation a UIKit app gets;
    ///  * otherwise the stock iOS branch,
    ///    `[engineViewController dismissViewControllerAnimated:completion:]`.
    ///
    /// This controller is NOT the window's root: `GamepadNavigationHost
    /// ViewController` is, with this controller as its child (AppDelegate.swift
    /// has why). So the engine took the second branch, and dismissing a child
    /// that presented nothing does nothing. That, not the press being
    /// swallowed, is why every root-Back arrangement measured on 2026-09-13
    /// left the viewer on the home screen.
    ///
    /// So a dismiss that reaches this controller with nothing presented,
    /// while its parent is the window's root and has presented nothing
    /// either, is the engine's pop at the root, and it is finished here the
    /// way the engine finishes it for a root controller. A dismiss with
    /// anything presented is UIKit's ordinary dismissal and goes to `super`
    /// untouched.
    ///
    /// Never dead. If `suspend` is missing, or the app is still in front
    /// [rootBackGrace] later, Dart is told (`notTaken`) and shows the
    /// press-and-hold-Back hint instead. A Back that does nothing on the
    /// first screen is the worst outcome in this product.
    ///
    /// UNVERIFIED ON HARDWARE. Check on the box: Back on Home with nothing
    /// open should show the Apple TV Home Screen at once, and a profile build
    /// logs `MTV-BACK root: asking tvOS for the Home Screen` with no
    /// `MTV-BACK root not taken` after it.
    override func dismiss(animated flag: Bool, completion: (() -> Void)? = nil) {
        guard presentedViewController == nil,
            let host = parent,
            host.presentedViewController == nil,
            let window = viewIfLoaded?.window,
            host === window.rootViewController
        else {
            super.dismiss(animated: flag, completion: completion)
            return
        }
        leaveToHomeScreen()
        completion?()
    }

    /// HOUSEHOLD BUILDS ONLY since 2026-11-30. the owner, 2026-10-31, "exit straight
    /// in both", then 2026-11-30 for the App Store submission: "Drop the
    /// private call". `suspend` is a private selector (App Review 2.5.1), so it
    /// is compiled only under `MOONTV_HOUSEHOLD_EXIT` (build-tvos.sh's PROFILE
    /// builds: the gate's real and diag apps, what the televisions run) or
    /// DEBUG. The App Store archive is a Release build with neither, so it
    /// compiles no call to `suspend` (its Runner carries [storeExitMark], which
    /// archive.sh's preflight checks) and Back on Home shows the hold-Back hint
    /// instead, Dart's "Leaving Moon TV:
    /// Press and hold the Back button ..." sheet (52b0be7c9's behaviour).
    /// test/app/no_private_selectors_test.dart allows this one call, inside
    /// that condition, and nothing else.
    private func leaveToHomeScreen() {
        #if DEBUG || MOONTV_HOUSEHOLD_EXIT
        let app = UIApplication.shared
        let suspend = NSSelectorFromString("suspend")
        guard app.responds(to: suspend) else {
            MoonTvLog.probe("MTV-BACK root: UIApplication has no suspend")
            reportRootBackNotTaken(Self.householdExitMark)
            return
        }
        MoonTvLog.probe("MTV-BACK root: asking tvOS for the Home Screen")
        if resignObserver == nil {
            resignObserver = NotificationCenter.default.addObserver(
                forName: UIApplication.willResignActiveNotification,
                object: nil, queue: .main
            ) { [weak self] _ in
                MainActor.assumeIsolated { self?.resignedSinceRootBack = true }
            }
        }
        resignedSinceRootBack = false
        let asked = ProcessInfo.processInfo.systemUptime
        _ = app.perform(suspend)
        DispatchQueue.main.asyncAfter(deadline: .now() + Self.rootBackGrace) { [weak self] in
            guard let self else { return }
            // Suspended and later brought back: the main queue was frozen
            // meanwhile, so this runs late, and the ask was taken.
            let late = ProcessInfo.processInfo.systemUptime - asked > Self.rootBackGrace * 2
            if self.resignedSinceRootBack || late { return }
            if UIApplication.shared.applicationState != .active { return }
            self.reportRootBackNotTaken(Self.householdExitMark)
        }
        #else
        // The App Store build: no private API. The hint is the visible answer.
        MoonTvLog.probe("MTV-BACK root: store build, showing the hold-Back hint")
        reportRootBackNotTaken(Self.storeExitMark)
        #endif
    }

    /// Which exit this binary was built with, sent as the `notTaken` call's
    /// argument (Dart reads only the method). Each branch of
    /// [leaveToHomeScreen] passes its own mark, so exactly one of the two
    /// literals is compiled into a Runner, as a plain C string in
    /// __TEXT,__cstring: build-tvos.sh's PRIVATE EXIT GATE and
    /// tool/app_store/preflight.py (PRIVATE-EXIT) read it to prove which
    /// branch a binary holds. The `suspend` selector itself cannot prove it:
    /// AetherEngine, linked statically, names the public
    /// URLSessionDataTask.suspend(), so the selector is in every Runner
    /// (re-review of 03a997540, 2026-11-30).
    #if DEBUG || MOONTV_HOUSEHOLD_EXIT
    static let householdExitMark = "MTV-HOUSEHOLD-EXIT"
    #else
    static let storeExitMark = "MTV-STORE-EXIT-HINT"
    #endif

    private func reportRootBackNotTaken(_ exitMark: String) {
        MoonTvLog.probe("MTV-BACK root not taken: asking Dart for the hint")
        FlutterMethodChannel(
            name: Self.rootBackChannelName, binaryMessenger: binaryMessenger
        ).invokeMethod("notTaken", arguments: exitMark)
    }

    deinit {
        if let resignObserver { NotificationCenter.default.removeObserver(resignObserver) }
    }

    /// One line per press edge, in a debug or profile build only. The HID
    /// usage and the LENGTH of the characters, never the characters: the same
    /// remote can type a search over Bluetooth.
    private static func probe(_ press: UIPress, phase: String) {
        let type = press.type.rawValue
        if let key = press.key {
            let hid = key.keyCode.rawValue
            MoonTvLog.probe(
                "MTV-CMD native press type=\(type) phase=\(phase) "
                    + "hid=0x\(String(hid, radix: 16)) chars=<\(key.characters.count) chars>")
        } else {
            MoonTvLog.probe("MTV-CMD native press type=\(type) phase=\(phase) hid=none")
        }
    }
}
