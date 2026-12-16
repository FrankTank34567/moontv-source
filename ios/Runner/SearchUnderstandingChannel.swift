import Flutter
import Foundation

#if canImport(FoundationModels)
  import FoundationModels
#endif

/// On-device search understanding on iPhone and iPad (TODO "Foundation
/// Models", the owner 2026-10-31; `.spec/ON-DEVICE-SEARCH-2026-11-19.md`).
///
/// Turns a search such as "Star Wars, not the cartoons" into the AI gate's
/// fixed filters (`/v1/understand`: words, exclude, only, day, game) with
/// Apple's own on-device model, guided generation into [SearchFiltersAnswer],
/// so the household server need not ask the hub server's AI over the remote site's link.
/// The Dart side (lib/data/services/search_understanding.dart) checks every
/// value again and falls back to the usual search on anything but an answer.
///
/// Capability, never device model: `SystemLanguageModel.default.availability`
/// answers at run time (iOS 26.0+; an older iOS answers "unsupportedOS").
/// FoundationModels is unavailable on tvOS (every type in the tvOS 27.2
/// SDK's swiftinterface is `@available(tvOS, unavailable)`), and this file is
/// only in the iOS Runner target.
///
/// Channel `moontv/search_understanding`:
///  * `understand` {query, timeoutMs} -> {status: "answered", filters: {..}}
///    or {status: "unavailable", reason}; FlutterError "failed"/"timedOut".
///  * `prepare` -> nil. Loads the model for the search that is coming.
@MainActor
final class SearchUnderstandingChannel: NSObject {
  enum Wire {
    static let channel = "moontv/search_understanding"
    static let understand = "understand"
    static let prepare = "prepare"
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
    case Wire.prepare:
      #if canImport(FoundationModels)
        if #available(iOS 26.0, *) {
          OnDeviceSearchModel.shared.prepare()
        }
      #endif
      result(nil)
    case Wire.understand:
      let args = call.arguments as? [String: Any] ?? [:]
      let query = (args["query"] as? String ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
      let timeoutMs = max(200, min(10_000, (args["timeoutMs"] as? NSNumber)?.intValue ?? 2_000))
      guard !query.isEmpty else {
        result(Self.unavailable("emptyQuery"))
        return
      }
      #if canImport(FoundationModels)
        if #available(iOS 26.0, *) {
          Task { @MainActor in
            result(await OnDeviceSearchModel.shared.answer(query, timeoutMs: timeoutMs))
          }
          return
        }
      #endif
      result(Self.unavailable("unsupportedOS"))
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  static func unavailable(_ reason: String) -> [String: Any] {
    MoonTvLog.probe("MTV-SEARCH-UNDERSTAND unavailable reason=\(reason)")
    return ["status": "unavailable", "reason": reason]
  }
}

#if canImport(FoundationModels)

  /// The gate's lists (server-ai-gate.py UNDERSTAND_KINDS / UNDERSTAND_DAYS,
  /// the plugin's QueryUnderstanding.Kinds / Days). "none" stands for the
  /// gate's empty string; the Dart side drops it.
  private enum SearchVocabulary {
    static let kinds = [
      "animation", "documentary", "reality", "news", "talk", "kids", "sport", "film", "series", "horror",
    ]
    static let days = [
      "monday", "tuesday", "wednesday", "thursday", "friday", "saturday", "sunday", "today", "tonight",
      "tomorrow", "weekend",
    ]
    static let onlyChoices = ["none"] + kinds
    static let dayChoices = ["none"] + days
  }

  /// The filters, in the gate's shape, for guided generation.
  @available(iOS 26.0, *)
  @Generable(description: "Filters for a home television search")
  struct SearchFiltersAnswer {
    @Guide(
      description:
        "The title, name or topic words to search for, copied from the search in their order. Never add or change a word. Leave out the words that only say which day, or what the viewer does not want."
    )
    var words: String

    @Guide(
      description: "Kinds of programme the viewer said they do NOT want. Empty unless the viewer said no to something.",
      .maximumCount(3), .element(.anyOf(SearchVocabulary.kinds)))
    var exclude: [String]

    @Guide(description: "The one kind of programme the viewer asked for, or none.", .anyOf(SearchVocabulary.onlyChoices))
    var only: String

    @Guide(description: "A day the viewer named, or none.", .anyOf(SearchVocabulary.dayChoices))
    var day: String

    @Guide(description: "True only when the viewer asked for a game, match, race or fight to watch.")
    var game: Bool
  }

  /// What one answer said, as plain values.
  private struct ParsedFilters: Sendable {
    let words: String
    let exclude: [String]
    let only: String
    let day: String
    let game: Bool

    var wire: [String: Any] {
      [
        "words": words,
        "exclude": exclude,
        "only": only == "none" ? "" : only,
        "day": day == "none" ? "" : day,
        "game": game,
      ]
    }
  }

  @available(iOS 26.0, *)
  @MainActor
  final class OnDeviceSearchModel {
    static let shared = OnDeviceSearchModel()

    private static let instructions = """
      You turn a TV viewer's search into filters for a home media search. \
      words: the title, name or topic words to search for, copied from the search. \
      exclude: kinds of programme the viewer said they do not want, only from the list. \
      only: the one kind the viewer asked for, or none. \
      day: a day the viewer named, or none. \
      game: true only when the viewer asked for a game, match, race or fight to watch. \
      If the search is just a title or a name, words is the whole search, exclude is empty, \
      only and day are none, and game is false.
      """

    /// A session loaded ahead of the next search; used once, then dropped
    /// (each search is its own question, with no history).
    private var ready: LanguageModelSession?

    private var model: SystemLanguageModel { SystemLanguageModel.default }

    /// Why the model cannot answer now, or nil when it can.
    private func unavailableReason() -> String? {
      switch model.availability {
      case .available:
        return model.supportsLocale() ? nil : "unsupportedLanguage"
      case .unavailable(let reason):
        switch reason {
        case .deviceNotEligible: return "deviceNotEligible"
        case .appleIntelligenceNotEnabled: return "appleIntelligenceNotEnabled"
        case .modelNotReady: return "modelNotReady"
        @unknown default: return "unavailable"
        }
      }
    }

    private func newSession() -> LanguageModelSession {
      LanguageModelSession(model: model, instructions: Self.instructions)
    }

    func prepare() {
      guard unavailableReason() == nil, ready == nil else { return }
      let session = newSession()
      session.prewarm()
      ready = session
    }

    func answer(_ query: String, timeoutMs: Int) async -> Any {
      if let reason = unavailableReason() {
        return SearchUnderstandingChannel.unavailable(reason)
      }
      let session = ready ?? newSession()
      ready = nil
      let started = Date()
      let work = Task { @MainActor () throws -> ParsedFilters in
        let response = try await session.respond(
          to: query,
          generating: SearchFiltersAnswer.self,
          includeSchemaInPrompt: true,
          options: GenerationOptions(samplingMode: .greedy, maximumResponseTokens: 160))
        let f = response.content
        return ParsedFilters(words: f.words, exclude: f.exclude, only: f.only, day: f.day, game: f.game)
      }
      let timer = Task {
        try? await Task.sleep(nanoseconds: UInt64(timeoutMs) * 1_000_000)
        work.cancel()
      }
      defer { timer.cancel() }
      let ms = { Int(Date().timeIntervalSince(started) * 1000) }
      do {
        let parsed = try await work.value
        MoonTvLog.probe("MTV-SEARCH-UNDERSTAND answered ms=\(ms())")
        return ["status": "answered", "filters": parsed.wire]
      } catch is CancellationError {
        MoonTvLog.probe("MTV-SEARCH-UNDERSTAND timedOut ms=\(ms())")
        return FlutterError(code: "timedOut", message: "no answer within \(timeoutMs) ms", details: nil)
      } catch {
        let ns = error as NSError
        MoonTvLog.probe("MTV-SEARCH-UNDERSTAND failed ms=\(ms()) error=\(ns.domain):\(ns.code)")
        return FlutterError(code: "failed", message: "\(ns.domain):\(ns.code)", details: nil)
      }
    }
  }

#endif
