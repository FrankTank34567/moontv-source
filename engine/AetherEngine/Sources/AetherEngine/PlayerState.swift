import Foundation
import CoreGraphics

/// The playback state of a `AetherEngine` instance.
public enum PlaybackState: Sendable, Equatable {
    /// No session: pre-load, or torn down via `stop()`. Distinct from `.ended` (see below).
    case idle
    case loading
    case playing
    case paused
    case seeking
    /// The source played to completion on its own. Terminal, like `.idle`, but reached by reaching
    /// end-of-media rather than by `stop()`. Surfaced on every backend (native / software / audio) so a
    /// host can run end-of-playback handling (mark-watched, autoplay-next, dismiss) without observing the
    /// AVPlayer directly, which is impossible on the software-decode path (#63). Cleared by the next
    /// `load(...)`. Transport calls (`seek`, `togglePlayPause`) are no-ops here; reload to replay.
    case ended
    /// Terminal failure carrying a human-readable message. The text is a payload, not a classification key:
    /// part of it is the engine's own sentence naming the cause, the rest is forwarded from the failure
    /// underneath (on the native paths `AVPlayerItem.error.localizedDescription`, which AVFoundation
    /// localizes into the device language). Bucket failures by `videoRoute`, `playbackPhase` and the
    /// furthest `startupProgress` checkpoint, and keep the string for the log.
    case error(String)
}

/// Internal rendering backend. Exposed read-only for diagnostic overlays; hosts must not branch on this value.
public enum PlaybackBackend: String, Sendable, Equatable {
    case none
    /// Removed in 1.0.0; reserved for hosts that still switch on it.
    case aether
    /// HLS-fMP4 over loopback to AVPlayer + AVPlayerLayer. Default for HEVC / H.264 / VP9.
    case native
    /// FFmpeg / dav1d + AVSampleBufferDisplayLayer. Used for AV1 on tvOS (no HW decoder).
    case software
    /// FFmpeg audio + AVSampleBufferAudioRenderer. No video pipeline.
    case audio
}

/// Which pipeline is actually serving the session (#321). `LoadOptions.nativeRemoteHLS` records what the
/// host asked for; the engine can change the effective route after that, and until now only a log line
/// said so. Observe `$videoRoute` for decisions that differ per pipeline, above all who owns subtitle
/// drawing: on `.remoteBypass` AVPlayer renders the origin's own legible renditions, on `.loopback` and
/// `.software` the host's renderer does.
///
/// Derived from `playbackBackend` + the session's effective options, never assigned on its own, so it
/// cannot drift from the running session (the `playbackPhase` arrangement, #85).
///
/// Route changes the host does not request:
/// - `.remoteBypass` -> `.loopback` when the #168 carriage watchdog finds no video track on a master
///   that advertises one, when the #199 memory routes a known such master straight onto the ingest, and
///   when the AE#268 probe classifies a VOD playlist as HEVC-in-MPEG-TS;
/// - `.loopback` -> `.remoteBypass` when AE#154 / AE#246 find an HLS playlist on the loopback path.
public enum VideoRoute: String, Sendable, Equatable {
    /// Nothing loaded, or the session was torn down.
    case none
    /// AVPlayer plays the origin URL directly (`LoadOptions.nativeRemoteHLS`). No demuxer, no local
    /// server: media selection, subtitle drawing and buffering all belong to AVFoundation.
    case remoteBypass
    /// Demuxer plus local HLS-fMP4 server feeding AVPlayer. The engine owns the source connection and
    /// the subtitle pipeline; this is the default video route.
    case loopback
    /// FFmpeg / dav1d into AVSampleBufferDisplayLayer.
    case software
    /// An audio-only session. There is no video pipeline to route.
    case audio

    /// Single point where a backend and the session's effective remote-HLS bit become a route.
    static func derive(backend: PlaybackBackend, nativeRemoteHLS: Bool) -> VideoRoute {
        switch backend {
        case .none, .aether: return .none
        case .native: return nativeRemoteHLS ? .remoteBypass : .loopback
        case .software: return .software
        case .audio: return .audio
        }
    }
}

/// What playback is doing right now, as one observable (#85). Derived from `state`, `isBuffering`,
/// `isSeeking`, and the reader network phase, so it can never desync from them. Observe `$playbackPhase`
/// instead of stitching `state == .loading` + `$isBuffering` + `$isSeeking` together, and instead of
/// regex-matching `EngineLog` for stall/reconnect, which is no longer necessary.
///
/// `.stalled(reconnecting:)` reports a source-connection problem (drop / 429 / 503 backoff) distinct from
/// `.rebuffering` (a healthy-connection buffer underrun). The associated value is `true` while the reader is
/// retrying and `false` once it has spent its ladder and handed the outcome to the producer's reopen, which
/// is still a dead source but no longer one being retried (#410). Not available on the direct AVPlayer-HLS
/// live path (no demuxer / reader): a reconnect there reads as `.rebuffering`.
public enum PlaybackPhase: Sendable, Equatable {
    case idle
    case loading
    case playing
    case paused
    case seeking
    case rebuffering
    case stalled(reconnecting: Bool)
    case ended
    case error(String)
}

/// Source-fetch network axis feeding `PlaybackPhase` (#85). `.flowing` covers normal delivery,
/// `.reconnecting` the `AVIOReader` stall / drop / backoff loop, `.exhausted` a ladder that ran out and left
/// the read (#410): the reader is gone, the producer's reopen owns the recovery, and until some reader
/// delivers again the source is still down. `.exhausted` is deliberately NOT `.flowing`: the dying reader
/// used to claim delivery on its way out purely so the next reader's gate could not strand the phase, which
/// reported a healthy source across the whole reopen window.
enum ReaderNetworkPhase: Sendable, Equatable {
    case flowing
    case reconnecting
    case exhausted
}

extension PlaybackPhase {
    /// Pure fold of the four playback axes into one phase, with fixed precedence
    /// (highest first): error > ended > idle > loading > stalled > seeking > rebuffering > playing/paused.
    ///
    /// The reader axis outranks `isSeeking` (#410). A seek cannot land over a source that stopped
    /// delivering, so the level stays up for the whole outage, and the seek doing it is not necessarily the
    /// host's: the producer's restart coalescer issues its own `nativeScrub` seeks while recovering, so the
    /// engine's recovery hid the outage it was recovering from, for as long as it lasted. A seek stays
    /// observable through `isSeeking` and `seekEvents`; the reader axis is observable nowhere else, which is
    /// the whole reason this phase exists. Over a delivering source nothing changes: the reader is
    /// `.flowing` and a seek reads `.seeking` exactly as before, and a seek that can land from cache over a
    /// reconnecting reader clears itself in milliseconds.
    static func derive(state: PlaybackState,
                       isBuffering: Bool,
                       isSeeking: Bool,
                       stall: ReaderNetworkPhase) -> PlaybackPhase {
        switch state {
        case .error(let message): return .error(message)
        case .ended:              return .ended
        case .idle:               return .idle
        case .loading:            return .loading
        case .playing, .paused, .seeking:
            switch stall {
            case .reconnecting: return .stalled(reconnecting: true)
            case .exhausted:    return .stalled(reconnecting: false)
            case .flowing:      break
            }
            if isSeeking { return .seeking }
            if isBuffering { return .rebuffering }
            return state == .paused ? .paused : .playing
        }
    }
}

/// Static snapshot of what the current display can present. Single source of truth shared with the host.
public struct DisplayCapabilities: Sendable, Equatable {
    public let supportsHDR: Bool
    public let supportsDolbyVision: Bool
    public let supportsHDR10: Bool
    public let supportsHLG: Bool

    public init(supportsHDR: Bool, supportsDolbyVision: Bool, supportsHDR10: Bool, supportsHLG: Bool) {
        self.supportsHDR = supportsHDR
        self.supportsDolbyVision = supportsDolbyVision
        self.supportsHDR10 = supportsHDR10
        self.supportsHLG = supportsHLG
    }
}

/// Deinterlacer selection for the software-decode path (interlaced MPEG-2 / VC-1 / MPEG-4, and
/// interlaced H.264, which routes software because AVPlayer does not deinterlace, #107 /
/// `VideoRoutingPolicy`).
public enum DeinterlaceMode: String, Sendable, Equatable {
    /// yadif_videotoolbox (Metal compute over VideoToolbox frames) when the linked FFmpeg build
    /// ships it AND a Metal device exists at runtime; otherwise falls back to software bwdif.
    /// The hardware path also skips the sws_scale copy: the filter sink emits IOSurface-backed
    /// CVPixelBuffers that go straight to the renderer.
    case auto
    /// Force the software bwdif/yadif path (previous engine behavior).
    case software
}

/// Output cadence of the HARDWARE deinterlacer (`DeinterlaceMode.auto` when the hw graph engages).
/// The software fallback always runs frame-rate: doubling sws_scale + CPU bwdif for field-rate
/// output is the wrong trade without the GPU, and a fallback should not change cost class.
public enum DeinterlaceFieldRate: String, Sendable, Equatable {
    /// One output frame per FIELD (25i -> 50p, 29.97i -> 59.94p): full temporal resolution,
    /// smoother motion. Default for the hardware path.
    case field
    /// One output frame per FRAME (25i -> 25p): halves filter output, matches the sw path.
    case frame
}

/// Live-join latency profile for loopback live sessions (`LoadOptions.liveJoinProfile`, AetherEngine#195).
public enum LiveJoinProfile: Sendable, Equatable {
    /// Historical behavior: ~4s segment cut target, served TARGETDURATION >= 6, live-edge holdback
    /// (and with it the first-manifest startup cushion, AE#189) >= 18s. The first playlist always
    /// waits for the full advertised holdback.
    case standard
    /// Channel-zapping profile: cut live segments at every keyframe past 0.5s, so TARGETDURATION and
    /// holdback collapse to the source keyframe cadence. The first playlist prefers the full holdback,
    /// but after two finalized segments a strict-realtime source gets one observed-segment grace,
    /// clamped to 0.5...2.0s, before a shallow first window is served. That bounded start can produce
    /// one early -16832 warning or a short rebuffer.
    case fastZap
}

/// Options for `AetherEngine.load(url:options:)`. All flags default to safe values.
public struct LoadOptions: Sendable, Equatable {
    /// Diagnostic lever: omit BT.2020 / transfer / YCbCr matrix from AVDisplayCriteria so AVPlayer re-reads color from the bitstream. Default off.
    public var omitCriteriaColorExtensions: Bool
    /// Skip display-criteria handshake entirely. For previews and `aetherctl` where no panel exists. Default off.
    public var suppressDisplayCriteria: Bool
    /// Extra HTTP headers for HEAD probe, Range chunks, side-demuxer fetches. On the loopback paths they are NOT forwarded to AVPlayer (it hits the local server); on `nativeRemoteHLS` they ride into the AVURLAsset so header-enforcing origins (IPTV Referer / User-Agent / Authorization) work (#119). Forwarded to `selectSidecarSubtitle` by default; pass explicit headers to override (#32). Credential headers (`Authorization`, `Cookie`, `X-Emby-Token`, `X-MediaBrowser-Token` ...) on the engine's own fetches go to the loaded URL's origin only: a redirect target, a playlist-named segment / variant / key / rendition, or a defaulted sidecar on another host gets the other headers without them (`RedirectHeaderPolicy`). AVPlayer's own requests on `nativeRemoteHLS` are AVFoundation's and are not scoped. Default empty.
    public var httpHeaders: [String: String]

    /// Diagnostic lever: force dvh1 codec tags + master playlist regardless of display capability. OFF by default: non-DV displays route DV through the media playlist (no master) so AVPlayer auto-tonemaps the HEVC base layer (only path that avoids AVFoundationErrorDomain -11868 on tvOS 26). AetherEngine#4.
    public var keepDvh1TagWithoutDV: Bool

    /// Mirror of `AVDisplayManager.isDisplayCriteriaMatchingEnabled`. Default `true`. When `false`, engine routes HDR sources through the media playlist (auto-tonemap path) because AVKit cannot switch the panel.
    public var matchContentEnabled: Bool

    /// Mirror of `UIScreen.main.currentEDRHeadroom > 1`. Default `false` (conservative SDR branch). When in HDR, master playlist VIDEO-RANGE=PQ and SUPPLEMENTAL-CODECS=dvh1 are accepted upfront for the HDR10-to-DV upgrade.
    public var panelIsInHDRMode: Bool

    /// Bridge encoder for codecs that cannot stream-copy into fMP4 (TrueHD, DTS, DTS-HD MA, MP3, Opus, EAC3-from-MKV-without-dec3-extradata).
    ///
    /// - `.surroundCompat` (default): EAC3 128 kbps/ch. Works on soundbars (Sonos Arc, Samsung HW-Q, Bose). Lossy; caps 7.1 to 5.1.
    /// - `.lossless`: FLAC up to 7.1. Needs a sink that accepts multichannel LPCM (Denon / Marantz / NAD AVRs); stereo-only routes silently downmix.
    public var audioBridgeMode: AudioBridgeMode

    /// Treat the source as a live stream. `seek(to:)` becomes a no-op; `isLive` surface reflects this for host UIs. Set explicitly: auto-detection from `probe.durationSeconds == 0` is too noisy (VOD MKVs with broken duration headers). Default `false`.
    public var isLive: Bool

    /// Lean audio-only path (FFmpeg + AVSampleBufferAudioRenderer): skips video probe, display-criteria handshake, HLS/muxer/loopback stack. Also set automatically when the probe finds no video stream. Default `false`.
    public var audioOnly: Bool

    /// DVR rewind window in seconds; nil = live-only (seek is a no-op). Engine retains roughly this much past content disk-backed. Suggested default: 1800. Ignored when `isLive == false`. Default nil.
    public var dvrWindowSeconds: Double?

    /// Byte budget for the software path's DVR ring, alongside `dvrWindowSeconds`: the ring evicts
    /// from the head on whichever bound cuts deeper, keyframe-aligned, so a device whose tmp volume
    /// is the real limit can hold a window as long as a programme without the disk deciding for it.
    /// nil (default) keeps time-only retention. Read `dvrBytesRetained` and
    /// `dvrIngestBytesPerSecond` to size it from what the source delivers. Software path only;
    /// ignored when `isLive == false` or `dvrWindowSeconds` is nil.
    public var dvrByteBudget: Int64? = nil

    /// The live source is a FILE that is still being written (an in-progress recording served with
    /// byte ranges, or a local file), so running out of bytes is not the end. The reader re-requests
    /// the frontier every quarter second (a 416 there means "not grown yet", never "ask for byte
    /// zero"), nothing it does at the frontier counts as a stall, and the session ends, by draining
    /// the ring to the true end, only when the host calls `withdrawGrowingSource()` (the timer
    /// ended) or no byte has arrived for `growingSourceDeadlineSeconds`. Pair with `isLive: true`,
    /// a `dvrWindowSeconds` at least the booked length and a `dvrByteBudget`. Requires an origin
    /// that honours `Range` on the growing file; a 200 to a nonzero offset is rejected. Software
    /// path (the reader/feeder split); the native path's own reopen logic is unchanged. Default `false`.
    public var growingSource: Bool = false

    /// Seconds without a delivered byte after which a `growingSource` is taken to have ended,
    /// measured from the last byte the origin delivered. Default 90, longer than the 30 s the
    /// server's own progressive file stream waits, so the server gives up on a stopped recording
    /// before the engine does. Ignored unless `growingSource` is true.
    public var growingSourceDeadlineSeconds: Double = 90

    /// Physical byte to open a `growingSource` at, for a head start longer than the ring budget
    /// (opening a three hour recording two and a half hours in): the reader starts there instead of
    /// reading the first hours only to evict them, rounds forward to a transport-stream packet
    /// boundary, and presents that point as byte zero to the demuxer. Session time zero is the first
    /// packet read from there. nil (default) opens at the start. Ignored unless `growingSource` is true.
    public var initialByteOffset: Int64? = nil

    /// Seconds of programme the live reader may ingest per wall-clock second while it is more than
    /// a minute ahead of the viewer (a long head start into a growing recording), so a two hour head
    /// start lands in fifteen minutes at 8 instead of running the demuxer at line rate against the
    /// decoder. Never engages within a minute of the edge, so an ordinary live channel is untouched.
    /// nil (default) leaves the reader unpaced; a `growingSource` session with nil uses 8. Software
    /// DVR ring sessions only.
    public var ingestPaceFactor: Double? = nil

    /// Holds a `growingSource`'s reader at most this many seconds of programme ahead of the viewer,
    /// and at most half the `dvrByteBudget` in ring bytes, instead of letting it run to the file's
    /// end. The ring then holds what the viewer has watched since the open plus the bound ahead,
    /// so a host that reopens the file wherever the viewer aims (anywhere from the recording's start
    /// to live) never needs a ring as long as the recording. A seek past the bound moves the viewer
    /// and the reader follows; with the viewer at the edge it never holds. nil (default) keeps the
    /// reader free to run to the end, paced by `ingestPaceFactor`. Ignored unless `growingSource`
    /// is true. Software DVR ring sessions only.
    public var growingReadAheadSeconds: Double? = nil

    /// The DVR window on the software path (the packet ring), when it should differ from
    /// `dvrWindowSeconds`. The loopback route's segment cache keeps at most its own retention budget
    /// (`HLSVideoEngine.sessionRetentionBudgetBytes`, 2 GiB or a quarter of free space), so a window
    /// longer than that would be advertised and not held there, while the packet ring is bounded by
    /// `dvrByteBudget` and can keep a longer one. Applied once the route is known: the software
    /// route uses this, every other route `dvrWindowSeconds`. nil (default) uses `dvrWindowSeconds`
    /// everywhere. Ignored unless `isLive` and `dvrWindowSeconds` are set.
    public var softwareDvrWindowSeconds: Double? = nil

    /// LL-HLS blocking-reload (`#EXT-X-SERVER-CONTROL:CAN-BLOCK-RELOAD`) override for live loopback sessions.
    /// nil (default) = auto: for a `LiveIngestSourceInfo` custom reader the engine derives eligibility from
    /// the OBSERVED upstream arrival cadence (off until sustained discipline is proven, permanently off once
    /// a burst is seen), so a relay/IPTV origin that advertises a normal TARGETDURATION but delivers segments
    /// in irregular batches no longer loops on `-15410`; for a plain-`url:` live source with no cadence signal
    /// (e.g. a Jellyfin real-time transcode) it stays on. `true`/`false` force it regardless of cadence. The
    /// TARGETDURATION floor still tracks observed cadence either way. Ignored for `nativeRemoteHLS` and VOD.
    /// Default nil (AetherEngine#167).
    public var liveBlockingReload: Bool? = nil

    /// Live-join latency profile for loopback live sessions (raw TS over HTTP, live ingest). `.standard`
    /// (default) cuts ~4s segments, so the served TARGETDURATION lands at >= 6 and the spec-mandated
    /// live-edge holdback (`HOLD-BACK` >= 3 x TARGETDURATION, RFC 8216bis) the first manifest is gated on
    /// (AE#189) becomes >= 18s, which a strict-realtime origin can only fill in wall-clock time (10-18s of
    /// black on an IPTV zap). `.fastZap` cuts at every keyframe past 0.5s instead: segments quantize to the
    /// source keyframe cadence, TARGETDURATION follows the real GOP length, and the holdback shrinks with
    /// it. The first serve still prefers the full holdback, but after two finalized segments a
    /// strict-realtime source gets one observed-segment grace clamped to 0.5...2.0s, then may serve a
    /// shallow first window. This bounds black-screen startup but may produce one early `-16832` or a
    /// short rebuffer. `.standard` retains the full-holdback guarantee. A smaller TARGETDURATION also
    /// tightens AVPlayer's unchanged-playlist patience and live-edge buffer, so an origin that stalls or
    /// bursts mid-stream is likelier to rebuffer or error; opt in for zapping UX, keep `.standard` for
    /// lean-back viewing. Ignored for `nativeRemoteHLS` and VOD. Default `.standard`
    /// (AetherEngine#195/#208).
    public var liveJoinProfile: LiveJoinProfile = .standard

    /// Fixed startup cushion, in seconds of content, for a loopback live source that delivers at exactly
    /// real time with short holes (a channel whose origin never front-loads, so the cushion the first
    /// manifest is served with is the only cushion the session will ever have). nil (default) keeps the
    /// profile's own gate unchanged.
    ///
    /// When set:
    /// - The first live manifest is held until the window carries at least this much content (and at
    ///   least two segments), whatever the source GOP length. Under `.fastZap` this REPLACES the
    ///   3 x TARGETDURATION-or-bounded-grace rule, so a 1 s GOP source no longer starts with about 3 s
    ///   and a long-GOP source no longer waits out the grace once two segments already exceed it.
    ///   Under `.standard` it is an extra floor on top of the full holdback.
    /// - Under `.fastZap` the live cut target is `HLSVideoEngine.cushionedLiveCutTargetSeconds` (1 s)
    ///   instead of 0.5 s, so TARGETDURATION is at least 2 s: the served HOLD-BACK (3 x TD) stays
    ///   inside the cushion for 1 to 2 s GOP sources, and AVPlayer's unchanged-playlist patience and
    ///   the blocking-reload hold (3 x TD) double from 3 s to 6 s across a source hole.
    /// - The loopback AVPlayer item's `preferredForwardBufferDuration` is raised from 4 s to this value
    ///   (never below 4 s), on the initial load and on the #65 item reload and #98 media fallback, so
    ///   AVPlayer may hold the whole cushion in memory rather than 4 s of it
    ///   (`LiveEdgePolicy.loopbackForwardBufferSeconds`).
    ///
    /// Clamped to `LiveEdgePolicy.startupCushionRange` (1...20 s; the first-serve gate itself gives up
    /// at 30 s). Ignored for VOD and `nativeRemoteHLS`.
    public var liveStartupCushionSeconds: Double? = nil

    /// A live channel on the `nativeRemoteHLS` bypass played over a weak link (Moon TV round 12, away
    /// from home on cellular): AVPlayer holds this many seconds behind the live edge
    /// (`AVPlayerItem.configuredTimeOffsetFromLive`, `automaticallyPreservesTimeOffsetFromLive` false, so a
    /// rebuffer never skips ahead toward the edge) and keeps `remoteLiveBufferSeconds` ahead
    /// (`preferredForwardBufferDuration`, instead of the bypass's system-adaptive 0); each stall moves
    /// the hold further back (`RemoteLiveOffsetPolicy`). A hiccup on the link is then absorbed instead
    /// of emptying a one-segment buffer. nil (default) keeps the bypass as it was. Ignored for VOD and
    /// every loopback path.
    public var remoteLiveOffsetSeconds: Double? = nil

    /// With `remoteLiveOffsetSeconds` (a weak link, round 12): the forward buffer asked of AVPlayer, how
    /// much further back each stall moves the hold, and the furthest behind live it goes
    /// (`RemoteLiveOffsetPolicy`). nil: the buffer is the offset and stalls move nothing.
    public var remoteLiveBufferSeconds: Double? = nil
    public var remoteLiveStallStepSeconds: Double? = nil
    public var remoteLiveMaxOffsetSeconds: Double? = nil

    /// Floor, in seconds, for the served `#EXT-X-TARGETDURATION` of a loopback live session whose source the
    /// host knows delivers in bursts: an origin that hands over about ten seconds of programme at once and
    /// then nothing for ten seconds (a relay pulling a 10 s-segment HLS upstream and remuxing it to TS, read
    /// over plain `url:` or as a `growingSource` recording, where the engine has no arrival-cadence signal
    /// of its own before the first manifest). nil (default) keeps today's derivation.
    ///
    /// The TARGETDURATION is sealed with the first live manifest, so the floor has to be known at load; the
    /// live-ingest path learns it from the upstream playlist instead (`LiveCadencePolicy`, AetherEngine#167).
    /// With it set to the delivery interval:
    /// - AVPlayer's live-edge holdback (3 x TD) is three deliveries, so it joins far enough back that the
    ///   next delivery always lands before the buffer runs out;
    /// - the LL-HLS blocking-reload hold (3 x sealed TD) outlasts the gap, so the held `?_HLS_msn=` request
    ///   is answered by the next segment instead of a 503 every cycle (field trace 2026-09-27: 9 s hold
    ///   against a 10 s gap, `-16849` and `playbackStalled` every delivery);
    /// - AVPlayer's unchanged-playlist patience (1.5 x TD) covers the gap.
    /// The first-serve gate follows the same TD, so a strict-realtime source takes the fastZap bounded
    /// grace rather than waiting out the full holdback. Clamped to
    /// `LiveEdgePolicy.hostTargetDurationFloorRange` (1...15 s). Ignored for VOD and `nativeRemoteHLS`.
    public var liveTargetDurationFloorSeconds: Double? = nil

    /// AVPlayer item from the remote URL directly (Jellyfin live `master.m3u8`): no demuxer probe, no loopback. AVPlayer manages live edge / reconnect. Pair with `isLive: true`. Default `false`.
    public var nativeRemoteHLS: Bool

    /// Reroute a live `nativeRemoteHLS` session onto the loopback live-ingest path when AVPlayer reaches
    /// readyToPlay but never builds a video track for a master that advertises one. That signature means
    /// the master delivers HEVC in MPEG-TS segments, which AVFoundation's HLS demuxer does not support
    /// (the HLS Authoring Spec sanctions HEVC only in fMP4); the ingest path remuxes TS to fMP4 and plays
    /// the same stream. Live-only; finite HEVC-in-MPEG-TS VOD is classified before the native mount and
    /// uses the seekable #268 ingest instead. `httpHeaders` ride along onto the ingest fetches. Default
    /// `true` (AetherEngine#168).
    ///
    /// AE#293: the same verdict is also read off the source while the mount runs (the playlist plus the
    /// head of one segment), so the reroute no longer waits out the watchdog grace and a media playlist
    /// URL with no master to judge is covered as well. That read is gated on the master advertising a
    /// codec sanctioned in fMP4 only, so an H.264 channel never spends the requests; this flag disables
    /// it along with the watchdog.
    public var nativeRemoteHLSIngestFallback: Bool

    /// Emit raw ASS event lines (`ReadOrder,Layer,Style,...,Text` including override tags) instead of plain-text extraction. Opt-in for hosts that render ASS styling themselves; pair with `TrackInfo.assHeader`. Only affects ASS / SSA codecs. Default `false` (AetherEngine#30).
    public var preserveASSMarkup: Bool

    /// Declare a mov_text track in the init moov so text subtitles survive PiP / AirPlay / external display via AVMediaSelection. Bitmap codecs (PGS / DVB / DVD) excluded automatically. Default `false` (#55).
    public var prepareNativeSubtitles: Bool = false

    /// Start the native WebVTT subtitle readers eagerly at load (instead of lazily on `setNativeSubtitleSelected`), so the `/subs_N_M.vtt` segments are already populated when AVKit fetches them under a host-independent selection (e.g. an `EXT-X-MEDIA ... DEFAULT=YES` rendition that AVKit auto-selects). Equivalent to a fully-populated static VOD subtitle file. Only meaningful with `prepareNativeSubtitles`. Default `false` (Sodalite#32 probe).
    public var eagerNativeSubtitleReaders: Bool = false

    /// Confirm E-AC-3 JOC (Dolby Atmos) on this session's audio tracks, so `audioTracks` carries an honest
    /// `TrackInfo.isAtmos` for a badge instead of the pre-decode guess. No container reliably declares JOC, so
    /// this runs the same bounded decode pass as `AetherEngine.probeDetectingAtmos` (see `AtmosDetectionOptions`
    /// for the caps) on a second handle to the source, once per E-AC-3 track, and republishes `audioTracks` as
    /// tracks confirm. It starts only after the session is up and runs at utility priority, so it never delays
    /// the first frame. Skipped for live sources and for forward-only custom readers, which cannot be re-read.
    /// Default `false` (#214 follow-up).
    public var confirmAtmos: Bool = false

    /// Preferred subtitle languages (ISO 639-1/2) used ONLY to choose which native WebVTT rendition is marked DEFAULT=YES in the master, so a host-selected legible track renders (AVKit hides a non-default legible selection as mute-only). Read back as `nativeSubtitleDefaultOrdinal`. Unlike `preferredSubtitleLanguages` this does NOT auto-activate the host-overlay subtitle path, so it won't double up with the native render. Default empty (Sodalite#32).
    public var nativeSubtitlePreferredLanguages: [String] = []

    /// The origin fabricates range answers: any `Range: bytes=X-` gets a plausible-looking
    /// `206 Content-Range: bytes X-.../total`, but the body is positioned on a coarse internal
    /// chunk boundary rather than byte X (IPTV timeshift/catch-up archives are the motivating
    /// case; a device trace showed ~1.9 s of content lost at every 32 MB range rotation, heard
    /// as a once-a-minute audio desync). Headers cannot expose the lie, so this is a caller
    /// declaration, not a probe. Only byte 0 is addressable: the reader runs its forward-only
    /// streaming mode on one long-lived unranged GET - no bounded-range windowing, no
    /// suffix/tail probes, no detour fills, no byte-offset reconnects - and the demuxer's pb is
    /// non-seekable, so byte seeking is unavailable and a dropped connection surfaces as a read
    /// error (EOF would read as end-of-media) for the host to re-request. FFmpeg's tail-read
    /// duration estimate is skipped with the rest of the ranged reads; pair with
    /// `declaredDurationSeconds` on VOD or the load fails with `zeroDuration`. Default `false`.
    public var sequentialOrigin: Bool = false

    /// Most requests the reader may have open against this source's origin at once, across every
    /// path it fetches on (the pump's ranges, detour blocks, size probes, the tail prefetch and the
    /// subtitle side reader), AE#377.
    ///
    /// nil (default) means the engine counts but does not cap, and lowers the ceiling on its own if
    /// the origin answers 429/503/509. Set it when the provider states a limit: some CDNs meter
    /// concurrency per signed link and document it ("one connection for large downloads"), and
    /// being told beats being refused a few times first. `1` serialises everything and additionally
    /// switches off the speculative parallel paths, which exist only to overlap with the pump.
    ///
    /// Not a `URLSession` connection cap, deliberately. `httpMaximumConnectionsPerHost` bounds TCP
    /// connections per session, and over HTTP/2 every request of a session is multiplexed onto one
    /// of them, so such a cap bounds nothing while the origin still counts the requests. This
    /// counts requests. The engine logs the negotiated protocol once per origin, so a report can
    /// say which case an origin is.
    public var maxConcurrentSourceRequests: Int? = nil

    /// Trusted media duration in seconds, overriding the container/estimate-derived value (same
    /// trust family as the disc MPLS/IFO override, AE#105). Required alongside
    /// `sequentialOrigin` for VOD sources: with the tail read gone the demuxer resolves no
    /// duration, and the caller usually knows the real one (an IPTV catch-up request names its
    /// window length outright). nil keeps the demuxer's own value. Default nil.
    public var declaredDurationSeconds: Double? = nil

    /// Caller-bounded demux probe budget in bytes, mapped to `AVFormatContext.probesize` for the main playback open. nil keeps the engine default (50 MB). A smaller value speeds `find_stream_info` on slow remote sources whose sparse streams (PGS, mjpeg cover art) would otherwise read to the full budget. An over-tight budget fails OPEN, not closed: `find_stream_info` still returns success with a logged warning, so the session loads with late-resolving tracks silently missing rather than throwing a load error. The value is written to the context verbatim (FFmpeg's AVOption floor of 32 is bypassed), so validate track presence after load if you set this aggressively. The routing `probe(url:)` API and still extraction keep the full budget; the embedded subtitle side-demuxer caps its own probe (it only needs codec ids, not resolved sparse tracks) and tightens to this value when it is smaller (#76). Default nil (#68).
    public var probesize: Int64?

    /// Caller-bounded demux probe budget in microseconds, mapped to `AVFormatContext.max_analyze_duration` for the main playback open. nil keeps the engine default (60 s). Pass a positive value to set an explicit cap; do NOT pass `0` expecting "no cap": FFmpeg maps `0` to a container-dependent heuristic (~5-7 s for MPEG-TS, longer elsewhere) that is SHORTER than the engine's 60 s default. Same scope and fail-open trade-off as `probesize`. Default nil (#68).
    public var maxAnalyzeDuration: Int64?

    /// Ordered audio-language preference (ISO 639-1 / 639-2 codes or English names, e.g. `["en", "de"]`). When non-empty and no explicit `audioSourceStreamIndex` is passed to `load`, the engine resolves the first-frame audio track from its single internal probe: the first track whose language matches an entry (preferences scanned in order, case-insensitive, ISO 639-1/2 B+T and English-name synonyms), falling back to the container default when none match. This lets a host honor a saved language preference on the first frame from one open, instead of probing separately or reloading via `selectAudioTrack` after load (#72). An explicit `audioSourceStreamIndex` still wins. Default empty.
    public var preferredAudioLanguages: [String]

    /// Ordered subtitle-language preference (ISO 639-1 / 639-2 codes or English names, e.g. `["en", "de"]`).
    /// When non-empty, at the end of a successful load the engine activates the best subtitle track whose
    /// language matches a preference (preferences scanned in order, case-insensitive, ISO 639-1/2 B+T and
    /// English-name synonyms; within the matched preference, full subtitles rank over SDH / forced /
    /// commentary and text over bitmap, from container dispositions); no match leaves subtitles OFF (the
    /// default). This drives the host-overlay
    /// path (`subtitleCues`, equivalent to a `selectSubtitleTrack` call) and publishes the resolved track
    /// via `activeSubtitleTrackIndex`. Where `preferredAudioLanguages` saves a real cost (its track is muxed
    /// into the loopback HLS at the first frame, so a late pick forces a pre-probe or reload), this is pure
    /// convenience: subtitles are activated post-load by a side demuxer at no reload or pre-probe cost, so it
    /// only spares a host from language-matching `subtitleTracks` itself. A later host `selectSubtitleTrack`
    /// / `clearSubtitle` overrides
    /// it. Independent of `prepareNativeSubtitles`, whose default selection stays host-driven via
    /// `setNativeSubtitleSelected`. Default empty (#73).
    public var preferredSubtitleLanguages: [String]

    /// External subtitle files to register at load (AetherEngine#88). Each appears in
    /// `subtitleTracks` (id = `externalSubtitleTrackIDBase` + array index, `isExternal == true`),
    /// participates in `preferredSubtitleLanguages` ranking, and, with `prepareNativeSubtitles`,
    /// joins the native WebVTT rendition (PiP). Tracks added later via `addExternalSubtitleTrack`
    /// are overlay-only until the next load. Default empty.
    public var externalSubtitles: [ExternalSubtitleTrack]

    /// Forward-buffer window of the loopback HLS session, in segments (one segment ~ 4 s): how far the
    /// producer may race ahead of the playhead AND how many forward segments the on-disk cache keeps
    /// resident (the two are coupled by construction, see `SegmentCache`). Larger values buffer more of
    /// the source up front (network-dropout robustness) at the cost of disk (segments are disk-backed,
    /// mmap reads) and ahead-of-time demux work: 4K HEVC runs ~ 10 MB per segment, so 150 segments can
    /// occupy ~ 1.5 GB on disk. The engine clamps to 4...2700 (below 4 AVPlayer's own ~ 5-7-segment
    /// prefetch would starve, see `LiveWindowSizing.minSafeSegments`; 2700 ~ 3 h is a sanity bound that
    /// covers a whole feature film, so a host's "buffer without limit" option can pass `Int.max`).
    /// Beyond the historical 150 the real bound is bytes, not segments: the prefetch runs until it
    /// fills the session retention budget (a quarter of the tmp volume's free space, see
    /// `HLSVideoEngine.sessionRetentionBudgetBytes`) and then tracks the playhead, so a large window
    /// buffers as much of the source as safely fits rather than a fixed count (#207). nil keeps the
    /// historical default of 10 (~ 40 s). Ignored for `nativeRemoteHLS`, where AVPlayer talks to the
    /// remote server directly.
    public var forwardBufferSegments: Int?

    /// Autostart at load completion. Default `true`: every load path ends in `host.play()` and a
    /// `.playing` state (current behavior, byte-identical). Set `false` to mount PAUSED: a host that
    /// holds a pause at mount (synchronized-start lobby that loads several devices and starts them on
    /// a signal, or a hold-at-mount / resume prompt) no longer eats an engine-initiated resume it has
    /// to claw back. With `false` the load skips the terminal `host.play()` (and, on the native VOD
    /// path, the SDR->HDR cold-start readiness gate, which is an autostart-path recovery), leaves
    /// `playIntent` false, and settles `.loading -> .paused` via the existing `host.$isReady`
    /// waypoint; the host resumes later with `play()`. Same declared-vs-real family as #122/#123 (#124).
    public var autoplay: Bool = true

    /// Teletext caption page for `dvb_teletext` subtitle decode. nil (default) = libzvbi auto-detect
    /// (`txt_page=subtitle`); an explicit page (e.g. 801 for AU) targets channels whose caption page
    /// libzvbi does not flag as a subtitle page. Only affects teletext streams (#107).
    public var teletextPage: Int? = nil

    /// Deinterlacer for the software-decode path: `.auto` (default) tries the Metal/VideoToolbox
    /// hardware graph and falls back to software bwdif; `.software` forces the CPU path. See
    /// `DeinterlaceMode`.
    public var deinterlaceMode: DeinterlaceMode = .auto

    /// Cadence of the hardware deinterlacer: `.field` (default) doubles output to field rate
    /// (50/60 fps), `.frame` keeps frame rate. Ignored by the software fallback (always frame
    /// rate). See `DeinterlaceFieldRate`.
    public var deinterlaceFieldRate: DeinterlaceFieldRate = .field

    /// Reduced-resolution decode on the software path (libavcodec `lowres`): 1 halves each
    /// dimension (a 1920x1080 MPEG-2 picture decodes to 960x540), 2 quarters it. Only codecs that
    /// support it act on it (MPEG-1/2, MJPEG and a few others; the value is clamped to the codec's
    /// own `max_lowres`, and 0 there means the request is ignored and said so once). For a small
    /// tile of a multi-picture grid, where a full-size decode buys nothing the viewer can see and
    /// costs processor time and frame memory (Moon TV multi-picture design 2026-10-30, Phase 0).
    /// Applied when the software decoder opens; the native routes (AVPlayer) ignore it. Default 0.
    public var softwareDecodeLowres: Int = 0

    /// Software-path super resolution (`SuperResolutionMode`). `.automatic` scales the picture
    /// with VideoToolbox's low-latency super resolution when the runtime query offers a factor for
    /// the source size, the result fits the display and the processor keeps up; it turns itself
    /// off for the rest of the session otherwise, and never runs on the native routes, where
    /// AVPlayer owns the frames. Read `$superResolutionStatus` for what was decided. Default
    /// `.off`.
    public var superResolution: SuperResolutionMode = .off

    /// Which speakers of the soundtrack play (`SpeakerGroupMode`), from the first frame. A mode that
    /// changes the chosen track routes the session to the software path, where the decoded channels
    /// can be routed (`SpeakerGroupRouting.forcesSoftwareRoute`); `.standard` (the default) changes
    /// nothing. Change it mid-session with `AetherEngine.setSpeakerGroupMode(_:)`.
    public var speakerGroupMode: SpeakerGroupMode = .standard

    /// Night Mode (`NightModeCompressor`): softens loud passages, from the first frame. On a native
    /// route it moves the session to the software path, which decodes the audio, where the picture
    /// allows it (`NightMode.forcesSoftwareRoute`); elsewhere it is not applied and
    /// `AetherEngine.isApplyingNightMode` says so. Change it mid-session with
    /// `AetherEngine.setNightMode(_:)`. Default off.
    public var nightMode: Bool = false

    /// ENGINE-INTERNAL: marks this load as a live REJOIN (`reloadAtCurrentPosition`). Not settable from the public initializer. When true, the native load path skips its explicit initial seek so AVPlayer picks edge-minus-holdback (see `LiveReloadPolicy`); without it the reloaded item can wedge in `waitingToPlay` against Jellyfin's re-served backlog. Meaningful only when `isLive` is true.
    var isLiveRejoin: Bool = false

    /// ENGINE-INTERNAL (#170): subtitle session state a session-preserving reload
    /// (`reloadAtCurrentPosition`) carries into this load. Not settable from the public
    /// initializer. When present, the #88 registration point seeds the previous session's
    /// external registry id-exactly instead of re-registering `externalSubtitles`, and the
    /// host's subtitle authority flag carries over. Consumed by the load; never persisted.
    var subtitleSessionCarryover: SubtitleSessionCarryover? = nil

    public init(
        omitCriteriaColorExtensions: Bool = false,
        suppressDisplayCriteria: Bool = false,
        httpHeaders: [String: String] = [:],
        keepDvh1TagWithoutDV: Bool = false,
        matchContentEnabled: Bool = true,
        panelIsInHDRMode: Bool = false,
        audioBridgeMode: AudioBridgeMode = .surroundCompat,
        isLive: Bool = false,
        audioOnly: Bool = false,
        dvrWindowSeconds: Double? = nil,
        liveBlockingReload: Bool? = nil,
        liveJoinProfile: LiveJoinProfile = .standard,
        liveStartupCushionSeconds: Double? = nil,
        liveTargetDurationFloorSeconds: Double? = nil,
        nativeRemoteHLS: Bool = false,
        nativeRemoteHLSIngestFallback: Bool = true,
        preserveASSMarkup: Bool = false,
        prepareNativeSubtitles: Bool = false,
        eagerNativeSubtitleReaders: Bool = false,
        confirmAtmos: Bool = false,
        nativeSubtitlePreferredLanguages: [String] = [],
        sequentialOrigin: Bool = false,
        maxConcurrentSourceRequests: Int? = nil,
        declaredDurationSeconds: Double? = nil,
        probesize: Int64? = nil,
        maxAnalyzeDuration: Int64? = nil,
        preferredAudioLanguages: [String] = [],
        preferredSubtitleLanguages: [String] = [],
        externalSubtitles: [ExternalSubtitleTrack] = [],
        forwardBufferSegments: Int? = nil,
        autoplay: Bool = true,
        teletextPage: Int? = nil,
        deinterlaceMode: DeinterlaceMode = .auto,
        deinterlaceFieldRate: DeinterlaceFieldRate = .field,
        dvrByteBudget: Int64? = nil,
        growingSource: Bool = false,
        growingSourceDeadlineSeconds: Double = 90,
        initialByteOffset: Int64? = nil,
        ingestPaceFactor: Double? = nil,
        growingReadAheadSeconds: Double? = nil,
        softwareDvrWindowSeconds: Double? = nil,
        superResolution: SuperResolutionMode = .off
    ) {
        self.omitCriteriaColorExtensions = omitCriteriaColorExtensions
        self.suppressDisplayCriteria = suppressDisplayCriteria
        self.httpHeaders = httpHeaders
        self.keepDvh1TagWithoutDV = keepDvh1TagWithoutDV
        self.matchContentEnabled = matchContentEnabled
        self.panelIsInHDRMode = panelIsInHDRMode
        self.audioBridgeMode = audioBridgeMode
        self.isLive = isLive
        self.audioOnly = audioOnly
        self.dvrWindowSeconds = dvrWindowSeconds
        self.liveBlockingReload = liveBlockingReload
        self.liveJoinProfile = liveJoinProfile
        self.liveStartupCushionSeconds = liveStartupCushionSeconds
        self.liveTargetDurationFloorSeconds = liveTargetDurationFloorSeconds
        self.nativeRemoteHLS = nativeRemoteHLS
        self.nativeRemoteHLSIngestFallback = nativeRemoteHLSIngestFallback
        self.preserveASSMarkup = preserveASSMarkup
        self.prepareNativeSubtitles = prepareNativeSubtitles
        self.eagerNativeSubtitleReaders = eagerNativeSubtitleReaders
        self.confirmAtmos = confirmAtmos
        self.nativeSubtitlePreferredLanguages = nativeSubtitlePreferredLanguages
        self.sequentialOrigin = sequentialOrigin
        self.maxConcurrentSourceRequests = maxConcurrentSourceRequests
        self.declaredDurationSeconds = declaredDurationSeconds
        self.probesize = probesize
        self.maxAnalyzeDuration = maxAnalyzeDuration
        self.preferredAudioLanguages = preferredAudioLanguages
        self.preferredSubtitleLanguages = preferredSubtitleLanguages
        self.externalSubtitles = externalSubtitles
        self.forwardBufferSegments = forwardBufferSegments
        self.autoplay = autoplay
        self.teletextPage = teletextPage
        self.deinterlaceMode = deinterlaceMode
        self.deinterlaceFieldRate = deinterlaceFieldRate
        self.dvrByteBudget = dvrByteBudget
        self.growingSource = growingSource
        self.growingSourceDeadlineSeconds = growingSourceDeadlineSeconds
        self.initialByteOffset = initialByteOffset
        self.ingestPaceFactor = ingestPaceFactor
        self.growingReadAheadSeconds = growingReadAheadSeconds
        self.softwareDvrWindowSeconds = softwareDvrWindowSeconds
        self.superResolution = superResolution
    }
}

/// Detected video dynamic range format. `hdr10Plus` shares the HDR10 base layer with `hdr10`; the distinction is the per-frame ST 2094-40 metadata forwarded via `kCMSampleAttachmentKey_HDR10PlusPerFrameData`. Both map to PQ + BT.2020 in AVDisplayCriteria; the split is for badge accuracy.
public enum VideoFormat: Sendable, Equatable {
    case sdr
    case hdr10
    case hdr10Plus
    case dolbyVision
    case hlg
}

/// One-shot container + stream metadata from `AetherEngine.probe(url:options:)`. No HLS server, no decoders.
public struct SourceProbe: Sendable {
    public let url: URL
    /// 0 for live streams / pipes.
    public let durationSeconds: Double
    /// `.sdr` when no HDR signaling or no video track.
    public let videoFormat: VideoFormat
    /// FFmpeg AVCodecID raw value; 0 (AV_CODEC_ID_NONE) when no video track.
    public let videoCodecID: Int32
    /// Codec name from libavcodec (e.g. "hevc", "h264", "av1"). nil when unavailable.
    public let videoCodecName: String?
    /// 0 when no video track.
    public let videoWidth: Int32
    /// 0 when no video track.
    public let videoHeight: Int32
    /// Snapped to a standard rate (23.976, 24, 25, ...). nil when not advertised.
    public let videoFrameRate: Double?
    public let isDolbyVision: Bool
    /// Dolby Vision profile number (5, 7, 8, 10) read from the dvcC/dvvC configuration record; nil when not DV.
    public let dvProfile: Int?
    /// Settable inside the module so `probeDetectingAtmos` can enrich one track without rebuilding the struct field by field.
    public internal(set) var audioTracks: [TrackInfo]
    /// Includes both text and bitmap (PGS / DVB) variants.
    public let subtitleTracks: [TrackInfo]
    public let metadata: MediaMetadata
    /// Heuristic: no duration + network scheme (http / https / udp / rtp / rtsp). False positives possible (VOD MKVs with broken duration). Hosts decide the final `LoadOptions.isLive`.
    public let isLive: Bool

    public init(
        url: URL,
        durationSeconds: Double,
        videoFormat: VideoFormat,
        videoCodecID: Int32,
        videoCodecName: String?,
        videoWidth: Int32,
        videoHeight: Int32,
        videoFrameRate: Double?,
        isDolbyVision: Bool,
        dvProfile: Int? = nil,
        audioTracks: [TrackInfo],
        subtitleTracks: [TrackInfo],
        metadata: MediaMetadata = MediaMetadata(title: nil, artist: nil, album: nil, artworkData: nil),
        isLive: Bool = false
    ) {
        self.url = url
        self.durationSeconds = durationSeconds
        self.videoFormat = videoFormat
        self.videoCodecID = videoCodecID
        self.videoCodecName = videoCodecName
        self.videoWidth = videoWidth
        self.videoHeight = videoHeight
        self.videoFrameRate = videoFrameRate
        self.isDolbyVision = isDolbyVision
        self.dvProfile = dvProfile
        self.audioTracks = audioTracks
        self.subtitleTracks = subtitleTracks
        self.metadata = metadata
        self.isLive = isLive
    }
}

/// Result of `AetherEngine.swDecodeProbe(url:)`. Distinguishes open-failure, open-but-no-frames, and healthy decode without a render layer.
public struct SoftwareDecodeProbeResult: Sendable {
    public let codecName: String
    public let codecID: Int32
    public let width: Int32
    public let height: Int32
    public let openSucceeded: Bool
    public let openError: String?
    public let packetsRead: Int
    public let packetsFedToDecoder: Int
    public let framesDecoded: Int
    public let firstFramePixelFormat: String?
    public let firstFrameWidth: Int
    public let firstFrameHeight: Int
    public let firstError: String?

    public init(
        codecName: String,
        codecID: Int32,
        width: Int32,
        height: Int32,
        openSucceeded: Bool,
        openError: String?,
        packetsRead: Int,
        packetsFedToDecoder: Int,
        framesDecoded: Int,
        firstFramePixelFormat: String?,
        firstFrameWidth: Int,
        firstFrameHeight: Int,
        firstError: String?
    ) {
        self.codecName = codecName
        self.codecID = codecID
        self.width = width
        self.height = height
        self.openSucceeded = openSucceeded
        self.openError = openError
        self.packetsRead = packetsRead
        self.packetsFedToDecoder = packetsFedToDecoder
        self.framesDecoded = framesDecoded
        self.firstFramePixelFormat = firstFramePixelFormat
        self.firstFrameWidth = firstFrameWidth
        self.firstFrameHeight = firstFrameHeight
        self.firstError = firstError
    }
}

/// Audio or subtitle track metadata.
public struct TrackInfo: Identifiable, Sendable, Equatable {
    /// FFmpeg AVStream index.
    public let id: Int
    public let name: String
    /// Lower-case libavcodec name (e.g. "aac", "ac3", "subrip").
    public let codec: String
    public let language: String?
    /// 2=stereo, 6=5.1, 8=7.1. 0 for non-audio.
    public let channels: Int
    /// Declared stream bitrate in bits per second from `codecpar.bit_rate`, or 0 when the container
    /// leaves it unset (common for lossless VBR audio and many MKV audio tracks). For Stats-for-Nerds.
    public let bitrate: Int64
    public let isDefault: Bool
    /// Container disposition `FORCED` (subtitles meant to show without the user enabling subtitles, e.g.
    /// foreign-dialogue or signs tracks). Drives the subtitle-language ranking in `selectSubtitleIndex`.
    public let isForced: Bool
    /// Container disposition `HEARING_IMPAIRED` (SDH / closed-caption tracks with sound descriptions).
    public let isHearingImpaired: Bool
    /// Container disposition `COMMENT` (director / cast commentary tracks). Applies to audio and subtitle.
    public let isCommentary: Bool
    /// Container disposition `VISUAL_IMPAIRED`: described video, the audio service for blind and
    /// low-vision viewers. MPEG-TS sets it from the ISO 639 descriptor's audio_type 3, so a broadcast
    /// multiplex's described-video service can be named as such and never chosen as the main programme
    /// by accident (`AetherEngine.mainProgrammeAudioIndex`).
    public let isVisualImpaired: Bool
    /// EAC3 with JOC profile (Dolby Atmos). Lets the UI surface "Atmos" instead of the bed channel count (typically 5.1).
    /// Settable inside the module so `probeDetectingAtmos` can confirm it post-decode without rebuilding the struct field by field.
    public internal(set) var isAtmos: Bool

    /// ASS / SSA tracks only: `[Script Info]` + `[V4+ Styles]` + `[Events]` format line from codec extradata. Hosts rendering ASS styling themselves (see `LoadOptions.preserveASSMarkup`) need it to resolve style references. nil for all other track kinds.
    public let assHeader: String?

    /// True for host-registered external subtitle tracks (AetherEngine#88); their `id` is synthetic
    /// (`AetherEngine.externalSubtitleTrackIDBase` + ordinal), not an AVStream index.
    public let isExternal: Bool
    /// True when the playback backend, rather than `subtitleCues`, renders this
    /// track. Hosts can avoid presenting overlay controls that cannot affect it.
    public let isNativelyRenderedSubtitle: Bool

    public init(id: Int, name: String, codec: String, language: String?, channels: Int = 0, bitrate: Int64 = 0, isDefault: Bool, isForced: Bool = false, isHearingImpaired: Bool = false, isCommentary: Bool = false, isVisualImpaired: Bool = false, isAtmos: Bool = false, assHeader: String? = nil, isExternal: Bool = false, isNativelyRenderedSubtitle: Bool = false) {
        self.id = id
        self.name = name
        self.codec = codec
        self.language = language
        self.channels = channels
        self.bitrate = bitrate
        self.isDefault = isDefault
        self.isForced = isForced
        self.isHearingImpaired = isHearingImpaired
        self.isCommentary = isCommentary
        self.isVisualImpaired = isVisualImpaired
        self.isAtmos = isAtmos
        self.assHeader = assHeader
        self.isExternal = isExternal
        self.isNativelyRenderedSubtitle = isNativelyRenderedSubtitle
    }
}

/// MKV attachment filtered to font payloads. Anime releases embed TTF/OTF fonts for their ASS styles; pass to the renderer's font directory (AetherEngine#30).
public struct FontAttachment: Sendable, Equatable {
    public let filename: String
    /// Empty when the container does not carry a MIME type.
    public let mimeType: String
    public let data: Data

    public init(filename: String, mimeType: String, data: Data) {
        self.filename = filename
        self.mimeType = mimeType
        self.data = data
    }

    private static let fontMIMEs: Set<String> = [
        "font/ttf", "font/otf", "font/sfnt", "font/collection",
        "application/x-truetype-font", "application/vnd.ms-opentype",
        "application/font-sfnt", "application/x-font-ttf",
        "application/x-font-otf",
    ]

    private static let fontExtensions: Set<String> = ["ttf", "otf", "ttc"]

    /// True when MIME type or (as fallback for absent / generic MIME) filename extension identifies a font.
    static func isFontPayload(mimeType: String?, filename: String?) -> Bool {
        if let mime = mimeType?.lowercased(), fontMIMEs.contains(mime) {
            return true
        }
        if let ext = filename.flatMap({ ($0 as NSString).pathExtension.lowercased() }),
           fontExtensions.contains(ext) {
            let mime = mimeType?.lowercased() ?? ""  // A declared non-font MIME wins over the extension.
            return mime.isEmpty || mime == "application/octet-stream"
        }
        return false
    }
}

/// Container-level tags + embedded cover art. Fields are optional; video files usually have none. `from(...)` applies album-artist fallback and drops empty strings.
public struct MediaMetadata: Sendable, Equatable {
    public let title: String?
    public let artist: String?
    public let album: String?
    /// Raw cover-art bytes (typically JPEG or PNG); no format validation.
    public let artworkData: Data?

    public init(title: String?, artist: String?, album: String?, artworkData: Data?) {
        self.title = title
        self.artist = artist
        self.album = album
        self.artworkData = artworkData
    }

    /// True when at least one text field is present; lets hosts decide between a metadata layout and a filename fallback.
    public var hasDisplayMetadata: Bool {
        title != nil || artist != nil || album != nil
    }

    /// Trim whitespace, map empty to nil, fall back to `albumArtist` when `artist` is absent.
    public static func from(
        title: String?, artist: String?, album: String?,
        albumArtist: String?, artworkData: Data?
    ) -> MediaMetadata {
        func clean(_ s: String?) -> String? {
            guard let t = s?.trimmingCharacters(in: .whitespacesAndNewlines),
                  !t.isEmpty else { return nil }
            return t
        }
        return MediaMetadata(
            title: clean(title),
            artist: clean(artist) ?? clean(albumArtist),
            album: clean(album),
            artworkData: artworkData
        )
    }
}

/// Straight (non-premultiplied) RGB for a coloured subtitle run. Reusable for teletext (#107)
/// and future ASS colour work. nil on a run means "inherit the host's foreground preference".
public struct SubtitleColor: Sendable, Equatable {
    public let r: UInt8
    public let g: UInt8
    public let b: UInt8
    public init(r: UInt8, g: UInt8, b: UInt8) { self.r = r; self.g = g; self.b = b }
}

/// One contiguous same-styling span of a rich-text cue.
///
/// #233: libavcodec converts every text subtitle format to an ASS event line before the engine
/// sees it, so SRT (`<b>`, `<font color/size/face>`), WebVTT (`<i>/<b>/<u>`), teletext and ASS
/// itself all arrive carrying the same override tags and populate the same fields here. A run
/// with no attribute set is plain text; those cues stay `.text` rather than becoming `.richText`.
public struct SubtitleTextRun: Sendable, Equatable {
    public let text: String
    public let color: SubtitleColor?
    public let isBold: Bool
    public let isItalic: Bool
    public let isUnderlined: Bool
    public let isStruckThrough: Bool
    /// Face requested by `\fn` (SRT `<font face=>`); nil means the host's default.
    public let fontName: String?
    /// Size requested by `\fs` (SRT `<font size=>`), in ASS play-resolution points, so it is a
    /// relative hint rather than a pixel size; nil means the host's default.
    public let fontSize: Int?

    public init(text: String, color: SubtitleColor?,
                isBold: Bool = false, isItalic: Bool = false,
                isUnderlined: Bool = false, isStruckThrough: Bool = false,
                fontName: String? = nil, fontSize: Int? = nil) {
        self.text = text
        self.color = color
        self.isBold = isBold
        self.isItalic = isItalic
        self.isUnderlined = isUnderlined
        self.isStruckThrough = isStruckThrough
        self.fontName = fontName
        self.fontSize = fontSize
    }

    /// True when the run asks for anything beyond plain text. Drives the `.text` / `.richText`
    /// choice, so an unstyled track keeps the body it has always had.
    public var isStyled: Bool {
        color != nil || isBold || isItalic || isUnderlined || isStruckThrough
            || fontName != nil || fontSize != nil
    }
}

/// Where a text cue asks to be drawn, from the ASS `\an` / `\pos` overrides (#233).
///
/// Bitmap cues carry their own geometry on `SubtitleImage`; this is the text equivalent and is nil
/// for the overwhelming majority of cues, which simply want the host's default placement.
public struct SubtitleTextPlacement: Sendable, Equatable {
    /// ASS numpad alignment from `\an`: 1 bottom-left through 9 top-right, 5 centred.
    public let alignment: Int?
    /// Anchor from `\pos`, normalized against the script's declared play resolution the same way
    /// `SubtitleImage.position` is, with y measured from the top. Usually in [0, 1], but not
    /// guaranteed: a script may anchor outside the frame on purpose, so a host that cannot draw
    /// off-picture should decide for itself what to do with such a cue rather than assume the
    /// range (#261).
    public let position: CGPoint?

    public init(alignment: Int?, position: CGPoint?) {
        self.alignment = alignment
        self.position = position
    }
}

/// Decoded subtitle cue (start/end in container seconds). Payload is plain text (SubRip / ASS / SSA / WebVTT / mov_text), coloured rich text (teletext / ASS colour tags), or a rendered bitmap (PGS / DVB / HDMV) with position normalized against the source video frame.
/// Both paths land in the same `subtitleCues` array, so the host renders
/// them with one switch in the overlay view.
public struct SubtitleCue: Identifiable, Sendable {
    public let id: Int
    public let startTime: Double
    public let endTime: Double
    public let body: Body
    /// #233: placement the source asked for, from ASS `\an` / `\pos`. nil means the host places the
    /// cue itself, which is the case for nearly every cue. Text cues only; a bitmap cue carries its
    /// geometry on `SubtitleImage`.
    public let placement: SubtitleTextPlacement?

    public enum Body: Sendable {
        case text(String)
        case image(SubtitleImage)
        case richText([SubtitleTextRun])
    }

    public init(id: Int, startTime: Double, endTime: Double, body: Body,
                placement: SubtitleTextPlacement? = nil) {
        self.id = id
        self.startTime = startTime
        self.endTime = endTime
        self.body = body
        self.placement = placement
    }

    /// Plain text for text and rich-text cues (rich runs concatenated); nil for bitmap cues.
    public var text: String? {
        switch body {
        case .text(let s): return s
        case .richText(let runs): return runs.map(\.text).joined()
        case .image: return nil
        }
    }

    /// True for a bitmap cue the disc flags as forced (PGS/DVD forced captions: signs, foreign
    /// dialogue). Per cue, so a display set mixing a forced sign with regular dialogue is
    /// distinguishable (#146); track-level forcedness stays on `TrackInfo.isForced`.
    public var isForced: Bool {
        if case .image(let image) = body { return image.isForced }
        return false
    }
}

extension SubtitleCue {
    /// Copy of this cue with only the named fields changed; everything else is carried across.
    ///
    /// #233 follow-up (tresby): the store operations rebuild a cue to change one field, and every
    /// one of them did it by calling the memberwise initializer with the fields it happened to know
    /// about. `placement` is defaulted there for source compatibility, so each of those call sites
    /// dropped it and still compiled, and `insertCueSorted` stamps every cue entering the retained
    /// store, which meant no embedded track could ever deliver a placement to a host. Rebuilding
    /// through here instead makes the carry-over the default and the drop impossible to write by
    /// accident, including for whatever field is added to the cue next.
    func with(id: Int? = nil, endTime: Double? = nil, body: Body? = nil) -> SubtitleCue {
        SubtitleCue(id: id ?? self.id,
                    startTime: startTime,
                    endTime: endTime ?? self.endTime,
                    body: body ?? self.body,
                    placement: placement)
    }
}

extension SubtitleCue: Equatable {
    public static func == (lhs: SubtitleCue, rhs: SubtitleCue) -> Bool {
        // ID monotonic per session; sufficient for SwiftUI diffing without comparing CGImage refs.
        lhs.id == rhs.id
            && lhs.startTime == rhs.startTime
            && lhs.endTime == rhs.endTime
    }
}

/// Decoded PGS / HDMV PGS / DVB / DVD bitmap subtitle. CGImage is fully rendered (RGBA, premultiplied alpha). Position is [0, 1] against the source video frame; multiply by the on-screen video rect to place it.
public struct SubtitleImage: @unchecked Sendable {
    public let cgImage: CGImage
    public let position: CGRect
    /// Coded pixel size of the subtitle canvas `position` is normalized against (PGS/DVB
    /// composition canvas, e.g. 1920x1080). A cropped-video rip can have a canvas taller
    /// than the coded video; hosts map the canvas width-aligned and center-anchored onto
    /// the video rect so cues land where the disc authored them (incl. the lower bar).
    /// .zero when unknown (pre-canvas cues): hosts fall back to treating canvas == video.
    public let canvasSize: CGSize
    /// AV_SUBTITLE_FLAG_FORCED from the decoded rect (#146): the disc authored this object as a
    /// forced caption (sign / foreign-dialogue overlay shown even with subtitles off).
    public let isForced: Bool

    public init(cgImage: CGImage, position: CGRect, canvasSize: CGSize = .zero, isForced: Bool = false) {
        self.cgImage = cgImage
        self.position = position
        self.canvasSize = canvasSize
        self.isForced = isForced
    }
}

// MARK: - Audio Utilities

import CoreAudio
import AetherLibavutil

/// #401: this tag has to describe the channel order the RESAMPLER writes, or the renderer places
/// the audio somewhere the decoder never put it. It is one buffer with two descriptions of it,
/// and the two must not drift, which is why `makeResamplerOutputLayout` sits directly below.
///
/// The old table agreed only for 5.0 and 5.1, which is most likely why it survived: 5.1 is the
/// common multichannel case. Measured per channel against a layout built from the resampler's own
/// order, on 7.1 EVERY channel moved and the LFE, a bass-only channel, was placed hard left at
/// full gain; on 4.0 the centre, which carries dialogue, went hard left; on 2.1 the LFE was mixed
/// into both channels at -3 dB instead of being dropped.
///
/// 7.1 is also where the mistake came from: the old comment here called `AAC_7_1` "MPEG_7_1_C,
/// Hollywood L R C LFE Ls Rs Lsr Rsr", but those are two different layouts. The Hollywood order IS
/// MPEG_7_1_C; `AAC_7_1` is FC FLc FRc FL FR BL BR LFE. The tag never matched the prose.
///
/// Every tag below was verified channel by channel against the resampler's order through a real
/// downmix: all of them place all channels identically.
func audioChannelLayoutTag(for channels: Int32) -> AudioChannelLayoutTag {
    switch channels {
    case 1:  return kAudioChannelLayoutTag_Mono            // FC, and a mono track is not a centre
    case 2:  return kAudioChannelLayoutTag_Stereo          // FL FR
    case 3:  return kAudioChannelLayoutTag_WAVE_2_1        // FL FR LFE
    case 4:  return kAudioChannelLayoutTag_MPEG_4_0_A      // FL FR FC BC
    case 5:  return kAudioChannelLayoutTag_MPEG_5_0_A      // FL FR FC BL BR
    case 6:  return kAudioChannelLayoutTag_MPEG_5_1_A      // FL FR FC LFE BL BR
    case 7:  return kAudioChannelLayoutTag_MPEG_6_1_A      // FL FR FC LFE BL BR BC
    case 8:  return kAudioChannelLayoutTag_MPEG_7_1_C      // FL FR FC LFE BL BR Ls Rs
    default: return kAudioChannelLayoutTag_DiscreteInOrder | UInt32(channels)
    }
}

/// The layout `AudioDecoder` resamples INTO, i.e. the order the bytes are actually in. The
/// counterpart of `audioChannelLayoutTag` above; a test holds the two against each other.
///
/// Everything is FFmpeg's own default except 7 channels: 6.1's default order (FL FR FC LFE BC SL
/// SR) is the one count no CoreAudio tag describes, so the resampler is pointed at 6.1(back)
/// instead, which MPEG_6_1_A does describe. Cheaper and safer than a UseChannelDescriptions
/// layout, which would leave the well-trodden tags behind on tvOS.
func makeResamplerOutputLayout(_ channels: Int32, into layout: inout AVChannelLayout) {
    if channels == 7, av_channel_layout_from_string(&layout, "6.1(back)") >= 0 { return }
    if channels == 7 {
        EngineLog.emit("[AudioDecoder] no 6.1(back) layout; 7ch falls back to the default order, "
                       + "which no CoreAudio tag matches (#401)", category: .swPlayback)
    }
    av_channel_layout_default(&layout, channels)
}
