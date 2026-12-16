import AVFoundation
import AetherEngine
import Combine
import Foundation
import UIKit

/// The one owner of `AVAudioSession` configuration on the Apple TV.
///
/// Before this type existed five places wrote the shared session's category
/// (AppDelegate at launch, the player wrapper on every `load()`, the audio
/// capability probe on every new route, voice search on borrow and return,
/// and the engine itself from a detached task at init), and two of them
/// declared opposite route-sharing policies. Whichever ran last won, and
/// which one that was depended on a race between a detached task and a
/// main-thread call (best-practices audit 2026-10-11, B-1; also B-2 and B-5).
///
/// Now every `setCategory`, `setActive` and output-channel negotiation on the
/// tvOS side goes through here (a Dart test reads the Swift sources and fails
/// if one appears anywhere else), the engine is told at launch that the host
/// owns the session (`AetherEngine.audioSessionOwnership = .host`, so it never
/// writes the category), and the XPC round trips that `setCategory` /
/// `setActive` are run on one serial queue off the main thread, never from
/// the route-change notification's posting thread.
///
/// WHAT IS KEPT, deliberately, so the television behaves as it did before
/// this type: the category `.playback` with mode `.moviePlayback`; no
/// route-sharing policy beyond `.default` (the host's writers never set one,
/// and the last writer before playback was always the wrapper, so
/// `.default` is what the session has run with; AppleTvAudioChannel's
/// comment records the AirPlay "<unknown>" pop-up seen with `.longFormAudio`);
/// `setSupportsMultichannelContent(true)`, which the engine used to declare
/// and the host now declares; activation when a playback starts; and
/// negotiation of the output channel count once per route.
///
/// NEEDS A LOOK ON THE TV: the engine's own declaration carried
/// `.longFormAudio` on tvOS "for HDMI route negotiation (#24)". Whether a
/// 5.1 HDMI route still negotiates its channel count with `.default` plus
/// `setSupportsMultichannelContent(true)` could not be checked here. The
/// policy is the single constant `routeSharingPolicy` below; the profile
/// build's `MTV-PIP` probe line already prints the live policy.
final class MoonTvAudioSession: @unchecked Sendable {
    static let shared = MoonTvAudioSession()

    /// The one place the app's route-sharing policy is written.
    static let routeSharingPolicy: AVAudioSession.RouteSharingPolicy = .default
    static let category: AVAudioSession.Category = .playback
    static let mode: AVAudioSession.Mode = .moviePlayback

    /// Serial: every XPC call to mediaserverd happens here, one at a time,
    /// off the main thread (the engine's #114 note measured `setCategory` on
    /// main as a hang risk while a route is live).
    private let queue = DispatchQueue(label: "moontv.audiosession", qos: .userInitiated)
    private let lock = NSLock()
    private var activatedForPlayback = false
    private var negotiatedRoute: String?
    private var negotiating = false
    private var recordingBorrowed = false

    private init() {}

    // MARK: - Ownership

    /// Called once at launch, before the first `AetherEngine()` anywhere in
    /// the process (the player wrapper, the preview channel and the second
    /// picture all create engines lazily, after `attachFlutter`). Tells the
    /// engine the host owns the session and declares the category.
    func claimOwnership() {
        AetherEngine.audioSessionOwnership = .host
        declareCategory()
    }

    // MARK: - Category

    /// Declares the app's category, mode, policy and multichannel support.
    /// Idempotent and cheap to repeat; does not activate.
    func declareCategory(completion: (@Sendable () -> Void)? = nil) {
        queue.async { [self] in
            declareCategoryOnQueue()
            completion?()
        }
    }

    /// On `queue` only.
    private func declareCategoryOnQueue() {
        let session = AVAudioSession.sharedInstance()
        do {
            try session.setCategory(Self.category, mode: Self.mode, policy: Self.routeSharingPolicy)
            try session.setSupportsMultichannelContent(true)
        } catch {
            // Non-fatal: the system default stays, which is what shipped
            // before any of this app's writers existed.
            MoonTvLog.probe("MTV-AUDIO-SESSION declare failed: \(error)")
        }
    }

    // MARK: - Playback

    /// A playback is starting: the category is re-asserted (voice search may
    /// have borrowed the session since the last one) and the session is
    /// activated. Off main; the engine's AVPlayer host activates as well, so
    /// nothing waits on this.
    func activateForPlayback() {
        queue.async { [self] in
            lock.lock()
            let already = activatedForPlayback
            activatedForPlayback = true
            lock.unlock()
            if already { return }
            declareCategoryOnQueue()
            do {
                try AVAudioSession.sharedInstance().setActive(true)
            } catch {
                MoonTvLog.probe("MTV-AUDIO-SESSION activate failed: \(error)")
            }
        }
    }

    /// Playback has been torn down for good. The release itself is done by
    /// the engine on its final teardown (`deactivatesAudioSessionOnStop`, set
    /// where the shared engine is created), off main and once every render
    /// path has quiesced; this only forgets that we activated, so the next
    /// playback activates again. The wrapper used to call `setActive(false)`
    /// inline on the main actor here as well, half a second on an Atmos route
    /// and a second deactivation per dismiss (B-5).
    func playbackEnded() {
        lock.lock()
        activatedForPlayback = false
        lock.unlock()
    }

    // MARK: - Output channels

    /// The output channel count, negotiating it ONCE per distinct route.
    ///
    /// Carried over from AppleTvAudioChannel.resolvedMaxOutputChannels, whose
    /// comment tells the story of the feedback loop this guards against (the
    /// 2026-09-19 crackle and AirPlay pop-up). The negotiation is still an
    /// activation, because before the session is active
    /// `maximumOutputNumberOfChannels` reports 2 even on a 5.1 HDMI route and
    /// reporting 2 would silently downmix a household's surround. What
    /// changed: it runs on this type's serial queue (the caller blocks, but
    /// never on main from the route-change notification; see
    /// `AppleTvAudioChannel`), and the per-route memory is instance state
    /// under a lock rather than two unsynchronised statics (B-2).
    func negotiatedMaxOutputChannels() -> Int {
        dispatchPrecondition(condition: .notOnQueue(queue))
        return queue.sync { negotiateOnQueue() }
    }

    /// True while this type is itself changing the session, so the route
    /// change that causes is not mistaken for the viewer plugging something in.
    var isNegotiating: Bool {
        lock.lock()
        defer { lock.unlock() }
        return negotiating
    }

    private static func routeSignature(_ session: AVAudioSession) -> String {
        session.currentRoute.outputs
            .map { "\($0.portType.rawValue):\($0.portName):\($0.channels?.count ?? 0)" }
            .joined(separator: "|")
    }

    /// On `queue` only.
    private func negotiateOnQueue() -> Int {
        let session = AVAudioSession.sharedInstance()
        let current = session.maximumOutputNumberOfChannels
        if current > 2 { return current }
        let signature = Self.routeSignature(session)
        lock.lock()
        if negotiatedRoute == signature {
            lock.unlock()
            return current
        }
        negotiatedRoute = signature
        negotiating = true
        lock.unlock()
        defer {
            lock.lock()
            negotiating = false
            lock.unlock()
        }
        do {
            declareCategoryOnQueue()
            try session.setActive(true)
            let negotiated = session.maximumOutputNumberOfChannels
            if negotiated > 2 {
                try? session.setPreferredOutputNumberOfChannels(negotiated)
            }
            // Record the route as it is AFTER activation too, so the route
            // change our own setActive just caused is recognised as ours.
            lock.lock()
            negotiatedRoute = Self.routeSignature(session)
            lock.unlock()
            return negotiated
        } catch {
            return current
        }
    }

    // MARK: - Voice search

    /// Voice search borrows the session for its microphone: `.playAndRecord`,
    /// `.measurement`, active. Synchronous on the serial queue because the
    /// capture that follows needs the session in that state.
    func borrowForRecording() throws {
        dispatchPrecondition(condition: .notOnQueue(queue))
        try queue.sync {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.playAndRecord, mode: .measurement)
            try session.setActive(true)
            lock.lock()
            recordingBorrowed = true
            lock.unlock()
        }
    }

    /// Hands the session back: the app's own category again, rather than
    /// "whatever was there", because the app's category IS what was there
    /// (there is one declaration now). Nothing is deactivated: the player may
    /// be using the session, and finishing a search used to deactivate it
    /// under the player (the note in OnDeviceVoiceSearch records that fault).
    func restoreAfterRecording() {
        lock.lock()
        let borrowed = recordingBorrowed
        recordingBorrowed = false
        lock.unlock()
        guard borrowed else { return }
        declareCategory()
    }
}

/// No sound from Moon TV while it is not on the television, except music and
/// audiobooks (the owner, 2026-12-01 00:40 local time, the A12 Apple TV: "Something is
/// waking the A12 tv, and it's playing noaa radio on the Apple TV home
/// page moon tv isn't even up. I had just turned it off").
///
/// WHAT HAPPENED. Jellyfin's log that night: the radio re-opened every
/// ~18.5 s from 23:39 local time (the engine's first-frame watchdog asking for a
/// live source reset, and the manager re-resolving every time; bounded since,
/// `PlaybackManager.liveSourceResetBudget`), went quiet at 00:27 when the owner
/// turned the television off, and at 00:40:36 the app was running again and
/// tuned 1.2 with Moon TV not on screen. Nothing on the native side stopped
/// that: the Dart side's pause on the way out reaches the engine only when
/// Dart runs, the live host's reopens and the manager's re-resolves started
/// sessions behind the Home Screen, and on tvOS the engine's interruption
/// auto-resume has no background check (`backgroundSafe` is `true` there).
/// A source with no video track at all goes further still: the engine plays
/// it on its audio path, the one music uses, which `backgroundAction` leaves
/// running (`.doNothing` for an audio backend). (1.2 itself carries a video
/// track: a still card, 1080p at 10 fps, from the alerts container's encoder.)
///
/// THE RULES, enforced here in native code so they hold whether or not Dart
/// runs first:
///  1. The app leaves the screen (another app, the Home Screen, the Apple TV
///     asleep): every watched engine that is not music or an audiobook, and is
///     not in a Picture in Picture window, is paused at once. `pause()` also
///     disarms the engine's resume-after-interruption.
///  2. An audio-session interruption that the app is away for (it began
///     while the app was in the background, the app left while it lasted, or
///     the app is in the background when it ends; the Apple TV going to sleep
///     is all three): every watched engine is paused, music included, at its
///     beginning and again at its end, before the engine's own resume runs,
///     so nothing comes back by itself. Only the viewer's own Play starts it
///     again. An interruption the app is on screen for from beginning to end
///     (Siri over a show) is left to the engine's own resume, as it always
///     was, for a programme and music alike (review of 02500f4b0).
///  3. Anything that starts a non-music engine playing while the app is in
///     the background (a reopen, a late load, an auto-resume, a remote Play
///     routed to the app that last held Now Playing) is paused the moment the
///     engine says playing.
///  4. A remote Play for a non-music session is refused while the app is in
///     the background (`mayPlay`).
///
/// Music and audiobooks keep playing behind the Home Screen as they always
/// have (the background audio mode exists for them); Dart asks for them with
/// `mediaType: audio`, which the player wrapper records as its audio-only
/// session. A live channel is never that, sound-only or not: Jellyfin lists
/// 1.2 as a `TvChannel` with `MediaType: Video`.
@MainActor
final class BackgroundSoundGuard {
    static let shared = BackgroundSoundGuard()

    private struct Watched {
        weak var engine: AetherEngine?
        let tag: String
        let keepsPlayingInBackground: @MainActor () -> Bool
        let stateSink: AnyCancellable
    }

    private var watched: [ObjectIdentifier: Watched] = [:]
    private var observers: [NSObjectProtocol] = []
    private var started = false

    /// Between an interruption's BEGAN and its ENDED: when it began. An ENDED
    /// the system never sends must not leave it standing (review of
    /// 2a742051f: the next trip to the Home Screen would pause music), so it
    /// also ends on the app coming back to the front having never left, on
    /// the viewer's own Play ([viewerPlayed]), and after
    /// [interruptionLimit].
    private var interruptedSince: Date?
    /// The app has been away at some point of the interruption in progress.
    private var interruptedWhileAway = false

    /// The longest an interruption is taken to last without its ENDED.
    nonisolated static let interruptionLimit: TimeInterval = 10 * 60

    /// Whether an interruption that began at `since` still counts at `now`.
    nonisolated static func interruptionStands(since: Date?, now: Date) -> Bool {
        guard let since else { return false }
        return now.timeIntervalSince(since) < interruptionLimit
    }

    private var interrupted: Bool {
        Self.interruptionStands(since: interruptedSince, now: Date())
    }

    private func clearInterruption(_ why: String) {
        guard interruptedSince != nil else { return }
        interruptedSince = nil
        interruptedWhileAway = false
        MoonTvLog.probe("MTV-BGSOUND interruption cleared: \(why)")
    }

    /// The viewer pressed Play: whatever interruption was standing is over.
    func viewerPlayed() {
        clearInterruption("the viewer's Play")
    }

    private init() {}

    // MARK: - Policy (pure)

    /// Whether an engine must be silenced: the app is in the background, the
    /// session is not music or an audiobook, and no Picture in Picture window
    /// is showing it.
    nonisolated static func silences(
        appInBackground: Bool,
        keepsPlayingInBackground: Bool,
        pictureInPicture: Bool
    ) -> Bool {
        appInBackground && !keepsPlayingInBackground && !pictureInPicture
    }

    /// Whether an interruption's end may be left to the engine's own resume:
    /// only one the app was on screen for from its beginning to its end.
    nonisolated static func interruptionEndResumes(
        awayDuringInterruption: Bool, awayAtEnd: Bool
    ) -> Bool {
        !awayDuringInterruption && !awayAtEnd
    }

    /// Whether a remote Play (Siri Remote, a CEC remote, Control Center) may
    /// start this session now.
    func mayPlay(keepsPlayingInBackground: Bool, pictureInPicture: Bool) -> Bool {
        !Self.silences(
            appInBackground: Self.appInBackground,
            keepsPlayingInBackground: keepsPlayingInBackground,
            pictureInPicture: pictureInPicture)
    }

    private static var appInBackground: Bool {
        UIApplication.shared.applicationState == .background
    }

    // MARK: - Start

    /// Once, at launch (AppDelegate, beside `claimOwnership`).
    func start() {
        guard !started else { return }
        started = true
        let center = NotificationCenter.default
        observers.append(center.addObserver(
            forName: UIApplication.didEnterBackgroundNotification,
            object: nil, queue: .main
        ) { _ in
            MainActor.assumeIsolated {
                BackgroundSoundGuard.shared.silenceForBackground()
            }
        })
        // Back in front from an interruption the app never left for (Siri
        // over a show): it is over, whether or not its ENDED comes. One the
        // app left for (sleep) stands until its ENDED, which pauses.
        observers.append(center.addObserver(
            forName: UIApplication.didBecomeActiveNotification,
            object: nil, queue: .main
        ) { _ in
            MainActor.assumeIsolated {
                BackgroundSoundGuard.shared.becameActive()
            }
        })
        // Mirrors the engine's own pair (AetherEngine.setupLifecycleObservers):
        // on 27 a system-sourced deactivation is the BEGAN and a resumption
        // recommendation the ENDED; before 27 the interruption notification's
        // two types. The app's own deactivation (source .app) is not an
        // interruption. These run synchronously on the main queue, and the
        // engine acts on the same notifications in a Task it schedules, so a
        // pause made here always lands before the engine's resume decision.
        if #available(tvOS 27.0, *) {
            observers.append(center.addObserver(
                forName: AVAudioSession.didBecomeInactiveNotification,
                object: AVAudioSession.sharedInstance(), queue: .main
            ) { note in
                let context = note.userInfo?[AVAudioSession.deactivationContextKey]
                    as? AVAudioSession.DeactivationContext
                guard context?.source == .system else { return }
                MainActor.assumeIsolated {
                    BackgroundSoundGuard.shared.interruptionBegan()
                }
            })
            observers.append(center.addObserver(
                forName: AVAudioSession.resumptionRecommendationNotification,
                object: AVAudioSession.sharedInstance(), queue: .main
            ) { _ in
                MainActor.assumeIsolated {
                    BackgroundSoundGuard.shared.interruptionEnded()
                }
            })
        } else {
            observers.append(center.addObserver(
                forName: AVAudioSession.interruptionNotification,
                object: AVAudioSession.sharedInstance(), queue: .main
            ) { note in
                let type = (note.userInfo?[AVAudioSessionInterruptionTypeKey] as? UInt)
                    .flatMap(AVAudioSession.InterruptionType.init(rawValue:))
                MainActor.assumeIsolated {
                    switch type {
                    case .began?: BackgroundSoundGuard.shared.interruptionBegan()
                    case .ended?: BackgroundSoundGuard.shared.interruptionEnded()
                    default: break
                    }
                }
            })
        }
    }

    // MARK: - Watching

    /// Watches `engine` from now on (again, with the new closure, when it was
    /// watched already). `keepsPlayingInBackground` answers whether the
    /// session it plays is music or an audiobook at the time of asking.
    func watch(
        _ engine: AetherEngine,
        tag: String,
        keepsPlayingInBackground: @escaping @MainActor () -> Bool
    ) {
        let key = ObjectIdentifier(engine)
        // @Published fires before the value is written: read the state after
        // the hop to the main queue.
        let sink = engine.$state
            .receive(on: DispatchQueue.main)
            .sink { [weak engine] _ in
                guard let engine else { return }
                BackgroundSoundGuard.shared.engineStateChanged(engine)
            }
        watched[key] = Watched(
            engine: engine, tag: tag,
            keepsPlayingInBackground: keepsPlayingInBackground,
            stateSink: sink)
        prune()
    }

    func unwatch(_ engine: AetherEngine) {
        watched[ObjectIdentifier(engine)] = nil
    }

    private func prune() {
        watched = watched.filter { $0.value.engine != nil }
    }

    // MARK: - The rules

    private func silenceForBackground() {
        prune()
        // Leaving during an interruption (the Apple TV going to sleep): it is
        // an away one now, music included.
        if interrupted {
            interruptedWhileAway = true
            silenceAll(why: "left during an interruption")
            return
        }
        for entry in watched.values {
            guard let engine = entry.engine else { continue }
            guard Self.silences(
                appInBackground: true,
                keepsPlayingInBackground: entry.keepsPlayingInBackground(),
                pictureInPicture: engine.pictureInPictureActive)
            else { continue }
            pause(engine, tag: entry.tag, why: "background")
        }
    }

    private func becameActive() {
        guard interruptedSince != nil else { return }
        if !interrupted {
            clearInterruption("no ENDED within the limit")
        } else if !interruptedWhileAway {
            clearInterruption("back in front, never away")
        }
    }

    private func interruptionBegan() {
        interruptedSince = Date()
        interruptedWhileAway = Self.appInBackground
        // On screen (Siri over a show): the engine arms its own resume.
        guard interruptedWhileAway else { return }
        silenceAll(why: "interruption while away")
    }

    private func interruptionEnded() {
        let awayDuring = interrupted && interruptedWhileAway
        interruptedSince = nil
        interruptedWhileAway = false
        if Self.interruptionEndResumes(
            awayDuringInterruption: awayDuring, awayAtEnd: Self.appInBackground)
        {
            return
        }
        // Before the engine's resume runs (its Task comes after this):
        // pause() disarms it, music included.
        silenceAll(why: "interruption ended, the app away")
    }

    /// Every watched engine but one in a Picture in Picture window, music
    /// included.
    private func silenceAll(why: String) {
        prune()
        for entry in watched.values {
            guard let engine = entry.engine, !engine.pictureInPictureActive else {
                continue
            }
            pause(engine, tag: entry.tag, why: why)
        }
    }

    private func engineStateChanged(_ engine: AetherEngine) {
        guard engine.state == .playing, Self.appInBackground,
            let entry = watched[ObjectIdentifier(engine)]
        else { return }
        guard Self.silences(
            appInBackground: true,
            keepsPlayingInBackground: entry.keepsPlayingInBackground(),
            pictureInPicture: engine.pictureInPictureActive)
        else { return }
        pause(engine, tag: entry.tag, why: "started-in-background")
    }

    /// `pause()` on any state is safe: it disarms the engine's
    /// resume-after-interruption and pauses whatever host is active.
    private func pause(_ engine: AetherEngine, tag: String, why: String) {
        let was = engine.state
        engine.pause()
        if was == .playing || was == .loading {
            MoonTvLog.probe("MTV-BGSOUND paused pic=\(tag) why=\(why) was=\(was)")
        }
    }
}
