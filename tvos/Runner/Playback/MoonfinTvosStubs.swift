import AVFoundation
import AVKit
import Flutter
import Foundation
import UIKit
import VideoToolbox

enum AppConstants {
    static let clientVersion =
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "Unknown"
}

enum VideoCapabilityDetector {
    /// The generations live with the rule (AppleTvCapabilityRules.swift),
    /// which a swiftc test checks on the Mac.
    typealias AppleTVGeneration = AppleTvCapabilityRules.Generation

    static func deviceModelIdentifier() -> String {
        var size = 0
        sysctlbyname("hw.machine", nil, &size, nil, 0)
        guard size > 0 else { return "" }
        var machine = [CChar](repeating: 0, count: size)
        sysctlbyname("hw.machine", &machine, &size, nil, 0)
        return String(cString: machine)
    }

    /// Known identifiers by name; anything newer than the newest known box is
    /// at least that box (`.newer`), never the old all-off fallback.
    static func currentGeneration() -> AppleTVGeneration {
        AppleTvCapabilityRules.generation(forModel: deviceModelIdentifier())
    }

    /// The app's window scene: the foreground-active one first, then any
    /// connected window scene (during launch or a return from the background
    /// the only scene can still be foregroundInactive), else nil.
    ///
    /// No `UIScreen.main` fallback any more. The tvOS 27 SDK marks it
    /// deprecated from tvOS 26 (UIScreen.h:57: "Use a UIScreen instance found
    /// through context instead (i.e, view.window.windowScene.screen), or for
    /// properties like UIScreen.scale with trait equivalents, use a
    /// traitCollection found through context."; tvOS 26 Release Notes,
    /// 142902390). nil is the honest answer when no scene is connected, which
    /// happens on a background launch.
    ///
    /// Its twin, `AetherPlayerWrapper.activeScreen()`, dropped its own
    /// `UIScreen.main` fallback in the Xcode 27 audit.
    static func activeWindowScene() -> UIWindowScene? {
        let windowScenes = UIApplication.shared.connectedScenes
            .compactMap({ $0 as? UIWindowScene })
        return windowScenes.first(where: { $0.activationState == .foregroundActive })
            ?? windowScenes.first
    }

    /// Whether the connected television can show HDR, or nil when that cannot
    /// be known yet (the rule: `AppleTvCapabilityRules.sinkHdrCapable`). The
    /// caller pairs this with what the box itself decodes.
    ///
    /// `AVPlayer.eligibleForHDRPlayback` answers for the display, not for the
    /// mode the box is outputting now, so it is asked first. The display gamut
    /// trait reports the output mode, so a television sitting in SDR reads as
    /// no HDR there; it only fills in when the platform says no. With no window
    /// scene, or a scene not in the foreground, a "no" proves nothing and the
    /// answer is nil: the app asks again (on the foreground, a screen or mode
    /// change, and before every film) instead of keeping it.
    static func displaySupportsHdr() -> Bool? {
        let eligible = AVPlayer.eligibleForHDRPlayback
        let scene = activeWindowScene()
        let inForeground: Bool? = scene.map {
            $0.activationState == .foregroundActive
                || $0.activationState == .foregroundInactive
        }
        let gamut: AppleTvCapabilityRules.ScreenGamut
        switch scene?.screen.traitCollection.displayGamut {
        case .P3?: gamut = .p3
        case .SRGB?: gamut = .srgb
        default: gamut = .unspecified
        }
        let answer = AppleTvCapabilityRules.sinkHdrCapable(eligible, inForeground, gamut)
        if answer == nil {
            MoonTvLog.probe(
                "MTV-HDR displaySupportsHdr: not known yet (scene="
                    + (scene == nil ? "none" : (inForeground == true ? "front" : "back"))
                    + " gamut=\(gamut.rawValue)); the app asks again")
        }
        return answer
    }

    /// What the server is told this box can play: the rule in
    /// AppleTvCapabilityRules, fed from the platform at runtime. AV1 is what
    /// VideoToolbox says it decodes in hardware (the A19 does), not a model
    /// list; HDR is what the connected television can show.
    static func deviceProfileCapabilities() -> [String: Any] {
        let model = deviceModelIdentifier()
        let hardwareAv1 = VTIsHardwareDecodeSupported(kCMVideoCodecType_AV1)
        let generation = AppleTvCapabilityRules.generation(forModel: model)
        MoonTvLog.probe(
            "MTV-CAPS model=\(model) generation=\(generation.rawValue) hardwareAv1=\(hardwareAv1)")
        return AppleTvCapabilityRules.capabilities(
            generation: generation,
            hardwareAv1: hardwareAv1,
            sinkHdrCapable: displaySupportsHdr(),
            deviceModel: model,
            clientVersion: AppConstants.clientVersion)
    }
}

/// Tells Dart when what the screen can show may have changed, so it asks
/// again (lib/playback/apple_display_capability.dart): the window scene
/// connecting or coming to the front (the screen, on a box whose app has one
/// scene), HDR playback eligibility changing (a display connected or
/// disconnected), and the output mode changing.
///
/// Event channel `moonfin/appletv_display_events`; each event is
/// `{"reason": String}`, delivered on the main thread. The answer itself is
/// read by `getCapabilities` on `moonfin/appletv_video_control`, so the two
/// can never disagree.
final class AppleTvDisplayEvents: NSObject, FlutterStreamHandler {
    private let channel: FlutterEventChannel
    private var sink: FlutterEventSink?
    private var observers: [NSObjectProtocol] = []

    init(messenger: FlutterBinaryMessenger) {
        channel = FlutterEventChannel(
            name: "moonfin/appletv_display_events", binaryMessenger: messenger)
        super.init()
        channel.setStreamHandler(self)
    }

    func onListen(
        withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink
    ) -> FlutterError? {
        sink = events
        // Guarded: a second listen without a cancel must not double every
        // event.
        guard observers.isEmpty else { return nil }
        let watched: [(Notification.Name, String)] = [
            (UIScene.willConnectNotification, "sceneConnected"),
            (UIScene.willEnterForegroundNotification, "foreground"),
            (UIScene.didActivateNotification, "sceneActive"),
            (AVPlayer.eligibleForHDRPlaybackDidChangeNotification, "hdrEligibility"),
            (UIScreen.modeDidChangeNotification, "screenMode"),
            (.AVDisplayManagerModeSwitchEnd, "displayModeSwitch"),
        ]
        let center = NotificationCenter.default
        for (name, reason) in watched {
            observers.append(
                center.addObserver(forName: name, object: nil, queue: .main) {
                    [weak self] _ in
                    self?.sink?(["reason": reason])
                })
        }
        return nil
    }

    func onCancel(withArguments arguments: Any?) -> FlutterError? {
        removeObservers()
        sink = nil
        return nil
    }

    private func removeObservers() {
        observers.forEach(NotificationCenter.default.removeObserver)
        observers.removeAll()
    }

    deinit {
        removeObservers()
    }
}

