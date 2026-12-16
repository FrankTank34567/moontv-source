import Foundation
import AetherLibavformat
import AetherLibavcodec
import AetherLibavutil

/// Changing soundtrack on a live software-path session IN PLACE: no reopen of the source, the
/// picture never stops, the programme stays at the moment it was at.
///
/// **Why (Moon TV, the owner 2026-12-02 on the A19: "switching audio on live tv from stereo to 5.1 skips
/// around a channel. it should just change where you are").** `selectAudioTrack` rebuilt the whole
/// pipeline (`reloadWithAudioOverride`), and a live rebuild starts with no position at all
/// (`LiveReloadPolicy.resumePosition` is nil for live): a plain channel rejoined at whatever the
/// server sent first, and a channel played from its in-progress recording reopened the recording at
/// the byte the ring was first opened at. The A19's report shows the second: a viewer 73 s into the
/// ring went back to 0 (clock 47849 s to 47777 s), and again 289 s back on the next change. The
/// ring, the rewind history and the picture went with it.
///
/// **How.** The live reader writes EVERY audio stream of the source into the ring, each under its own
/// stream index (`PacketRingBuffer.Packet.streamIndex`), and the feeder decodes only the one in
/// `SWActiveAudio`. A change opens the new track's decoder on the main actor from parameters copied
/// before the reader started (`AudioCodecParametersCopy`), hands it to the feeder through the box,
/// and the feeder, on its own thread (the one that enqueues), flushes the audio renderer and starts
/// the look-ahead pump again at the new track's first packet just after the clock
/// (`AudioLookaheadState.resetForTrackSwitch`). The clock, the video renderer, the feed cursor and the
/// ring are untouched; the new sound rises in over `fadeInSeconds`. Rewinding afterwards plays the new
/// track too, because the ring has carried it all along.
enum SWAudioTrackSwitch {

    /// Why a change cannot be made in place. The engine then falls back to its reload.
    enum Refusal: String, Equatable {
        /// Not a live session: VOD reloads at its own position, which keeps the place already.
        case notLive
        /// No ring: the live session runs the lockstep loop, which has nothing to switch over.
        case noRing
        /// The ring does not carry this stream (no parameters could be copied for it at load).
        case notCarried
        /// The new track's decoder would not open.
        case decoderFailed
    }

    /// Pure gate for the cheap checks; `decoderFailed` is found by trying.
    static func refusal(isLive: Bool, hasRing: Bool, carried: Set<Int32>, target: Int32) -> Refusal? {
        if !isLive { return .notLive }
        if !hasRing { return .noRing }
        if !carried.contains(target) { return .notCarried }
        return nil
    }

    /// Whether the feeder decodes a ring packet of `packetStream` while `activeStream` plays. A packet
    /// written with no stream index (-1, a writer that does not say) is the active track's, as before.
    static func feeds(packetStream: Int32, activeStream: Int32) -> Bool {
        packetStream < 0 || packetStream == activeStream
    }

    /// While playing, the new track starts this far after the clock, so its first buffer is still in
    /// the future when it reaches the renderer (decode is a few milliseconds).
    static let startLeadSeconds = 0.15

    /// The rise of the new track from silence.
    static let fadeInSeconds = 0.25

    /// How far before the clock the search for the new track's first packet starts. Broadcast muxes
    /// carry audio up to about a second off its picture, so the packets that hold the audio for the
    /// clock's moment can sit behind the keyframe the picture is at.
    static let searchBackSeconds = 3.0

    /// The presentation time the new track starts from: just after the clock while playing, the clock
    /// itself while paused (it is not moving, so nothing it shows next is missed).
    static func startPts(clock: Double, playing: Bool) -> Double {
        playing ? clock + startLeadSeconds : clock
    }

    /// The ring sequence the pump starts the new track at: the track's first packet at or after
    /// `startPts`, searched from the keyframe `searchBackSeconds` before the clock. Nil when the ring
    /// holds none yet (the live edge): the pump then waits at the ring's end for the next one.
    static func restartSeq(in ring: PacketRingBuffer, streamIndex: Int32, clock: Double, playing: Bool) -> Int? {
        guard clock.isFinite else { return nil }
        let bounds = ring.seqBounds
        let lower = ring.seq(forKeyframeAtOrBefore: clock - searchBackSeconds) ?? bounds.first
        return ring.firstAudioSeq(in: lower..<bounds.end,
                                  atOrAfterPts: startPts(clock: clock, playing: playing),
                                  streamIndex: streamIndex)
    }
}

/// The soundtrack the live feeder decodes. Written on the main actor (load, an in-place change), read
/// by the feeder thread at the top of every iteration; a new generation is a change for the feeder to
/// take up (`SWAudioTrackSwitch`).
final class SWActiveAudio: @unchecked Sendable {
    struct Track {
        let streamIndex: Int32
        let decoder: AudioDecoder?
        let timeBaseSeconds: Double

        static let none = Track(streamIndex: -1, decoder: nil, timeBaseSeconds: 0)
    }

    private let lock = NSLock()
    private var track: Track = .none
    private var _generation: UInt64 = 0

    /// The track and the generation it was set in, read together.
    func read() -> (track: Track, generation: UInt64) {
        lock.lock()
        defer { lock.unlock() }
        return (track, _generation)
    }

    var generation: UInt64 {
        lock.lock()
        defer { lock.unlock() }
        return _generation
    }

    /// Sets the track and returns the new generation.
    @discardableResult
    func change(to newTrack: Track) -> UInt64 {
        lock.lock()
        defer { lock.unlock() }
        track = newTrack
        _generation &+= 1
        return _generation
    }
}

/// One audio stream's codec parameters, copied on the main actor before the live reader starts, so a
/// track opened mid-session never reads the live `AVStream.codecpar` the reader's `av_read_frame` may
/// be rewriting (the same race `RingStillDecoder` copies its parameters to avoid).
final class AudioCodecParametersCopy: @unchecked Sendable {
    let pointer: UnsafeMutablePointer<AVCodecParameters>
    let timeBase: AVRational

    init?(stream: UnsafeMutablePointer<AVStream>) {
        guard let source = stream.pointee.codecpar, let copy = avcodec_parameters_alloc() else { return nil }
        guard avcodec_parameters_copy(copy, source) >= 0 else {
            var p: UnsafeMutablePointer<AVCodecParameters>? = copy
            avcodec_parameters_free(&p)
            return nil
        }
        pointer = copy
        timeBase = stream.pointee.time_base
    }

    var timeBaseSeconds: Double {
        timeBase.den > 0 ? Double(timeBase.num) / Double(timeBase.den) : 0
    }

    deinit {
        var p: UnsafeMutablePointer<AVCodecParameters>? = pointer
        avcodec_parameters_free(&p)
    }
}
