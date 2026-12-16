import Accessibility
import Flutter
import GameController
import MediaAccessibility
import UIKit

@MainActor
final class AppleTvSystemChannel: NSObject, UITextFieldDelegate {
    private let channel: FlutterMethodChannel
    private weak var gamepadHost: GCEventViewController?
    private let textField = UITextField(frame: .zero)
    private var textInputResult: FlutterResult?

    init(messenger: FlutterBinaryMessenger, gamepadHost: GCEventViewController) {
        channel = FlutterMethodChannel(
            name: "moonfin/appletv_system", binaryMessenger: messenger)
        self.gamepadHost = gamepadHost
        super.init()
        textField.delegate = self
        textField.returnKeyType = .done
        textField.enablesReturnKeyAutomatically = false
        channel.setMethodCallHandler { [weak self] call, result in
            self?.handle(call, result: result)
        }
        observeAccessibilityChanges()
        observeCaptionAppearanceChanges()
        observeDimFlashingLightsChanges()
        observeAudibleMediaChanges()
    }

    /// Both centres are unregistered here, and both registrations use this
    /// object's address as the observer token, so one RemoveEveryObserver
    /// covers the caption appearance, the Dim Flashing Lights and the audible
    /// media registrations together.
    ///
    /// An audit on 2026-09-13 flagged the `Unmanaged.passUnretained(self)`
    /// handed to the Darwin centre as safe "only because the AppDelegate holds
    /// the channel for the process lifetime". Worth answering rather than
    /// leaving open: the lifetime is not what makes it safe. This deinit
    /// removes the observers synchronously before the memory goes, and each
    /// callback turns the pointer back into a real reference with
    /// `takeUnretainedValue()` and then captures it in a `DispatchQueue.main
    /// .async` closure, which retains it for the hop. So a callback already in
    /// flight keeps the object alive rather than racing the deallocation.
    deinit {
        NotificationCenter.default.removeObserver(self)
        CFNotificationCenterRemoveEveryObserver(
            CFNotificationCenterGetDarwinNotifyCenter(),
            Unmanaged.passUnretained(self).toOpaque())
    }

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "setIdleTimerDisabled":
            let disabled = (call.arguments as? Bool) ?? false
            UIApplication.shared.isIdleTimerDisabled = disabled
            result(nil)
        case "setGamepadNavigationEnabled":
            gamepadHost?.controllerUserInteractionEnabled = (call.arguments as? Bool) ?? false
            result(nil)
        case "getAccessibilityState":
            result(accessibilityState())
        case "getHardwareModel":
            result(hardwareModel())
        case "getCaptionAppearance":
            result(captionAppearance())
        case "listCaptionProfiles":
            result(listCaptionProfiles())
        case "setCaptionProfile":
            setCaptionProfile(call.arguments as? String, result: result)
        case "showTextInput":
            guard let arguments = call.arguments as? [String: Any] else {
                result(FlutterError(
                    code: "invalid_text_input",
                    message: "Missing tvOS text input arguments",
                    details: nil))
                return
            }
            // Without this the replaced request never completes, and the Dart
            // side waiting on it stops taking input for the session.
            finishTextInput(with: nil)

            textField.text = arguments["text"] as? String ?? ""
            textField.placeholder = arguments["hint"] as? String
            textField.isSecureTextEntry = arguments["obscureText"] as? Bool ?? false
            textField.keyboardType = keyboardType(for: arguments["purpose"] as? String)
            gamepadHost?.view.addSubview(textField)
            textInputResult = result
            if !textField.becomeFirstResponder() {
                textInputResult = nil
                textField.removeFromSuperview()
                result(FlutterError(
                    code: "text_input_unavailable",
                    message: "Unable to present tvOS text input",
                    details: nil))
            }
        case "hideTextInput":
            finishTextInput(with: nil)
            result(nil)
        case "openUrl":
            // A YouTube trailer handed to the YouTube app
            // (lib/util/trailer_sources.dart, openLinkInAnotherApp).
            // url_launcher has no tvOS implementation, so Dart asks here.
            // `open` answers false when no installed app takes the link,
            // which is how a missing YouTube app shows; no
            // LSApplicationQueriesSchemes entry is needed, since nothing
            // asks canOpenURL first.
            guard let text = call.arguments as? String,
                  let url = URL(string: text) else {
                result(false)
                return
            }
            UIApplication.shared.open(url, options: [:]) { opened in
                // The scheme only, never the address.
                MoonTvLog.probe(
                    "MTV-TRAILER host-open scheme=\(url.scheme ?? "-") opened=\(opened)")
                result(opened)
            }
        // "exitApp" is deliberately absent and must not come back.
        //
        // It used to be `result(nil); exit(0)`. Apple, Technical Q&A QA1561:
        // "There is no API provided for gracefully terminating an iOS
        // application," and "Do not call the exit function. Applications
        // calling exit will appear to the user to have crashed, rather than
        // performing a graceful termination and animating back to the Home
        // screen."
        // https://developer.apple.com/library/archive/qa/qa1561/_index.html
        //
        // For this household that mattered more than the guideline does. The
        // viewers are not technical people; the Exit item in the app's
        // own confirmation sheet dropped the television to the Apple TV home
        // screen the way a crash looks, with no explanation.
        //
        // There is no replacement, because tvOS has no public way for an app
        // to suspend itself (.spec/REMOTE-BUTTON-MAP.md, "Menu at the app's
        // root on tvOS", records four arrangements measured on 2026-09-13 and
        // why none of them works). The way out of a tvOS app is the TV button
        // on the remote, which UIKit routes in the system before any app sees
        // it, so it always works and cannot be intercepted. The sheet now says
        // so instead of offering a button that pretends to quit
        // (lib/ui/widgets/exit_confirmation_dialog.dart).
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    // MARK: - Hardware model

    /// The model identifier, "AppleTV11,1" for the Apple TV 4K (2nd
    /// generation, A12) and "AppleTV14,1" for the 3rd generation (A15), from
    /// utsname.machine. The glass tier is chosen from it (GlassHardware on
    /// the Dart side). In the simulator utsname says "arm64", so the model it
    /// is simulating is read from SIMULATOR_MODEL_IDENTIFIER instead.
    private func hardwareModel() -> String {
        if let simulated = ProcessInfo.processInfo
            .environment["SIMULATOR_MODEL_IDENTIFIER"], !simulated.isEmpty {
            return simulated
        }
        var info = utsname()
        uname(&info)
        return withUnsafePointer(to: &info.machine) {
            $0.withMemoryRebound(to: CChar.self, capacity: 1) {
                String(cString: $0)
            }
        }
    }

    // MARK: - System accessibility settings

    /// The Apple TV accessibility switches Flutter 3.44 has no bit for. The
    /// engine forwards Reduce Motion, Bold Text, Increase Contrast and Invert
    /// Colours through dart:ui's AccessibilityFeatures; these it drops, so
    /// they cross here instead. Auto-Play Video Previews and Audio
    /// Descriptions joined them on 2026-09-25 (audit D5 and D4).
    ///
    /// UIAccessibility.isReduceTransparencyEnabled:
    /// https://developer.apple.com/documentation/uikit/uiaccessibility/isreducetransparencyenabled
    /// UIAccessibility.shouldDifferentiateWithoutColor (tvOS 13):
    /// https://developer.apple.com/documentation/uikit/uiaccessibility/shoulddifferentiatewithoutcolor
    /// UIAccessibility.buttonShapesEnabled (tvOS 14, deprecated 26.1):
    /// https://developer.apple.com/documentation/uikit/uiaccessibility/buttonshapesenabled
    private func accessibilityState() -> [String: Any] {
        return [
            "reduceTransparency": UIAccessibility.isReduceTransparencyEnabled,
            "differentiateWithoutColor": UIAccessibility.shouldDifferentiateWithoutColor,
            "buttonShapes": buttonShapesEnabled(),
            "reduceBrightEffects": reduceBrightEffectsEnabled(),
            "dimFlashingLights": MADimFlashingLightsEnabled(),
            "videoAutoplay": UIAccessibility.isVideoAutoplayEnabled,
            "audioDescriptions": audioDescriptionsPreferred(),
        ]
    }

    /// Settings > Accessibility > Audio Descriptions, read from
    /// MediaAccessibility (audit D4).
    ///
    /// MAAudibleMedia.h, tvOS 27 SDK: `MAAudibleMediaCopyPreferredCharacteristics`
    /// "User preference for audible media characteristic ... An array
    /// containing the preferred order of media characteristics for audible
    /// media", and `MAMediaCharacteristicDescribesVideoForAccessibility`, "A
    /// media characteristic that indicates that a track or media selection
    /// option includes audible content that descries [sic] a video for
    /// accessibility." Both CF_AVAILABLE(10_10, 8_0), so no availability check
    /// at this app's floor. The switch is on when that characteristic is in
    /// the list.
    /// https://developer.apple.com/documentation/mediaaccessibility/maaudiblemediacopypreferredcharacteristics()
    ///
    /// Apple, HIG Settings: "Respect people's systemwide settings and avoid
    /// including redundant versions of them in your custom settings area." The
    /// Dart side lets it pick an audio-description track as the app's own
    /// "Prefer audio description" preference does.
    private func audioDescriptionsPreferred() -> Bool {
        let preferred = MAAudibleMediaCopyPreferredCharacteristics().takeRetainedValue()
            as? [String] ?? []
        return preferred.contains(MAMediaCharacteristicDescribesVideoForAccessibility as String)
    }

    /// kMAAudibleMediaSettingsChangedNotification, "CFNotification sent when
    /// any user-defined audible media settings are changed" (MAAudibleMedia.h).
    /// Registered on the Darwin centre, the one that carries a change made in
    /// Settings, another process, while this app is open, as the Dim Flashing
    /// Lights registration is.
    private func observeAudibleMediaChanges() {
        let observer = Unmanaged.passUnretained(self).toOpaque()
        CFNotificationCenterAddObserver(
            CFNotificationCenterGetDarwinNotifyCenter(),
            observer,
            { _, observer, _, _, _ in
                guard let observer else { return }
                let channel = Unmanaged<AppleTvSystemChannel>
                    .fromOpaque(observer).takeUnretainedValue()
                DispatchQueue.main.async {
                    channel.pushAccessibilityState()
                }
            },
            kMAAudibleMediaSettingsChangedNotification,
            nil,
            .deliverImmediately)
    }

    /// Settings > Accessibility > Display and Text Size > Reduce Bright
    /// Effects. This is the switch that governs the focus illumination.
    ///
    /// CORRECTED 2026-09-13. This comment previously put a sentence about
    /// minimising "highlighting and flashing of onscreen elements" inside
    /// quotation marks and attributed it to Apple. **That sentence is not in
    /// the tvOS 26.5 SDK.** Searched every framework header and the SwiftUI
    /// interface: zero hits. It came here second hand and should never have
    /// been quoted. Do not restore it without a source.
    ///
    /// What Apple actually writes, in full, is the one line above the symbol
    /// in AXSettings.h:
    ///     // Returns whether the system preference for reduce bright effects
    ///     // is enabled
    ///
    /// So the behaviour this app derives from it, damping the focus veil, is
    /// the project's own reading of a setting Apple names and does not
    /// otherwise define for us. That is a defensible choice and it is ours,
    /// not a rule handed down.
    ///
    /// AXReduceHighlightingEffectsEnabled / AccessibilitySettings
    /// .isReduceHighlightingEffectsEnabled, Accessibility framework, tvOS 26.4:
    /// https://developer.apple.com/documentation/accessibility/accessibilitysettings/isreducehighlightingeffectsenabled
    ///
    /// The deployment floor is 17.0 and stays there. An availability check is
    /// all this needs; raising the floor to 26.4 would drop every Apple TV in
    /// the house that has not taken that update. Below 26.4 the setting does
    /// not exist, so false is the truthful answer rather than a fallback.
    private func reduceBrightEffectsEnabled() -> Bool {
        if #available(tvOS 26.4, *) {
            return AccessibilitySettings.isReduceHighlightingEffectsEnabled
        }
        return false
    }

    /// Button Shapes, now read through its replacement where the box has one.
    ///
    /// CORRECTED 2026-09-13. The comment here used to say the replacement
    /// would be "adopted once the deployment floor allows it", which was wrong
    /// on its own terms: the floor never had to move. `AXShowBordersEnabled()`
    /// is tvOS 26.1 and an availability check reaches it from a 17.0 floor for
    /// exactly the same reason the 26.4 check two functions above reaches
    /// Reduce Bright Effects. The file was inconsistent with itself.
    ///
    /// AXSettings.h:41, tvOS 26.5 SDK: `AX_EXTERN BOOL AXShowBordersEnabled
    /// (void) API_AVAILABLE(ios(26.1), ..., tvos(26.1), ...)
    /// NS_REFINED_FOR_SWIFT`, surfaced by the framework's Swift overlay as
    /// `AccessibilitySettings.showBordersEnabled`
    /// (Accessibility.swiftmodule/arm64-apple-tvos.swiftinterface:300-305).
    ///
    /// The old `#available(tvOS 14.0, *)` around `UIAccessibility
    /// .buttonShapesEnabled` was dead: the app's floor is 17.0, so it was
    /// always true. It is gone.
    private func buttonShapesEnabled() -> Bool {
        if #available(tvOS 26.1, *) {
            return AccessibilitySettings.showBordersEnabled
        }
        return UIAccessibility.buttonShapesEnabled
    }

    /// Settings > Accessibility > Motion > Dim Flashing Lights, read straight
    /// from MediaAccessibility.
    ///
    /// Apple, Human Interface Guidelines, Accessibility: "A Dim Flashing
    /// Lights setting allows the system to calculate, mitigate, and inform
    /// people about flashing lights in a piece of media. If your app supports
    /// video playback, ensure that it responds appropriately to the Dim
    /// Flashing Lights setting."
    /// https://developer.apple.com/design/human-interface-guidelines/accessibility
    ///
    /// The tvOS 26.5 SDK header MediaAccessibility.framework/Headers/
    /// MAVideoAccommodations.h declares it as
    /// `bool MADimFlashingLightsEnabled(void) CF_AVAILABLE(13_3, 16_4)` and
    /// says of it: "Returns whether the user has enabled the setting to reduce
    /// flashing or strobing lights in video content. This setting can also be
    /// used to determine if UI in playback controls should be shown." It is
    /// available unconditionally at this app's 17.0 floor, so it needs no
    /// availability check.
    ///
    /// WHAT THIS DOES NOT DO, said plainly. The frame level mitigation Apple
    /// offers is `MAFlashingLightsProcessor` in
    /// MediaAccessibility/MAFlashingLightsProcessing.h, which analyses and
    /// darkens an IOSurface per frame. It is not used here. Wiring it in means
    /// intercepting every decoded frame inside the Aether pipeline, and that
    /// pipeline is the one part of this app that has been verified on real
    /// hardware. Bridging the switch and honouring it in what the app itself
    /// draws is what this change covers; dimming the video itself is not done
    /// and is written down as not done rather than implied.
    private func observeDimFlashingLightsChanges() {
        let observer = Unmanaged.passUnretained(self).toOpaque()
        CFNotificationCenterAddObserver(
            CFNotificationCenterGetDarwinNotifyCenter(),
            observer,
            { _, observer, _, _, _ in
                guard let observer else { return }
                let channel = Unmanaged<AppleTvSystemChannel>
                    .fromOpaque(observer).takeUnretainedValue()
                DispatchQueue.main.async {
                    channel.pushAccessibilityState()
                }
            },
            kMADimFlashingLightsChangedNotification,
            nil,
            .deliverImmediately)
    }

    /// reduceTransparencyStatusDidChangeNotification:
    /// https://developer.apple.com/documentation/uikit/uiaccessibility/reducetransparencystatusdidchangenotification
    /// differentiateWithoutColorDidChangeNotification (tvOS 13):
    /// https://developer.apple.com/documentation/uikit/uiaccessibility/differentiatewithoutcolordidchangenotification
    /// videoAutoplayStatusDidChangeNotification (tvOS 13), the Auto-Play Video
    /// Previews switch that `UIAccessibility.isVideoAutoplayEnabled` reads,
    /// "A Boolean value that indicates whether the Auto-Play Video Previews
    /// setting is in an enabled state" (audit D5):
    /// https://developer.apple.com/documentation/uikit/uiaccessibility/isvideoautoplayenabled
    private func observeAccessibilityChanges() {
        let center = NotificationCenter.default
        var names: [Notification.Name] = [
            UIAccessibility.reduceTransparencyStatusDidChangeNotification,
            UIAccessibility.differentiateWithoutColorDidChangeNotification,
            UIAccessibility.videoAutoplayStatusDidChangeNotification,
        ]
        // Button Shapes changes. The 26.1 notification pairs with
        // AccessibilitySettings.showBordersEnabled, which buttonShapesEnabled()
        // prefers; the UIKit one is the fallback below 26.1. Both are
        // registered rather than one or the other, because a box on 26.1 or
        // later still posts the UIKit notification and a duplicate push of the
        // same state costs a rebuild that was going to happen anyway.
        names.append(UIAccessibility.buttonShapesEnabledStatusDidChangeNotification)
        if #available(tvOS 26.1, *) {
            names.append(AccessibilitySettings.showBordersEnabledStatusDidChangeNotification)
        }
        // reduceHighlightingEffectsEnabledDidChangeNotification (tvOS 26.4).
        // Note this one lives on AccessibilitySettings in the Accessibility
        // framework, not on UIAccessibility like the three above it.
        if #available(tvOS 26.4, *) {
            names.append(AccessibilitySettings.reduceHighlightingEffectsEnabledDidChangeNotification)
        }
        for name in names {
            center.addObserver(
                self,
                selector: #selector(accessibilitySettingChanged(_:)),
                name: name,
                object: nil)
        }
    }

    @objc private func accessibilitySettingChanged(_ notification: Notification) {
        pushAccessibilityState()
    }

    private func pushAccessibilityState() {
        channel.invokeMethod("accessibilityStateChanged", arguments: accessibilityState())
    }

    // MARK: - System caption appearance

    /// The viewer's caption style from Settings > Accessibility > Subtitles and
    /// Captioning, read from the MediaAccessibility user domain, which is the
    /// domain Apple says to render captions from. Colours arrive as ARGB ints
    /// with the separate opacity preference already folded into the alpha, so
    /// the Dart side treats them exactly like its own colour preferences.
    ///
    /// MACaptionAppearanceCopyForegroundColor (tvOS 17):
    /// https://developer.apple.com/documentation/mediaaccessibility/macaptionappearancecopyforegroundcolor(_:_:)
    /// MACaptionAppearanceCopyBackgroundColor (per-glyph box):
    /// https://developer.apple.com/documentation/mediaaccessibility/macaptionappearancecopybackgroundcolor(_:_:)
    /// MACaptionAppearanceCopyWindowColor (box behind all glyphs):
    /// https://developer.apple.com/documentation/mediaaccessibility/macaptionappearancecopywindowcolor(_:_:)
    /// MACaptionAppearanceGetForegroundOpacity and its background/window twins:
    /// https://developer.apple.com/documentation/mediaaccessibility/macaptionappearancegetforegroundopacity(_:_:)
    /// MACaptionAppearanceGetRelativeCharacterSize:
    /// https://developer.apple.com/documentation/mediaaccessibility/macaptionappearancegetrelativecharactersize(_:_:)
    /// MACaptionAppearanceGetTextEdgeStyle:
    /// https://developer.apple.com/documentation/mediaaccessibility/macaptionappearancegettextedgestyle(_:_:)
    /// MACaptionAppearanceCopyFontDescriptorForStyle:
    /// https://developer.apple.com/documentation/mediaaccessibility/macaptionappearancecopyfontdescriptorforstyle(_:_:_:)
    /// MACaptionAppearanceGetDisplayType (alwaysOn is the "Closed Captions +
    /// SDH" switch):
    /// https://developer.apple.com/documentation/mediaaccessibility/macaptionappearancegetdisplaytype(_:)
    private func captionAppearance() -> [String: Any] {
        let domain = MACaptionAppearanceDomain.user
        var behavior = MACaptionAppearanceBehavior.useValue

        let foreground = MACaptionAppearanceCopyForegroundColor(domain, &behavior)
            .takeRetainedValue()
        let foregroundOpacity = MACaptionAppearanceGetForegroundOpacity(domain, &behavior)
        let background = MACaptionAppearanceCopyBackgroundColor(domain, &behavior)
            .takeRetainedValue()
        let backgroundOpacity = MACaptionAppearanceGetBackgroundOpacity(domain, &behavior)
        let window = MACaptionAppearanceCopyWindowColor(domain, &behavior)
            .takeRetainedValue()
        let windowOpacity = MACaptionAppearanceGetWindowOpacity(domain, &behavior)
        let scale = MACaptionAppearanceGetRelativeCharacterSize(domain, &behavior)
        let edge = MACaptionAppearanceGetTextEdgeStyle(domain, &behavior)
        let font = MACaptionAppearanceCopyFontDescriptorForStyle(
            domain, &behavior, .default
        ).takeRetainedValue()
        let displayType = MACaptionAppearanceGetDisplayType(domain)

        return [
            "textColor": Self.argb(foreground, opacity: foregroundOpacity),
            "backgroundColor": Self.argb(background, opacity: backgroundOpacity),
            "windowColor": Self.argb(window, opacity: windowOpacity),
            "characterScale": Double(scale),
            "textEdgeStyle": edge.rawValue,
            "fontWeight": Self.cssWeight(of: font),
            "fontName": Self.postScriptName(of: font) as Any,
            "fontFamily": Self.familyName(of: font) as Any,
            "displayType": displayType.rawValue,
        ]
    }

    /// kMACaptionAppearanceSettingsChangedNotification (tvOS 17):
    /// https://developer.apple.com/documentation/mediaaccessibility/kmacaptionappearancesettingschangednotification
    ///
    /// Registered on both the process-local centre and the Darwin centre. The
    /// framework's own strings name the Darwin channel
    /// (com.apple.mediaaccessibility.captionAppearanceSettingsChanged) and
    /// Settings lives in another process, so the Darwin registration is the
    /// one that carries a change made while this app is open.
    private func observeCaptionAppearanceChanges() {
        let name = kMACaptionAppearanceSettingsChangedNotification as String
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(captionAppearanceChanged(_:)),
            name: Notification.Name(name),
            object: nil)
        let observer = Unmanaged.passUnretained(self).toOpaque()
        CFNotificationCenterAddObserver(
            CFNotificationCenterGetDarwinNotifyCenter(),
            observer,
            { _, observer, _, _, _ in
                guard let observer else { return }
                let channel = Unmanaged<AppleTvSystemChannel>
                    .fromOpaque(observer).takeUnretainedValue()
                DispatchQueue.main.async {
                    channel.pushCaptionAppearance()
                }
            },
            kMACaptionAppearanceSettingsChangedNotification,
            nil,
            .deliverImmediately)
    }

    @objc private func captionAppearanceChanged(_ notification: Notification) {
        pushCaptionAppearance()
    }

    private func pushCaptionAppearance() {
        channel.invokeMethod("captionAppearanceChanged", arguments: captionAppearance())
    }

    // MARK: - System caption styles (profiles)

    /// Every caption style the box knows (Settings > Accessibility >
    /// Subtitles and Captioning > Style), for the subtitle style picker (plan
    /// .spec/TVOS27-FULL-ADOPTION-PLAN-2026-09-24.md section 4.5, batch H3;
    /// the Dart picker is batch D1). Plain data:
    ///
    ///     {
    ///       "activeId": String,
    ///       "profiles": [
    ///         { "id": String, "name": String, "active": Bool,
    ///           "style": <the getCaptionAppearance map> or null },
    ///       ]
    ///     }
    ///
    /// `style` is the same map `getCaptionAppearance` returns, read as if that
    /// profile were active, so Dart can draw a sample line in each style with
    /// its own caption painter without switching the viewer's style.
    /// `displayType` in it is the system-wide Closed Captions switch, not a
    /// property of the style.
    ///
    /// Apple, MediaAccessibility (tvOS 26.0 in DocC, so no availability check
    /// at this app's 26.0 floor; MACaptionAppearance.h:366-401, 27 SDK):
    /// - MACaptionAppearanceCopyProfileIDs: "Copies all system and user
    ///   defined profiles, each represented by a CFString containing a
    ///   non-human-readable ID".
    ///   https://developer.apple.com/documentation/mediaaccessibility/macaptionappearancecopyprofileids()
    /// - MACaptionAppearanceCopyProfileName: "A human-readable name of the
    ///   provided profileID".
    ///   https://developer.apple.com/documentation/mediaaccessibility/macaptionappearancecopyprofilename(_:)
    /// - MACaptionAppearanceCopyActiveProfileID: "Gets the
    ///   currently-selected caption drawing profileID system wide."
    ///   https://developer.apple.com/documentation/mediaaccessibility/macaptionappearancecopyactiveprofileid()
    /// - MACaptionAppearanceExecuteBlockForProfileID: "Executes a block of
    ///   code as if the provided profileID was active. This is used in cases
    ///   such as a need to get the fonts and colors of a profileID without
    ///   changing the currently selected profileID."
    ///   https://developer.apple.com/documentation/mediaaccessibility/macaptionappearanceexecuteblockforprofileid(_:_:)
    ///
    /// Apple does not say whether that block runs before the call returns.
    /// The block is only trusted if it has run by then; if it has not,
    /// `style` is null and an `MTV-CAPS` probe says so, rather than a style
    /// being read from the wrong profile.
    private func listCaptionProfiles() -> [String: Any] {
        let ids = Self.captionProfileIDs()
        let activeId = MACaptionAppearanceCopyActiveProfileID() as String
        var profiles: [[String: Any]] = []
        var stylesMissed = 0
        for id in ids {
            let name = MACaptionAppearanceCopyProfileName(id as CFString) as String
            var style: [String: Any]?
            MACaptionAppearanceExecuteBlockForProfileID(id as CFString) {
                style = self.captionAppearance()
            }
            if style == nil { stylesMissed += 1 }
            profiles.append([
                "id": id,
                "name": name,
                "active": id == activeId,
                "style": style as Any? ?? NSNull(),
            ])
        }
        MoonTvLog.probe(
            "MTV-CAPS list profiles=\(ids.count) active=\(activeId) stylesMissed=\(stylesMissed)")
        return ["activeId": activeId, "profiles": profiles]
    }

    /// Makes `id` the viewer's caption style, system wide (the same setting
    /// tvOS Settings changes). Answers whether the active style reads back
    /// as `id` afterwards.
    ///
    /// Apple, MACaptionAppearanceSetActiveProfileID: "Sets the
    /// currently-selected caption drawing profileID system wide. Behavior is
    /// undefined if NULL or an invalid profileID is provided"
    /// https://developer.apple.com/documentation/mediaaccessibility/macaptionappearancesetactiveprofileid(_:)
    /// so an id that is not in MACaptionAppearanceCopyProfileIDs is refused
    /// with `unknown_caption_profile` and never reaches it. No entitlement is
    /// named for it in DocC; whether a third-party app may set it has not been
    /// tried on the box.
    ///
    /// The new style is pushed to Dart straight away as
    /// `captionAppearanceChanged`. The settings-changed observers above may
    /// push it again; that is harmless, and nobody has measured whether a
    /// change made by this process reaches them.
    private func setCaptionProfile(_ id: String?, result: @escaping FlutterResult) {
        guard let id, Self.captionProfileIDs().contains(id) else {
            MoonTvLog.probe("MTV-CAPS set refused id=\(id ?? "nil")")
            result(FlutterError(
                code: "unknown_caption_profile",
                message: "Not one of MACaptionAppearanceCopyProfileIDs",
                details: id))
            return
        }
        MACaptionAppearanceSetActiveProfileID(id as CFString)
        let nowActive = MACaptionAppearanceCopyActiveProfileID() as String
        MoonTvLog.probe("MTV-CAPS set id=\(id) nowActive=\(nowActive)")
        pushCaptionAppearance()
        result(nowActive == id)
    }

    private static func captionProfileIDs() -> [String] {
        (MACaptionAppearanceCopyProfileIDs() as? [String]) ?? []
    }

    /// Packs a CGColor as 0xAARRGGBB, the layout the app's colour preferences
    /// already use, with the caption opacity preference multiplied into alpha.
    private static func argb(_ color: CGColor, opacity: CGFloat) -> Int {
        var red: CGFloat = 1, green: CGFloat = 1, blue: CGFloat = 1, alpha: CGFloat = 1
        if !UIColor(cgColor: color).getRed(&red, green: &green, blue: &blue, alpha: &alpha) {
            var white: CGFloat = 1
            if UIColor(cgColor: color).getWhite(&white, alpha: &alpha) {
                red = white
                green = white
                blue = white
            }
        }
        let a = clampByte(alpha * min(max(opacity, 0), 1))
        return (a << 24) | (clampByte(red) << 16) | (clampByte(green) << 8) | clampByte(blue)
    }

    private static func clampByte(_ unit: CGFloat) -> Int {
        Int((min(max(unit, 0), 1) * 255).rounded())
    }

    /// CoreText's weight trait runs -1...1 with 0 as regular; the overlay's
    /// weight preference is a CSS number, so bold and up become 700.
    private static func cssWeight(of descriptor: CTFontDescriptor) -> Int {
        guard
            let traits = CTFontDescriptorCopyAttribute(descriptor, kCTFontTraitsAttribute)
                as? [CFString: Any],
            let weight = traits[kCTFontWeightTrait] as? Double
        else { return 400 }
        if weight >= 0.55 { return 800 }
        if weight >= 0.3 { return 700 }
        if weight >= 0.15 { return 600 }
        if weight <= -0.3 { return 300 }
        return 400
    }

    private static func postScriptName(of descriptor: CTFontDescriptor) -> String? {
        CTFontDescriptorCopyAttribute(descriptor, kCTFontNameAttribute) as? String
    }

    /// The caption face's family, which is what the subtitle renderer asks
    /// for at the app's own weight (audit D6); nil for a system-private
    /// family, whose name starts with a dot and cannot be asked for by name.
    private static func familyName(of descriptor: CTFontDescriptor) -> String? {
        guard
            let family = CTFontDescriptorCopyAttribute(descriptor, kCTFontFamilyNameAttribute)
                as? String,
            !family.isEmpty, !family.hasPrefix(".")
        else { return nil }
        return family
    }

    private func keyboardType(for purpose: String?) -> UIKeyboardType {
        switch purpose {
        case "url":
            return .URL
        case "email":
            return .emailAddress
        case "numeric":
            return .numberPad
        default:
            return .default
        }
    }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }

    func textFieldDidEndEditing(_ textField: UITextField) {
        let completion = textInputResult
        textInputResult = nil
        textField.removeFromSuperview()
        completion?(textField.text ?? "")
    }

    /// Ends a request and takes the field back out of the view, so none of it
    /// is left behind between two keyboards.
    private func finishTextInput(with value: String?) {
        let completion = textInputResult
        textInputResult = nil
        textField.resignFirstResponder()
        textField.removeFromSuperview()
        completion?(value)
    }
}
