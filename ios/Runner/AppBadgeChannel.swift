import Flutter
import Foundation
import UserNotifications

/// The number on Moon TV's icon on an iPhone or iPad, and the one
/// notification permission prompt: the same wire as the Apple TV's
/// (tvos/Runner/AppBadgeChannel.swift), so the Dart side is one
/// (lib/data/services/app_badge_combiner.dart and
/// lib/emergency_alerts/emergency_alert_outside_service.dart).
///
/// On iPhone and iPad the number is the active emergency alerts this device
/// shows outside the app (alerts only, on every device), and the
/// prompt asks for alerts, the badge and sounds, for the home's alert
/// notifications (docs/EMERGENCY-ALERTS-API.md section 7). Time sensitive
/// delivery needs the entitlement, not an authorization option. The prompt
/// is asked ONLY when the viewer chooses "Allow" in Settings > Emergency
/// alerts > On other screens, never on its own. Setting the number never
/// prompts and does nothing without permission.
///
/// Channel `moonfin/appletv_badge` (the name is the Apple TV's; it is the
/// same wire).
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
            Task { result(await Self.currentStatus()) }
        case Wire.request:
            UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) {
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
                let status = await Self.currentStatus()
                guard status == "authorized" || status == "provisional" || status == "ephemeral"
                else {
                    result(false)
                    return
                }
                UNUserNotificationCenter.current().setBadgeCount(count) { error in
                    MoonTvLog.probe("MTV-BADGE set count=\(count) ok=\(error == nil)")
                    DispatchQueue.main.async { result(error == nil) }
                }
            }
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    static func currentStatus() async -> String {
        let settings = await UNUserNotificationCenter.current().notificationSettings()
        switch settings.authorizationStatus {
        case .notDetermined: return "notDetermined"
        case .denied: return "denied"
        case .authorized: return "authorized"
        case .provisional: return "provisional"
        case .ephemeral: return "ephemeral"
        @unknown default: return "unknown"
        }
    }
}
