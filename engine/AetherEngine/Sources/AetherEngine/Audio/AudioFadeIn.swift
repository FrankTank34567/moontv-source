import Foundation

/// A linear rise from silence over a fixed number of output frames, applied in place to interleaved
/// Float32 audio. Used when the viewer changes soundtrack mid-programme (`SWAudioTrackSwitch`): the
/// new track starts wherever its waveform happens to be, and a few hundred milliseconds of rise turn
/// that cut into a soft entry. Pure value type, so the decoder can keep it under its own lock and the
/// tests can drive it without a codec.
struct AudioFadeIn: Equatable {
    /// Frames the whole rise spans. Zero or less means no rise at all.
    let totalFrames: Int
    /// Frames already risen.
    private(set) var doneFrames = 0

    init(totalFrames: Int) {
        self.totalFrames = max(0, totalFrames)
    }

    var isComplete: Bool { doneFrames >= totalFrames }

    /// The gain of the frame `index` frames into the rise: 0 at the start, 1 from `totalFrames` on.
    func gain(atFrame index: Int) -> Float {
        guard totalFrames > 0, index < totalFrames else { return 1 }
        return Float(max(0, index)) / Float(totalFrames)
    }

    /// Scales the next `frames` frames of `channels` interleaved samples and advances the rise.
    mutating func apply(to samples: UnsafeMutablePointer<Float>, frames: Int, channels: Int) {
        guard !isComplete, frames > 0, channels > 0 else { return }
        let rising = min(frames, totalFrames - doneFrames)
        for frame in 0..<rising {
            let g = gain(atFrame: doneFrames + frame)
            let base = frame * channels
            for ch in 0..<channels { samples[base + ch] *= g }
        }
        doneFrames += rising
    }
}
