import AVFoundation
import AudioToolbox
#if canImport(Flutter)
    import Flutter
#elseif canImport(FlutterMacOS)
    import FlutterMacOS
#endif

@MainActor
final class AppleTvThemeMusicChannel: NSObject {
    private let channel: FlutterMethodChannel
    private var queuePlayer: AVQueuePlayer?
    private var looper: AVPlayerLooper?
    private var currentToken: Int = -1

    /// System sound ids for the navigation cues, keyed by the file path Dart
    /// handed over. Registering a sound is the expensive half and it only has to
    /// happen once per file for the life of the process.
    ///
    /// AudioServices rather than AVAudioPlayer on purpose. These fire while a
    /// programme is playing, and AudioServices mixes with the running session
    /// instead of touching it. An AVAudioPlayer here would mean a second player
    /// competing with the engine's audio route on every button press, which is
    /// exactly the kind of thing that ducks dialogue or, worse, interrupts it.
    private var cueSounds: [String: SystemSoundID] = [:]

    /// Digital silence on a loop, only while a stepped scan holds the
    /// programme paused (`LiveSoundCues.holdAudioLink`, method
    /// `holdAudioLink`). the owner, 2026-10-17: "32x and on have lost sound cues
    /// again when escalating through the levels."
    ///
    /// A stepped scan pauses the programme, so from 4x up the ladder's 52 ms
    /// cues are the only sound the television gets. A sink that lets its HDMI
    /// audio connection idle when nothing plays (this household's does: the
    /// engine's issue #24 notes, "stereo-idle sinks (Continuous Audio off)")
    /// has dropped the connection a second or so into that silence, and a
    /// cue arriving then is over before the receiver has locked on. In a hold
    /// that is 32x (1.6 s after the pause) and every rung above it; 2x, 4x
    /// and 8x land while the programme's own sound still has the link up.
    ///
    /// Keeping something playing for the length of the scan is what keeps
    /// the connection up, and silence is all it needs to be. The exception
    /// to the "no AVAudioPlayer" rule above is deliberate and narrow: the
    /// programme is paused for exactly as long as this runs, so there is no
    /// dialogue to duck or interrupt, and it writes nothing to the session
    /// (no category, no activation: `MoonTvAudioSession` is still the one
    /// owner, and `audio_session_single_owner_test.dart` still holds).
    private var linkKeeper: AVAudioPlayer?

    init(messenger: FlutterBinaryMessenger) {
        channel = FlutterMethodChannel(
            name: "moonfin/appletv_theme_music", binaryMessenger: messenger)
        super.init()
        channel.setMethodCallHandler { [weak self] call, result in
            Task { @MainActor in self?.handle(call, result: result) }
        }
    }

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        let args = call.arguments as? [String: Any] ?? [:]
        let token = (args["token"] as? NSNumber)?.intValue ?? -1
        switch call.method {
        case "open":
            guard let urlString = args["url"] as? String, let url = URL(string: urlString) else {
                result(nil)
                return
            }
            // "Loop theme music" (Dart sends it with every open; an older
            // Dart that sends none keeps the old always-loop).
            let loop = (args["loop"] as? Bool) ?? true
            open(url: url, token: token, loop: loop)
            result(nil)
        case "setVolume":
            if token == currentToken {
                let volume = (args["volume"] as? NSNumber)?.floatValue ?? 0
                queuePlayer?.volume = max(0, min(1, volume / 100.0))
            }
            result(nil)
        case "stop":
            if token == currentToken { stop() }
            result(nil)
        case "holdAudioLink":
            setAudioLinkHeld((args["on"] as? Bool) ?? false)
            result(nil)
        case "playCue":
            if let path = args["path"] as? String {
                playCue(path: path)
            }
            result(nil)
        case "playAlertSound":
            if let wav = args["wav"] as? FlutterStandardTypedData {
                let volume = (args["volume"] as? NSNumber)?.floatValue ?? 1
                playAlertSound(wav.data, volume: volume)
            }
            result(nil)
        case "stopAlertSound":
            stopAlertSound()
            result(nil)
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    private func open(url: URL, token: Int, loop: Bool) {
        stop()
        currentToken = token
        let item = AVPlayerItem(url: url)
        let queue = AVQueuePlayer(playerItem: item)
        queue.volume = 0
        // Without a looper the queue plays the one item and stops at its end.
        looper = loop ? AVPlayerLooper(player: queue, templateItem: item) : nil
        queuePlayer = queue
        queue.play()
    }

    /// Fire one short navigation cue. Failure is silent by design: a missing or
    /// unreadable cue file must never be the reason a button press does nothing
    /// visible, and there is nothing a viewer could do about it anyway.
    private func playCue(path: String) {
        if let existing = cueSounds[path] {
            AudioServicesPlaySystemSound(existing)
            return
        }
        let url = URL(fileURLWithPath: path) as CFURL
        var sound: SystemSoundID = 0
        guard AudioServicesCreateSystemSoundID(url, &sound) == kAudioServicesNoError else { return }
        cueSounds[path] = sound
        AudioServicesPlaySystemSound(sound)
    }

    /// An emergency alert's sound (lib/emergency_alerts/): a WAV Dart made
    /// at run time from sine waves, played once and stoppable, so an
    /// AVAudioPlayer rather than AudioServices (which cannot be stopped).
    /// WHICH sound may play, and when, is decided on the Dart side only
    /// (`decideAlertSound`, the 47 CFR 11.45 gate); this plays what it is
    /// handed. It writes nothing to the audio session (MoonTvAudioSession
    /// stays the one owner) and mixes with the app's own player.
    private var alertPlayer: AVAudioPlayer?

    private func playAlertSound(_ data: Data, volume: Float) {
        stopAlertSound()
        guard let player = try? AVAudioPlayer(data: data) else {
            MoonTvLog.probe("MTV-ALERT native sound could not start")
            return
        }
        player.numberOfLoops = 0
        player.volume = max(0, min(1, volume))
        player.prepareToPlay()
        let started = player.play()
        alertPlayer = player
        MoonTvLog.probe("MTV-ALERT native sound started=\(started)")
    }

    private func stopAlertSound() {
        alertPlayer?.stop()
        alertPlayer = nil
    }

    /// Start or stop the silent keeper (see [linkKeeper]). Idempotent both
    /// ways; a keeper that cannot be made is a probe line, never a throw,
    /// because the cues still play without it on a sink that keeps its link.
    private func setAudioLinkHeld(_ held: Bool) {
        guard held else {
            if linkKeeper != nil {
                linkKeeper?.stop()
                linkKeeper = nil
                MoonTvLog.probe("MTV-CUE native link hold off")
            }
            return
        }
        if linkKeeper != nil { return }
        guard let keeper = try? AVAudioPlayer(data: Self.silence) else {
            MoonTvLog.probe("MTV-CUE native link hold could not start")
            return
        }
        // Forever, until the scan ends: a keeper that ran out mid-scan would
        // put the connection back to sleep under the top rungs.
        keeper.numberOfLoops = -1
        keeper.prepareToPlay()
        let started = keeper.play()
        linkKeeper = keeper
        MoonTvLog.probe("MTV-CUE native link hold on started=\(started)")
    }

    /// One second of 16-bit mono 44.1 kHz digital silence, as a WAV in
    /// memory: nothing to bundle, stage or lose from a temporary directory.
    static let silence: Data = {
        let sampleRate: UInt32 = 44_100
        let samples = Int(sampleRate)
        let bytesPerSample = 2
        let dataBytes = UInt32(samples * bytesPerSample)
        var wav = Data()
        func append<T: FixedWidthInteger>(_ value: T) {
            withUnsafeBytes(of: value.littleEndian) { wav.append(contentsOf: $0) }
        }
        wav.append(contentsOf: Array("RIFF".utf8))
        append(UInt32(36) + dataBytes)
        wav.append(contentsOf: Array("WAVE".utf8))
        wav.append(contentsOf: Array("fmt ".utf8))
        append(UInt32(16))  // PCM fmt chunk size
        append(UInt16(1))  // PCM
        append(UInt16(1))  // mono
        append(sampleRate)
        append(sampleRate * UInt32(bytesPerSample))  // byte rate
        append(UInt16(bytesPerSample))  // block align
        append(UInt16(16))  // bits per sample
        wav.append(contentsOf: Array("data".utf8))
        append(dataBytes)
        wav.append(Data(count: Int(dataBytes)))
        return wav
    }()

    private func stop() {
        looper?.disableLooping()
        looper = nil
        queuePlayer?.pause()
        queuePlayer?.removeAllItems()
        queuePlayer = nil
    }
}
