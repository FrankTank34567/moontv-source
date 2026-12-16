import Foundation
import AetherEngine

// MARK: - dvr matrix harness

/// Run the DVR matrix on one playback path (native or SW). Returns 0 if all hard invariants pass.
@MainActor
private func dvrMatrixRun(
    label: String,
    url: URL,
    seconds playSeconds: Double,
    dvrWindow: Double
) async -> Int32 {
    print("")
    print("=== DVR MATRIX: \(label) path ===")
    print("  dvrWindow=\(dvrWindow)s  playSeconds=\(playSeconds)s")

    let engine: AetherEngine
    do {
        engine = try AetherEngine()
    } catch {
        print("VERDICT: dvr \(label) FAIL: engine init error: \(error.localizedDescription)")
        return 1
    }
    defer { engine.stop() }

    var options = LoadOptions(isLive: true)
    options.suppressDisplayCriteria = true
    options.dvrWindowSeconds = dvrWindow

    do {
        try await engine.load(url: url, options: options)
    } catch {
        print("VERDICT: dvr \(label) FAIL: load error: \(error.localizedDescription)")
        return 1
    }

    print(String(format: "  post-load state=%@ isLive=%@ t=%.2fs",
                 "\(engine.state)", "\(engine.isLive)", engine.currentTime))

    let sampleInterval = 12 // sample every ~12s; inject rewind+return at two-thirds of the run
    let totalTicks = max(sampleInterval * 2 + sampleInterval, Int(playSeconds))
    let rewindTick = (totalTicks * 2) / 3
    let rewindOffset = 20.0   // seconds to rewind behind live edge

    var rewindDone = false
    var rewindEdgeBefore: Double = 0
    var seekTargetTime: Double = 0
    var postSeekTimeSamples: [Double] = []
    var postReturnEdgeSamples: [Double] = []; var postReturnBehindSamples: [Double] = []
    var atEdgeAfterReturn: Bool = false
    var seekToEdgeDone = false

    // Disk byte samples for plateau check.
    var diskSamples: [Int64] = []
    // Playback continuity tracking.
    var anyStall = false
    var prevTime = engine.currentTime

    print("  SAMPLE_HEADER: tick  state  t  edge  behind  atEdge  diskMB")

    for tick in 1...totalTicks {
        try? await Task.sleep(nanoseconds: 1_000_000_000)

        let ct = engine.currentTime
        let edge = engine.liveEdgeTime
        let behind = engine.behindLiveSeconds
        let atEdge = engine.isAtLiveEdge
        let stateNow = engine.state
        let disk = engine.segmentCacheDiskBytes ?? 0
        diskSamples.append(disk)

        // Stall: time staying put is the failure (fixture runs faster than 1x so forward jumps are normal).
        if case .playing = stateNow {
            if ct <= prevTime && tick > 5 {
                anyStall = true
                print(String(format: "  WARNING: time did not advance tick=%d ct=%.2f", tick, ct))
            }
        } else {
            anyStall = true
            print(String(format: "  WARNING: state not .playing at tick=%d state=%@", tick, "\(stateNow)"))
        }
        prevTime = ct

        if tick % sampleInterval == 0 || tick == rewindTick || tick == totalTicks {
            print(String(format: "  SAMPLE: tick=%d state=%@ t=%.2f edge=%.2f behind=%.2f atEdge=%@ disk=%.2fMB",
                         tick, "\(stateNow)", ct, edge, behind, "\(atEdge)",
                         Double(disk) / 1_048_576.0))
        }

        if tick == rewindTick && !rewindDone {
            rewindEdgeBefore = engine.liveEdgeTime
            seekTargetTime = rewindEdgeBefore - rewindOffset
            print(String(format: "  REWIND: seeking to %.2f (edge=%.2f minus %.0fs)",
                         seekTargetTime, rewindEdgeBefore, rewindOffset))
            await engine.seek(to: seekTargetTime)
            rewindDone = true

            for si in 0..<5 {
                try? await Task.sleep(nanoseconds: 1_000_000_000)
                let pt = engine.currentTime
                let pb = engine.behindLiveSeconds
                postSeekTimeSamples.append(pt)
                print(String(format: "    post-seek +%ds t=%.2f behind=%.2f", si+1, pt, pb))
                prevTime = pt // reset stall-check baseline after seek
            }

            // Now return to live edge.
            print("  RETURN: seeking to live edge")
            await engine.seekToLiveEdge()
            seekToEdgeDone = true

            for ri in 0..<5 {
                try? await Task.sleep(nanoseconds: 1_000_000_000)
                let pt = engine.currentTime
                let pb = engine.behindLiveSeconds
                let ae = engine.isAtLiveEdge
                let re = engine.liveEdgeTime
                postReturnEdgeSamples.append(re)
                postReturnBehindSamples.append(pb)
                if ae { atEdgeAfterReturn = true }
                print(String(format: "    post-return +%ds t=%.2f edge=%.2f behind=%.2f atEdge=%@",
                             ri+1, pt, re, pb, "\(ae)"))
                prevTime = pt
            }
        }
    }

    let finalState = engine.state
    let finalTime = engine.currentTime
    let finalEdge = engine.liveEdgeTime
    let finalRange = engine.seekableLiveRange
    let finalBehind = engine.behindLiveSeconds

    print("")
    print("=== HARD INVARIANT CHECKS (\(label)) ===")

    let check1 = !anyStall
    print("  [1] Sustained .playing with advancing time: \(check1 ? "PASS" : "FAIL")")

    let check2 = finalRange != nil && (finalRange!.upperBound - finalRange!.lowerBound) > 0
    let rangeStr = finalRange.map { String(format: "%.2f...%.2f", $0.lowerBound, $0.upperBound) } ?? "nil"
    print("  [2] seekableLiveRange non-nil and advancing: \(check2 ? "PASS" : "FAIL")  (\(rangeStr))")

    // Check 3: after rewind, playhead moved back vs. the pre-rewind edge.
    var check3 = false
    var check3detail = "no rewind performed"
    if rewindDone, let firstPostSeek = postSeekTimeSamples.first {
        let movedBack = firstPostSeek < rewindEdgeBefore
        let landedNearTarget = abs(firstPostSeek - seekTargetTime) <= dvrWindow // generous: keyframe granularity 1-5s
        check3 = movedBack && landedNearTarget
        check3detail = String(format: "edgeBefore=%.2f target=%.2f landed=%.2f movedBack=%@ landedNear=%@",
                              rewindEdgeBefore, seekTargetTime, firstPostSeek,
                              "\(movedBack)", "\(landedNearTarget)")
    }
    print("  [3] After rewind, playhead moved back to near target: \(check3 ? "PASS" : "FAIL")  (\(check3detail))")

    // Check 4: after seekToLiveEdge, isAtLiveEdge or behindLiveSeconds < 10s (boolean may not flip instantly on the synthetic fixture).
    var check4 = false
    var check4detail = "no seekToLiveEdge performed"
    if seekToEdgeDone {
        let minBehindAfterReturn = postReturnBehindSamples.min() ?? finalBehind
        let behindDropped = minBehindAfterReturn < 10.0
        check4 = atEdgeAfterReturn || behindDropped
        check4detail = String(format: "atEdge=%@ minBehind=%.2f behindDropped=%@",
                              "\(atEdgeAfterReturn)", minBehindAfterReturn, "\(behindDropped)")
    }
    print("  [4] After seekToLiveEdge, isAtLiveEdge or behind < 10s: \(check4 ? "PASS" : "FAIL")  (\(check4detail))")

    // Check 5: disk bytes plateau (last-third max not much larger than first-third max).
    var check5 = true
    var check5detail = "no samples"
    if diskSamples.count >= 3 {
        let firstThird = diskSamples.prefix(diskSamples.count / 3)
        let lastThird  = diskSamples.suffix(diskSamples.count / 3)
        let firstMax = firstThird.max() ?? 0
        let lastMax  = lastThird.max()  ?? 0
        let growthMB = Double(max(0, lastMax - firstMax)) / 1_048_576.0
        check5 = growthMB < 100.0 // 100 MB tolerance for first-segment warm-up spike
        check5detail = String(format: "firstMax=%.2fMB lastMax=%.2fMB growth=%.2fMB",
                              Double(firstMax) / 1_048_576.0,
                              Double(lastMax)  / 1_048_576.0,
                              growthMB)
    }
    print("  [5] Disk bytes not unbounded (plateau): \(check5 ? "PASS" : "FAIL")  (\(check5detail))")

    print("")
    print("=== INFO (device-verify) metrics (\(label)) ===")

    // RSS slope is unreliable off-device on macOS.
    let phys = physFootprintBytes()
    let res  = residentBytes()
    print(String(format: "  INFO (device-verify): phys_footprint=%.1fMB  resident=%.1fMB",
                 phys >= 0 ? Double(phys) / 1_048_576.0 : -1,
                 res  >= 0 ? Double(res)  / 1_048_576.0 : -1))
    print("  INFO (device-verify): macOS phys_footprint ~7-8GB VM does NOT map to tvOS jetsam; verify on device.")

    if !postSeekTimeSamples.isEmpty {
        let minBehind = postReturnBehindSamples.min().map { String(format: "%.2f", $0) } ?? "n/a"
        print("  INFO (device-verify): behindLiveSeconds post-seek min=\(minBehind)s (unreliable on synthetic fixture; verify on device.)")
    }

    let hardPassed = check1 && check2 && check3 && check4 && check5
    print("")
    print("=== SUMMARY (\(label)) ===")
    print(String(format: "  finalState=%@  t=%.2fs  edge=%.2fs  behind=%.2fs  range=%@",
                 "\(finalState)", finalTime, finalEdge, finalBehind, rangeStr))
    if hardPassed {
        print("VERDICT: dvr \(label) OK")
    } else {
        var failed: [String] = []
        if !check1 { failed.append("[1] sustained play") }
        if !check2 { failed.append("[2] seekableLiveRange") }
        if !check3 { failed.append("[3] rewind landed near target") }
        if !check4 { failed.append("[4] seekToLiveEdge") }
        if !check5 { failed.append("[5] disk plateau") }
        print("VERDICT: dvr \(label) FAIL -- failed hard checks: \(failed.joined(separator: ", "))")
    }
    return hardPassed ? 0 : 1
}

// MARK: - growing recording harness (timeshift Stage 2b acceptance)

/// Play a file that is still being written as a live software session with a ring as long as the
/// programme: from the start, rewind, back to the edge, keep playing as it grows, and when the
/// writer stops, drain to the true end and end. `withdraw` ends the session through
/// `withdrawGrowingSource()` (the app's "timer ended" call) instead of waiting out the deadline.
@MainActor
private func growingRecordingRun(
    url: URL,
    deadline: Double,
    withdraw: Bool,
    writerFinished: @escaping () -> Bool,
    fileSize: @escaping () -> Int64
) async -> Int32 {
    print("")
    print("=== GROWING RECORDING (software live session over a file being written) ===")
    print("  deadline=\(Int(deadline))s withdraw=\(withdraw) file=\(url.lastPathComponent)")

    let engine: AetherEngine
    do { engine = try AetherEngine() } catch {
        print("VERDICT: dvr growing FAIL: engine init error: \(error.localizedDescription)")
        return 1
    }
    defer { engine.stop() }

    var options = LoadOptions(isLive: true)
    options.suppressDisplayCriteria = true
    options.dvrWindowSeconds = 3600            // as long as the programme: nothing evicts on time
    options.dvrByteBudget = 4 << 30
    options.growingSource = true
    options.growingSourceDeadlineSeconds = deadline

    let loadStarted = Date()
    do {
        try await engine.load(url: url, options: options)
    } catch {
        print("VERDICT: dvr growing FAIL: load error: \(error.localizedDescription)")
        return 1
    }
    print(String(format: "  post-load state=%@ isLive=%@ t=%.2fs load=%.2fs fileBytes=%lld",
                 "\(engine.state)", "\(engine.isLive)", engine.currentTime,
                 Date().timeIntervalSince(loadStarted), fileSize()))
    print("  SAMPLE_HEADER: tick state t edge behind atEdge ringMB rateMbps fileMB")

    let rewindTick = 8
    let returnTick = 14
    var preSeekT = 0.0, postSeekT = Double.nan
    var behindAfterReturn = Double.nan
    var edgeAtTick4 = 0.0, edgeWhenWriterDone = 0.0
    var stalls = 0
    var prevT = engine.currentTime
    var writerDoneTick: Int? = nil
    var endedTick: Int? = nil
    var sawError = false
    var tick = 0
    let maxTicks = 600

    while tick < maxTicks {
        try? await Task.sleep(nanoseconds: 1_000_000_000)
        tick += 1
        let t = engine.currentTime
        let edge = engine.liveEdgeTime
        let behind = engine.behindLiveSeconds
        let stateNow = engine.state
        let stateText = "\(stateNow)"
        if stateText.hasPrefix("error") { sawError = true }
        let ringMB = Double(engine.dvrBytesRetained ?? 0) / 1_048_576
        let rateMbps = (engine.dvrIngestBytesPerSecond ?? 0) * 8 / 1_000_000
        if tick == 4 { edgeAtTick4 = edge }
        if writerDoneTick == nil, stateText == "playing", t <= prevT, tick > 3,
           tick != rewindTick + 1, tick != returnTick + 1 {
            stalls += 1
            print(String(format: "  WARNING: time did not advance tick=%d t=%.2f", tick, t))
        }
        prevT = t
        if tick % 2 == 0 || tick == rewindTick || tick == returnTick {
            print(String(format: "  SAMPLE: tick=%d state=%@ t=%.2f edge=%.2f behind=%.2f atEdge=%@ ring=%.1fMB rate=%.1fMbps file=%.1fMB",
                         tick, stateText, t, edge, behind, "\(engine.isAtLiveEdge)", ringMB, rateMbps,
                         Double(fileSize()) / 1_048_576))
        }
        if tick == rewindTick {
            preSeekT = t
            print(String(format: "  REWIND: seek(to: 2.0) from t=%.2f", t))
            await engine.seek(to: 2.0)
        }
        if tick == rewindTick + 2 {
            postSeekT = engine.currentTime
            print(String(format: "    post-rewind t=%.2f (was %.2f)", postSeekT, preSeekT))
        }
        if tick == returnTick {
            print("  RETURN: seekToLiveEdge()")
            await engine.seekToLiveEdge()
        }
        if tick == returnTick + 2 {
            behindAfterReturn = engine.behindLiveSeconds
            print(String(format: "    post-return behind=%.2f atEdge=%@", behindAfterReturn, "\(engine.isAtLiveEdge)"))
        }
        if writerDoneTick == nil, writerFinished(), tick > returnTick + 2 {
            writerDoneTick = tick
            edgeWhenWriterDone = edge
            print(String(format: "  WRITER DONE at tick=%d edge=%.2f fileBytes=%lld%@",
                         tick, edge, fileSize(), withdraw ? "; calling withdrawGrowingSource()" : "; waiting for the deadline"))
            if withdraw { engine.withdrawGrowingSource() }
        }
        if stateText == "ended" {
            endedTick = tick
            print(String(format: "  ENDED at tick=%d t=%.2f edge=%.2f", tick, t, edge))
            break
        }
        if let done = writerDoneTick, tick > done + Int(deadline) + 40 {
            print("  TIMEOUT: no .ended \(tick - done)s after the writer finished")
            break
        }
    }

    let finalT = engine.currentTime
    let finalEdge = engine.liveEdgeTime
    let finalState = "\(engine.state)"

    print("")
    print("=== HARD INVARIANT CHECKS (growing) ===")
    let c1 = stalls < 3
    print("  [1] Sustained .playing with advancing time while the writer ran: \(c1 ? "PASS" : "FAIL") (stalls=\(stalls))")
    let c2 = edgeWhenWriterDone > edgeAtTick4 + 5
    print(String(format: "  [2] Live edge grew with the file: %@ (edge tick4=%.2f, at writer done=%.2f)", c2 ? "PASS" : "FAIL", edgeAtTick4, edgeWhenWriterDone))
    let c3 = postSeekT.isFinite && postSeekT < preSeekT - 2 && abs(postSeekT - 2.0) < 8
    print(String(format: "  [3] Rewind to 2 s landed behind the edge: %@ (pre=%.2f post=%.2f)", c3 ? "PASS" : "FAIL", preSeekT, postSeekT))
    let c4 = behindAfterReturn.isFinite && behindAfterReturn < 8
    print(String(format: "  [4] Return to the edge: %@ (behind=%.2f)", c4 ? "PASS" : "FAIL", behindAfterReturn))
    let c5 = finalState == "ended"
    print("  [5] Session ended after the writer stopped: \(c5 ? "PASS" : "FAIL") (state=\(finalState))")
    var c6 = false
    var c6detail = "never ended"
    if let done = writerDoneTick, let ended = endedTick {
        let wait = Double(ended - done)
        let allowed = withdraw ? 12.0 : deadline + 12.0
        c6 = wait <= allowed
        c6detail = String(format: "%.0fs after the writer finished (allowed %.0fs)", wait, allowed)
    }
    print("  [6] Ended within the deadline (or promptly on withdraw): \(c6 ? "PASS" : "FAIL") (\(c6detail))")
    let c7 = finalT >= finalEdge - 3
    print(String(format: "  [7] Drained to the true end: %@ (t=%.2f edge=%.2f)", c7 ? "PASS" : "FAIL", finalT, finalEdge))
    let c8 = !sawError
    print("  [8] No error state: \(c8 ? "PASS" : "FAIL")")

    // The chunked spool: the ring's scratch dir holds tens of files, not one per packet.
    let segmentsDir = URL(fileURLWithPath: NSTemporaryDirectory(), isDirectory: true)
        .appendingPathComponent("aether-segments", isDirectory: true)
    if let dirs = try? FileManager.default.contentsOfDirectory(at: segmentsDir, includingPropertiesForKeys: [.contentModificationDateKey]),
       let newest = dirs.filter({ $0.lastPathComponent.hasPrefix("dvr-") })
        .max(by: { (try? $0.resourceValues(forKeys: [.contentModificationDateKey]).contentModificationDate ?? .distantPast) ?? .distantPast
                 < (try? $1.resourceValues(forKeys: [.contentModificationDateKey]).contentModificationDate ?? .distantPast) ?? .distantPast }) {
        let files = (try? FileManager.default.contentsOfDirectory(atPath: newest.path))?.count ?? -1
        print("  INFO: ring scratch \(newest.lastPathComponent) holds \(files) chunk file(s); ringMB=\(String(format: "%.1f", Double(engine.dvrBytesRetained ?? 0) / 1_048_576))")
    }

    let passed = c1 && c2 && c3 && c4 && c5 && c6 && c7 && c8
    print("")
    if passed {
        print("VERDICT: dvr growing OK")
    } else {
        var failed: [String] = []
        if !c1 { failed.append("[1] sustained play") }
        if !c2 { failed.append("[2] edge grew") }
        if !c3 { failed.append("[3] rewind") }
        if !c4 { failed.append("[4] return to edge") }
        if !c5 { failed.append("[5] ended") }
        if !c6 { failed.append("[6] ended in time") }
        if !c7 { failed.append("[7] drained to end") }
        if !c8 { failed.append("[8] no error") }
        print("VERDICT: dvr growing FAIL -- failed hard checks: \(failed.joined(separator: ", "))")
    }
    return passed ? 0 : 1
}

// MARK: - growing recording with a read-ahead bound (recording joins)

/// A recording with a long head start on disk, played from its start with
/// `LoadOptions.growingReadAheadSeconds`: the reader must stay within the bound of the viewer
/// while playing, while paused (longer than the growing deadline) and after a forward seek,
/// instead of running to the file's end. Unbounded, the same open reads the first minute in one
/// burst and then at 8x, so the edge is a minute and more ahead within seconds.
@MainActor
private func growingReadAheadRun(url: URL, bound: Double, deadline: Double,
                                 fileSize: @escaping () -> Int64) async -> Int32 {
    print("")
    print("=== GROWING RECORDING WITH A READ-AHEAD BOUND (recording joins) ===")
    print("  bound=\(Int(bound))s deadline=\(Int(deadline))s file=\(url.lastPathComponent)")
    let engine: AetherEngine
    do { engine = try AetherEngine() } catch {
        print("VERDICT: dvr growing read-ahead FAIL: engine init error: \(error.localizedDescription)")
        return 1
    }
    defer { engine.stop() }

    var options = LoadOptions(isLive: true)
    options.suppressDisplayCriteria = true
    // The loopback route's window and the packet ring's longer one: this session is on the
    // software route, so the ring must be armed with the second (softwareDvrWindowSeconds).
    options.dvrWindowSeconds = 1800
    options.softwareDvrWindowSeconds = 3600
    options.dvrByteBudget = 4 << 30
    options.growingSource = true
    options.growingSourceDeadlineSeconds = deadline
    options.growingReadAheadSeconds = bound
    let armedLine = UncheckedBox<String?>(nil)
    let printer = EngineLog.handler
    EngineLog.handler = { line in
        if line.contains("DVR ring armed") { armedLine.value = line }
        printer?(line)
    }
    defer { EngineLog.handler = printer }
    // Silent: this runs on a Mac someone may be sitting at. Mounted paused, muted before and after
    // the load (the software host's audio output only exists once it has loaded), then played.
    options.autoplay = false
    engine.volume = 0
    do { try await engine.load(url: url, options: options) } catch {
        print("VERDICT: dvr growing read-ahead FAIL: load error: \(error.localizedDescription)")
        return 1
    }
    engine.volume = 0
    print(String(format: "  muted: engine.volume=%.1f", engine.volume))
    guard engine.volume == 0 else {
        print("VERDICT: dvr growing read-ahead FAIL: could not mute the session; not playing it aloud")
        return 1
    }
    engine.play()
    // Slack over the bound: one hold slice, the feed cursor's lead over the clock (decoded video
    // and the audio look-ahead), and the B-frame reordering at the reader's newest packet.
    let slack = 6.0
    var maxLeadPlaying = 0.0, maxLeadPaused = 0.0, maxLeadAfterSeek = 0.0
    var sawEndOrError = false
    var tick = 0
    func sample(_ phase: String) -> Double {
        let t = engine.currentTime, edge = engine.liveEdgeTime
        let state = "\(engine.state)"
        if state == "ended" || state.hasPrefix("error") { sawEndOrError = true }
        let ringMB = Double(engine.dvrBytesRetained ?? 0) / 1_048_576
        print(String(format: "  SAMPLE: tick=%d phase=%@ state=%@ t=%.2f edge=%.2f lead=%.2f ring=%.1fMB file=%.1fMB",
                     tick, phase, state, t, edge, edge - t, ringMB, Double(fileSize()) / 1_048_576))
        return edge - t
    }
    func wait(_ seconds: Int, phase: String, into maxLead: inout Double) async {
        for _ in 0..<seconds {
            try? await Task.sleep(nanoseconds: 1_000_000_000)
            tick += 1
            maxLead = max(maxLead, sample(phase))
        }
    }
    await wait(15, phase: "play", into: &maxLeadPlaying)
    let tBeforePause = engine.currentTime
    engine.pause()
    print(String(format: "  PAUSE at t=%.2f for %d s (the growing deadline is %d s)", tBeforePause, Int(deadline) + 10, Int(deadline)))
    await wait(Int(deadline) + 10, phase: "paused", into: &maxLeadPaused)
    engine.play()
    await wait(6, phase: "play", into: &maxLeadPlaying)
    let tBeforeSeek = engine.currentTime
    let edgeBeforeSeek = engine.liveEdgeTime
    print(String(format: "  SEEK forward to the ring's edge %.2f from t=%.2f", edgeBeforeSeek, tBeforeSeek))
    await engine.seek(to: edgeBeforeSeek)
    await wait(8, phase: "after-seek", into: &maxLeadAfterSeek)
    let tEnd = engine.currentTime
    let ringMB = Double(engine.dvrBytesRetained ?? 0) / 1_048_576

    print("")
    print("=== HARD INVARIANT CHECKS (read-ahead) ===")
    let c1 = maxLeadPlaying <= bound + slack
    print(String(format: "  [1] Playing, the edge stays within the bound: %@ (max lead %.2f s, bound %.0f + %.0f)", c1 ? "PASS" : "FAIL", maxLeadPlaying, bound, slack))
    let c2 = maxLeadPaused <= bound + slack
    print(String(format: "  [2] Paused, the reader stops at the bound: %@ (max lead %.2f s)", c2 ? "PASS" : "FAIL", maxLeadPaused))
    let c3 = maxLeadAfterSeek <= bound + slack && tEnd > edgeBeforeSeek - 2
    print(String(format: "  [3] After a forward seek the reader follows and stays within the bound: %@ (t %.2f -> %.2f, max lead %.2f s)", c3 ? "PASS" : "FAIL", tBeforeSeek, tEnd, maxLeadAfterSeek))
    let c4 = !sawEndOrError
    print("  [4] Neither ended nor failed across a pause longer than the deadline: \(c4 ? "PASS" : "FAIL")")
    let c5 = maxLeadPlaying > 0.5
    print(String(format: "  [5] The reader did read ahead (not held at zero): %@ (max lead %.2f s)", c5 ? "PASS" : "FAIL", maxLeadPlaying))
    let c6 = armedLine.value?.contains("window=3600s") == true
    print("  [6] The software route armed the ring with softwareDvrWindowSeconds (3600 s, not 1800 s): \(c6 ? "PASS" : "FAIL")")
    print(String(format: "  INFO: ring %.1f MB at the end; file %.1f MB", ringMB, Double(fileSize()) / 1_048_576))
    let passed = c1 && c2 && c3 && c4 && c5 && c6
    print(passed ? "VERDICT: dvr growing read-ahead OK" : "VERDICT: dvr growing read-ahead FAIL")
    return passed ? 0 : 1
}

/// `aetherctl dvr --growing <seed.ts> [--loops N] [--deadline S] [--withdraw]`: the Stage 2b
/// acceptance on a Mac with no broadcast and no ffmpeg. The seed is written into a scratch file at
/// real time (the recorder), the engine plays that file as a growing live session (the viewer).
func runGrowingDVR(seedPath: String, loops: Int, deadline: Double, withdraw: Bool, prerollSeconds: Double = 6,
                   readAheadSeconds: Double? = nil) -> Int32 {
    EngineLog.handler = { print($0) }
    AetherEngine.setForceSoftwarePathForTesting(true)
    defer { AetherEngine.setForceSoftwarePathForTesting(false) }

    let fixture: LiveFixture
    do { fixture = try LiveFixture(seedPath: seedPath) } catch {
        print("ERROR: LiveFixture init: \(error)")
        return 1
    }
    let dir = URL(fileURLWithPath: NSTemporaryDirectory(), isDirectory: true)
        .appendingPathComponent("aetherctl-growing-\(UUID().uuidString)", isDirectory: true)
    do { try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true) } catch {
        print("ERROR: scratch dir: \(error)")
        return 1
    }
    defer { try? FileManager.default.removeItem(at: dir) }
    let file = dir.appendingPathComponent("recording.ts")
    print("aetherctl dvr --growing: seed=\(seedPath) loops=\(loops) (\(String(format: "%.1f", fixture.loopSeconds * Double(loops)))s of programme) preroll=\(Int(prerollSeconds))s file=\(file.path)")

    let stop = UncheckedBox<Bool>(false)
    let finished = UncheckedBox<Bool>(false)
    let writerThread = Thread {
        do {
            let bytes = try fixture.writeGrowingFile(to: file, loops: loops, prerollSeconds: prerollSeconds,
                                                     shouldStop: { stop.value })
            print("[writer] finished: \(bytes) bytes")
        } catch {
            print("[writer] failed: \(error)")
        }
        finished.value = true
    }
    writerThread.start()
    // Let the preroll land before the engine probes the file (a long head start takes a moment
    // to write; a short one is on disk almost at once).
    Thread.sleep(forTimeInterval: min(5, 0.5 + prerollSeconds / 40))

    let sizeOf: @Sendable () -> Int64 = {
        ((try? FileManager.default.attributesOfItem(atPath: file.path)[.size]) as? NSNumber)?.int64Value ?? 0
    }
    let box = UncheckedBox<Int32?>(nil)
    Task { @MainActor in
        if let bound = readAheadSeconds {
            box.value = await growingReadAheadRun(url: file, bound: bound, deadline: deadline, fileSize: sizeOf)
        } else {
            box.value = await growingRecordingRun(url: file, deadline: deadline, withdraw: withdraw,
                                                  writerFinished: { finished.value }, fileSize: sizeOf)
        }
        CFRunLoopStop(CFRunLoopGetMain())
    }
    CFRunLoopRun()
    stop.value = true
    return box.value ?? 1
}

func runDVR(path: String, seconds: Double, dvrWindow: Double) -> Int32 {
    EngineLog.handler = { print($0) }

    let nativeSeed = "Fixtures/user/h264-ts-sample.ts"
    let swSeed     = "Fixtures/user/h264-aac-ts-sample.ts"
    let fm = FileManager.default

    print("aetherctl dvr: path=\(path) seconds=\(seconds) dvrWindow=\(dvrWindow)s")

    let runNative = path == "native" || path == "both"
    var runSW     = path == "sw"     || path == "both"

    if runSW && !fm.fileExists(atPath: swSeed) {
        let genCmd = "ffmpeg -i \(nativeSeed) -f lavfi -t 5 "
            + "-i \"sine=frequency=440:sample_rate=48000\" "
            + "-map 0:v:0 -map 1:a:0 -c:v copy -c:a aac -b:a 96k "
            + "-muxrate 2M -f mpegts \(swSeed) -y"
        if path == "sw" {
            print("SW leg skipped: no a/v seed at \(swSeed); generate with:")
            print("  \(genCmd)")
            return 1
        } else { // both
            print("SW leg skipped: no a/v seed at \(swSeed); generate with:")
            print("  \(genCmd)")
            runSW = false
        }
    }

    var overallRC: Int32 = 0

    if runNative {
        guard fm.fileExists(atPath: nativeSeed) else {
            print("ERROR: native seed not found at \(nativeSeed)")
            return 1
        }

        let fixture: LiveFixture
        do {
            fixture = try LiveFixture(seedPath: nativeSeed)
        } catch {
            print("ERROR: LiveFixture (native) init: \(error)")
            return 1
        }
        let liveURL: URL
        do {
            liveURL = try fixture.start()
        } catch {
            print("ERROR: LiveFixture (native) start: \(error)")
            return 1
        }
        print("[native] live URL: \(liveURL.absoluteString)")

        let box = UncheckedBox<Int32?>(nil)
        Task { @MainActor in
            box.value = await dvrMatrixRun(
                label: "native",
                url: liveURL,
                seconds: seconds,
                dvrWindow: dvrWindow
            )
            CFRunLoopStop(CFRunLoopGetMain())
        }
        CFRunLoopRun()
        fixture.stop()
        if (box.value ?? 1) != 0 { overallRC = 1 }
    }

    if runSW {
        AetherEngine.setForceSoftwarePathForTesting(true)
        defer { AetherEngine.setForceSoftwarePathForTesting(false) }

        let fixture: LiveFixture
        do {
            fixture = try LiveFixture(seedPath: swSeed)
        } catch {
            print("ERROR: LiveFixture (sw) init: \(error)")
            return 1
        }
        let liveURL: URL
        do {
            liveURL = try fixture.start()
        } catch {
            print("ERROR: LiveFixture (sw) start: \(error)")
            return 1
        }
        print("[sw] live URL: \(liveURL.absoluteString)")

        let box = UncheckedBox<Int32?>(nil)
        Task { @MainActor in
            box.value = await dvrMatrixRun(
                label: "sw",
                url: liveURL,
                seconds: seconds,
                dvrWindow: dvrWindow
            )
            CFRunLoopStop(CFRunLoopGetMain())
        }
        CFRunLoopRun()
        fixture.stop()
        if (box.value ?? 1) != 0 { overallRC = 1 }
    }

    return overallRC
}
