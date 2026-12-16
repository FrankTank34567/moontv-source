import Foundation
import AVFoundation
import CoreGraphics
import CoreMedia
import Combine
import AetherLibavformat
import AetherLibavcodec
import AetherLibavutil

/// Software-decode playback host (FFmpeg/dav1d pipeline): AV1 on Apple TV (no HW AV1 on tvOS), VP9.
/// AVSampleBufferRenderSynchronizer is the master clock; display layer attached for A/V sync.
/// Intentionally skips EAC3+JOC and DV HDMI handshake (AV1 sources rarely carry Atmos or DV).
@MainActor
final class SoftwarePlaybackHost {

    // MARK: - Published state (mirrors NativeAVPlayerHost surface)

    /// Frames enqueued on the display layer; read by LiveTelemetrySampler at 1 Hz for observed FPS. Lock-guarded (demux thread writes, main-actor reads).
    nonisolated var framesEnqueued: Int {
        framesEnqueuedLock.lock()
        defer { framesEnqueuedLock.unlock() }
        return _framesEnqueued
    }
    nonisolated private func bumpFramesEnqueued() -> Int {
        framesEnqueuedLock.lock()
        defer { framesEnqueuedLock.unlock() }
        let previous = _framesEnqueued
        _framesEnqueued &+= 1
        return previous
    }
    private let framesEnqueuedLock = NSLock()
    nonisolated(unsafe) private var _framesEnqueued: Int = 0

    /// #220: the pump demuxer's network sliding window, for the periodic memprobe. Paired with
    /// the subtitle side reader's own window, the two connections are separately attributable.
    var ioWindowDiagnostics: (windowBytes: Int, aheadBytes: Int, parked: Bool)? {
        demuxer?.ioWindowDiagnostics
    }

    /// #240: lifetime bytes this pump pulled from the source, so the memprobe can put it next to the
    /// subtitle side reader's own total and say which one took the link.
    var demuxerBytesFetched: Int64? {
        demuxer?.avioBytesFetched
    }

    @Published private(set) var isReady: Bool = false
    @Published private(set) var currentTime: Double = 0
    /// Raw synchronizer clock in the SOURCE axis (same axis as demuxed packet PTS and
    /// subtitle cues). Equals `currentTime` for zero-based sources; diverges by the
    /// session-zero offset on live and mid-stream-joined sources (#107). The engine
    /// publishes this as `clock.sourceTime` so the subtitle overlay drainer scans the
    /// packet store on the right axis.
    @Published private(set) var sourceClockSeconds: Double = 0
    @Published private(set) var duration: Double = 0
    @Published private(set) var rate: Float = 0
    /// #376: carries the classification with the message, so the engine can publish both.
    @Published private(set) var failure: PlaybackErrorInfo?
    @Published private(set) var didReachEnd: Bool = false

    /// #315: `AVSampleBufferDisplayLayer.isReadyForDisplay` for the renderer's layer, this path's
    /// answer to "there is a picture". Frames enqueued is not that answer: it counts what the
    /// decoder handed over, and #298 is the report where every one of them went into a layer no
    /// host had bound.
    ///
    /// A LEVEL that falls whenever the layer loses its picture; the engine folds it into the
    /// load-scoped `AetherEngine.hasFirstFrameReadyForDisplay`, which is what hosts consume. A
    /// session with no video stream never arms the observation and leaves this false.
    @Published private(set) var isVideoReadyForDisplay: Bool = false

    /// #315: `readyForDisplay` observation on the renderer's layer, re-armed per load and torn down
    /// with the session.
    private var readyForDisplayObserver: NSObjectProtocol?

    /// #353: the size this session's picture presents at, coded dimensions under the pixel aspect
    /// ratio the decoder attached; nil until the renderer builds its first sample buffer and on
    /// sources with no video. The engine mirrors it as `AetherEngine.softwareDisplaySize`, which is
    /// what hosts read; this host is built per load, so it starts unknown by construction.
    @Published private(set) var videoDisplaySize: CGSize?

    /// Fires (off-main) once per session the first time HDR10+ dynamic
    /// metadata appears on a decoded frame. Hooked by `AetherEngine` to
    /// upgrade the published `videoFormat` from `.hdr10` → `.hdr10Plus`.
    nonisolated(unsafe) var onFirstHDR10PlusDetected: (@Sendable () -> Void)?

    /// #131: forwarded from the video decoder; decoded-frame A53 cc_data triplets, presentation order.
    nonisolated(unsafe) var onA53Captions: (@Sendable ([CCDataParser.CCTriplet], Double) -> Void)?

    // MARK: - Output

    /// The display layer the engine attaches to the bound `AetherPlayerView`.
    /// Owned by `SampleBufferRenderer`; surfaced here so the engine can
    /// hand it to the view via the same `attach(_ layer: CALayer)` entry
    /// point it uses for `AVPlayerLayer`.
    var displayLayer: AVSampleBufferDisplayLayer { renderer.displayLayer }

    /// SW-PiP Phase C: engine-fed cue mirror + PiP gate for the renderer's frame compositor.
    func updateSubtitleCompositor(cues: [SubtitleCue], enabled: Bool) {
        renderer.subtitleCompositor.update(cues: cues, enabled: enabled)
    }

    // MARK: - Internals

    private let renderer: SampleBufferRenderer
    /// Swapped per codec at load(): SoftwareVideoDecoder for AV1/VP9, HardwareVideoDecoder for HEVC. Protocol keeps the demux loop codec-agnostic.
    private var videoDecoder: any VideoDecodingPipeline
    private var audioDecoder: AudioDecoder?
    private var audioOutput: AudioOutput?

    /// Which speakers of the soundtrack play (`SpeakerGroupMode`). Set by the engine before `load` and
    /// at any time after; handed to the audio decoder, which applies it from its next frame.
    var speakerGroupMode: SpeakerGroupMode = .standard {
        didSet { audioDecoder?.setSpeakerGroupMode(speakerGroupMode) }
    }

    /// Night Mode (`NightModeCompressor`). Set by the engine before `load` and at any time after.
    var nightMode: Bool = false {
        didSet { audioDecoder?.setNightMode(nightMode) }
    }

    /// Whether the decoder is applying Night Mode right now.
    var isApplyingNightMode: Bool { audioDecoder?.nightMode ?? false }

    /// Whether the decoder is routing speaker groups right now (a mode that changes this soundtrack).
    var isRoutingSpeakerGroups: Bool { audioDecoder?.activeSpeakerGroupPlan != nil }
    private var demuxer: Demuxer?

    private let demuxQueue = DispatchQueue(label: "engine.sw.demux", qos: .userInitiated)

    /// #254: every demuxer reposition runs here, never on the main actor. See
    /// `Demuxer.seekBounded(to:anchorStreamIndex:timeout:on:isSuperseded:)` for why the main actor is
    /// the wrong thread for it. Serial and separate from `demuxQueue`, whose block never returns.
    private let seekQueue = DispatchQueue(label: "engine.sw.seek", qos: .userInitiated)

    /// Read-deadline budget for a reposition (#254). Matches the side reader's positioning budget.
    private static let seekBudgetSeconds: TimeInterval = 8.0

    /// True while a reposition is awaiting `seekQueue`. Gates the 0.25 s time tick: the synchronizer
    /// still carries the pre-seek anchor, so an ungated tick would walk the OLD position forward for
    /// the length of the reposition and then snap to the target.
    private var seekInFlight = false

    /// Transport intent for the reposition currently in flight (#292). `seek` clears `isPlaying` to park
    /// the loops, so a seek entering while another is suspended in its off-main reposition (#254) would
    /// read that cleared flag as "was paused" and land a playing session at rate 0. Rewritten by
    /// `pause()` / `play()` so an explicit transport call inside the window still wins.
    private var inFlightSeekResumeIntent = false

    /// Guards isPlaying/stopRequested across demux thread reads and main-actor writes.
    private let flagsLock = NSLock()
    nonisolated(unsafe) private var _isPlaying: Bool = false
    nonisolated(unsafe) private var _stopRequested: Bool = false

    /// Condition the demux thread waits on while paused so it doesn't
    /// busy-loop reading packets that would just stack up.
    private let demuxCondition = NSCondition()

    private var videoStreamIndex: Int32 = -1
    private var audioStreamIndex: Int32 = -1

    /// The soundtrack the live feeder decodes, and the box an in-place change goes through
    /// (`SWAudioTrackSwitch`). Set at load; changed by `switchAudioTrackInPlace(to:)`.
    private let activeAudio = SWActiveAudio()

    /// Every audio stream the live reader writes into the ring, with its parameters copied before the
    /// reader started. Empty on a session with no ring (VOD, live without one): those change soundtrack
    /// by the engine's reload.
    private var ringAudioStreams: [Int32: AudioCodecParametersCopy] = [:]

    /// The audio streams the ring carries, for the engine's log line and the tests.
    var ringAudioStreamIndices: Set<Int32> { Set(ringAudioStreams.keys) }

    private var videoTimeBaseSeconds: Double = 0
    private var audioTimeBaseSeconds: Double = 0

    // MARK: - Live / DVR

    /// Disk-spooled DVR rewind ring; non-nil for live sessions with dvrWindowSeconds set. Demux-thread appended (internally locked).
    nonisolated(unsafe) private var dvrRing: PacketRingBuffer?

    /// Second, demuxer-free decoder over the DVR ring, for scrub stills. nil when the session has
    /// no ring (not live, or the ring failed to create) or the codecpar copy failed.
    ///
    /// Plain `private var`, NOT `nonisolated(unsafe)` like `dvrRing` above: this reference is only
    /// ever touched on the main actor. The decoder object is itself Sendable and is what crosses
    /// into its own decode queue, so the reference never needs to.
    private var ringStillDecoder: RingStillDecoder?

    /// True for a live session. Gates ring fill, edge publishing, and the
    /// live-DVR seek branch so the non-live SW path is untouched.
    private var isLive: Bool = false

    /// `LoadOptions.ingestPaceFactor` for this session: seconds of programme the live reader may
    /// ingest per wall-clock second while it is far ahead of the feeder (timeshift Stage 2c). nil
    /// leaves the reader unpaced, which is every live channel today.
    private var ingestPaceFactor: Double?

    /// `LoadOptions.growingReadAheadSeconds` for this session: the most seconds of programme the
    /// live reader may run ahead of the feed cursor (`ReadAheadBound`). nil leaves the reader free
    /// to run to the source's end, which is every session except a joined recording.
    private var readAheadSeconds: Double?

    /// Bytes the DVR ring holds on disk, nil without a ring. Read by the engine for its public mirror.
    var dvrBytesRetained: Int64? { dvrRing?.bytesRetained }

    /// Bytes per second of PTS the ring has measured over its retained span, nil without a ring or
    /// before it spans a second. The wrapper sizes a byte budget from it (2 h x this).
    var dvrIngestBytesPerSecond: Double? { dvrRing?.ingestBytesPerSecond }

    /// Earliest reachable point of the ring on the SESSION axis, nil without a ring or before the
    /// first packet. After a time or byte eviction this is later than `edge - window`, and it is
    /// what the engine publishes as the source's seekable start so a timeline never promises reach
    /// the ring no longer has.
    private var dvrRingStartSessionTime: Double? {
        guard let ring = dvrRing, let oldest = ring.oldestPts else { return nil }
        liveEdgeLock.lock(); defer { liveEdgeLock.unlock() }
        guard sessionStartPts.isFinite else { return nil }
        return max(0, oldest - sessionStartPts)
    }

    /// Timeshift Stage 2b: the caller no longer expects the source to grow (the recording's timer
    /// has ended). The reader reports end of stream the next time it runs out of bytes instead of
    /// polling the frontier; the feeder then drains the ring to the true end and the session ends
    /// the way any recording does. No-op on a session whose source was not opened as growing.
    func withdrawGrowingSource() {
        demuxer?.withdrawGrowingSource()
    }

    /// First packet's PTS (seconds); SW timeline is "seconds since first frame" = newestPts - sessionStartPts. nan until first packet.
    nonisolated(unsafe) private var sessionStartPts: Double = .nan

    nonisolated(unsafe) private var newestSourcePts: Double = .nan

    /// Judges which PTS may move `newestSourcePts`; guarded by `liveEdgeLock` with it.
    nonisolated(unsafe) private var liveEdgeGuard = LiveEdgeGuard()

    /// Guards `sessionStartPts` / `newestSourcePts` against the demux
    /// thread writing while the main-actor time tick reads them.
    private let liveEdgeLock = NSLock()

    /// #303: seconds of decoded video queued ahead of the clock, nil before the first frame. This is
    /// the cushion an IO hiccup eats into, and the reason a blocked read reaches the picture here
    /// while the native path swallows the same event. Distinct from `bufferedSessionTime`, which is
    /// the DEMUXED frontier and is only fed on live sessions.
    var displayCushionSeconds: Double? {
        SoftwareBufferFrontier.cushionSeconds(newestEnqueuedPts: renderer.newestEnqueuedPtsSeconds,
                                              sourceClock: sourceClockSeconds)
    }

    /// #311: the timebase the master clock runs on, or nil before the session owns one. This is the
    /// `AVSampleBufferRenderSynchronizer`'s timebase, and it is created unconditionally, including for
    /// a source with no audio track, so on this path it exists for the whole session rather than only
    /// when something is playing.
    ///
    /// It reads the SOURCE axis, the same axis as `SoftwareVideoFrameTime.presentation` and as the
    /// subtitle cues, so an overlay paced against it needs no conversion.
    var presentationTimebase: CMTimebase? {
        audioOutput?.synchronizer.timebase
    }

    /// #311: forwarded to the renderer, which is where a frame is actually handed over. Set through
    /// the host rather than on the renderer directly so the engine has one place to re-arm it across
    /// a `load()`, the same shape the native path uses for its own observer.
    func setVideoFrameTimeObserver(_ observer: SoftwareVideoFrameTimeObserver?) {
        renderer.setFrameEnqueuedObserver(observer)
    }

    /// #303: the renderer's own view of what reached the display. Async because the AVFoundation
    /// accessor is; the memprobe already runs in an async context, so it is read there rather than
    /// cached, and the line never carries a stale snapshot.
    func loadRenderMetrics() async -> SampleBufferRenderer.RenderMetrics? {
        await renderer.loadRenderMetrics()
    }

    /// SW path's buffered frontier (AetherEngine#54): newest demuxed source PTS in session time. Published as clock.bufferedPosition.
    nonisolated var bufferedSessionTime: Double {
        liveEdgeLock.lock()
        defer { liveEdgeLock.unlock() }
        guard sessionStartPts.isFinite, newestSourcePts.isFinite else { return 0 }
        return max(0, newestSourcePts - sessionStartPts)
    }

    // MARK: - Live reader/feeder split (DVR sessions)
    //
    // DVR live sessions: reader (demuxQueue) fills ring regardless of play/pause; feeder (feedQueue) decodes from ring cursor with renderer back-pressure.
    // Pause = timeshift (reader keeps filling); DVR rewind = cursor move. Replaces synchronous whole-tail replay (multi-second UI freeze, queue overflow).
    // Live-only (no ring): combined loop; pause parks the loop.

    /// Background queue for the live feeder loop.
    private let feedQueue = DispatchQueue(label: "engine.sw.feed", qos: .userInitiated)

    /// Guards `_feedCursor` / `_sourceEnded`.
    private let feedLock = NSLock()
    nonisolated(unsafe) private var _feedCursor: Int = 0
    nonisolated(unsafe) private var _sourceEnded = false

    /// Audio look-ahead pump cursor (#107 audio chopping): the feeder advances it ahead of
    /// `_feedCursor`, seek paths reset it alongside `setFeedCursor`.
    private let audioLookahead = AudioLookaheadState()

    nonisolated private func readFeedCursor() -> Int {
        feedLock.lock(); defer { feedLock.unlock() }
        return _feedCursor
    }

    /// Compare-and-advance: only advance when the cursor is still at
    /// `old`, so a concurrent DVR seek (which repositions the cursor)
    /// is never overwritten by the feeder's post-decode increment.
    nonisolated private func advanceFeedCursor(from old: Int) {
        feedLock.lock()
        if _feedCursor == old { _feedCursor = old + 1 }
        feedLock.unlock()
    }

    nonisolated private func setFeedCursor(_ value: Int) {
        feedLock.lock()
        _feedCursor = value
        feedLock.unlock()
        audioLookahead.reset(to: value)
        demuxCondition.lock()
        demuxCondition.broadcast()
        demuxCondition.unlock()
    }

    nonisolated private func clampFeedCursor(from old: Int, to first: Int) {
        feedLock.lock()
        if _feedCursor == old { _feedCursor = first }
        feedLock.unlock()
    }

    nonisolated private var sourceEnded: Bool {
        get { feedLock.lock(); defer { feedLock.unlock() }; return _sourceEnded }
        set { feedLock.lock(); _sourceEnded = newValue; feedLock.unlock() }
    }

    nonisolated private func resetFeederState() {
        feedLock.lock()
        _feedCursor = 0
        _sourceEnded = false
        _clockArmed = false
        _clockSessionZero = 0
        _clockSessionZeroPinned = false
        feedLock.unlock()
        audioLookahead.reset(to: 0)
    }

    /// Whether the synchronizer clock has been anchored this session. Shared with seek paths so a DVR seek before feeder arming is not overwritten by a late re-arm.
    nonisolated(unsafe) private var _clockArmed = false
    nonisolated private var clockArmed: Bool {
        get { feedLock.lock(); defer { feedLock.unlock() }; return _clockArmed }
        set { feedLock.lock(); _clockArmed = newValue; feedLock.unlock() }
    }

    /// Session-zero offset for non-live sources whose first decoded sample deviated from
    /// the load anchor (mid-stream-joined TS, #107): raw clock minus this is the published
    /// position. 0 for zero-based sources and aligned resumes. Written once by the demux
    /// thread at clock arming, read by the main-actor time tick.
    nonisolated(unsafe) private var _clockSessionZero: Double = 0
    nonisolated private var clockSessionZero: Double {
        get { feedLock.lock(); defer { feedLock.unlock() }; return _clockSessionZero }
        set { feedLock.lock(); _clockSessionZero = newValue; feedLock.unlock() }
    }

    /// The session zero was set from the container's PTS origin by a start-position load or a
    /// pre-arm seek (`SWSessionAxis`), before any sample was decoded. A first-sample re-anchor must
    /// not overwrite it: the anchor it measures against is already on the source axis.
    nonisolated(unsafe) private var _clockSessionZeroPinned = false

    nonisolated private func pinClockSessionZero(_ zero: Double) {
        feedLock.lock(); _clockSessionZero = zero; _clockSessionZeroPinned = true; feedLock.unlock()
    }

    nonisolated private func adoptAnchoredSessionZero(_ zero: Double) {
        feedLock.lock(); if !_clockSessionZeroPinned { _clockSessionZero = zero }; feedLock.unlock()
    }

    /// Source axis minus session axis for this session (`SWSessionAxis`): 0 on a zero-based source.
    nonisolated var sessionZeroSeconds: Double { clockSessionZero }

    /// Bumped at every seek; demux loop re-checks around blocking readPacket to discard stale pre-seek packets that would clear the skip threshold (visible fast-forward burst).
    nonisolated(unsafe) private var _seekGeneration: UInt64 = 0
    nonisolated private var seekGeneration: UInt64 {
        feedLock.lock(); defer { feedLock.unlock() }; return _seekGeneration
    }
    nonisolated private func bumpSeekGeneration() {
        feedLock.lock(); _seekGeneration &+= 1; feedLock.unlock()
    }

    /// Set when pause() stopped the synchronizer; play() restores the rate (previously play() only flipped isPlaying, leaving the clock frozen).
    private var pausedByHost = false

    /// AE#374: end of media parks the clock exactly once. Both demux loops can reach `onEnd`, and the
    /// park is deferred by the queued audio tail, so the guard covers a second arrival mid-defer.
    private var didParkClockAtEnd = false

    /// Invoked on the main-actor time-update cadence with the current
    /// session-relative live edge (seconds since first frame) while live, and the
    /// ring's earliest reachable session time (nil without a ring). Wired by the
    /// engine to `publishLiveWindow(edgeSessionTime:sourceSeekableStart:)`.
    var onLiveEdge: (@MainActor (Double, Double?) -> Void)?

    /// Session-relative live edge in seconds, or nil before the first
    /// packet. Read on the main actor by the time tick.
    private var liveEdgeSessionTime: Double? {
        liveEdgeLock.lock()
        defer { liveEdgeLock.unlock() }
        guard sessionStartPts.isFinite, newestSourcePts.isFinite else { return nil }
        return max(0, newestSourcePts - sessionStartPts)
    }

    private var timeTimer: AnyCancellable?

    // MARK: - Surface visibility (#298)

    /// Where a software session's frames end up on screen, or why they cannot.
    enum SurfaceVisibility: Equatable {
        case onScreen
        /// The display layer is in no view hierarchy: the host never bound a render surface.
        case notInViewHierarchy
        /// Attached, but the bound view never got a layout, so nothing can be visible.
        case zeroSized(width: Int, height: Int)
    }

    /// #298: a software session renders into `renderer.displayLayer`, which only reaches the screen
    /// once the host binds a surface (`AetherEngine.bind(view:)` / `AetherPlayerSurface`). A host that
    /// presents an AVPlayerViewController instead gets audio, a completely healthy engine log, and no
    /// picture, because this path has no AVPlayerItem for AVKit to show (its own spinner then sits
    /// there forever). Neither condition left a trace before, so the report reads as a renderer stall.
    /// "Never bound" wins over the size: an unbound layer is usually zero-sized as well, and the bind
    /// is the actionable half.
    nonisolated static func assessSurface(hasSuperlayer: Bool, size: CGSize) -> SurfaceVisibility {
        guard hasSuperlayer else { return .notInViewHierarchy }
        guard size.width > 0, size.height > 0 else {
            return .zeroSized(width: Int(size.width), height: Int(size.height))
        }
        return .onScreen
    }

    /// Ticks (0.25 s each) the surface check waits after the first enqueued frame. A host binding its
    /// view during load, and the first layout pass after that, both land well inside this.
    private static let surfaceCheckTicks = 8

    private var surfaceCheckTicksSeen = 0
    private var surfaceChecked = false

    /// Runs once per session, ~2 s after frames start flowing. Reads CALayer state, so main actor only.
    private func checkSurfaceVisibilityIfDue() {
        guard !surfaceChecked, !backgroundAudioOnly, framesEnqueued > 0 else { return }
        surfaceCheckTicksSeen += 1
        guard surfaceCheckTicksSeen >= Self.surfaceCheckTicks else { return }
        surfaceChecked = true

        let layer = renderer.displayLayer
        switch Self.assessSurface(hasSuperlayer: layer.superlayer != nil, size: layer.bounds.size) {
        case .onScreen:
            return
        case .notInViewHierarchy:
            EngineLog.emit(
                "[SWHost] \(framesEnqueued) frames decoded into a display layer that is in no view "
                + "hierarchy: the host never bound a render surface (AetherEngine.bind(view:) / "
                + "AetherPlayerSurface). The software path renders into that layer, not through "
                + "AVPlayerViewController, so audio plays and no picture can appear",
                category: .swPlayback
            )
        case .zeroSized(let width, let height):
            EngineLog.emit(
                "[SWHost] display layer is bound but sized \(width)x\(height) after "
                + "\(framesEnqueued) frames: the bound view has no layout, so no frame can be visible",
                category: .swPlayback
            )
        }
    }

    /// #315: publish the renderer layer's own `readyForDisplay` as `isVideoReadyForDisplay`.
    /// AVFoundation posts a notification for it rather than supporting KVO, and it arrived in
    /// tvOS/iOS 17.4, macOS 14.4 and visionOS 1.1, below the engine's own floor. Where it is missing
    /// the fallback is the first frame handed to the renderer (`disarmedFallbackFirstFrame`), which
    /// is one hop earlier than presentation and is documented as such on the public property.
    ///
    /// #344: visionOS has to be named. Falling through to `*` resolves it to the package's declared
    /// visionOS floor, which is 1.0, and that is a compile error rather than a runtime fallback.
    private func armReadyForDisplayObserver() {
        disarmReadyForDisplayObserver()
        guard #available(tvOS 17.4, iOS 17.4, macOS 14.4, visionOS 1.1, *) else { return }
        let layer = renderer.displayLayer
        readyForDisplayObserver = NotificationCenter.default.addObserver(
            forName: .AVSampleBufferDisplayLayerReadyForDisplayDidChange,
            object: layer,
            queue: .main
        ) { [weak self] _ in
            Task { @MainActor in
                guard let self else { return }
                let ready = self.renderer.displayLayer.isReadyForDisplay
                guard ready != self.isVideoReadyForDisplay else { return }
                EngineLog.emit(
                    "[SWHost] layer.isReadyForDisplay=\(ready) after \(self.framesEnqueued) frames",
                    category: .swPlayback
                )
                self.isVideoReadyForDisplay = ready
            }
        }
    }

    private func disarmReadyForDisplayObserver() {
        if let readyForDisplayObserver {
            NotificationCenter.default.removeObserver(readyForDisplayObserver)
            self.readyForDisplayObserver = nil
        }
    }

    /// #315 fallback below tvOS/iOS 17.4, macOS 14.4 and visionOS 1.1: no `readyForDisplay` on the
    /// layer, so the first frame the decoder hands the renderer is the closest observable. Called
    /// off-main. Mirrors the observer's list exactly: a platform named there and not here would get
    /// neither the notification nor the fallback, so it would never publish readiness at all.
    nonisolated private func noteFirstFrameEnqueuedForDisplayFallback() {
        guard #unavailable(tvOS 17.4, iOS 17.4, macOS 14.4, visionOS 1.1) else { return }
        Task { @MainActor [weak self] in self?.isVideoReadyForDisplay = true }
    }

    /// Caching the chosen rate so resume() restores the right speed after a pause without the
    /// host needing to know its history. Lock-guarded: the demux/feeder threads read it at clock
    /// arming so a host rate change between load and arm is not lost (#107).
    nonisolated(unsafe) private var _lastRate: Float = 1.0
    nonisolated private var lastRate: Float {
        get { flagsLock.lock(); defer { flagsLock.unlock() }; return _lastRate }
        set { flagsLock.lock(); _lastRate = newValue; flagsLock.unlock() }
    }

    /// Start position captured so the demux loop aligns the synchronizer clock to the first sample's PTS; non-zero resume without this would cause "frozen frame, no audio".
    private var initialClockTime: CMTime = .zero

    nonisolated var isPlaying: Bool {
        get { flagsLock.lock(); defer { flagsLock.unlock() }; return _isPlaying }
        set {
            flagsLock.lock(); _isPlaying = newValue; flagsLock.unlock()
            demuxCondition.lock()
            demuxCondition.broadcast()
            demuxCondition.unlock()
        }
    }

    nonisolated var stopRequested: Bool {
        get { flagsLock.lock(); defer { flagsLock.unlock() }; return _stopRequested }
        set {
            flagsLock.lock(); _stopRequested = newValue; flagsLock.unlock()
            demuxCondition.lock()
            demuxCondition.broadcast()
            demuxCondition.unlock()
        }
    }

    /// Post-seek preroll hand-off (see `SWSeekPrerollPolicy`): the seek path requests, the demux
    /// loop takes the request up as a rebuffer hold and starts the clock once audio leads.
    private let seekPreroll = SWSeekPrerollLatch()

    /// The loops' clock holds as one level (`SWClockHold`, review 2026-11-07 E-1/E-5): `play()` leaves
    /// a held clock to the loop that holds it, and a hold that lasts `SWRebufferPublication.thresholdSeconds`
    /// becomes `isRebuffering`.
    private let clockHold = SWClockHold()

    /// The software route's rebuffer level, the counterpart of `AudioAVPlayerHost.isRebuffering`: true
    /// once a loop hold has lasted the publication threshold, false the instant the clock runs again or
    /// the viewer pauses. The engine folds it into `isBuffering` under its own `.playing`.
    @Published private(set) var isRebuffering: Bool = false
    private var rebufferPublishTask: Task<Void, Never>?

    /// `SWClockWedgePolicy` state, fed by the time tick.
    private var wedgeStillTicks = 0
    private var wedgePreviousClock = Double.nan
    private var didReportClockWedge = false

    /// The clock wedge as a LEVEL, not a failure (verification of E-6, 2026-11-07): true while the
    /// 2026-11-06 signature holds (clock armed and told to run, no hold, audio queued, renderer fine,
    /// clock still for `SWClockWedgePolicy.wedgeTicks`), false the tick the clock moves or a reading
    /// stops qualifying. The engine mirrors it as `softwareClockWedgeSuspected` for a host's own
    /// frozen-picture rule to read as evidence. Why not `failure`: AVSampleBufferRenderSynchronizer.h
    /// says the rate "can also change at any time, without any action by the client ... if the
    /// app's playback is interrupted ... the rate will automatically be set to zero", which is this
    /// same signature with nothing wrong, and the engine's own interruption handling resumes it with
    /// `play()`; a failure here would end that session (and, in the Moon TV host, pre-empt the notice
    /// its 30 s rule raises for the real wedge with a reopen loop).
    @Published private(set) var isClockWedgeSuspected = false

    /// True while the combined VOD demux loop is running. A seek anchors a prerolling clock at rate
    /// 0 and relies on the loop to start it, so a loop that has exited (end of media, a read error)
    /// must not be asked to.
    nonisolated(unsafe) private var _demuxLoopRunning = false
    nonisolated private var demuxLoopRunning: Bool {
        get { flagsLock.lock(); defer { flagsLock.unlock() }; return _demuxLoopRunning }
        set { flagsLock.lock(); _demuxLoopRunning = newValue; flagsLock.unlock() }
    }

    /// Set by the engine on background-enter (iOS keepalive) and cleared on foreground. While true the
    /// combined demux loop drops video packets and paces on the audio renderer, so audio keeps playing in
    /// the background. The setter broadcasts the demux condition so a parked loop re-evaluates immediately.
    nonisolated(unsafe) private var _backgroundAudioOnly = false
    nonisolated var backgroundAudioOnly: Bool {
        get { flagsLock.lock(); defer { flagsLock.unlock() }; return _backgroundAudioOnly }
        set {
            flagsLock.lock(); _backgroundAudioOnly = newValue; flagsLock.unlock()
            demuxCondition.lock()
            demuxCondition.broadcast()
            demuxCondition.unlock()
        }
    }

    // MARK: - Init

    init() {
        self.renderer = SampleBufferRenderer()
        // Default to the software decoder; load() swaps it for the
        // VT-backed one when the source's video codec is HEVC.
        self.videoDecoder = SoftwareVideoDecoder()
        armDisplaySizeObserver()
        clockHold.setObserver { [weak self] held in
            Task { @MainActor in self?.noteClockHold(held) }
        }
    }

    // MARK: - Clock holds (E-1) and the clock wedge (E-6)

    /// A loop hold began or ended. A hold that lasts the publication threshold is published as
    /// `isRebuffering`; the end of one, or a viewer pause, clears it at once.
    private func noteClockHold(_ held: Bool) {
        rebufferPublishTask?.cancel()
        rebufferPublishTask = nil
        guard held, !stopRequested, !pausedByHost else {
            if isRebuffering { isRebuffering = false }
            return
        }
        let threshold = SWRebufferPublication.thresholdSeconds
        rebufferPublishTask = Task { @MainActor [weak self] in
            try? await Task.sleep(nanoseconds: UInt64(threshold * 1_000_000_000))
            guard !Task.isCancelled, let self, self.clockHold.isHeld, !self.pausedByHost, !self.stopRequested else { return }
            guard !self.isRebuffering else { return }
            EngineLog.emit(
                "[SWHost] clock held for \(String(format: "%.1f", threshold))s; publishing rebuffering",
                category: .swPlayback)
            self.isRebuffering = true
        }
    }

    /// One time-tick reading for `SWClockWedgePolicy`: a clock told to run, with audio queued and no
    /// hold, that has not moved for 3 s is the box's render clock wedged. Published as the level
    /// `isClockWedgeSuspected` (see it for why it is not a failure) and logged once per session.
    private func evaluateClockWedge(clock: Double) {
        guard let aOut = audioOutput else { return }
        let stats = aOut.enqueueStats
        let lead = stats.lastPTSSeconds.isFinite && clock.isFinite ? stats.lastPTSSeconds - clock : Double.nan
        let qualifies = SWClockWedgePolicy.qualifies(
            clockArmed: clockArmed,
            expectedRunning: lastRate > 0 && !pausedByHost && isPlaying,
            held: clockHold.isHeld,
            parkedAtEnd: didParkClockAtEnd,
            audioLeadSeconds: lead,
            rendererErrorCode: stats.rendererErrorCode)
        let moved = !(wedgePreviousClock.isFinite && clock == wedgePreviousClock)
        wedgePreviousClock = clock
        wedgeStillTicks = SWClockWedgePolicy.stillTicks(previous: wedgeStillTicks, clockMoved: moved, qualifies: qualifies)
        let wedged = SWClockWedgePolicy.isWedged(stillTicks: wedgeStillTicks)
        if wedged != isClockWedgeSuspected { isClockWedgeSuspected = wedged }
        guard wedged, !didReportClockWedge else { return }
        didReportClockWedge = true
        let message = "The playback clock did not advance for "
            + "\(String(format: "%.0f", Double(SWClockWedgePolicy.wedgeTicks) * 0.25))s at rate "
            + "\(String(format: "%.2f", lastRate)) with \(String(format: "%.2f", lead))s of audio queued "
            + "(clock \(String(format: "%.2f", clock))s, \(framesEnqueued) frames enqueued, renderer error none)"
        EngineLog.emit("[SWHost] clock wedge: \(message)", category: .swPlayback)
        if SWClockWedgePolicy.reportsAsFailure {
            failure = PlaybackErrorInfo(kind: .softwareClockWedged, message: message)
        }
    }

    /// #353: the renderer settles the picture size on the decode thread, where it builds the format
    /// description; publish it on the main actor like every other mirror on this host. Armed in init
    /// rather than at load: the renderer is this host's own and lives exactly as long as it does.
    private func armDisplaySizeObserver() {
        renderer.setDisplaySizeObserver { [weak self] size in
            Task { @MainActor in
                guard let self, self.videoDisplaySize != size else { return }
                self.videoDisplaySize = size
                EngineLog.emit(
                    "[SWHost] picture settles at \(Int(size.width))x\(Int(size.height)) "
                    + "after \(self.framesEnqueued) frames",
                    category: .swPlayback
                )
            }
        }
    }

    // MARK: - Audio stream resolution (#133)

    /// Resolve the audio stream index for a SW-host session. `av_find_best_stream` (`bestStream`)
    /// returns -1 for a live-MPEG-TS AAC stream whose codecpar the probe left empty
    /// (sample_rate/channels=0 because find_stream_info bailed before decoding a frame). On live
    /// sources fall back to the first audio-type stream (`firstByType`) so the AudioDecoder, which
    /// fills rate/channels from the first decoded frame, is reachable and the session is not silent.
    /// Mirrors HLSVideoEngine's native live-audio fallback; VOD keeps av_find_best_stream semantics.
    nonisolated static func resolveAudioStreamIndex(
        explicit: Int32?, bestStream: Int32, firstByType: Int32, isLive: Bool
    ) -> Int32 {
        if let explicit, explicit >= 0 { return explicit }
        if bestStream >= 0 { return bestStream }
        if isLive, firstByType >= 0 { return firstByType }
        return -1
    }

    /// True when a live-MPEG-TS AAC stream needs codecpar repair before the decoder opens: the probe
    /// left `sample_rate=0`. Mirrors HLSVideoEngine's native repair (fill 48 kHz stereo AAC-LC). VOD
    /// probes the whole file, so its codecpar is trusted and never repaired.
    nonisolated static func shouldRepairLiveAACCodecpar(
        isLive: Bool, codecID: AVCodecID, sampleRate: Int32
    ) -> Bool {
        isLive && codecID == AV_CODEC_ID_AAC && sampleRate == 0
    }

    /// The repair `shouldRepairLiveAACCodecpar` asks for: 48 kHz stereo AAC-LC where the probe left
    /// nothing. Shared by the playing stream and the soundtracks the ring carries for a later change.
    nonisolated static func repairLiveAACCodecpar(_ acp: UnsafeMutablePointer<AVCodecParameters>) {
        acp.pointee.sample_rate = 48000
        if acp.pointee.ch_layout.nb_channels <= 0 {
            av_channel_layout_default(&acp.pointee.ch_layout, 2)
        }
        if acp.pointee.profile < 0 {
            acp.pointee.profile = 1  // FF_PROFILE_AAC_LOW
        }
    }

    /// Pure decision: whether the demux loop folds PTS discontinuities into one continuous
    /// timeline. Live always folds (encoder restarts mid-session). A forward-only non-live
    /// source folds too: sequential-origin IPTV timeshift archives are chunked recordings
    /// whose every chunk restarts at PTS ~0, FFmpeg's wrap correction turns that backward
    /// jump into a ~26.5 h forward one, and a non-seekable pb offers no seek-based recovery.
    /// Seekable VOD keeps its trusted container timeline untouched.
    nonisolated static func shouldFoldTimeline(isLive: Bool, sourceSeekable: Bool) -> Bool {
        isLive || !sourceSeekable
    }

    /// Pure decision: whether the combined demux loop stops pulling packets. It stops once
    /// decoded audio holds `AudioLookaheadPolicy.targetLeadSeconds` over the clock, which is
    /// what the parked-video FIFO exists to allow; the packet cap is only a memory backstop,
    /// and letting it do the pacing would make the effective lead a function of frame rate.
    /// Before the clock is armed the lead is meaningless (the clock reads garbage), so only
    /// the backstop applies: the loop has to keep reading to produce the buffers that arm it.
    /// Retention of the ring the host builds for ITSELF on a live session with audio that the caller
    /// opened without a DVR window (Moon TV multi-picture grid, 2026-10-31).
    ///
    /// Live audio on the software path is delivered by the DVR feeder's look-ahead pump, which keeps
    /// `AudioLookaheadPolicy.targetLeadSeconds` of decoded audio ahead of the clock on its own thread
    /// (#107). That pump reads from the packet ring, so a live session opened with
    /// `dvrWindowSeconds == nil` ran the combined loop in lockstep instead: the clock armed on the first
    /// audio buffer at rate 1 and every later read was gated by the video layer's queue, so the audio
    /// renderer was never more than a few video frames ahead of the clock, and nothing at all once
    /// 1080i decode plus deinterlace ran at display pace (the pre-#107 chopping, which the ring path
    /// never sees because every single-picture live session has a window). The grid's pictures were the
    /// first live sessions in years to open without one (a heard antenna picture on the box: picture
    /// moving, volume 100, no sound; KAAA, Apple TV A12). The ring is for the pump alone: it is not
    /// offered as a rewind window (the engine publishes `liveWindow` only from the host's option) and
    /// grows no scrub stills (built only where the host asked for a window). Window and byte cap bound
    /// what the lead needs plus a join burst; the byte cap is the real limit on a tmp volume.
    nonisolated static let audioLookaheadRingWindowSeconds: Double = 30
    nonisolated static let audioLookaheadRingByteCap: Int64 = 32 << 20

    /// The window of the host's own look-ahead ring, or nil when the session needs none: not live
    /// (VOD decouples audio in the combined loop), a DVR window the caller asked for (that ring serves
    /// the pump already), or no audio decoder (nothing to lead with). Pure, for the tests.
    nonisolated static func audioLookaheadRingWindow(
        isLive: Bool,
        dvrWindowSeconds: Double?,
        hasAudioDecoder: Bool
    ) -> Double? {
        guard isLive, dvrWindowSeconds == nil, hasAudioDecoder else { return nil }
        return audioLookaheadRingWindowSeconds
    }

    nonisolated static func shouldHoldDemuxRead(
        parkedCount: Int,
        parkedCap: Int,
        clockArmed: Bool,
        lastAudioPts: Double,
        clockSeconds: Double
    ) -> Bool {
        if parkedCount >= parkedCap { return true }
        guard clockArmed, clockSeconds.isFinite else { return false }
        return AudioLookaheadPolicy.decide(
            clockArmed: true,
            preArmPacketsFed: 0,
            lastFedAudioPTS: lastAudioPts,
            clockSeconds: clockSeconds
        ) == .stop
    }

    // MARK: - Load

    func load(
        demuxer dem: Demuxer,
        startPosition: Double?,
        audioSourceStreamIndex: Int32?,
        isLive: Bool = false,
        dvrWindowSeconds: Double? = nil,
        dvrByteCap: Int64? = nil,
        ingestPaceFactor: Double? = nil,
        readAheadSeconds: Double? = nil
    ) async throws {
        self.demuxer = dem
        self.duration = dem.duration
        self.isLive = isLive
        self.ingestPaceFactor = ingestPaceFactor
        self.readAheadSeconds = readAheadSeconds.flatMap { $0.isFinite && $0 > 0 ? $0 : nil }

        guard dem.videoStreamIndex >= 0,
              let vStream = dem.stream(at: dem.videoStreamIndex) else {
            throw HostError.noVideoStream
        }
        self.videoStreamIndex = dem.videoStreamIndex
        let vtb = vStream.pointee.time_base
        self.videoTimeBaseSeconds = vtb.den > 0 ? Double(vtb.num) / Double(vtb.den) : 0
        // #315: armed once there is a video stream to display. A fresh host means a fresh layer, so
        // there is no carried-in picture to guard against here (the native path's problem).
        armReadyForDisplayObserver()

        // DVR ring scratch dir mirrors SegmentCache's <tmpdir>/aether-segments/<uuid> convention,
        // with a `dvr-` prefix. Claimed for this process before it is created
        // (ScratchDirectories), so neither the SegmentCache sweep nor the launch sweep removes it
        // while the ring runs; `PacketRingBuffer.close()` removes it and drops the claim.
        if isLive, let window = dvrWindowSeconds {
            var scratch: URL?
            do {
                let dir = try ScratchDirectories.makeOwnedDirectory(
                    named: "\(ScratchDirectories.ringPrefix)\(UUID().uuidString)")
                scratch = dir
                self.dvrRing = try PacketRingBuffer(windowSeconds: window, byteCap: dvrByteCap, scratch: dir)
                let readAheadText: String = self.readAheadSeconds.map { secs in
                    let bytes = ReadAheadBound.aheadBytes(forRingByteCap: dvrByteCap).map { "/\($0 >> 20)MB" } ?? ""
                    return String(format: "%.0fs", secs) + bytes
                } ?? "off"
                EngineLog.emit(
                    "[SWHost] DVR ring armed window=\(String(format: "%.0f", window))s "
                    + "byteCap=\(dvrByteCap.map { "\($0 >> 20)MB" } ?? "none") "
                    + "pace=\(ingestPaceFactor.map { String(format: "%.0fx", $0) } ?? "off") "
                    + "readAhead=\(readAheadText) "
                    + "scratch=\(dir.lastPathComponent)",
                    category: .swPlayback)
            } catch {
                EngineLog.emit("[SWHost] DVR ring create failed (\(error)); live-only fallback", category: .swPlayback)
                self.dvrRing = nil
                if let scratch { ScratchDirectories.removeOwnedDirectory(scratch) }
            }
        }

        // Resolve the audio stream up front so the session-start log and the decoder agree. #133:
        // live-TS AAC whose codecpar the probe left empty makes av_find_best_stream return -1; the
        // by-type fallback (live-only) is what keeps SW-routed live TS from coming up silent.
        let bestAudioIdx = dem.audioStreamIndex
        let resolvedAudioIdx = Self.resolveAudioStreamIndex(
            explicit: audioSourceStreamIndex,
            bestStream: bestAudioIdx,
            firstByType: dem.firstAudioStreamIndexByType,
            isLive: isLive
        )
        if audioSourceStreamIndex == nil, bestAudioIdx < 0, resolvedAudioIdx >= 0 {
            EngineLog.emit(
                "[SWHost] audio: av_find_best_stream found no usable audio "
                + "(live probe left empty codecpar?); falling back to first audio-type stream \(resolvedAudioIdx)",
                category: .swPlayback
            )
        }

        // Release-visible session-start log: SW-path black-screens were indistinguishable from "never dispatched" (DrHurt #4).
        let vCodecID = vStream.pointee.codecpar?.pointee.codec_id.rawValue ?? 0
        let aCodecID: UInt32 = resolvedAudioIdx >= 0
            ? (dem.stream(at: resolvedAudioIdx)?.pointee.codecpar?.pointee.codec_id.rawValue ?? 0)
            : 0
        EngineLog.emit(
            "[SWHost] session start: videoCodecID=\(vCodecID) "
            + "audioCodecID=\(aCodecID == 0 ? "none" : String(aCodecID)) "
            + "duration=\(String(format: "%.1f", dem.duration))s",
            category: .swPlayback
        )

        // HEVC -> VTDecompressionSession (HW) when VideoToolbox can HW-decode this exact format; everything
        // else -> libavcodec. Replace wholesale to prevent state bleed. #2: HardwareVideoDecoder requires a
        // HW decoder and has no software fallback, so an HEVC Rext (4:2:2/4:4:4/12-bit) stream routed here on
        // hardware without a HW decoder (Intel Macs / older Apple TV) would fail VT session creation and show a
        // black screen. Route those to libavcodec instead, which decodes them. Apple Silicon HW-decodes them,
        // so the probe keeps HardwareVideoDecoder there.
        if let codecpar = vStream.pointee.codecpar,
           codecpar.pointee.codec_id == AV_CODEC_ID_HEVC,
           VTCapabilityProbe.canHardwareDecode(codecpar: codecpar) {
            videoDecoder.close()
            videoDecoder = HardwareVideoDecoder()
            EngineLog.emit(
                "[SWHost] selected HardwareVideoDecoder (VT HEVC) for codec_id=\(codecpar.pointee.codec_id.rawValue)",
                category: .swPlayback
            )
        } else if !(videoDecoder is SoftwareVideoDecoder) {
            videoDecoder.close()
            videoDecoder = SoftwareVideoDecoder()
            EngineLog.emit(
                "[SWHost] selected SoftwareVideoDecoder (libavcodec) for codec_id="
                + "\(vStream.pointee.codecpar?.pointee.codec_id.rawValue ?? 0)",
                category: .swPlayback
            )
        }

        // Flip display layer into HDR mode before frames arrive; without this preferredDynamicRange stays .standard and PQ/HLG renders desaturated.
        if let codecpar = vStream.pointee.codecpar {
            let trc = codecpar.pointee.color_trc
            let sourceIsHDR = trc == AVCOL_TRC_SMPTE2084 || trc == AVCOL_TRC_ARIB_STD_B67
            if sourceIsHDR {
                renderer.setHDROutput(true)
                EngineLog.emit(
                    "[SWHost] HDR mode ON on display layer (transfer=\(trc.rawValue))",
                    category: .swPlayback
                )
            }
        }

        // Applied here (not init) so it also covers a decoder replaced above.
        (videoDecoder as? SoftwareVideoDecoder)?.deinterlaceConfig = deinterlaceConfig
        (videoDecoder as? SoftwareVideoDecoder)?.lowres = decodeLowres

        // E2: one stage per session, built before the decoder can call back. It answers every
        // question (setting, capability, size, display, pixel format, thermal) from the first frame
        // and logs each answer; a mode of `.off` is a stage that passes everything through and says
        // so once. Nothing here can fail the load: a stage that cannot start is plain playback.
        let stage = SuperResolutionStage(
            mode: superResolutionMode,
            displaySize: superResolutionDisplaySize,
            onStatus: onSuperResolutionStatus)
        superResolution = stage
        superResolutionForDecodeThread = stage
        // The stage may hold up to two frames the GPU is finishing; at the end of media the
        // renderer's drain takes them first.
        renderer.attach(superResolution: stage)

        try videoDecoder.open(stream: vStream) { [weak self] pixelBuffer, pts, hdr10PlusData in
            // Decoder callback is off-main; SampleBufferRenderer is internally locked.
            // The super resolution stage sits between the two. While it is not scaling it hands
            // the frame straight on; while it is, the frame goes to the GPU and this thread goes
            // back to decoding, and the scaled frames come out of this or a later call, in order,
            // each with its own timestamp and HDR10+ payload (`SampleBufferRenderer.enqueue(decoded:)`).
            // The counter below stays the decoder's: one per decoded frame, whenever it is shown.
            self?.renderer.enqueue(decoded: pixelBuffer, pts: pts, hdr10PlusData: hdr10PlusData,
                                   through: self?.superResolutionForDecodeThread)
            // First-frame milestone: demux reached a video packet + decoder produced a pixel buffer.
            if self?.bumpFramesEnqueued() == 0 {
                self?.noteFirstFrameEnqueuedForDisplayFallback()
                let pfType = CVPixelBufferGetPixelFormatType(pixelBuffer)
                EngineLog.emit(
                    "[SWHost] first video frame enqueued: "
                    + "pixfmt=0x\(String(pfType, radix: 16)) "
                    + "size=\(CVPixelBufferGetWidth(pixelBuffer))x\(CVPixelBufferGetHeight(pixelBuffer)) "
                    + "pts=\(String(format: "%.3f", pts.seconds))s",
                    category: .swPlayback
                )
            }
        }

        // Scrub stills for this route. Built only when there is a ring to read: without one there
        // is nothing behind the playhead to show, and the second AVCodecContext would be pure cost.
        // The codecpar is COPIED here, on the main actor, before the reader loop starts. The live
        // reader sits inside av_read_frame on this same AVFormatContext for the whole session, and
        // reading st->codecpar from the still queue while avformat may update it is a race.
        if dvrRing != nil, let vCodecpar = vStream.pointee.codecpar {
            ringStillDecoder = RingStillDecoder(
                codecpar: vCodecpar,
                containerSAR: vStream.pointee.sample_aspect_ratio,
                timeBase: vtb)
            if ringStillDecoder == nil {
                EngineLog.emit("[SWHost] ring still decoder unavailable (codecpar copy failed); no scrub stills",
                               category: .swPlayback)
            }
        }

        videoDecoder.onFirstHDR10PlusDetected = { [weak self] in
            self?.onFirstHDR10PlusDetected?()
        }
        videoDecoder.onA53Captions = { [weak self] triplets, pts in
            self?.onA53Captions?(triplets, pts)
        }

        if resolvedAudioIdx >= 0, let aStream = dem.stream(at: resolvedAudioIdx),
           let acp = aStream.pointee.codecpar {
            // Live AAC the probe never filled (sample_rate=0): assume 48 kHz stereo AAC-LC so channel
            // negotiation and the published track are correct. The AudioDecoder otherwise recovers
            // rate/channels from the first decoded frame, but not before the session reports zero.
            if Self.shouldRepairLiveAACCodecpar(
                isLive: isLive, codecID: acp.pointee.codec_id, sampleRate: acp.pointee.sample_rate) {
                Self.repairLiveAACCodecpar(acp)
                EngineLog.emit(
                    "[SWHost] audio: live AAC had no codec parameters from the probe; "
                    + "assuming 48 kHz stereo AAC-LC",
                    category: .swPlayback
                )
            }
            let aDec = AudioDecoder()
            aDec.setSpeakerGroupMode(speakerGroupMode)
            aDec.setNightMode(nightMode)
            do {
                try aDec.open(stream: aStream)
                self.audioDecoder = aDec
                self.audioStreamIndex = resolvedAudioIdx
                let atb = aStream.pointee.time_base
                self.audioTimeBaseSeconds = atb.den > 0 ? Double(atb.num) / Double(atb.den) : 0
            } catch {
                EngineLog.emit("[SWHost] audio open failed (\(error)); video-only", category: .swPlayback)
                self.audioStreamIndex = -1
            }
        }
        // A live session with audio and no DVR window from the caller gets a ring of its own, so the
        // audio is delivered by the feeder's look-ahead pump and not by the lockstep loop (see
        // `audioLookaheadRingWindow`). Placed after the still decoder's block on purpose: a ring that is
        // only there for the pump grows no scrub stills. A session whose caller asked for a window
        // already has its ring above and is untouched here.
        if dvrRing == nil,
           let window = Self.audioLookaheadRingWindow(
               isLive: isLive, dvrWindowSeconds: dvrWindowSeconds, hasAudioDecoder: audioDecoder != nil) {
            var scratch: URL?
            do {
                let dir = try ScratchDirectories.makeOwnedDirectory(
                    named: "\(ScratchDirectories.ringPrefix)\(UUID().uuidString)")
                scratch = dir
                self.dvrRing = try PacketRingBuffer(
                    windowSeconds: window, byteCap: Self.audioLookaheadRingByteCap, scratch: dir)
                EngineLog.emit(
                    "[SWHost] audio look-ahead ring armed window=\(String(format: "%.0f", window))s "
                    + "byteCap=\(Self.audioLookaheadRingByteCap >> 20)MB "
                    + "(live session with audio, no DVR window asked for) "
                    + "scratch=\(dir.lastPathComponent)",
                    category: .swPlayback)
            } catch {
                EngineLog.emit(
                    "[SWHost] audio look-ahead ring create failed (\(error)); lockstep live loop",
                    category: .swPlayback)
                self.dvrRing = nil
                if let scratch { ScratchDirectories.removeOwnedDirectory(scratch) }
            }
        }
        // Every soundtrack of a ring session rides in the ring (`SWAudioTrackSwitch`): parameters
        // copied here, on the main actor, before the reader starts and while nothing else reads them.
        // A stream whose copy fails is simply not carried; changing to it falls back to the reload.
        ringAudioStreams = [:]
        if isLive, dvrRing != nil, audioDecoder != nil {
            for info in dem.audioTrackInfos() {
                let idx = Int32(info.id)
                guard let stream = dem.stream(at: idx),
                      let copy = AudioCodecParametersCopy(stream: stream) else { continue }
                if Self.shouldRepairLiveAACCodecpar(
                    isLive: true, codecID: copy.pointer.pointee.codec_id,
                    sampleRate: copy.pointer.pointee.sample_rate) {
                    Self.repairLiveAACCodecpar(copy.pointer)
                }
                ringAudioStreams[idx] = copy
            }
            if ringAudioStreams.count > 1 {
                EngineLog.emit(
                    "[SWHost] ring carries \(ringAudioStreams.count) soundtracks "
                    + "(streams \(ringAudioStreams.keys.sorted().map(String.init).joined(separator: ","))), "
                    + "playing \(audioStreamIndex): a soundtrack change switches in place",
                    category: .swPlayback)
            }
        }
        activeAudio.change(to: SWActiveAudio.Track(
            streamIndex: audioStreamIndex, decoder: audioDecoder, timeBaseSeconds: audioTimeBaseSeconds))

        // #112 rework: capture embedded subtitle stream indices + time bases for the demux
        // loop's subtitle tap dispatch.
        var subIndices: Set<Int32> = []
        var subTimeBases: [Int32: AVRational] = [:]
        for info in dem.subtitleTrackInfos() {
            let idx = Int32(info.id)
            subIndices.insert(idx)
            subTimeBases[idx] = dem.stream(at: idx)?.pointee.time_base ?? AVRational(num: 1, den: 1000)
        }
        self.subtitleStreamIndices = subIndices
        self.subtitleStreamTimeBases = subTimeBases
        // #112: split-PES PGS streams (MPEG-TS) need display-set reassembly in the packet
        // store; the tap sink consults this per packet.
        self.splitDisplaySetSubtitleStreamIndices = dem.splitDisplaySetSubtitleStreamIndices()

        // AudioOutput owns the AVSampleBufferRenderSynchronizer (master clock). Created unconditionally: video-only previously got no clock (frozen frame, currentTime=0). Layer attached in play() after the engine hangs it in the view hierarchy (attaching free-floating fails FigVideoQueueRemote -12080 on tvOS 26+).
        self.audioOutput = AudioOutput()

        // Reset the live feeder state for the new session.
        resetFeederState()

        if let start = startPosition, start > 0 {
            // `start` is on the session axis. On a source with a mid-stream PTS origin (a raw off-air
            // recording) the reposition and the clock need it on the source axis, and the session
            // zero is pinned to that origin so the published position reads `start`, not the origin
            // plus it (SWSessionAxis). 0 on every zero-based source, where nothing changes.
            let zero = isLive ? 0 : SWSessionAxis.presetSessionZero(sourceOriginSeconds: dem.formatStartSeconds)
            if zero > 0 { pinClockSessionZero(zero) }
            let sourceStart = SWSessionAxis.sourceSeconds(sessionSeconds: start, sessionZero: zero)
            // #254: same off-main, deadline-bounded reposition the transport seek uses. A resume into a
            // remote source that has to scan for its landing would otherwise block the main thread here.
            _ = await dem.seekBounded(to: sourceStart, timeout: Self.seekBudgetSeconds, on: seekQueue)
            // This is load()'s only suspension point, so it is also the only place a stop() can land
            // mid-load. Arming the clock and publishing isReady on a session already torn down would
            // hand the engine a host it has stopped.
            guard !stopRequested else { return }
            // Mirror seek() skip-PTS + clock alignment so demux drops pre-keyframe frames and synchronizer starts at the resume offset.
            let startTime = CMTime(seconds: sourceStart, preferredTimescale: 90000)
            videoDecoder.skipUntilPTS = startTime
            renderer.setSkipThreshold(startTime)
            initialClockTime = startTime
            currentTime = start
        } else {
            initialClockTime = .zero
        }
        // A start at a position (Continue Watching, a Calm interlude handing the programme back, a
        // failure reopen) lands on the keyframe before it exactly like a seek, and used to start the
        // clock over silence the same way. The loop arms the clock stopped and holds it until audio
        // leads (SWSeekPrerollPolicy.startPrerolls).
        if SWSeekPrerollPolicy.startPrerolls(
            isLive: isLive, hasAudioDecoder: audioDecoder != nil,
            hasAudioOutput: audioOutput != nil, startSeconds: startPosition ?? 0) {
            seekPreroll.request(generation: seekGeneration)
        } else {
            seekPreroll.cancel()
        }

        startTimeUpdates()
        isReady = true
    }

    // MARK: - Transport

    func play() {
        // Resume after pause(): gate on clockArmed, not demuxLoopStarted. A rate change on the
        // un-anchored synchronizer (no media at its clock time yet) wedges the delayed-rate-change
        // machinery permanently frozen; the arming seekClock applies the current lastRate (#107).
        if pausedByHost {
            pausedByHost = false
            // A paused seek's preroll is still waiting for the loop: the loop starts the clock
            // once audio leads the target, so starting it here would run it ahead of the
            // undecoded target again (silence after the seek, SWSeekPrerollPolicy).
            let prerollPending = seekPreroll.isPending(generation: seekGeneration)
            // E-5: a hold the loop has already taken up (any kind) is the loop's to release; starting
            // the clock here would run it ahead of what the loop is still decoding for it.
            let clockHeld = clockHold.isHeld
            if SWSeekPrerollPolicy.playStartsClock(clockArmed: clockArmed, prerollPending: prerollPending,
                                                   clockHeld: clockHeld) {
                audioOutput?.setRate(lastRate)
            } else if clockArmed {
                EngineLog.emit("[SWHost] play: clock left to the "
                               + (clockHeld ? "loop's hold" : "post-seek preroll"), category: .swPlayback)
            }
            // The hold's publication clock starts again from play: a pause cleared it.
            if clockHeld { noteClockHold(true) }
        }
        if !demuxLoopStarted, let aOut = audioOutput {
            aOut.attachVideo(renderer)
        }
        if !demuxLoopStarted {
            demuxLoopStarted = true
            startDemuxLoop()
        }
        // Cold start: demux loop arms the clock on first decoded audio sample; don't eager-start.
        rate = lastRate
        isPlaying = true
        inFlightSeekResumeIntent = true
    }

    private var demuxLoopStarted: Bool = false

    /// #95 audio tap: mirrors every decoded audio CMSampleBuffer to the tap (nil = tap off).
    /// Set/cleared on the main actor by AetherEngine+AudioTap; read per packet on the demux and
    /// feeder threads (same unsynchronized-flag pattern as `_isPlaying`; worst case one buffer
    /// reaches a just-removed sink).
    nonisolated(unsafe) var audioTapSink: (@Sendable (CMSampleBuffer) -> Void)?

    /// #112 rework subtitle tap: the demux loop hands every embedded subtitle packet to this
    /// sink (nil = tap off), which copies the payload into the session's SubtitlePacketStore.
    /// Same unsynchronized-flag pattern as `audioTapSink`; the sink copies synchronously, so
    /// the packet pointer never escapes the demux thread. The trailing Bool marks packets of
    /// split-PES PGS streams (MPEG-TS) that need display-set reassembly in the store.
    nonisolated(unsafe) var subtitleTapSink: (@Sendable (Int32, UnsafeMutablePointer<AVPacket>, AVRational, Bool) -> Void)?

    /// #112 rework: embedded subtitle stream indices + time bases, captured at load before the
    /// demux loop starts (the SW host applies no stream discard, so these packets already flow).
    private(set) var subtitleStreamIndices: Set<Int32> = []
    private(set) var subtitleStreamTimeBases: [Int32: AVRational] = [:]
    /// #112: streams whose PGS display sets arrive split across PES packets (MPEG-TS) and need
    /// reassembly in the packet store. Captured at load, read by the tap sink per packet.
    private(set) var splitDisplaySetSubtitleStreamIndices: Set<Int32> = []

    /// Host's ASS markup preference for overlay decoders (mirrors the HLS session flag).
    var preserveASSMarkupForSubtitleTap = false
    var teletextPageForSubtitleTap: Int? = nil
    var deinterlaceConfig = DeinterlaceConfig()

    /// `LoadOptions.softwareDecodeLowres`, handed to the software decoder before it opens.
    var decodeLowres = 0

    /// Super resolution (E2): the host's request, the display it presents on and where status goes,
    /// all set by the engine before `load`. The stage itself is built at load, between the decoder
    /// callback and `renderer.enqueue`, and lives exactly as long as the session's decoder does.
    var superResolutionMode: SuperResolutionMode = .off
    var superResolutionDisplaySize: CGSize?
    var onSuperResolutionStatus: (@Sendable (SuperResolutionStatus) -> Void)?
    private(set) var superResolution: SuperResolutionStage?
    /// Read on the decode thread without touching the main actor; written once at load.
    nonisolated(unsafe) private var superResolutionForDecodeThread: SuperResolutionStage?

    /// Memory shed (fix F16): the stage is a session and a pool of scaled frames; both go.
    func disableSuperResolution(reason: String) {
        superResolution?.disable(reason: reason)
    }

    /// #112 rework: build an overlay decoder for any embedded subtitle stream, seeded from the
    /// session's video dims like the HLS tap routes. The drainer owns the returned decoder.
    func makeOverlayDecoder(streamIndex: Int32) -> EmbeddedSubtitleDecoder? {
        guard let dem = demuxer, let stream = dem.stream(at: streamIndex) else { return nil }
        let vpar = dem.stream(at: videoStreamIndex)?.pointee.codecpar
        let w = vpar?.pointee.width ?? 1920
        let h = vpar?.pointee.height ?? 1080
        return EmbeddedSubtitleDecoder(stream: stream,
                                       sourceVideoWidth: w > 0 ? w : 1920,
                                       sourceVideoHeight: h > 0 ? h : 1080,
                                       preserveASSMarkup: preserveASSMarkupForSubtitleTap,
                                       teletextPage: teletextPageForSubtitleTap)
    }

    func pause() {
        // Un-anchored clock: only latch the pause; the loops park on isPlaying (#107).
        if clockArmed {
            audioOutput?.pause()
        }
        pausedByHost = true
        rate = 0
        isPlaying = false
        inFlightSeekResumeIntent = false
        // A paused engine refilling is `.paused`, not `.rebuffering` (the audio host's rule).
        noteClockHold(false)
    }

    /// AE#374: stop the master clock on the last sample instead of letting it free-run past the end.
    ///
    /// `.ended` is terminal, so nothing will consume the clock again, but the synchronizer used to keep
    /// its rate: `currentTime` then walked past `duration` without bound (measured: 20.13 s published on
    /// a 12.0 s source, against a native session that parks on 11.97 s and stays there). Deferred by the
    /// audio still queued ahead of the playhead, because parking the synchronizer stops its renderers
    /// too and an immediate park would cut that tail. `pausedByHost` stays false: the viewer did not
    /// pause this, the source ran out.
    private func parkClockAtEndOfMedia() {
        guard !didParkClockAtEnd else { return }
        didParkClockAtEnd = true
        guard clockArmed, let aOut = audioOutput else { return }
        let tail = SoftwareEndOfMediaClock.tailPlayoutSeconds(
            clockSeconds: aOut.currentTimeSeconds,
            lastAudioPts: demuxDiag.snapshot.lastAudioPts
        )
        guard tail > 0 else { return parkClockNow() }
        Task { @MainActor [weak self] in
            try? await Task.sleep(nanoseconds: UInt64(tail * 1_000_000_000))
            self?.parkClockNow()
        }
    }

    private func parkClockNow() {
        guard !stopRequested, let aOut = audioOutput else { return }
        aOut.pause()
        rate = 0
        EngineLog.emit(
            "[SWHost] end of media: clock parked at "
            + "\(String(format: "%.3f", aOut.currentTimeSeconds))s",
            category: .swPlayback
        )
    }

    /// Background-enter (iOS keepalive): keep audio flowing, stop feeding video. The demux loop reads the flag.
    func enterBackgroundAudioOnly() {
        backgroundAudioOnly = true
    }

    /// Foreground return: resume video. Flush the video decoder + renderer (NOT audio) so video resyncs at the
    /// next keyframe; the synchronizer is already at the audio time, so the keyframe presents promptly. Order
    /// matters: while backgroundAudioOnly is still true the loop drops video and never touches videoDecoder /
    /// renderer, so flushing here from the main actor cannot race the demux queue. Clear the flag last.
    func exitBackgroundAudioOnly() {
        guard backgroundAudioOnly else { return }
        videoDecoder.flush()
        renderer.flush()
        backgroundAudioOnly = false
    }

    func setRate(_ newRate: Float) {
        lastRate = newRate
        rate = newRate
        // Same rule as play(): never rate-change the un-anchored synchronizer. A host setRate
        // right after load(), before the demux/feeder loop armed the clock, wedged the
        // delayed-rate-change machinery and froze live sessions on the first frame; the arming
        // seekClock picks up lastRate instead (#107).
        if clockArmed {
            audioOutput?.setRate(newRate)
        }
    }

    /// #254: the demuxer reposition is awaited off the main actor. It used to run inline here, and
    /// because `Demuxer.readPacket` holds the access lock across the whole `av_read_frame`, a seek
    /// issued while the demux loop sat in a slow remote read parked the main thread for the length of
    /// that read (App Hangs of 4.4 s and 5.2 s in the field on a WAN source).
    @discardableResult
    func seek(to seconds: Double) async -> Demuxer.RepositionOutcome {
        guard let dem = demuxer else { return .stalled }
        // Stop loop + bump generation to invalidate in-flight packets. Captured right after, so the
        // reposition can tell on `seekQueue` whether a newer seek has already taken over.
        bumpSeekGeneration()
        let generation = seekGeneration
        // #292: inside another seek's window `isPlaying` is that seek's parked flag, not the transport's
        // intent. Inherit what it captured, and hand the same value on to whoever supersedes this one.
        let wasPlaying = SeekResumeIntent.resolve(isPlaying: isPlaying,
                                                  seekInFlight: seekInFlight,
                                                  inFlightIntent: inFlightSeekResumeIntent)
        inFlightSeekResumeIntent = wasPlaying
        isPlaying = false

        // KEEP the deinterlace graph when this reposition stays inside one
        // continuous stream. A DVR rewind is a cursor move within the live
        // ring: the codec's buffered frames are stale, the Metal yadif graph is
        // not. Tearing it down here meant every Back 10 and every ladder step
        // rebuilt a VideoToolbox device and a compute pipeline, and every
        // rebuild is another chance for `hwDisabled` to latch and silently drop
        // 59.94p to 29.97p for the rest of the session. Added 2026-09-14.
        let staysInOneStream = isLive && dvrRing != nil
        if staysInOneStream {
            videoDecoder.flushCodec()
        } else {
            videoDecoder.flush()
        }
        audioDecoder?.flush()
        // Hold the last frame through the seek (don't blank the display) so the viewer sees the previous
        // frame until the post-seek frame decodes, instead of a black flash (issue #90). Stop/teardown and
        // background-return still clear via the default.
        renderer.flush(removingDisplayedImage: false)
        audioOutput?.flush()

        // Live source is forward-only; DVR rewind reseeds decoders from the ring without touching the live demuxer's read position.
        if isLive, let ring = dvrRing {
            await seekLiveDVR(to: seconds, ring: ring, wasPlaying: wasPlaying)
            return .landed
        }

        // `seconds` is on the session axis, the one `currentTime` is published on and the engine clamps
        // to `[0, duration]`. The reposition, the skip threshold and the clock are on the source axis.
        // Identity on a zero-based source; on a raw off-air recording the difference is hours.
        // Live (no ring) publishes against `sessionStartPts`, not the session zero: left untouched.
        let axis = isLive ? (zero: 0.0, pin: false) : SWSessionAxis.seekSessionZero(
            clockArmed: clockArmed, armedSessionZero: clockSessionZero,
            sourceOriginSeconds: dem.formatStartSeconds)
        if axis.pin { pinClockSessionZero(axis.zero) }
        let sourceSeconds = SWSessionAxis.sourceSeconds(sessionSeconds: seconds, sessionZero: axis.zero)
        if axis.zero > 0 {
            EngineLog.emit(
                "[SWHost] seek session=\(String(format: "%.2f", seconds))s -> source="
                + "\(String(format: "%.2f", sourceSeconds))s (zero=\(String(format: "%.2f", axis.zero))s"
                + "\(axis.pin ? ", pinned from container origin" : ""))",
                category: .swPlayback
            )
        }

        // Publish the target and hold it across the await, so the scrub clock snaps the way the native
        // path's optimistic publish does instead of drifting on the stale synchronizer anchor.
        currentTime = seconds
        seekInFlight = true
        let outcome = await dem.seekBounded(
            to: sourceSeconds, timeout: Self.seekBudgetSeconds, on: seekQueue,
            isSuperseded: { [weak self] in self?.seekGeneration != generation })
        // A newer seek owns the state from here: it published its own target and clears the hold itself.
        // stop() can also land in the await now that this suspends, and re-arming the clock or flipping
        // isPlaying on a torn-down session would resurrect a loop that has already been told to quit.
        guard seekGeneration == generation, !stopRequested else { return .superseded }
        seekInFlight = false
        if outcome == .stalled {
            EngineLog.emit(
                "[SWHost] reposition to \(String(format: "%.2f", seconds))s did not complete within "
                + "\(String(format: "%.0f", Self.seekBudgetSeconds))s; read position is undefined",
                category: .swPlayback
            )
        }

        let targetTime = CMTime(seconds: sourceSeconds, preferredTimescale: 90000)
        videoDecoder.skipUntilPTS = targetTime
        renderer.setSkipThreshold(targetTime)

        currentTime = seconds

        // #292: the intent is read HERE, not from what this seek captured on entry. `pause()` / `play()`
        // during the reposition rewrite the stash, and a landing that ignored them either overrode the
        // pause (kept playing) or, from the other side, anchored at rate 0 under a running loop.
        // Post-seek preroll: the clock waits at the target until the loop has audio for it. Requested
        // before the clock is anchored and before isPlaying wakes the loop, so the loop never sees a
        // stopped clock without the request that explains it.
        let prerolls = SWSeekPrerollPolicy.prerolls(
            isLive: isLive, hasAudioDecoder: audioDecoder != nil,
            hasAudioOutput: audioOutput != nil, demuxLoopRunning: demuxLoopRunning)
        if prerolls {
            seekPreroll.request(generation: generation)
        } else {
            seekPreroll.cancel()
        }
        let anchorRate = SWSeekPrerollPolicy.anchorRate(
            resumeIntent: inFlightSeekResumeIntent, lastRate: lastRate, prerolls: prerolls)
        if inFlightSeekResumeIntent {
            // Anchor clock at seek target: clock at .zero + PTS=seekTarget would stall rendering for seekTarget seconds (FigVideoQueueRemote -12080).
            audioOutput?.seekClock(to: targetTime, rate: anchorRate)
            isPlaying = true
        } else {
            // Paused seek: anchor at target with rate 0 so play() resumes from the seek position (without this, scrubs freeze or drop all samples).
            audioOutput?.seekClock(to: targetTime, rate: anchorRate)
            pausedByHost = true
        }
        // Arm now so the demux loop doesn't re-arm at stale initialClockTime (a pre-first-audio seek snapped back to session start without this).
        clockArmed = true
        return outcome
    }

    /// Live DVR rewind: reseeds decoder from the ring (source PTS axis; maps via sessionStartPts) without touching the live demuxer. After return, the loop reads new packets forward and plays back to live.
    private func seekLiveDVR(to targetSession: Double, ring: PacketRingBuffer, wasPlaying: Bool) async {
        let startPts: Double = {
            liveEdgeLock.lock(); defer { liveEdgeLock.unlock() }
            return sessionStartPts.isFinite ? sessionStartPts : 0
        }()
        let targetSource = startPts + targetSession

        let targetTime = CMTime(seconds: targetSource, preferredTimescale: 90000)
        videoDecoder.skipUntilPTS = targetTime
        renderer.setSkipThreshold(targetTime)

        // Anchor clock at target (paused scrubs: rate 0 so resume continues from seek position).
        if wasPlaying {
            audioOutput?.seekClock(to: targetTime, rate: lastRate)
        } else {
            audioOutput?.seekClock(to: targetTime, rate: 0)
            pausedByHost = true
        }
        clockArmed = true

        // Reposition cursor to the newest keyframe at or before target. If the target precedes every
        // retained keyframe, fall to the EARLIEST keyframe, not seqBounds.first, which can be a mid-GOP
        // leading entry before the ring's first eviction and would decode as garbage until the next keyframe.
        let seq = ring.seq(forKeyframeAtOrBefore: targetSource)
            ?? ring.firstKeyframeSeq()
            ?? ring.seqBounds.first
        setFeedCursor(seq)
        EngineLog.emit(
            "[SWHost] DVR rewind: targetSession=\(String(format: "%.2f", targetSession)) "
            + "targetSource=\(String(format: "%.2f", targetSource)) -> cursor seq=\(seq)",
            category: .swPlayback
        )

        currentTime = targetSession
        if wasPlaying {
            isPlaying = true
        }
    }

    // MARK: - Soundtrack change in place (SWAudioTrackSwitch)

    /// Changes the soundtrack without reopening anything: the ring already carries `streamIndex`, so
    /// the new track's decoder is opened here and handed to the feeder, which flushes the audio
    /// renderer and starts the new track just after the clock. The picture, the clock, the position
    /// and the rewind history are untouched. Returns nil when the change was made, or why it could not
    /// be (the engine then reloads as before).
    func switchAudioTrackInPlace(to streamIndex: Int32) -> SWAudioTrackSwitch.Refusal? {
        if let refusal = SWAudioTrackSwitch.refusal(
            isLive: isLive, hasRing: dvrRing != nil,
            carried: ringAudioStreamIndices, target: streamIndex) {
            EngineLog.emit("[SWHost] soundtrack \(audioStreamIndex) -> \(streamIndex): no in-place change "
                           + "(\(refusal.rawValue))", category: .swPlayback)
            return refusal
        }
        guard let params = ringAudioStreams[streamIndex] else { return .notCarried }
        let decoder = AudioDecoder()
        decoder.setSpeakerGroupMode(speakerGroupMode)
        decoder.setNightMode(nightMode)
        do {
            try decoder.open(codecpar: params.pointer, timeBase: params.timeBase)
        } catch {
            EngineLog.emit("[SWHost] soundtrack \(audioStreamIndex) -> \(streamIndex): decoder would not open "
                           + "(\(error)); no in-place change", category: .swPlayback)
            return .decoderFailed
        }
        let previous = audioStreamIndex
        audioDecoder = decoder
        audioStreamIndex = streamIndex
        audioTimeBaseSeconds = params.timeBaseSeconds
        activeAudio.change(to: SWActiveAudio.Track(
            streamIndex: streamIndex, decoder: decoder, timeBaseSeconds: params.timeBaseSeconds))
        EngineLog.emit(
            "[SWHost] soundtrack \(previous) -> \(streamIndex) in place at clock "
            + "\(String(format: "%.3f", audioOutput?.currentTimeSeconds ?? .nan))s "
            + "(no reopen: picture, position and rewind history kept)",
            category: .swPlayback)
        // A paused feeder waits on the condition; wake it to take the change up.
        demuxCondition.lock()
        demuxCondition.broadcast()
        demuxCondition.unlock()
        return nil
    }

    /// True when this session can serve a ring-backed scrub still. Capability, not per-position
    /// availability: a nil from `ringScrubStill` for a position the ring has evicted, or has not
    /// reached yet, is the ordinary answer.
    var supportsRingStills: Bool { dvrRing != nil && ringStillDecoder != nil }

    /// One still from the DVR ring at `seconds` on the session axis (the axis `currentTime` and
    /// `seek(to:)` use). Converts to the source PTS axis the ring is keyed on exactly the way
    /// `seekLiveDVR` does, then decodes on the still decoder's own queue. Touches neither the live
    /// demuxer, nor the feed cursor, nor the playing decoder's state.
    ///
    /// `ring` and `decoder` are captured as locals before the await on purpose: `stop()` nils both,
    /// and the captured objects keep the decode's inputs alive through it. `PacketRingBuffer.close()`
    /// clears its entries synchronously, so a decode racing a stop reads an empty ring and returns
    /// nil, which is the right answer.
    func ringScrubStill(atSessionSeconds seconds: Double, maxWidth: Int) async -> CGImage? {
        guard isLive, let ring = dvrRing, let decoder = ringStillDecoder else { return nil }
        let startPts: Double = {
            liveEdgeLock.lock(); defer { liveEdgeLock.unlock() }
            return sessionStartPts.isFinite ? sessionStartPts : 0
        }()
        return await decoder.still(from: ring,
                                   atSourceSeconds: startPts + seconds,
                                   maxWidth: maxWidth)
    }

    /// Reconstruct AVPacket from ring entry, convert PTS from seconds back to stream time_base, and route to decoders. Returns true when audio buffers were enqueued (used for feeder clock arming).
    @discardableResult
    nonisolated private static func feedRingPacket(
        _ pkt: PacketRingBuffer.Packet,
        videoDecoder: any VideoDecodingPipeline,
        audioDecoder: AudioDecoder?,
        audioOutput: AudioOutput?,
        videoStreamIndex: Int32,
        audioStreamIndex: Int32,
        videoTimeBaseSeconds: Double,
        audioTimeBaseSeconds: Double,
        audioTapSink: (@Sendable (CMSampleBuffer) -> Void)?
    ) -> Bool {
        let tbSec = pkt.isVideo ? videoTimeBaseSeconds : audioTimeBaseSeconds
        guard tbSec > 0, !pkt.bytes.isEmpty else { return false }

        guard let p = trackedPacketAlloc() else { return false }
        var avPkt: UnsafeMutablePointer<AVPacket>? = p
        defer { trackedPacketFree(&avPkt) }

        if av_new_packet(p, Int32(pkt.bytes.count)) < 0 { return false }
        pkt.bytes.withUnsafeBytes { raw in
            if let base = raw.baseAddress, let dst = p.pointee.data {
                memcpy(dst, base, pkt.bytes.count)
            }
        }
        p.pointee.pts = Int64((pkt.pts / tbSec).rounded())
        p.pointee.dts = p.pointee.pts
        p.pointee.flags = pkt.isKeyframe ? AV_PKT_FLAG_KEY : 0
        p.pointee.stream_index = pkt.isVideo ? videoStreamIndex : audioStreamIndex

        if pkt.isVideo {
            videoDecoder.decode(packet: p)
            return false
        } else if let aDec = audioDecoder, let aOut = audioOutput {
            var enqueued = false
            for buf in aDec.decode(packet: p) {
                audioTapSink?(buf)   // #95: mirror before enqueue
                aOut.enqueue(sampleBuffer: buf)
                enqueued = true
            }
            return enqueued
        }
        return false
    }

    func stop() {
        stopRequested = true
        isPlaying = false
        seekInFlight = false
        seekPreroll.cancel()
        clockHold.setObserver(nil)
        rebufferPublishTask?.cancel()
        rebufferPublishTask = nil
        isRebuffering = false
        isClockWedgeSuspected = false
        timeTimer?.cancel()
        timeTimer = nil
        renderer.subtitleCompositor.reset()

        dvrRing?.close()
        dvrRing = nil
        ringAudioStreams = [:]
        liveEdgeLock.lock()
        sessionStartPts = .nan
        newestSourcePts = .nan
        liveEdgeGuard = LiveEdgeGuard()
        liveEdgeLock.unlock()

        if let aOut = audioOutput {
            aOut.stop()
            aOut.detachVideo(renderer)
        }
        audioOutput = nil
        audioDecoder?.close()
        audioDecoder = nil
        videoDecoder.close()
        // E2: after the decoder, so no callback is left to hand the stage a frame; before the
        // renderer flush, so the last scaled frames are released with the rest.
        superResolutionForDecodeThread = nil
        superResolution?.shutdown()
        superResolution = nil
        renderer.attach(superResolution: nil)
        // Torn down beside the playback decoder so the two decoders this session owns are visibly
        // released together. Non-blocking by contract (see RingStillDecoder.close): stop() runs on
        // the main actor and a still may be mid-decode on the still queue.
        ringStillDecoder?.close()
        ringStillDecoder = nil
        renderer.flush()
        demuxer?.close()
        demuxer = nil

        isReady = false
        // #315: the session's picture goes with the session. `flush()` above already removed it.
        disarmReadyForDisplayObserver()
        isVideoReadyForDisplay = false
    }

    var volume: Float {
        get { audioOutput?.volume ?? 1.0 }
        set { audioOutput?.volume = newValue }
    }

    // MARK: - Demux loop

    /// Capture dependencies as locals so the demux loop runs off-main without re-entering the actor.
    private func startDemuxLoop() {
        guard let dem = demuxer else { return }
        let vDec = videoDecoder
        let vIdx = videoStreamIndex
        let aDec = audioDecoder
        let aOut = audioOutput
        let aIdx = audioStreamIndex
        let rndr = renderer
        let condition = demuxCondition
        let initialClock = initialClockTime
        // Read at arm time, not captured: a host setRate between load and arming must reach
        // the anchor (the eager synchronizer call it replaced is gated on clockArmed, #107).
        let currentRate: @Sendable () -> Float = { [weak self] in self?.lastRate ?? 1.0 }
        let ring = dvrRing
        let vTbSec = videoTimeBaseSeconds
        let aTbSec = audioTimeBaseSeconds
        let liveSession = isLive
        // The live edge follows the newest PTS the way the ring's does, behind the same guard
        // (`LiveEdgeGuard`): a corrupt packet never moves it, and a leap far past it is ignored
        // until the packets after it confirm it.
        let noteEdge: @Sendable (Double, Bool) -> Void = { [weak self] ptsSec, corrupt in
            guard let self, ptsSec.isFinite else { return }
            self.liveEdgeLock.lock()
            let edge = self.newestSourcePts.isNaN ? -Double.infinity : self.newestSourcePts
            if self.liveEdgeGuard.judge(pts: ptsSec, edge: edge, corrupt: corrupt) == .advance {
                if self.sessionStartPts.isNaN { self.sessionStartPts = ptsSec }
                if self.newestSourcePts.isNaN || ptsSec > self.newestSourcePts {
                    self.newestSourcePts = ptsSec
                }
            }
            self.liveEdgeLock.unlock()
        }
        let getIsPlaying: @Sendable () -> Bool = { [weak self] in self?.isPlaying ?? false }
        let getStopRequested: @Sendable () -> Bool = { [weak self] in self?.stopRequested ?? true }
        // #95: resolved per packet so a tap installed mid-session is picked up by running loops.
        let getAudioTapSink: @Sendable () -> ((@Sendable (CMSampleBuffer) -> Void)?) = { [weak self] in
            self?.audioTapSink
        }
        // #112 rework: same late-install resolution for the subtitle tap.
        let getSubtitleTapSink: @Sendable () -> ((@Sendable (Int32, UnsafeMutablePointer<AVPacket>, AVRational, Bool) -> Void)?) = { [weak self] in
            self?.subtitleTapSink
        }
        let subIndices = subtitleStreamIndices
        let subTimeBases = subtitleStreamTimeBases
        let subSplitSetIndices = splitDisplaySetSubtitleStreamIndices
        let onError: @Sendable (String) -> Void = { [weak self] msg in
            Task { @MainActor [weak self] in
                self?.failure = PlaybackErrorInfo(kind: .softwarePipelineFailed, message: msg)
            }
        }
        let onEnd: @Sendable () -> Void = { [weak self] in
            // AE#374: the diagnostic line has to say the producer is done, or a falling aLead over a
            // frozen audio PTS reads exactly like drift on a running session.
            self?.demuxDiag.markSourceExhausted()
            Task { @MainActor [weak self] in
                guard let self else { return }
                self.parkClockAtEndOfMedia()
                self.didReachEnd = true
                self.isPlaying = false
            }
        }

        // Live + DVR ring: reader/feeder split; live-only and VOD use the combined loop below.
        let getClockArmed: @Sendable () -> Bool = { [weak self] in
            self?.clockArmed ?? true
        }
        let setClockArmed: @Sendable () -> Void = { [weak self] in
            self?.clockArmed = true
        }
        let getSeekGeneration: @Sendable () -> UInt64 = { [weak self] in
            self?.seekGeneration ?? 0
        }
        let getBackgroundAudioOnly: @Sendable () -> Bool = { [weak self] in
            self?.backgroundAudioOnly ?? false
        }
        // #107: the demux loop reports the resolved session-zero offset when it re-anchors
        // the clock at a deviating first-sample PTS (mid-stream-joined source).
        let onClockAnchored: @Sendable (Double) -> Void = { [weak self] zero in
            self?.adoptAnchoredSessionZero(zero)
        }

        if liveSession, let ring {
            let readCursor: @Sendable () -> Int = { [weak self] in
                self?.readFeedCursor() ?? 0
            }
            let advanceCursor: @Sendable (Int) -> Void = { [weak self] old in
                self?.advanceFeedCursor(from: old)
            }
            let clampCursor: @Sendable (Int, Int) -> Void = { [weak self] old, first in
                self?.clampFeedCursor(from: old, to: first)
            }
            let setSourceEnded: @Sendable () -> Void = { [weak self] in
                self?.sourceEnded = true
            }
            let getSourceEnded: @Sendable () -> Bool = { [weak self] in
                self?.sourceEnded ?? true
            }
            // Stage 2c: the PTS under the feed cursor, nil at the edge. The pacer only engages
            // while the reader is far ahead of it.
            let cursorPts: @Sendable () -> Double? = { [weak self] in
                guard let self else { return nil }
                return ring.pts(atSeq: self.readFeedCursor())
            }
            let paceFactor = ingestPaceFactor
            // Recording joins: the read-ahead bound reads the cursor's lead in seconds and in ring
            // bytes; nil for every other session.
            let readAhead = readAheadSeconds.map {
                ReadAheadBound(aheadSeconds: $0,
                               aheadBytes: ReadAheadBound.aheadBytes(forRingByteCap: ring.byteCap))
            }
            let cursorBytesAhead: @Sendable () -> Int64? = { [weak self] in
                guard let self else { return nil }
                return ring.bytesRetained(fromSeq: self.readFeedCursor())
            }
            // Every soundtrack the ring carries is written into it, and always the one playing (even
            // when its parameters could not be copied for a later change).
            let ringAudio: [Int32: Double] = Self.ringAudioTimeBases(
                carried: ringAudioStreams.mapValues { $0.timeBaseSeconds },
                playing: aIdx, playingTimeBaseSeconds: aTbSec)
            demuxQueue.async {
                Self.runLiveReaderLoop(
                    demuxer: dem,
                    videoStreamIndex: vIdx,
                    audioStreamTimeBases: ringAudio,
                    condition: condition,
                    ring: ring,
                    videoTimeBaseSeconds: vTbSec,
                    noteEdge: noteEdge,
                    stopRequested: getStopRequested,
                    onError: onError,
                    onSourceEnded: setSourceEnded,
                    ingestPaceFactor: paceFactor,
                    cursorPts: cursorPts,
                    readAhead: readAhead,
                    cursorBytesAhead: cursorBytesAhead,
                    subtitleStreamIndices: subIndices,
                    subtitleTimeBases: subTimeBases,
                    splitDisplaySetSubtitleStreamIndices: subSplitSetIndices,
                    subtitleTapSink: getSubtitleTapSink
                )
            }
            let lookahead = audioLookahead
            let hold = clockHold
            let active = activeAudio
            feedQueue.async {
                Self.runLiveFeederLoop(
                    videoDecoder: vDec,
                    activeAudio: active,
                    audioOutput: aOut,
                    videoStreamIndex: vIdx,
                    renderer: rndr,
                    condition: condition,
                    ring: ring,
                    audioLookahead: lookahead,
                    clockHold: hold,
                    videoTimeBaseSeconds: vTbSec,
                    readCursor: readCursor,
                    advanceCursor: advanceCursor,
                    clampCursor: clampCursor,
                    currentRate: currentRate,
                    isPlaying: getIsPlaying,
                    stopRequested: getStopRequested,
                    sourceEnded: getSourceEnded,
                    clockArmed: getClockArmed,
                    markClockArmed: setClockArmed,
                    onEnd: onEnd,
                    audioTapSink: getAudioTapSink
                )
            }
            return
        }

        let diag = demuxDiag
        let preroll = seekPreroll
        let takeSeekPreroll: @Sendable (UInt64) -> Bool = { preroll.take(generation: $0) }
        let isSeekPrerollPending: @Sendable (UInt64) -> Bool = { preroll.isPending(generation: $0) }
        let hold = clockHold
        demuxLoopRunning = true
        demuxQueue.async { [weak self] in
            defer { self?.demuxLoopRunning = false }
            Self.runDemuxLoop(
                demuxer: dem,
                videoDecoder: vDec,
                videoStreamIndex: vIdx,
                audioDecoder: aDec,
                audioOutput: aOut,
                audioStreamIndex: aIdx,
                renderer: rndr,
                condition: condition,
                initialClockTime: initialClock,
                currentRate: currentRate,
                diag: diag,
                clockHold: hold,
                ring: ring,
                videoTimeBaseSeconds: vTbSec,
                audioTimeBaseSeconds: aTbSec,
                isLive: liveSession,
                foldTimeline: Self.shouldFoldTimeline(
                    isLive: liveSession, sourceSeekable: dem.isSourceSeekable),
                noteEdge: noteEdge,
                isPlaying: getIsPlaying,
                stopRequested: getStopRequested,
                clockArmed: getClockArmed,
                markClockArmed: setClockArmed,
                onClockAnchored: onClockAnchored,
                seekGeneration: getSeekGeneration,
                backgroundAudioOnly: getBackgroundAudioOnly,
                onError: onError,
                onEnd: onEnd,
                audioTapSink: getAudioTapSink,
                subtitleStreamIndices: subIndices,
                subtitleTimeBases: subTimeBases,
                splitDisplaySetSubtitleStreamIndices: subSplitSetIndices,
                subtitleTapSink: getSubtitleTapSink,
                takeSeekPreroll: takeSeekPreroll,
                isSeekPrerollPending: isSeekPrerollPending
            )
        }
    }

    /// The audio streams the live reader writes into the ring, with their time bases: every carried
    /// soundtrack (`SWAudioTrackSwitch`), and the one playing whatever else is carried.
    nonisolated static func ringAudioTimeBases(
        carried: [Int32: Double], playing: Int32, playingTimeBaseSeconds: Double
    ) -> [Int32: Double] {
        var streams = carried
        if playing >= 0, streams[playing] == nil { streams[playing] = playingTimeBaseSeconds }
        return streams
    }

    /// The read-ahead bound's two log lines: the start of a holding episode and its end.
    nonisolated static func readAheadLine(_ change: ReadAheadBound.Transition, bound: ReadAheadBound,
                                          edge: Double, lead: Double?, leadBytes: Int64?) -> String {
        let edgeText = String(format: "%.1f", edge)
        switch change {
        case .engaged:
            let byteBound = bound.aheadBytes.map { " / \($0 >> 20)MB" } ?? ""
            return "[SWHost] read-ahead holding at edge \(edgeText)s: "
                + "\(String(format: "%.0f", lead ?? 0))s and \((leadBytes ?? 0) >> 20)MB ahead of the viewer "
                + "(bound \(String(format: "%.0f", bound.aheadSeconds))s\(byteBound))"
        case .released:
            let leadText = lead.map { String(format: "%.0fs", $0) } ?? "none, the viewer is at the edge"
            return "[SWHost] read-ahead released at edge \(edgeText)s (lead \(leadText))"
        }
    }

    /// Timeline lines (confirmed seams, discarded outliers, refused packets) one demux loop writes
    /// per session at most.
    nonisolated static let timelineLogCap = 20

    /// One log line for a fold event.
    nonisolated static func timelineEventLine(_ event: LiveTimelineFold.Event, stream: String) -> String {
        func f(_ v: Double) -> String { String(format: "%.2f", v) }
        switch event {
        case .confirmed(let seam):
            return "[SWHost] live PTS discontinuity (\(stream)): prevPts=\(f(seam.previousRawSeconds))s "
                + "rawPts=\(f(seam.rawSeconds))s delta=\(f(seam.deltaSeconds))s -> "
                + "offset=\(f(seam.offsetSeconds))s (confirmed by "
                + "\(LiveTimelineFold.confirmPackets) packets on the new clock; timeline held continuous)"
        case .discarded(let seam, let packets):
            return "[SWHost] live PTS outlier (\(stream)): rawPts=\(f(seam.rawSeconds))s, "
                + "\(f(seam.deltaSeconds))s off the stream's clock at \(f(seam.previousRawSeconds))s, "
                + "\(packets) packet(s); discarded, the timeline and the edge did not move"
        }
    }

    // MARK: - Live reader loop (DVR sessions)

    /// Source -> ring (runs regardless of play/pause). Discontinuity reconciliation before ring append so the ring carries one continuous timeline.
    /// Internal (not private) so a test can run it over a damaged capture to its end.
    nonisolated static func runLiveReaderLoop(
        demuxer: Demuxer,
        videoStreamIndex: Int32,
        audioStreamTimeBases: [Int32: Double],
        condition: NSCondition,
        ring: PacketRingBuffer,
        videoTimeBaseSeconds: Double,
        noteEdge: @Sendable (Double, Bool) -> Void,
        stopRequested: @Sendable () -> Bool,
        onError: @Sendable (String) -> Void,
        onSourceEnded: @Sendable () -> Void,
        ingestPaceFactor: Double? = nil,
        cursorPts: @Sendable () -> Double? = { nil },
        readAhead: ReadAheadBound? = nil,
        cursorBytesAhead: @Sendable () -> Int64? = { nil },
        subtitleStreamIndices: Set<Int32> = [],
        subtitleTimeBases: [Int32: AVRational] = [:],
        splitDisplaySetSubtitleStreamIndices: Set<Int32> = [],
        subtitleTapSink: @Sendable () -> ((@Sendable (Int32, UnsafeMutablePointer<AVPacket>, AVRational, Bool) -> Void)?) = { nil }
    ) {
        // One continuous timeline into the ring: see LiveTimelineFold for the seam rules, and for
        // why audio adopts a seam only once its own timestamps have crossed it.
        var fold = LiveTimelineFold()
        // One fold per soundtrack the ring carries (`SWAudioTrackSwitch`), each fed the same video
        // seams, so every track is on the picture's timeline whichever one is decoded. For the track
        // playing this is exactly the single fold it had before.
        var audioFolds: [Int32: LiveTimelineFold] = audioStreamTimeBases.mapValues { _ in LiveTimelineFold() }
        // Every confirmed seam, discarded outlier and refused packet is logged, up to a cap per
        // session, so a source that damages its timestamps all the time cannot flood the log.
        var timelineLines = 0
        func logTimeline(_ line: String) {
            guard timelineLines < Self.timelineLogCap else { return }
            timelineLines += 1
            EngineLog.emit(line + (timelineLines == Self.timelineLogCap ? " [further timeline lines unlogged]" : ""),
                           category: .swPlayback)
        }
        var lastSeenExtradata: Data? = nil
        // Stage 2c: hold the reader to `ingestPaceFactor` x real time while it is far ahead of the
        // feeder, so a long head start does not run the demuxer at line rate against the decoder.
        var pacer = ingestPaceFactor.map { IngestPacer(factor: $0) }
        var pacerWasEngaged = false
        // Recording joins: hold the reader within `readAhead` of the viewer instead of letting it
        // run to the file's end, so the ring never has to hold the whole way to live.
        var readAheadBound = readAhead
        // F18: an append that fails (a full tmp volume, most likely) used to vanish into `try?`, and
        // the feeder then ran dry with nothing in the log to say why the picture froze.
        var appendFailures = RingAppendFailureLimiter()

        defer {
            condition.lock()
            condition.broadcast()
            condition.unlock()
        }

        func readerIteration() -> Bool {
            let packet: UnsafeMutablePointer<AVPacket>?
            do {
                packet = try demuxer.readPacket()
            } catch {
                EngineLog.emit("[SWHost] live reader read failed: \(error)", category: .swPlayback)
                onError("Playback error: \(error.localizedDescription)")
                onSourceEnded()
                return false
            }
            guard let packet else {
                // A live origin that went away, or a growing source (an in-progress recording) that
                // reached its true end: the reader's own line above this one says which. Either way
                // the feeder drains the ring to the end before the session ends.
                EngineLog.emit("[SWHost] live reader EOF (source lost or ended); draining the ring", category: .swPlayback)
                onSourceEnded()
                return false
            }

            let streamIdx = packet.pointee.stream_index

            // In-band codec parameter change detection. libavcodec SW
            // decoders pick up in-band SPS/PPS changes on their own; the
            // VT HEVC path keeps its session-start format description and
            // would wedge or corrupt on a real change. Log loudly so a
            // real-world repro is identifiable; the
            // VTDecompressionSession reinit is gated on one.
            if streamIdx == videoStreamIndex {
                var sdSize: Int = 0
                if let sd = av_packet_get_side_data(packet, AV_PKT_DATA_NEW_EXTRADATA, &sdSize),
                   sdSize > 0 {
                    let newExtra = Data(bytes: sd, count: sdSize)
                    if newExtra != lastSeenExtradata {
                        lastSeenExtradata = newExtra
                        EngineLog.emit(
                            "[SWHost] WARNING: in-band video extradata change (\(sdSize) bytes) "
                            + "on the live source. SW decoders follow in-band parameter sets; "
                            + "the VT HEVC decoder keeps its session-start format description "
                            + "and needs a reinit if artifacts follow.",
                            category: .swPlayback
                        )
                    }
                }
            }

            // Live PTS-discontinuity: same accrual as the combined loop, per stream.
            let isVideo = streamIdx == videoStreamIndex
            let audioTimeBaseSeconds = audioStreamTimeBases[streamIdx] ?? 0
            let isAudio = !isVideo && audioStreamTimeBases[streamIdx] != nil

            // NOPTS repair: ring gates on valid PTS; MPEG-TS/H.264 field packets with NOPTS would starve the decoder. Synthesize PTS from DTS.
            if isVideo || isAudio,
               packet.pointee.pts == Int64.min, packet.pointee.dts != Int64.min {
                packet.pointee.pts = packet.pointee.dts
            }

            // FFmpeg's own word that this packet arrived damaged (a continuity or transport error
            // on the way): its timestamp decides nothing (LiveTimelineFold, LiveEdgeGuard).
            let corrupt = (packet.pointee.flags & AV_PKT_FLAG_CORRUPT) != 0

            if isVideo, videoTimeBaseSeconds > 0, packet.pointee.pts != Int64.min {
                let rawPtsSec = Double(packet.pointee.pts) * videoTimeBaseSeconds
                for key in audioFolds.keys { _ = audioFolds[key]?.foldVideo(rawSeconds: rawPtsSec, corrupt: corrupt) }
                if let event = fold.foldVideo(rawSeconds: rawPtsSec, corrupt: corrupt).event {
                    logTimeline(Self.timelineEventLine(event, stream: "video"))
                }
            } else if isAudio, audioTimeBaseSeconds > 0, packet.pointee.pts != Int64.min {
                let raw = Double(packet.pointee.pts) * audioTimeBaseSeconds
                if let event = audioFolds[streamIdx]?.foldAudioReporting(rawSeconds: raw, corrupt: corrupt).event {
                    logTimeline(Self.timelineEventLine(event, stream: "audio \(streamIdx)"))
                }
            }
            let discontinuityOffsetSec = isAudio
                ? (audioFolds[streamIdx]?.offsetSeconds(isVideo: false, isAudio: true) ?? 0)
                : fold.offsetSeconds(isVideo: isVideo, isAudio: false)
            if discontinuityOffsetSec != 0 {
                let tbSec = isVideo ? videoTimeBaseSeconds : audioTimeBaseSeconds
                if tbSec > 0 {
                    let offsetTicks = Int64((discontinuityOffsetSec / tbSec).rounded())
                    if packet.pointee.pts != Int64.min { packet.pointee.pts -= offsetTicks }
                    if packet.pointee.dts != Int64.min { packet.pointee.dts -= offsetTicks }
                }
            }

            if isVideo || isAudio {
                let tbSec = isVideo ? videoTimeBaseSeconds : audioTimeBaseSeconds
                let rawPts = packet.pointee.pts
                if rawPts != Int64.min, tbSec > 0 {
                    let ptsSec = Double(rawPts) * tbSec
                    noteEdge(ptsSec, corrupt)
                    if let data = packet.pointee.data, packet.pointee.size > 0 {
                        let bytes = Data(bytes: data, count: Int(packet.pointee.size))
                        let isKey = isVideo && (packet.pointee.flags & AV_PKT_FLAG_KEY) != 0
                        // Best-effort: a write failure just shrinks the
                        // rewind window, it must not stall the reader. It is
                        // logged, rate-limited (RingAppendFailureLimiter).
                        do {
                            let stored = try ring.append(pts: ptsSec, isKeyframe: isKey, isVideo: isVideo,
                                                         bytes: bytes, streamIndex: streamIdx, corrupt: corrupt)
                            if !stored {
                                logTimeline(
                                    "[SWHost] DVR ring refused a \(isVideo ? "video" : "audio \(streamIdx)") packet "
                                    + "at \(String(format: "%.2f", ptsSec))s\(corrupt ? " (corrupt)" : ""): "
                                    + "far past the edge and not confirmed; the edge did not move")
                            }
                            if let run = appendFailures.noteSuccess() {
                                EngineLog.emit(
                                    "[SWHost] DVR ring append recovered after \(run) failed packet(s)",
                                    category: .swPlayback)
                            }
                        } catch {
                            let now = ProcessInfo.processInfo.systemUptime
                            if let report = appendFailures.noteFailure(now: now) {
                                EngineLog.emit(
                                    "[SWHost] DVR ring append failed: \(error) "
                                    + "(\(report.sinceLastLine) since the last line, "
                                    + "\(report.total) this session; "
                                    + "tmpFreeMB=\(RingAppendFailureLimiter.tmpFreeMB().map(String.init) ?? "?")); "
                                    + "a packet that fails never reaches the picture or the rewind buffer",
                                    category: .swPlayback)
                            }
                        }
                        condition.lock()
                        condition.broadcast()
                        condition.unlock()
                    }
                    // Stage 2c: sleep off the excess over `factor` x real time while far ahead of
                    // the feeder. The reader's network window is bounded, so holding this thread
                    // holds the fetch too; the sleep is at most one slice so a stop lands promptly.
                    if let delay = pacer?.delay(edgePts: ptsSec, cursorPts: cursorPts(), now: Date()) {
                        let engaged = pacer?.isEngaged ?? false
                        if engaged != pacerWasEngaged {
                            pacerWasEngaged = engaged
                            EngineLog.emit(
                                "[SWHost] ingest pacing \(engaged ? "engaged" : "released") at edge "
                                + "\(String(format: "%.1f", ptsSec))s "
                                + "(factor \(String(format: "%.0f", ingestPaceFactor ?? 0))x)",
                                category: .swPlayback)
                        }
                        if delay > 0 { Thread.sleep(forTimeInterval: delay) }
                    }
                    // Recording joins: no further read while the reader is past the bound. Re-read
                    // every slice, so a viewer who plays on or seeks releases it within a quarter
                    // second, and a stop within the same.
                    if var bound = readAheadBound {
                        while !stopRequested() {
                            let lead = cursorPts().map { ptsSec - $0 }
                            let leadBytes = lead == nil ? nil : cursorBytesAhead()
                            let hold = bound.shouldHold(leadSeconds: lead, leadBytes: leadBytes)
                            if let change = bound.note(hold: hold, leadSeconds: lead) {
                                EngineLog.emit(
                                    Self.readAheadLine(change, bound: bound, edge: ptsSec,
                                                       lead: lead, leadBytes: leadBytes),
                                    category: .swPlayback)
                            }
                            if !hold { break }
                            Thread.sleep(forTimeInterval: ReadAheadBound.holdSliceSeconds)
                        }
                        readAheadBound = bound
                    }
                }
            } else if subtitleStreamIndices.contains(streamIdx), let sink = subtitleTapSink() {
                // #107: the ring holds only A/V; subtitle packets tap into the session packet
                // store here, mirroring the combined demux loop (the playhead-paced drainer
                // decodes them on selection).
                sink(streamIdx, packet,
                     subtitleTimeBases[streamIdx] ?? AVRational(num: 1, den: 1000),
                     splitDisplaySetSubtitleStreamIndices.contains(streamIdx))
            }

            av_packet_unref(packet)
            av_packet_free_safe(packet)
            return true
        }

        while !stopRequested() {
            let keepGoing: Bool = autoreleasepool {
                readerIteration()
            }
            if !keepGoing { break }
        }
    }

    // MARK: - Live feeder loop (DVR sessions)

    /// Ring cursor -> decoders -> renderer with back-pressure. Pause = timeshift (reader keeps filling); DVR seek = cursor move.
    nonisolated private static func runLiveFeederLoop(
        videoDecoder: any VideoDecodingPipeline,
        activeAudio: SWActiveAudio,
        audioOutput: AudioOutput?,
        videoStreamIndex: Int32,
        renderer: SampleBufferRenderer,
        condition: NSCondition,
        ring: PacketRingBuffer,
        audioLookahead: AudioLookaheadState,
        clockHold: SWClockHold,
        videoTimeBaseSeconds: Double,
        readCursor: @Sendable () -> Int,
        advanceCursor: @Sendable (Int) -> Void,
        clampCursor: @Sendable (Int, Int) -> Void,
        currentRate: @Sendable () -> Float,
        isPlaying: @Sendable () -> Bool,
        stopRequested: @Sendable () -> Bool,
        sourceEnded: @Sendable () -> Bool,
        clockArmed: @Sendable () -> Bool,
        markClockArmed: @Sendable () -> Void,
        onEnd: @Sendable () -> Void,
        audioTapSink: @Sendable () -> ((@Sendable (CMSampleBuffer) -> Void)?)
    ) {
        // Audio look-ahead pump (#107 audio chopping): feed audio packets ahead of the
        // combined cursor so the audio renderer holds AudioLookaheadPolicy.targetLeadSeconds
        // of decoded audio regardless of video decode pace. Without it audio lead is capped
        // by the video renderer queue (<1 s) and any feeder stall is an audible dropout.
        var preArmPacketsFed = 0
        var hadLead = false
        var rebuffering = false
        var lastLowLeadLog = DispatchTime(uptimeNanoseconds: 0)
        var lastRefeedAt: DispatchTime?

        // The soundtrack decoded now (`SWAudioTrackSwitch`). Local to this thread; a new generation in
        // the box is an in-place change, taken up at the top of the next iteration.
        var (active, activeGeneration) = activeAudio.read()
        var audioDecoder: AudioDecoder? { active.decoder }
        var audioStreamIndex: Int32 { active.streamIndex }
        var audioTimeBaseSeconds: Double { active.timeBaseSeconds }

        /// Takes up an in-place soundtrack change: the old track's queued audio is flushed (the clock
        /// and the picture run on), the pump starts again at the new track's first packet just after
        /// the clock, and the new sound rises in. On this thread because it is the one that enqueues.
        func takeSoundtrackChangeIfAny() {
            let latest = activeAudio.read()
            guard latest.generation != activeGeneration else { return }
            let previous = active
            active = latest.track
            activeGeneration = latest.generation
            defer {
                if let old = previous.decoder, old !== active.decoder { old.close() }
            }
            guard let aOut = audioOutput, active.decoder != nil, active.streamIndex >= 0 else { return }
            guard clockArmed() else {
                // Nothing played yet: the new track simply starts where the picture does.
                audioLookahead.reset(to: readCursor())
                return
            }
            aOut.flush()
            active.decoder?.flush()
            active.decoder?.beginFadeIn(seconds: SWAudioTrackSwitch.fadeInSeconds)
            let clock = aOut.currentTimeSeconds
            let playing = isPlaying()
            let found = SWAudioTrackSwitch.restartSeq(
                in: ring, streamIndex: active.streamIndex, clock: clock, playing: playing)
            let restart = found ?? ring.seqBounds.end
            audioLookahead.resetForTrackSwitch(to: restart)
            hadLead = false
            EngineLog.emit(
                "[SWHost] soundtrack \(previous.streamIndex) -> \(active.streamIndex) taken up: clock="
                + "\(String(format: "%.3f", clock)) \(playing ? "playing" : "paused"), new track from seq "
                + "\(restart) pts=\(ring.pts(atSeq: restart).map { String(format: "%.3f", $0) } ?? "edge") "
                + "(combined cursor \(readCursor()) left where it is)",
                category: .swPlayback)
        }
        // The renderer dropped its queue (a route change: an AirPlay speaker joining or leaving the
        // group, HDMI to AirPlay) or no longer matches the output (`AudioRefeed.swift`). Taken up
        // here because this thread is the one that enqueues, which is what Apple asks the answer to
        // be serialized with. Without it the pump still counted its 4 s lead as queued and fed on
        // from 4 s past the clock: up to 4 s of silence per route change, each speaker its own.
        func refeedIfRendererAsked(_ aDec: AudioDecoder, _ aOut: AudioOutput) {
            guard let request = aOut.refeedLatch.take() else { return }
            let now = DispatchTime.now()
            let since = lastRefeedAt.map { Double(now.uptimeNanoseconds &- $0.uptimeNanoseconds) / 1e9 }
            guard AudioRefeedPolicy.shouldRefeed(request, clockArmed: clockArmed(), secondsSinceLastRefeed: since) else {
                EngineLog.emit(
                    "[SWHost] audio refeed not needed: \(request.reason.rawValue) clockArmed=\(clockArmed())",
                    category: .swPlayback)
                return
            }
            let combined = readCursor()
            let pumpAt = max(audioLookahead.current, combined)
            let lastFed = audioLookahead.lastFedAudioPTS
            let flushTime = request.flushTimeSeconds
            let tolerance = AudioRefeedPolicy.flushTimeToleranceSeconds
            let found = flushTime.isFinite && pumpAt > combined
                ? ring.firstAudioSeq(in: combined..<pumpAt, atOrAfterPts: flushTime - tolerance,
                                     streamIndex: audioStreamIndex)
                : nil
            let afterAll = found == nil && flushTime.isFinite && lastFed.isFinite && flushTime > lastFed + tolerance
            let restart = AudioRefeedPolicy.restartSeq(
                combinedCursor: combined, pumpCursor: pumpAt,
                firstAudioAtOrAfterFlush: found, flushTimeAfterAllFedAudio: afterAll)
            let clock = aOut.currentTimeSeconds
            lastRefeedAt = now
            func fmt(_ v: Double) -> String { v.isFinite ? String(format: "%.3f", v) : "none" }
            if restart >= pumpAt {
                EngineLog.emit(
                    "[SWHost] audio refeed: \(request.reason.rawValue) x\(request.notifications) lost nothing "
                    + "the pump fed (flushTime=\(fmt(flushTime)) lastFed=\(fmt(lastFed)) clock=\(fmt(clock)))",
                    category: .swPlayback)
                return
            }
            // Flush what is still queued (buffers enqueued while the notification was in flight sit
            // far past the clock), forget the decoder's state, and feed again from `restart`.
            aOut.flush()
            aDec.flush()
            audioLookahead.reset(to: restart)
            EngineLog.emit(
                "[SWHost] audio refeed: \(request.reason.rawValue) x\(request.notifications); feeding again "
                + "from seq \(restart) pts=\(fmt(ring.pts(atSeq: restart) ?? .nan)) (combined=\(combined) "
                + "pump=\(pumpAt)) flushTime=\(fmt(flushTime)) clock=\(fmt(clock)) "
                + "lostLead=\(fmt(lastFed - clock))s",
                category: .swPlayback)
        }
        func pumpAudio() {
            guard let aDec = audioDecoder, let aOut = audioOutput, audioStreamIndex >= 0 else { return }
            refeedIfRendererAsked(aDec, aOut)
            var seq = audioLookahead.align(to: readCursor())
            func pumpIteration() -> Bool {
                let armed = clockArmed()
                guard AudioLookaheadPolicy.decide(
                    clockArmed: armed,
                    preArmPacketsFed: preArmPacketsFed,
                    lastFedAudioPTS: audioLookahead.lastFedAudioPTS,
                    clockSeconds: aOut.currentTimeSeconds
                ) == .feed else { return false }
                guard seq < ring.seqBounds.end else { return false }  // live edge: nothing to pump yet
                guard let pkt = ring.packet(atSeq: seq) else {
                    // Evicted/unreadable under the pump: skip, same as the combined loop.
                    guard audioLookahead.advance(from: seq, fedPTS: nil) else { return false }
                    seq += 1
                    return true
                }
                if pkt.isVideo || !SWAudioTrackSwitch.feeds(packetStream: pkt.streamIndex,
                                                             activeStream: audioStreamIndex) {
                    guard audioLookahead.advance(from: seq, fedPTS: nil) else { return false }
                    seq += 1
                    return true
                }
                let producedAudio = feedRingPacket(
                    pkt,
                    videoDecoder: videoDecoder,
                    audioDecoder: aDec,
                    audioOutput: aOut,
                    videoStreamIndex: videoStreamIndex,
                    audioStreamIndex: audioStreamIndex,
                    videoTimeBaseSeconds: videoTimeBaseSeconds,
                    audioTimeBaseSeconds: audioTimeBaseSeconds,
                    audioTapSink: audioTapSink()
                )
                if !armed {
                    preArmPacketsFed += 1
                    if producedAudio {
                        // First decoded buffers arm the clock at their packet PTS, exactly as
                        // the combined loop did before the pump took over audio delivery.
                        let armTime = CMTime(seconds: pkt.pts, preferredTimescale: 90000)
                        aOut.seekClock(to: armTime, rate: currentRate())
                        markClockArmed()
                    }
                }
                guard audioLookahead.advance(from: seq, fedPTS: pkt.pts) else { return false }
                seq += 1
                return true
            }

            while !stopRequested() && isPlaying() {
                let keepGoing: Bool = autoreleasepool {
                    pumpIteration()
                }
                if !keepGoing { break }
            }
            // Live-edge underrun handling (#107): a source delivering below real time would
            // otherwise leave the free-running clock permanently ahead of the stream, and
            // every later sample lands in the clock's past (continuous chopping that never
            // recovers). Pause the clock, refill, resume; the native path gets the same
            // behavior from AVPlayer's stall handling.
            if clockArmed(), isPlaying() {
                let lastPTS = audioLookahead.lastFedAudioPTS
                let lead = lastPTS.isFinite ? lastPTS - aOut.currentTimeSeconds : 0
                switch AudioLookaheadPolicy.clockAction(
                    rebuffering: rebuffering,
                    lastFedAudioPTS: lastPTS,
                    clockSeconds: aOut.currentTimeSeconds,
                    atRingEnd: audioLookahead.current >= ring.seqBounds.end,
                    sourceEnded: sourceEnded()
                ) {
                case .pauseForRebuffer:
                    rebuffering = true
                    EngineLog.emit(
                        "[SWHost] live source underrun: pausing clock to rebuffer "
                        + "(lead=\(String(format: "%.2f", lead))s)",
                        category: .swPlayback
                    )
                    aOut.pause()
                    clockHold.begin()
                case .resume:
                    rebuffering = false
                    EngineLog.emit(
                        "[SWHost] rebuffered: resuming clock (lead=\(String(format: "%.2f", lead))s)",
                        category: .swPlayback
                    )
                    aOut.setRate(currentRate())
                    clockHold.end()
                case .none:
                    // Decode-lag visibility for device logs: only after lead was once
                    // healthy (startup fill must not trip it), rate-limited to one per 5 s.
                    if lead >= 0.5 { hadLead = true }
                    if hadLead, lead < 0.1, !rebuffering {
                        let now = DispatchTime.now()
                        if now.uptimeNanoseconds &- lastLowLeadLog.uptimeNanoseconds > 5_000_000_000 {
                            lastLowLeadLog = now
                            EngineLog.emit(
                                "[SWHost] audio lead low: \(String(format: "%.2f", lead))s "
                                + "(ring end=\(ring.seqBounds.end) audioSeq=\(audioLookahead.current))",
                                category: .swPlayback
                            )
                        }
                    }
                }
            }
        }

        func feederIteration() -> Bool {
            takeSoundtrackChangeIfAny()
            if !isPlaying() {
                condition.lock()
                while !isPlaying() && !stopRequested() && activeAudio.generation == activeGeneration {
                    autoreleasepool {
                        _ = condition.wait(until: Date(timeIntervalSinceNow: 0.5))
                    }
                }
                condition.unlock()
                return true
            }

            // Keep the audio renderer topped up before (possibly expensive) video work.
            pumpAudio()

            let cursor = readCursor()
            let bounds = ring.seqBounds
            if cursor < bounds.first {
                // Paused/behind longer than the retention window: the
                // packets under the cursor were evicted. Clamp to the
                // oldest retained packet (keyframe-aligned by eviction).
                EngineLog.emit(
                    "[SWHost] feeder cursor \(cursor) fell below window (first=\(bounds.first)); clamping",
                    category: .swPlayback
                )
                clampCursor(cursor, bounds.first)
                return true
            }
            guard let pkt = ring.packet(atSeq: cursor) else {
                // Resident entry whose file read failed (disk hiccup,
                // pruned mid-read): skip it, or the feeder would spin on
                // the same sequence number forever in a silent freeze.
                if cursor < bounds.end {
                    EngineLog.emit(
                        "[SWHost] feeder: packet seq=\(cursor) unreadable; skipping",
                        category: .swPlayback
                    )
                    advanceCursor(cursor)
                    return true
                }
                // At the live edge (cursor == end): wait for the reader's
                // next append, or finish when the source is gone and the
                // ring is fully drained.
                if sourceEnded() {
                    videoDecoder.flush()
                    audioDecoder?.flush()
                    renderer.drainReorderBuffer()
                    onEnd()
                    return false
                }
                condition.lock()
                autoreleasepool {
                    _ = condition.wait(until: Date(timeIntervalSinceNow: 0.25))
                }
                condition.unlock()
                return true
            }

            if pkt.isVideo {
                // Back-pressure against renderer queue; also bail on pause without consuming.
                // The wait can outlast the audio lead, so keep pumping audio while parked.
                var waitTicks = 0
                while !renderer.isReadyForMoreMediaData && !stopRequested() && isPlaying() {
                    autoreleasepool {
                        Thread.sleep(forTimeInterval: 0.005)
                        waitTicks += 1
                        if waitTicks % 20 == 0 { pumpAudio() }
                        // #337: the pump is what can still arm the clock from here, so its spent
                        // pre-arm budget is what turns this park terminal (an audio track that
                        // never decodes a buffer). The renderer cannot drain at a stopped clock,
                        // so waiting past that point is a deadlock, not patience.
                        if SWClockAnchorPolicy.shouldArmFromParkedVideo(
                            clockArmed: clockArmed(),
                            isPlaying: isPlaying(),
                            rendererReadyForMoreData: renderer.isReadyForMoreMediaData,
                            audioArmingStillPossible: preArmPacketsFed < AudioLookaheadPolicy.preArmPacketBudget),
                           let aOut = audioOutput {
                            EngineLog.emit(
                                "[SWHost] clock unarmed at the video gate: the look-ahead pump spent its "
                                + "pre-arm budget (\(preArmPacketsFed) packets) without a decoded buffer; "
                                + "anchoring on video at \(String(format: "%.3f", pkt.pts))s",
                                category: .swPlayback
                            )
                            aOut.seekClock(to: CMTime(seconds: pkt.pts, preferredTimescale: 90000),
                                           rate: currentRate())
                            markClockArmed()
                        }
                    }
                }
                if stopRequested() { return false }
                if !isPlaying() { return true }
            } else if cursor < audioLookahead.current || audioLookahead.isHeldBehind
                        || !SWAudioTrackSwitch.feeds(packetStream: pkt.streamIndex, activeStream: audioStreamIndex) {
                // Audio the pump already delivered (or, held behind by a soundtrack change, is about
                // to), or another soundtrack the ring carries: consume the slot without decoding.
                advanceCursor(cursor)
                return true
            }

            let producedAudio = feedRingPacket(
                pkt,
                videoDecoder: videoDecoder,
                audioDecoder: audioDecoder,
                audioOutput: audioOutput,
                videoStreamIndex: videoStreamIndex,
                audioStreamIndex: audioStreamIndex,
                videoTimeBaseSeconds: videoTimeBaseSeconds,
                audioTimeBaseSeconds: audioTimeBaseSeconds,
                audioTapSink: audioTapSink()
            )

            // Arm clock once on first packet PTS (anchoring at .zero caused delay). Audio: first decoded buffers; video-only: first video packet (no clock without audio = frozen frame).
            if !clockArmed(), let aOut = audioOutput {
                let shouldArm = (audioDecoder == nil) ? pkt.isVideo : producedAudio
                if shouldArm {
                    let armTime = CMTime(seconds: pkt.pts, preferredTimescale: 90000)
                    // Latest host rate, read at arm time (a setRate before arming is deferred here, #107).
                    aOut.seekClock(to: armTime, rate: currentRate())
                    markClockArmed()
                }
            }

            advanceCursor(cursor)
            return true
        }

        while !stopRequested() {
            let keepGoing: Bool = autoreleasepool {
                feederIteration()
            }
            if !keepGoing { break }
        }
        // A loop that has exited holds nothing: a hold left standing would read as rebuffering forever.
        clockHold.end()
    }

    /// Apply a resolved clock anchor: seek the synchronizer, report a non-zero session
    /// zero to the host, and log a re-anchor (release-visible; a mid-stream join is
    /// otherwise indistinguishable from a frozen-frame wedge, #107).
    nonisolated private static func armClock(
        _ aOut: AudioOutput,
        resolution: SWClockAnchorPolicy.Resolution,
        initialClockTime: CMTime,
        rate: Float,
        onClockAnchored: @Sendable (Double) -> Void
    ) {
        let anchorTime = resolution.anchorSeconds == initialClockTime.seconds
            ? initialClockTime
            : CMTime(seconds: resolution.anchorSeconds, preferredTimescale: 90000)
        aOut.seekClock(to: anchorTime, rate: rate)
        if resolution.anchorSeconds != initialClockTime.seconds {
            EngineLog.emit(
                "[SWHost] clock re-anchored to first sample: anchor=\(String(format: "%.3f", resolution.anchorSeconds))s "
                + "(load anchor \(String(format: "%.3f", initialClockTime.seconds))s, "
                + "sessionZero=\(String(format: "%.3f", resolution.sessionZeroSeconds))s)",
                category: .swPlayback
            )
            onClockAnchored(resolution.sessionZeroSeconds)
        }
    }

    /// Demux loop: reads packets, dispatches by stream index, back-pressures against renderer's isReadyForMoreMediaData, flushes decoders at EOF.
    nonisolated private static func runDemuxLoop(
        demuxer: Demuxer,
        videoDecoder: any VideoDecodingPipeline,
        videoStreamIndex: Int32,
        audioDecoder: AudioDecoder?,
        audioOutput: AudioOutput?,
        audioStreamIndex: Int32,
        renderer: SampleBufferRenderer,
        condition: NSCondition,
        initialClockTime: CMTime,
        currentRate: @Sendable () -> Float,
        diag: SWPlaybackDiagState? = nil,
        clockHold: SWClockHold = SWClockHold(),
        ring: PacketRingBuffer?,
        videoTimeBaseSeconds: Double,
        audioTimeBaseSeconds: Double,
        isLive: Bool,
        foldTimeline: Bool,
        noteEdge: @Sendable (Double, Bool) -> Void,
        isPlaying: @Sendable () -> Bool,
        stopRequested: @Sendable () -> Bool,
        clockArmed: @Sendable () -> Bool,
        markClockArmed: @Sendable () -> Void,
        onClockAnchored: @Sendable (Double) -> Void,
        seekGeneration: @Sendable () -> UInt64,
        backgroundAudioOnly: @Sendable () -> Bool,
        onError: @Sendable (String) -> Void,
        onEnd: @Sendable () -> Void,
        audioTapSink: @Sendable () -> ((@Sendable (CMSampleBuffer) -> Void)?),
        subtitleStreamIndices: Set<Int32> = [],
        subtitleTimeBases: [Int32: AVRational] = [:],
        splitDisplaySetSubtitleStreamIndices: Set<Int32> = [],
        subtitleTapSink: @Sendable () -> ((@Sendable (Int32, UnsafeMutablePointer<AVPacket>, AVRational, Bool) -> Void)?) = { nil },
        takeSeekPreroll: @Sendable (UInt64) -> Bool = { _ in false },
        isSeekPrerollPending: @Sendable (UInt64) -> Bool = { _ in false }
    ) {
        // Clock arming: one-shot latch (seekClock is not idempotent -- re-calling snaps clock back to initialClockTime). Shared with host so a seek before first audio isn't overridden by a late re-arm.

        // PTS-discontinuity fold (SW): accrue (jumpedPts - expectedContinuation) into discontinuityOffset; subtract from all subsequent PTS so the whole pipeline sees one continuous timeline. Threshold 10s (mirrors native producer); flush decoders at the seam.
        // Runs for live AND for forward-only (sequential-origin) VOD: IPTV timeshift archives are
        // chunked recordings whose every chunk restarts at PTS ~0 (device trace: 89 s chunk ending
        // at raw 2717.9 s, next chunk at 0.04 s; FFmpeg's 33-bit wrap correction turned that -2718 s
        // into +92726 s, the renderer then waited 25 h for the frame's display time and died with
        // -12080). Seekable VOD keeps the fold off: its timeline is trusted, and a threshold-sized
        // jump there is a container seek artifact the native path also leaves alone.
        var fold = LiveTimelineFold()
        var loggedSeamCount = 0

        // Clock-arming fallback bookkeeping: a declared audio track whose
        // decoder never produces buffers (corrupt stream) must not leave
        // the session unarmed forever. See the video-branch arming below.
        var audioPacketsSeen = 0
        var audioBuffersProduced = false

        // VOD audio decoupling (#107 family). The combined loop paced EVERYTHING on the video
        // renderer's ~10-frame queue, so interleaved audio could never build more than ~0.3 s
        // of lead over the synchronizer clock. Any decode/deinterlace jitter beyond that
        // starved the audio renderer, the synchronizer leapt to the next sample's PTS, the
        // whole queued video was suddenly late and the layer dropped it - a visible forward
        // skip (1080i50 archive replay trace: periodic +0.25 s clock leaps, 17 % renderer
        // drops). Video packets now PARK in a bounded FIFO while audio keeps decoding up to
        // AudioLookaheadPolicy.targetLeadSeconds ahead of the clock, and a genuine underrun
        // pauses the clock for a rebuffer (AudioLookaheadPolicy.clockAction) instead of
        // letting it free-run, mirroring the DVR feeder arm. Live sessions keep the historical
        // lockstep pacing: their delivery is origin-paced realtime, and the ones that need a
        // pump get it from the DVR feeder arm on its own thread.
        var parkedVideo: [UnsafeMutablePointer<AVPacket>] = []
        let parkedVideoCap = 256
        // Reads since the last parked decode: `SWDemuxPacing.readBurst` bounds it so a hungry
        // renderer still gets a frame while the lead is being built (first picture after a seek).
        var readsSinceDecode = 0
        var lastEnqueuedAudioPtsSec = Double.nan
        var rebuffering = false
        // The pause/rebuffer arm stays off until the source has proven it can deliver a real
        // lead once: an exactly-realtime origin whose lead never leaves the start offset must
        // not eat a rebuffer pause at every session start.
        var everHadLead = false
        var parkedSeekGeneration = seekGeneration()
        let decoupleAudio = !isLive && audioDecoder != nil && audioOutput != nil
        // When the current rebuffer hold is a post-seek preroll, when it began, for the release line.
        var prerollStartedAt: Date?
        var prerollKind = "post-seek"

        func freeParkedVideo() {
            for p in parkedVideo {
                av_packet_unref(p)
                av_packet_free_safe(p)
            }
            parkedVideo.removeAll()
        }

        // Decode+enqueue parked video while the renderer will take it. Never blocks.
        // Generation-checked: the blocking waits below can sit here across a seek, and the
        // lockstep gate discards a pre-seek packet for the same reason (decoding one clears
        // the decoder's skip threshold = visible fast-forward burst).
        // Bounded on purpose (`SWDemuxPacing`): the loop decodes ONE parked packet per pass and
        // goes back to reading. Decoding "while the renderer is ready" held this thread for seconds
        // on the A12 (1080i MPEG-2 + deinterlace decodes within a few percent of display pace, so
        // the renderer never filled), and the audio interleaved behind the video was never read:
        // `aLead` fell 4 s to 0 at 1 s/s with `enq=+60` and a frozen `parked`, then a rebuffer
        // pause (Night Desk S28E41 .ts, 2026-10-04). Returns how many packets were decoded.
        @discardableResult
        func decodeParkedVideo(atMost limit: Int) -> Int {
            var decoded = 0
            // Checked per packet, not only on entry: a seek flushes the renderer, which then
            // takes the whole stale FIFO (83 to 113 software MPEG-2 frames, about half a second)
            // unless the drain notices the seek and stops.
            while decoded < limit, seekGeneration() == parkedSeekGeneration,
                  !parkedVideo.isEmpty, renderer.isReadyForMoreMediaData,
                  !stopRequested(), !backgroundAudioOnly() {
                let p = parkedVideo.removeFirst()
                videoDecoder.decode(packet: p)
                av_packet_unref(p)
                av_packet_free_safe(p)
                decoded += 1
            }
            if decoded > 0 {
                readsSinceDecode = 0
                diag?.countDecodes(decoded)
            }
            return decoded
        }

        // Take up this generation's post-seek preroll: the seek anchored the clock at rate 0 and
        // this hold is what starts it again (applyAudioClockAction's resume, or any release below).
        // Only after the loop has reset for the generation, so the reset cannot clear the hold.
        func adoptSeekPreroll(kind: String = "post-seek") {
            // Never before the clock is armed: a start-position preroll is requested at load and
            // taken up where the first audio buffer arms the clock (stopped). A hold adopted on an
            // unarmed clock would let a release rate-change the un-anchored synchronizer (#107).
            guard decoupleAudio, clockArmed() else { return }
            let gen = seekGeneration()
            guard gen == parkedSeekGeneration, takeSeekPreroll(gen) else { return }
            rebuffering = true
            clockHold.begin()
            prerollStartedAt = Date()
            prerollKind = kind
            EngineLog.emit(
                "[SWHost] \(kind) preroll: clock held at "
                + "\(String(format: "%.3f", audioOutput?.currentTimeSeconds ?? .nan))s until audio leads by "
                + "\(String(format: "%.1f", AudioLookaheadPolicy.rebufferResumeLeadSeconds))s",
                category: .swPlayback
            )
        }

        func releaseRebufferHold(_ why: String) {
            // A preroll still waiting to be taken up is a stopped clock too; adopt it so this
            // release starts it (end of media, the parked cap) instead of leaving it stopped.
            adoptSeekPreroll()
            guard rebuffering else { return }
            rebuffering = false
            let preroll = prerollStartedAt.map { " (\(prerollKind) preroll, \(Int(Date().timeIntervalSince($0) * 1000)) ms)" } ?? ""
            prerollStartedAt = nil
            EngineLog.emit("[SWHost] releasing rebuffer hold: \(why)\(preroll)", category: .swPlayback)
            audioOutput?.setRate(currentRate())
            clockHold.end()
        }

        // #337 on the decoupled path. The lockstep gate arms the clock off the packet it is
        // holding when the renderer is full and the selected audio stream will never produce
        // the buffer the clock waits for; parked, the equivalent packet is the FIFO head. The
        // gate below is the same shape of park, so it needs the same exit.
        func armFromParkedVideoIfStuck() {
            guard let head = parkedVideo.first, let aOut = audioOutput,
                  SWClockAnchorPolicy.shouldArmFromParkedVideo(
                    clockArmed: clockArmed(),
                    isPlaying: isPlaying(),
                    rendererReadyForMoreData: renderer.isReadyForMoreMediaData,
                    audioArmingStillPossible: false)
            else { return }
            EngineLog.emit(
                "[SWHost] clock unarmed with \(parkedVideo.count) video packets parked: the selected "
                + "audio stream (index \(audioStreamIndex)) has produced nothing by the renderer's "
                + "fill point (audioPacketsSeen=\(audioPacketsSeen)); anchoring on video",
                category: .swPlayback
            )
            armFromVideoPacket(head, aOut)
        }

        enum ParkWait {
            /// Hold the read until audio is back under its lead target / the FIFO under its cap.
            case readGate
            /// Feed the whole parked tail out (seam flush, end of media).
            case drainAll
        }

        // The one place the loop waits on the renderer. A rebuffer hold stops the synchronizer,
        // and a stopped synchronizer never drains the renderer: this thread is the only one that
        // could lift the hold, so waiting under it waits forever (the DVR arm may wait because
        // its pump runs on a second thread). Lift first, then wait.
        func waitForRenderer(_ reason: ParkWait) {
            func stillWaiting() -> Bool {
                switch reason {
                case .readGate:
                    return Self.shouldHoldDemuxRead(
                        parkedCount: parkedVideo.count, parkedCap: parkedVideoCap,
                        clockArmed: clockArmed(), lastAudioPts: lastEnqueuedAudioPtsSec,
                        clockSeconds: audioOutput?.currentTimeSeconds ?? .nan)
                case .drainAll:
                    return !parkedVideo.isEmpty
                }
            }
            while stillWaiting(), !stopRequested(), !backgroundAudioOnly() {
                if seekGeneration() != parkedSeekGeneration { return }
                if !isPlaying() {
                    condition.lock()
                    while !isPlaying() && !stopRequested() {
                        autoreleasepool {
                            _ = condition.wait(until: Date(timeIntervalSinceNow: 0.5))
                        }
                    }
                    condition.unlock()
                    continue
                }
                releaseRebufferHold("the renderer needs a running clock to take parked video")
                armFromParkedVideoIfStuck()
                // The read gate decodes one packet per pass and re-asks whether the read is still
                // held: each decode moves the clock, so a lead that sat exactly at target is under
                // it again after one, and the loop goes back to reading (SWDemuxPacing). Only the
                // seam/end-of-media drain feeds the whole tail. Sleep only when nothing could be
                // decoded (renderer full), never after a decode.
                let decoded: Int
                switch reason {
                case .readGate: decoded = decodeParkedVideo(atMost: 1)
                case .drainAll: decoded = decodeParkedVideo(atMost: Int.max)
                }
                diag?.update(lastAudioPts: lastEnqueuedAudioPtsSec,
                             parked: parkedVideo.count, rebuffering: rebuffering)
                if decoded == 0, stillWaiting() { Thread.sleep(forTimeInterval: 0.005) }
            }
        }

        // Pause the master clock when the audio lead is genuinely exhausted, resume once the
        // rebuffer target is met. In this loop there is no ring to distinguish decode lag
        // from a dry source, so a sub-threshold lead IS treated as source-starved - the
        // everHadLead latch keeps that from firing on realtime-paced sources that never had
        // a lead to lose.
        func applyAudioClockAction() {
            guard decoupleAudio, clockArmed(), let aOut = audioOutput else { return }
            // A seek that landed since this iteration's generation check has re-anchored the
            // clock, while lastEnqueuedAudioPtsSec is still pre-seek. The lead computed from the
            // two is meaningless and read as exhausted, which paused the clock right after a
            // skip (Moon TV, Night Desk MKVs, 2026-09-22). The next iteration resets for the seek.
            guard seekGeneration() == parkedSeekGeneration else { return }
            let lead = lastEnqueuedAudioPtsSec.isFinite
                ? lastEnqueuedAudioPtsSec - aOut.currentTimeSeconds : 0
            if lead >= AudioLookaheadPolicy.rebufferResumeLeadSeconds { everHadLead = true }
            guard everHadLead, isPlaying() || rebuffering else { return }
            switch AudioLookaheadPolicy.clockAction(
                rebuffering: rebuffering,
                lastFedAudioPTS: lastEnqueuedAudioPtsSec,
                clockSeconds: aOut.currentTimeSeconds,
                atRingEnd: true,
                // End of media releases the hold explicitly in the read path below; there is no
                // ring here whose end this could be read from.
                sourceEnded: false,
                // A post-seek preroll starts at the live edge's 2 s so a skip is quick to answer;
                // a genuine underrun on VOD has the file behind it and waits for the full target,
                // so the clock comes back with its whole runway rather than half of it.
                resumeLeadSeconds: prerollStartedAt != nil
                    ? AudioLookaheadPolicy.rebufferResumeLeadSeconds
                    : AudioLookaheadPolicy.targetLeadSeconds
            ) {
            case .pauseForRebuffer:
                rebuffering = true
                EngineLog.emit(
                    "[SWHost] audio lead exhausted (\(String(format: "%.2f", lead))s); "
                    + "pausing clock for rebuffer",
                    category: .swPlayback
                )
                aOut.pause()
                clockHold.begin()
            case .resume:
                rebuffering = false
                clockHold.end()
                if let started = prerollStartedAt {
                    prerollStartedAt = nil
                    EngineLog.emit(
                        "[SWHost] \(prerollKind) preroll done after "
                        + "\(Int(Date().timeIntervalSince(started) * 1000)) ms: "
                        + "\(String(format: "%.2f", lead))s audio lead; starting clock",
                        category: .swPlayback
                    )
                } else {
                    EngineLog.emit(
                        "[SWHost] rebuffered to \(String(format: "%.2f", lead))s audio lead; "
                        + "resuming clock",
                        category: .swPlayback
                    )
                }
                aOut.setRate(currentRate())
            case .none:
                break
            }
        }

        // Anchor the clock on a video packet. SWClockAnchorPolicy keeps the load anchor unless the
        // source joined mid-stream, so the frames already queued still present. Shared by the
        // undecodable-audio fallback and the #337 parked-gate exit.
        func armFromVideoPacket(_ packet: UnsafeMutablePointer<AVPacket>, _ aOut: AudioOutput) {
            // #107: a mid-stream-joined source delivers first samples far past the load
            // anchor; anchor at the packet PTS so they ever present (see SWClockAnchorPolicy).
            let pktPtsSec = (packet.pointee.pts != Int64.min && videoTimeBaseSeconds > 0)
                ? Double(packet.pointee.pts) * videoTimeBaseSeconds : Double.nan
            let resolution = SWClockAnchorPolicy.resolve(
                initialSeconds: initialClockTime.seconds, firstSampleSeconds: pktPtsSec)
            // Arming on video means the audio is not producing: a start preroll waiting on an audio
            // lead would only be released by the parked cap, so it is dropped and the clock runs.
            _ = takeSeekPreroll(seekGeneration())
            armClock(aOut, resolution: resolution, initialClockTime: initialClockTime,
                     rate: currentRate(), onClockAnchored: onClockAnchored)
            markClockArmed()
        }

        func demuxIteration() -> Bool {
            if !isPlaying() {
                condition.lock()
                while !isPlaying() && !stopRequested() {
                    autoreleasepool {
                        _ = condition.wait(until: Date(timeIntervalSinceNow: 0.5))
                    }
                }
                condition.unlock()
                return true
            }

            if decoupleAudio {
                // Parked packets are pre-seek stale once the generation moves; the seek path
                // has already flushed decoders and re-anchored the clock.
                let gen = seekGeneration()
                if gen != parkedSeekGeneration {
                    parkedSeekGeneration = gen
                    freeParkedVideo()
                    lastEnqueuedAudioPtsSec = .nan
                    if rebuffering {
                        rebuffering = false
                        clockHold.end()
                        prerollStartedAt = nil
                        // A rebuffer pause the seek superseded. Clearing the flag alone left the
                        // clock at rate 0 with nothing responsible for restarting it: picture and
                        // sound stayed frozen until the viewer pressed something (19 s in the
                        // 2026-09-22 log). Restore the rate the seek anchored; a paused seek stays
                        // paused. A seek that prerolls anchored at 0 on purpose and its hold,
                        // adopted just below, starts the clock.
                        if isPlaying(), !isSeekPrerollPending(gen), let aOut = audioOutput {
                            aOut.setRate(currentRate())
                        }
                    }
                    // The lead is zero again after a seek, so the latch has to earn itself back:
                    // keeping it set pauses the clock for a rebuffer on the first post-seek check.
                    everHadLead = false
                }
                // Every iteration, not only on the reset: the seek can land (and request) after
                // the loop has already reset for its generation.
                adoptSeekPreroll()
                applyAudioClockAction()
                // Read gate: stop pulling once decoded audio holds its target lead. The FIFO cap
                // is the memory backstop, not the pacing rule - what bounds the lead has to be
                // the lead itself, or the effective ceiling becomes "however many seconds of
                // video fit in 256 packets" and moves with frame rate.
                let holdRead = Self.shouldHoldDemuxRead(
                    parkedCount: parkedVideo.count, parkedCap: parkedVideoCap,
                    clockArmed: clockArmed(), lastAudioPts: lastEnqueuedAudioPtsSec,
                    clockSeconds: audioOutput?.currentTimeSeconds ?? .nan)
                // Reading first, one decode at a time (SWDemuxPacing): the drain that used to run
                // here before every read decoded for as long as the renderer stayed ready, which on
                // a decoder near display pace is seconds, and starved the audio read.
                switch SWDemuxPacing.next(holdRead: holdRead, parkedCount: parkedVideo.count,
                                          rendererReady: renderer.isReadyForMoreMediaData,
                                          readsSinceDecode: readsSinceDecode) {
                case .decodeParked:
                    decodeParkedVideo(atMost: 1)
                    return true
                case .wait:
                    waitForRenderer(.readGate)
                    return true
                case .read:
                    readsSinceDecode += 1
                    diag?.countReads(1)
                }
            }

            let genBeforeRead = seekGeneration()
            let packet: UnsafeMutablePointer<AVPacket>?
            do {
                packet = try demuxer.readPacket()
            } catch {
                EngineLog.emit("[SWHost] demux read failed: \(error)", category: .swPlayback)
                onError("Playback error: \(error.localizedDescription)")
                return false
            }

            guard let packet else {
                // Play the parked tail out before the flush: nothing more will arrive, the queues
                // must drain to end-of-media. The wait lifts a rebuffer hold on its own - held,
                // the clock would never take the tail and end-of-media would never be reached.
                releaseRebufferHold("end of media, nothing left to rebuffer from")
                waitForRenderer(.drainAll)
                freeParkedVideo()
                videoDecoder.flush()
                audioDecoder?.flush()
                renderer.drainReorderBuffer()
                onEnd()
                return false
            }

            // Stale packet from before seek flush: decoding would clear the skip threshold (visible fast-forward burst). Discard.
            if seekGeneration() != genBeforeRead {
                av_packet_unref(packet)
                av_packet_free_safe(packet)
                return true
            }

            let streamIdx = packet.pointee.stream_index

            // Discontinuity runs before any timestamp read; each stream adopts the offset once its
            // own timestamps cross the seam (LiveTimelineFold).
            let corrupt = (packet.pointee.flags & AV_PKT_FLAG_CORRUPT) != 0
            if foldTimeline, streamIdx == videoStreamIndex, videoTimeBaseSeconds > 0,
               packet.pointee.pts != Int64.min {
                let rawPtsSec = Double(packet.pointee.pts) * videoTimeBaseSeconds
                let folded = fold.foldVideo(rawSeconds: rawPtsSec, corrupt: corrupt)
                if let event = folded.event, case .discarded = event, loggedSeamCount < 20 {
                    loggedSeamCount += 1
                    EngineLog.emit(Self.timelineEventLine(event, stream: "video"), category: .swPlayback)
                }
                if let seam = folded.seam {
                    // Flush decoders at the seam. Feed the parked pre-seam tail to the decoder
                    // before the flush drops its reference chain; the seam packet itself parks
                    // after this block.
                    waitForRenderer(.drainAll)
                    freeParkedVideo()
                    videoDecoder.flush()
                    audioDecoder?.flush()
                    renderer.drainReorderBuffer()
                    // Chunked archives seam every minute or two; log each seam (bounded by the
                    // 10 s threshold to at most one line per 10 s of content) with a soft cap
                    // so a pathological source cannot flood the log.
                    if loggedSeamCount < 20 {
                        loggedSeamCount += 1
                        EngineLog.emit(
                            "[SWHost] PTS discontinuity #\(loggedSeamCount): prevPts="
                            + "\(String(format: "%.2f", seam.previousRawSeconds))s "
                            + "rawPts=\(String(format: "%.2f", seam.rawSeconds))s "
                            + "delta=\(String(format: "%.2f", seam.deltaSeconds))s -> "
                            + "offset=\(String(format: "%.2f", seam.offsetSeconds))s "
                            + "(timeline held continuous)"
                            + (loggedSeamCount == 20 ? " [further seams unlogged]" : ""),
                            category: .swPlayback
                        )
                    }
                }
            } else if foldTimeline, streamIdx == audioStreamIndex, audioTimeBaseSeconds > 0,
                      packet.pointee.pts != Int64.min {
                _ = fold.foldAudio(rawSeconds: Double(packet.pointee.pts) * audioTimeBaseSeconds, corrupt: corrupt)
            }

            // Apply discontinuity offset to timestamps in-place; converts seconds to stream TB ticks.
            if foldTimeline {
                let discontinuityOffsetSec = fold.offsetSeconds(
                    isVideo: streamIdx == videoStreamIndex, isAudio: streamIdx == audioStreamIndex)
                if discontinuityOffsetSec != 0 {
                    let tbSec = (streamIdx == videoStreamIndex)
                        ? videoTimeBaseSeconds : audioTimeBaseSeconds
                    if tbSec > 0 {
                        let offsetTicks = Int64((discontinuityOffsetSec / tbSec).rounded())
                        if packet.pointee.pts != Int64.min { packet.pointee.pts -= offsetTicks }
                        if packet.pointee.dts != Int64.min { packet.pointee.dts -= offsetTicks }
                    }
                }
            }

            // Fill ring before decode so the ring holds every packet. Audio appended for sync; only video keyframes tagged for eviction alignment.
            if isLive {
                let isVideo = streamIdx == videoStreamIndex
                let isAudio = streamIdx == audioStreamIndex
                if isVideo || isAudio {
                    let tbSec = isVideo ? videoTimeBaseSeconds : audioTimeBaseSeconds
                    let rawPts = packet.pointee.pts
                    if rawPts != Int64.min, tbSec > 0 {
                        let ptsSec = Double(rawPts) * tbSec
                        noteEdge(ptsSec, corrupt)
                        if let ring {
                            let isKey = isVideo && (packet.pointee.flags & AV_PKT_FLAG_KEY) != 0
                            if let data = packet.pointee.data, packet.pointee.size > 0 {
                                let bytes = Data(bytes: data, count: Int(packet.pointee.size))
                                // Append is a small file write; off-main and
                                // internally locked, so it never touches the
                                // decoders' state. Best-effort: a write failure
                                // just shrinks the rewind window, it must not
                                // stall live playback.
                                _ = try? ring.append(pts: ptsSec, isKeyframe: isKey, isVideo: isVideo, bytes: bytes,
                                                     corrupt: corrupt)
                            }
                        }
                    }
                }
            }

            if streamIdx == videoStreamIndex {
                // Background audio-only: drop video, don't gate on the non-draining display layer.
                if backgroundAudioOnly() {
                    av_packet_unref(packet)
                    av_packet_free_safe(packet)
                    return true
                }
                if decoupleAudio {
                    // Park; the one-packet decode at the iteration top and the read gate feed the
                    // renderer (SWDemuxPacing). No drain here: one after every parked packet was
                    // the other half of the read starvation. Ownership moves to the FIFO - no free.
                    parkedVideo.append(packet)
                    // Broken-audio clock-arming fallback still applies (decoupleAudio only
                    // requires a DECLARED audio track, not a producing one). The stream that
                    // produces NO packets at all is #337's case and exits at the read gate.
                    if !clockArmed(), let aOut = audioOutput,
                       audioPacketsSeen >= 50, !audioBuffersProduced {
                        armFromVideoPacket(packet, aOut)
                    }
                    return true
                }
                // Back-pressure via SampleBufferRenderer.isReadyForMoreMediaData (not the deprecated layer property). Park on condition while paused to avoid 200 Hz CPU spin.
                while !renderer.isReadyForMoreMediaData && !stopRequested() && !backgroundAudioOnly() {
                    autoreleasepool {
                        if !isPlaying() {
                            condition.lock()
                            while !isPlaying() && !stopRequested() {
                                autoreleasepool {
                                    _ = condition.wait(until: Date(timeIntervalSinceNow: 0.5))
                                }
                            }
                            condition.unlock()
                        } else {
                            // #337: this loop is the only reader, so an unarmed clock here is a
                            // deadlock and not latency: the renderer waits for the clock, the clock
                            // waits for a selected-stream audio buffer, and that packet is behind
                            // this park. Anchor on the video the renderer is holding instead.
                            if SWClockAnchorPolicy.shouldArmFromParkedVideo(
                                clockArmed: clockArmed(),
                                isPlaying: isPlaying(),
                                rendererReadyForMoreData: renderer.isReadyForMoreMediaData,
                                audioArmingStillPossible: false),
                               let aOut = audioOutput {
                                EngineLog.emit(
                                    "[SWHost] clock unarmed at the video gate: the selected audio stream "
                                    + "(index \(audioStreamIndex)) has produced nothing by the renderer's "
                                    + "fill point (audioPacketsSeen=\(audioPacketsSeen)); anchoring on video",
                                    category: .swPlayback
                                )
                                armFromVideoPacket(packet, aOut)
                            }
                            Thread.sleep(forTimeInterval: 0.005)
                        }
                    }
                }
                // Entered background while parked on back-pressure: drop this frame.
                if backgroundAudioOnly() {
                    av_packet_unref(packet)
                    av_packet_free_safe(packet)
                    return true
                }
                if stopRequested() {
                    av_packet_unref(packet)
                    av_packet_free_safe(packet)
                    return false
                }
                // Re-check generation after the back-pressure wait (seek can land there; pre-seek packet would clear skip thresholds).
                if seekGeneration() != genBeforeRead {
                    av_packet_unref(packet)
                    av_packet_free_safe(packet)
                    return true
                }
                videoDecoder.decode(packet: packet)
                // Video-only / undecodable audio fallback: arm clock off first video packet (50+ audio packets with zero buffers = decoder not recovering).
                if !clockArmed(), let aOut = audioOutput,
                   audioDecoder == nil || (audioPacketsSeen >= 50 && !audioBuffersProduced) {
                    armFromVideoPacket(packet, aOut)
                }
            } else if streamIdx == audioStreamIndex, let aDec = audioDecoder, let aOut = audioOutput {
                // Background audio-only: the video gate is bypassed, so pace on the audio renderer to avoid
                // buffering the rest of the file. Park on condition while paused (same shape as the video gate).
                if backgroundAudioOnly() {
                    while !aOut.isReadyForMoreMediaData && !stopRequested() && backgroundAudioOnly() {
                        autoreleasepool {
                            if !isPlaying() {
                                condition.lock()
                                while !isPlaying() && !stopRequested() {
                                    autoreleasepool {
                                        _ = condition.wait(until: Date(timeIntervalSinceNow: 0.5))
                                    }
                                }
                                condition.unlock()
                            } else {
                                Thread.sleep(forTimeInterval: 0.005)
                            }
                        }
                    }
                    if stopRequested() {
                        av_packet_unref(packet)
                        av_packet_free_safe(packet)
                        return false
                    }
                }
                audioPacketsSeen += 1
                let buffers = aDec.decode(packet: packet)
                if !buffers.isEmpty { audioBuffersProduced = true }
                let tapSink = audioTapSink()
                for buf in buffers {
                    tapSink?(buf)   // #95: mirror before enqueue
                    aOut.enqueue(sampleBuffer: buf)
                }
                if decoupleAudio, let last = buffers.last {
                    let pts = CMSampleBufferGetPresentationTimeStamp(last)
                    if pts.isValid { lastEnqueuedAudioPtsSec = pts.seconds }
                }
                // Arm clock on first decoded audio buffer; latch so subsequent packets don't snap clock back.
                if !clockArmed(), !buffers.isEmpty {
                    // #107: anchor at the buffer PTS when it deviates from the load anchor
                    // (mid-stream-joined source); aligned sources keep the anchor verbatim.
                    let firstPts = CMSampleBufferGetPresentationTimeStamp(buffers[0])
                    let resolution = SWClockAnchorPolicy.resolve(
                        initialSeconds: initialClockTime.seconds,
                        firstSampleSeconds: firstPts.isValid ? firstPts.seconds : Double.nan)
                    // A start at a position arms the clock stopped and hands it to the preroll
                    // hold: the first buffer is from the keyframe before the start, so a running
                    // clock would be ahead of every sample the loop can deliver.
                    let gen = seekGeneration()
                    let prerollAtArm = decoupleAudio && gen == parkedSeekGeneration
                        && isSeekPrerollPending(gen)
                    armClock(aOut, resolution: resolution, initialClockTime: initialClockTime,
                             rate: SWSeekPrerollPolicy.armRate(prerollPending: prerollAtArm,
                                                               currentRate: currentRate()),
                             onClockAnchored: onClockAnchored)
                    markClockArmed()
                    if prerollAtArm {
                        adoptSeekPreroll(kind: "start")
                        // Not taken up (a seek raced in and anchors its own clock, or the request
                        // went): never leave this clock stopped with no hold to start it.
                        if !rebuffering, seekGeneration() == gen { aOut.setRate(currentRate()) }
                    }
                }
            } else if subtitleStreamIndices.contains(streamIdx), let sink = subtitleTapSink() {
                // #112 rework: hand embedded subtitle packets to the tap sink (copies the payload
                // into the session's SubtitlePacketStore). The SW host applies no stream discard,
                // so these packets were already being read and dropped here.
                sink(streamIdx, packet,
                     subtitleTimeBases[streamIdx] ?? AVRational(num: 1, den: 1000),
                     splitDisplaySetSubtitleStreamIndices.contains(streamIdx))
            }

            av_packet_unref(packet)
            av_packet_free_safe(packet)
            return true
        }

        while !stopRequested() {
            let keepGoing: Bool = autoreleasepool {
                demuxIteration()
            }
            diag?.update(lastAudioPts: lastEnqueuedAudioPtsSec,
                         parked: parkedVideo.count,
                         rebuffering: rebuffering)
            if !keepGoing { break }
        }
        freeParkedVideo()
        // A loop that has exited holds nothing: a hold left standing would read as rebuffering forever.
        clockHold.end()
    }

    // MARK: - Time updates

    private func startTimeUpdates() {
        timeTimer = Timer.publish(every: 0.25, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                guard let self else { return }
                // Independent of the clock below: a seek in flight must not defer the one check.
                self.checkSurfaceVisibilityIfDue()
                guard let aOut = self.audioOutput else { return }
                // #254: a reposition in flight holds `currentTime` at its target; the synchronizer is
                // still on the pre-seek anchor and would drag the published position backwards.
                guard !self.seekInFlight else { return }
                let raw = aOut.currentTimeSeconds
                self.emitDiagIfDue(clock: raw)
                self.evaluateClockWedge(clock: raw)
                if raw.isFinite, raw >= 0 {
                    // Raw clock = source/subtitle axis; published alongside the mapped position (#107).
                    self.sourceClockSeconds = raw
                    // Live: subtract sessionStartPts to convert to "seconds since first frame"; VOD
                    // subtracts the anchor's session zero (0 for zero-based sources, #107).
                    if self.isLive {
                        let start: Double = {
                            self.liveEdgeLock.lock(); defer { self.liveEdgeLock.unlock() }
                            return self.sessionStartPts.isFinite ? self.sessionStartPts : 0
                        }()
                        self.currentTime = max(0, raw - start)
                    } else {
                        let zero = self.clockSessionZero
                        self.currentTime = zero > 0 ? max(0, raw - zero) : raw
                    }
                }
                // Feed the live edge and the ring's honest start; publishLiveWindow in the engine
                // reads currentTime for the playhead.
                if self.isLive, let edge = self.liveEdgeSessionTime {
                    self.onLiveEdge?(edge, self.dvrRingStartSessionTime)
                }
            }
    }

    // MARK: - SW diagnostics (1 Hz)

    private let demuxDiag = SWPlaybackDiagState()
    private var diagTickCounter = 0
    /// The owning engine's `diagnosticsTag` (`small`, `big`), appended to the `[SWDiag]` line so a
    /// process with two engines says which one each line is about. Nil leaves the line unchanged.
    var diagnosticsTag: String?
    private var diagPrevClock = Double.nan
    private var diagPrevDropped = 0
    private var diagPrevEnqueued = 0
    private var diagPrevQueueFull: UInt64 = 0
    private var diagPrevDelay: TimeInterval = 0
    private var diagPrevReads = 0
    private var diagPrevDecodes = 0
    private var diagPrevAudioEnqueued = 0
    /// AE#374: the post-end line reporting the parked clock has been emitted; the session is over and
    /// the line stops rather than repeating itself at 1 Hz for as long as the host holds the engine.
    private var didEmitParkedDiag = false

    /// 1 Hz [SWDiag] line: clock + clock delta, decoded-audio lead over the clock, parked
    /// video FIFO depth, rebuffer state, and the display layer's OWN drop counter with its
    /// per-second delta. The layer counter is the one place render-deadline misses are
    /// visible - swDropped in the memprobe only counts pre-enqueue drops, so a session can
    /// stutter visibly while every 30 s probe reads clean.
    private func emitDiagIfDue(clock: Double) {
        diagTickCounter += 1
        guard diagTickCounter % 4 == 0 else { return }
        let prevClock = diagPrevClock
        let d = demuxDiag.snapshot
        // AE#374: past end of media the line has no news left, and a 1 Hz report of a falling aLead
        // over a frozen audio PTS is a finding that does not exist. Keep reporting while the tail is
        // still playing out, name the exhaustion, and fall silent on the tick that shows the clock
        // parked on it.
        if d.sourceExhausted {
            if didEmitParkedDiag { return }
            if prevClock.isFinite, clock == prevClock { didEmitParkedDiag = true }
        }
        diagPrevClock = clock
        // The loops publish `lastAudioPts` only on the decoupled VOD path; the live paths (the ring
        // feeder's pump, the lockstep loop) never did, so this read `aLead=-` on every live session
        // and was taken for "no audio clock" (2026-10-31). The renderer's own record of the last
        // buffer it was handed is on the clock's axis and stands in; `aud=+N` is how many buffers
        // reached it this second, `aerr=` its error code when it has stopped accepting them.
        let audioStats = audioOutput?.enqueueStats
        let lastAudioPts = d.lastAudioPts.isFinite ? d.lastAudioPts : (audioStats?.lastPTSSeconds ?? .nan)
        let lead = lastAudioPts.isFinite && clock.isFinite ? lastAudioPts - clock : Double.nan
        let audioEnqueued = audioStats?.count ?? 0
        let dAud = audioEnqueued - diagPrevAudioEnqueued
        diagPrevAudioEnqueued = audioEnqueued
        let audioErrorFragment = audioStats?.rendererErrorCode.map { " aerr=\($0)" } ?? ""
        let enqueued = framesEnqueued
        let dEnq = enqueued - diagPrevEnqueued
        diagPrevEnqueued = enqueued
        // Whether the display queue was found full at any time this second (the gate every
        // feed loop asks counts its "not ready" answers). Read with `dEnq`, for the same second.
        let queueFull = renderer.displayQueueFullCount
        let queueFilled = queueFull != diagPrevQueueFull
        diagPrevQueueFull = queueFull
        // Demux-loop reads and parked-video decodes this second. `rd=+0` with a falling aLead and
        // bytes resident is the 2026-10-04 starvation signature; `rd` well above the stream's
        // packet rate with `dec` at the frame rate is the loop keeping up.
        let dRead = d.reads - diagPrevReads
        diagPrevReads = d.reads
        let dDec = d.decodes - diagPrevDecodes
        diagPrevDecodes = d.decodes
        Task { @MainActor [weak self] in
            guard let self else { return }
            let m = await self.loadRenderMetrics()
            let dropped = m?.dropped ?? -1
            let dDrop = dropped >= 0 ? dropped - self.diagPrevDropped : 0
            if dropped >= 0 { self.diagPrevDropped = dropped }
            // E2: the layer's own drop counter is the one place a late frame shows; the stage
            // reads it once a second and stops itself on two bad seconds running.
            if dropped >= 0 { self.superResolution?.noteDisplayDrops(dDrop) }
            // And the second as the picture shows it: frames decoded against how far the clock
            // moved, and whether the display queue ever filled. The stage counts it only when
            // one session scaled steadily through it, with no flush of the renderer.
            self.superResolution?.notePlaybackSecond(
                framesDelivered: dEnq,
                clockAdvanceSeconds: clock.isFinite && prevClock.isFinite ? clock - prevClock : .nan,
                displayQueueFilled: queueFilled,
                flushGeneration: self.renderer.flushGeneration)
            // Accumulated render delay is the one metric that shows frames displayed LATE:
            // a layer that stalls a few seconds and then catches up (picture leaps forward,
            // audio uninterrupted) drops nothing and enqueues on pace - only this grows.
            let delay = m?.accumulatedDelay ?? -1
            let dDelay = delay >= 0 ? delay - self.diagPrevDelay : 0
            if delay >= 0 { self.diagPrevDelay = delay }
            let dclk = clock.isFinite && prevClock.isFinite ? clock - prevClock : Double.nan
            let layer = self.renderer.displayLayer
            let surface = layer.superlayer != nil
                ? "\(Int(layer.bounds.width))x\(Int(layer.bounds.height))" : "DETACHED"
            let r4d: String
            // #344: `*` is visionOS's declared floor (1.0), not "anything newer", and
            // isReadyForDisplay arrived in 1.1. Name the platform or the visionOS build breaks.
            if #available(tvOS 17.4, iOS 17.4, macOS 14.4, visionOS 1.1, *) {
                r4d = layer.isReadyForDisplay ? "y" : "n"
            } else {
                r4d = "-"
            }
            EngineLog.emit(
                "[SWDiag] clk=\(String(format: "%.2f", clock)) "
                + "dclk=\(dclk.isFinite ? String(format: "%.2f", dclk) : "-") "
                + "aLead=\(lead.isFinite ? String(format: "%.2f", lead) : "-") "
                + "parked=\(d.parked) rebuf=\(d.rebuffering ? "y" : "n") "
                + (d.sourceExhausted ? "eof=y " : "")
                + "enq=+\(dEnq) rd=+\(dRead) dec=+\(dDec) aud=+\(dAud)\(audioErrorFragment) "
                + "layerDrop=\(dropped)(\(dDrop >= 0 ? "+" : "")\(dDrop)) "
                + "delay=\(delay >= 0 ? String(format: "%.2f", delay) : "-")"
                + "(\(dDelay >= 0 ? "+" : "")\(String(format: "%.2f", dDelay))) "
                + "corr=\(m?.corrupted ?? -1) "
                + "status=\(self.renderer.diagStatusName) surf=\(surface) "
                + "r4d=\(r4d) "
                + (self.superResolution?.diagFragment ?? "sr=none")
                + (self.diagnosticsTag.map { EngineLog.tagged("", tag: $0) } ?? ""),
                category: .swPlayback
            )
        }
    }

    // MARK: - Errors

    enum HostError: Error, LocalizedError {
        case noVideoStream

        var errorDescription: String? {
            switch self {
            case .noVideoStream: return "Source has no video stream"
            }
        }
    }
}

// MARK: - AVPacket free helper

/// av_packet_free wrapper for the double-pointer FFmpeg API.
func av_packet_free_safe(_ packet: UnsafeMutablePointer<AVPacket>) {
    var p: UnsafeMutablePointer<AVPacket>? = packet
    trackedPacketFree(&p)
}

/// 1 Hz SW-session diagnostics shared between the combined demux loop (writes once per
/// iteration) and the host's time-update timer (reads + emits the [SWDiag] line). The native
/// path has LagDiag; the SW path had only the 30 s memprobe, which is too coarse to see the
/// clock leaps and layer-drop bursts a stuttering session is made of. Lock-guarded.
final class SWPlaybackDiagState: @unchecked Sendable {
    private let lock = NSLock()
    private var _lastAudioPts = Double.nan
    private var _parked = 0
    private var _rebuffering = false
    private var _sourceExhausted = false
    private var _reads = 0
    private var _decodes = 0

    func update(lastAudioPts: Double, parked: Int, rebuffering: Bool) {
        lock.lock()
        _lastAudioPts = lastAudioPts
        _parked = parked
        _rebuffering = rebuffering
        lock.unlock()
    }

    /// Packets pulled from the demuxer by the decoupled loop (cumulative; the line prints deltas).
    func countReads(_ n: Int) {
        lock.lock()
        _reads += n
        lock.unlock()
    }

    /// Parked video packets handed to the decoder (cumulative).
    func countDecodes(_ n: Int) {
        lock.lock()
        _decodes += n
        lock.unlock()
    }

    /// AE#374: the producer will yield nothing further. Set from the demux loops' end-of-media exit,
    /// read by the diagnostic line, which without it describes a finished session as a drifting one.
    func markSourceExhausted() {
        lock.lock()
        _sourceExhausted = true
        lock.unlock()
    }

    var snapshot: (lastAudioPts: Double, parked: Int, rebuffering: Bool, sourceExhausted: Bool,
                   reads: Int, decodes: Int) {
        lock.lock()
        defer { lock.unlock() }
        return (_lastAudioPts, _parked, _rebuffering, _sourceExhausted, _reads, _decodes)
    }
}
