import Foundation
import Security

/// What the app last wrote for the widgets (lib/data/services/home_widget_service.dart,
/// `buildHomeWidgetState`), read from the App Group container. Version 1.
struct WidgetState: Codable, Equatable {
  struct OnNow: Codable, Equatable {
    var channelId: String
    var channel: String
    var program: String
    var start: Date?
    var end: Date?
  }
  struct Recording: Codable, Equatable {
    var title: String
    var channelName: String
    var start: Date
    var end: Date?
  }
  struct Calm: Codable, Equatable {
    var channelId: String
    var name: String
  }
  struct Television: Codable, Equatable {
    var deviceId: String
    var name: String
  }

  var v: Int
  var serverUrl: String
  var userId: String
  var deviceId: String
  var writtenAt: Date
  var onNow: OnNow?
  var nextRecording: Recording?
  var calm: Calm?
  var tv: Television?
}

enum WidgetStore {
  static let appGroup = "group.com.moontv.app"
  static let stateFile = "widget-state.json"
  static let keychainService = "com.moontv.app.widget"
  static let keychainAccount = "authorization"

  static let decoder: JSONDecoder = {
    let d = JSONDecoder()
    d.dateDecodingStrategy = .custom { decoder in
      let text = try decoder.singleValueContainer().decode(String.self)
      let withFraction = ISO8601DateFormatter()
      withFraction.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
      if let date = withFraction.date(from: text) ?? ISO8601DateFormatter().date(from: text) {
        return date
      }
      throw DecodingError.dataCorrupted(
        .init(codingPath: decoder.codingPath, debugDescription: "not an ISO 8601 date: \(text)"))
    }
    return d
  }()

  static var defaults: UserDefaults? { UserDefaults(suiteName: appGroup) }

  /// The snapshot, or nil when the app has written none (never signed in at home) or a version this
  /// extension does not know.
  static func load() -> WidgetState? {
    guard
      let dir = FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: appGroup),
      let data = try? Data(contentsOf: dir.appendingPathComponent(stateFile)),
      let state = try? decoder.decode(WidgetState.self, from: data), state.v == 1
    else { return nil }
    return state
  }

  /// The authorisation header the app sends, from the shared Keychain group.
  static func authorization() -> String? {
    guard let prefix = Bundle.main.object(forInfoDictionaryKey: "AppIdentifierPrefix") as? String,
      !prefix.isEmpty, !prefix.hasPrefix("$")
    else { return nil }
    let query: [String: Any] = [
      kSecClass as String: kSecClassGenericPassword,
      kSecAttrService as String: keychainService,
      kSecAttrAccount as String: keychainAccount,
      kSecAttrAccessGroup as String: "\(prefix)com.moontv.app.shared",
      kSecReturnData as String: true,
      kSecMatchLimit as String: kSecMatchLimitOne,
    ]
    var out: CFTypeRef?
    guard SecItemCopyMatching(query as CFDictionary, &out) == errSecSuccess,
      let data = out as? Data
    else { return nil }
    return String(data: data, encoding: .utf8)
  }

  /// W2's last answer, shown on the widget for a little while.
  static func noteCalmResult(_ text: String) {
    defaults?.set(text, forKey: "calmResult")
    defaults?.set(Date().timeIntervalSince1970, forKey: "calmResultAt")
  }

  static func calmResult(now: Date, within: TimeInterval = 120) -> String? {
    guard let d = defaults, let text = d.string(forKey: "calmResult") else { return nil }
    let at = d.double(forKey: "calmResultAt")
    return now.timeIntervalSince1970 - at <= within ? text : nil
  }
}

/// The household's server on the home network, asked with the app's own authorisation. A short
/// timeout: off the home network nothing answers, and the widget keeps what it has.
struct HomeServer {
  let base: URL
  let authorization: String

  init?(state: WidgetState) {
    guard let base = URL(string: state.serverUrl), let auth = WidgetStore.authorization() else {
      return nil
    }
    self.base = base
    self.authorization = auth
  }

  private static let session: URLSession = {
    let c = URLSessionConfiguration.ephemeral
    c.timeoutIntervalForRequest = 4
    c.timeoutIntervalForResource = 6
    c.waitsForConnectivity = false
    return URLSession(configuration: c)
  }()

  func request(_ path: String, query: [URLQueryItem] = [], method: String = "GET") -> URLRequest? {
    guard var parts = URLComponents(url: base.appendingPathComponent(path), resolvingAgainstBaseURL: false)
    else { return nil }
    if !query.isEmpty { parts.queryItems = query }
    guard let url = parts.url else { return nil }
    var r = URLRequest(url: url)
    r.httpMethod = method
    r.setValue(authorization, forHTTPHeaderField: "Authorization")
    r.setValue("application/json", forHTTPHeaderField: "Accept")
    return r
  }

  func json(_ path: String, query: [URLQueryItem] = []) async throws -> Any {
    guard let r = request(path, query: query) else { throw URLError(.badURL) }
    let (data, response) = try await Self.session.data(for: r)
    guard (response as? HTTPURLResponse)?.statusCode == 200 else { throw URLError(.badServerResponse) }
    return try JSONSerialization.jsonObject(with: data)
  }

  func post(_ path: String, query: [URLQueryItem]) async throws -> Int {
    guard let r = request(path, query: query, method: "POST") else { throw URLError(.badURL) }
    let (_, response) = try await Self.session.data(for: r)
    return (response as? HTTPURLResponse)?.statusCode ?? 0
  }

  static func date(_ value: Any?) -> Date? {
    guard let text = value as? String else { return nil }
    // The server writes seven fractional digits; the formatter takes up to three.
    let trimmed = text.replacingOccurrences(
      of: #"(\.\d{3})\d+"#, with: "$1", options: .regularExpression)
    let f = ISO8601DateFormatter()
    f.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
    return f.date(from: trimmed) ?? ISO8601DateFormatter().date(from: trimmed)
  }

  /// What the On now channel is showing at `now` (when the app's programme has ended), by
  /// the app's one rule (`programmeOnAt`): start included, end excluded, and on overlapping
  /// guide data the programme that started last, an equal start going to the one that ends
  /// first. The server's MinEndDate includes a programme ending exactly at `now`, which is the
  /// instant the timeline reloads at, so the pick is made here and not by `Limit=1`.
  func programme(on channelId: String, userId: String, now: Date) async -> (String, Date?, Date?)? {
    let iso = ISO8601DateFormatter().string(from: now)
    guard
      let root = try? await json(
        "LiveTv/Programs",
        query: [
          .init(name: "ChannelIds", value: channelId), .init(name: "UserId", value: userId),
          .init(name: "MinEndDate", value: iso), .init(name: "MaxStartDate", value: iso),
          .init(name: "Limit", value: "8"), .init(name: "SortBy", value: "StartDate"),
          .init(name: "EnableImages", value: "false"),
        ]) as? [String: Any],
      let items = root["Items"] as? [[String: Any]]
    else { return nil }
    var best: (String, Date, Date)?
    for item in items {
      guard let name = item["Name"] as? String,
        let start = Self.date(item["StartDate"]),
        let end = Self.date(item["EndDate"]),
        start <= now, now < end
      else { continue }
      if let held = best, !(start > held.1 || (start == held.1 && end < held.2)) { continue }
      best = (name, start, end)
    }
    guard let best else { return nil }
    return (best.0, best.1, best.2)
  }

  /// The next booking that will record (the app's rule: not Cancelled, Completed or Error).
  func nextRecording(now: Date) async -> WidgetState.Recording?? {
    guard let root = try? await json("LiveTv/Timers") as? [String: Any],
      let items = root["Items"] as? [[String: Any]]
    else { return nil }
    let stood = Set(["Cancelled", "Completed", "Error"])
    var best: WidgetState.Recording?
    for item in items {
      if let status = item["Status"] as? String, stood.contains(status) { continue }
      guard let start = Self.date(item["StartDate"]) else { continue }
      let end = Self.date(item["EndDate"])
      if let end, end <= now { continue }
      let programme = (item["ProgramInfo"] as? [String: Any])?["Name"] as? String
      let title = programme?.isEmpty == false ? programme! : (item["Name"] as? String ?? "")
      let candidate = WidgetState.Recording(
        title: title, channelName: item["ChannelName"] as? String ?? "", start: start, end: end)
      if best == nil || start < best!.start { best = candidate }
    }
    return .some(best)
  }
}
