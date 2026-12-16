import CoreLocation
import CoreTelephony
import Flutter
import Foundation
import UIKit
import UserNotifications

/// Emergency alerts outside Moon TV on iPhone and iPad (the server scripts
/// docs/EMERGENCY-ALERTS-API.md section 7): the push token, the home's
/// pushes, the notifications they leave behind, and what this device is.
///
/// HOW THEY GO AWAY (the owner 2026-11-18: "there needs to be a plan for how
/// those go away as well"). The home sends each alert with
/// `apns-collapse-id: <lineage>`, so an Update replaces its notification
/// (for a remote notification the request identifier IS that id), and each
/// carries `moontv.lineage` in its userInfo. When an alert is no longer ON
/// for this device (cancelled, expired, updated out of the area, dismissed
/// here, a setting turned off) the home sends a background push
/// (`moontv.kind == "ended"`, `lineages`): this removes those delivered
/// notifications at once, by userInfo and by identifier, and hands the rest
/// to Dart (the number on the icon, the alerts asked for again). A
/// background push may be held back by the system, so Dart also removes,
/// on every launch and every refresh, each delivered alert notification
/// whose lineage is no longer ON ("keepDelivered").
///
/// A tap opens that alert's details in Moon TV (Dart: `/alert/<lineage>`).
/// In front, an alert's notification goes to the list without a banner or a
/// sound: the app is already showing the alert itself.
///
/// WEA: whether this device gets Wireless Emergency Alerts, from
/// CoreTelephony (never guessed from the model name): a cellular radio in
/// service now means yes; an iPad with no cellular information means no; an
/// iPhone that cannot tell (airplane mode, no service at this moment) is
/// sent as unknown (null), which the home counts as capable.
///
/// Channel `moonfin/alerts_outside` (lib/emergency_alerts/
/// emergency_alert_outside_service.dart, `AlertsOutsideWire`).
@MainActor
final class AlertsOutsideChannel: NSObject {
    enum Wire {
        static let channel = "moonfin/alerts_outside"
        static let deviceInfo = "deviceInfo"
        static let registerForPush = "registerForPush"
        static let writeShelf = "writeShelf"
        static let removeDelivered = "removeDelivered"
        static let keepDelivered = "keepDelivered"
        static let takePending = "takePending"
        static let locationStatus = "locationStatus"
        static let requestLocation = "requestLocation"
        static let currentLocation = "currentLocation"
        static let onToken = "onToken"
        static let onPush = "onPush"
        static let onOpenAlert = "onOpenAlert"
    }

    static private(set) var shared: AlertsOutsideChannel?

    private let channel: FlutterMethodChannel
    private let location = AlertsLocation()
    /// Held for Dart until it asks (`takePending`): a token that came
    /// before Dart listened, and the alert of a tap that launched the app.
    private static var pendingToken: String?
    private static var pendingOpen: String?

    init(messenger: FlutterBinaryMessenger) {
        channel = FlutterMethodChannel(name: Wire.channel, binaryMessenger: messenger)
        super.init()
        Self.shared = self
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

    // MARK: - Dart to native

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        let args = call.arguments as? [String: Any] ?? [:]
        switch call.method {
        case Wire.deviceInfo:
            let pad = UIDevice.current.userInterfaceIdiom == .pad
            var info: [String: Any] = [
                "platform": "ios",
                "deviceKind": pad ? "ipad" : "iphone",
                "environment": Self.apsEnvironment(),
                "bundleId": Bundle.main.bundleIdentifier ?? "",
            ]
            if let wea = Self.weaCapable(isPad: pad) {
                info["weaCapable"] = wea
            } else {
                info["weaCapable"] = NSNull()
            }
            result(info)
        case Wire.registerForPush:
            UIApplication.shared.registerForRemoteNotifications()
            result(nil)
        case Wire.writeShelf:
            result(nil)  // No Top Shelf on iPhone or iPad.
        case Wire.removeDelivered:
            Self.removeDelivered(lineages: args["lineages"] as? [String] ?? []) { result(nil) }
        case Wire.keepDelivered:
            Self.keepDelivered(lineages: args["lineages"] as? [String] ?? []) { result(nil) }
        case Wire.takePending:
            var out: [String: Any] = [:]
            if let t = Self.pendingToken { out["token"] = t }
            if let o = Self.pendingOpen { out["openLineage"] = o }
            Self.pendingOpen = nil
            result(out)
        case Wire.locationStatus:
            result(location.status())
        case Wire.requestLocation:
            location.requestPermission(result)
        case Wire.currentLocation:
            location.current(result)
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    // MARK: - The token

    static func didRegister(deviceToken: Data) {
        let hex = deviceToken.map { String(format: "%02x", $0) }.joined()
        pendingToken = hex
        MoonTvLog.probe("MTV-ALERT outside token bytes=\(deviceToken.count)")
        shared?.channel.invokeMethod(Wire.onToken, arguments: ["token": hex])
    }

    static func didFailToRegister(_ error: Error) {
        let e = error as NSError
        MoonTvLog.probe("MTV-ALERT outside token failed \(e.domain):\(e.code)")
    }

    // MARK: - Pushes

    /// The `moontv` block of a push, when it is one of the home's.
    nonisolated static func moontv(of userInfo: [AnyHashable: Any]) -> [String: Any]? {
        userInfo["moontv"] as? [String: Any]
    }

    /// A link-id shaped lineage (letters, digits, dashes, 1 to 64), or nil.
    nonisolated static func lineage(_ raw: Any?) -> String? {
        guard let s = raw as? String, !s.isEmpty, s.count <= 64,
            s.unicodeScalars.allSatisfy({
                CharacterSet.alphanumerics.contains($0) && $0.isASCII || $0 == "-"
            })
        else { return nil }
        return s
    }

    /// A background push from the home. True when it was ours.
    static func handleRemote(
        _ userInfo: [AnyHashable: Any],
        completion: @escaping (UIBackgroundFetchResult) -> Void
    ) -> Bool {
        guard let moontv = moontv(of: userInfo) else { return false }
        let kind = moontv["kind"] as? String ?? ""
        MoonTvLog.probe("MTV-ALERT outside push kind=\(kind)")
        let once = CompletionOnce(completion)
        let forward = {
            guard let shared else {
                once.finish(.noData)
                return
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 25) { once.finish(.failed) }
            shared.channel.invokeMethod(Wire.onPush, arguments: ["moontv": moontv]) { _ in
                once.finish(.newData)
            }
        }
        if kind == "ended" {
            // At once, before Dart is asked anything: the notifications of
            // the alerts that ended go, and the number when the home sent
            // one (`moontv.badge`; otherwise Dart sets it).
            let lineages = (moontv["lineages"] as? [Any] ?? []).compactMap { lineage($0) }
            removeDelivered(lineages: lineages) {
                if let n = (moontv["badge"] as? NSNumber)?.intValue, n >= 0 {
                    UNUserNotificationCenter.current().setBadgeCount(n) { _ in }
                }
                forward()
            }
            return true
        }
        forward()
        return true
    }

    /// An alert's notification while Moon TV is in front: to the list only
    /// (the app shows the alert itself), and Dart asks for the alerts now.
    /// Nil when it is not ours.
    static func presentationInFront(
        _ notification: UNNotification
    ) -> UNNotificationPresentationOptions? {
        guard let moontv = moontv(of: notification.request.content.userInfo) else { return nil }
        shared?.channel.invokeMethod(Wire.onPush, arguments: ["moontv": moontv])
        return [.list, .badge]
    }

    /// A tap on an alert's notification: its details. True when it was ours.
    static func handleTap(_ response: UNNotificationResponse) -> Bool {
        guard let moontv = moontv(of: response.notification.request.content.userInfo)
        else { return false }
        guard let l = lineage(moontv["lineage"]) else { return true }
        if let shared {
            pendingOpen = l
            shared.channel.invokeMethod(Wire.onOpenAlert, arguments: ["lineage": l]) { r in
                // Dart not listening yet: kept for `takePending`.
                if (r as AnyObject?) !== FlutterMethodNotImplemented { pendingOpen = nil }
            }
        } else {
            pendingOpen = l
        }
        return true
    }

    // MARK: - Delivered notifications

    /// The lineage a delivered notification is for, when it is one of the
    /// home's alert notifications.
    nonisolated private static func lineageOf(_ n: UNNotification) -> String? {
        guard let moontv = moontv(of: n.request.content.userInfo) else { return nil }
        return lineage(moontv["lineage"]) ?? lineage(n.request.identifier)
    }

    static func removeDelivered(lineages: [String], done: @escaping @MainActor () -> Void) {
        let doomed = Set(lineages)
        guard !doomed.isEmpty else {
            done()
            return
        }
        let center = UNUserNotificationCenter.current()
        // By identifier: the apns-collapse-id is the lineage.
        center.removeDeliveredNotifications(withIdentifiers: Array(doomed))
        center.getDeliveredNotifications { notes in
            let ids = notes.filter { n in
                doomed.contains(n.request.identifier)
                    || (lineageOf(n).map { doomed.contains($0) } ?? false)
            }.map { $0.request.identifier }
            if !ids.isEmpty {
                UNUserNotificationCenter.current().removeDeliveredNotifications(withIdentifiers: ids)
            }
            MoonTvLog.probe("MTV-ALERT outside removed=\(ids.count) asked=\(doomed.count)")
            DispatchQueue.main.async { done() }
        }
    }

    static func keepDelivered(lineages: [String], done: @escaping @MainActor () -> Void) {
        let keep = Set(lineages)
        let center = UNUserNotificationCenter.current()
        center.getDeliveredNotifications { notes in
            let ids = notes.filter { n in
                guard let l = lineageOf(n) else { return false }
                return !keep.contains(l)
            }.map { $0.request.identifier }
            if !ids.isEmpty {
                UNUserNotificationCenter.current().removeDeliveredNotifications(withIdentifiers: ids)
                MoonTvLog.probe("MTV-ALERT outside removed=\(ids.count) kept=\(keep.count)")
            }
            DispatchQueue.main.async { done() }
        }
    }

    // MARK: - What this device is

    /// True when a cellular radio is in service now, false for an iPad with
    /// no cellular information, nil when an iPhone cannot tell.
    nonisolated static func weaCapable(isPad: Bool) -> Bool? {
        let info = CTTelephonyNetworkInfo()
        if let radios = info.serviceCurrentRadioAccessTechnology, !radios.isEmpty {
            return true
        }
        if isPad { return false }
        return nil
    }

    /// `sandbox` for a development-signed build (the household's own),
    /// `production` for App Store and TestFlight builds (no embedded
    /// profile, or one that says production).
    nonisolated static func apsEnvironment() -> String {
        guard let url = Bundle.main.url(forResource: "embedded", withExtension: "mobileprovision"),
            let data = try? Data(contentsOf: url),
            let start = data.range(of: Data("<?xml".utf8)),
            let end = data.range(of: Data("</plist>".utf8), in: start.lowerBound..<data.endIndex),
            let plist = try? PropertyListSerialization.propertyList(
                from: data.subdata(in: start.lowerBound..<end.upperBound), format: nil)
                as? [String: Any],
            let entitlements = plist["Entitlements"] as? [String: Any]
        else { return "production" }
        return (entitlements["aps-environment"] as? String) == "development"
            ? "sandbox" : "production"
    }
}

/// Calls the system's completion handler once: Dart's answer or the time
/// limit, whichever comes first. Used on the main queue only.
final class CompletionOnce: @unchecked Sendable {
    private var completion: ((UIBackgroundFetchResult) -> Void)?

    init(_ completion: @escaping (UIBackgroundFetchResult) -> Void) {
        self.completion = completion
    }

    func finish(_ result: UIBackgroundFetchResult) {
        let c = completion
        completion = nil
        c?(result)
    }
}


/// The device's own place for emergency alerts (the owner 2026-11-22: "TVs, phones and iPads follow where the device itself
/// is"). When In Use only, never Always; one fix at a time (`requestLocation`: tvOS has no continuous updates); the point
/// is rounded to 0.01 degree (about 1 km) HERE, before Dart sees it, so nothing finer leaves this file. Dart sends it only
/// to the household's own server. Asked once (the system's prompt, with the Info.plist's words); a no is kept.
final class AlertsLocation: NSObject, CLLocationManagerDelegate {
    private let manager = CLLocationManager()
    private var authWaiters: [FlutterResult] = []
    private var fixWaiters: [FlutterResult] = []
    private var fixTimer: Timer?

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyKilometer
    }

    func status() -> String {
        switch manager.authorizationStatus {
        case .notDetermined: return "notDetermined"
        case .restricted: return "restricted"
        case .denied: return "denied"
        case .authorizedAlways, .authorizedWhenInUse: return "authorized"
        @unknown default: return "denied"
        }
    }

    func requestPermission(_ result: @escaping FlutterResult) {
        guard manager.authorizationStatus == .notDetermined else {
            result(status())
            return
        }
        authWaiters.append(result)
        if authWaiters.count == 1 { manager.requestWhenInUseAuthorization() }
    }

    func current(_ result: @escaping FlutterResult) {
        guard status() == "authorized" else {
            result(nil)
            return
        }
        fixWaiters.append(result)
        guard fixWaiters.count == 1 else { return }
        manager.requestLocation()
        fixTimer = Timer.scheduledTimer(withTimeInterval: 30, repeats: false) { [weak self] _ in
            self?.finishFix(nil)
        }
    }

    private func finishFix(_ loc: CLLocation?) {
        fixTimer?.invalidate()
        fixTimer = nil
        let waiters = fixWaiters
        fixWaiters = []
        var out: [String: Any]?
        if let loc, loc.horizontalAccuracy >= 0 {
            out = [
                "lat": (loc.coordinate.latitude * 100).rounded() / 100,
                "lon": (loc.coordinate.longitude * 100).rounded() / 100,
            ]
        }
        MoonTvLog.probe("MTV-ALERT location fix=\(out != nil)")
        for w in waiters { w(out) }
    }

    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        guard manager.authorizationStatus != .notDetermined else { return }
        let s = status()
        let waiters = authWaiters
        authWaiters = []
        for w in waiters { w(s) }
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        if !fixWaiters.isEmpty { finishFix(locations.last) }
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        if !fixWaiters.isEmpty { finishFix(nil) }
    }
}
