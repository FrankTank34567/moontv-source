#if MOONTV_SIRI
import AppIntents
#endif
import Foundation

#if canImport(Flutter)
import Flutter
#elseif canImport(FlutterMacOS)
import FlutterMacOS
#endif

/// Connects the app's interface to the shortcuts in `MoonTvIntents.swift`.
///
/// Siri is ON in the household builds only (the owner 2026-11-17, Phase A): they
/// set MOONTV_SIRI. Without it (the App Store build) the shortcuts do not
/// exist, so this only keeps the store the app writes to; nothing reads it
/// and `updateAppShortcutParameters` is never called.
///
/// Two directions. Going out, the app hands over the short list of names a
/// viewer can ask for, which is written to disk so it still resolves when the
/// app is closed. Coming back, whatever they asked for arrives here as an
/// in-app route.
///
/// A request can land before the interface exists, which is the usual case
/// when the app was closed. `MoonTvShortcutsStore` holds it and this hands it
/// over the moment the interface asks, so nothing is dropped and nothing has
/// to be timed.
final class MoonTvShortcutsChannel: NSObject {
    private let channel: FlutterMethodChannel

    init(messenger: FlutterBinaryMessenger) {
        channel = FlutterMethodChannel(
            name: "moonfin/voice_shortcuts", binaryMessenger: messenger)
        super.init()
        channel.setMethodCallHandler { [weak self] call, result in
            self?.handle(call, result: result)
        }
    }

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "publish":
            let args = call.arguments as? [String: Any] ?? [:]
            MoonTvShortcutsStore.shared.write(Self.snapshot(from: args))
            result(nil)

        case "clear":
            MoonTvShortcutsStore.shared.clear()
            #if MOONTV_SIRI
            MoonTvShortcuts.updateAppShortcutParameters()
            #endif
            result(nil)

        case "publishTeams":
            // The followed teams for "Put on the <team> game on Moon TV";
            // Siri re-reads the phrases' team names after this.
            let args = call.arguments as? [String: Any] ?? [:]
            MoonTvShortcutsStore.shared.writeTeams(args["teams"] as? [String] ?? [])
            // Each team's rule id (2026-11-17, bug 1); absent from an older app.
            MoonTvShortcutsStore.shared.writeTeamRules(args["rules"] as? [String: String] ?? [:])
            #if MOONTV_SIRI
            MoonTvShortcuts.updateAppShortcutParameters()
            #endif
            result(nil)

        case "publishOnNow":
            // Round 10: the sentence "What's on Moon TV" says at once.
            let args = call.arguments as? [String: Any] ?? [:]
            let ms = (args["validUntilMs"] as? NSNumber)?.doubleValue
            MoonTvShortcutsStore.shared.writeOnNow(
                text: args["text"] as? String,
                validUntil: ms.map { Date(timeIntervalSince1970: $0 / 1000) })
            result(nil)

        case "takePendingRequest":
            // The interface is up, so from here on requests go straight to it.
            let channel = self.channel
            MoonTvShortcutsStore.shared.setDeliveryHandler { url in
                DispatchQueue.main.async {
                    // The app's answer is its sentence for the waiting ask,
                    // if any (MoonTvShortcutsStore.ask).
                    channel.invokeMethod("onRequest", arguments: url) { answer in
                        MoonTvShortcutsStore.shared.answer(url: url, text: answer as? String)
                    }
                }
            }
            result(MoonTvShortcutsStore.shared.takePending())

        case "reply":
            // The sentence for a request the app took with takePendingRequest
            // (it was closed when the request came).
            let args = call.arguments as? [String: Any] ?? [:]
            if let url = args["url"] as? String {
                MoonTvShortcutsStore.shared.answer(url: url, text: args["text"] as? String)
            }
            result(nil)

        default:
            result(FlutterMethodNotImplemented)
        }
    }

    private static func snapshot(from args: [String: Any]) -> MoonTvSnapshot {
        let channels = (args["channels"] as? [[String: Any]] ?? []).compactMap(channel(from:))
        let recordings = (args["recordings"] as? [[String: Any]] ?? []).compactMap(item(from:))
        let resume = (args["resume"] as? [String: Any]).flatMap(item(from:))
        return MoonTvSnapshot(
            version: args["version"] as? Int ?? 1,
            channels: channels,
            recordings: recordings,
            resume: resume)
    }

    private static func channel(from raw: [String: Any]) -> MoonTvChannelRecord? {
        guard let id = raw["id"] as? String, !id.isEmpty,
            let name = raw["name"] as? String, !name.isEmpty
        else { return nil }
        return MoonTvChannelRecord(
            id: id,
            name: name,
            number: raw["number"] as? String,
            now: raw["now"] as? String,
            serverId: raw["serverId"] as? String)
    }

    private static func item(from raw: [String: Any]) -> MoonTvItemRecord? {
        guard let id = raw["id"] as? String, !id.isEmpty,
            let name = raw["name"] as? String, !name.isEmpty
        else { return nil }
        return MoonTvItemRecord(
            id: id,
            name: name,
            subtitle: raw["subtitle"] as? String,
            serverId: raw["serverId"] as? String)
    }
}
