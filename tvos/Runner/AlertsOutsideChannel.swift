import CoreLocation
import Flutter
import Foundation
import TVServices
import UIKit
import UserNotifications

/// Emergency alerts outside Moon TV on Apple TV (the server scripts
/// docs/EMERGENCY-ALERTS-API.md section 7): the push token, the home's
/// background "refresh" push, and the Top Shelf's alerts file.
///
/// What tvOS allows, and so all this does: the 27 SDK marks a notification's
/// title, subtitle, body, sound and the delivered-notification calls
/// `API_UNAVAILABLE(tvos)`, so on Apple TV a push can only set the icon's
/// number (`aps.badge`, which the system applies itself) or wake the app in
/// the background (`content-available`) to rewrite the shelf. No alert, no
/// sound, nothing to tap. What the number and the shelf say is decided in
/// Dart (lib/emergency_alerts/emergency_alert_outside_service.dart); this
/// file moves bytes.
///
/// The push token is asked for at launch (no permission is needed for a
/// token) and given only to Dart, which sends it only to the household's own
/// server; that server gives it only to Apple's push service.
///
/// The shelf file (`topshelf_alerts.json`) and its pictures live in the app
/// group beside the rest of the shelf, in their OWN folder
/// (`topshelf_alert_art`), so the live sports pictures' clean-up never
/// touches them and theirs never touches these. The extension reads both
/// (tvos/MoonfinTopShelf/TopShelfAlerts.swift) and fetches nothing.
///
/// Channel `moonfin/alerts_outside`, pinned against Dart by
/// test/emergency_alerts/emergency_alert_outside_native_test.dart.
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
    }

    static let appGroupIdentifier = "group.com.moontv.app"
    static let shelfFileName = "topshelf_alerts.json"
    static let artFolder = "Library/Caches/topshelf_alert_art"

    /// The one channel, for the app delegate's push callbacks.
    static private(set) var shared: AlertsOutsideChannel?

    private let channel: FlutterMethodChannel
    private let location = AlertsLocation()
    private var pendingToken: String?

    init(messenger: FlutterBinaryMessenger) {
        channel = FlutterMethodChannel(name: Wire.channel, binaryMessenger: messenger)
        super.init()
        Self.shared = self
        if let early = Self.tokenBeforeChannel {
            pendingToken = early
            Self.tokenBeforeChannel = nil
        }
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

    /// A token that arrived before Flutter was attached.
    private static var tokenBeforeChannel: String?

    // MARK: - Dart to native

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        let args = call.arguments as? [String: Any] ?? [:]
        switch call.method {
        case Wire.deviceInfo:
            result([
                "platform": "tvos",
                "deviceKind": "appletv",
                "environment": Self.apsEnvironment(),
                "bundleId": Bundle.main.bundleIdentifier ?? "",
                "weaCapable": false,
            ] as [String: Any])
        case Wire.registerForPush:
            UIApplication.shared.registerForRemoteNotifications()
            result(nil)
        case Wire.writeShelf:
            writeShelf(
                json: args["json"] as? String,
                files: args["files"] as? [String: FlutterStandardTypedData] ?? [:],
                keep: Set(args["keep"] as? [String] ?? []))
            result(nil)
        case Wire.removeDelivered, Wire.keepDelivered:
            // Delivered notifications cannot be listed or removed on tvOS
            // (API_UNAVAILABLE(tvos)); the badge is the only thing there.
            result(nil)
        case Wire.takePending:
            var out: [String: Any] = [:]
            if let t = pendingToken { out["token"] = t }
            pendingToken = nil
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

    // MARK: - The push token and pushes

    static func didRegister(deviceToken: Data) {
        let hex = deviceToken.map { String(format: "%02x", $0) }.joined()
        MoonTvLog.probe("MTV-ALERT outside token bytes=\(deviceToken.count)")
        guard let shared else {
            tokenBeforeChannel = hex
            return
        }
        shared.pendingToken = hex
        shared.channel.invokeMethod(Wire.onToken, arguments: ["token": hex])
    }

    static func didFailToRegister(_ error: Error) {
        let e = error as NSError
        MoonTvLog.probe("MTV-ALERT outside token failed \(e.domain):\(e.code)")
    }

    /// The home's background push (`{"moontv": {"kind": "refresh"}}`):
    /// Dart asks for the alerts and rewrites the shelf and the number, then
    /// the system is told. True when it was ours. Best effort: tvOS may hold
    /// a background push back (Apple: not more than two or three an hour).
    static func handleRemote(
        _ userInfo: [AnyHashable: Any],
        completion: @escaping (UIBackgroundFetchResult) -> Void
    ) -> Bool {
        guard let moontv = userInfo["moontv"] as? [String: Any] else { return false }
        let kind = moontv["kind"] as? String ?? ""
        MoonTvLog.probe("MTV-ALERT outside push kind=\(kind)")
        guard let shared else {
            completion(.noData)
            return true
        }
        let once = CompletionOnce(completion)
        // The system gives a background push about 30 s.
        DispatchQueue.main.asyncAfter(deadline: .now() + 25) { once.finish(.failed) }
        shared.channel.invokeMethod(Wire.onPush, arguments: ["moontv": moontv]) { _ in
            once.finish(.newData)
        }
        return true
    }

    // MARK: - The Top Shelf file

    private static var cachesURL: URL? {
        guard let container = FileManager.default.containerURL(
            forSecurityApplicationGroupIdentifier: appGroupIdentifier)
        else { return nil }
        let dir = container.appendingPathComponent("Library/Caches", isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }

    private static var artDirectoryURL: URL? {
        guard let container = FileManager.default.containerURL(
            forSecurityApplicationGroupIdentifier: appGroupIdentifier)
        else { return nil }
        let dir = container.appendingPathComponent(artFolder, isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }

    /// "a" and 16 hex digits, ".png": the only names written or kept.
    static func isArtFileName(_ name: String) -> Bool {
        guard name.hasPrefix("a"), name.hasSuffix(".png"), name.count == 21 else { return false }
        return name.dropFirst().dropLast(4).allSatisfy { $0.isHexDigit && !$0.isUppercase }
    }

    private func writeShelf(json: String?, files: [String: FlutterStandardTypedData], keep: Set<String>) {
        if let dir = Self.artDirectoryURL {
            for (name, bytes) in files where Self.isArtFileName(name) {
                try? bytes.data.write(to: dir.appendingPathComponent(name), options: .atomic)
            }
            let present = (try? FileManager.default.contentsOfDirectory(atPath: dir.path)) ?? []
            for name in present where !keep.contains(name) {
                try? FileManager.default.removeItem(at: dir.appendingPathComponent(name))
            }
        }
        if let url = Self.cachesURL?.appendingPathComponent(Self.shelfFileName) {
            if let json, let data = json.data(using: .utf8) {
                try? data.write(to: url, options: .atomic)
            } else {
                try? FileManager.default.removeItem(at: url)
            }
        }
        MoonTvLog.probe("MTV-ALERT outside shelf written=\(json != nil) art=\(files.count)")
        TVTopShelfContentProvider.topShelfContentDidChange()
    }

    // MARK: - Signing

    /// `sandbox` when this build carries a development profile whose
    /// `aps-environment` is `development` (the household's own builds);
    /// `production` otherwise (App Store and TestFlight builds carry no
    /// embedded profile, or one that says production).
    static func apsEnvironment() -> String {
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
        finishFix(locations.last)
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        finishFix(nil)
    }
}
