import AVFoundation
import Flutter
import UIKit

/// Exposes a lightweight audio-capability probe to Dart on tvOS.
///
/// Unlike Android there is no API for a third-party app (which decodes with its
/// own pipeline, mpv) to learn the receiver's supported codecs, so this probe
/// reports decode-everything / passthrough-nothing and focuses on the one thing
/// tvOS *does* expose: the output channel count. That drives multichannel-PCM
/// vs stereo-downmix automatically via the shared device-profile builder.
///
/// Method channel `moonfin/appletv_audio` (method `audioCapabilities`) +
/// event channel `moonfin/appletv_audio_events` (pushes on route changes).
final class AppleTvAudioChannel: NSObject {
    private let methodChannel: FlutterMethodChannel
    private let eventChannel: FlutterEventChannel
    private var eventSink: FlutterEventSink?

    init(messenger: FlutterBinaryMessenger) {
        methodChannel = FlutterMethodChannel(
            name: "moonfin/appletv_audio", binaryMessenger: messenger)
        eventChannel = FlutterEventChannel(
            name: "moonfin/appletv_audio_events", binaryMessenger: messenger)
        super.init()
        methodChannel.setMethodCallHandler { [weak self] call, result in
            self?.handle(call, result: result)
        }
        eventChannel.setStreamHandler(self)
    }

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "audioCapabilities":
            result(AppleTvAudioChannel.currentCapabilities())
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    /// Reads the current output capabilities, focused on the output channel count.
    ///
    /// Blocks the caller for the negotiation's XPC round trip when a new route
    /// reports two channels (once per route). Callers: the method handler on
    /// Flutter's platform thread, and `emit` on the owner's own queue; never
    /// the route-change notification's posting thread and never main.
    static func currentCapabilities() -> [String: Any] {
        let session = AVAudioSession.sharedInstance()
        let maxChannels = max(2, MoonTvAudioSession.shared.negotiatedMaxOutputChannels())
        return [
            "maxPcmChannels": maxChannels,
            "activeRouteType": resolveRouteType(session),
            "routeSupportsHdAudio": false,
            // Decoding happens locally and tvOS never bitstreams, so
            // passthrough is off.
            "canDecodeAc3": true,
            "canDecodeEac3": true,
            "canDecodeDts": true,
            "canDecodeDtsHd": true,
            "canDecodeTrueHd": true,
            "canDecodeFlac": true,
            "canPassthroughAc3": false,
            "canPassthroughEac3": false,
            "canPassthroughEac3Joc": false,
            "canPassthroughDts": false,
            "canPassthroughDtsHd": false,
            "canPassthroughDtsX": false,
            "canPassthroughTrueHd": false,
            "canPassthroughTrueHdJoc": false,
        ]
    }

    /// The output channel count used to be negotiated HERE, with two
    /// unsynchronised statics, by calling `setCategory` and `setActive(true)`
    /// inline on whichever thread asked, the route-change notification's
    /// included. The story of the feedback loop that made (the 2026-09-19
    /// crackle, stutter and AirPlay "<unknown>" pop-up, all one cause) is
    /// kept with the negotiation itself, in
    /// `MoonTvAudioSession.negotiatedMaxOutputChannels()`: one owner of the
    /// session, one serial queue off main, the per-route memory under a lock
    /// (audit 2026-10-11 B-1, B-2).

    private static func resolveRouteType(_ session: AVAudioSession) -> String {
        for output in session.currentRoute.outputs where output.portType == .HDMI {
            return "hdmi"
        }
        return "other"
    }

    /// Off the notification thread: the capability read can negotiate (an
    /// XPC round trip), and the route-change notification is posted on a
    /// thread that must not be held for one (B-2).
    private let emitQueue = DispatchQueue(label: "moontv.appletv_audio.emit", qos: .utility)
    private var observing = false

    private func emit() {
        emitQueue.async { [weak self] in
            let caps = AppleTvAudioChannel.currentCapabilities()
            DispatchQueue.main.async {
                self?.eventSink?(caps)
            }
        }
    }

    @objc private func routeChanged(_ notification: Notification) {
        // Ignore the route change the owner just caused itself. Without this
        // the notification re-enters currentCapabilities while it is still
        // negotiating; the per-route guard in the owner is the backstop, this
        // is the cheap first line.
        if MoonTvAudioSession.shared.isNegotiating { return }
        emit()
    }

    /// Backstop for the observer added in onListen.
    ///
    /// onCancel removes it and is the normal path, but the pair only holds if
    /// Dart cancels the stream before this object goes away. Removing the
    /// observer here as well costs nothing and makes the pairing true whatever
    /// order teardown happens in.
    deinit {
        NotificationCenter.default.removeObserver(
            self, name: AVAudioSession.routeChangeNotification, object: nil)
    }
}

extension AppleTvAudioChannel: FlutterStreamHandler {
    func onListen(
        withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink
    ) -> FlutterError? {
        eventSink = events
        // Guarded: a second listen without a cancel used to add a second
        // observer, two deliveries per route change, each re-entering the
        // negotiation (audit 2026-10-11 B-14).
        if !observing {
            observing = true
            NotificationCenter.default.addObserver(
                self,
                selector: #selector(routeChanged(_:)),
                name: AVAudioSession.routeChangeNotification,
                object: nil)
        }
        return nil
    }

    func onCancel(withArguments arguments: Any?) -> FlutterError? {
        NotificationCenter.default.removeObserver(
            self, name: AVAudioSession.routeChangeNotification, object: nil)
        observing = false
        eventSink = nil
        return nil
    }
}
