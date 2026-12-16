import Foundation
import CoreMedia
import CoreAudio
import AudioToolbox
import AetherLibavformat
import AetherLibavcodec
import AetherLibavutil
import AetherLibswresample

/// FFmpeg software audio decoder: compressed AVPackets -> multichannel interleaved Float32 PCM in CMSampleBuffers
/// for AVSampleBufferAudioRenderer. Uses libswresample to interleaved Float32 at source rate/channels (up to 7.1)
/// with proper AudioChannelLayout. Non-Atmos tracks only; EAC3+JOC Atmos passes through AVPlayer.
final class AudioDecoder: @unchecked Sendable {

    private var codecContext: UnsafeMutablePointer<AVCodecContext>?

    /// Serializes decode (demux thread) against flush/close (main actor). Without it a MainActor
    /// avcodec_flush_buffers could race an in-flight avcodec_send_packet on the same context (UB).
    /// Mirrors SoftwareVideoDecoder's lock discipline.
    private let stateLock = NSLock()
    private var swrContext: OpaquePointer?
    /// What `swrContext` reads. A frame that no longer matches (a damaged AC-3 header decoded as another
    /// channel mode, a genuine 5.1/2.0 switch, a rate change) rebuilds the input side before it is
    /// converted; the output (`channels` @ `sampleRate`, the renderer's format) never changes mid-track.
    private let swrInput = ResamplerInput()
    /// Mid-track input rebuilds, and frames that went out as silence (unreadable, or a rebuild that
    /// failed). For the rate-limited log lines and the tests.
    private(set) var resamplerInputRebuilds = 0
    private(set) var framesSilenced = 0
    private var audioFormatDescription: CMAudioFormatDescription?

    /// Source stream time base for PTS conversion.
    private var timeBase: AVRational = AVRational(num: 1, den: 90000)

    /// TrueHD/MLP/lossless emit ~40-sample frames (0.83ms @48kHz); feeding 1200+ tiny CMSampleBuffers/sec makes
    /// AVSampleBufferAudioRenderer accept them then silently drop multichannel output. Coalesce to >= this many
    /// samples before building a buffer (~47 buffers/sec at ~21ms each, which the renderer handles).
    private static let minSamplesPerBuffer = 1024

    private var pendingBytes = Data()
    private var pendingStartPTS: CMTime = .invalid
    private var pendingSampleCount: Int = 0

    /// Gapless presentation clock (issue #89): stamps each buffer from a running sample count so
    /// consecutive buffers abut to the sample, instead of from each buffer's container-quantized PTS
    /// (which clicks at every frame for non-integer-ms frame durations like 1536-sample AC-3 @ 44.1 kHz).
    private var clock = AudioClockAnchor()

    #if DEBUG
    private var _loggedZeroConvert = false
    #endif

    private(set) var sampleRate: Int32 = 0
    private(set) var channels: Int32 = 0

    /// Speaker-group routing (`SpeakerGroupMode`): the mode the host asked for and the recipe for the
    /// buffer layout now in use, applied to each converted frame. Its own lock, because the main actor
    /// sets the mode while the demux thread holds `stateLock` for a whole decode.
    private let speakerGroupLock = NSLock()
    private var _speakerGroupMode: SpeakerGroupMode = .standard
    private var speakerGroupPlan: SpeakerGroupPlan?

    /// The mode in force. Takes effect from the next decoded frame; audio already handed to the renderer
    /// plays as it was decoded.
    var speakerGroupMode: SpeakerGroupMode {
        speakerGroupLock.lock()
        defer { speakerGroupLock.unlock() }
        return _speakerGroupMode
    }

    func setSpeakerGroupMode(_ mode: SpeakerGroupMode) {
        // `channels` is written by the decode thread under `stateLock` (at resampler init); read it
        // there too. Lock order is always stateLock, then speakerGroupLock (as in decode).
        stateLock.lock()
        defer { stateLock.unlock() }
        let outputChannels = channels
        speakerGroupLock.lock()
        defer { speakerGroupLock.unlock() }
        guard mode != _speakerGroupMode else { return }
        _speakerGroupMode = mode
        // channels == 0 before the first frame: the plan is built when the resampler is.
        speakerGroupPlan = outputChannels > 0
            ? SpeakerGroupRouting.plan(mode: mode, channels: outputChannels) : nil
        EngineLog.emit("[AudioDecoder] sound \(mode.rawValue) over \(outputChannels)ch: "
                       + (speakerGroupPlan == nil ? "nothing to route, plays as it is" : "routing"),
                       category: .swPlayback)
    }

    /// The recipe the next frame gets (nil = the service as it is). For tests and the host's status.
    var activeSpeakerGroupPlan: SpeakerGroupPlan? {
        speakerGroupLock.lock()
        defer { speakerGroupLock.unlock() }
        return speakerGroupPlan
    }

    /// Rebuilds the recipe for a (new) output channel count. Called with the resampler.
    private func rebuildSpeakerGroupPlan() {
        speakerGroupLock.lock()
        defer { speakerGroupLock.unlock() }
        speakerGroupPlan = SpeakerGroupRouting.plan(mode: _speakerGroupMode, channels: channels)
    }

    /// Night Mode (`NightModeCompressor`): softens loud passages from the next decoded frame. Its own
    /// lock for the same reason as the speaker groups: the main actor sets it while the demux thread
    /// holds `stateLock` for a whole decode.
    private let nightModeLock = NSLock()
    private var _nightMode = false
    private var nightCompressor = NightModeCompressor()

    var nightMode: Bool {
        nightModeLock.lock()
        defer { nightModeLock.unlock() }
        return _nightMode
    }

    func setNightMode(_ on: Bool) {
        nightModeLock.lock()
        defer { nightModeLock.unlock() }
        guard on != _nightMode else { return }
        _nightMode = on
        nightCompressor.reset()
        EngineLog.emit("[AudioDecoder] night mode \(on ? "on" : "off")", category: .swPlayback)
    }

    /// The rise of a soundtrack the viewer changed to (`SWAudioTrackSwitch`), nil when none is due.
    /// Read and advanced on the decode thread under `stateLock`.
    private var fadeIn: AudioFadeIn?

    /// The next decoded audio rises from silence over `seconds` instead of starting at full level
    /// mid-waveform. Called by the feeder before the first packet of a new soundtrack.
    func beginFadeIn(seconds: Double) {
        stateLock.lock()
        defer { stateLock.unlock() }
        let rate = sampleRate > 0 ? Double(sampleRate) : 48_000
        fadeIn = AudioFadeIn(totalFrames: Int((seconds * rate).rounded()))
    }

    /// Applies Night Mode, when on, to `frames` interleaved Float32 frames of the decoder's output.
    func applyNightMode(to samples: UnsafeMutablePointer<Float>, frames: Int) {
        nightModeLock.lock()
        defer { nightModeLock.unlock() }
        guard _nightMode else { return }
        nightCompressor.process(samples, frames: frames, channels: Int(channels), sampleRate: Int(sampleRate))
    }

    /// Applies the current recipe to `frames` interleaved Float32 frames of the decoder's output.
    func applySpeakerGroups(to samples: UnsafeMutablePointer<Float>, frames: Int) {
        speakerGroupLock.lock()
        let plan = speakerGroupPlan
        speakerGroupLock.unlock()
        guard let plan, plan.channelCount == Int(channels) else { return }
        plan.apply(to: samples, frames: frames)
    }

    /// Codec-private options the decoder is opened with. AC-3 and E-AC-3: `dual_mono_mode=main`.
    /// A "1+1" (acmod 0) frame carries two independent mono programmes, which broadcasters use for a
    /// second language; libavcodec's default plays both at once, one per ear. The main programme is
    /// channel 1 by definition (ATSC A/52 Annex A: Ch1 is the main service); the host chooses the second
    /// programme by selecting its own track, never by hearing both. Inert for every other channel mode
    /// (the option only applies to dual mono) and for every other codec (empty list).
    nonisolated static func decoderOptions(for codecID: AVCodecID) -> [(key: String, value: String)] {
        switch codecID {
        case AV_CODEC_ID_AC3, AV_CODEC_ID_EAC3:
            return [(key: "dual_mono_mode", value: "main")]
        default:
            return []
        }
    }

    func open(stream: UnsafeMutablePointer<AVStream>) throws {
        guard let codecpar = stream.pointee.codecpar else {
            throw AudioDecoderError.noCodecParameters
        }
        try open(codecpar: codecpar, timeBase: stream.pointee.time_base)
    }

    /// Opens on a copy of a stream's parameters taken before the live reader started
    /// (`SWAudioTrackSwitch`): the reader is inside `av_read_frame` on the same format context for
    /// the whole session, and avformat may rewrite a stream's `codecpar` there, so a soundtrack the
    /// viewer changes to mid-session never opens from the live `AVStream`.
    func open(codecpar: UnsafePointer<AVCodecParameters>, timeBase streamTimeBase: AVRational) throws {
        timeBase = streamTimeBase
        sampleRate = codecpar.pointee.sample_rate
        channels = codecpar.pointee.ch_layout.nb_channels
        if channels <= 0 || channels > 8 { channels = 2 }

        guard let codec = avcodec_find_decoder(codecpar.pointee.codec_id) else {
            throw AudioDecoderError.unsupportedCodec
        }

        guard let ctx = avcodec_alloc_context3(codec) else {
            throw AudioDecoderError.contextAllocationFailed
        }
        codecContext = ctx

        guard avcodec_parameters_to_context(ctx, codecpar) >= 0 else {
            throw AudioDecoderError.parameterCopyFailed
        }

        var opts: OpaquePointer? = nil
        defer { av_dict_free(&opts) }
        for (key, value) in Self.decoderOptions(for: codecpar.pointee.codec_id) {
            av_dict_set(&opts, key, value, 0)
        }
        guard avcodec_open2(ctx, codec, &opts) >= 0 else {
            throw AudioDecoderError.openFailed
        }

        // Resampler built lazily from the first frame, not here: TrueHD (and codecs advertising
        // AV_CHANNEL_ORDER_UNSPEC or sample_fmt=NONE in codecpar pre-frame) would fail swr_alloc_set_opts2 here,
        // bubbling up as open-failed -> audioAvailable=false -> no sound. The first frame carries resolved layout/rate/format.

        #if DEBUG
        EngineLog.emit("[AudioDecoder] Opened: \(sampleRate)Hz, \(channels)ch, codec=\(String(cString: codec.pointee.name))", category: .swPlayback)
        #endif
    }

    func decode(packet: UnsafeMutablePointer<AVPacket>) -> [CMSampleBuffer] {
        stateLock.lock()
        defer { stateLock.unlock() }
        guard let ctx = codecContext else { return [] }
        var results: [CMSampleBuffer] = []

        let sendRet = avcodec_send_packet(ctx, packet)
        guard sendRet >= 0 else { return [] }

        var frame: UnsafeMutablePointer<AVFrame>? = av_frame_alloc()
        defer { av_frame_free(&frame) }
        guard let f = frame else { return [] }

        while avcodec_receive_frame(ctx, f) >= 0 {
            // Lazy resampler init off a real frame with resolved layout/format. On failure drops one frame at
            // most and recovers immediately.
            if swrContext == nil {
                if !initResamplerFromFrame(f) { continue }
            }
            appendFrameToPending(f)
            if pendingSampleCount >= Self.minSamplesPerBuffer {
                if let sampleBuffer = emitPending() {
                    results.append(sampleBuffer)
                }
            }
        }

        return results
    }

    /// Internal (not private) so the speaker-group tests can drive it with a hand-built frame.
    func initResamplerFromFrame(_ frame: UnsafeMutablePointer<AVFrame>) -> Bool {
        // The output format is taken from this frame for the whole track, so it has to be a real one:
        // an unreadable first frame is skipped (the next one sets the format) rather than guessed from.
        guard ResamplerInput.isConvertible(frame) else { return false }
        // Refresh rate/channels from the frame (codecpar was a hint, the frame is truth). Once per track.
        if frame.pointee.sample_rate > 0 { sampleRate = frame.pointee.sample_rate }
        let frameChannels = frame.pointee.ch_layout.nb_channels
        if frameChannels > 0 && frameChannels <= 8 { channels = frameChannels }

        var outLayout = AVChannelLayout()
        // #401: this is the order the stamped layout has to name, so both come from one place.
        makeResamplerOutputLayout(channels, into: &outLayout)

        // Input layout: frame's if valid, else a synthesised default. Key for TrueHD 7.1 (the frame has it right
        // after decoding even when codecpar didn't).
        var inLayout = AVChannelLayout()
        if frame.pointee.ch_layout.nb_channels > 0 {
            av_channel_layout_copy(&inLayout, &frame.pointee.ch_layout)
        } else {
            av_channel_layout_default(&inLayout, channels)
        }
        // copy() allocates a channel map for custom-order layouts; uninit the stack structs or that map leaks per init.
        defer {
            av_channel_layout_uninit(&inLayout)
            av_channel_layout_uninit(&outLayout)
        }

        let inFmt = AVSampleFormat(rawValue: frame.pointee.format)
        let inRate = frame.pointee.sample_rate > 0 ? frame.pointee.sample_rate : sampleRate

        let ret = swr_alloc_set_opts2(
            &swrContext,
            &outLayout,
            AV_SAMPLE_FMT_FLT,
            sampleRate,
            &inLayout,
            inFmt,
            inRate,
            0,
            nil
        )
        guard ret >= 0, swrContext != nil else { return false }
        guard swr_init(swrContext) >= 0 else {
            swr_free(&swrContext)
            return false
        }

        do {
            try createFormatDescription()
        } catch {
            swr_free(&swrContext)
            return false
        }
        swrInput.record(format: inFmt, sampleRate: inRate, layout: &inLayout)
        rebuildSpeakerGroupPlan()

        #if DEBUG
        EngineLog.emit("[AudioDecoder] Resampler ready: \(sampleRate)Hz, \(channels)ch, inFmt=\(inFmt.rawValue)", category: .swPlayback)
        #endif
        return true
    }

    /// Flush the decoder (call at EOF or seek).
    func flush() {
        stateLock.lock()
        defer { stateLock.unlock() }
        guard let ctx = codecContext else { return }
        avcodec_flush_buffers(ctx)
        // Drop the coalesced samples; after a seek they'd be at the wrong PTS anyway.
        resetPending()
        // Re-anchor the gapless clock to the post-seek PTS on the next emitted buffer.
        clock.reset()
        // A rise still running belongs to audio a seek has just thrown away.
        fadeIn = nil
        // Night Mode's detector starts again from silence after a seek.
        nightModeLock.lock()
        nightCompressor.reset()
        nightModeLock.unlock()
        #if DEBUG
        _loggedZeroConvert = false
        #endif
    }

    /// Drain at source EOF: send a NULL packet to flush the decoder's internal delay frames into the
    /// accumulator, then force-emit the residual (< minSamplesPerBuffer) tail that the gated decode()
    /// path never emits. Without this the final ~21ms+ of every audio-only title was dropped (flush()
    /// discards pending). Mirrors AudioBridge.flush(). Call once at demuxer EOF, before flush()/close().
    func drain() -> [CMSampleBuffer] {
        stateLock.lock()
        defer { stateLock.unlock() }
        guard let ctx = codecContext else { return [] }
        var results: [CMSampleBuffer] = []

        avcodec_send_packet(ctx, nil)
        var frame: UnsafeMutablePointer<AVFrame>? = av_frame_alloc()
        defer { av_frame_free(&frame) }
        if let f = frame {
            while avcodec_receive_frame(ctx, f) >= 0 {
                if swrContext == nil {
                    if !initResamplerFromFrame(f) { continue }
                }
                appendFrameToPending(f)
                if pendingSampleCount >= Self.minSamplesPerBuffer {
                    if let sampleBuffer = emitPending() { results.append(sampleBuffer) }
                }
            }
        }
        // Force-emit whatever is left below the coalescing threshold (emitPending only needs > 0 samples).
        if let sampleBuffer = emitPending() { results.append(sampleBuffer) }
        return results
    }

    func close() {
        stateLock.lock()
        defer { stateLock.unlock() }
        if codecContext != nil {
            avcodec_free_context(&codecContext)
        }
        if swrContext != nil {
            swr_free(&swrContext)
        }
        swrInput.reset()
        codecContext = nil
        swrContext = nil
        audioFormatDescription = nil
    }

    deinit {
        close()
    }

    // MARK: - Format Description

    private func createFormatDescription() throws {
        var asbd = AudioStreamBasicDescription(
            mSampleRate: Float64(sampleRate),
            mFormatID: kAudioFormatLinearPCM,
            mFormatFlags: kAudioFormatFlagIsFloat | kAudioFormatFlagIsPacked,
            mBytesPerPacket: UInt32(channels) * 4,
            mFramesPerPacket: 1,
            mBytesPerFrame: UInt32(channels) * 4,
            mChannelsPerFrame: UInt32(channels),
            mBitsPerChannel: 32,
            mReserved: 0
        )

        let layoutTag = audioChannelLayoutTag(for: channels)
        var layout = AudioChannelLayout(
            mChannelLayoutTag: layoutTag,
            mChannelBitmap: [],
            mNumberChannelDescriptions: 0,
            mChannelDescriptions: (AudioChannelDescription())
        )
        let layoutSize = MemoryLayout<AudioChannelLayout>.size

        var formatDesc: CMAudioFormatDescription?
        let status = CMAudioFormatDescriptionCreate(
            allocator: kCFAllocatorDefault,
            asbd: &asbd,
            layoutSize: layoutSize,
            layout: &layout,
            magicCookieSize: 0,
            magicCookie: nil,
            extensions: nil,
            formatDescriptionOut: &formatDesc
        )
        guard status == noErr, let desc = formatDesc else {
            throw AudioDecoderError.formatDescriptionFailed
        }
        audioFormatDescription = desc
    }

    // MARK: - Frame → pending buffer → CMSampleBuffer

    /// Resample one frame and append float-interleaved bytes to the pending accumulator. Captures the frame's PTS
    /// on the first append so emitPending() stamps the coalesced buffer correctly.
    /// Internal (not private) so the speaker-group tests can drive it with a hand-built frame.
    func appendFrameToPending(_ frame: UnsafeMutablePointer<AVFrame>) {
        guard swrContext != nil else { return }

        let numSamples = Int(frame.pointee.nb_samples)
        guard numSamples > 0 else { return }

        // Never hand swr a frame it would read wrongly or past its planes (the 2026-11-27 crash, see
        // ResamplerInput). An unreadable frame, or one the resampler cannot be rebuilt for, plays as
        // silence of its own length, so the sample clock stays on the source and the picture's sync holds.
        guard ResamplerInput.isConvertible(frame), resamplerReads(frame), let swr = swrContext else {
            appendSilence(for: frame)
            return
        }

        let maxOutputSamples = Int(swr_get_out_samples(swr, frame.pointee.nb_samples))
        guard maxOutputSamples > 0 else { return }

        let bytesPerSample = Int(channels) * 4
        let bufferSize = maxOutputSamples * bytesPerSample
        let tempBuffer = UnsafeMutablePointer<UInt8>.allocate(capacity: bufferSize)
        defer { tempBuffer.deallocate() }

        var outPtr: UnsafeMutablePointer<UInt8>? = tempBuffer
        let convertedSamples = withUnsafeMutablePointer(to: &outPtr) { outBuf in
            let srcData = UnsafePointer<UnsafePointer<UInt8>?>(
                OpaquePointer(frame.pointee.extended_data)
            )
            return swr_convert(
                swr,
                outBuf,
                Int32(maxOutputSamples),
                srcData,
                frame.pointee.nb_samples
            )
        }
        #if DEBUG
        if convertedSamples <= 0 && !_loggedZeroConvert {
            _loggedZeroConvert = true
            EngineLog.emit("[AudioDecoder] swr_convert returned \(convertedSamples), pipeline silent from here", category: .swPlayback)
        }
        #endif
        guard convertedSamples > 0 else { return }

        // Speaker groups (SpeakerGroupMode): the buffer is interleaved Float32 in the resampler's
        // output order, so each channel's place is known from the layout, never assumed.
        tempBuffer.withMemoryRebound(to: Float.self, capacity: Int(convertedSamples) * Int(channels)) {
            applySpeakerGroups(to: $0, frames: Int(convertedSamples))
            // Night Mode after the routing, so it hears what the viewer will.
            applyNightMode(to: $0, frames: Int(convertedSamples))
            // A soundtrack the viewer just changed to rises in (`SWAudioTrackSwitch`). Last, so
            // the compressor measures the programme, not the ramp.
            if var ramp = fadeIn {
                ramp.apply(to: $0, frames: Int(convertedSamples), channels: Int(channels))
                fadeIn = ramp.isComplete ? nil : ramp
            }
        }

        notePendingStart(pts: frame.pointee.pts)
        pendingBytes.append(tempBuffer, count: Int(convertedSamples) * bytesPerSample)
        pendingSampleCount += Int(convertedSamples)
    }

    /// First frame in a new accumulator captures the PTS; subsequent frames only extend the buffer.
    private func notePendingStart(pts: Int64) {
        guard pendingSampleCount == 0 else { return }
        pendingStartPTS = (pts != Int64.min)
            ? CMTimeMake(value: pts * Int64(timeBase.num), timescale: Int32(timeBase.den))
            : .invalid
    }

    /// True when `swrContext` reads `frame` as it is, rebuilding the input side first when it does not.
    /// The output side is pinned to the track's format, so the coalesced bytes, the renderer's format
    /// description and the speaker-group plan all stay valid; swr up- or down-mixes the new layout into
    /// it. A failed rebuild keeps the current context (it still reads frames that match it).
    private func resamplerReads(_ frame: UnsafeMutablePointer<AVFrame>) -> Bool {
        if swrInput.matches(frame) { return true }
        var outLayout = AVChannelLayout()
        makeResamplerOutputLayout(channels, into: &outLayout)
        defer { av_channel_layout_uninit(&outLayout) }
        let from = "\(swrInput.sampleRate)Hz fmt \(swrInput.format)"
        let to = "\(frame.pointee.ch_layout.nb_channels)ch \(frame.pointee.sample_rate)Hz fmt \(frame.pointee.format)"
        guard let rebuilt = ResamplerInput.makeContext(
            for: frame, outLayout: &outLayout, outFormat: AV_SAMPLE_FMT_FLT, outRate: sampleRate
        ) else {
            framesSilenced += 1
            if ResamplerInput.shouldLog(count: framesSilenced) {
                EngineLog.emit("[AudioDecoder] decoded audio changed (\(from) -> \(to)) and the resampler "
                               + "could not follow; the frame plays as silence (\(framesSilenced) so far)",
                               category: .swPlayback)
            }
            return false
        }
        swr_free(&swrContext)
        swrContext = rebuilt
        swrInput.record(frame)
        resamplerInputRebuilds += 1
        if ResamplerInput.shouldLog(count: resamplerInputRebuilds) {
            EngineLog.emit("[AudioDecoder] decoded audio changed mid-track (\(from) -> \(to)); resampler input "
                           + "rebuilt, output stays \(channels)ch \(sampleRate)Hz (\(resamplerInputRebuilds) so far)",
                           category: .swPlayback)
        }
        return true
    }

    /// Silence of `frame`'s length in the output format, in place of a frame that cannot be converted.
    private func appendSilence(for frame: UnsafeMutablePointer<AVFrame>) {
        let outFrames = ResamplerInput.silenceFrames(
            forInputSamples: frame.pointee.nb_samples, inRate: frame.pointee.sample_rate, outRate: sampleRate)
        guard outFrames > 0, channels > 0 else { return }
        if !ResamplerInput.isConvertible(frame) {
            framesSilenced += 1
            if ResamplerInput.shouldLog(count: framesSilenced) {
                EngineLog.emit("[AudioDecoder] unreadable decoded frame (\(frame.pointee.nb_samples) samples, "
                               + "\(frame.pointee.ch_layout.nb_channels)ch, fmt \(frame.pointee.format)) plays as "
                               + "silence (\(framesSilenced) so far)", category: .swPlayback)
            }
        }
        notePendingStart(pts: frame.pointee.pts)
        pendingBytes.append(contentsOf: repeatElement(0 as UInt8, count: outFrames * Int(channels) * 4))
        pendingSampleCount += outFrames
    }

    /// Build a CMSampleBuffer from the pending accumulator and reset it. Nil if nothing pending.
    private func emitPending() -> CMSampleBuffer? {
        guard pendingSampleCount > 0,
              let formatDesc = audioFormatDescription,
              !pendingBytes.isEmpty
        else { return nil }

        let totalBytes = pendingBytes.count
        let totalSamples = pendingSampleCount
        let startPTS = pendingStartPTS

        var blockBuffer: CMBlockBuffer?
        var status = CMBlockBufferCreateWithMemoryBlock(
            allocator: kCFAllocatorDefault,
            memoryBlock: nil,
            blockLength: totalBytes,
            blockAllocator: kCFAllocatorDefault,
            customBlockSource: nil,
            offsetToData: 0,
            dataLength: totalBytes,
            flags: 0,
            blockBufferOut: &blockBuffer
        )
        guard status == kCMBlockBufferNoErr, let block = blockBuffer else {
            resetPending()
            return nil
        }

        status = pendingBytes.withUnsafeBytes { bytes -> OSStatus in
            guard let base = bytes.baseAddress else { return -1 }
            return CMBlockBufferReplaceDataBytes(
                with: base,
                blockBuffer: block,
                offsetIntoDestination: 0,
                dataLength: totalBytes
            )
        }
        guard status == kCMBlockBufferNoErr else {
            resetPending()
            return nil
        }

        // Gapless PTS (issue #89): derive this buffer's start from the running sample count so
        // consecutive buffers abut exactly, instead of from the container-quantized PTS (which leaves
        // +/-0.5 ms gaps and per-frame clicks for non-integer-ms frame durations). Committed only on
        // success below, so a dropped buffer never advances the clock.
        let (outPTS, reanchor) = clock.resolve(startPTS: startPTS, sampleRate: sampleRate)

        // Single timing entry: CoreMedia treats `duration` as per-SAMPLE, so LPCM must be 1/sampleRate. Stamping
        // the buffer total made GetDuration report totalSamples^2/sampleRate (~22s for 1024 samples), wedging
        // AudioPlaybackHost's buffer-ahead gate after one packet.
        var timing = CMSampleTimingInfo(
            duration: CMTime(value: 1, timescale: sampleRate),
            presentationTimeStamp: outPTS,
            decodeTimeStamp: .invalid
        )

        var sampleBuffer: CMSampleBuffer?
        status = CMSampleBufferCreate(
            allocator: kCFAllocatorDefault,
            dataBuffer: block,
            dataReady: true,
            makeDataReadyCallback: nil,
            refcon: nil,
            formatDescription: formatDesc,
            sampleCount: CMItemCount(totalSamples),
            sampleTimingEntryCount: 1,
            sampleTimingArray: &timing,
            sampleSizeEntryCount: 0,
            sampleSizeArray: nil,
            sampleBufferOut: &sampleBuffer
        )
        resetPending()
        guard status == noErr, let sample = sampleBuffer else { return nil }
        clock.commit(pts: outPTS, reanchor: reanchor, sampleCount: totalSamples)
        return sample
    }

    /// The coalesced interleaved Float32 samples not yet emitted (tests only).
    var pendingFloatSamplesForTesting: [Float] {
        pendingBytes.withUnsafeBytes { Array($0.bindMemory(to: Float.self)) }
    }

    private func resetPending() {
        pendingBytes.removeAll(keepingCapacity: true)
        pendingSampleCount = 0
        pendingStartPTS = .invalid
    }
}

enum AudioDecoderError: Error, CustomStringConvertible, LocalizedError {
    case noCodecParameters
    case unsupportedCodec
    case contextAllocationFailed
    case parameterCopyFailed
    case openFailed
    case formatDescriptionFailed

    var description: String {
        switch self {
        case .noCodecParameters: "AudioDecoder: audio stream has no codec parameters"
        case .unsupportedCodec: "AudioDecoder: no decoder for the audio codec"
        case .contextAllocationFailed: "AudioDecoder: avcodec_alloc_context3 failed"
        case .parameterCopyFailed: "AudioDecoder: avcodec_parameters_to_context failed"
        case .openFailed: "AudioDecoder: decoder open failed"
        case .formatDescriptionFailed: "AudioDecoder: could not build the output format description"
        }
    }

    var errorDescription: String? { description }
}
