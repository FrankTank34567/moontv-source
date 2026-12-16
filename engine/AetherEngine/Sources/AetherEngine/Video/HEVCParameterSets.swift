import Foundation

/// In-band HEVC parameter sets on a live Annex-B feed (MPEG-TS), and the few SPS fields a muxer
/// re-init needs.
///
/// Why this exists: the fMP4 the loopback route serves carries the stream's VPS/SPS/PPS once, in
/// the `hvc1` sample entry of init.mp4, and movenc strips the in-band copies from every `hvc1`
/// sample. So when a live HEVC programme changes its parameter sets on the SAME video PID, the
/// decoder keeps reading the new slices against the old sets. A channel that splices files
/// end to end with stream copy (ErsatzTV in copy mode, the household's CALM! channel) does exactly
/// that at every item boundary: Blue Parrots (Main 10, PQ, 59.94) followed by Meadow Sky (Main,
/// 8-bit BT.709, 30) decoded the 8-bit slices against the 10-bit SPS, and the picture broke up and
/// stuttered while the audio, whose config never changed, played on cleanly (device report
/// 2026-11-12 14:05 local time; FrameDecode on the same segments: "cu_qp_delta 131 is outside the valid
/// range"). H.264 had this detection since #133; HEVC never did.
///
/// Pure Swift, no FFmpeg: the producer feeds packet bytes in and maps the result onto codecpar.
enum HEVCParameterSets {

    /// The VPS, SPS and PPS an access unit leaves the decoder with, each a full NAL unit (2-byte
    /// header included, trailing zero bytes trimmed, emulation prevention kept: these are the bytes
    /// a config record carries).
    struct Sets: Equatable {
        let vps: [UInt8]
        let sps: [UInt8]
        let pps: [UInt8]

        /// Annex-B extradata movenc accepts directly (`ff_isom_write_hvcc` sniffs the start code and
        /// builds the hvcC from it). Also the canonical form two sets are compared in.
        var annexBExtradata: [UInt8] {
            let sc: [UInt8] = [0, 0, 0, 1]
            return sc + vps + sc + sps + sc + pps
        }
    }

    static let vpsType = 32
    static let spsType = 33
    static let ppsType = 34

    /// NAL unit type from the first header byte (forbidden_zero_bit, 6-bit type, layer id MSB).
    static func nalType(_ firstHeaderByte: UInt8) -> Int { Int((firstHeaderByte >> 1) & 0x3f) }

    static func extract(fromAnnexB bytes: [UInt8]) -> Sets? {
        bytes.withUnsafeBufferPointer { extract(fromAnnexB: $0) }
    }

    /// Walks the NAL units of one Annex-B access unit up to its first slice and returns the LAST VPS,
    /// SPS and PPS before it, or nil when any of the three is missing. Last, because a later set
    /// replaces an earlier one in the decoder: a stream-copied MPEG-TS often carries the sets twice
    /// per keyframe (the container's copy prepended by hevc_mp4toannexb, then the encoder's own in-band
    /// copy), and when a splice makes the two differ, the in-band one is what the slices use.
    /// Parameter sets precede the first VCL NAL of an access unit (H.265 7.4.2.4.4), so the walk stops
    /// there and never scans a 4K picture's payload.
    static func extract(fromAnnexB data: UnsafeBufferPointer<UInt8>) -> Sets? {
        var vps: [UInt8]?
        var sps: [UInt8]?
        var pps: [UInt8]?
        let n = data.count
        func startCode(at p: Int) -> Int {
            if p + 3 < n, data[p] == 0, data[p + 1] == 0, data[p + 2] == 0, data[p + 3] == 1 { return 4 }
            if p + 2 < n, data[p] == 0, data[p + 1] == 0, data[p + 2] == 1 { return 3 }
            return 0
        }
        var i = 0
        while i < n {
            let sc = startCode(at: i)
            if sc == 0 { i += 1; continue }
            let start = i + sc
            guard start + 1 < n else { break }
            let type = nalType(data[start])
            if type < 32 { break }   // first VCL NAL: no parameter set can follow inside this AU
            var end = start
            while end < n, startCode(at: end) == 0 { end += 1 }
            if type == vpsType || type == spsType || type == ppsType {
                var stop = end
                while stop > start + 2, data[stop - 1] == 0 { stop -= 1 }   // trailing_zero_8bits
                let nal = Array(data[start..<stop])
                switch type {
                case vpsType: vps = nal
                case spsType: sps = nal
                default: pps = nal
                }
            }
            i = end
        }
        guard let vps, let sps, let pps else { return nil }
        return Sets(vps: vps, sps: sps, pps: pps)
    }
}

/// The SPS fields a fresh fMP4 sample entry needs when the parameter sets change mid-stream:
/// cropped picture size (tkhd and the visual sample entry), bit depth and chroma format (pixel
/// format), profile and level, and the VUI colour description (the `colr` box, which is how an
/// HDR item next to an SDR one keeps its own transfer function). Field order per ITU-T H.265
/// 7.3.2.2.1 (SPS), 7.3.3 (profile_tier_level), 7.3.4 (scaling_list_data), 7.3.7 (st_ref_pic_set)
/// and E.2.1 (VUI).
struct HEVCSequenceParameters: Equatable {
    let width: Int
    let height: Int
    let chromaFormatIdc: Int
    let bitDepthLuma: Int
    let bitDepthChroma: Int
    let profileIdc: Int
    let levelIdc: Int
    /// H.273 code points, nil when the SPS carries no colour description. The values are the same
    /// numbers FFmpeg's AVColorPrimaries / AVColorTransferCharacteristic / AVColorSpace use.
    let colourPrimaries: Int?
    let transferCharacteristics: Int?
    let matrixCoefficients: Int?
    /// video_full_range_flag, nil when video_signal_type_present_flag is 0.
    let fullRange: Bool?

    /// Parse a raw SPS NAL (2-byte header included, emulation prevention still in). nil on anything
    /// malformed or truncated before the colour description, so a caller never re-inits a muxer from
    /// half a header.
    static func parse(spsNAL nal: [UInt8]) -> HEVCSequenceParameters? {
        guard nal.count > 3, HEVCParameterSets.nalType(nal[0]) == HEVCParameterSets.spsType else { return nil }
        var r = H264SPS.BitReader(unescape(Array(nal[2...])))

        guard r.u(4) != nil,                                   // sps_video_parameter_set_id
              let maxSubLayersMinus1 = r.u(3),
              r.u(1) != nil else { return nil }                // sps_temporal_id_nesting_flag
        guard let ptl = parseProfileTierLevel(&r, maxSubLayersMinus1: maxSubLayersMinus1) else { return nil }
        guard r.ue() != nil,                                   // sps_seq_parameter_set_id
              let chromaFormatIdc = r.ue(), chromaFormatIdc <= 3 else { return nil }
        if chromaFormatIdc == 3 { guard r.u(1) != nil else { return nil } }  // separate_colour_plane_flag
        guard let codedWidth = r.ue(), let codedHeight = r.ue(),
              let conformanceWindow = r.flag() else { return nil }
        var width = codedWidth
        var height = codedHeight
        if conformanceWindow {
            guard let left = r.ue(), let right = r.ue(), let top = r.ue(), let bottom = r.ue() else { return nil }
            let subWidthC = (chromaFormatIdc == 1 || chromaFormatIdc == 2) ? 2 : 1
            let subHeightC = chromaFormatIdc == 1 ? 2 : 1
            width -= subWidthC * (left + right)
            height -= subHeightC * (top + bottom)
        }
        // No level of either codec reaches 32768 in a dimension. A larger figure is damage (a long
        // run of zeros before the width in a hit SPS reads as billions), and must not reach the
        // Int32 conversions in the producer, which trap.
        guard width > 0, height > 0, width <= 32768, height <= 32768 else { return nil }
        guard let bitDepthLumaMinus8 = r.ue(), let bitDepthChromaMinus8 = r.ue(),
              bitDepthLumaMinus8 <= 8, bitDepthChromaMinus8 <= 8,
              let log2MaxPocLsbMinus4 = r.ue(), log2MaxPocLsbMinus4 <= 12,
              let subLayerOrderingInfo = r.flag() else { return nil }
        for _ in (subLayerOrderingInfo ? 0 : maxSubLayersMinus1)...maxSubLayersMinus1 {
            guard r.ue() != nil, r.ue() != nil, r.ue() != nil else { return nil }
        }
        for _ in 0..<6 { guard r.ue() != nil else { return nil } }   // block sizes, transform depths
        guard let scalingListEnabled = r.flag() else { return nil }
        if scalingListEnabled {
            guard let dataPresent = r.flag() else { return nil }
            if dataPresent { guard skipScalingListData(&r) else { return nil } }
        }
        guard r.u(1) != nil, r.u(1) != nil,                   // amp_enabled, sample_adaptive_offset
              let pcmEnabled = r.flag() else { return nil }
        if pcmEnabled {
            guard r.u(4) != nil, r.u(4) != nil, r.ue() != nil, r.ue() != nil, r.u(1) != nil else { return nil }
        }
        guard let numShortTermRefPicSets = r.ue(), numShortTermRefPicSets <= 64 else { return nil }
        var numDeltaPocs: [Int] = []
        for idx in 0..<numShortTermRefPicSets {
            guard let count = parseShortTermRefPicSet(&r, index: idx, numDeltaPocs: numDeltaPocs) else { return nil }
            numDeltaPocs.append(count)
        }
        guard let longTermPresent = r.flag() else { return nil }
        if longTermPresent {
            guard let numLongTerm = r.ue(), numLongTerm <= 32 else { return nil }
            for _ in 0..<numLongTerm {
                guard r.u(log2MaxPocLsbMinus4 + 4) != nil, r.u(1) != nil else { return nil }
            }
        }
        guard r.u(1) != nil, r.u(1) != nil,                   // temporal_mvp, strong_intra_smoothing
              let vuiPresent = r.flag() else { return nil }

        var primaries: Int?
        var transfer: Int?
        var matrix: Int?
        var fullRange: Bool?
        if vuiPresent {
            guard let aspectInfo = r.flag() else { return nil }
            if aspectInfo {
                guard let idc = r.u(8) else { return nil }
                if idc == 255 { guard r.u(16) != nil, r.u(16) != nil else { return nil } }
            }
            guard let overscanInfo = r.flag() else { return nil }
            if overscanInfo { guard r.u(1) != nil else { return nil } }
            guard let signalType = r.flag() else { return nil }
            if signalType {
                guard r.u(3) != nil,                           // video_format
                      let range = r.flag(),
                      let colourDescription = r.flag() else { return nil }
                fullRange = range
                if colourDescription {
                    guard let p = r.u(8), let t = r.u(8), let m = r.u(8) else { return nil }
                    primaries = p; transfer = t; matrix = m
                }
            }
        }
        return HEVCSequenceParameters(
            width: width, height: height, chromaFormatIdc: chromaFormatIdc,
            bitDepthLuma: bitDepthLumaMinus8 + 8, bitDepthChroma: bitDepthChromaMinus8 + 8,
            profileIdc: ptl.profileIdc, levelIdc: ptl.levelIdc,
            colourPrimaries: primaries, transferCharacteristics: transfer,
            matrixCoefficients: matrix, fullRange: fullRange)
    }

    private static func parseProfileTierLevel(_ r: inout H264SPS.BitReader,
                                              maxSubLayersMinus1: Int) -> (profileIdc: Int, levelIdc: Int)? {
        guard r.u(2) != nil, r.u(1) != nil, let profileIdc = r.u(5) else { return nil }
        // 32 compatibility flags + 4 source flags + 43 reserved/constraint bits + 1 = 80 bits
        for _ in 0..<5 { guard r.u(16) != nil else { return nil } }
        guard let levelIdc = r.u(8) else { return nil }
        var profilePresent: [Bool] = []
        var levelPresent: [Bool] = []
        for _ in 0..<maxSubLayersMinus1 {
            guard let p = r.flag(), let l = r.flag() else { return nil }
            profilePresent.append(p); levelPresent.append(l)
        }
        if maxSubLayersMinus1 > 0 {
            for _ in maxSubLayersMinus1..<8 { guard r.u(2) != nil else { return nil } }
        }
        for i in 0..<maxSubLayersMinus1 {
            if profilePresent[i] {
                // sub-layer profile space/tier/idc (8) + 32 flags + 4 + 43 + 1 = 88 bits
                for _ in 0..<11 { guard r.u(8) != nil else { return nil } }
            }
            if levelPresent[i] { guard r.u(8) != nil else { return nil } }
        }
        return (profileIdc, levelIdc)
    }

    private static func skipScalingListData(_ r: inout H264SPS.BitReader) -> Bool {
        for sizeId in 0..<4 {
            var matrixId = 0
            while matrixId < 6 {
                guard let predModeFlag = r.flag() else { return false }
                if !predModeFlag {
                    guard r.ue() != nil else { return false }  // scaling_list_pred_matrix_id_delta
                } else {
                    let coefNum = min(64, 1 << (4 + (sizeId << 1)))
                    if sizeId > 1 { guard r.se() != nil else { return false } }   // dc coef
                    for _ in 0..<coefNum { guard r.se() != nil else { return false } }
                }
                matrixId += sizeId == 3 ? 3 : 1
            }
        }
        return true
    }

    /// One st_ref_pic_set in SPS context; returns its NumDeltaPocs. Inside the SPS the predicted
    /// set is always the previous one (delta_idx_minus1 is only coded in a slice header).
    private static func parseShortTermRefPicSet(_ r: inout H264SPS.BitReader, index: Int,
                                                numDeltaPocs: [Int]) -> Int? {
        var interPrediction = false
        if index != 0 {
            guard let f = r.flag() else { return nil }
            interPrediction = f
        }
        if interPrediction {
            guard r.u(1) != nil, r.ue() != nil else { return nil }   // delta_rps_sign, abs_delta_rps_minus1
            let refCount = numDeltaPocs[index - 1]
            var count = 0
            for _ in 0...refCount {
                guard let usedByCurrPic = r.flag() else { return nil }
                var useDelta = true
                if !usedByCurrPic {
                    guard let u = r.flag() else { return nil }
                    useDelta = u
                }
                if usedByCurrPic || useDelta { count += 1 }
            }
            return count
        }
        guard let negative = r.ue(), let positive = r.ue(),
              negative <= 16, positive <= 16 else { return nil }
        for _ in 0..<(negative + positive) {
            guard r.ue() != nil, r.u(1) != nil else { return nil }
        }
        return negative + positive
    }

    /// Remove emulation-prevention bytes (00 00 03 -> 00 00).
    private static func unescape(_ b: [UInt8]) -> [UInt8] {
        var out = [UInt8](); out.reserveCapacity(b.count)
        var zeros = 0
        var i = 0
        while i < b.count {
            let v = b[i]
            if zeros >= 2 && v == 0x03 {
                zeros = 0; i += 1; continue
            }
            out.append(v)
            zeros = (v == 0) ? zeros + 1 : 0
            i += 1
        }
        return out
    }
}

/// Which live feeds get the mid-stream parameter-set watch (a keyframe whose in-band sets differ
/// from the ones in the current init segment forces a discontinuity and a versioned init).
/// #133 shipped it for H.264 only; HEVC needs it just as much (see `HEVCParameterSets`).
enum LiveParameterSetWatch {
    enum Codec { case h264, hevc, other }

    static func engages(isLive: Bool, codec: Codec, framingIsAnnexB: Bool) -> Bool {
        guard isLive, framingIsAnnexB else { return false }
        switch codec {
        case .h264, .hevc: return true
        case .other: return false
        }
    }
}
