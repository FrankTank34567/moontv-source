import Foundation
import CoreGraphics
import AetherLibavcodec
import AetherLibavutil
import AetherLibswscale

/// AVFrame -> CGImage for the ring-backed live scrub still: Dolby Vision branch first, then
/// HDR tone-map, then an sws BILINEAR scale to RGBA at a SAR-corrected display size. Owns one
/// cached SwsContext, reused across stills. NOT thread-safe; `RingStillDecoder` confines every
/// call to its own serial decode queue.
///
/// WHY this is a deliberate twin of `FrameDecodeContext.convertToCGImage` (together with that
/// type's private `cgImageFromRGBAFrame` and `resolvedSAR`) instead of a shared extraction of
/// it: the original is private to a type that only exists over a container, and hoisting it into
/// something shared would put the aerial live-TV still path and the film/recording still path on
/// one body of code. Nothing in this file can be compiled or run at the time it is written (the
/// engine builds only on the coordinator's box), so a refactor could not be shown to leave the
/// VOD stills byte-identical, and a silent regression there would be far more expensive than this
/// duplication. The twin is named here so it is findable from either side: change one, look at
/// the other.
final class RingStillFrameConverter {

    /// FFmpeg 8.x exposes SwsContext as a real struct (7.x had it as OpaquePointer). The pointer
    /// type must match the one `SoftwareVideoDecoder` and `FrameDecodeContext` declare or the
    /// `sws_getCachedContext` call site miscompiles against the shipped headers.
    private var swsContext: UnsafeMutablePointer<SwsContext>?

    /// Stream/container SAR resolved once at open. Anamorphic broadcast (a 1440x1080 HD channel
    /// at 4:3 SAR, or 704x480 SD) stores non-square pixels; without this the still draws
    /// square-pixel and reads as squashed next to the playing picture.
    private let streamSAR: AVRational
    private let isHDR: Bool
    private let isDolbyVisionNoBaseLayer: Bool
    /// Video stream time_base. Only the tone-map filter graph needs it (buffersrc `time_base`
    /// argument); the still itself has no clock.
    private let timeBase: AVRational

    init(streamSAR: AVRational, isHDR: Bool, isDolbyVisionNoBaseLayer: Bool, timeBase: AVRational) {
        self.streamSAR = streamSAR
        self.isHDR = isHDR
        self.isDolbyVisionNoBaseLayer = isDolbyVisionNoBaseLayer
        self.timeBase = timeBase
    }

    deinit {
        close()
    }

    /// Idempotent.
    func close() {
        if swsContext != nil {
            sws_freeContext(swsContext)
            swsContext = nil
        }
    }

    /// Convert one decoded frame. Branch order matches `FrameDecodeContext.decodeFrame`'s local
    /// `makeImage`: DV first (its planes are IPT-PQ-C2 and the sws path would render them as
    /// garish nonsense), then HDR tone-map, then the plain sws path as the always-available
    /// fallback for both.
    func makeImage(_ f: UnsafeMutablePointer<AVFrame>, targetWidth: Int) -> CGImage? {
        if isDolbyVisionNoBaseLayer {
            let sar = resolvedSAR(frame: f)
            if let img = DolbyVisionStillConverter.makeImage(frame: f, targetWidth: targetWidth, sar: sar) {
                return img
            }
            // No DV metadata on this frame / unsupported layout: fall through to the standard path.
        }
        if isHDR {
            var toned = HDRToneMapper.toneMap(frame: f, targetWidth: targetWidth, timeBase: timeBase)
            if toned != nil {
                defer { av_frame_free(&toned) }
                if let img = Self.cgImageFromRGBAFrame(toned!) { return img }
            }
            // tone-map failed: fall through to sws path (degraded but non-nil)
        }
        return convertToCGImage(frame: f, targetWidth: targetWidth)
    }

    // MARK: - Internals (twins of FrameDecodeContext's privates)

    /// Stream SAR (read at open) is authoritative, per-frame is fallback, square pixels are the
    /// floor. #290: each candidate is judged against the frame it applies to, so a declared ratio
    /// that would smear the picture into a band (a live channel claiming 3:1 on 1920x1080) drops
    /// through instead of scaling a still to it. See `PixelAspectPolicy`.
    private func resolvedSAR(frame: UnsafeMutablePointer<AVFrame>) -> AVRational {
        let width = frame.pointee.width
        let height = frame.pointee.height
        if streamSAR.num > 1 || streamSAR.den > 1,
           let sane = PixelAspectPolicy.saneSAR(streamSAR, width: width, height: height) {
            return sane
        }
        if let sane = PixelAspectPolicy.saneSAR(
            frame.pointee.sample_aspect_ratio, width: width, height: height) {
            return sane
        }
        return AVRational(num: 1, den: 1)
    }

    /// Copy an RGBA AVFrame (tone-mapper output) into an owned-buffer CGImage.
    /// Honors linesize (row stride may exceed width*4).
    private static func cgImageFromRGBAFrame(_ frame: UnsafeMutablePointer<AVFrame>) -> CGImage? {
        let w = Int(frame.pointee.width)
        let h = Int(frame.pointee.height)
        guard w > 0, h > 0, let src = frame.pointee.data.0 else { return nil }
        let srcStride = Int(frame.pointee.linesize.0)
        let dstStride = w * 4
        var rgba = [UInt8](repeating: 0, count: dstStride * h)
        rgba.withUnsafeMutableBytes { dst in
            for row in 0..<h {
                memcpy(dst.baseAddress!.advanced(by: row * dstStride),
                       src.advanced(by: row * srcStride),
                       dstStride)
            }
        }
        let data = Data(rgba)
        guard let provider = CGDataProvider(data: data as CFData),
              let colorSpace = CGColorSpace(name: CGColorSpace.sRGB) else { return nil }
        let bitmapInfo = CGBitmapInfo(rawValue: CGImageAlphaInfo.noneSkipLast.rawValue)
        return CGImage(width: w, height: h, bitsPerComponent: 8, bitsPerPixel: 32,
                       bytesPerRow: dstStride, space: colorSpace, bitmapInfo: bitmapInfo,
                       provider: provider, decode: nil, shouldInterpolate: true, intent: .defaultIntent)
    }

    /// sws_scale the frame to RGBA at `targetWidth` (height from source aspect scaled by SAR) into
    /// an owned-buffer CGImage. Mirrors the sws tuple-pointer dance in `SoftwareVideoDecoder`.
    private func convertToCGImage(frame: UnsafeMutablePointer<AVFrame>, targetWidth: Int) -> CGImage? {
        let srcW = Int(frame.pointee.width)
        let srcH = Int(frame.pointee.height)
        guard srcW > 0, srcH > 0, targetWidth > 0 else { return nil }

        let sar = resolvedSAR(frame: frame)

        // Display height from coded aspect scaled by SAR so anamorphic draws true,
        // e.g. 1440x1080 SAR 4:3 -> 16:9 not a narrow 4:3.
        let (dstW, dstH) = FrameDecodeContext.displayDimensions(
            srcW: srcW, srcH: srcH, sar: sar, targetWidth: targetWidth)
        let srcFmt = AVPixelFormat(rawValue: frame.pointee.format)

        swsContext = sws_getCachedContext(
            swsContext,
            Int32(srcW), Int32(srcH), srcFmt,
            Int32(dstW), Int32(dstH), AV_PIX_FMT_RGBA,
            Int32(SWS_BILINEAR.rawValue), nil, nil, nil
        )
        guard swsContext != nil else { return nil }

        let bytesPerRow = dstW * 4
        var rgba = [UInt8](repeating: 0, count: bytesPerRow * dstH)

        let ok: Bool = rgba.withUnsafeMutableBufferPointer { dstBuf -> Bool in
            var dstData: (UnsafeMutablePointer<UInt8>?, UnsafeMutablePointer<UInt8>?, UnsafeMutablePointer<UInt8>?, UnsafeMutablePointer<UInt8>?,
                          UnsafeMutablePointer<UInt8>?, UnsafeMutablePointer<UInt8>?, UnsafeMutablePointer<UInt8>?, UnsafeMutablePointer<UInt8>?)
                = (dstBuf.baseAddress, nil, nil, nil, nil, nil, nil, nil)
            var dstLinesize: (Int32, Int32, Int32, Int32, Int32, Int32, Int32, Int32)
                = (Int32(bytesPerRow), 0, 0, 0, 0, 0, 0, 0)

            return withUnsafePointer(to: &frame.pointee.data) { srcDataPtr in
                withUnsafePointer(to: &frame.pointee.linesize) { srcLsPtr in
                    withUnsafeMutablePointer(to: &dstData) { dstPtr in
                        withUnsafeMutablePointer(to: &dstLinesize) { dstLsPtr in
                            let srcSlice = UnsafeRawPointer(srcDataPtr)
                                .assumingMemoryBound(to: UnsafePointer<UInt8>?.self)
                            let srcLs = UnsafeRawPointer(srcLsPtr)
                                .assumingMemoryBound(to: Int32.self)
                            let dstSlice = UnsafeMutableRawPointer(dstPtr)
                                .assumingMemoryBound(to: UnsafeMutablePointer<UInt8>?.self)
                            let dstLs = UnsafeMutableRawPointer(dstLsPtr)
                                .assumingMemoryBound(to: Int32.self)
                            let scaled = sws_scale(
                                swsContext, srcSlice, srcLs,
                                0, Int32(srcH), dstSlice, dstLs
                            )
                            return scaled > 0
                        }
                    }
                }
            }
        }
        guard ok else { return nil }

        let data = Data(rgba)
        guard let provider = CGDataProvider(data: data as CFData),
              let colorSpace = CGColorSpace(name: CGColorSpace.sRGB) else {
            return nil
        }
        // sws_scale RGBA yields opaque pixels (alpha 0xFF), so alpha is ignorable not premultiplied.
        let bitmapInfo = CGBitmapInfo(rawValue: CGImageAlphaInfo.noneSkipLast.rawValue)
        return CGImage(
            width: dstW, height: dstH,
            bitsPerComponent: 8, bitsPerPixel: 32, bytesPerRow: bytesPerRow,
            space: colorSpace, bitmapInfo: bitmapInfo,
            provider: provider, decode: nil, shouldInterpolate: true, intent: .defaultIntent
        )
    }
}
