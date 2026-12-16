import Flutter
import Foundation
import Security
import WidgetKit

/// The app's half of the Home Screen widgets (round 13; lib/data/services/home_widget_service.dart and
/// ios/MoonTVWidgets). Dart hands over the snapshot (`widget-state.json` in the App Group container)
/// and the authorisation header the app itself sends; the header goes into a Keychain item in the
/// shared access group, never a file. Then the widgets are asked to draw again.
final class HomeWidgetChannel {
  static let appGroup = "group.com.moontv.app"
  static let stateFile = "widget-state.json"
  static let keychainService = "com.moontv.app.widget"
  static let keychainAccount = "authorization"

  private let channel: FlutterMethodChannel

  init(messenger: FlutterBinaryMessenger) {
    channel = FlutterMethodChannel(name: "moonfin/home_widget", binaryMessenger: messenger)
    channel.setMethodCallHandler { call, result in
      switch call.method {
      case "write":
        let args = call.arguments as? [String: Any]
        guard let json = args?["json"] as? String else {
          result(FlutterError(code: "args", message: "json missing", details: nil))
          return
        }
        let ok = Self.write(json: json, authorization: args?["authorization"] as? String)
        result(ok)
      case "clear":
        Self.clear()
        result(true)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  /// The shared Keychain group: `<team prefix>com.moontv.app.shared`, the second entry of
  /// keychain-access-groups in both targets' entitlements (the first stays the app's own, so the
  /// app's existing Keychain items keep their default group). The prefix comes from Info.plist's
  /// AppIdentifierPrefix, which the build fills in.
  static var sharedAccessGroup: String? {
    guard let prefix = Bundle.main.object(forInfoDictionaryKey: "AppIdentifierPrefix") as? String,
      !prefix.isEmpty, !prefix.hasPrefix("$")
    else { return nil }
    return "\(prefix)com.moontv.app.shared"
  }

  private static func containerURL() -> URL? {
    FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: appGroup)
  }

  static func write(json: String, authorization: String?) -> Bool {
    guard let dir = containerURL() else {
      NSLog("[HomeWidget] no App Group container (%@): widgets stay empty", appGroup)
      return false
    }
    do {
      try Data(json.utf8).write(
        to: dir.appendingPathComponent(stateFile),
        options: [.atomic, .completeFileProtectionUntilFirstUserAuthentication])
    } catch {
      NSLog("[HomeWidget] write failed: %@", error.localizedDescription)
      return false
    }
    if let authorization, !authorization.isEmpty { saveAuthorization(authorization) }
    WidgetCenter.shared.reloadAllTimelines()
    return true
  }

  static func clear() {
    if let dir = containerURL() {
      try? FileManager.default.removeItem(at: dir.appendingPathComponent(stateFile))
    }
    if let group = sharedAccessGroup {
      SecItemDelete(baseQuery(group: group) as CFDictionary)
    }
    WidgetCenter.shared.reloadAllTimelines()
  }

  private static func baseQuery(group: String) -> [String: Any] {
    [
      kSecClass as String: kSecClassGenericPassword,
      kSecAttrService as String: keychainService,
      kSecAttrAccount as String: keychainAccount,
      kSecAttrAccessGroup as String: group,
    ]
  }

  private static func saveAuthorization(_ value: String) {
    guard let group = sharedAccessGroup else {
      NSLog("[HomeWidget] no shared Keychain group: the widget cannot ask the server")
      return
    }
    let query = baseQuery(group: group)
    let update: [String: Any] = [
      kSecValueData as String: Data(value.utf8),
      kSecAttrAccessible as String: kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly,
    ]
    let status = SecItemUpdate(query as CFDictionary, update as CFDictionary)
    if status == errSecItemNotFound {
      var add = query
      add.merge(update) { $1 }
      let added = SecItemAdd(add as CFDictionary, nil)
      if added != errSecSuccess { NSLog("[HomeWidget] Keychain add failed: %d", added) }
    } else if status != errSecSuccess {
      NSLog("[HomeWidget] Keychain update failed: %d", status)
    }
  }
}
