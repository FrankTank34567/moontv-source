import TVServices

private enum TopShelfShared {
    static let appGroupIdentifier = "group.com.moontv.app"
    static let cacheFileName = "topshelf_cache.json"

    static var cacheFileURL: URL? {
        guard let container = FileManager.default
            .containerURL(forSecurityApplicationGroupIdentifier: appGroupIdentifier) else { return nil }
        return container
            .appendingPathComponent("Library/Caches", isDirectory: true)
            .appendingPathComponent(cacheFileName)
    }

    /// An app-drawn matchup picture (`topshelf_art.dart`), when the file is
    /// there. A bare file name only: anything with a path in it is refused.
    static func artFileURL(named name: String?) -> URL? {
        guard let name, !name.isEmpty, !name.contains("/"), !name.hasPrefix("."),
            let container = FileManager.default
                .containerURL(forSecurityApplicationGroupIdentifier: appGroupIdentifier)
        else { return nil }
        let url = container
            .appendingPathComponent("Library/Caches/topshelf_art", isDirectory: true)
            .appendingPathComponent(name)
        return FileManager.default.fileExists(atPath: url.path) ? url : nil
    }

    /// The emergency alerts file the app writes (TopShelfAlerts.swift).
    static var alertsFileURL: URL? {
        guard let container = FileManager.default
            .containerURL(forSecurityApplicationGroupIdentifier: appGroupIdentifier) else { return nil }
        return container
            .appendingPathComponent("Library/Caches", isDirectory: true)
            .appendingPathComponent(TopShelfAlerts.fileName)
    }

    /// An alert tile's picture, drawn by the app, when the file is there.
    static func alertArtURL(named name: String?) -> URL? {
        guard let name, TopShelfAlerts.isImageFileName(name),
            let container = FileManager.default
                .containerURL(forSecurityApplicationGroupIdentifier: appGroupIdentifier)
        else { return nil }
        let url = container
            .appendingPathComponent(TopShelfAlerts.artFolder, isDirectory: true)
            .appendingPathComponent(name)
        return FileManager.default.fileExists(atPath: url.path) ? url : nil
    }
}

/// The snapshot the app writes into the shared container. Its `liveSports`
/// are read separately (`TopShelfLiveSports.decode`), so nothing in them can
/// stop the rest of this from decoding.
///
/// Every field added after the first version is optional, so this extension
/// still decodes a payload written by an older app build and an older extension
/// still decodes what the current app writes. Nothing here may become required.
private struct TopShelfCachePayload: Codable {
    struct NamedAttribute: Codable {
        let name: String
        let values: [String]
    }

    struct Section: Codable {
        let id: String
        let title: String
        let items: [Item]
        let landscape: Bool?
        /// "square", "poster" (2:3) or "hdtv" (16:9). Anything else is 16:9.
        /// The app writes "poster" for every row since 2026-11-30.
        let imageShape: String?
        /// Continue Watching / Up next: keeps one entry, never the row cut
        /// (`TopShelfFreshness`).
        let watching: Bool?
    }

    struct Item: Codable {
        let id: String
        let title: String
        /// The small line above the title. The section name, the channel a live
        /// airing is on, or the series an episode belongs to.
        let contextTitle: String?
        let imageURL: String?
        let contentImageURL: String?
        let imageURL2x: String?
        let displayURL: String
        let playURL: String
        /// Resume position as a 0...1 fraction.
        let playbackProgress: Double?
        /// Seconds since the epoch after which this entry is stale. A live
        /// airing carries the end of its broadcast window here.
        let expiresAt: Double?
        /// Seconds after the payload's `generatedAt` that this entry stops
        /// being worth advertising. Written instead of `expiresAt` for
        /// everything that is not a live airing, because it is a constant and
        /// so does not change the snapshot every time the app rewrites it.
        let ttlSeconds: Double?
        /// A sports entry, with its broadcast start and end (seconds since
        /// the epoch): shown only through the local day it aired
        /// (`TopShelfFreshness`, the owner 2026-11-30).
        let sport: Bool?
        let broadcastStart: Double?
        let broadcastEnd: Double?
        /// When it was added (or last played) and how old it may get.
        let since: Double?
        let maxAgeSeconds: Double?
        /// An app-drawn poster in the App Group's `topshelf_art` folder,
        /// preferred over the URLs when the file is there.
        let imageFile: String?

        var dates: TopShelfEntryDates {
            TopShelfEntryDates(
                id: id, expiresAt: expiresAt, ttlSeconds: ttlSeconds, sport: sport,
                broadcastStart: broadcastStart, broadcastEnd: broadcastEnd, since: since,
                maxAgeSeconds: maxAgeSeconds)
        }

        // Carousel detail. Ignored by the sectioned layout, which has no room
        // for any of it.
        let summary: String?
        let genre: String?
        let durationSeconds: Double?
        let creationDate: Double?
        /// Badge names: "hd", "4k", "hdr", "dolbyVision", "atmos", "cc",
        /// "sdh", "audioDescription". Unrecognised names are ignored.
        let mediaOptions: [String]?
        let namedAttributes: [NamedAttribute]?
    }

    let sections: [Section]
    /// Absent on payloads written before the current shelf existed.
    let version: Int?
    /// "carousel" or "sectioned". Absent means carousel, which is the only
    /// thing the pre-`version` app build could have meant.
    let style: String?
    let generatedAt: Double?
    /// Seconds since the epoch after which the whole snapshot is too old to
    /// show. Absent on payloads written before the app carried one.
    let expiresAt: Double?
}

/// Serves the Apple TV Top Shelf: what the home screen shows above the app's
/// icon while that icon is focused in the top row.
///
/// This is a separate process that tvOS wakes when the shelf needs content.
///
/// WHAT IT CANNOT DO, stated plainly because the alternative is assuming:
/// it has no session, no credentials and no client. It is not signed in, it
/// never talks to the media server, and it has no way to ask whether an item
/// still exists. The only network work in the whole feature is tvOS fetching
/// the image URLs handed back from here, which it does on its own account.
/// So this extension can never validate an entry, and a recording the
/// household deleted on the server stays advertisable until something here
/// decides it has aged out.
///
/// WHAT IT CAN DO: refuse to serve anything past its date. Every entry
/// carries either an `expiresAt` (a live airing's broadcast end) or a
/// `ttlSeconds` measured from the payload's `generatedAt`, and the payload
/// carries its own `expiresAt` for the snapshot as a whole. Both are enforced
/// here, so a cache the app has not refreshed for a day stops offering
/// Continue Watching and a cache three days old stops offering anything. An
/// empty shelf is the honest answer; a stale one is not.
///
/// SINCE 2026-11-30 (the owner: "the top shelf recommendations have been
/// recommending stale sports games for a while now") each entry also
/// carries its own dates, and `TopShelfFreshness.swift` applies them here at
/// every ask: a sports entry only through the local day it aired, any entry
/// no older than its own age limit, one thing being watched always kept,
/// each id once. The app applies the same rules when it writes, but the
/// app's time to live restarted with every write, so a game the server kept
/// listing (Up next, the recordings) was re-advertised for weeks.
///
/// The rest of the answer is in the app: a deletion prunes the file at once,
/// backgrounding rewrites it, and a deep link into an item that has gone
/// falls back to home with a message instead of a dead screen.
///
/// WHAT IT DECIDES BY ITSELF: which live sports are on, and what their tiles
/// say. The app writes every live sports event of the next half day
/// (`liveSports`, with start, end, channel and deep link) and this picks, by
/// the clock at the moment tvOS asks, the ones on now or starting inside the
/// app's three-hour window, and puts them in ONE row, "Live sports now",
/// in front of everything else (`TopShelfTeamGames.swift`, the owner 2026-10-17:
/// "ensure live sports are first"). Each tile says when ("LIVE", "7:30 PM",
/// "Tomorrow 1:00 PM"), worded here by the clock rather than by the app, so
/// a tile written last night is still right. No game on: no row. When tvOS
/// asks is its own business; the app nudges it (`topShelfContentDidChange`)
/// at each start and end while it is running, and the background refresh is
/// scheduled toward the next one.
///
/// A tile only opens the app on its channel: nothing here, and nothing tvOS
/// does with these URLs, opens a stream or a tuner before it is selected.
///
/// EMERGENCY ALERTS come before everything (docs/EMERGENCY-ALERTS-API.md
/// 7.6; TopShelfAlerts.swift): their own file, their own row, chosen by the
/// clock at each ask (an alert past its expiry is never shown, even if the
/// app never runs again), each tile stamped with that expiry, a picture the
/// app drew, and one link, `moonfin://alert?id=<lineage>`, to its details.
final class ServiceProvider: TVTopShelfContentProvider {

    /// Ceilings on what is handed to tvOS. The app already caps its payload;
    /// these stop a malformed or very old cache from doing anything expensive.
    /// The carousel's images are full shelf width, so it takes fewer.
    private static let maxSections = 5
    /// Poster tiles are about half the width of the 16:9 ones they replaced
    /// (the owner 2026-11-30: "more, smaller, vertical cards").
    private static let maxItemsPerSection = 12
    private static let maxCarouselItems = 12

    /// How old a payload may be when it carries no `expiresAt` of its own,
    /// i.e. one written by an app build from before this existed. Such a
    /// payload also has no per-item TTLs, so this is the only thing standing
    /// between it and being served forever.
    private static let fallbackMaxAge: TimeInterval = 3 * 24 * 60 * 60

    override func loadTopShelfContent(completionHandler: @escaping ((any TVTopShelfContent)?) -> Void) {
        completionHandler(buildContent())
    }

    private func buildContent() -> (any TVTopShelfContent)? {
        let now = Date().timeIntervalSince1970
        // Emergency alerts first of all (docs/EMERGENCY-ALERTS-API.md 7.6):
        // read from their own file, by the clock now, whatever else the
        // shelf holds or does not hold.
        let alerts = Self.alertsRow(at: now)
        guard let fileURL = TopShelfShared.cacheFileURL,
            let data = try? Data(contentsOf: fileURL),
            let payload = try? JSONDecoder().decode(TopShelfCachePayload.self, from: data),
            // A snapshot with no date on it cannot be aged, and an extension
            // that cannot check a thing must not advertise it. Only the very
            // first shelf this app ever shipped wrote a payload without
            // `generatedAt`.
            let generatedAt = payload.generatedAt
        else {
            return alerts.flatMap { alertsOnlyContent($0) }
        }
        let snapshotExpiry = payload.expiresAt ?? (generatedAt + Self.fallbackMaxAge)

        // Live sports on now, or inside the window before the start, go
        // first, whatever else the shelf holds. Chosen HERE, by the clock,
        // from games the app wrote ahead of time, because the app is usually
        // not running when a game starts. A game counts only if it starts
        // inside the snapshot's lifetime, so one the app listed days ago
        // cannot outlive what the app vouched for; one that started inside
        // it stays until its end even if the rest has expired.
        let sports = TopShelfLiveSports.settings(from: data)
        let sportPicks = TopShelfLiveSports.onShelf(
            TopShelfLiveSports.decode(from: data), at: now, listedUntil: snapshotExpiry)
        // tvOS wants every identifier once, and a game's own Home card is
        // sometimes in the rows below as well.
        let sportIds = Set(sportPicks.map { $0.game.id })

        // The rows above the snapshot's own sections take their places first;
        // the freshness rules then choose what fills the rest (the watching
        // row is never the one left out).
        let rowsAbove = (alerts == nil ? 0 : 1) + (sportPicks.isEmpty ? 0 : 1)
        let sections = snapshotExpiry > now
            ? liveSections(
                of: payload, generatedAt: generatedAt, now: now, excluding: sportIds,
                maxSections: Self.maxSections - (payload.style == "sectioned" ? rowsAbove : 0))
            : []
        guard !sections.isEmpty || !sportPicks.isEmpty || alerts != nil else { return nil }

        let live = LiveSportsRow(
            title: sports.title, picks: sportPicks, now: now, use24Hour: sports.use24Hour)
        if payload.style == "sectioned" {
            return sectionedContent(
                alerts: alerts, live: live, from: sections, generatedAt: generatedAt)
        }
        return carouselContent(
            alerts: alerts, live: live, from: sections, generatedAt: generatedAt)
    }

    /// The emergency alerts still on, as chosen at this ask.
    private struct AlertsRow {
        let title: String
        let picks: [TopShelfAlert]
        let now: Double
        let use24Hour: Bool
    }

    /// Nil when no alert is on (no file, nothing left before its expiry).
    private static func alertsRow(at now: Double) -> AlertsRow? {
        guard let url = TopShelfShared.alertsFileURL,
            let data = try? Data(contentsOf: url)
        else { return nil }
        let picks = TopShelfAlerts.onShelf(TopShelfAlerts.decode(from: data), at: now)
        guard !picks.isEmpty else { return nil }
        let settings = TopShelfAlerts.settings(from: data)
        return AlertsRow(
            title: settings.title, picks: picks, now: now, use24Hour: settings.use24Hour)
    }

    /// Alerts with no other shelf (no snapshot, or one too old): one row.
    private func alertsOnlyContent(_ row: AlertsRow) -> (any TVTopShelfContent)? {
        let collection = TVTopShelfItemCollection(
            items: row.picks.map { alertSectionedItem($0, row: row) })
        collection.title = row.title
        return TVTopShelfSectionedContent(sections: [collection])
    }

    /// An alert's tile: its picture (the level's colour, the event, the
    /// area), "<event> until <time>", the alert's own expiry, and the one
    /// link, to its details. Play opens the same details: nothing on this
    /// shelf ever opens a stream.
    private func alertSectionedItem(_ a: TopShelfAlert, row: AlertsRow) -> TVTopShelfSectionedItem {
        let item = TVTopShelfSectionedItem(identifier: "alert-\(a.lineage)")
        item.title = TopShelfAlerts.tileTitle(a, now: row.now, use24Hour: row.use24Hour)
        item.imageShape = .hdtv
        applyAlert(a, to: item)
        return item
    }

    private func alertCarouselItem(_ a: TopShelfAlert, row: AlertsRow) -> TVTopShelfCarouselItem {
        let item = TVTopShelfCarouselItem(identifier: "alert-\(a.lineage)")
        item.title = TopShelfAlerts.tileTitle(a, now: row.now, use24Hour: row.use24Hour)
        item.contextTitle = row.title
        item.summary = a.subtitle
        applyAlert(a, to: item)
        return item
    }

    private func applyAlert(_ a: TopShelfAlert, to item: TVTopShelfItem) {
        let art = TopShelfShared.alertArtURL(named: a.imageFile)
        applyLinks(
            image1x: art, image2x: art, playURL: a.displayURL, displayURL: a.displayURL,
            to: item)
        item.expirationDate = Date(timeIntervalSince1970: a.expiresAt)
    }

    /// The Live sports row as chosen at this ask.
    private struct LiveSportsRow {
        let title: String
        let picks: [TopShelfLiveSports.Pick]
        let now: Double
        let use24Hour: Bool
    }

    // MARK: - Content

    /// Drops entries that have aged out and applies the caps, by the rules in
    /// `TopShelfFreshness.swift`: a closed broadcast window, a time to live
    /// measured from the snapshot date, a sports entry past the local day it
    /// aired (the owner 2026-11-30: "Sports games should only be recommended until
    /// the day of their broadcast"), an entry past its own age; one entry
    /// someone has been watching always kept; each id once. Then an entry
    /// with no picture at all is left out: a blank tile is never shown.
    private func liveSections(
        of payload: TopShelfCachePayload,
        generatedAt: TimeInterval,
        now: TimeInterval,
        excluding shownFirst: Set<String>,
        maxSections: Int
    ) -> [(section: TopShelfCachePayload.Section, items: [TopShelfCachePayload.Item])] {
        let sections = Array(payload.sections)
        let picks = TopShelfFreshness.select(
            sections.map {
                TopShelfFreshness.Section(
                    watching: $0.watching == true, entries: $0.items.map(\.dates))
            },
            generatedAt: generatedAt,
            now: now,
            shownFirst: shownFirst,
            maxSections: maxSections,
            maxItemsPerSection: Self.maxItemsPerSection)
        return picks
            .map { pick in
                let section = sections[pick.section]
                let items = pick.items
                    .map { section.items[$0] }
                    .filter { hasPicture($0) }
                return (section: section, items: items)
            }
            .filter { !$0.items.isEmpty }
    }

    /// Whether [item] has anything to draw: its poster file, or a URL.
    private func hasPicture(_ item: TopShelfCachePayload.Item) -> Bool {
        TopShelfShared.artFileURL(named: item.imageFile) != nil
            || firstValidURL(item.contentImageURL, item.imageURL, item.imageURL2x) != nil
    }

    /// When [item] stops being worth showing, or nil when the payload says
    /// nothing about it.
    private static func expiry(
        of item: TopShelfCachePayload.Item,
        generatedAt: TimeInterval
    ) -> TimeInterval? {
        var dates: [TimeInterval] = []
        if let expiresAt = item.expiresAt {
            dates.append(expiresAt)
        } else if let ttl = item.ttlSeconds {
            dates.append(generatedAt + ttl)
        }
        // A game's tile also carries the end of its day, so tvOS retires it
        // then even from a copy it cached without asking here again.
        if item.sport == true,
            let day = TopShelfFreshness.sportsExpiry(
                start: item.broadcastStart, end: item.broadcastEnd)
        {
            dates.append(day)
        }
        return dates.min()
    }

    /// The full-bleed hero shelf. `.details` puts the summary, genre, duration
    /// and the media badges on screen beside the artwork, which is the richest
    /// thing the Top Shelf can show.
    private func carouselContent(
        alerts: AlertsRow?,
        live: LiveSportsRow,
        from sections: [(section: TopShelfCachePayload.Section, items: [TopShelfCachePayload.Item])],
        generatedAt: TimeInterval
    ) -> (any TVTopShelfContent)? {
        // Interleaving would bury Continue Watching behind whatever else is
        // long; the sections arrive most-useful-first and stay that way.
        // Live sports are in front of all of it.
        // Emergency alerts in front of everything, then live sports.
        let alertItems = alerts.map { row in row.picks.map { alertCarouselItem($0, row: row) } } ?? []
        var items: [TVTopShelfCarouselItem] = Array(
            (alertItems + live.picks.map { sportCarouselItem($0, live: live) })
                .prefix(Self.maxCarouselItems))
        for entry in sections {
            for cachedItem in entry.items {
                if items.count >= Self.maxCarouselItems { break }
                items.append(
                    carouselItem(
                        for: cachedItem, in: entry.section, generatedAt: generatedAt))
            }
            if items.count >= Self.maxCarouselItems { break }
        }
        guard !items.isEmpty else { return nil }
        return TVTopShelfCarouselContent(style: .details, items: items)
    }

    /// The labelled-rows shelf. Shows more at once and is the only layout that
    /// can draw a resume bar, but has no room for the carousel's detail.
    private func sectionedContent(
        alerts: AlertsRow?,
        live: LiveSportsRow,
        from sections: [(section: TopShelfCachePayload.Section, items: [TopShelfCachePayload.Item])],
        generatedAt: TimeInterval
    ) -> (any TVTopShelfContent)? {
        // Live sports are ONE row at the top, "Live sports now", one tile
        // per game in the order chosen above. A sectioned tile has room for
        // one line: when and where ("LIVE · N.1 KBBB"), and the matchup too
        // when the picture is the channel's rather than the matchup's. No
        // game on: no row.
        var sportCollections: [TVTopShelfItemCollection<TVTopShelfSectionedItem>] = []
        // Emergency alerts are the very first row, in front of live sports.
        if let alerts {
            let collection = TVTopShelfItemCollection(
                items: alerts.picks.map { alertSectionedItem($0, row: alerts) })
            collection.title = alerts.title
            sportCollections.append(collection)
        }
        if let row = TopShelfLiveSports.row(live.picks, title: live.title) {
            let collection = TVTopShelfItemCollection(
                items: row.picks.map { sportSectionedItem($0, live: live) })
            collection.title = row.title
            sportCollections.append(collection)
        }
        let rowCollections = sections.map { entry -> TVTopShelfItemCollection<TVTopShelfSectionedItem> in
            let shape = Self.imageShape(named: entry.section.imageShape)
            let items = entry.items.map {
                sectionedItem(for: $0, shape: shape, generatedAt: generatedAt)
            }
            let collection = TVTopShelfItemCollection(items: items)
            collection.title = entry.section.title
            return collection
        }
        let collections = Array((sportCollections + rowCollections).prefix(Self.maxSections))
        guard !collections.isEmpty else { return nil }
        return TVTopShelfSectionedContent(sections: collections)
    }

    // MARK: - Items

    private func carouselItem(
        for cachedItem: TopShelfCachePayload.Item,
        in section: TopShelfCachePayload.Section,
        generatedAt: TimeInterval
    ) -> TVTopShelfCarouselItem {
        let item = TVTopShelfCarouselItem(identifier: cachedItem.id)
        item.title = cachedItem.title
        item.contextTitle = cachedItem.contextTitle ?? section.title
        item.summary = cachedItem.summary
        item.genre = cachedItem.genre

        if let duration = cachedItem.durationSeconds, duration > 0 {
            item.duration = duration
        }
        if let creationDate = cachedItem.creationDate {
            item.creationDate = Date(timeIntervalSince1970: creationDate)
        }
        if let names = cachedItem.mediaOptions, !names.isEmpty {
            item.mediaOptions = Self.mediaOptions(named: names)
        }
        if let attributes = cachedItem.namedAttributes, !attributes.isEmpty {
            item.namedAttributes = attributes.map {
                TVTopShelfNamedAttribute(name: $0.name, values: $0.values)
            }
        }

        // `previewVideoURL` and `cinemagraphURL` are deliberately left unset.
        // The first would have the home screen open a Jellyfin stream, which on
        // anything but a direct-play source starts a server-side transcode that
        // nothing here can ever stop; the second needs authored looping video
        // that does not exist. Both are wired-up-able the day there is a safe
        // source for them.

        apply(cachedItem, to: item, generatedAt: generatedAt)
        return item
    }

    private func sectionedItem(
        for cachedItem: TopShelfCachePayload.Item,
        shape: TVTopShelfSectionedItem.ImageShape,
        generatedAt: TimeInterval
    ) -> TVTopShelfSectionedItem {
        let item = TVTopShelfSectionedItem(identifier: cachedItem.id)
        item.title = cachedItem.title
        item.imageShape = shape

        // A sectioned tile draws its own resume bar; the carousel cannot.
        if let progress = cachedItem.playbackProgress {
            item.playbackProgress = min(max(progress, 0), 1)
        }

        apply(cachedItem, to: item, generatedAt: generatedAt)
        return item
    }

    /// A live sports event in the carousel: the matchup as the title, when
    /// and where above it.
    private func sportCarouselItem(
        _ pick: TopShelfLiveSports.Pick, live: LiveSportsRow
    ) -> TVTopShelfCarouselItem {
        let item = TVTopShelfCarouselItem(identifier: pick.game.id)
        item.title = pick.game.title
        item.contextTitle = TopShelfLiveSports.tileTitle(
            pick, now: live.now, use24Hour: live.use24Hour, hasMatchupPicture: true)
        applySport(pick.game, to: item)
        return item
    }

    /// A live sports event as a sectioned tile: when and where, and the
    /// matchup too when the picture does not show it.
    private func sportSectionedItem(
        _ pick: TopShelfLiveSports.Pick, live: LiveSportsRow
    ) -> TVTopShelfSectionedItem {
        let item = TVTopShelfSectionedItem(identifier: pick.game.id)
        let art = TopShelfShared.artFileURL(named: pick.game.imageFile)
        item.title = TopShelfLiveSports.tileTitle(
            pick, now: live.now, use24Hour: live.use24Hour, hasMatchupPicture: art != nil)
        // A poster like every other row: the app draws the matchup (or the
        // game's words) at 2:3 (`topshelf_art.dart`).
        item.imageShape = .poster
        applySport(pick.game, to: item)
        return item
    }

    /// The matchup picture (else the channel's), the link that tunes the
    /// channel, and the end of the game as the tile's expiry.
    private func applySport(_ game: TopShelfLiveSport, to item: TVTopShelfItem) {
        let art = TopShelfShared.artFileURL(named: game.imageFile)
        applyLinks(
            image1x: art ?? firstValidURL(game.imageURL),
            image2x: art ?? firstValidURL(game.imageURL2x),
            playURL: game.playURL,
            displayURL: game.displayURL,
            to: item)
        item.expirationDate = Date(timeIntervalSince1970: game.endsAt)
    }

    /// The artwork, actions and expiry every shelf item carries.
    private func apply(
        _ cachedItem: TopShelfCachePayload.Item,
        to item: TVTopShelfItem,
        generatedAt: TimeInterval
    ) {
        // The app's own poster first (a tile with no 2:3 picture of its own),
        // then the server's pictures.
        let art = TopShelfShared.artFileURL(named: cachedItem.imageFile)
        applyLinks(
            image1x: art ?? firstValidURL(cachedItem.contentImageURL, cachedItem.imageURL),
            image2x: art ?? firstValidURL(cachedItem.imageURL2x),
            playURL: cachedItem.playURL,
            displayURL: cachedItem.displayURL,
            to: item)

        // Belt and braces with the filtering above: this lets tvOS retire an
        // entry on its own if it renders the shelf from a copy it cached
        // rather than calling back in here. Every entry the current app writes
        // has one of these, so every tile on the shelf has a date past which
        // tvOS stops showing it even if this extension is never asked again.
        if let expiry = Self.expiry(of: cachedItem, generatedAt: generatedAt) {
            item.expirationDate = Date(timeIntervalSince1970: expiry)
        }
    }

    private func applyLinks(
        image1x: URL?,
        image2x: URL?,
        playURL: String,
        displayURL: String,
        to item: TVTopShelfItem
    ) {
        // Either scale standing alone beats a blank tile, so each falls back to
        // the other.
        if let resolved1x = image1x ?? image2x {
            item.setImageURL(resolved1x, for: .screenScale1x)
        }
        if let resolved2x = image2x ?? image1x {
            item.setImageURL(resolved2x, for: .screenScale2x)
        }

        if let playURL = URL(string: playURL) {
            item.playAction = TVTopShelfAction(url: playURL)
        }
        if let displayURL = URL(string: displayURL) {
            item.displayAction = TVTopShelfAction(url: displayURL)
        }
    }

    // MARK: - Mapping

    private static func imageShape(named name: String?) -> TVTopShelfSectionedItem.ImageShape {
        switch name {
        case "square": return .square
        case "poster": return .poster
        default: return .hdtv
        }
    }

    /// Maps the app's badge names onto the carousel's media options. The names
    /// are spelled out rather than sent as a raw bitmask so the app never has to
    /// hardcode Apple's bit positions.
    private static func mediaOptions(named names: [String]) -> TVTopShelfCarouselItem.MediaOptions {
        var options: TVTopShelfCarouselItem.MediaOptions = []
        for name in names {
            switch name {
            case "hd": options.insert(.videoResolutionHD)
            case "4k": options.insert(.videoResolution4K)
            case "hdr": options.insert(.videoColorSpaceHDR)
            case "dolbyVision": options.insert(.videoColorSpaceDolbyVision)
            case "atmos": options.insert(.audioDolbyAtmos)
            case "cc": options.insert(.audioTranscriptionClosedCaptioning)
            case "sdh": options.insert(.audioTranscriptionSDH)
            case "audioDescription": options.insert(.audioDescription)
            default: continue
            }
        }
        return options
    }

    private func firstValidURL(_ candidates: String?...) -> URL? {
        for candidate in candidates {
            guard
                let candidate,
                !candidate.isEmpty,
                let url = URL(string: candidate)
            else {
                continue
            }

            return url
        }

        return nil
    }
}
