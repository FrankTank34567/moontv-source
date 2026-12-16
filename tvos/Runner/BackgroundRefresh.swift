import BackgroundTasks
import Flutter
import Foundation
import UIKit

/// Background app refresh: lets tvOS wake Moon TV now and then, while it is
/// not on screen, to bring the Top Shelf rows and the number on the icon up
/// to date.
///
/// Why. The Top Shelf is only ever as fresh as the last time the app wrote it
/// (TopShelfChannel, lib/data/services/topshelf_service.dart). Entries expire,
/// so the shelf never shows something that has gone, but nothing NEW appears
/// on it until the app is opened: a recording that finished overnight is not
/// on the shelf in the morning. `BGAppRefreshTask` is the one door tvOS offers
/// for that (`BGTaskRequest.h`, tvOS 13).
///
/// How. The work is Dart's, not native's: Dart already knows how to sign in,
/// load the home rows and build the shelf, and a second native copy of that
/// would drift. So the task asks Dart over `moonfin/appletv_background`
/// (`refresh`), waits for the answer inside the system's time limit, and
/// reports success or failure to tvOS. The shelf's file format and the Top
/// Shelf extension are untouched.
///
/// LIMITS, stated rather than hidden:
///  * tvOS decides when, and whether, the task runs. Apple gives no schedule;
///    `earliestBeginDate` is a floor, not a promise. Whether it runs while the
///    Apple TV is asleep is not documented and not measured.
///  * If tvOS has ended the process, a background launch may not bring up the
///    scene, and then there is no Flutter to ask. The task then finishes as
///    failed after [dartWait], and the probe line says `no-dart`.
///
/// ZERO TRACKING. The only network traffic this causes is the app's ordinary
/// requests to the household's own server. Nothing about the task itself
/// leaves the box.
@MainActor
final class BackgroundRefresh: NSObject {
    /// Must match `BGTaskSchedulerPermittedIdentifiers` in Info.plist and
    /// `BackgroundRefreshWire.taskIdentifier` in Dart (drift test:
    /// test/data/services/background_refresh_protocol_drift_test.dart).
    static let taskIdentifier = "com.moontv.app.refresh"

    enum Wire {
        static let channel = "moonfin/appletv_background"
        static let ready = "ready"
        static let refresh = "refresh"
        static let shelf = "shelf"
        static let badge = "badge"
    }

    /// The soonest tvOS is asked to run the next refresh. A floor only.
    /// DEFAULT AWAITING THE OWNER: half an hour, so an "On Now" row is never more
    /// than about one programme stale if tvOS honours it.
    static let interval: TimeInterval = 30 * 60

    /// How long a task waits for Dart to say it is listening before giving up.
    static let dartWait: TimeInterval = 10

    static let shared = BackgroundRefresh()

    private var channel: FlutterMethodChannel?
    private var dartReady = false
    private var readyWaiters: [CheckedContinuation<Bool, Never>] = []

    /// The task being run, so a reply and an expiry cannot both complete it.
    private var current: BGAppRefreshTask?
    private var currentStartedAt: Date?

    private var backgroundObserver: NSObjectProtocol?

    // MARK: - Launch

    /// Registers the task's launch handler. Apple: "Registration of all launch
    /// handlers must be complete before the end of
    /// applicationDidFinishLaunching", and "The system kills the app on the
    /// second registration of the same task identifier". So: once, from
    /// `AppDelegate.application(_:didFinishLaunchingWithOptions:)`, and from
    /// nowhere else.
    private static var registered = false

    static func registerLaunchHandler() {
        guard !registered else { return }
        registered = true
        let ok = BGTaskScheduler.shared.register(
            forTaskWithIdentifier: taskIdentifier, using: DispatchQueue.main
        ) { task in
            // `using: .main`, so this runs on the main queue.
            MainActor.assumeIsolated {
                guard let refresh = task as? BGAppRefreshTask else {
                    task.setTaskCompleted(success: false)
                    return
                }
                BackgroundRefresh.shared.run(refresh)
            }
        }
        // False means the identifier is missing from Info.plist.
        MoonTvLog.probe("MTV-BG registered=\(ok) id=\(taskIdentifier)")
    }

    // MARK: - Flutter

    /// Called from `AppDelegate.attachFlutter`, once Flutter exists.
    func attach(messenger: FlutterBinaryMessenger) {
        let channel = FlutterMethodChannel(name: Wire.channel, binaryMessenger: messenger)
        self.channel = channel
        dartReady = false
        channel.setMethodCallHandler { [weak self] call, result in
            Task { @MainActor in
                guard let self else {
                    result(nil)
                    return
                }
                switch call.method {
                case Wire.ready:
                    self.markDartReady()
                    result(nil)
                default:
                    result(FlutterMethodNotImplemented)
                }
            }
        }
        if backgroundObserver == nil {
            // Every time the viewer leaves, ask for the next refresh. A
            // pending request is replaced, never duplicated ("Submitting a
            // task request for an unexecuted task that's already in the queue
            // replaces the previous task request").
            backgroundObserver = NotificationCenter.default.addObserver(
                forName: UIApplication.didEnterBackgroundNotification,
                object: nil, queue: .main
            ) { _ in
                MainActor.assumeIsolated { BackgroundRefresh.shared.schedule(reason: "background") }
            }
        }
        schedule(reason: "launch")
    }

    private func markDartReady() {
        dartReady = true
        let waiters = readyWaiters
        readyWaiters.removeAll()
        for waiter in waiters { waiter.resume(returning: true) }
    }

    /// True once Dart is listening, or false after [dartWait].
    private func waitForDart() async -> Bool {
        if dartReady { return true }
        return await withCheckedContinuation { continuation in
            readyWaiters.append(continuation)
            DispatchQueue.main.asyncAfter(deadline: .now() + Self.dartWait) { [weak self] in
                MainActor.assumeIsolated {
                    guard let self else { return }
                    // Resume whoever is still waiting, with false.
                    let waiters = self.readyWaiters
                    self.readyWaiters.removeAll()
                    for waiter in waiters { waiter.resume(returning: false) }
                }
            }
        }
    }

    // MARK: - Scheduling

    /// Never ask for a refresh sooner than this, however close a followed
    /// team's game is.
    static let soonestTeamGameRefresh: TimeInterval = 60

    /// The floor for the next refresh: the usual [interval], or sooner when
    /// a followed team's game comes onto the Top Shelf, starts, or leaves it
    /// before then. The app writes those moments with the shelf
    /// (`changesAt`, lib/data/services/topshelf_service.dart). A refresh then
    /// rewrites the shelf, and the rewrite tells tvOS to ask the extension
    /// again, which chooses by the clock. Still only a floor: tvOS decides.
    static func earliestBegin(now: Date = Date()) -> Date {
        let usual = now.addingTimeInterval(interval)
        guard let url = TopShelfChannel.cacheFileURL,
            let data = try? Data(contentsOf: url),
            let payload = (try? JSONSerialization.jsonObject(with: data)) as? [String: Any],
            let changes = payload["changesAt"] as? [NSNumber]
        else { return usual }
        let floor = now.timeIntervalSince1970 + soonestTeamGameRefresh
        let next = changes.map(\.doubleValue).filter { $0 >= floor }.min()
        guard let next, next < usual.timeIntervalSince1970 else { return usual }
        return Date(timeIntervalSince1970: next)
    }

    func schedule(reason: String) {
        let request = BGAppRefreshTaskRequest(identifier: Self.taskIdentifier)
        let earliest = Self.earliestBegin()
        request.earliestBeginDate = earliest
        let seconds = Int(earliest.timeIntervalSinceNow.rounded())
        if #available(tvOS 27.0, *) {
            // The 27 SDK deprecates submit(_:) for this, and says "Do not call
            // this method from the main thread", hence the detached task. The
            // Swift name is the header's own NS_SWIFT_ASYNC_NAME.
            Task.detached(priority: .utility) {
                do {
                    try await BGTaskScheduler.shared.submitTaskRequest(request)
                    MoonTvLog.probe(
                        "MTV-BG scheduled reason=\(reason) earliest=+\(seconds)s error=-")
                } catch {
                    MoonTvLog.probe(
                        "MTV-BG scheduled reason=\(reason) earliest=+\(seconds)s "
                            + "error=\(BackgroundRefresh.describe(error))")
                }
            }
        } else {
            do {
                try BGTaskScheduler.shared.submit(request)
                MoonTvLog.probe(
                    "MTV-BG scheduled reason=\(reason) earliest=+\(seconds)s error=-")
            } catch {
                MoonTvLog.probe(
                    "MTV-BG scheduled reason=\(reason) earliest=+\(seconds)s "
                        + "error=\(Self.describe(error))")
            }
        }
    }

    // MARK: - Running

    private func run(_ task: BGAppRefreshTask) {
        if let previous = current {
            // tvOS allows one refresh request at a time, so this should not
            // happen; if it does, the older one is finished, not leaked.
            finish(previous, success: false, reason: "superseded", reply: nil)
        }
        current = task
        currentStartedAt = Date()
        MoonTvLog.probe(
            "MTV-BG run start appState=\(UIApplication.shared.applicationState.rawValue) "
                + "dartReady=\(dartReady)")
        task.expirationHandler = { [weak task] in
            Task { @MainActor in
                guard let task else { return }
                BackgroundRefresh.shared.finish(
                    task, success: false, reason: "expired", reply: nil)
            }
        }
        // The next one, whatever happens to this one.
        schedule(reason: "run")
        Task { @MainActor in
            guard await self.waitForDart(), let channel = self.channel else {
                self.finish(task, success: false, reason: "no-dart", reply: nil)
                return
            }
            channel.invokeMethod(Wire.refresh, arguments: nil) { [weak self] reply in
                Task { @MainActor in
                    let map = reply as? [String: Any]
                    let shelf = (map?[Wire.shelf] as? Bool) == true
                    let badge = (map?[Wire.badge] as? NSNumber)?.intValue ?? -1
                    // Success means the task did its job: the shelf was
                    // rewritten or the number was set. tvOS uses this to
                    // judge the app, so a run that did nothing says so.
                    self?.finish(
                        task, success: shelf || badge >= 0, reason: "replied", reply: map)
                }
            }
        }
    }

    private func finish(
        _ task: BGAppRefreshTask, success: Bool, reason: String, reply: [String: Any]?
    ) {
        guard current === task else { return }
        current = nil
        let ms = currentStartedAt.map { Int(Date().timeIntervalSince($0) * 1000) } ?? -1
        currentStartedAt = nil
        let shelf = reply?[Wire.shelf].map { "\($0)" } ?? "-"
        let badge = reply?[Wire.badge].map { "\($0)" } ?? "-"
        MoonTvLog.probe(
            "MTV-BG run end success=\(success) reason=\(reason) shelf=\(shelf) "
                + "badge=\(badge) ms=\(ms)")
        task.setTaskCompleted(success: success)
    }

    nonisolated private static func describe(_ error: Error?) -> String {
        guard let error else { return "-" }
        let ns = error as NSError
        return "\(ns.domain):\(ns.code)"
    }
}
