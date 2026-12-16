import AVFAudio
import Flutter
import UIKit

/// Tells Dart when the Apple TV's sound goes to nothing and comes back, for
/// Settings, Subtitles, "Subtitles when muted" (`lib/playback/system_mute.dart`,
/// `lib/playback/muted_subtitles.dart`). the owner, 2026-09-24: "Implement a switch
/// in subtitles for the subtitles on when muted feature."
///
/// WHICH SIGNAL, AND WHY ONLY THIS ONE (tvOS 27.0 SDK, read 2026-09-25):
///
/// - `AVAudioSession.outputVolume` is the one system-wide sound level an app
///   on tvOS can read. Apple: "The systemwide output volume set by the user",
///   "a value in the range 0.0 to 1.0, with 0.0 representing the minimum
///   volume", "You can observe changes to the value of this property by using
///   Key-value observing" (DocC avfaudio/avaudiosession/outputvolume, tvOS
///   9.0; `AVAudioSession.h:454-455`, "Is key-value observable"). Apple's own
///   player defines the feature the same way: Show When Muted turns subtitles
///   on "when volume is muted or turned all the way down" (Apple TV User
///   Guide, "Change subtitle settings on Apple TV 4K", tvOS 27). So muted
///   here means `outputVolume` at 0.
/// - `AVAudioSession.outputMuted`, `outputMuteStateChangeNotification` and
///   `muteStateKey` are `API_UNAVAILABLE(... tvos ...)`
///   (`AVAudioSession.h:233-235`, `AVAudioSessionTypes.h:299,303`), and they
///   are the app's own session mute anyway, not the television's.
/// - `MPMusicPlayerControllerVolumeDidChangeNotification` is
///   `API_UNAVAILABLE(tvos)` (`MPMusicPlayerController.h:143-145`).
/// - `MPRemoteCommandCenter` has no volume or mute command at all (play,
///   pause, stop, toggle, language options, rate, repeat, shuffle, track,
///   skip, seek, position, rating, like, dislike, bookmark).
/// - `AVPlayer.isMuted` is "Only ... for the player instance and not for the
///   device" (`AVPlayer.h:497-498`).
///
/// NOT KNOWN: whether `outputVolume` moves when the television itself is
/// muted over HDMI-CEC by the Siri Remote or the iPhone remote. Apple's
/// feature note says it "is not supported when TV volume is controlled by an
/// infrared remote", and says nothing about CEC. The launch probe on the
/// one box (2026-09-25) read `MTV-VOL outputVolume=0.500 at=launch`
/// and no change has been seen yet. Every reading below is written as an
/// `MTV-MUTE` probe line, so the next test on the television shows exactly
/// what the box sees; if it never moves, the feature can never fire there,
/// and the switch should be hidden.
///
/// Not a probe itself: the observer runs in every build, including release,
/// because the feature needs it. Only the `MTV-MUTE` lines are compiled out
/// of release (MoonTvLog.probe).
///
/// Channel `moontv/system_mute` (shared with `SystemMute.channelName` in
/// Dart):
/// - Dart calls `state`, answered `{muted: Bool, volume: Double}`.
/// - Native calls `changed` with the same map whenever `muted` flips.
@MainActor
final class MoonTvSystemMuteChannel: NSObject {
    static let channelName = "moontv/system_mute"

    /// At or below this the sound is gone. A float that the system sets to
    /// exactly 0 on its lowest step; the margin only absorbs rounding.
    static let mutedAtOrBelow: Float = 0.001

    private let channel: FlutterMethodChannel
    private var volumeObservation: NSKeyValueObservation?
    private var lastMuted: Bool?

    init(messenger: FlutterBinaryMessenger) {
        channel = FlutterMethodChannel(
            name: Self.channelName, binaryMessenger: messenger)
        super.init()
        channel.setMethodCallHandler { [weak self] call, result in
            guard call.method == "state", let self else {
                result(FlutterMethodNotImplemented)
                return
            }
            result(self.read(source: "dart"))
        }
        let session = AVAudioSession.sharedInstance()
        volumeObservation = Self.observeVolume(of: session) { [weak self] in
            _ = self?.read(source: "outputVolume")
        }
        // KVO on outputVolume is only promised while the session is active,
        // and the player activates it (AetherPlayerWrapper). A route change
        // (HDMI to AirPlay, a HomePod taking over) or coming back to the
        // front can bring a different level with it, so read again then.
        NotificationCenter.default.addObserver(
            self, selector: #selector(routeChanged(_:)),
            name: AVAudioSession.routeChangeNotification, object: session)
        NotificationCenter.default.addObserver(
            self, selector: #selector(becameActive(_:)),
            name: UIApplication.didBecomeActiveNotification, object: nil)
        read(source: "attach")
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }

    /// Built outside the main actor on purpose: KVO calls the handler on
    /// whatever thread changed the value, so the handler must not be
    /// main-actor isolated. It only hops to the main queue.
    nonisolated private static func observeVolume(
        of session: AVAudioSession, onMain: @escaping @MainActor () -> Void
    ) -> NSKeyValueObservation {
        session.observe(\.outputVolume, options: [.new]) { _, _ in
            DispatchQueue.main.async { MainActor.assumeIsolated { onMain() } }
        }
    }

    /// Posted on a background thread (AVAudioSession), hence nonisolated.
    @objc nonisolated private func routeChanged(_ note: Notification) {
        DispatchQueue.main.async { [weak self] in
            MainActor.assumeIsolated { self?.routeRead() }
        }
    }

    private func routeRead() {
        // Port types only (HDMI, AirPlay, Bluetooth...): nothing of the
        // viewer's.
        let outputs = AVAudioSession.sharedInstance().currentRoute.outputs
            .map { $0.portType.rawValue }.joined(separator: ",")
        MoonTvLog.probe("MTV-MUTE route outputs=\(outputs)")
        read(source: "route")
    }

    @objc nonisolated private func becameActive(_ note: Notification) {
        DispatchQueue.main.async { [weak self] in
            MainActor.assumeIsolated { _ = self?.read(source: "active") }
        }
    }

    /// Reads the level, logs it, and tells Dart when `muted` has flipped.
    @discardableResult
    private func read(source: String) -> [String: Any] {
        let volume = AVAudioSession.sharedInstance().outputVolume
        let muted = volume <= Self.mutedAtOrBelow
        MoonTvLog.probe(
            "MTV-MUTE muted=\(muted ? 1 : 0) source=\(source) "
                + "value=\(String(format: "%.3f", volume))")
        let state: [String: Any] = ["muted": muted, "volume": Double(volume)]
        if lastMuted != muted {
            let first = lastMuted == nil
            lastMuted = muted
            // The first reading is Dart's to ask for (`state`); pushing it
            // at attach would reach an isolate with no handler yet.
            if !first { channel.invokeMethod("changed", arguments: state) }
        }
        return state
    }
}
