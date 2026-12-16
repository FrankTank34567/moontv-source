import Flutter
import Foundation
import UserNotifications

/// The number on Moon TV's icon on the Apple TV home screen: how many
/// emergency alerts are active for this TV, and nothing else (the owner
/// 2026-11-19: "the icon badge counts ALERTS ONLY"; the old new-recordings
/// number was removed).
///
/// tvOS notifications are badge only. The 27 SDK marks `title`, `subtitle`,
/// `body` and `sound` on `UNNotificationContent` `API_UNAVAILABLE(tvos)`, so
/// the one thing this can ever do is set a number. It asks for `.badge` and
/// nothing else, sets the count with `setBadgeCount` (tvOS 16), and never
/// schedules or receives a notification.
///
/// What the number counts, and when it goes back to zero, is decided in Dart
/// (`lib/data/services/app_badge_combiner.dart`, fed only by
/// `lib/emergency_alerts/emergency_alert_outside_service.dart`). This file
/// only asks permission and writes the number.
///
/// ZERO TRACKING. This file registers nothing and sends nothing. The
/// emergency alerts' push token (AlertsOutsideChannel.swift) goes only to
/// the household's own server, which may set the same number by a push.
///
/// Channel `moonfin/appletv_badge`, pinned against the Dart side by
/// `test/data/services/recording_badge_service_test.dart`.
@MainActor
final class AppBadgeChannel: NSObject {
    enum Wire {
        static let channel = "moonfin/appletv_badge"
        static let status = "authorizationStatus"
        static let request = "requestAuthorization"
        static let setCount = "setBadgeCount"
        static let count = "count"
    }

    private let channel: FlutterMethodChannel

    init(messenger: FlutterBinaryMessenger) {
        channel = FlutterMethodChannel(name: Wire.channel, binaryMessenger: messenger)
        super.init()
        channel.setMethodCallHandler { [weak self] call, result in
            Task { @MainActor in
                guard let self else {
                    result(nil)
                    return
                }
                self.handle(call, result: result)
            }
        }
    }

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case Wire.status:
            Task {
                let status = await Self.currentStatus()
                result(status)
            }
        case Wire.request:
            // Badge only. The system prompt says "notifications" whatever is
            // asked for; the setting's own wording (Live TV settings) tells
            // the viewer that only the number is ever used.
            UNUserNotificationCenter.current().requestAuthorization(options: [.badge]) {
                granted, error in
                MoonTvLog.probe(
                    "MTV-BADGE authorization granted=\(granted) "
                        + "error=\((error as NSError?).map { "\($0.domain):\($0.code)" } ?? "-")")
                DispatchQueue.main.async { result(granted) }
            }
        case Wire.setCount:
            let args = call.arguments as? [String: Any] ?? [:]
            let count = max(0, (args[Wire.count] as? NSNumber)?.intValue ?? 0)
            Task {
                // Never prompts: setting a badge without permission would do
                // nothing anyway, and the prompt belongs to the setting.
                let status = await Self.currentStatus()
                guard status == "authorized" || status == "provisional" else {
                    MoonTvLog.probe("MTV-BADGE set count=\(count) skipped status=\(status)")
                    result(false)
                    return
                }
                UNUserNotificationCenter.current().setBadgeCount(count) { error in
                    MoonTvLog.probe(
                        "MTV-BADGE set count=\(count) ok=\(error == nil) status=\(status)")
                    DispatchQueue.main.async { result(error == nil) }
                }
            }
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    /// `notDetermined`, `denied`, `authorized`, `provisional`, or `unknown`
    /// for a value this SDK does not name. (`ephemeral` is App Clips only and
    /// `API_UNAVAILABLE(tvos)` in the 27 SDK, so it cannot be named here.)
    private static func currentStatus() async -> String {
        let settings = await UNUserNotificationCenter.current().notificationSettings()
        switch settings.authorizationStatus {
        case .notDetermined: return "notDetermined"
        case .denied: return "denied"
        case .authorized: return "authorized"
        case .provisional: return "provisional"
        @unknown default: return "unknown"
        }
    }
}
