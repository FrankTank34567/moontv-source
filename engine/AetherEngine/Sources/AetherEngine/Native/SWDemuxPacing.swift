import Foundation

/// How the decoupled VOD demux loop (`SoftwarePlaybackHost.runDemuxLoop`, `decoupleAudio`) shares
/// its ONE thread between reading packets and decoding the parked video.
///
/// Field trace (Moon TV, Night Desk S28E41, raw broadcast .ts, 1080i MPEG-2 + two AC-3 tracks at
/// 7.9 Mbit/s, Apple TV 4K A12, 2026-10-04): every ~6 s the `[SWDiag] aLead` fell from 4.0 s to
/// 0 in exact 1.00 s steps while `enq` stayed at +60 fields/s and `parked` froze; then
/// "audio lead exhausted; pausing clock for rebuffer", 130 ms later "rebuffered to 2.0s", and the
/// lead was back at 4.0 s within half a second. No `slow read` line was logged in the whole
/// session and one exhaustion (21:20:27) had no reader event anywhere near it: the bytes were
/// resident. The loop simply never got back to `readPacket()`.
///
/// Why: `drainParkedVideoNonblocking()` ran before every read and decoded for as long as
/// `renderer.isReadyForMoreMediaData` stayed true. Software 1080i decode plus the VideoToolbox
/// deinterlace runs within a few percent of display pace on the A12, so the renderer's short queue
/// never filled and "ready" never turned false; the drain decoded the whole FIFO at display pace,
/// seconds at a time, and the interleaved AC-3 behind the video in the TS was not read. The
/// decoupling that the parked FIFO was built for (#107 family) was defeated by the drain's exit
/// rule. Pausing the clock stopped the renderer, flipped "ready" off, and that is why a rebuffer
/// recovered 4 s of lead in half a second: the loop could finally read.
///
/// The rule here inverts the priority. Reading is cheap (a resident read plus an AC-3 frame is
/// well under a millisecond) and the audio lead is the only runway the session has, so while the
/// lead is under `AudioLookaheadPolicy.targetLeadSeconds` the loop reads; video is decoded ONE
/// parked packet at a time, whenever the renderer will take one, and never in an unbounded run.
/// `readBurst` bounds how many reads may pass between two decodes, so a seek still shows its
/// first picture after a handful of reads instead of after four seconds of audio, and so a
/// decode cadence of 30 packets/s still leaves ~1000 reads/s of capacity, ten times what a
/// 90-packet/s broadcast TS needs.
///
/// What this does not solve: a decoder that is genuinely SLOWER than display pace. Then the
/// parked FIFO grows to `parkedVideoCap`, the cap holds the read, and audio starves again exactly
/// as before; the only answer there is to shed video, which this policy does not do. The
/// observed device was not in that regime (`layerDrop=0`, `delay=0.00` throughout).
enum SWDemuxPacing {
    /// What the loop does next.
    enum Step: Equatable {
        /// Pull one packet from the demuxer (audio is decoded and enqueued, video is parked).
        case read
        /// Decode ONE parked video packet into the renderer.
        case decodeParked
        /// Nothing to do: the read is held and the renderer is full (or the FIFO is empty).
        case wait
    }

    /// Reads allowed between two decodes while the lead is still under target. See the type note
    /// for the sizing.
    static let readBurst = 32

    /// - Parameters:
    ///   - holdRead: `SoftwarePlaybackHost.shouldHoldDemuxRead` (lead at target, or the FIFO at cap).
    ///   - parkedCount: packets in the video FIFO.
    ///   - rendererReady: `renderer.isReadyForMoreMediaData`.
    ///   - readsSinceDecode: reads taken since the last decode (the burst counter).
    static func next(holdRead: Bool, parkedCount: Int, rendererReady: Bool,
                     readsSinceDecode: Int) -> Step {
        let canDecode = parkedCount > 0 && rendererReady
        if canDecode, holdRead || readsSinceDecode >= readBurst { return .decodeParked }
        if !holdRead { return .read }
        return .wait
    }
}
