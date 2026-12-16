import Flutter
import TVServices
import UIKit

/// The one native route for a remote command that Flutter does not already
/// deliver as a key.
///
/// the owner, 2026-09-23: "i dont want the app to have harmony specific mapping, id
/// like the app to accept all commands that can be given to an apple tv, then
/// i can map those commands to any remote in the future". So nothing here
/// knows about any remote. tvOS has four ways to hand a foreground app a
/// button (`.spec/REMOTE-COMMANDS-DESIGN.md` section 2), and this carries the
/// ones the Flutter engine drops:
///
///  * press types the engine has no recognizer for (the "123" button, type
///    32, and the "four colours" button, type 33), from
///    `MoonTvFlutterViewController`;
///  * the Guide button, which arrives as the
///    `TVUserActivityTypeBrowsingChannelGuide` user activity, from the scene
///    delegate (and the app delegate, which a scene app is not sent it on,
///    kept because it costs nothing).
///
/// Now Playing commands do NOT come through here. They already have a route
/// to Dart (the player wrapper's `onNowPlayingCommand`, sent on the video
/// events channel), and a second route for the same command would be a second
/// thing to keep in step. Keyboard presses do not come through here either:
/// Flutter delivers those as keys.
///
/// Wire format, pinned on the Dart side by
/// `test/input/remote_command_protocol_drift_test.dart`: method `command` with
/// a map `{source, name, raw?, hid?, phase?, ts}`. Dart calls `ready` once it
/// is listening; anything sent before that is held (a Guide press can launch
/// the app, and the activity then arrives before the Dart side exists).
@MainActor
final class MoonTvRemoteCommandBridge: NSObject {
    static let channelName = "moonfin/remote_commands"

    /// Set once the channel exists. The scene delegate and the view controller
    /// reach the bridge through this rather than being handed it, because
    /// both are created before `AppDelegate.attachFlutter` builds it.
    private(set) static var shared: MoonTvRemoteCommandBridge?

    private let channel: FlutterMethodChannel
    private var dartReady = false
    private var pending: [[String: Any]] = []

    /// Enough for a burst of presses during launch, small enough that a Dart
    /// side that never comes up cannot grow this without bound.
    private static let pendingLimit = 16

    init(messenger: FlutterBinaryMessenger) {
        channel = FlutterMethodChannel(name: Self.channelName, binaryMessenger: messenger)
        super.init()
        channel.setMethodCallHandler { [weak self] call, result in
            guard let self else {
                result(nil)
                return
            }
            switch call.method {
            case "ready":
                self.dartReady = true
                let held = self.pending
                self.pending.removeAll()
                for payload in held {
                    self.channel.invokeMethod("command", arguments: payload)
                }
                result(nil)
            default:
                result(FlutterMethodNotImplemented)
            }
        }
        Self.shared = self
    }

    /// Sends one command to Dart, or holds it until Dart says it is listening.
    func send(
        source: String, name: String, raw: Int? = nil, hid: Int? = nil,
        phase: String? = nil
    ) {
        var payload: [String: Any] = [
            "source": source,
            "name": name,
            "ts": Int((Date().timeIntervalSince1970 * 1000).rounded()),
        ]
        if let raw { payload["raw"] = raw }
        if let hid { payload["hid"] = hid }
        if let phase { payload["phase"] = phase }
        guard dartReady else {
            pending.append(payload)
            if pending.count > Self.pendingLimit { pending.removeFirst() }
            return
        }
        channel.invokeMethod("command", arguments: payload)
    }

    /// The Guide button. Returns true when the activity was the guide one, so
    /// the caller can report it handled; anything else is left to whoever
    /// else wants it.
    ///
    /// The Info.plist entry `NSUserActivityTypes` carries the constant's
    /// VALUE, which is the literal string `TVUserActivityTypeBrowsingChannelGuide`
    /// (read out of TVServices in the tvOS 27.0 simulator runtime, 2026-09-23).
    /// Without that entry tvOS sends the press to the default guide app and
    /// the viewer leaves Moon TV.
    @discardableResult
    func deliver(userActivity: NSUserActivity) -> Bool {
        let type = userActivity.activityType
        guard type == TVUserActivityTypeBrowsingChannelGuide else {
            MoonTvLog.probe("MTV-CMD native activity other len=\(type.count)")
            return false
        }
        MoonTvLog.probe("MTV-CMD native activity guide")
        send(source: "userActivity", name: "guide", phase: "begin")
        return true
    }
}
