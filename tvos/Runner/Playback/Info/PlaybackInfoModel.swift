import Foundation

/// The Stage 2 detail panel's content for a film, episode or recording,
/// exactly as the shared Dart module (`lib/playback/info/playback_info.dart`,
/// `toChannelPayload`) assembled it. Nothing is composed here beyond joining
/// parts with the same separator and formatting the time that is left, so the
/// native panel and the Flutter panel cannot disagree about what an item says.
struct PlaybackInfoModel {
    struct UpNext {
        let title: String
        let episodeLine: String
        let imageUrl: String

        /// "S1 E22 · Space Seed", or just the title.
        var line: String {
            episodeLine.isEmpty ? title : "\(episodeLine)\(PlaybackInfoModel.separator)\(title)"
        }
    }

    /// Viewer-facing words, pushed from Dart with their placeholders intact.
    struct Strings {
        var upNext = "Up next"
        var cast = "Cast"
        var timeLeft = "{time} left"
        var endsAt = "Ends at {time}"
        var endingNow = "Ending now"
        var noOverview = "No description available."
        var details = "Details"
    }

    static let separator = " \u{00B7} "

    let itemId: String
    let title: String
    let episodeLineParts: [String]
    let overview: String
    let artUrl: String
    let chips: [String]
    let castLine: String
    let directorLine: String
    let isEpisode: Bool
    let isMovie: Bool
    let runtimeMs: Int
    let upNext: UpNext?
    let strings: Strings

    init?(_ args: [String: Any]) {
        guard let title = args["title"] as? String else { return nil }
        itemId = (args["itemId"] as? String) ?? ""
        self.title = title
        episodeLineParts = (args["episodeLineParts"] as? [String]) ?? []
        overview = (args["overview"] as? String) ?? ""
        artUrl = (args["artUrl"] as? String) ?? ""
        chips = (args["chips"] as? [String]) ?? []
        castLine = (args["castLine"] as? String) ?? ""
        directorLine = (args["directorLine"] as? String) ?? ""
        isEpisode = (args["isEpisode"] as? Bool) ?? false
        isMovie = (args["isMovie"] as? Bool) ?? false
        runtimeMs = (args["runtimeMs"] as? NSNumber)?.intValue ?? 0
        if let next = args["upNext"] as? [String: Any],
            let nextTitle = next["title"] as? String, !nextTitle.isEmpty
        {
            upNext = UpNext(
                title: nextTitle,
                episodeLine: (next["episodeLine"] as? String) ?? "",
                imageUrl: (next["imageUrl"] as? String) ?? "")
        } else {
            upNext = nil
        }
        var s = Strings()
        if let raw = args["strings"] as? [String: Any] {
            if let v = raw["upNext"] as? String { s.upNext = v }
            if let v = raw["cast"] as? String { s.cast = v }
            if let v = raw["timeLeft"] as? String { s.timeLeft = v }
            if let v = raw["endsAt"] as? String { s.endsAt = v }
            if let v = raw["endingNow"] as? String { s.endingNow = v }
            if let v = raw["noOverview"] as? String { s.noOverview = v }
            if let v = raw["details"] as? String { s.details = v }
        }
        strings = s
    }

    /// Row 1 (extension of spec §4.2): "N min left" at the current rate,
    /// "Ending now" under a minute, empty when the duration is unknown. The
    /// same rules as `PlaybackInfo.remainingLabel` in Dart.
    func timeLeftLabel(positionSeconds: Double, durationSeconds: Double, rate: Double) -> String {
        guard durationSeconds > 0 else { return "" }
        let r = rate <= 0 ? 1.0 : rate
        let left = max(0, (durationSeconds - positionSeconds) / r)
        if left < 60 { return strings.endingNow }
        return strings.timeLeft.replacingOccurrences(
            of: "{time}", with: Self.formatRuntime(seconds: left))
    }

    /// "27 min", "1 h 27 min", "2 h": minutes rounded, the Dart rule.
    static func formatRuntime(seconds: Double) -> String {
        let totalMinutes = Int((seconds / 60).rounded())
        let h = totalMinutes / 60
        let m = totalMinutes % 60
        if h == 0 { return "\(m) min" }
        if m == 0 { return "\(h) h" }
        return "\(h) h \(m) min"
    }

    /// Joins parts, dropping from the right until `fits` accepts the result
    /// (spec §4.2: never more than one line; drop parts, never shrink type).
    static func fitParts(_ parts: [String], fits: (String) -> Bool) -> String {
        var end = parts.count
        while end > 0 {
            let candidate = parts[0..<end].joined(separator: separator)
            if fits(candidate) { return candidate }
            end -= 1
        }
        return ""
    }
}
