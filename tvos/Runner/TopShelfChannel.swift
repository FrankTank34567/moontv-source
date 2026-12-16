import Flutter
import Foundation
import TVServices
import UIKit

@MainActor
final class TopShelfChannel: NSObject {
    private let channel: FlutterMethodChannel
    /// A link Dart has not yet been given: held until Dart asks
    /// (`getInitialDeepLink`), however the link arrived.
    private var pendingDeepLink: String?
    /// Whether Dart has asked, which is also when its `onDeepLink` handler
    /// is listening (`TopShelfService.listenForShelfLinks` sets the handler
    /// first, then asks).
    private var dartListening = false

    private static let appGroupIdentifier = "group.com.moontv.app"
    private static let cacheFileName = "topshelf_cache.json"

    init(messenger: FlutterBinaryMessenger) {
        channel = FlutterMethodChannel(
            name: "moonfin/appletv_topshelf", binaryMessenger: messenger)
        super.init()
        channel.setMethodCallHandler { [weak self] call, result in
            self?.handle(call, result: result)
        }
    }

    /// Also read by `BackgroundRefresh.schedule`, for the moments the shelf's
    /// live sports change (`changesAt`).
    static var cacheFileURL: URL? {
        guard
            let container = FileManager.default.containerURL(
                forSecurityApplicationGroupIdentifier: appGroupIdentifier)
        else { return nil }
        let dir = container.appendingPathComponent("Library/Caches", isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir.appendingPathComponent(cacheFileName)
    }

    /// Where the app-drawn matchup pictures live (`topshelf_art.dart`); the
    /// extension reads them by file name (`TopShelfShared.artFileURL`).
    static var artDirectoryURL: URL? {
        guard
            let container = FileManager.default.containerURL(
                forSecurityApplicationGroupIdentifier: appGroupIdentifier)
        else { return nil }
        let dir = container.appendingPathComponent("Library/Caches/topshelf_art", isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }

    /// A bare picture file name the app may write: "m<hex>.png".
    static func isArtFileName(_ name: String) -> Bool {
        guard name.hasPrefix("m"), name.hasSuffix(".png"), name.count <= 64 else { return false }
        return name.dropFirst().dropLast(4).allSatisfy { $0.isHexDigit }
    }

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "writeCache":
            let args = call.arguments as? [String: Any] ?? [:]
            let sections = args["sections"] as? [[String: Any]] ?? []
            writeCache(sections: sections, args: args)
            result(nil)
        case "clearCache":
            if let url = Self.cacheFileURL {
                try? FileManager.default.removeItem(at: url)
            }
            notifyChanged()
            result(nil)
        case "forgetItems":
            let args = call.arguments as? [String: Any] ?? [:]
            forgetItems(ids: args["ids"] as? [String] ?? [])
            result(nil)
        case "listArt":
            guard let dir = Self.artDirectoryURL else {
                result([String]())
                return
            }
            let names = (try? FileManager.default.contentsOfDirectory(atPath: dir.path)) ?? []
            result(names.filter(Self.isArtFileName))
        case "writeArt":
            // {files: {name: bytes}, keep: [name]}: writes the new pictures,
            // then removes every picture not in `keep`.
            let args = call.arguments as? [String: Any] ?? [:]
            writeArt(
                files: args["files"] as? [String: FlutterStandardTypedData] ?? [:],
                keep: Set(args["keep"] as? [String] ?? []))
            result(nil)
        case "getInitialDeepLink":
            let link = pendingDeepLink
            pendingDeepLink = nil
            dartListening = true
            result(link)
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    private func writeCache(sections: [[String: Any]], args: [String: Any]) {
        guard let url = Self.cacheFileURL else { return }
        // A snapshot can be only live sports coming up, with no rows at all;
        // the extension shows them when they are on.
        let liveSports = args["liveSports"] as? [[String: Any]] ?? []
        if sections.isEmpty && liveSports.isEmpty {
            try? FileManager.default.removeItem(at: url)
            notifyChanged()
            return
        }
        // The extension decodes `version`, `style`, `generatedAt` and
        // `expiresAt` alongside `sections`, and picks its layout from `style`.
        // Dart sends all five; rebuilding the payload from `sections` alone
        // silently pinned the shelf to the carousel no matter what Dart asked
        // for. `expiresAt` is the snapshot's own end (seconds since the epoch);
        // without it the extension falls back to `generatedAt` plus 3 days.
        // `liveSports` are the live sports events coming up, which the
        // extension puts first by the clock, under `liveSportsTitle`, worded
        // in the `use24Hour` clock; `changesAt` the moments that answer
        // changes, which the background refresh schedules toward.
        var payload: [String: Any] = ["sections": sections]
        for key in [
            "version", "style", "generatedAt", "expiresAt", "liveSports", "liveSportsTitle",
            "use24Hour", "changesAt",
        ] {
            if let value = args[key] { payload[key] = value }
        }
        guard JSONSerialization.isValidJSONObject(payload),
            let data = try? JSONSerialization.data(withJSONObject: payload)
        else { return }
        let written = (try? data.write(to: url, options: .atomic)) != nil
        // Counts only, never a title: this is how the background refresh
        // (BackgroundRefresh.swift) is seen to have reached the shelf.
        // appState 2 is background.
        let items = sections.reduce(0) { $0 + (($1["items"] as? [Any])?.count ?? 0) }
        MoonTvLog.probe(
            "MTV-SHELF write ok=\(written) sections=\(sections.count) items=\(items) "
                + "liveSports=\(liveSports.count) "
                + "appState=\(UIApplication.shared.applicationState.rawValue)")
        notifyChanged()
    }

    /// Removes [ids] from the cache on disk, in place.
    ///
    /// The app prunes its own copy of the home rows at the same time, but that
    /// copy only exists once home has loaded in this session. A viewer who
    /// deletes a recording from a detail screen reached by a deep link has a
    /// cache written days ago and no rows in memory to prune, and this is what
    /// covers them. Rewrites only when something was actually removed, so it
    /// does not wake the extension for nothing.
    private func forgetItems(ids: [String]) {
        let doomed = Set(ids)
        guard !doomed.isEmpty, let url = Self.cacheFileURL,
            let data = try? Data(contentsOf: url),
            var payload = (try? JSONSerialization.jsonObject(with: data)) as? [String: Any],
            let sections = payload["sections"] as? [[String: Any]]
        else { return }

        var removed = false
        var kept: [[String: Any]] = []
        for var section in sections {
            let items = section["items"] as? [[String: Any]] ?? []
            let survivors = items.filter { item in
                guard let id = item["id"] as? String else { return true }
                if doomed.contains(id) {
                    removed = true
                    return false
                }
                return true
            }
            if survivors.isEmpty { continue }
            section["items"] = survivors
            kept.append(section)
        }
        guard removed else { return }

        let hasLiveSports = !((payload["liveSports"] as? [Any])?.isEmpty ?? true)
        if kept.isEmpty && !hasLiveSports {
            try? FileManager.default.removeItem(at: url)
            notifyChanged()
            return
        }
        payload["sections"] = kept
        guard JSONSerialization.isValidJSONObject(payload),
            let out = try? JSONSerialization.data(withJSONObject: payload)
        else { return }
        try? out.write(to: url, options: .atomic)
        notifyChanged()
    }

    private func writeArt(files: [String: FlutterStandardTypedData], keep: Set<String>) {
        guard let dir = Self.artDirectoryURL else { return }
        for (name, bytes) in files where Self.isArtFileName(name) {
            try? bytes.data.write(to: dir.appendingPathComponent(name), options: .atomic)
        }
        let present = (try? FileManager.default.contentsOfDirectory(atPath: dir.path)) ?? []
        for name in present where Self.isArtFileName(name) && !keep.contains(name) {
            try? FileManager.default.removeItem(at: dir.appendingPathComponent(name))
        }
    }

    private func notifyChanged() {
        TVTopShelfContentProvider.topShelfContentDidChange()
    }

    /// A Top Shelf tile's link, from the scene (SceneDelegate). Whether it
    /// launched the app or reached it running is not what decides the path:
    /// what decides it is whether Dart is listening yet. Before Dart has
    /// asked, a link sent with `onDeepLink` has no handler and is dropped
    /// without a word, so it is held for `getInitialDeepLink` instead (the
    /// newest tile wins); after, it is sent at once, even when it came with
    /// the scene's connection (a scene that connects again later, into a
    /// Dart that asked long ago, would otherwise hold it for ever).
    func deliverDeepLink(_ url: URL, isLaunch: Bool) {
        let value = url.absoluteString
        MoonTvLog.probe(
            "MTV-LINK shelf link arrived launch=\(isLaunch) dartListening=\(dartListening)")
        if dartListening {
            channel.invokeMethod("onDeepLink", arguments: value)
        } else {
            pendingDeepLink = value
        }
    }
}
