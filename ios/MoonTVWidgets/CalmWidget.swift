import AppIntents
import SwiftUI
import WidgetKit

/// W2, "Put CALM! on the TV": one button. Its intent runs in this extension: it finds the household's
/// Apple TV in the server's list of what is connected and, only when nothing is playing there, starts
/// CALM! on it (the same request the app's "Play on" sends). When the TV is busy it does nothing and
/// says so: never cut what someone is watching. LAN only. Not a Siri phrase (Siri stays off): the
/// intent is not discoverable and no App Shortcut names it.
struct PutCalmOnTheTVIntent: AppIntent {
  static let title: LocalizedStringResource = "Put CALM! on the TV"
  static let isDiscoverable = false
  static let openAppWhenRun = false

  func perform() async throws -> some IntentResult {
    let message = await Self.run()
    WidgetStore.noteCalmResult(message)
    WidgetCenter.shared.reloadTimelines(ofKind: CalmWidget.kind)
    return .result()
  }

  static func run() async -> String {
    guard let state = WidgetStore.load(), let calm = state.calm else {
      return String(localized: "Open Moon TV at home first")
    }
    guard let server = HomeServer(state: state) else {
      return String(localized: "Open Moon TV at home first")
    }
    guard
      let sessions = try? await server.json(
        "Sessions", query: [.init(name: "ActiveWithinSeconds", value: "960")]) as? [[String: Any]]
    else {
      return String(localized: "Works at home only")
    }
    let tv = Self.television(in: sessions, deviceId: state.tv?.deviceId)
    guard let tv, let id = tv["Id"] as? String else {
      return String(localized: "The TV is off")
    }
    if tv["NowPlayingItem"] != nil {
      return String(localized: "The TV is in use")
    }
    let status =
      (try? await server.post(
        "Sessions/\(id)/Playing",
        query: [.init(name: "playCommand", value: "PlayNow"), .init(name: "itemIds", value: calm.channelId)]))
      ?? 0
    return (200..<300).contains(status)
      ? String(localized: "\(calm.name) is on the TV") : String(localized: "The TV did not answer")
  }

  /// The TV the app last saw, else the most recently active Moon TV Apple TV.
  static func television(in sessions: [[String: Any]], deviceId: String?) -> [String: Any]? {
    let tvs = sessions.filter { ($0["Client"] as? String) == "Moon TV for tvOS" }
    if let deviceId, let match = tvs.first(where: { ($0["DeviceId"] as? String) == deviceId }) {
      return match
    }
    return tvs.max { (HomeServer.date($0["LastActivityDate"]) ?? .distantPast) < (HomeServer.date($1["LastActivityDate"]) ?? .distantPast) }
  }
}

struct CalmEntry: TimelineEntry {
  let date: Date
  let name: String?
  let result: String?
}

struct CalmProvider: TimelineProvider {
  func placeholder(in context: Context) -> CalmEntry { CalmEntry(date: Date(), name: "CALM!", result: nil) }

  func getSnapshot(in context: Context, completion: @escaping (CalmEntry) -> Void) {
    completion(entry(now: Date()))
  }

  func getTimeline(in context: Context, completion: @escaping (Timeline<CalmEntry>) -> Void) {
    let now = Date()
    let e = entry(now: now)
    // A result shows for two minutes, then the plain button again.
    let policy: TimelineReloadPolicy = e.result == nil ? .never : .after(now.addingTimeInterval(120))
    completion(Timeline(entries: [e], policy: policy))
  }

  private func entry(now: Date) -> CalmEntry {
    CalmEntry(date: now, name: WidgetStore.load()?.calm?.name, result: WidgetStore.calmResult(now: now))
  }
}

struct CalmView: View {
  let entry: CalmEntry

  var body: some View {
    VStack(alignment: .leading, spacing: 6) {
      Text(entry.name ?? "CALM!").font(.headline).lineLimit(1)
      Spacer(minLength: 0)
      if let result = entry.result {
        Text(result).font(.caption).foregroundStyle(.secondary).lineLimit(2)
      }
      Button(intent: PutCalmOnTheTVIntent()) {
        Label("On the TV", systemImage: "tv").font(.subheadline.weight(.semibold))
          .frame(maxWidth: .infinity)
      }
      .buttonStyle(.borderedProminent)
      .disabled(entry.name == nil)
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    .containerBackground(.fill.tertiary, for: .widget)
  }
}

struct CalmWidget: Widget {
  static let kind = "MoonTVCalm"

  var body: some WidgetConfiguration {
    StaticConfiguration(kind: Self.kind, provider: CalmProvider()) { entry in
      CalmView(entry: entry)
    }
    .configurationDisplayName("Put CALM! on the TV")
    .description("Starts CALM! on your TV at home when nothing is playing there.")
    .supportedFamilies([.systemSmall])
  }
}

@main
struct MoonTVWidgetBundle: WidgetBundle {
  var body: some Widget {
    OnNowWidget()
    CalmWidget()
  }
}
