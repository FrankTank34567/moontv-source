import Flutter
import GameController
import UIKit

/// Keeps the arrow presses tvOS makes out of touch surface swipes away from
/// the engine's key repeater.
///
/// The engine listens for arrow presses with gesture recognizers and repeats
/// a held arrow at the configured key repeat rate. A swipe on the touch
/// surface reaches it as an arrow press that the system holds down for as
/// long as the finger rests, so swiping and holding kept stepping focus long
/// after SiriRemoteGlide had stopped.
///
/// Only a swipe is worth holding back, and a swipe always has a finger on the
/// pad, so an arrow press arriving with the pad untouched is passed straight
/// on. That is every press an infrared or HDMI-CEC remote sends. A click on
/// the ring lands with the finger down, and a click is the one thing the
/// controller can vouch for, so it is let through on that.
///
/// The touch report comes from SiriRemoteGlide, which already reads the same
/// touch stream the arrow presses are made from. It arrives on its own path,
/// as does the click state, so each arrow recognizer waits a moment before it
/// decides, long enough for both to have landed and short enough to go
/// unnoticed.
@MainActor
final class SiriRemotePressGate: NSObject, UIGestureRecognizerDelegate {
    private static let arrowTypes: Set<Int> = [
        UIPress.PressType.upArrow, .downArrow, .leftArrow, .rightArrow,
    ].reduce(into: Set<Int>()) { $0.insert($1.rawValue) }

    private static let settleDuration: TimeInterval = 0.03

    private weak var upstream: UIGestureRecognizerDelegate?
    private let channel: FlutterMethodChannel
    private var padIsTouched = false

    private init(
        upstream: UIGestureRecognizerDelegate, messenger: FlutterBinaryMessenger
    ) {
        self.upstream = upstream
        channel = FlutterMethodChannel(
            name: "moonfin/siri_remote_gate", binaryMessenger: messenger)
        super.init()
        channel.setMethodCallHandler { [weak self] call, result in
            MainActor.assumeIsolated {
                guard call.method == "setPadTouched" else {
                    result(FlutterMethodNotImplemented)
                    return
                }
                self?.padIsTouched = call.arguments as? Bool ?? false
                result(nil)
            }
        }
        // A backgrounded app or a controller that drops mid gesture never
        // delivers the touch ended report, which would leave the gate blocking
        // arrows on stale evidence. Either way no finger is on the pad.
        //
        // The tokens are kept and removed in deinit. Nothing leaks in practice,
        // because the gate lives for the app's lifetime, but the contract for
        // addObserver(forName:object:queue:using:) is that the caller keeps the
        // returned token and removes it, and a lifetime that happens to be the
        // process is not the same as honouring it.
        padReleaseObservers = [
            UIApplication.willResignActiveNotification,
            .GCControllerDidDisconnect,
        ].map { name in
            NotificationCenter.default.addObserver(
                forName: name, object: nil, queue: .main
            ) { [weak self] _ in
                MainActor.assumeIsolated { self?.padIsTouched = false }
            }
        }
        // Apple audit K1 (round 12): the click check below reads the Siri Remote through the
        // micro gamepad profile, and Info.plist no longer declares MicroGamepad (the remote cannot
        // play the games). This gate is not installed today (AppDelegate), so nothing reads the
        // profile; if it is ever switched back on, debug and profile builds say here what
        // GameController sees (`MTV-GC`), at launch and on every connect, for that TV check.
        if MoonTvLog.probesEnabled {
            for name in [Notification.Name.GCControllerDidConnect, .GCControllerDidDisconnect] {
                padReleaseObservers.append(NotificationCenter.default.addObserver(
                    forName: name, object: nil, queue: .main
                ) { _ in
                    MainActor.assumeIsolated { Self.logControllers(name == .GCControllerDidConnect ? "connect" : "disconnect") }
                })
            }
            Self.logControllers("launch")
            for delay in [2.0, 10.0] {
                DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                    MainActor.assumeIsolated { Self.logControllers("t+\(Int(delay))s") }
                }
            }
        }
    }

    /// `MTV-GC <when> n=1 [Siri Remote: micro=1 extended=0]`: every controller GameController
    /// knows, with the profiles it offers. Debug and profile builds only.
    private static func logControllers(_ when: String) {
        let list = GCController.controllers().map { c in
            "\(c.vendorName ?? "?"): micro=\(c.microGamepad == nil ? 0 : 1) extended=\(c.extendedGamepad == nil ? 0 : 1)"
        }
        MoonTvLog.probe("MTV-GC \(when) n=\(list.count) [\(list.joined(separator: ", "))]")
    }

    deinit {
        for observer in padReleaseObservers {
            NotificationCenter.default.removeObserver(observer)
        }
    }

    /// Wraps the delegate of every arrow recognizer on `view`. Returns nil when
    /// the engine has not installed any, which only happens if it stops using
    /// recognizers for presses.
    static func install(
        on view: UIView, messenger: FlutterBinaryMessenger
    ) -> SiriRemotePressGate? {
        let arrows = (view.gestureRecognizers ?? [])
            .compactMap { $0 as? UILongPressGestureRecognizer }
            .filter { recognizer in
                let types = Set(recognizer.allowedPressTypes.map(\.intValue))
                return !types.isEmpty && types.isSubset(of: arrowTypes)
            }
        guard let upstream = arrows.first?.delegate else { return nil }
        let gate = SiriRemotePressGate(upstream: upstream, messenger: messenger)
        for recognizer in arrows where recognizer.delegate === upstream {
            recognizer.delegate = gate
            recognizer.minimumPressDuration = settleDuration
        }
        return gate
    }

    /// Tokens for the two block-based observers registered in init, kept so
    /// deinit can remove them.
    ///
    /// `nonisolated(unsafe)` because this class is @MainActor and a deinit is
    /// not: the compiler will not let an isolated stored property be read from
    /// one. It is written once, in init, and read once, in deinit, and nothing
    /// else touches it, so there is no concurrent access for the isolation to
    /// protect against.
    private nonisolated(unsafe) var padReleaseObservers: [NSObjectProtocol] = []

    private static var surfaceIsClicked: Bool {
        GCController.controllers().contains { $0.microGamepad?.buttonA.isPressed == true }
    }

    func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        // Diagnostic, debug builds only. It said "do not ship" and it shipped.
        //
        // It answers whether tvOS synthesizes arrow presses from swipes: lines
        // with padIsTouched=true during a swipe mean it does and the gate is
        // load bearing, lines only on taps, clicks and IR presses mean the gate
        // guards nothing a swipe produces. That question is still open, so the
        // probe stays in debug rather than being deleted.
        //
        // This method runs for every arrow press from every remote, and the
        // GCController.controllers() call in surfaceIsClicked is not free, so
        // the whole thing is behind probesEnabled rather than only the write.
        if MoonTvLog.probesEnabled {
            let types = (gestureRecognizer as? UILongPressGestureRecognizer)?
                .allowedPressTypes.map(\.intValue) ?? []
            MoonTvLog.probe(
                "[gate] arrow press types=\(types) "
                    + "padIsTouched=\(padIsTouched ? 1 : 0) "
                    + "clicked=\(Self.surfaceIsClicked ? 1 : 0)")
        }
        if padIsTouched, !Self.surfaceIsClicked { return false }
        return upstream?.gestureRecognizerShouldBegin?(gestureRecognizer) ?? true
    }

    func gestureRecognizer(
        _ gestureRecognizer: UIGestureRecognizer,
        shouldRecognizeSimultaneouslyWith other: UIGestureRecognizer
    ) -> Bool {
        upstream?.gestureRecognizer?(gestureRecognizer, shouldRecognizeSimultaneouslyWith: other)
            ?? false
    }

    func gestureRecognizer(
        _ gestureRecognizer: UIGestureRecognizer,
        shouldRequireFailureOf other: UIGestureRecognizer
    ) -> Bool {
        upstream?.gestureRecognizer?(gestureRecognizer, shouldRequireFailureOf: other) ?? false
    }

    func gestureRecognizer(
        _ gestureRecognizer: UIGestureRecognizer,
        shouldBeRequiredToFailBy other: UIGestureRecognizer
    ) -> Bool {
        upstream?.gestureRecognizer?(gestureRecognizer, shouldBeRequiredToFailBy: other) ?? false
    }

    func gestureRecognizer(
        _ gestureRecognizer: UIGestureRecognizer, shouldReceive touch: UITouch
    ) -> Bool {
        upstream?.gestureRecognizer?(gestureRecognizer, shouldReceive: touch) ?? true
    }

    func gestureRecognizer(
        _ gestureRecognizer: UIGestureRecognizer, shouldReceive press: UIPress
    ) -> Bool {
        upstream?.gestureRecognizer?(gestureRecognizer, shouldReceive: press) ?? true
    }

    func gestureRecognizer(
        _ gestureRecognizer: UIGestureRecognizer, shouldReceive event: UIEvent
    ) -> Bool {
        upstream?.gestureRecognizer?(gestureRecognizer, shouldReceive: event) ?? true
    }
}
