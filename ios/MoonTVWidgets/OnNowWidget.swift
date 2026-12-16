import SwiftUI
import WidgetKit

/// W1, "On now / Next recording": the viewer's channel on now (favourites first, as Home orders
/// them) with how far through it is, and the next recording. Tapping opens the app on the channel.
/// LAN only: when the snapshot is older than 15 minutes, or its programme has ended, the extension
/// asks the server at home; away nothing answers and the last snapshot stays, with when it was.
struct OnNowEntry: TimelineEntry {
  let date: Date
  let state: WidgetState?
  /// When the figures were last true: the app's write, or the extension's own read at home.
  let updatedAt: Date?
}

struct OnNowProvider: TimelineProvider {
  static let staleAfter: TimeInterval = 15 * 60

  func placeholder(in context: Context) -> OnNowEntry {
    OnNowEntry(date: Date(), state: nil, updatedAt: nil)
  }

  func getSnapshot(in context: Context, completion: @escaping (OnNowEntry) -> Void) {
    let state = WidgetStore.load()
    completion(OnNowEntry(date: Date(), state: state, updatedAt: state?.writtenAt))
  }

  func getTimeline(in context: Context, completion: @escaping (Timeline<OnNowEntry>) -> Void) {
    Task {
      let now = Date()
      var state = WidgetStore.load()
      var updatedAt = state?.writtenAt
      if var s = state, let server = HomeServer(state: s) {
        let ended = s.onNow?.end.map { $0 <= now } ?? false
        if ended || now.timeIntervalSince(s.writtenAt) > Self.staleAfter {
          var fresh = false
          if let on = s.onNow,
            let (name, start, end) = await server.programme(on: on.channelId, userId: s.userId, now: now)
          {
            s.onNow = .init(channelId: on.channelId, channel: on.channel, program: name, start: start, end: end)
            fresh = true
          }
          if let next = await server.nextRecording(now: now) {
            s.nextRecording = next
            fresh = true
          }
          if fresh {
            state = s
            updatedAt = now
          }
        }
      }
      // Draw again when the programme ends (the bar is full) and at least every 15 minutes.
      var dates = [now]
      if let end = state?.onNow?.end, end > now { dates.append(end) }
      let entries = dates.map { OnNowEntry(date: $0, state: state, updatedAt: updatedAt) }
      let next = min(state?.onNow?.end ?? .distantFuture, now.addingTimeInterval(Self.staleAfter))
      completion(Timeline(entries: entries, policy: .after(max(next, now.addingTimeInterval(60)))))
    }
  }
}

struct OnNowView: View {
  @Environment(\.widgetFamily) private var family
  let entry: OnNowEntry

  private var onNow: WidgetState.OnNow? {
    guard let on = entry.state?.onNow else { return nil }
    if let end = on.end, end <= entry.date { return nil }
    return on
  }

  private var nextRecording: WidgetState.Recording? {
    guard let r = entry.state?.nextRecording else { return nil }
    if let end = r.end, end <= entry.date { return nil }
    return r
  }

  var body: some View {
    Group {
      if entry.state == nil {
        Text("Open Moon TV at home to see what's on.")
          .font(.footnote)
          .foregroundStyle(.secondary)
      } else if family == .accessoryRectangular {
        accessory
      } else {
        small
      }
    }
    // A tap anywhere opens the app; on a channel, on that channel.
    .widgetURL(onNow.flatMap { URL(string: "moonfin://play?id=\($0.channelId)") })
    .containerBackground(.fill.tertiary, for: .widget)
  }

  private var small: some View {
    VStack(alignment: .leading, spacing: 4) {
      Text("On now").font(.caption2.weight(.semibold)).foregroundStyle(.secondary)
      if let on = onNow {
        Text(on.channel).font(.caption.weight(.semibold)).lineLimit(1)
        Text(on.program).font(.subheadline).lineLimit(2)
        if let start = on.start, let end = on.end, end > start {
          ProgressView(timerInterval: start...end, countsDown: false) { EmptyView() } currentValueLabel: {
            EmptyView()
          }
          .progressViewStyle(.linear)
          .accessibilityLabel(Text("Ends \(end, style: .time)"))
        }
      } else {
        Text("Nothing from your channels").font(.subheadline).foregroundStyle(.secondary)
      }
      Spacer(minLength: 2)
      if let r = nextRecording {
        Text("Recording \(r.start, style: .time)").font(.caption2.weight(.semibold))
          .foregroundStyle(.red)
        Text(r.title).font(.caption).lineLimit(1)
      }
      if let at = entry.updatedAt, entry.date.timeIntervalSince(at) > OnNowProvider.staleAfter {
        Text("Updated \(at, style: .time)").font(.caption2).foregroundStyle(.secondary)
      }
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
  }

  private var accessory: some View {
    VStack(alignment: .leading, spacing: 1) {
      if let on = onNow {
        Text(on.channel).font(.caption.weight(.semibold)).lineLimit(1)
        Text(on.program).font(.caption).lineLimit(1)
      }
      if let r = nextRecording {
        Text("Rec \(r.start, style: .time) \(r.title)").font(.caption2).lineLimit(1)
      }
    }
    .frame(maxWidth: .infinity, alignment: .leading)
  }
}

struct OnNowWidget: Widget {
  var body: some WidgetConfiguration {
    StaticConfiguration(kind: "MoonTVOnNow", provider: OnNowProvider()) { entry in
      OnNowView(entry: entry)
    }
    .configurationDisplayName("On now")
    .description("Your channel on now and the next recording.")
    .supportedFamilies([.systemSmall, .accessoryRectangular])
  }
}
