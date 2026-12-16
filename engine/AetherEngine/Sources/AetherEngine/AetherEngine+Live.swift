import Foundation
import CoreGraphics

extension AetherEngine {

    /// Frame from the DVR segment cache at `atSessionSeconds` (seekableLiveRange axis). No network: converts session time to raw output via seam history, then decodes locally. nil when no native live session, time outside resident window, or decode fails.
    public func liveScrubThumbnail(atSessionSeconds seconds: Double, maxWidth: Int = 320) async -> CGImage? {
        guard isLive, let session = nativeVideoSession else { return nil }
        // seekableLiveRange is output-time + seam shift; segment table and tfdt live on raw output. Resolve newest seam (inverts $currentTime fold).
        let outputSeconds: Double
        outputSeconds = presentationAxis.itemSeconds(forSourceSeconds: seconds)
            ?? (seconds - playlistShiftSeconds)
        let gen = loadGeneration
        let source = await Task.detached(priority: .userInitiated) { [session] in
            session.scrubThumbnailSource(atSeconds: outputSeconds)
        }.value
        guard let source else { return nil }
        // Guard against zap/stop clearing the LRU: a stale extractor's segment indices collide with the next channel's.
        guard loadGeneration == gen else { return nil }
        let extractor: FrameExtractor
        if let idx = scrubThumbnailExtractors.firstIndex(where: { $0.segmentIndex == source.segmentIndex }) {
            let hit = scrubThumbnailExtractors.remove(at: idx)
            scrubThumbnailExtractors.append(hit)
            extractor = hit.extractor
        } else {
            extractor = FrameExtractor(reader: DataIOReader(parts: source.parts), formatHint: "mp4")
            scrubThumbnailExtractors.append((source.segmentIndex, extractor))
            while scrubThumbnailExtractors.count > 2 {
                let evicted = scrubThumbnailExtractors.removeFirst()
                Task { await evicted.extractor.shutdown() }
            }
        }
        return await extractor.thumbnail(at: outputSeconds, maxWidth: maxWidth)
    }

    /// 1 Hz timer to update live surfaces while paused (the `$currentTime` sink already covers the playing case).
    func startLiveWindowTimer(host: NativeAVPlayerHost) {
        liveWindowTimerTask?.cancel()
        guard isLive else { return }
        liveWindowTimerTask = Task { [weak self, weak host] in
            while !Task.isCancelled {
                try? await Task.sleep(nanoseconds: 1_000_000_000)
                guard let self, let host else { return }
                guard self.isLive else { continue }
                self.publishLiveWindow(
                    edgeSessionTime: host.seekableEnd + self.playlistShiftSeconds,
                    sourceSeekableStart: host.seekableStart + self.playlistShiftSeconds)
            }
        }
    }

    /// Slack on top of the window and the pause before a behind-live reading is a broken timeline.
    nonisolated static let liveTimelineBrokenSlackSeconds: Double = 60

    /// Pure decision: whether being `behindSeconds` behind live on a `windowSeconds` window, after a
    /// pause of `pausedForSeconds` (nil when unknown), can only be a broken timeline. A playhead is
    /// within the window while it plays and falls behind at most one second per second paused, so
    /// "behind" can exceed the window by the pause and no more. Anything beyond that is an edge that
    /// leapt (a damaged timestamp taken as the newest), and the bottom of the window is then a hole
    /// with nothing in it. An unknown pause is never called broken.
    nonisolated static func liveTimelineLooksBroken(behindSeconds: Double, windowSeconds: Double,
                                        pausedForSeconds: Double?) -> Bool {
        guard let paused = pausedForSeconds, paused.isFinite, behindSeconds.isFinite,
              windowSeconds.isFinite else { return false }
        return behindSeconds > windowSeconds + max(0, paused) + liveTimelineBrokenSlackSeconds
    }

    /// After a long pause the sliding DVR window may have evicted the playhead. Clamp to DVR lower bound + 5 s margin, or for live-only (no DVR, 60 s server retention) snap to the edge when > 45 s behind.
    ///
    /// Not when the timeline is broken (`liveTimelineLooksBroken`): behind by more than the window
    /// and the pause together means the edge leapt, and the clamp's target sits in the hole between
    /// the real programme and the leapt edge, so the seek lands on nothing and the picture stays
    /// stopped. The clamp stands down and says so; the host reopens the channel at live.
    func clampLiveResumeIfBehindWindow() {
        let pausedFor = livePausedAtUptime.map { ProcessInfo.processInfo.systemUptime - $0 }
        livePausedAtUptime = nil
        guard isLive, let w = liveWindow else { return }
        let margin: Double = 5
        if let win = w.windowSeconds {
            guard w.behindLiveSeconds > (win - margin) else { return }
            if Self.liveTimelineLooksBroken(behindSeconds: w.behindLiveSeconds, windowSeconds: win,
                                            pausedForSeconds: pausedFor) {
                EngineLog.emit(
                    "[AetherEngine] live resume clamp refused: behind=\(String(format: "%.1f", w.behindLiveSeconds))s "
                    + "is more than the window (\(String(format: "%.0f", win))s) and the pause "
                    + "(\(String(format: "%.0f", pausedFor ?? 0))s) could make it: the timeline is broken, "
                    + "and the window's start is a hole; no seek (the host reopens at live)",
                    category: .session
                )
                return
            }
            let t = (w.seekableRange?.lowerBound ?? w.edgeTime) + margin
            EngineLog.emit(
                "[AetherEngine] live resume clamp: behind=\(String(format: "%.1f", w.behindLiveSeconds))s "
                + "window=\(String(format: "%.0f", win)) -> seek \(String(format: "%.1f", t))",
                category: .session
            )
            Task { await self.seek(to: t) }
        } else {
            // Live-only: seek(to:) refuses targets without a DVR window; drive the host directly via seekToLiveEdge.
            guard w.behindLiveSeconds > 45 else { return }
            EngineLog.emit(
                "[AetherEngine] live resume clamp: behind=\(String(format: "%.1f", w.behindLiveSeconds))s "
                + "window=live-only -> edge snap",
                category: .session
            )
            Task { await self.seekToLiveEdge() }
        }
    }

    /// Publish `liveEdgeTime`, `seekableLiveRange`, `isAtLiveEdge`, `behindLiveSeconds`. Path-agnostic; no-op when no live window is active.
    @MainActor
    func publishLiveWindow(edgeSessionTime: Double, sourceSeekableStart: Double? = nil) {
        guard var w = liveWindow else { return }
        w.noteEdge(edgeSessionTime)
        // What the SOURCE allows, when something authoritative reported it.
        // Only the native path has an opinion; the software path leaves it nil
        // and keeps the configured DVR window, which for the packet ring is
        // the honest answer.
        if let start = sourceSeekableStart { w.noteSeekableStart(start) }
        w.notePlayhead(currentTime)
        liveWindow = w
        clock.liveEdgeTime = w.edgeTime
        clock.seekableLiveRange = w.seekableRange
        clock.isAtLiveEdge = w.isAtEdge
        clock.behindLiveSeconds = w.behindLiveSeconds
    }

    /// Timeshift: the host no longer expects a `LoadOptions.growingSource` to grow (the recording's
    /// timer has ended). The reader stops polling the frontier; the next time it runs out of bytes
    /// the session drains what the ring still holds to the true end and reaches `.ended`, the way
    /// any recording does. A viewer behind the edge keeps watching to the last frame. No-op on a
    /// session not loaded as a growing source, and safe to call more than once.
    public func withdrawGrowingSource() {
        softwareHost?.withdrawGrowingSource()
    }

    /// Seek to the current live edge. No-op when not live.
    public func seekToLiveEdge() async {
        guard isLive, let w = liveWindow else { return }
        // The viewer's own Live: a weak-link hold starts again from its start offset (round 12).
        nativeHost?.resetRemoteLiveOffset()
        // Live-only (no DVR window): seek(to:) refuses; drive native host directly to seekableEnd as the recovery move after eviction.
        guard w.windowSeconds != nil else {
            if let host = nativeHost {
                let clockTarget = max(0, host.seekableEnd)
                EngineLog.emit(
                    "[AetherEngine] live-only edge snap: clockTarget=\(String(format: "%.1f", clockTarget))",
                    category: .engine
                )
                await host.seek(to: clockTarget)
                nativeClockSeconds = clockTarget
                clock.currentTime = clockTarget + playlistShiftSeconds
                clock.sourceTime = currentTime
            }
            return
        }
        await seek(to: w.edgeTime)
    }
}
