import Foundation

/// Emergency alerts on the Top Shelf: which of the alerts the app wrote are
/// still on, and what each tile says (the server scripts
/// docs/EMERGENCY-ALERTS-API.md section 7.6). Foundation only, so the rules
/// can be checked on the Mac with no Xcode target
/// (tvos/scripts/topshelf_alerts_test.sh, against the same cases the Dart
/// test reads: test/fixtures/topshelf_alerts_cases.json).
///
/// The app writes `Library/Caches/topshelf_alerts.json` in the app group
/// whenever an alert starts, ends or a setting changes
/// (lib/emergency_alerts/emergency_alert_outside_service.dart). The app is
/// usually not running when an alert ends, so THIS decides, by the clock at
/// the moment tvOS asks, which are still on: an item whose `expiresAt` has
/// passed is dropped every time, even if the app never runs again. Nothing
/// is fetched; the only link is `moonfin://alert?id=<lineage>`, which opens
/// the alert's details in Moon TV; the only picture is one the app drew
/// into the app group.
struct TopShelfAlert: Equatable {
    let lineage: String
    let revision: String
    let title: String
    let subtitle: String
    let level: String
    let expiresAt: Double
    let displayURL: String
    let imageFile: String?
    let test: Bool
}

enum TopShelfAlerts {
    static let fileName = "topshelf_alerts.json"
    static let artFolder = "Library/Caches/topshelf_alert_art"

    /// At most this many alert tiles, whatever the file holds.
    static let maxItems = 6

    struct Settings: Equatable {
        let title: String
        let use24Hour: Bool
    }

    /// The row's title and the clock form; defaults for a file that does
    /// not say.
    static func settings(from data: Data) -> Settings {
        let json = (try? JSONSerialization.jsonObject(with: data)) as? [String: Any] ?? [:]
        let title = (json["title"] as? String).flatMap { $0.isEmpty ? nil : $0 }
        return Settings(
            title: String((title ?? "Emergency alerts").prefix(60)),
            use24Hour: json["use24Hour"] as? Bool ?? false)
    }

    /// Letters, digits and dashes, 1 to 64: the app's link-id shape.
    static func isLinkId(_ s: String) -> Bool {
        guard !s.isEmpty, s.count <= 64 else { return false }
        return s.unicodeScalars.allSatisfy {
            ($0.value >= 48 && $0.value <= 57) || ($0.value >= 65 && $0.value <= 90)
                || ($0.value >= 97 && $0.value <= 122) || $0.value == 45
        }
    }

    /// "a" and 16 lower-case hex digits, ".png".
    static func isImageFileName(_ s: String) -> Bool {
        guard s.hasPrefix("a"), s.hasSuffix(".png"), s.count == 21 else { return false }
        return s.dropFirst().dropLast(4).allSatisfy {
            $0.isHexDigit && !$0.isUppercase
        }
    }

    /// Every well-formed item, as written. An item without a lineage in the
    /// link-id shape, without an expiry, or whose link is anything but
    /// `moonfin://alert?id=<its lineage>` is dropped: this shelf never
    /// carries any other kind of link.
    static func decode(from data: Data) -> [TopShelfAlert] {
        guard let json = (try? JSONSerialization.jsonObject(with: data)) as? [String: Any],
            (json["v"] as? NSNumber)?.intValue == 1,
            let items = json["items"] as? [[String: Any]]
        else { return [] }
        var out: [TopShelfAlert] = []
        for item in items.prefix(32) {
            guard let lineage = item["lineage"] as? String, isLinkId(lineage),
                let expires = (item["expiresAt"] as? NSNumber)?.doubleValue,
                let title = item["title"] as? String, !title.isEmpty
            else { continue }
            let link = "moonfin://alert?id=\(lineage)"
            guard (item["displayURL"] as? String) == link else { continue }
            let image = (item["imageFile"] as? String).flatMap { isImageFileName($0) ? $0 : nil }
            out.append(
                TopShelfAlert(
                    lineage: lineage,
                    revision: item["revision"] as? String ?? "",
                    title: String(title.prefix(120)),
                    subtitle: String((item["subtitle"] as? String ?? "").prefix(200)),
                    level: item["level"] as? String ?? "warning",
                    expiresAt: expires,
                    displayURL: link,
                    imageFile: image,
                    test: item["test"] as? Bool ?? false))
        }
        return out
    }

    /// The alerts still on at [now]: not past their `expiresAt`, one per
    /// lineage, in the app's order (most severe first), at most [maxItems].
    static func onShelf(_ alerts: [TopShelfAlert], at now: Double) -> [TopShelfAlert] {
        var seen = Set<String>()
        var out: [TopShelfAlert] = []
        for a in alerts where a.expiresAt > now && seen.insert(a.lineage).inserted {
            out.append(a)
            if out.count >= maxItems { break }
        }
        return out
    }

    /// The tile's words: "Tornado Warning until 7:30 PM", or "until Tue
    /// 7:30 PM" when it ends another day, in this box's own time.
    static func tileTitle(
        _ a: TopShelfAlert, now: Double, use24Hour: Bool,
        timeZone: TimeZone = .current, locale: Locale = Locale(identifier: "en_US_POSIX")
    ) -> String {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = timeZone
        let end = Date(timeIntervalSince1970: a.expiresAt)
        let today = Date(timeIntervalSince1970: now)
        let time = DateFormatter()
        time.locale = locale
        time.timeZone = timeZone
        time.dateFormat = use24Hour ? "HH:mm" : "h:mm a"
        var when = time.string(from: end)
        if !calendar.isDate(end, inSameDayAs: today) {
            let day = DateFormatter()
            day.locale = locale
            day.timeZone = timeZone
            day.dateFormat = "EEE"
            when = "\(day.string(from: end)) \(when)"
        }
        return "\(a.title) until \(when)"
    }
}
