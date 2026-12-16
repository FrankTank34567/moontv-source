import AVFoundation
import Foundation
import MediaPlayer
#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif

/// Bridges the player to the system Now Playing infrastructure: it owns the
/// Now Playing payload and remote-command handlers so Moonfin becomes the
/// active Now Playing app. Without this, AirPods stem clicks and Control
/// Center transport controls fall through to whatever app last held the Now
/// Playing session.
///
/// Two modes:
/// - Detached (default): `MPRemoteCommandCenter.shared()` +
///   `MPNowPlayingInfoCenter.default()`, used when no AVPlayer is available
///   (software decode path, teardown).
/// - Attached: an `MPNowPlayingSession` bound to a specific `AVPlayer`.
///   Required on tvOS 26, where writes to the default info center race the
///   loopback-HLS player. `attach(player:)` must be called again on every
///   player republish. The engine swaps AVPlayer instances on internal
///   reloads and a stale session binding reintroduces the race.
@MainActor
final class NowPlayingController {
    var onPlay: (@MainActor () -> Void)?
    var onPause: (@MainActor () -> Void)?
    var onToggle: (@MainActor () -> Void)?
    var onSeek: (@MainActor (TimeInterval) -> Void)?

    /// Every transport command the app decides the meaning of itself: skip
    /// forward and back, fast forward and rewind (begin and end), next and
    /// previous track, and stop. Called with the command's NAME, the phase
    /// for the two seek commands ("begin" or "end"), and the interval the
    /// system attached to a skip. Nothing here computes a position.
    ///
    /// CHANGED 2026-09-23 (`.spec/REMOTE-COMMANDS-DESIGN.md` 4.2 and 4.6).
    /// Skips and seeks used to become an absolute `seek` worked out here from
    /// the player's current time, which bypassed the Dart host's `SeekChain`
    /// (two quick skips counted from the engine's lagging position rather
    /// than from the first skip's target), and next/previous track jumped to
    /// another episode, so a remote's skip button left the programme. They
    /// are now named commands, and the host decides: the same skip the arrow
    /// keys make, the same scan the Fast forward control makes.
    var onCommand: (@MainActor (_ name: String, _ phase: String?, _ interval: TimeInterval?) -> Void)?

    /// A `changePlaybackRateCommand`: what a SHORT press of a dedicated fast
    /// forward or rewind button sends (Apple, "Support directional remotes in
    /// your tvOS app", developer.apple.com/news/?id=33cpm46r: "a short press
    /// will initiate a continuous seek forward or backward ... You can support
    /// these controls in your app with changePlaybackRateCommand"). A held
    /// press still arrives as seek forward or back, above.
    ///
    /// Called with the facts only: the rate the event asked for, the rate the
    /// previous rate command asked for (nil when none since the last play,
    /// pause, stop or held scan end), and the rate the card last told the
    /// system. Which way that is (fast forward or rewind) is decided in Dart
    /// (`RemoteCommandMap.scanForRate`), because Apple does not say what a
    /// rewind tap sends: `supportedPlaybackRates` says "Negative values are
    /// not supported", so it may arrive as a lower positive rate rather than a
    /// negative one.
    var onRateCommand: (@MainActor (_ rate: Float, _ previous: Float?, _ cardRate: Double) -> Void)?

    /// An `enableLanguageOptionCommand` or `disableLanguageOptionCommand`:
    /// subtitles or audio on or off from Siri ("turn on captions"), the CC
    /// button of the iPhone and iPad Remote, or Control Center. Apple: "In
    /// your handler, change the language option to the new value." Called
    /// with the facts only, as the wire map Dart reads
    /// (`lib/input/remote_language_option.dart`, `LanguageOptionWire`):
    /// `action`, `kind`, `id`, `tag`, `automatic`, `traits`, `setting`. Which
    /// track that is, and applying it with the player's own Subtitles or
    /// Audio list, is decided in Dart
    /// (`lib/playback/now_playing_language_options.dart`).
    var onLanguageCommand: (@MainActor (_ command: [String: Any]) -> Void)?

    /// The identifiers of the language options on the card now, so a command
    /// can say whether it names one of ours. Empty when nothing is offered,
    /// and then both language commands are off.
    private var languageOptionIDs: Set<String> = []

    /// The last language probe line, so a push that changes nothing prints
    /// nothing (the live host pushes the card once a minute).
    private var lastLanguageProbe: String?

    /// Characteristics by the name Dart uses (`LanguageOptionWire.trait...`),
    /// and the MediaPlayer constant each stands for.
    private static let languageTraits: [(name: String, value: String)] = [
        ("mainProgram", MPLanguageOptionCharacteristicIsMainProgramContent),
        ("auxiliary", MPLanguageOptionCharacteristicIsAuxiliaryContent),
        ("forcedOnly", MPLanguageOptionCharacteristicContainsOnlyForcedSubtitles),
        ("transcribesDialog", MPLanguageOptionCharacteristicTranscribesSpokenDialog),
        ("describesMusicAndSound", MPLanguageOptionCharacteristicDescribesMusicAndSound),
    ]

    /// Offered as `changePlaybackRateCommand.supportedPlaybackRates`: normal
    /// speed, and Apple's four recommended tvOS scan rates ("1x = 8.0, 2x =
    /// 24.0, 3x = 48.0, 4x = 96.0", the news article above). No negatives,
    /// which Apple says are not supported. The app never plays at these
    /// rates: each command is one rung of the app's own scan, whatever rate
    /// it names.
    static let supportedScanRates: [Float] = [1, 8, 24, 48, 96]

    /// The rate the last `changePlaybackRateCommand` asked for, so the next
    /// one can be read against it: Apple says a press of the opposite button
    /// "decreases the seek rate", so a rate below the last one is the other
    /// direction. Forgotten on play, pause, stop and the end of a held scan,
    /// which all put the player back at a normal rate.
    private var lastRequestedRate: Float?

    private var commandsRegistered = false
    private var registeredTargets: [(MPRemoteCommand, Any)] = []
    private var info: [String: Any] = [:]

    /// The picture the card should carry now (its cache key: the Dart side's
    /// `artworkKey`, which names the item and never carries a token), and the
    /// one whose image is actually in [info]. They differ while a download is
    /// in flight, and then the card carries no picture rather than the last
    /// item's.
    private var artworkWanted: String?
    private var artworkApplied: String?
    private var artworkTask: Task<Void, Never>?

    /// When each picture last failed, so a push that repeats every minute
    /// (the live guide refresh) does not ask a server that said no a second
    /// ago. Retried after [artworkRetryInterval].
    private var artworkFailedAt: [String: Date] = [:]
    private static let artworkRetryInterval: TimeInterval = 60

    /// Pictures already fetched, newest last. Shared by every controller,
    /// because a wrapper (and so a controller) lives for one presentation
    /// and a viewer flicking between two channels would otherwise download
    /// both logos on every flick. Six at 600 px is under 10 MB decoded.
    #if canImport(UIKit)
        private static var artworkCache: [(key: String, image: UIImage)] = []
    #else
        private static var artworkCache: [(key: String, image: NSImage)] = []
    #endif
    private static let artworkCacheLimit = 6

    /// The longest side, in pixels, a picture is kept at. The Dart side asks
    /// the server for no more than this already
    /// (`kNowPlayingArtworkPixels`); this holds for an address that did not.
    nonisolated private static let artworkMaxPixels: CGFloat = 600

    /// What the last playback-state write said, so a position that jumps
    /// (a seek, a stepped scan) or a rate that changes (a real-rate scan,
    /// a speed change) is republished between phase changes. Apple:
    /// "Elapsed time is automatically calculated, by the system, from the
    /// previously provided elapsed time and the playback rate", so the card
    /// only needs a write when the truth leaves that line.
    private var publishedElapsed: TimeInterval = 0
    private var publishedRate: Double = 0
    private var publishedAt: CFTimeInterval = 0

    /// True once anything was written to `MPNowPlayingInfoCenter.default()`,
    /// which happens when metadata arrives before the engine publishes its
    /// AVPlayer (or on the software route, which has none). A session bound
    /// later publishes through its own center, and that default copy used
    /// to be left behind, where it outlived the playback.
    private var wroteDefaultCenter = false

    /// The last metadata probe line, so a push that changes nothing prints
    /// nothing (the live host pushes once per chunk of its guide sweep).
    private var lastMetadataProbe: String?
    /// Read by the Picture in Picture probe (AppleTvPiPController) to say
    /// which Now Playing session the player is tied to.
    private(set) var attachedPlayer: AVPlayer?
    private var queueHasNext = false
    private var queueHasPrevious = false

    /// Live TV has no duration and nothing to scrub to. The Now Playing card
    /// draws a LIVE badge instead of a progress bar once it is told so, and the
    /// transport commands that would offer a seek are turned off to match what
    /// the player already refuses to do.
    private var isLiveStream = false

    /// Seconds the system card's skip buttons are labelled with, and the
    /// interval reported with a skip that arrives without one. The host
    /// decides how far a skip actually moves (see [onCommand]); fast forward
    /// and rewind no longer read these at all, they are scans.
    private var skipForwardInterval: TimeInterval = 10
    private var skipBackwardInterval: TimeInterval = 10

    // MPNowPlayingSession is an iOS and tvOS API. Only tvOS drives Now Playing
    // natively, so on macOS this class stays inert and the default centers
    // stand in for the session.
    #if os(iOS) || os(tvOS)
        private var session: MPNowPlayingSession?

        private var commandCenter: MPRemoteCommandCenter {
            session?.remoteCommandCenter ?? .shared()
        }

        private var infoCenter: MPNowPlayingInfoCenter {
            session?.nowPlayingInfoCenter ?? .default()
        }
    #else
        private var commandCenter: MPRemoteCommandCenter { .shared() }
        private var infoCenter: MPNowPlayingInfoCenter { .default() }
    #endif

    /// Binds Now Playing to a concrete AVPlayer via `MPNowPlayingSession`.
    /// Passing `nil` detaches and falls back to the default centers.
    /// Re-registers command handlers against the new session's command center
    /// and replays the current metadata so nothing is lost across a rebind.
    func attach(player: AVPlayer?) {
        #if os(iOS) || os(tvOS)
            if player === attachedPlayer { return }
            let wasRegistered = commandsRegistered
            if wasRegistered { unregisterCommands() }
            let savedInfo = info
            // The session being replaced stops describing anything.
            session?.nowPlayingInfoCenter.nowPlayingInfo = nil
            if let player {
                let newSession = MPNowPlayingSession(players: [player])
                newSession.automaticallyPublishesNowPlayingInfo = false
                session = newSession
                attachedPlayer = player
                newSession.becomeActiveIfPossible()
            } else {
                session = nil
                attachedPlayer = nil
            }
            if wasRegistered { registerCommands() }
            if !savedInfo.isEmpty {
                info = savedInfo
                publish()
            }
            if session != nil { clearDefaultCenterIfWritten() }
            #if os(tvOS)
                MoonTvLog.probe(
                    "MTV-NP attach target=\(session != nil ? "session" : "default") "
                        + "replayed=\(!savedInfo.isEmpty) art=\(artworkApplied != nil)")
            #endif
        #else
            attachedPlayer = player
        #endif
    }

    func registerCommands() {
        guard !commandsRegistered else { return }
        commandsRegistered = true
        let center = commandCenter

        addTarget(center.playCommand) { [weak self] _ in
            MainActor.assumeIsolated {
                self?.lastRequestedRate = nil
                self?.onPlay?()
                return .success
            }
        }
        addTarget(center.pauseCommand) { [weak self] _ in
            MainActor.assumeIsolated {
                self?.lastRequestedRate = nil
                self?.onPause?()
                return .success
            }
        }
        addTarget(center.togglePlayPauseCommand) { [weak self] _ in
            MainActor.assumeIsolated {
                self?.lastRequestedRate = nil
                self?.onToggle?()
                return .success
            }
        }
        addTarget(center.changePlaybackPositionCommand) { [weak self] event in
            MainActor.assumeIsolated {
                guard let self,
                    let positionEvent = event as? MPChangePlaybackPositionCommandEvent
                else {
                    return .commandFailed
                }
                self.onSeek?(positionEvent.positionTime)
                return .success
            }
        }
        addTarget(center.skipForwardCommand) { [weak self] event in
            MainActor.assumeIsolated {
                guard let self else { return .commandFailed }
                let interval = (event as? MPSkipIntervalCommandEvent)?.interval
                self.onCommand?("skipForward", nil, interval ?? self.skipForwardInterval)
                return .success
            }
        }
        addTarget(center.skipBackwardCommand) { [weak self] event in
            MainActor.assumeIsolated {
                guard let self else { return .commandFailed }
                let interval = (event as? MPSkipIntervalCommandEvent)?.interval
                self.onCommand?("skipBackward", nil, interval ?? self.skipBackwardInterval)
                return .success
            }
        }
        // Fast forward and rewind. A transport key sends begin on the press
        // and end on the release, and both are forwarded: the press is one
        // rung of the scan, a press held past the threshold is a grab, and
        // the release ends the grab (the host's rules, not this file's).
        addTarget(center.seekForwardCommand) { [weak self] event in
            MainActor.assumeIsolated {
                guard let self else { return .commandFailed }
                let ending = (event as? MPSeekCommandEvent)?.type == .endSeeking
                if ending { self.lastRequestedRate = nil }
                self.onCommand?("seekForward", ending ? "end" : "begin", nil)
                return .success
            }
        }
        addTarget(center.seekBackwardCommand) { [weak self] event in
            MainActor.assumeIsolated {
                guard let self else { return .commandFailed }
                let ending = (event as? MPSeekCommandEvent)?.type == .endSeeking
                if ending { self.lastRequestedRate = nil }
                self.onCommand?("seekBackward", ending ? "end" : "begin", nil)
                return .success
            }
        }
        // NEW 2026-09-24. A TAP of a dedicated fast forward or rewind button
        // (Apple's news article, see [onRateCommand]); until now nothing was
        // registered for it, so a Harmony's FF and RW taps did nothing. The
        // probe line records exactly what arrived, because what a rewind tap
        // sends is not documented and only the television can say.
        addTarget(center.changePlaybackRateCommand) { [weak self] event in
            MainActor.assumeIsolated {
                guard let self,
                    let rateEvent = event as? MPChangePlaybackRateCommandEvent
                else {
                    return .commandFailed
                }
                let rate = rateEvent.playbackRate
                let previous = self.lastRequestedRate
                let cardRate = self.publishedRate
                self.lastRequestedRate = rate
                #if os(tvOS)
                    MoonTvLog.probe(
                        "MTV-CMD native changePlaybackRate rate=\(rate) "
                            + "previous=\(previous.map { "\($0)" } ?? "-") card=\(cardRate)")
                #endif
                self.onRateCommand?(rate, previous, cardRate)
                return .success
            }
        }
        // NEW 2026-09-25. Subtitles and audio from Siri, the iPhone and iPad
        // Remote and Control Center. Offered only while the card carries
        // language options ([updateLanguageOptions]).
        addTarget(center.enableLanguageOptionCommand) { [weak self] event in
            MainActor.assumeIsolated {
                guard let self else { return .commandFailed }
                return self.handleLanguageCommand(event, enable: true)
            }
        }
        addTarget(center.disableLanguageOptionCommand) { [weak self] event in
            MainActor.assumeIsolated {
                guard let self else { return .commandFailed }
                return self.handleLanguageCommand(event, enable: false)
            }
        }
        addTarget(center.nextTrackCommand) { [weak self] _ in
            MainActor.assumeIsolated {
                self?.onCommand?("nextTrack", nil, nil)
                return .success
            }
        }
        addTarget(center.previousTrackCommand) { [weak self] _ in
            MainActor.assumeIsolated {
                self?.onCommand?("previousTrack", nil, nil)
                return .success
            }
        }
        // NEW 2026-09-23. There was no stop target, so a remote's Stop button
        // reached nothing the app registered.
        addTarget(center.stopCommand) { [weak self] _ in
            MainActor.assumeIsolated {
                self?.lastRequestedRate = nil
                self?.onCommand?("stop", nil, nil)
                return .success
            }
        }

        applySkipIntervals()
        center.changePlaybackRateCommand.supportedPlaybackRates =
            Self.supportedScanRates.map { NSNumber(value: $0) }
        center.playCommand.isEnabled = true
        center.pauseCommand.isEnabled = true
        center.togglePlayPauseCommand.isEnabled = true
        center.stopCommand.isEnabled = true
        applyTrackAvailability()
        applyTransportAvailability()
        applyLanguageAvailability()
    }

    /// The two language commands are offered only while the card offers
    /// something to turn on or off; a disabled command is one tvOS never
    /// delivers and whose control it does not draw.
    private func applyLanguageAvailability() {
        let center = commandCenter
        let offered = !languageOptionIDs.isEmpty
        center.enableLanguageOptionCommand.isEnabled = offered
        center.disableLanguageOptionCommand.isEnabled = offered
    }

    /// Next and previous track are skip buttons now (see [onCommand]), so they
    /// are offered whenever something is playing, not only when a queue has a
    /// next or previous item. A disabled command is one tvOS never delivers,
    /// and a remote whose skip buttons send these would otherwise do nothing
    /// on a film with no queue.
    private func applyTrackAvailability() {
        let center = commandCenter
        center.nextTrackCommand.isEnabled = true
        center.previousTrackCommand.isEnabled = true
    }

    /// The scrubber on the system card is offered for recorded media and
    /// withheld for live, where there is no duration to scrub along.
    ///
    /// CHANGED 2026-09-23: skip and seek (fast forward and rewind) are offered
    /// for live as well. They used to be withheld "matching the player, which
    /// refuses a live seek", which stopped being true when live TV gained its
    /// buffer: Back 10 s, Forward 10 s and the scan all work on a channel. A
    /// disabled command is one tvOS never delivers, so a remote's skip and
    /// fast forward buttons reached nothing on live TV.
    private func applyTransportAvailability() {
        let center = commandCenter
        center.changePlaybackPositionCommand.isEnabled = !isLiveStream
        center.skipForwardCommand.isEnabled = true
        center.skipBackwardCommand.isEnabled = true
        center.seekForwardCommand.isEnabled = true
        center.seekBackwardCommand.isEnabled = true
        // Live TV too: the scan works on a channel's buffer, as above.
        center.changePlaybackRateCommand.isEnabled = true
    }

    /// Follows the user's skip lengths. Safe before the commands register,
    /// since registration applies whatever is set at the time, and cheap to
    /// call repeatedly, since an unchanged pair is dropped here.
    ///
    /// CHANGED 2026-09-25: zero or less is "no opinion", not one second. The
    /// native live screen sends `skipForwardMs: 0, skipBackMs: 0` (it gives
    /// its own transport no skip on live TV), which used to reach the system
    /// as a one-second skip; the Flutter hosts now say what they skip by
    /// through the card (`skipForwardSeconds`, `skipBackSeconds`), and until
    /// one does the ten-second default stands.
    func setSkipIntervals(forward: TimeInterval, backward: TimeInterval) {
        guard forward > 0, backward > 0 else { return }
        if forward == skipForwardInterval, backward == skipBackwardInterval {
            return
        }
        skipForwardInterval = forward
        skipBackwardInterval = backward
        guard commandsRegistered else { return }
        applySkipIntervals()
    }

    private func applySkipIntervals() {
        let center = commandCenter
        center.skipForwardCommand.preferredIntervals = [
            NSNumber(value: skipForwardInterval)
        ]
        center.skipBackwardCommand.preferredIntervals = [
            NSNumber(value: skipBackwardInterval)
        ]
    }

    /// Recorded for anyone who asks, and no longer used to switch next and
    /// previous track off: those are skip buttons now ([applyTrackAvailability]).
    func setQueueCapabilities(hasNext: Bool, hasPrevious: Bool) {
        queueHasNext = hasNext
        queueHasPrevious = hasPrevious
        guard commandsRegistered else { return }
        applyTrackAvailability()
    }

    /// The card's identity. [albumTitle] is the collection (a series, a
    /// channel) and falls back to [subtitle], which is what the card showed
    /// before it had one. [artworkKey] names the picture for the cache and the
    /// probes; without one the address itself is the key, and is never
    /// printed. [contentID] and [collectionID] are the item and its series or
    /// channel, stable across relaunches, for the system's own bookkeeping.
    func updateMetadata(
        title: String, subtitle: String, durationSeconds: TimeInterval, artworkURL: String?,
        isLive: Bool = false, albumTitle: String? = nil, artworkKey: String? = nil,
        contentID: String? = nil, collectionID: String? = nil
    ) {
        isLiveStream = isLive
        info[MPMediaItemPropertyTitle] = title
        info[MPMediaItemPropertyArtist] = subtitle
        info[MPMediaItemPropertyAlbumTitle] = nonEmpty(albumTitle) ?? subtitle
        info[MPNowPlayingInfoPropertyIsLiveStream] = isLive
        setOrRemove(MPNowPlayingInfoPropertyExternalContentIdentifier, nonEmpty(contentID))
        setOrRemove(MPNowPlayingInfoCollectionIdentifier, nonEmpty(collectionID))
        if isLive {
            // A live duration is meaningless and a stale one leaves the card
            // drawing a progress bar that never fills.
            info.removeValue(forKey: MPMediaItemPropertyPlaybackDuration)
        } else if durationSeconds > 0 {
            info[MPMediaItemPropertyPlaybackDuration] = durationSeconds
        }
        info[MPNowPlayingInfoPropertyMediaType] = MPNowPlayingInfoMediaType.video.rawValue
        // Apple (MPNowPlayingInfoCenter.h): "if you are playing back content
        // at a normal rate (1.0) but the user is fast-forwarding your content
        // at a rate greater than 1.0, then the default playback rate should
        // be set to 1.0." A scan is exactly that. The viewer's own speed
        // setting (1.25x and so on) is not known here, so a session played at
        // a chosen speed still says 1.0.
        info[MPNowPlayingInfoPropertyDefaultPlaybackRate] = 1.0
        publish()
        applyTransportAvailability()
        loadArtwork(nonEmpty(artworkURL), key: nonEmpty(artworkKey))
        #if os(tvOS)
            let line =
                "MTV-NP meta live=\(isLive) title=\(!title.isEmpty) sub=\(!subtitle.isEmpty) "
                + "album=\(nonEmpty(albumTitle) != nil) content=\(nonEmpty(contentID) ?? "-") "
                + "collection=\(nonEmpty(collectionID) ?? "-") "
                + "art=\(nonEmpty(artworkKey) ?? (nonEmpty(artworkURL) != nil ? "unnamed" : "-")) "
                + "target=\(targetName)"
            if line != lastMetadataProbe {
                lastMetadataProbe = line
                MoonTvLog.probe(line)
            }
        #endif
    }

    /// The card's language options: the player's own Subtitles list (and on
    /// films its Audio list) as `MPNowPlayingInfoLanguageOptionGroup`s, and
    /// what is on now. [payload] is the `languageOptions` map of the
    /// `nowPlaying` card (`NowPlayingLanguageOptions.toMap` in Dart); nil or
    /// no groups takes them off the card and turns both language commands
    /// off. Apple (MPNowPlayingInfoLanguageOption.h): "Only one language
    /// option within a given group may be active at a time."
    func updateLanguageOptions(_ payload: [String: Any]?) {
        let groupMaps = (payload?["groups"] as? [[String: Any]]) ?? []
        let currentIDs = (payload?["current"] as? [String]) ?? []
        var groups: [MPNowPlayingInfoLanguageOptionGroup] = []
        var byID: [String: MPNowPlayingInfoLanguageOption] = [:]
        var counts: [String] = []
        for groupMap in groupMaps {
            let optionMaps = (groupMap["options"] as? [[String: Any]]) ?? []
            let options = optionMaps.compactMap(Self.languageOption(from:))
            guard !options.isEmpty else { continue }
            for option in options {
                if let id = option.identifier { byID[id] = option }
            }
            let defaultOption = (groupMap["default"] as? String).flatMap { id in
                options.first { $0.identifier == id }
            }
            groups.append(
                MPNowPlayingInfoLanguageOptionGroup(
                    languageOptions: options,
                    defaultLanguageOption: defaultOption,
                    allowEmptySelection: (groupMap["allowEmpty"] as? Bool) ?? true))
            counts.append("\((groupMap["kind"] as? String) ?? "?"):\(options.count)")
        }
        let current = currentIDs.compactMap { byID[$0] }
        languageOptionIDs = Set(byID.keys)
        if groups.isEmpty {
            info.removeValue(forKey: MPNowPlayingInfoPropertyAvailableLanguageOptions)
            info.removeValue(forKey: MPNowPlayingInfoPropertyCurrentLanguageOptions)
        } else {
            info[MPNowPlayingInfoPropertyAvailableLanguageOptions] = groups
            info[MPNowPlayingInfoPropertyCurrentLanguageOptions] = current
        }
        if commandsRegistered { applyLanguageAvailability() }
        // Never a card of language options alone: the title is written first
        // by [updateMetadata], and a push that arrives after [clear] waits
        // for the next one.
        if info[MPMediaItemPropertyTitle] != nil { publish() }
        #if os(tvOS)
            let line =
                "MTV-NP lang publish groups=\(counts.isEmpty ? "none" : counts.joined(separator: ","))"
                + " current=\(current.isEmpty ? "-" : current.compactMap(\.identifier).joined(separator: ","))"
                + " target=\(targetName)"
            if line != lastLanguageProbe {
                lastLanguageProbe = line
                MoonTvLog.probe(line)
            }
        #endif
    }

    /// One option from its Dart map (`NowPlayingLanguageOption.toMap`), or
    /// nil without an identifier or a name.
    private static func languageOption(from map: [String: Any]) -> MPNowPlayingInfoLanguageOption? {
        guard let id = map["id"] as? String, !id.isEmpty,
            let name = map["name"] as? String, !name.isEmpty
        else { return nil }
        let type: MPNowPlayingInfoLanguageOptionType =
            (map["kind"] as? String) == "audible" ? .audible : .legible
        let tag = (map["tag"] as? String).flatMap { $0.isEmpty ? nil : $0 } ?? "und"
        let traitNames = (map["traits"] as? [String]) ?? []
        let characteristics = traitNames.compactMap { name in
            languageTraits.first { $0.name == name }?.value
        }
        return MPNowPlayingInfoLanguageOption(
            type: type, languageTag: tag, characteristics: characteristics,
            displayName: name, identifier: id)
    }

    /// Hands a language command to Dart, with a probe line saying exactly
    /// what arrived: which system control sends it, and what it sends for
    /// "turn on captions", Apple does not document.
    private func handleLanguageCommand(
        _ event: MPRemoteCommandEvent, enable: Bool
    ) -> MPRemoteCommandHandlerStatus {
        let action = enable ? "enable" : "disable"
        guard let change = event as? MPChangeLanguageOptionCommandEvent else {
            #if os(tvOS)
                MoonTvLog.probe("MTV-NP lang command \(action) malformed target=\(targetName)")
            #endif
            return .commandFailed
        }
        let option = change.languageOption
        let audible = option.languageOptionType == .audible
        let automatic =
            audible
            ? option.isAutomaticAudibleLanguageOption()
            : option.isAutomaticLegibleLanguageOption()
        let setting = Self.settingName(change.setting)
        let traits = (option.languageOptionCharacteristics ?? []).compactMap { value in
            Self.languageTraits.first { $0.value == value }?.name
        }
        let known = option.identifier.map { languageOptionIDs.contains($0) } ?? false
        #if os(tvOS)
            MoonTvLog.probe(
                "MTV-NP lang command \(action) kind=\(audible ? "audible" : "legible") "
                    + "id=\(option.identifier ?? "-") tag=\(option.languageTag ?? "-") "
                    + "auto=\(automatic ? 1 : 0) setting=\(setting) known=\(known ? 1 : 0) "
                    + "offered=\(languageOptionIDs.count) target=\(targetName)")
        #endif
        guard !languageOptionIDs.isEmpty else { return .noSuchContent }
        var payload: [String: Any] = [
            "action": action,
            "kind": audible ? "audible" : "legible",
            "automatic": automatic,
            "traits": traits,
            "setting": setting,
        ]
        if let id = option.identifier { payload["id"] = id }
        if let tag = option.languageTag { payload["tag"] = tag }
        onLanguageCommand?(payload)
        return .success
    }

    private static func settingName(_ setting: MPChangeLanguageOptionSetting) -> String {
        switch setting {
        case .none: return "none"
        case .nowPlayingItemOnly: return "nowPlayingItemOnly"
        case .permanent: return "permanent"
        @unknown default: return "unknown"
        }
    }

    private func nonEmpty(_ value: String?) -> String? {
        guard let value, !value.isEmpty else { return nil }
        return value
    }

    private func setOrRemove(_ key: String, _ value: String?) {
        if let value {
            info[key] = value
        } else {
            info.removeValue(forKey: key)
        }
    }

    /// Where the card is being written, for the probes.
    private var targetName: String {
        #if os(iOS) || os(tvOS)
            return session != nil ? "session" : "default"
        #else
            return "default"
        #endif
    }

    /// The one place [info] reaches the system.
    private func publish() {
        #if os(iOS) || os(tvOS)
            if session == nil { wroteDefaultCenter = true }
        #else
            wroteDefaultCenter = true
        #endif
        infoCenter.nowPlayingInfo = info
    }

    private func clearDefaultCenterIfWritten() {
        guard wroteDefaultCenter else { return }
        wroteDefaultCenter = false
        MPNowPlayingInfoCenter.default().nowPlayingInfo = nil
    }

    func updatePlaybackState(
        isPlaying: Bool, elapsed: TimeInterval, duration: TimeInterval, rate: Float
    ) {
        guard !info.isEmpty else { return }
        if isLiveStream {
            // Where the playhead sits in wall-clock time is the one position a
            // live stream has, and it is what the card shows in place of a
            // duration.
            if let date = currentPlaybackDate() {
                info[MPNowPlayingInfoPropertyCurrentPlaybackDate] = date
            }
        } else if duration > 0 {
            info[MPMediaItemPropertyPlaybackDuration] = duration
        }
        let published = max(0, elapsed)
        let publishedRateNow = isPlaying ? Double(rate <= 0 ? 1 : rate) : 0
        info[MPNowPlayingInfoPropertyElapsedPlaybackTime] = published
        info[MPNowPlayingInfoPropertyPlaybackRate] = publishedRateNow
        publishedElapsed = published
        publishedRate = publishedRateNow
        publishedAt = CACurrentMediaTime()
        publish()
    }

    /// Called on every position tick. Writes the card again only when the
    /// position has left the line the system is extrapolating along (a seek
    /// landed, a stepped scan moved the picture) or the rate changed (a
    /// real-rate scan, a speed change, a pause the phase did not report).
    /// Never more than twice a second for a drift, so a scan stepping every
    /// half second does not flood the phone.
    func noteProgress(isPlaying: Bool, elapsed: TimeInterval, duration: TimeInterval, rate: Float) {
        guard !info.isEmpty else { return }
        let now = CACurrentMediaTime()
        let rateNow = isPlaying ? Double(rate <= 0 ? 1 : rate) : 0
        let expected = publishedElapsed + publishedRate * (now - publishedAt)
        let drifted = abs(max(0, elapsed) - expected) > 1.5
        let rateChanged = rateNow != publishedRate
        guard rateChanged || (drifted && now - publishedAt >= 0.5) else { return }
        updatePlaybackState(isPlaying: isPlaying, elapsed: elapsed, duration: duration, rate: rate)
    }

    /// The wall-clock time of the current playhead, when the attached player
    /// carries one. HLS live streams do; a progressive file does not.
    private func currentPlaybackDate() -> Date? {
        attachedPlayer?.currentItem?.currentDate()
    }

    /// Takes the card down: the session's center and, when anything was
    /// written there, the default one, so the phone is not left showing a
    /// paused tile for something that has stopped.
    func clear() {
        let hadCard = !info.isEmpty
        info = [:]
        artworkTask?.cancel()
        artworkTask = nil
        artworkWanted = nil
        artworkApplied = nil
        isLiveStream = false
        publishedElapsed = 0
        publishedRate = 0
        lastRequestedRate = nil
        lastMetadataProbe = nil
        languageOptionIDs = []
        lastLanguageProbe = nil
        infoCenter.nowPlayingInfo = nil
        clearDefaultCenterIfWritten()
        if commandsRegistered {
            applyTransportAvailability()
            applyLanguageAvailability()
        }
        #if os(tvOS)
            if hadCard { MoonTvLog.probe("MTV-NP clear target=\(targetName)") }
        #endif
    }

    func teardown() {
        unregisterCommands()
        clear()
        #if os(iOS) || os(tvOS)
            session = nil
        #endif
        attachedPlayer = nil
    }

    private func unregisterCommands() {
        for (command, token) in registeredTargets {
            command.removeTarget(token)
        }
        registeredTargets.removeAll()
        commandsRegistered = false
    }

    private func addTarget(
        _ command: MPRemoteCommand,
        handler: @escaping (MPRemoteCommandEvent) -> MPRemoteCommandHandlerStatus
    ) {
        let token = command.addTarget(handler: handler)
        registeredTargets.append((command, token))
    }

    // MARK: - Artwork

    /// Puts [urlString]'s picture on the card, from the cache or the server,
    /// without ever waiting for it: the card is published at once without a
    /// picture, and the picture joins it when it arrives. A different item's
    /// picture is taken off first, so a slow download never leaves the last
    /// programme's poster on this one.
    ///
    /// Jellyfin serves Primary, Thumb and Backdrop images without
    /// credentials (measured on this household's server 2026-09-24: 200 with
    /// no token for an episode still, a series poster and a channel logo), so
    /// no Authorization header is sent and no token is ever near this code.
    private func loadArtwork(_ urlString: String?, key: String?) {
        guard let urlString, let url = URL(string: urlString) else {
            artworkTask?.cancel()
            artworkTask = nil
            artworkWanted = nil
            if artworkApplied != nil {
                artworkApplied = nil
                info.removeValue(forKey: MPMediaItemPropertyArtwork)
                publish()
                #if os(tvOS)
                    MoonTvLog.probe("MTV-NP art cleared reason=none-sent")
                #endif
            }
            return
        }
        let cacheKey = key ?? urlString
        // The probes name the picture by the Dart side's key; an address can
        // carry a token (Emby puts api_key in the query) and is never printed.
        let label = key ?? "unnamed"
        if cacheKey == artworkApplied { return }
        if cacheKey == artworkWanted, artworkTask != nil { return }
        artworkWanted = cacheKey
        artworkTask?.cancel()
        artworkTask = nil
        if artworkApplied != nil {
            artworkApplied = nil
            info.removeValue(forKey: MPMediaItemPropertyArtwork)
            publish()
        }
        if let cached = Self.cachedArtwork(cacheKey) {
            applyArtwork(cached, key: cacheKey)
            #if os(tvOS)
                MoonTvLog.probe(
                    "MTV-NP art applied key=\(label) from=cache "
                        + "px=\(Int(cached.size.width))x\(Int(cached.size.height)) target=\(targetName)")
            #endif
            return
        }
        if let failed = artworkFailedAt[cacheKey],
            Date().timeIntervalSince(failed) < Self.artworkRetryInterval
        {
            return
        }
        let started = CACurrentMediaTime()
        artworkTask = Task { @MainActor [weak self] in
            let result = await Self.fetchArtwork(url)
            guard let self, !Task.isCancelled, self.artworkWanted == cacheKey else { return }
            self.artworkTask = nil
            let ms = Int(((CACurrentMediaTime() - started) * 1000).rounded())
            switch result {
            case .loaded(let image, let bytes):
                self.artworkFailedAt.removeValue(forKey: cacheKey)
                Self.storeArtwork(image, key: cacheKey)
                self.applyArtwork(image, key: cacheKey)
                #if os(tvOS)
                    MoonTvLog.probe(
                        "MTV-NP art applied key=\(label) from=server bytes=\(bytes) "
                            + "px=\(Int(image.size.width))x\(Int(image.size.height)) ms=\(ms) "
                            + "target=\(self.targetName)")
                #endif
            case .failed(let reason):
                self.artworkFailedAt[cacheKey] = Date()
                #if os(tvOS)
                    MoonTvLog.probe("MTV-NP art failed key=\(label) reason=\(reason) ms=\(ms)")
                #endif
            }
        }
    }

    /// The picture for [urlString] as a finished artwork object, for a
    /// caller that publishes through another channel: the engine's own audio
    /// host, which owns the music session (`AetherEngine.setAudioNowPlayingInfo`
    /// asks for "an already-force-decoded, @Sendable-wrapped
    /// MPMediaItemArtwork"). Same cache, same failure memory, same probes as
    /// the video card. [completion] runs on the main actor: at once from the
    /// cache, else when the fetch ends, with nil when there is no picture.
    func cachedArtworkObject(for urlString: String, key: String?) -> MPMediaItemArtwork? {
        guard let cached = Self.cachedArtwork(key ?? urlString) else { return nil }
        return Self.makeArtwork(cached)
    }

    func artworkObject(
        for urlString: String, key: String?,
        completion: @escaping @MainActor (MPMediaItemArtwork?) -> Void
    ) {
        let cacheKey = key ?? urlString
        let label = key ?? "unnamed"
        if let cached = Self.cachedArtwork(cacheKey) {
            completion(Self.makeArtwork(cached))
            return
        }
        guard let url = URL(string: urlString) else {
            completion(nil)
            return
        }
        if let failed = artworkFailedAt[cacheKey],
            Date().timeIntervalSince(failed) < Self.artworkRetryInterval
        {
            completion(nil)
            return
        }
        let started = CACurrentMediaTime()
        Task { @MainActor [weak self] in
            let result = await Self.fetchArtwork(url)
            let ms = Int(((CACurrentMediaTime() - started) * 1000).rounded())
            switch result {
            case .loaded(let image, let bytes):
                self?.artworkFailedAt.removeValue(forKey: cacheKey)
                Self.storeArtwork(image, key: cacheKey)
                #if os(tvOS)
                    MoonTvLog.probe(
                        "MTV-NP art applied key=\(label) from=server bytes=\(bytes) "
                            + "px=\(Int(image.size.width))x\(Int(image.size.height)) ms=\(ms) "
                            + "target=audio")
                #endif
                completion(Self.makeArtwork(image))
            case .failed(let reason):
                self?.artworkFailedAt[cacheKey] = Date()
                #if os(tvOS)
                    MoonTvLog.probe("MTV-NP art failed key=\(label) reason=\(reason) ms=\(ms) target=audio")
                #endif
                completion(nil)
            }
        }
    }

    #if canImport(UIKit)
        private func applyArtwork(_ image: UIImage, key: String) {
            info[MPMediaItemPropertyArtwork] = Self.makeArtwork(image)
            artworkApplied = key
            publish()
        }

        private static func cachedArtwork(_ key: String) -> UIImage? {
            guard let index = artworkCache.firstIndex(where: { $0.key == key }) else { return nil }
            let entry = artworkCache.remove(at: index)
            artworkCache.append(entry)
            return entry.image
        }

        private static func storeArtwork(_ image: UIImage, key: String) {
            artworkCache.removeAll { $0.key == key }
            artworkCache.append((key: key, image: image))
            if artworkCache.count > artworkCacheLimit {
                artworkCache.removeFirst(artworkCache.count - artworkCacheLimit)
            }
        }
    #else
        private func applyArtwork(_ image: NSImage, key: String) {
            info[MPMediaItemPropertyArtwork] = Self.makeArtwork(image)
            artworkApplied = key
            publish()
        }

        private static func cachedArtwork(_ key: String) -> NSImage? {
            guard let index = artworkCache.firstIndex(where: { $0.key == key }) else { return nil }
            let entry = artworkCache.remove(at: index)
            artworkCache.append(entry)
            return entry.image
        }

        private static func storeArtwork(_ image: NSImage, key: String) {
            artworkCache.removeAll { $0.key == key }
            artworkCache.append((key: key, image: image))
            if artworkCache.count > artworkCacheLimit {
                artworkCache.removeFirst(artworkCache.count - artworkCacheLimit)
            }
        }
    #endif

    #if canImport(UIKit)
        private enum ArtworkFetch {
            case loaded(UIImage, bytes: Int)
            case failed(String)
        }
    #else
        private enum ArtworkFetch {
            case loaded(NSImage, bytes: Int)
            case failed(String)
        }
    #endif

    /// Downloads and decodes off the main thread. Nonisolated, so the
    /// network wait and the decode never hold up the player or the remote.
    nonisolated private static func fetchArtwork(_ url: URL) async -> ArtworkFetch {
        let request = URLRequest(
            url: url, cachePolicy: .useProtocolCachePolicy, timeoutInterval: 15)
        let data: Data
        do {
            let (body, response) = try await URLSession.shared.data(for: request)
            if let http = response as? HTTPURLResponse, !(200..<300).contains(http.statusCode) {
                return .failed("http\(http.statusCode)")
            }
            data = body
        } catch let error as URLError {
            return .failed("network\(error.code.rawValue)")
        } catch {
            return .failed("network")
        }
        #if canImport(UIKit)
            guard let decoded = UIImage(data: data) else {
                return .failed("decode bytes=\(data.count)")
            }
            return .loaded(prepared(decoded), bytes: data.count)
        #else
            guard let decoded = NSImage(data: data) else {
                return .failed("decode bytes=\(data.count)")
            }
            return .loaded(decoded, bytes: data.count)
        #endif
    }

    #if canImport(UIKit)
        /// Decoded now, off the main thread, and no larger than
        /// [artworkMaxPixels] a side, so the system never decodes a full
        /// size poster when it asks for the picture.
        nonisolated private static func prepared(_ image: UIImage) -> UIImage {
            let size = image.size
            let longest = max(size.width, size.height)
            guard longest > 0 else { return image }
            if longest > artworkMaxPixels {
                let scale = artworkMaxPixels / longest
                let target = CGSize(
                    width: max(1, (size.width * scale).rounded()),
                    height: max(1, (size.height * scale).rounded()))
                if let thumb = image.preparingThumbnail(of: target) { return thumb }
            }
            return image.preparingForDisplay() ?? image
        }

        /// The artwork object the card carries.
        ///
        /// Built outside the main actor on purpose: MediaPlayer calls the
        /// request handler on its own queue, and a handler that inherits the
        /// main actor's isolation is the one the engine's audio host records
        /// tripping `dispatch_assert_queue_fail` ("a manual-publish design
        /// whose MPMediaItemArtwork closure was non-@Sendable ... when
        /// MediaPlayer requested the bitmap off-actor",
        /// AudioAVPlayerHost.swift).
        ///
        /// Apple, MPMediaItemArtwork init(boundsSize:requestHandler:): "The
        /// request handler returns the image in the newly requested size.
        /// The requested size must be less than the boundsSize parameter."
        /// So a smaller request gets a picture drawn at that size, aspect
        /// kept, and anything else gets the picture as it is.
        nonisolated private static func makeArtwork(_ image: UIImage) -> MPMediaItemArtwork {
            let bounds = image.size
            return MPMediaItemArtwork(boundsSize: bounds) { @Sendable requested in
                guard requested.width > 0, requested.height > 0,
                    requested.width < bounds.width || requested.height < bounds.height
                else { return image }
                let scale = min(requested.width / bounds.width, requested.height / bounds.height)
                let size = CGSize(
                    width: max(1, (bounds.width * scale).rounded()),
                    height: max(1, (bounds.height * scale).rounded()))
                let format = UIGraphicsImageRendererFormat()
                format.scale = 1
                return UIGraphicsImageRenderer(size: size, format: format).image { _ in
                    image.draw(in: CGRect(origin: .zero, size: size))
                }
            }
        }
    #else
        nonisolated private static func makeArtwork(_ image: NSImage) -> MPMediaItemArtwork {
            MPMediaItemArtwork(boundsSize: image.size) { @Sendable _ in image }
        }
    #endif
}
