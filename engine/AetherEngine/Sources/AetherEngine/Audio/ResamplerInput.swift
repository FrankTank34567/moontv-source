import Foundation
import AetherLibavcodec
import AetherLibavutil
import AetherLibswresample

/// The input side of one libswresample context, and the check every decoded frame passes before
/// `swr_convert` sees it.
///
/// `swr_convert` takes raw plane pointers and reads exactly as many planes as its configured INPUT
/// layout has channels, in its configured input sample format; it never looks at the frame. A frame
/// that differs from that configuration is misread, and one with fewer channels is read past its last
/// plane: `extended_data[n]` is NULL there, and swr dereferences it. That was the 2026-11-27 crash on
/// both Apple TVs (SIGSEGV at 0x0 in `conv_AV_SAMPLE_FMT_FLT_to_AV_SAMPLE_FMT_FLT`, audioconvert.c:82,
/// engine.sw.feed): bad antenna reception damaged an AC-3 header, libavcodec (CRC checking off, its
/// default) decoded the frame as the channel mode the damaged bits named, and `AudioDecoder`'s
/// resampler, built once from the first 5.1 frame, read six planes from a frame that had fewer. A
/// genuine 5.1 to 2.0 switch at a programme edge reaches the same place.
///
/// Every `swr_convert` call site goes through `isConvertible(_:)` and `matches(_:)` first, and
/// rebuilds the input side with `makeContext` when a frame no longer matches; the output side is the
/// caller's and stays as it was (a renderer format, an encoder, a FIFO).
final class ResamplerInput {
    private(set) var format: Int32 = AV_SAMPLE_FMT_NONE.rawValue
    private(set) var sampleRate: Int32 = 0
    private var layout = AVChannelLayout()

    deinit { av_channel_layout_uninit(&layout) }

    /// True when `frame` has samples, a known format, rate and layout, and every plane swr will read
    /// from it is present. Planar formats read one plane per channel, packed formats one.
    static func isConvertible(_ frame: UnsafeMutablePointer<AVFrame>) -> Bool {
        let f = frame.pointee
        guard f.nb_samples > 0, f.sample_rate > 0,
              f.format > AV_SAMPLE_FMT_NONE.rawValue, f.format < AV_SAMPLE_FMT_NB.rawValue,
              f.ch_layout.nb_channels > 0,
              let planes = f.extended_data else { return false }
        let planar = av_sample_fmt_is_planar(AVSampleFormat(rawValue: f.format)) != 0
        let count = planar ? Int(f.ch_layout.nb_channels) : 1
        for i in 0..<count where planes[i] == nil { return false }
        return true
    }

    /// True when the context this describes reads `frame` as it is.
    func matches(_ frame: UnsafeMutablePointer<AVFrame>) -> Bool {
        format != AV_SAMPLE_FMT_NONE.rawValue
            && frame.pointee.format == format
            && frame.pointee.sample_rate == sampleRate
            && av_channel_layout_compare(&layout, &frame.pointee.ch_layout) == 0
    }

    /// Records what a context was configured to read.
    func record(format: AVSampleFormat, sampleRate: Int32, layout source: UnsafePointer<AVChannelLayout>) {
        av_channel_layout_uninit(&layout)
        if av_channel_layout_copy(&layout, source) < 0 {
            // Unrecorded: nothing matches, so the next frame rebuilds rather than being misread.
            self.format = AV_SAMPLE_FMT_NONE.rawValue
            self.sampleRate = 0
            return
        }
        self.format = format.rawValue
        self.sampleRate = sampleRate
    }

    func record(_ frame: UnsafeMutablePointer<AVFrame>) {
        record(format: AVSampleFormat(rawValue: frame.pointee.format),
               sampleRate: frame.pointee.sample_rate, layout: &frame.pointee.ch_layout)
    }

    func reset() {
        av_channel_layout_uninit(&layout)
        format = AV_SAMPLE_FMT_NONE.rawValue
        sampleRate = 0
    }

    /// A new, initialised context that reads `frame` and writes the given output. nil on failure, with
    /// nothing allocated left behind, so the caller's current context stays usable.
    static func makeContext(
        for frame: UnsafeMutablePointer<AVFrame>,
        outLayout: UnsafePointer<AVChannelLayout>,
        outFormat: AVSampleFormat,
        outRate: Int32
    ) -> OpaquePointer? {
        var ctx: OpaquePointer?
        let ret = swr_alloc_set_opts2(
            &ctx,
            outLayout, outFormat, outRate,
            &frame.pointee.ch_layout, AVSampleFormat(rawValue: frame.pointee.format), frame.pointee.sample_rate,
            0, nil
        )
        guard ret >= 0, ctx != nil else {
            if ctx != nil { swr_free(&ctx) }
            return nil
        }
        guard swr_init(ctx) >= 0 else {
            swr_free(&ctx)
            return nil
        }
        return ctx
    }

    /// Output frames that stand in for `samples` input frames at `inRate` when a frame cannot be
    /// converted: silence of the frame's own length keeps a sample-counted clock on the source's time.
    /// An unknown input rate counts at the output rate.
    static func silenceFrames(forInputSamples samples: Int32, inRate: Int32, outRate: Int32) -> Int {
        guard samples > 0 else { return 0 }
        guard inRate > 0, outRate > 0, inRate != outRate else { return Int(samples) }
        return Int((Int64(samples) * Int64(outRate) + Int64(inRate) / 2) / Int64(inRate))
    }

    /// One line for the first few events of a kind and every `every`th after, so a long run of bad
    /// reception costs a handful of lines, not one per frame.
    static func shouldLog(count: Int, every: Int = 500) -> Bool {
        count <= 3 || count % every == 0
    }
}
