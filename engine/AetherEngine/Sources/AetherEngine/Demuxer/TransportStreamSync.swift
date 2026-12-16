import Foundation

/// Where an MPEG-TS packet boundary falls in a byte run that starts at an arbitrary offset.
///
/// A reader that opens a growing recording part way through (`LoadOptions.initialByteOffset`, the
/// head-start-longer-than-the-budget case) lands somewhere inside a 188-byte packet. libavformat's
/// mpegts demuxer would resync on its own, but the probe scores a stream by the sync bytes it
/// finds at 188-byte strides from the first byte, so handing it an aligned run is the difference
/// between a clean open and one that spends its probe budget on the misalignment.
enum TransportStreamSync {
    static let packetSize = 188
    static let syncByte: UInt8 = 0x47

    /// Bytes a caller should have in hand to make the decision: three packets plus one stride of
    /// slack for the first candidate offset.
    static let probeBytes = packetSize * 4

    /// Number of leading bytes to drop so the run starts on a packet boundary: the smallest offset
    /// below one packet at which three consecutive strides all begin with the sync byte. nil when
    /// no such offset exists in the run (not a transport stream, or too short to tell).
    static func syncOffset(in bytes: [UInt8]) -> Int? {
        guard bytes.count >= packetSize * 3 else { return nil }
        for candidate in 0..<packetSize {
            let third = candidate + packetSize * 2
            guard third < bytes.count else { return nil }
            if bytes[candidate] == syncByte,
               bytes[candidate + packetSize] == syncByte,
               bytes[third] == syncByte {
                return candidate
            }
        }
        return nil
    }
}
