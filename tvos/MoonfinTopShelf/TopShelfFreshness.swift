import Foundation

/// Which shelf entries are still worth showing at the moment tvOS asks.
///
/// the owner, 2026-11-30: "the top shelf recommendations have been recommending
/// stale sports games for a while now. Sports games should only be
/// recommended until the day of their broadcast." The app applies these
/// rules when it writes the snapshot (`topShelfSectionsAt` in
/// lib/data/services/topshelf_freshness.dart); this applies them again here,
/// by the clock at each ask, because the app may not run for days and this
/// extension has no other way to know an entry has gone stale. Both are
/// pinned to the same cases in test/fixtures/topshelf_freshness_cases.json.
///
///  1. Each id once, first section wins; an id already up in the live
///     sports row is not repeated.
///  2. Past `expiresAt`, or past `generatedAt + ttlSeconds`: gone.
///  3. A sports entry (`sport`) is shown only through the end of the local
///     day its broadcast started, or until its broadcast ends if that is
///     later. With no broadcast start it is never shown.
///  4. Older than its own `maxAgeSeconds` since `since`: gone.
///  5. Keep one watching: when rule 4 alone would empty the `watching`
///     section, its first entry that passed rules 1 to 3 stays.
///  6. Each section capped; empty sections dropped; past the section cap the
///     watching section is never the one cut.
///
/// Foundation only, on purpose: compiled into a plain macOS test
/// (tvos/scripts/topshelf_freshness_test.sh) with no Xcode target, no
/// simulator and no Apple TV.
struct TopShelfEntryDates: Codable, Equatable {
    let id: String
    let expiresAt: Double?
    let ttlSeconds: Double?
    let sport: Bool?
    let broadcastStart: Double?
    let broadcastEnd: Double?
    let since: Double?
    let maxAgeSeconds: Double?
}

enum TopShelfFreshness {
    struct Section {
        let watching: Bool
        let entries: [TopShelfEntryDates]
    }

    /// The midnight that ends the day [start] falls on in [timeZone].
    static func broadcastDayEnd(_ start: Double, timeZone: TimeZone = .current) -> Double {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = timeZone
        let day = calendar.startOfDay(for: Date(timeIntervalSince1970: start))
        let next = calendar.date(byAdding: .day, value: 1, to: day) ?? day.addingTimeInterval(86_400)
        return next.timeIntervalSince1970
    }

    /// When a sports entry leaves the shelf, or nil when it may not be shown.
    static func sportsExpiry(
        start: Double?, end: Double?, timeZone: TimeZone = .current
    ) -> Double? {
        guard let start else { return nil }
        let dayEnd = broadcastDayEnd(start, timeZone: timeZone)
        if let end, end > dayEnd { return end }
        return dayEnd
    }

    private static func passesHardRules(
        _ e: TopShelfEntryDates, generatedAt: Double, now: Double, timeZone: TimeZone
    ) -> Bool {
        if let expiresAt = e.expiresAt, expiresAt <= now { return false }
        if let ttl = e.ttlSeconds, generatedAt + ttl <= now { return false }
        if e.sport == true {
            guard let until = sportsExpiry(
                start: e.broadcastStart, end: e.broadcastEnd, timeZone: timeZone),
                until > now
            else { return false }
        }
        return true
    }

    private static func isAged(_ e: TopShelfEntryDates, now: Double) -> Bool {
        guard let since = e.since, let maxAge = e.maxAgeSeconds else { return false }
        return now - since > maxAge
    }

    /// For each section kept, its index in [sections] and the indices of
    /// the entries kept, in order.
    static func select(
        _ sections: [Section],
        generatedAt: Double,
        now: Double,
        shownFirst: Set<String> = [],
        maxSections: Int,
        maxItemsPerSection: Int,
        timeZone: TimeZone = .current
    ) -> [(section: Int, items: [Int])] {
        guard maxSections > 0 else { return [] }
        var seen = shownFirst
        var kept: [(section: Int, items: [Int], watching: Bool)] = []
        for (sectionIndex, section) in sections.enumerated() {
            var items: [Int] = []
            var firstAged: Int?
            for (index, entry) in section.entries.enumerated() {
                guard !entry.id.isEmpty, !seen.contains(entry.id) else { continue }
                guard passesHardRules(
                    entry, generatedAt: generatedAt, now: now, timeZone: timeZone)
                else { continue }
                if isAged(entry, now: now) {
                    if firstAged == nil { firstAged = index }
                    continue
                }
                if items.count >= maxItemsPerSection { continue }
                items.append(index)
                seen.insert(entry.id)
            }
            if items.isEmpty, section.watching, let firstAged {
                items.append(firstAged)
                seen.insert(section.entries[firstAged].id)
            }
            if items.isEmpty { continue }
            kept.append((sectionIndex, items, section.watching))
        }
        while kept.count > maxSections {
            if let cut = kept.lastIndex(where: { !$0.watching }) {
                kept.remove(at: cut)
            } else {
                kept.removeLast()
            }
        }
        return kept.map { (section: $0.section, items: $0.items) }
    }
}
