import Foundation

/// Night Mode: softens loud passages so a film can be followed at a low volume (the "night mode" or
/// "reduce loud sounds" a receiver offers). A feed-forward compressor over the decoder's interleaved
/// Float32, every channel driven by one shared level so the picture of the sound does not move
/// (a loud centre turns the whole soundtrack down, never only the centre), then a ceiling that keeps
/// the made-up quiet parts from clipping.
///
/// Numbers (chosen for speech over effects, measured nowhere else): above -24 dBFS the level is
/// reduced 3:1; quiet passages are lifted 9 dB; the detector follows a rise in 5 ms and lets go over
/// 250 ms, so a gunshot is caught and the dialogue after it comes back without pumping; the ceiling
/// is -1 dBFS. Pure: no renderer and no clock, so it is tested by feeding it samples.
///
/// Only the software route decodes the audio, so only it can apply this. A load that asks for it
/// on a native route is routed to the software path where the picture allows it
/// (`NightMode.forcesSoftwareRoute`), as the speaker groups are.
struct NightModeCompressor: Sendable {
    static let thresholdDb: Float = -24
    static let ratio: Float = 3
    static let makeupDb: Float = 9
    static let ceiling: Float = 0.891          // -1 dBFS
    static let attackSeconds: Float = 0.005
    static let releaseSeconds: Float = 0.25

    /// The detector's level (linear peak, smoothed). Carried from buffer to buffer; reset on a seek.
    private(set) var envelope: Float = 0
    private var sampleRate: Int = 0
    private var attackCoeff: Float = 0
    private var releaseCoeff: Float = 0

    mutating func reset() { envelope = 0 }

    /// The gain (linear) the compressor applies at a detector level of `level` (linear peak).
    static func gain(atLevel level: Float) -> Float {
        let makeup = powf(10, makeupDb / 20)
        guard level > 1e-6 else { return makeup }
        let levelDb = 20 * log10f(level)
        let over = levelDb - thresholdDb
        let reductionDb = over > 0 ? over - over / ratio : 0
        return powf(10, (makeupDb - reductionDb) / 20)
    }

    private mutating func prepare(sampleRate rate: Int) {
        guard rate != sampleRate, rate > 0 else { return }
        sampleRate = rate
        attackCoeff = expf(-1 / (Self.attackSeconds * Float(rate)))
        releaseCoeff = expf(-1 / (Self.releaseSeconds * Float(rate)))
    }

    /// Rewrites `frames` interleaved frames of `channels` Float32 samples in place.
    mutating func process(_ samples: UnsafeMutablePointer<Float>, frames: Int, channels: Int, sampleRate rate: Int) {
        guard frames > 0, channels > 0, channels <= 8, rate > 0 else { return }
        prepare(sampleRate: rate)
        var env = envelope
        for f in 0..<frames {
            let frame = samples + f * channels
            var peak: Float = 0
            for c in 0..<channels { peak = max(peak, abs(frame[c])) }
            let coeff = peak > env ? attackCoeff : releaseCoeff
            env = coeff * env + (1 - coeff) * peak
            let g = Self.gain(atLevel: env)
            for c in 0..<channels {
                var v = frame[c] * g
                // The ceiling: a soft knee into -1 dBFS, so a transient the detector has not caught yet
                // is rounded rather than clipped.
                let a = abs(v)
                if a > Self.ceiling * 0.8 {
                    let knee = Self.ceiling * 0.8
                    let room = Self.ceiling - knee
                    let squashed = knee + room * tanhf((a - knee) / room)
                    v = v < 0 ? -squashed : squashed
                }
                frame[c] = v
            }
        }
        envelope = env
    }
}

/// Where Night Mode can be applied.
enum NightMode {
    /// Whether a load that asks for Night Mode moves to the software path: only from a native route,
    /// only when the software path can show the picture (not an IPT-only Dolby Vision stream) and has
    /// the audio (no separate live companion audio). Any soundtrack is changed by it, so the channel
    /// count does not matter (unlike the speaker groups).
    static func forcesSoftwareRoute(on: Bool, alreadySoftware: Bool, softwareCannotShowPicture: Bool,
                                    hasCompanionAudio: Bool) -> Bool {
        on && !alreadySoftware && !softwareCannotShowPicture && !hasCompanionAudio
    }
}
