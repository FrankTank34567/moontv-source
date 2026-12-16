@preconcurrency import AVFAudio
@preconcurrency import AVFoundation
import Foundation
import Speech

/// Speech to text that runs entirely on the Apple TV, feeding the app's own
/// search. Nothing is sent anywhere, and no assistant is involved.
///
/// Three separate things all have to be true before this can work, and any one
/// of them being false is normal rather than an error:
///
/// 1. The box has to be running tvOS 26 or newer. The deployment floor is 17,
///    so every entry point here is behind an availability check and the whole
///    feature is simply missing below that. (Speech.framework did not exist on
///    this platform before 26, so the linker binds it weakly and an older box
///    never loads it.)
/// 2. There has to be a microphone. An Apple TV has none of its own; the input
///    is whatever the viewer has paired, in practice AirPods or a headset, or
///    an iPhone acting as one. Nothing about that is guaranteed and it can
///    come and go while the app is running.
/// 3. The language model has to be on the box. It is fetched once and then
///    kept and updated by the system, so the fetch is the single moment this
///    needs a working connection. After that it is local forever.
///
/// [Capabilities] answers all three at once so the caller can decide whether
/// to offer anything at all. It must never offer a control that cannot work.
enum VoiceSearchAvailability: String {
    /// This box is too old, or its hardware cannot run the model.
    case unsupported
    /// Everything is in place.
    case ready
    /// Supported, but the language model has not been fetched yet.
    case modelMissing
    /// The model is being fetched right now.
    case modelDownloading
    /// Supported and the model is here, but nothing is listening.
    case noMicrophone
}

enum VoiceSearchPermission: String {
    case granted
    case denied
    case undetermined
}

struct VoiceSearchCapabilities {
    var availability: VoiceSearchAvailability
    var permission: VoiceSearchPermission
    var localeIdentifier: String?

    var asDictionary: [String: Any] {
        var out: [String: Any] = [
            "availability": availability.rawValue,
            "permission": permission.rawValue,
        ]
        if let localeIdentifier { out["locale"] = localeIdentifier }
        return out
    }

    static let unsupported = VoiceSearchCapabilities(
        availability: .unsupported, permission: .undetermined, localeIdentifier: nil)
}

enum VoiceSearchError: Error {
    case unsupported
    case noMicrophone
    case permissionDenied
    case modelUnavailable
    case audioUnavailable
    /// Stop or cancel arrived while the start was still getting ready (the
    /// permission question, the audio format). Not a fault of the device.
    case cancelled
}

/// The part that talks to the Speech framework. Kept separate from the rest so
/// that everything below tvOS 26 can be compiled and run without ever naming a
/// type that does not exist there.
@available(tvOS 26.0, *)
enum VoiceSearchModel {
    /// The locale to transcribe in: the viewer's own, when the model supports
    /// it, otherwise nothing (rather than silently listening in the wrong
    /// language, which produces confident nonsense).
    static func resolvedLocale(preferred: Locale) async -> Locale? {
        if let match = await SpeechTranscriber.supportedLocale(equivalentTo: preferred) {
            return match
        }
        return nil
    }

    static func transcriber(for locale: Locale) -> SpeechTranscriber {
        // Partial results as the viewer speaks, so the search box fills in
        // live instead of sitting blank until they stop.
        SpeechTranscriber(locale: locale, preset: .progressiveTranscription)
    }

    static func status(for locale: Locale) async -> AssetInventory.Status {
        await AssetInventory.status(forModules: [transcriber(for: locale)])
    }

    /// Fetches the language model. This is the one call in the whole feature
    /// that needs a connection, and it is needed once.
    static func installModel(for locale: Locale) async throws {
        guard
            let request = try await AssetInventory.assetInstallationRequest(
                supporting: [transcriber(for: locale)])
        else { return }  // Nothing to fetch: already present.
        try await request.downloadAndInstall()
    }
}

/// Reads the current state of the three preconditions without starting
/// anything or asking the viewer for anything.
enum VoiceSearchCapabilityReader {
    static func read(preferred: Locale) async -> VoiceSearchCapabilities {
        guard #available(tvOS 26.0, *) else { return .unsupported }
        guard SpeechTranscriber.isAvailable else { return .unsupported }
        guard let locale = await VoiceSearchModel.resolvedLocale(preferred: preferred) else {
            return .unsupported
        }

        let permission = currentPermission()
        let identifier = locale.identifier(.bcp47)

        let availability: VoiceSearchAvailability
        switch await VoiceSearchModel.status(for: locale) {
        case .installed:
            availability = hasMicrophone() ? .ready : .noMicrophone
        case .downloading:
            availability = .modelDownloading
        case .supported:
            availability = .modelMissing
        case .unsupported:
            availability = .unsupported
        @unknown default:
            availability = .unsupported
        }

        return VoiceSearchCapabilities(
            availability: availability, permission: permission, localeIdentifier: identifier)
    }

    /// Whether anything is currently paired or plugged in that can listen.
    /// An Apple TV has no microphone of its own, so this is whatever the viewer
    /// has connected: AirPods, a headset, or a nearby iPhone lending its own.
    /// It changes while the app is running, so it is read fresh every time
    /// rather than cached.
    ///
    /// Both readings are taken because the first can answer no before the audio
    /// session has been put into a mode that takes input, and a wrong no here
    /// costs a viewer the feature. A wrong yes costs nothing: starting checks
    /// again and stops offering the microphone if it turns out not to be there.
    static func hasMicrophone() -> Bool {
        let session = AVAudioSession.sharedInstance()
        if session.isInputAvailable { return true }
        return !(session.availableInputs ?? []).isEmpty
    }

    static func currentPermission() -> VoiceSearchPermission {
        switch AVAudioApplication.shared.recordPermission {
        case .granted: return .granted
        case .denied: return .denied
        case .undetermined: return .undetermined
        @unknown default: return .undetermined
        }
    }

    static func requestPermission() async -> Bool {
        await AVAudioApplication.requestRecordPermission()
    }
}

/// Captures from whatever microphone is available and transcribes it on the
/// box, handing partial and final text back as it goes.
@available(tvOS 26.0, *)
@MainActor
final class OnDeviceVoiceSearchSession {
    typealias TextHandler = @MainActor (String, Bool) -> Void
    typealias ErrorHandler = @MainActor (VoiceSearchError) -> Void

    private let audioEngine = AVAudioEngine()
    private var analyzer: SpeechAnalyzer?
    private var transcriber: SpeechTranscriber?
    private var inputContinuation: AsyncStream<AnalyzerInput>.Continuation?
    private var resultsTask: Task<Void, Never>?
    private var isRunning = false
    /// Counts starts, stops and cancels. A start that finds another number
    /// after one of its waits was overtaken and must not open the microphone:
    /// the viewer left search, and nobody would close it (Fable review
    /// 2026-11-29, N-M2).
    private var startAttempt = 0

    var listening: Bool { isRunning }

    /// Starts listening. Returns nil once audio is flowing, or the reason it
    /// could not start. A failure that happens later, mid-sentence, arrives
    /// through [onError] instead.
    @discardableResult
    func start(
        locale preferred: Locale,
        onText: @escaping TextHandler,
        onError: @escaping ErrorHandler
    ) async -> VoiceSearchError? {
        guard !isRunning else { return nil }
        startAttempt += 1
        let attempt = startAttempt

        guard SpeechTranscriber.isAvailable,
            let locale = await VoiceSearchModel.resolvedLocale(preferred: preferred)
        else {
            return .unsupported
        }

        guard case .installed = await VoiceSearchModel.status(for: locale) else {
            return .modelUnavailable
        }

        guard VoiceSearchCapabilityReader.hasMicrophone() else {
            return .noMicrophone
        }

        switch VoiceSearchCapabilityReader.currentPermission() {
        case .granted:
            break
        case .denied:
            return .permissionDenied
        case .undetermined:
            guard await VoiceSearchCapabilityReader.requestPermission() else {
                return .permissionDenied
            }
        }
        guard attempt == startAttempt else { return .cancelled }

        let module = VoiceSearchModel.transcriber(for: locale)
        transcriber = module

        guard
            let analyzerFormat = await SpeechAnalyzer.bestAvailableAudioFormat(
                compatibleWith: [module])
        else {
            await teardown(discardingResults: true)
            return .audioUnavailable
        }
        guard attempt == startAttempt else {
            await teardown(discardingResults: true)
            return .cancelled
        }

        let (stream, continuation) = AsyncStream<AnalyzerInput>.makeStream()
        inputContinuation = continuation

        let created = SpeechAnalyzer(modules: [module])
        analyzer = created

        resultsTask = Task { [weak self] in
            do {
                for try await result in module.results {
                    let text = String(result.text.characters)
                    let isFinal = result.isFinal
                    await MainActor.run {
                        guard self != nil else { return }
                        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
                        guard !trimmed.isEmpty else { return }
                        onText(trimmed, isFinal)
                    }
                }
            } catch {
                await MainActor.run {
                    guard let self else { return }
                    onError(.audioUnavailable)
                    Task { await self.stop() }
                }
            }
        }

        do {
            try configureAudioSession()
            try startCapture(convertingTo: analyzerFormat, into: continuation)
            try await created.start(inputSequence: stream)
            guard attempt == startAttempt else {
                stopCapture()
                continuation.finish()
                await created.cancelAndFinishNow()
                await teardown(discardingResults: true)
                return .cancelled
            }
            isRunning = true
            return nil
        } catch {
            await teardown(discardingResults: true)
            return .audioUnavailable
        }
    }

    /// Stops listening and lets whatever was already said finish transcribing,
    /// so the last words are not thrown away.
    func stop() async {
        startAttempt += 1
        guard isRunning else {
            await teardown(discardingResults: true)
            return
        }
        isRunning = false
        stopCapture()
        inputContinuation?.finish()
        if let analyzer {
            try? await analyzer.finalizeAndFinishThroughEndOfInput()
        }
        await teardown(discardingResults: false)
    }

    /// Stops listening and discards everything.
    func cancel() async {
        startAttempt += 1
        isRunning = false
        stopCapture()
        inputContinuation?.finish()
        if let analyzer {
            await analyzer.cancelAndFinishNow()
        }
        await teardown(discardingResults: true)
    }

    /// Lets the last results through unless the viewer backed out, in which
    /// case they are dropped rather than typed into the box after the fact.
    private func teardown(discardingResults: Bool) async {
        if discardingResults {
            resultsTask?.cancel()
        } else {
            await resultsTask?.value
        }
        resultsTask = nil
        inputContinuation = nil
        analyzer = nil
        transcriber = nil
        restoreAudioSession()
    }

    // MARK: - Audio

    private func configureAudioSession() throws {
        // Through the one owner of the session (MoonTvAudioSession, audit
        // 2026-10-11 B-1): .playAndRecord, .measurement, active.
        try MoonTvAudioSession.shared.borrowForRecording()
    }

    /// Hands the session back in the state it was borrowed in.
    ///
    /// This used to end with
    /// `setActive(false, options: .notifyOthersOnDeactivation)`, run
    /// unconditionally. Voice search is reachable from the search screen while
    /// something is playing, and the player and this class share one process
    /// wide AVAudioSession, so finishing a search deactivated the session the
    /// player was still using. Restoring the category and the mode is the whole
    /// of what was borrowed; the activation was not ours to end.
    ///
    /// Nothing is deactivated now. If the app had no sound before the search,
    /// an idle active session in the .playback category costs nothing and is
    /// the state the app is in from launch anyway (AppDelegate
    /// .configureAudioSession).
    ///
    /// The restore is the app's own category again rather than "whatever was
    /// there": with one owner there is one declaration, so they are the same
    /// thing, and the owner's queue orders it against a playback that starts
    /// while the search was ending.
    private func restoreAudioSession() {
        MoonTvAudioSession.shared.restoreAfterRecording()
    }

    private func startCapture(
        convertingTo analyzerFormat: AVAudioFormat,
        into continuation: AsyncStream<AnalyzerInput>.Continuation
    ) throws {
        let input = audioEngine.inputNode
        let captureFormat = input.outputFormat(forBus: 0)
        guard captureFormat.sampleRate > 0, captureFormat.channelCount > 0 else {
            throw VoiceSearchError.noMicrophone
        }

        let converter = AVAudioConverter(from: captureFormat, to: analyzerFormat)
        // Priming would shift every buffer's timestamps, and the transcriber
        // uses those to order what it hears.
        converter?.primeMethod = .none

        input.removeTap(onBus: 0)
        input.installTap(onBus: 0, bufferSize: 4096, format: captureFormat) { buffer, _ in
            guard let converted = Self.convert(buffer, using: converter, to: analyzerFormat) else {
                return
            }
            continuation.yield(AnalyzerInput(buffer: converted))
        }

        audioEngine.prepare()
        try audioEngine.start()
    }

    private func stopCapture() {
        if audioEngine.isRunning {
            audioEngine.stop()
        }
        audioEngine.inputNode.removeTap(onBus: 0)
    }

    /// Resamples one captured buffer into the format the transcriber asked
    /// for. A buffer that will not convert is dropped rather than raised: a
    /// single bad buffer mid-sentence is not worth ending the sentence over.
    private nonisolated static func convert(
        _ buffer: AVAudioPCMBuffer,
        using converter: AVAudioConverter?,
        to format: AVAudioFormat
    ) -> AVAudioPCMBuffer? {
        guard let converter else { return nil }
        if converter.inputFormat == format { return buffer }

        let ratio = format.sampleRate / converter.inputFormat.sampleRate
        let capacity = AVAudioFrameCount(
            (Double(buffer.frameLength) * ratio).rounded(.up) + 64)
        guard capacity > 0,
            let output = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: capacity)
        else { return nil }

        var supplied = false
        var conversionError: NSError?
        let status = converter.convert(to: output, error: &conversionError) { _, outStatus in
            if supplied {
                outStatus.pointee = .noDataNow
                return nil
            }
            supplied = true
            outStatus.pointee = .haveData
            return buffer
        }

        switch status {
        case .haveData, .inputRanDry:
            return output.frameLength > 0 ? output : nil
        default:
            return nil
        }
    }
}
