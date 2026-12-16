import Accessibility
import Flutter
import MediaAccessibility
import UIKit

/// The iPhone and iPad end of the system accessibility bridge, over
/// `moonfin/ios_accessibility` (lib/util/idiom/apple_tv_accessibility.dart).
///
/// HIG audit 2026-10-05, H5: Flutter 3.44 forwards Reduce Motion, Bold Text,
/// Increase Contrast and Invert Colours through dart:ui's
/// AccessibilityFeatures and drops Reduce Transparency, Differentiate Without
/// Colour, Button Shapes and Dim Flashing Lights, and the caption appearance
/// from Settings > Accessibility > Subtitles & Captioning never reaches it at
/// all. The Apple TV has had a native bridge for these since 2026-09-25
/// (tvos/Runner/AppleTvSystemChannel.swift); the phone app had none, so every
/// Reduce Transparency branch in the Dart code was dead there. This is the
/// twin. It answers the same two questions in the same payload shape
/// (`getAccessibilityState`, `getCaptionAppearance`) and pushes the same two
/// change calls, so the one Dart class reads either host without knowing which.
///
/// Deliberately a separate channel name, not `moonfin/appletv_system`: other
/// Dart code sends Apple TV-only calls on that name (idle timer, gamepad,
/// text input), and a host answering it on the phone would change what those
/// do here. The tvOS file is not shared into this target and is not touched.
///
/// It also carries one call the other way, `setSecondWindowText`: the words
/// the extra-window placeholder shows (SceneDelegate.swift), in the app's own
/// language, so that screen is not hard-coded English (audit H30).
@MainActor
final class IosSystemChannel: NSObject {
    static let channelName = "moonfin/ios_accessibility"

    /// What the extra-window placeholder says. Set from Dart once the app has
    /// its language; the English default covers the moment before that.
    static var secondWindowText = "Moon TV is already open in another window."

    private let channel: FlutterMethodChannel

    init(messenger: FlutterBinaryMessenger) {
        channel = FlutterMethodChannel(name: Self.channelName, binaryMessenger: messenger)
        super.init()
        channel.setMethodCallHandler { [weak self] call, result in
            // Flutter calls method-channel handlers on the platform (main)
            // thread.
            MainActor.assumeIsolated {
                self?.handle(call, result: result)
            }
        }
        observeAccessibilityChanges()
        observeDarwinChanges()
    }

    /// Same reasoning as AppleTvSystemChannel's deinit: both centres are
    /// unregistered synchronously, and each Darwin callback takes a real
    /// reference for its hop to the main queue. The AppDelegate holds this
    /// object for the life of the process in any case.
    deinit {
        NotificationCenter.default.removeObserver(self)
        CFNotificationCenterRemoveEveryObserver(
            CFNotificationCenterGetDarwinNotifyCenter(),
            Unmanaged.passUnretained(self).toOpaque())
    }

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "getAccessibilityState":
            result(accessibilityState())
        case "getCaptionAppearance":
            result(captionAppearance())
        case "setSecondWindowText":
            if let text = call.arguments as? String, !text.isEmpty {
                Self.secondWindowText = text
            }
            result(nil)
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    // MARK: - System accessibility settings

    /// The same keys the Apple TV host sends.
    ///
    /// UIAccessibility.isReduceTransparencyEnabled (iOS 8):
    /// https://developer.apple.com/documentation/uikit/uiaccessibility/isreducetransparencyenabled
    /// UIAccessibility.shouldDifferentiateWithoutColor (iOS 13):
    /// https://developer.apple.com/documentation/uikit/uiaccessibility/shoulddifferentiatewithoutcolor
    /// MADimFlashingLightsEnabled, MAVideoAccommodations.h (iPhoneOS 27 SDK):
    /// `CF_AVAILABLE(13_3, 16_4)`, "Returns whether the user has enabled the
    /// setting to reduce flashing or strobing lights in video content."
    /// UIAccessibility.isVideoAutoplayEnabled (iOS 13), Auto-Play Video
    /// Previews. Audio Descriptions from MAAudibleMedia, as on the Apple TV.
    private func accessibilityState() -> [String: Any] {
        var state: [String: Any] = [
            "reduceTransparency": UIAccessibility.isReduceTransparencyEnabled,
            "differentiateWithoutColor": UIAccessibility.shouldDifferentiateWithoutColor,
            "buttonShapes": buttonShapesEnabled(),
            "reduceBrightEffects": reduceBrightEffectsEnabled(),
            "videoAutoplay": UIAccessibility.isVideoAutoplayEnabled,
            "audioDescriptions": audioDescriptionsPreferred(),
        ]
        // The floor is iOS 16.0 and the function is N.4. Below that the
        // setting does not exist, so the key is left out and Dart reads it as
        // off, which is the truthful answer there.
        if #available(iOS 16.4, *) {
            state["dimFlashingLights"] = MADimFlashingLightsEnabled()
        }
        return state
    }

    /// Settings > Accessibility > Display & Text Size > Button Shapes.
    /// AccessibilitySettings.showBordersEnabled is iOS 26.1
    /// (Accessibility.swiftmodule, iPhoneOS 27 SDK); UIAccessibility
    /// .buttonShapesEnabled (iOS 14) is the fallback below it.
    private func buttonShapesEnabled() -> Bool {
        if #available(iOS 26.1, *) {
            return AccessibilitySettings.showBordersEnabled
        }
        return UIAccessibility.buttonShapesEnabled
    }

    /// AXReduceHighlightingEffectsEnabled, AXSettings.h (iPhoneOS 27 SDK):
    /// `API_AVAILABLE(ios(26.4), ...)`. Sent for parity with the Apple TV
    /// payload; the Dart side uses it only to damp the focus light.
    private func reduceBrightEffectsEnabled() -> Bool {
        if #available(iOS 26.4, *) {
            return AccessibilitySettings.isReduceHighlightingEffectsEnabled
        }
        return false
    }

    private func audioDescriptionsPreferred() -> Bool {
        let preferred = MAAudibleMediaCopyPreferredCharacteristics().takeRetainedValue()
            as? [String] ?? []
        return preferred.contains(MAMediaCharacteristicDescribesVideoForAccessibility as String)
    }

    /// UIKit's own change notifications, posted in this process when a switch
    /// changes in Settings while the app is open.
    /// reduceTransparencyStatusDidChangeNotification:
    /// https://developer.apple.com/documentation/uikit/uiaccessibility/reducetransparencystatusdidchangenotification
    /// differentiateWithoutColorDidChangeNotification (iOS 13),
    /// buttonShapesEnabledStatusDidChangeNotification (iOS 14),
    /// videoAutoplayStatusDidChangeNotification (iOS 13), and the two
    /// AccessibilitySettings ones behind their availability.
    ///
    /// Increase Contrast is not here: Flutter's view controller already
    /// observes darkerSystemColorsStatusDidChangeNotification and forwards it
    /// as AccessibilityFeatures.highContrast, and the Dart class re-applies the
    /// glass on didChangeAccessibilityFeatures, which before this change was
    /// never registered on the phone.
    private func observeAccessibilityChanges() {
        let center = NotificationCenter.default
        var names: [Notification.Name] = [
            UIAccessibility.reduceTransparencyStatusDidChangeNotification,
            UIAccessibility.differentiateWithoutColorDidChangeNotification,
            UIAccessibility.buttonShapesEnabledStatusDidChangeNotification,
            UIAccessibility.videoAutoplayStatusDidChangeNotification,
        ]
        if #available(iOS 26.1, *) {
            names.append(AccessibilitySettings.showBordersEnabledStatusDidChangeNotification)
        }
        if #available(iOS 26.4, *) {
            names.append(AccessibilitySettings.reduceHighlightingEffectsEnabledDidChangeNotification)
        }
        for name in names {
            center.addObserver(
                self,
                selector: #selector(accessibilitySettingChanged(_:)),
                name: name,
                object: nil)
        }
        // The caption appearance's process-local notification.
        center.addObserver(
            self,
            selector: #selector(captionAppearanceChanged(_:)),
            name: Notification.Name(kMACaptionAppearanceSettingsChangedNotification as String),
            object: nil)
    }

    /// MediaAccessibility posts its changes on the Darwin centre, the one that
    /// carries a change made in Settings (another process) while the app is
    /// open: kMACaptionAppearanceSettingsChangedNotification,
    /// kMADimFlashingLightsChangedNotification (iOS 16.4) and
    /// kMAAudibleMediaSettingsChangedNotification.
    private func observeDarwinChanges() {
        let darwin = CFNotificationCenterGetDarwinNotifyCenter()
        let observer = Unmanaged.passUnretained(self).toOpaque()
        let pushState: CFNotificationCallback = { _, observer, _, _, _ in
            guard let observer else { return }
            let channel = Unmanaged<IosSystemChannel>.fromOpaque(observer).takeUnretainedValue()
            DispatchQueue.main.async { channel.pushAccessibilityState() }
        }
        let pushCaptions: CFNotificationCallback = { _, observer, _, _, _ in
            guard let observer else { return }
            let channel = Unmanaged<IosSystemChannel>.fromOpaque(observer).takeUnretainedValue()
            DispatchQueue.main.async { channel.pushCaptionAppearance() }
        }
        CFNotificationCenterAddObserver(
            darwin, observer, pushCaptions,
            kMACaptionAppearanceSettingsChangedNotification, nil, .deliverImmediately)
        CFNotificationCenterAddObserver(
            darwin, observer, pushState,
            kMAAudibleMediaSettingsChangedNotification, nil, .deliverImmediately)
        if #available(iOS 16.4, *) {
            CFNotificationCenterAddObserver(
                darwin, observer, pushState,
                kMADimFlashingLightsChangedNotification, nil, .deliverImmediately)
        }
    }

    @objc private func accessibilitySettingChanged(_ notification: Notification) {
        pushAccessibilityState()
    }

    @objc private func captionAppearanceChanged(_ notification: Notification) {
        pushCaptionAppearance()
    }

    private func pushAccessibilityState() {
        channel.invokeMethod("accessibilityStateChanged", arguments: accessibilityState())
    }

    private func pushCaptionAppearance() {
        channel.invokeMethod("captionAppearanceChanged", arguments: captionAppearance())
    }

    // MARK: - System caption appearance

    /// The viewer's caption style, read from the MediaAccessibility user
    /// domain, in exactly the map the Apple TV host sends
    /// (AppleTvSystemChannel.captionAppearance): ARGB ints with the opacity
    /// folded into alpha, the relative size, the edge style, the face, and
    /// `displayType` (alwaysOn is Closed Captions + SDH). Every
    /// MACaptionAppearance function used here is iOS 7.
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

    private static func familyName(of descriptor: CTFontDescriptor) -> String? {
        guard
            let family = CTFontDescriptorCopyAttribute(descriptor, kCTFontFamilyNameAttribute)
                as? String,
            !family.isEmpty, !family.hasPrefix(".")
        else { return nil }
        return family
    }
}
