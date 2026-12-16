import Foundation

/// Folds PTS discontinuities into one continuous timeline, in seconds, for the software host's two
/// demux loops (the live reader that fills the DVR ring, and the combined loop for live-only and
/// forward-only sources).
///
/// **What it does.** Each stream's raw PTS is compared with its previous raw PTS; a jump of at
/// least `thresholdSeconds` in either direction may be a seam (encoder restart, chunked-archive
/// boundary, or a 33-bit MPEG-TS wrap the demuxer did not absorb). The difference between the
/// jumped value and the expected continuation is accrued into an offset that is subtracted from
/// every later timestamp, so the jumped packet lands one interval after the one before it.
///
/// **Per stream across a seam.** Audio and video never cross a seam on the same packet: at a 33-bit
/// wrap the two streams wrap up to a few hundred milliseconds apart, and at a programme boundary
/// they restart apart too. A stream therefore adopts an offset only once ITS OWN raw timestamps
/// have crossed the seam: audio keeps its old offset until its own jump, then takes the video's
/// current one (so audio stays exactly aligned with video rather than accumulating a sub-frame
/// error per seam). If audio crosses first it carries a provisional offset of its own until the
/// video seam arrives, then adopts the video's.
///
/// **A jump is a seam only once it is confirmed.** A weak aerial channel delivers PES headers
/// whose timestamp has one flipped bit: one packet (or the few audio frames FFmpeg's parser
/// interpolates from one PES) 2^31 ticks (23,861 s) or some other power of two away from its
/// neighbours, followed at once by packets back on the stream's own clock. The first version of
/// this fold took every jump as a seam on the packet that made it, and counted the jump back as a
/// second seam. For the video that came out right (the two cancel), but it raised the video's seam
/// count, and the audio rule above then read the audio stream's next jump (its OWN outlier) as
/// "the video crossed this seam already" and took the video's offset, which was back at zero: the
/// audio outlier went into the DVR ring unfolded, 23,861 s ahead, the ring took it as its new
/// edge and evicted everything, and the next audio packet set a provisional offset that kept every
/// later audio packet 23,861 s ahead of the picture (the sound played on, the picture never came
/// back). Its seam log line never appeared because it was written once per session, for the video
/// only, and the audio fold writes none.
///
/// Now a jump opens a PENDING seam: the packets on the new clock are folded with the tentative
/// offset (so a real seam costs nothing while it is confirmed), and the seam is committed only
/// once `confirmPackets` good packets of that stream have followed it on the new clock. A packet
/// back on the old clock first discards it as an outlier, and the offset, the seam count and the
/// other stream are untouched. Only committed seams count for the audio rule, and audio adopts the
/// video's offset only when its own measured jump agrees with it within the threshold.
///
/// **Corrupt packets decide nothing while good ones are around.** A packet FFmpeg flagged
/// `AV_PKT_FLAG_CORRUPT` is folded on whichever clock it is continuous with (or placed at the
/// continuation when it fits neither), and never opens, confirms or discards a seam. Some muxes
/// have EVERY packet of a stream flagged (a "PES packet size mismatch" on each audio PES); left
/// out entirely, such a stream would never be folded and a wrap or a clock reset would part its
/// sound from the picture by the whole jump. So once a stream has had `corruptTrustPackets`
/// corrupt packets in a row (about 2 s of audio or video) with no good one, its corrupt packets
/// are judged as good ones until the next good packet arrives.
///
/// Streams that are neither video nor audio (embedded subtitles on their way to the packet store)
/// have no continuity of their own to judge and follow the video's committed offset.
///
/// Cost per packet: a few comparisons, no allocation. Pure value type, no locking: each demux loop
/// owns one instance on its own thread.
struct LiveTimelineFold {
    /// Threshold mirrors the native producer's: a jump smaller than this is jitter, not a seam.
    static let thresholdSeconds = 10.0

    /// Good packets of one stream on the new clock that make a jump a seam: about half a second of
    /// 30 fps video or AC-3 audio. Longer than any run FFmpeg's parser interpolates from one PES,
    /// and a real seam loses nothing while it waits (its packets are already folded tentatively).
    static let confirmPackets = 16

    /// Corrupt packets in a row, with no good one, after which a stream's corrupt packets are
    /// judged as good ones: about two seconds of 30 fps video or AC-3 audio.
    static let corruptTrustPackets = 64

    struct Seam: Equatable {
        let previousRawSeconds: Double
        let rawSeconds: Double
        let deltaSeconds: Double
        let offsetSeconds: Double
    }

    /// What one packet did to the timeline, for the caller's log line.
    enum Event: Equatable {
        /// A jump held for `confirmPackets`: a real discontinuity, now committed.
        case confirmed(Seam)
        /// A jump the stream came back from: an outlier. `packets` is how many good packets sat
        /// on the outlier's clock; `seam.offsetSeconds` is the tentative offset that was dropped.
        case discarded(Seam, packets: Int)
    }

    struct Result: Equatable {
        let folded: Double
        /// A jump opened on this packet (tentative). The combined loop flushes its decoders here.
        let seam: Seam?
        let event: Event?
    }

    private struct Pending {
        let previousRaw: Double
        let firstRaw: Double
        var lastRaw: Double
        let offset: Double
        var count: Int
    }

    private struct StreamState {
        /// Last raw PTS accepted on the committed clock.
        var prevRaw = Double.nan
        var interval = 0.0
        /// Committed offset.
        var offset = 0.0
        /// Offset applied to this stream's last folded packet (tentative while a seam is pending).
        var applied = 0.0
        var pending: Pending?
        /// Number of video seams this stream's offset has caught up with.
        var adoptedSeams = 0
        /// Set when this stream crossed a seam BEFORE the video did and is carrying its own
        /// provisional offset; cleared when it adopts the video's.
        var provisional = false
        /// Corrupt packets since this stream's last good one.
        var corruptRun = 0

        /// Where a packet that fits no clock is placed: one interval after the last accepted one.
        var continuation: Double { prevRaw + (interval > 0 ? interval : 0) - offset }
    }

    private enum Step {
        case normal
        case opened(Seam)
        case held
        case confirmed(Seam)
        case stray
    }

    private var video = StreamState()
    private var audio = StreamState()
    private var videoSeams = 0

    /// The offset applied to the last video packet, which is the timeline's.
    var offsetSeconds: Double { video.applied }
    /// Seams the video stream has crossed and confirmed so far.
    var seamCount: Int { videoSeams }

    /// One packet of one stream. Returns the folded value, what happened, and (when a pending seam
    /// was discarded on the way) the discard.
    private static func step(_ s: inout StreamState, raw: Double, corrupt flagged: Bool)
        -> (folded: Double, step: Step, discarded: Event?) {
        let threshold = thresholdSeconds
        // The flag decides only while good packets are around (`corruptTrustPackets`).
        s.corruptRun = flagged ? s.corruptRun + 1 : 0
        let corrupt = flagged && s.corruptRun <= corruptTrustPackets
        guard !s.prevRaw.isNaN else {
            s.applied = s.offset
            // A first packet that is corrupt is passed through but is no reference.
            if !corrupt { s.prevRaw = raw }
            return (raw - s.offset, .normal, nil)
        }
        var discarded: Event?
        if var p = s.pending {
            if abs(raw - p.lastRaw) < threshold {
                // On the pending clock.
                s.applied = p.offset
                if corrupt { return (raw - p.offset, .held, nil) }
                p.count += 1
                p.lastRaw = raw
                if p.count >= confirmPackets {
                    s.offset = p.offset
                    s.prevRaw = raw
                    s.pending = nil
                    return (raw - s.offset, .confirmed(Seam(
                        previousRawSeconds: p.previousRaw, rawSeconds: p.firstRaw,
                        deltaSeconds: p.firstRaw - p.previousRaw, offsetSeconds: s.offset)), nil)
                }
                s.pending = p
                return (raw - p.offset, .held, nil)
            }
            if abs(raw - s.prevRaw) < threshold {
                // Back on the committed clock: the pending jump was an outlier. A corrupt packet
                // does not decide that; it is folded on the committed clock and the jump waits.
                if corrupt {
                    s.applied = s.offset
                    return (raw - s.offset, .stray, nil)
                }
                discarded = .discarded(Seam(previousRawSeconds: p.previousRaw, rawSeconds: p.firstRaw,
                                            deltaSeconds: p.firstRaw - p.previousRaw,
                                            offsetSeconds: p.offset),
                                       packets: p.count)
                s.pending = nil
                // Falls through to the ordinary handling below.
            } else if corrupt {
                // Fits neither clock and is corrupt: placed at the continuation, decides nothing.
                let folded = s.continuation
                s.applied = raw - folded
                return (folded, .stray, nil)
            } else {
                // A good packet on a third clock: it replaces the pending jump (a second outlier
                // inside the confirmation, or the stream's real new clock after one). Falls
                // through and opens a new pending seam from the committed clock.
                s.pending = nil
            }
        }
        let delta = raw - s.prevRaw
        if abs(delta) >= threshold {
            let expected = s.prevRaw + (s.interval > 0 ? s.interval : 0)
            if corrupt {
                let folded = expected - s.offset
                s.applied = raw - folded
                return (folded, .stray, discarded)
            }
            let tentative = s.offset + raw - expected
            s.pending = Pending(previousRaw: s.prevRaw, firstRaw: raw, lastRaw: raw,
                                offset: tentative, count: 1)
            s.applied = tentative
            return (raw - tentative, .opened(Seam(previousRawSeconds: s.prevRaw, rawSeconds: raw,
                                                  deltaSeconds: delta, offsetSeconds: tentative)),
                    discarded)
        }
        if delta > 0, !corrupt { s.interval = delta }
        s.prevRaw = raw
        s.applied = s.offset
        return (raw - s.offset, .normal, discarded)
    }

    /// Fold a VIDEO timestamp. Returns the folded value; `seam` when this packet opened a jump (the
    /// combined loop's decoder flush point), and `event` when a jump was confirmed or discarded.
    mutating func foldVideo(rawSeconds raw: Double, corrupt: Bool = false) -> Result {
        let r = Self.step(&video, raw: raw, corrupt: corrupt)
        switch r.step {
        case .opened(let seam):
            return Result(folded: r.folded, seam: seam, event: r.discarded)
        case .confirmed(let seam):
            videoSeams += 1
            return Result(folded: r.folded, seam: nil, event: .confirmed(seam))
        case .normal, .held, .stray:
            return Result(folded: r.folded, seam: nil, event: r.discarded)
        }
    }

    /// Fold an AUDIO timestamp against the audio stream's own continuity.
    mutating func foldAudio(rawSeconds raw: Double, corrupt: Bool = false) -> Double {
        foldAudioReporting(rawSeconds: raw, corrupt: corrupt).folded
    }

    /// `foldAudio`, with the confirmed or discarded jump for the caller's log line.
    mutating func foldAudioReporting(rawSeconds raw: Double, corrupt: Bool = false) -> Result {
        let r = Self.step(&audio, raw: raw, corrupt: corrupt)
        switch r.step {
        case .confirmed(let seam):
            // The audio's own jump is now a seam. Take the video's offset exactly when the video
            // has a seam the audio has not caught up with AND the two agree on its size; otherwise
            // carry the audio's own (provisional) until a video seam that agrees arrives.
            if videoSeams > audio.adoptedSeams,
               abs(video.offset - audio.offset) < Self.thresholdSeconds {
                audio.offset = video.offset
                audio.adoptedSeams = videoSeams
                audio.provisional = false
            } else {
                audio.provisional = true
            }
            audio.applied = audio.offset
            return Result(folded: raw - audio.offset, seam: nil, event: .confirmed(seam))
        case .normal:
            if audio.provisional, videoSeams > audio.adoptedSeams,
               abs(video.offset - audio.offset) < Self.thresholdSeconds {
                // The video seam this provisional offset was standing in for has arrived.
                audio.offset = video.offset
                audio.adoptedSeams = videoSeams
                audio.provisional = false
                audio.applied = audio.offset
                return Result(folded: raw - audio.offset, seam: nil, event: r.discarded)
            }
            return Result(folded: r.folded, seam: nil, event: r.discarded)
        case .opened(let seam):
            return Result(folded: r.folded, seam: seam, event: r.discarded)
        case .held, .stray:
            return Result(folded: r.folded, seam: nil, event: r.discarded)
        }
    }

    /// Offset, in seconds, to subtract from a timestamp of the given kind right now. Video and
    /// audio report the offset applied to their own last folded packet; anything else follows the
    /// video's committed offset.
    func offsetSeconds(isVideo: Bool, isAudio: Bool) -> Double {
        if isVideo { return video.applied }
        if isAudio { return audio.applied }
        return video.offset
    }
}
