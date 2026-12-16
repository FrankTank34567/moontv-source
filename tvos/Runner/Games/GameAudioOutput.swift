import AVFoundation
import Foundation
import UIKit

// Plays the core's interleaved S16 stereo output through an AVAudioSourceNode.
// The ring buffer doubles as the emulation clock: GameSession blocks while the
// ring holds more than its pacing threshold, so audio drives frame timing.
//
// Two rules from the 2026-10-11 audit:
//
//  * B-13: nothing blocks on the render thread. The render block takes the
//    ring's lock with `os_unfair_lock_trylock`; if the emulation thread holds
//    it at that instant the callback writes silence for that pull instead of
//    waiting. Apple's real-time audio guidance (WWDC 2017 "What's New in Core
//    Audio" and the AVAudioSourceNode docs) is that the render thread must
//    never wait on a lock a non-real-time thread can hold.
//
//  * B-3: the engine stops on its own when the route changes or the system
//    interrupts it (Siri, a call on a paired iPhone). Before this the render
//    callback simply stopped draining, `bufferedSeconds` stayed above the
//    pacing threshold for ever, and the emulation thread spun in GameSession's
//    pacing loop until the game was quit: a frozen picture. Now
//    `AVAudioEngineConfigurationChange` restarts the engine, an interruption
//    pauses it and resumes it on `.ended` with `.shouldResume`, and
//    `isOutputRunning` tells the session to pace by the wall clock while the
//    output is down.
final class GameAudioOutput {
    private let engine = AVAudioEngine()
    private var sourceNode: AVAudioSourceNode?
    private(set) var sampleRate: Double = 0

    // Interleaved stereo S16 ring, ~250 ms.
    nonisolated(unsafe) private var ring: [Int16] = []
    nonisolated(unsafe) private var readIndex = 0
    nonisolated(unsafe) private var writeIndex = 0
    nonisolated(unsafe) private var storedSamples = 0
    nonisolated private let lock = UnfairLock()

    /// False while the engine is stopped by a configuration change or an
    /// interruption; the session paces by the clock then (B-3).
    nonisolated(unsafe) private var outputRunning = false
    nonisolated private let stateLock = NSLock()
    private var wantsRunning = false
    private var pausedByUser = false
    private var observers: [NSObjectProtocol] = []

    /// A restart that came due while the app was away (another app, the Home
    /// Screen, the Apple TV asleep): made when the viewer is back, never
    /// behind their back (the A12's weather radio, 2026-12-01, and
    /// BackgroundSoundGuard's rule for every sound this app makes).
    private var restartOwedOnReturn = false

    /// Whether the app is in the background. Asked only from the observers
    /// below, which run on the main queue.
    private static func appAway() -> Bool {
        MainActor.assumeIsolated {
            UIApplication.shared.applicationState == .background
        }
    }

    /// The engine started again after a configuration change or an
    /// interruption, unless the app is away: then it is owed until the
    /// viewer is back ([restartOwedOnReturn]).
    private func restartUnlessAway(_ why: String) {
        if Self.appAway() {
            restartOwedOnReturn = true
            MoonTvLog.probe("MTV-BGSOUND game audio restart owed: \(why) while away")
            return
        }
        startEngine()
    }

    nonisolated var isOutputRunning: Bool {
        stateLock.lock()
        defer { stateLock.unlock() }
        return outputRunning
    }

    private func setOutputRunning(_ value: Bool) {
        stateLock.lock()
        outputRunning = value
        stateLock.unlock()
    }

    func start(sampleRate: Double) -> Bool {
        self.sampleRate = sampleRate
        let capacityFrames = Int(sampleRate * 0.25)
        ring = [Int16](repeating: 0, count: capacityFrames * 2)
        readIndex = 0
        writeIndex = 0
        storedSamples = 0

        guard
            let format = AVAudioFormat(
                commonFormat: .pcmFormatFloat32, sampleRate: sampleRate,
                channels: 2, interleaved: false)
        else { return false }

        let node = AVAudioSourceNode(format: format) { [weak self] _, _, frameCount, audioBufferList -> OSStatus in
            self?.render(frameCount: Int(frameCount), audioBufferList: audioBufferList)
            return noErr
        }
        sourceNode = node
        engine.attach(node)
        engine.connect(node, to: engine.mainMixerNode, format: format)
        observeEngineLifecycle()
        wantsRunning = true
        pausedByUser = false
        return startEngine()
    }

    func stop() {
        wantsRunning = false
        restartOwedOnReturn = false
        for token in observers { NotificationCenter.default.removeObserver(token) }
        observers.removeAll()
        engine.stop()
        setOutputRunning(false)
        if let node = sourceNode {
            engine.detach(node)
            sourceNode = nil
        }
    }

    deinit {
        for token in observers { NotificationCenter.default.removeObserver(token) }
    }

    func setPaused(_ paused: Bool) {
        pausedByUser = paused
        restartOwedOnReturn = false
        if paused {
            engine.pause()
            setOutputRunning(false)
        } else {
            _ = startEngine()
        }
    }

    @discardableResult
    private func startEngine() -> Bool {
        do {
            try engine.start()
            setOutputRunning(true)
            return true
        } catch {
            setOutputRunning(false)
            return false
        }
    }

    // MARK: - Configuration changes and interruptions (B-3)

    private func observeEngineLifecycle() {
        let center = NotificationCenter.default
        // "When the audio engine's I/O unit observes a change to the audio
        // input or output hardware's channel count or sample rate, the audio
        // engine stops, uninitializes itself, and issues this notification."
        // https://developer.apple.com/documentation/avfaudio/avaudioengine/configurationchangenotification
        observers.append(center.addObserver(
            forName: .AVAudioEngineConfigurationChange, object: engine, queue: .main
        ) { [weak self] _ in
            guard let self, self.wantsRunning, !self.pausedByUser else { return }
            self.restartUnlessAway("a configuration change")
        })
        // The viewer is back: a restart owed from while the app was away.
        observers.append(center.addObserver(
            forName: UIApplication.didBecomeActiveNotification, object: nil, queue: .main
        ) { [weak self] _ in
            guard let self, self.restartOwedOnReturn else { return }
            self.restartOwedOnReturn = false
            guard self.wantsRunning, !self.pausedByUser else { return }
            self.startEngine()
        })
        if #available(tvOS 27.0, *) {
            // The 27 SDK deprecates AVAudioSessionInterruptionNotification in
            // favour of this pair (AVAudioSessionTypes.h); same handling as
            // the playback engine's.
            observers.append(center.addObserver(
                forName: AVAudioSession.didBecomeInactiveNotification,
                object: AVAudioSession.sharedInstance(), queue: .main
            ) { [weak self] _ in
                self?.interruptionBegan()
            })
            observers.append(center.addObserver(
                forName: AVAudioSession.resumptionRecommendationNotification,
                object: AVAudioSession.sharedInstance(), queue: .main
            ) { [weak self] _ in
                self?.interruptionEnded(shouldResume: true)
            })
        } else {
            observers.append(center.addObserver(
                forName: AVAudioSession.interruptionNotification,
                object: AVAudioSession.sharedInstance(), queue: .main
            ) { [weak self] note in
                guard let info = note.userInfo,
                    let raw = info[AVAudioSessionInterruptionTypeKey] as? UInt,
                    let type = AVAudioSession.InterruptionType(rawValue: raw)
                else { return }
                switch type {
                case .began:
                    self?.interruptionBegan()
                case .ended:
                    let optionsRaw = info[AVAudioSessionInterruptionOptionKey] as? UInt ?? 0
                    let resume = AVAudioSession.InterruptionOptions(rawValue: optionsRaw).contains(.shouldResume)
                    self?.interruptionEnded(shouldResume: resume)
                @unknown default:
                    break
                }
            })
        }
    }

    private func interruptionBegan() {
        guard wantsRunning else { return }
        engine.pause()
        setOutputRunning(false)
    }

    /// Resumes only when the system says so: "If the interruption options
    /// include shouldResume, the app should resume playback"; without it the
    /// other audio has the route and starting would be a second interruption.
    /// https://developer.apple.com/documentation/avfaudio/handling-audio-interruptions
    private func interruptionEnded(shouldResume: Bool) {
        guard wantsRunning, !pausedByUser, shouldResume else { return }
        restartUnlessAway("an interruption ended")
    }

    // MARK: - Ring

    // Seconds of buffered audio; the session's pacing loop blocks on this.
    nonisolated var bufferedSeconds: Double {
        lock.lock()
        let frames = storedSamples / 2
        lock.unlock()
        guard sampleRate > 0 else { return 0 }
        return Double(frames) / sampleRate
    }

    // Core audio callback (emulation thread). Drops samples when full (fast-forward).
    nonisolated func push(_ data: UnsafePointer<Int16>, frames: Int) {
        lock.lock()
        defer { lock.unlock() }
        let capacity = ring.count
        guard capacity > 0 else { return }
        let samples = min(frames * 2, capacity - storedSamples)
        ring.withUnsafeMutableBufferPointer { buf in
            for i in 0..<samples {
                buf[writeIndex] = data[i]
                writeIndex = (writeIndex + 1) % capacity
            }
        }
        storedSamples += samples
    }

    /// Render thread. Never waits: a contended lock means one pull of silence
    /// (about 5 ms at the engine's default I/O size), not a blocked render
    /// thread (B-13).
    nonisolated private func render(frameCount: Int, audioBufferList: UnsafeMutablePointer<AudioBufferList>) {
        let buffers = UnsafeMutableAudioBufferListPointer(audioBufferList)
        guard buffers.count >= 2,
            let left = buffers[0].mData?.assumingMemoryBound(to: Float.self),
            let right = buffers[1].mData?.assumingMemoryBound(to: Float.self)
        else { return }

        var toCopy = 0
        if lock.tryLock() {
            let capacity = ring.count
            let available = storedSamples / 2
            toCopy = min(frameCount, available)
            ring.withUnsafeBufferPointer { buf in
                for i in 0..<toCopy {
                    left[i] = Float(buf[readIndex]) / 32768.0
                    right[i] = Float(buf[(readIndex + 1) % capacity]) / 32768.0
                    readIndex = (readIndex + 2) % capacity
                }
            }
            storedSamples -= toCopy * 2
            lock.unlock()
        }

        for i in toCopy..<frameCount {
            left[i] = 0
            right[i] = 0
        }
    }
}

/// `os_unfair_lock` behind a class, so the lock lives at one stable address
/// (a struct copy of an unfair lock is undefined behaviour) and the render
/// thread can `tryLock` it.
final class UnfairLock: @unchecked Sendable {
    private let storage: UnsafeMutablePointer<os_unfair_lock>

    init() {
        storage = UnsafeMutablePointer<os_unfair_lock>.allocate(capacity: 1)
        storage.initialize(to: os_unfair_lock())
    }

    deinit {
        storage.deinitialize(count: 1)
        storage.deallocate()
    }

    func lock() { os_unfair_lock_lock(storage) }
    func unlock() { os_unfair_lock_unlock(storage) }
    func tryLock() -> Bool { os_unfair_lock_trylock(storage) }
}
