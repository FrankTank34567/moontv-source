// Sources/AetherEngine/Video/LiveWindow.swift
import Foundation

/// Session-relative DVR timeline in seconds since first decoded frame, monotonic. `windowSeconds == nil` = live-only (no rewind).
struct LiveWindow: Equatable {
    let windowSeconds: Double?
    private(set) var edgeTime: Double = 0
    private var playhead: Double = 0

    /// How far back the SOURCE actually allows, in session seconds, when
    /// something authoritative has told us.
    ///
    /// **Why this exists.** On the remote-HLS bypass the window is created with
    /// `.greatestFiniteMagnitude`, on the reasoning that an over-wide bound
    /// "only affects range width, not seek landing" because AVPlayer clamps
    /// seeks to its own real range. True of the ENGINE, and false of everyone
    /// above it: `seekableRange` then reports `0...edgeTime`, so a client draws
    /// a timeline promising the whole session and a marker the viewer can walk
    /// to ground the commit seek will never reach. On this household's lineup
    /// that is 833 channels telling the same lie.
    ///
    /// AVPlayer knows the truth and publishes it as `seekableTimeRanges`. When
    /// that has been observed it wins; until then the configured window stands,
    /// so nothing changes for a path that never reports one.
    private(set) var observedSeekableStart: Double?

    init(windowSeconds: Double?) { self.windowSeconds = windowSeconds }

    mutating func noteEdge(_ t: Double) { edgeTime = Swift.max(edgeTime, t) }
    mutating func notePlayhead(_ t: Double) { playhead = t }

    /// Record the source's own earliest seekable point. Monotonic forward: a
    /// live window only ever loses its tail, so a start that moved backwards is
    /// a stale sample rather than new reach.
    mutating func noteSeekableStart(_ t: Double) {
        guard t.isFinite, t >= 0 else { return }
        observedSeekableStart = Swift.max(observedSeekableStart ?? 0, t)
    }

    static let edgeTolerance: Double = 2.0

    var seekableRange: ClosedRange<Double>? {
        guard let w = windowSeconds else { return nil }
        let configuredStart = Swift.max(0, edgeTime - w)
        // The tighter of the two, because both are upper bounds on reach and a
        // timeline must never promise more than the source will give.
        let start = Swift.max(configuredStart, observedSeekableStart ?? 0)
        guard start <= edgeTime else { return edgeTime...edgeTime }
        return start...edgeTime
    }
    func clamp(_ t: Double) -> Double {
        guard let r = seekableRange else { return edgeTime }
        return Swift.min(Swift.max(t, r.lowerBound), r.upperBound)
    }
    var behindLiveSeconds: Double { Swift.max(0, edgeTime - playhead) }
    var isAtEdge: Bool { behindLiveSeconds <= Self.edgeTolerance }
}
