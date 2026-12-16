import Foundation

// The file keeps its first name (it held only followed teams' games until
// 2026-10-17) so the Xcode project needs no edit; it now holds every live
// sports event.

/// One live sports event, written into the Top Shelf snapshot by the app
/// AHEAD of time (`liveSports` in `topshelf_cache.json`, built by
/// `_liveSportsEntries` in lib/data/services/topshelf_service.dart).
///
/// the owner, 2026-10-17: "ensure live sports are first", then "have live sports
/// ... on the top shelf show early, including a couple of hours early ... it
/// should show what time/date". The app cannot be relied on to be running
/// when a game starts, so it writes every live sports event of the next half
/// day, and this extension picks the ones on the shelf by the clock whenever
/// tvOS asks: on now, or starting inside the app's window (`showFrom`, three
/// hours before the start). No network and no app involved at that moment.
///
/// The fields every app build that writes `liveSports` writes are required,
/// so an entry missing one fails to decode and is skipped rather than
/// half-trusted; the rest are optional.
struct TopShelfLiveSport: Codable, Equatable {
    /// The programme's id, the same id its Home card carries, so a copy of
    /// this game in the snapshot's own rows can be recognised and left out.
    let id: String
    /// The matchup in plain words ("Florida at Texas"), or the programme's
    /// own name when no two teams could be read from it.
    let title: String
    /// Seconds since the epoch. On the shelf from `showFrom` until `endsAt`.
    let showFrom: Double
    let startsAt: Double
    let endsAt: Double
    let displayURL: String
    let playURL: String
    /// The channel in the household's own form ("N.1 KBBB").
    let channel: String?
    /// A followed team's game: never the one the cap cuts.
    let followed: Bool?
    /// The channel's picture, for a tile with no matchup picture.
    let imageURL: String?
    let imageURL2x: String?
    /// The app-drawn matchup picture, a file name in the App Group's
    /// `Library/Caches/topshelf_art/` (`topshelf_art.dart`). Used only when
    /// the file is there.
    let imageFile: String?
}

/// Which live sports events are on the shelf at a given moment, and what
/// each tile says.
///
/// Foundation only, on purpose: it is compiled into a plain macOS test
/// (tvos/scripts/topshelf_live_sports_test.sh) with no Xcode target, no
/// simulator and no Apple TV. The app states the same rules once more
/// (`TopShelfService.liveSportsIdsOnShelfAt`, `liveSportsWhenLabel`), and
/// both are pinned to the same cases in
/// test/fixtures/topshelf_live_sports_cases.json.
enum TopShelfLiveSports {
    /// Tiles on the row (`kLiveSportsMaxTiles`).
    static let maxOnShelf = 10

    struct Pick: Equatable {
        let game: TopShelfLiveSport
        /// Started and not ended.
        let isOn: Bool
    }

    /// The games on the shelf at [now], in order. The app writes them in
    /// their lasting order (start, a followed team's game, an antenna
    /// channel, the channel number, id); here every game on now is put
    /// before every game still to come, each keeping that order. At most
    /// [maxOnShelf]: followed teams' games are kept first and the rest
    /// filled in order, then the row is shown in order.
    ///
    /// A game is left out when it has ended, when it is not yet inside its
    /// window, when its times make no sense, or when it starts after
    /// [listedUntil] (the snapshot's own expiry: the app only vouches for
    /// games inside it). The first entry for an id wins.
    static func onShelf(
        _ games: [TopShelfLiveSport],
        at now: Double,
        listedUntil: Double?
    ) -> [Pick] {
        var seen = Set<String>()
        var on: [Pick] = []
        var soon: [Pick] = []
        for game in games {
            guard !game.id.isEmpty, game.endsAt > game.startsAt,
                seen.insert(game.id).inserted
            else { continue }
            if let listedUntil, game.startsAt > listedUntil { continue }
            guard now >= game.showFrom, now < game.endsAt else { continue }
            if now >= game.startsAt {
                on.append(Pick(game: game, isOn: true))
            } else {
                soon.append(Pick(game: game, isOn: false))
            }
        }
        let ordered = on + soon
        guard ordered.count > maxOnShelf else { return ordered }
        var keep = Set<String>()
        for pick in ordered where pick.game.followed == true {
            if keep.count >= maxOnShelf { break }
            keep.insert(pick.game.id)
        }
        for pick in ordered {
            if keep.count >= maxOnShelf { break }
            keep.insert(pick.game.id)
        }
        return ordered.filter { keep.contains($0.game.id) }
    }

    /// The Live sports row for [picks]: its title and its tiles, or nil
    /// when no game is on or coming, so the row is not drawn at all.
    static func row(
        _ picks: [Pick], title: String
    ) -> (title: String, picks: [Pick])? {
        picks.isEmpty ? nil : (title, picks)
    }

    /// When a game is, as its tile says it (the app's `liveSportsWhenLabel`):
    /// "LIVE" while it is on; the start time when it is later today ("7:30
    /// PM"); "Tomorrow 1:00 PM"; "Sat 1:00 PM" within the week; else
    /// "Oct 24 1:00 PM". "Today" is the calendar day in [timeZone], the box's
    /// own unless a test names another.
    static func whenLabel(
        startsAt: Double,
        endsAt: Double,
        now: Double,
        use24Hour: Bool,
        timeZone: TimeZone = .current
    ) -> String {
        if now >= startsAt && now < endsAt { return "LIVE" }
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = timeZone
        let start = Date(timeIntervalSince1970: startsAt)
        let today = calendar.startOfDay(for: Date(timeIntervalSince1970: now))
        let startDay = calendar.startOfDay(for: start)
        let days = calendar.dateComponents([.day], from: today, to: startDay).day ?? 0
        let parts = calendar.dateComponents([.hour, .minute, .weekday, .month, .day], from: start)
        let hour = parts.hour ?? 0
        let minute = String(format: "%02d", parts.minute ?? 0)
        let clock: String
        if use24Hour {
            clock = String(format: "%02d", hour) + ":" + minute
        } else {
            let hour12 = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour)
            clock = "\(hour12):\(minute) " + (hour >= 12 ? "PM" : "AM")
        }
        if days <= 0 { return clock }
        if days == 1 { return "Tomorrow " + clock }
        if days < 7 {
            let names = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"]
            return names[((parts.weekday ?? 1) - 1) % 7] + " " + clock
        }
        let months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun",
                      "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"]
        return months[((parts.month ?? 1) - 1) % 12] + " \(parts.day ?? 1) " + clock
    }

    /// A sectioned tile's one line: when, then where; then the matchup when
    /// the tile's picture does not already say it ([hasMatchupPicture]).
    static func tileTitle(
        _ pick: Pick,
        now: Double,
        use24Hour: Bool,
        hasMatchupPicture: Bool,
        timeZone: TimeZone = .current
    ) -> String {
        let when = whenLabel(
            startsAt: pick.game.startsAt, endsAt: pick.game.endsAt, now: now,
            use24Hour: use24Hour, timeZone: timeZone)
        var parts = [when]
        if let channel = pick.game.channel, !channel.isEmpty { parts.append(channel) }
        if !hasMatchupPicture { parts.append(pick.game.title) }
        return parts.joined(separator: " · ")
    }
}

extension TopShelfLiveSports {
    /// The snapshot's `liveSports`, read on their own so that nothing about
    /// them can cost the rest of the shelf: a snapshot without the key, with
    /// the wrong type under it, or with an entry this build cannot read still
    /// decodes everything else exactly as before. An unreadable entry is
    /// skipped; the others are kept.
    static func decode(from data: Data) -> [TopShelfLiveSport] {
        (try? JSONDecoder().decode(Envelope.self, from: data))?.liveSports?.games ?? []
    }

    /// The row's title and the clock form the app wrote, with defaults.
    static func settings(from data: Data) -> (title: String, use24Hour: Bool) {
        let envelope = try? JSONDecoder().decode(Envelope.self, from: data)
        let title = envelope?.liveSportsTitle ?? ""
        return (title.isEmpty ? "Live sports now" : title, envelope?.use24Hour ?? false)
    }

    private struct Envelope: Decodable {
        let liveSports: LossyList?
        let liveSportsTitle: String?
        let use24Hour: Bool?

        enum CodingKeys: String, CodingKey { case liveSports, liveSportsTitle, use24Hour }

        init(from decoder: Decoder) throws {
            let c = try decoder.container(keyedBy: CodingKeys.self)
            liveSports = try? c.decodeIfPresent(LossyList.self, forKey: .liveSports)
            liveSportsTitle = try? c.decodeIfPresent(String.self, forKey: .liveSportsTitle)
            use24Hour = try? c.decodeIfPresent(Bool.self, forKey: .use24Hour)
        }
    }

    private struct LossyList: Decodable {
        let games: [TopShelfLiveSport]

        init(from decoder: Decoder) throws {
            var container = try decoder.unkeyedContainer()
            var games: [TopShelfLiveSport] = []
            while !container.isAtEnd {
                if let game = try? container.decode(TopShelfLiveSport.self) {
                    games.append(game)
                } else {
                    // A failed decode does not move past the element; this does.
                    _ = try? container.decode(Skip.self)
                }
            }
            self.games = games
        }
    }

    private struct Skip: Decodable {
        init(from decoder: Decoder) throws {}
    }
}
