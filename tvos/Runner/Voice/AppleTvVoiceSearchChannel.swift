import AVFoundation
import Flutter
import Foundation

/// Bridges the on-device speech to text in `OnDeviceVoiceSearch.swift` to the
/// search screen.
///
/// The contract is deliberately one-sided: Dart asks what is possible before it
/// draws anything, and only draws the microphone when the answer is `ready`.
/// Everything else here either succeeds or reports a named reason, so the
/// screen is never left showing a control that does nothing.
@MainActor
final class AppleTvVoiceSearchChannel: NSObject {
    private let channel: FlutterMethodChannel

    /// Typed as `Any?` because the session names types that do not exist
    /// before tvOS 26, and a stored property cannot carry an availability
    /// annotation.
    private var sessionBox: Any?
    private var installTask: Task<Void, Never>?

    init(messenger: FlutterBinaryMessenger) {
        channel = FlutterMethodChannel(
            name: "moonfin/voice_search", binaryMessenger: messenger)
        super.init()
        channel.setMethodCallHandler { [weak self] call, result in
            self?.handle(call, result: result)
        }
    }

    @available(tvOS 26.0, *)
    private var session: OnDeviceVoiceSearchSession {
        if let existing = sessionBox as? OnDeviceVoiceSearchSession { return existing }
        let created = OnDeviceVoiceSearchSession()
        sessionBox = created
        return created
    }

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        let args = call.arguments as? [String: Any] ?? [:]
        let locale = Self.locale(from: args)

        switch call.method {
        case "capabilities":
            Task { @MainActor in
                let capabilities = await VoiceSearchCapabilityReader.read(preferred: locale)
                result(capabilities.asDictionary)
            }

        case "prepare":
            // Best effort, and deliberately silent. The caller does not wait
            // for it: if the language model arrives the microphone appears
            // next time, and if it does not, nothing was ever shown.
            guard #available(tvOS 26.0, *) else {
                result(false)
                return
            }
            guard installTask == nil else {
                result(true)
                return
            }
            installTask = Task { @MainActor [weak self] in
                try? await VoiceSearchModel.installModel(for: locale)
                self?.installTask = nil
            }
            result(true)

        case "start":
            guard #available(tvOS 26.0, *) else {
                result(Self.failure(.unsupported))
                return
            }
            Task { @MainActor [weak self] in
                guard let self else { return }
                let failure = await self.session.start(
                    locale: locale,
                    onText: { [weak self] text, isFinal in
                        self?.channel.invokeMethod(
                            "onText", arguments: ["text": text, "isFinal": isFinal])
                    },
                    onError: { [weak self] error in
                        // Something that went wrong after listening began, so
                        // the screen can drop out of its listening state.
                        self?.channel.invokeMethod(
                            "onError", arguments: ["reason": Self.name(of: error)])
                    })
                if let failure {
                    result(Self.failure(failure))
                } else {
                    result(["started": true])
                }
            }

        case "stop":
            guard #available(tvOS 26.0, *) else {
                result(nil)
                return
            }
            Task { @MainActor [weak self] in
                await self?.session.stop()
                result(nil)
            }

        case "cancel":
            guard #available(tvOS 26.0, *) else {
                result(nil)
                return
            }
            Task { @MainActor [weak self] in
                await self?.session.cancel()
                result(nil)
            }

        default:
            result(FlutterMethodNotImplemented)
        }
    }

    private static func locale(from args: [String: Any]) -> Locale {
        guard let identifier = args["locale"] as? String, !identifier.isEmpty else {
            return Locale.current
        }
        return Locale(identifier: identifier)
    }

    private static func failure(_ error: VoiceSearchError) -> [String: Any] {
        ["started": false, "reason": name(of: error)]
    }

    private static func name(of error: VoiceSearchError) -> String {
        switch error {
        case .unsupported: return "unsupported"
        case .noMicrophone: return "noMicrophone"
        case .permissionDenied: return "permissionDenied"
        case .modelUnavailable: return "modelUnavailable"
        case .audioUnavailable: return "audioUnavailable"
        case .cancelled: return "cancelled"
        }
    }
}
