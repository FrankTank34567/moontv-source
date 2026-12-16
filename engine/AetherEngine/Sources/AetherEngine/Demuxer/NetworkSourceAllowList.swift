import AetherLibavformat
import AetherLibavutil

/// What libavformat may do with bytes that did not come from a file the engine opened by path
/// (security review 2026-11-17, L6).
///
/// Every source opened over custom AVIO (the URLSession reader, the HLS ingest readers, the HTTP and
/// SMB disc readers, a host's `.custom` reader, the in-memory segment readers) is untrusted bytes. Two
/// of the demuxers this FFmpeg build carries treat those bytes as instructions to open further
/// inputs through the `file` protocol: `hls` (the segment and variant lines of a playlist) and
/// `vobsub` (the `.sub` named by an `.idx`). Over custom AVIO neither can work at all, because there is
/// no filename to resolve against and no network protocol, so the only thing a stream that probes as
/// one of them can do is make libavformat open a local file. The concat demuxer, the worst of the
/// kind, was removed from the build in FFmpegBuild 2.5.0.
///
/// So such an open carries `format_whitelist` (every container and elementary stream this engine
/// plays) and `protocol_whitelist=data`, which refuses any nested open through `file` or `pipe` and
/// leaves only inert in-memory `data:` URIs. A stream that probes as anything else fails
/// `avformat_open_input` with `AVERROR(EINVAL)` before a demuxer runs. Opens by path
/// (`Demuxer.openLocal`, a local sidecar) are untouched: a local HLS playlist or `.idx` names its
/// neighbours on purpose.
enum NetworkSourceAllowList {

    /// Demuxer short names an untrusted source may probe as. Every demuxer FFmpegBuild 3.10.2 enables
    /// (`--enable-demuxer=` in its build.sh) except `hls` and `vobsub` (above) and `data` (no probe; the
    /// engine never asks for it). libavformat matches each entry against every alias in a demuxer's
    /// name, so `mp4` admits the `mov,mp4,m4a,3gp,3g2,mj2` demuxer and `matroska` the `matroska,webm`
    /// one. `mpeg` is the program-stream demuxer (DVD VOB, the disc adapter's hint). The raw
    /// `h264` / `hevc` / `mpegvideo` / `m4v` / `dts` / `truehd` / `loas` entries are also what mpegts and
    /// mpegps run to confirm an unlabelled PID, so they stay. `NetworkSourceAllowListTests` holds this
    /// against the linked build: an entry the build lacks, or a demuxer the build gains, fails there.
    static let formats: [String] = [
        // Containers
        "matroska", "webm", "mov", "mp4", "m4a", "3gp", "3g2", "mj2", "mpegts", "mpeg", "avi", "flv",
        "asf", "rm", "ogg", "wav",
        // Elementary audio and video streams
        "mp3", "aac", "ac3", "eac3", "flac", "dts", "truehd", "loas",
        "h264", "hevc", "mpegvideo", "m4v",
        // Subtitle sidecars
        "srt", "ass", "webvtt", "sup",
    ]

    /// Demuxers in the linked build that an untrusted source must never reach, with the reason.
    static let excluded: [String: String] = [
        "hls": "opens every playlist line through the file protocol",
        "vobsub": "opens the .sub an .idx names through the file protocol",
        "data": "no probe, never asked for; raw bytes as one data stream",
    ]

    static let formatWhitelist = formats.joined(separator: ",")

    /// Nested opens an untrusted source may make: in-memory `data:` URIs only.
    static let protocolWhitelist = "data"

    /// Adds both whitelists to the options dictionary handed to `avformat_open_input`.
    static func apply(to opts: inout OpaquePointer?) {
        av_dict_set(&opts, "format_whitelist", formatWhitelist, 0)
        av_dict_set(&opts, "protocol_whitelist", protocolWhitelist, 0)
    }
}
