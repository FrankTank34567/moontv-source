# Public API reference

Every public surface a host consumes, in one place. The README teaches the shape of an integration; this file is the list you check an integration against.

Two things it exists for. The first is coverage: a symbol that is public is part of the [stability contract](../README.md#stability-and-versioning), and a contract nobody wrote down is one adopters discover by accident. `Tests/AetherEngineTests/PublicAPIDocumentationTests.swift` fails the build when a host-facing public declaration is named nowhere in the documentation, so this file cannot silently fall behind the code.

The second is the class of thing an API tour organized by property type loses: the surfaces that require the host to **act**. Those come first, because they are the ones that cost a shipped app a bug report rather than a compile error.

A working shape for the live contracts below, compiled against the engine: [`Examples/LiveHost/LiveChannelHost.swift`](../Examples/LiveHost/LiveChannelHost.swift).

- [The contracts a host has to answer](#the-contracts-a-host-has-to-answer)
- [Constructing and binding](#constructing-and-binding)
- [Loading](#loading)
- [Transport](#transport)
- [Time](#time)
- [What the session is doing](#what-the-session-is-doing)
- [Audio tracks](#audio-tracks)
- [Subtitles](#subtitles)
- [Live and DVR](#live-and-dvr)
- [Picture, layers and PiP](#picture-layers-and-pip)
- [Now Playing and the audio session](#now-playing-and-the-audio-session)
- [Stills and thumbnails](#stills-and-thumbnails)
- [Diagnostics](#diagnostics)
- [Memory and disk](#memory-and-disk)
- [LoadOptions](#loadoptions)
- [Value types](#value-types)
- [Public but not host API](#public-but-not-host-api)

## The contracts a host has to answer

### How a load ends

`load(...)` reports failure twice, on purpose, and a host that counts both counts one failure as two.

| What happened | `load()` | `state` |
| --- | --- | --- |
| The source could not be opened, probed, or routed | throws | `.error(message)` is published as well |
| A newer `load()` or a `stop()` superseded this one | throws `CancellationError` | belongs to the successor, untouched |
| A custom `IOReader` whose initial probe failed | throws | `.error` |
| Dolby Vision with no compatible base layer on the software path | throws `AetherEngineError.dolbyVisionUnplayableOnSoftwarePath` | `.error` |
| An HLS playlist handed to the raw live path by a custom reader | throws `AetherEngineError.hlsPlaylistOnRawLivePath` | `.error` |
| The session died after the load returned (source loss, a reload that never became ready, a track switch that failed) | already returned | `.error(message)` only |
| A live session the engine cannot revive | already returned | no `.error`; `liveSourceReset` fires instead |

**`CancellationError` is not a playback failure.** It is what a superseded load throws at its first checkpoint, so every channel zap, every next-episode call and every `stop()` during a load produces one. A host that retries, falls back to a second engine, or shows an error on "load threw" reacts to its own navigation unless it lets `CancellationError` through untouched.

The message inside `.error` is worth logging verbatim, and it comes from two different places. Some are the engine's own sentence and name the cause rather than the symptom (`"AVFoundation built no track for it within 45s and the source's carriage could not be identified"`, `"Live source unavailable"`, the Dolby Vision hardware refusal); a host timeout that fires first replaces that sentence with its own. The rest are forwarded from the failure underneath, and on the native paths that is `AVPlayerItem.error.localizedDescription` verbatim, which AVFoundation localizes into the device language and whose `NSError` domain and code reach the host only as whatever the localized text happens to embed.

So the string is a payload, not a key, and `$errorInfo` is the key. It publishes a `PlaybackErrorInfo` beside the state: a `PlaybackErrorKind` naming what failed in a form that survives a locale and a release, plus the underlying `NSError` domain and code wherever a Foundation / AVFoundation failure is involved. A non-nil `underlyingDomain` also marks the messages whose text the OS has localized.

Two kinds carry a number a host will want to read, and both mean the same thing happened: the origin answered the source request with an HTTP status instead of media, and `underlyingCode` is that status. `.sourceRefused` is the origin's verdict on the resource or on itself (a 401/403 refusal, which on a connection-capped IPTV panel most often means "the slot is still held", a 404, a 5xx). `.sourceRateLimited` is the same answer in the rate-limit shapes (429/503/509), split off because the recovery differs: the source is being metered, not lost, so the same request is expected to work later and a handoff to a second player meets the same meter (AE#377). Both are distinct from `.sourceOpenFailed`, which is what a corrupt or unreadable source produces; before `.sourceRefused` existed a refusal and a corrupt file arrived alike as "Invalid data found when processing input".

```swift
player.$state
    .sink { state in
        guard case .error = state, let info = player.errorInfo else { return }
        analytics.record(failure: info.kind.rawValue,          // stable token, carries no origin
                         domain: info.underlyingDomain,
                         code: info.underlyingCode,
                         route: player.videoRoute.rawValue,
                         checkpoint: player.startupProgress?.checkpoint.rawValue)
        log(info.message)                                      // for a human, not for a bucket
    }
```

It is assigned before `state`, so a `$state` sink reads this failure's own info rather than the previous one's, and it is cleared by the state's move away from `.error`, so the two cannot drift. Substring rules over the message instead bucket every non-English device into "other".

### `.ended` is terminal

`.ended` means the source played to completion, on any backend. It is not a pause at the last frame:

- `seek(to:)` is rejected with `SeekEvent.Rejection.noActiveSession`
- `play()` and `togglePlayPause()` do not revive the session

To replay, call `load(...)` again. The engine keeps `.ended` terminal deliberately: a play press racing a host's end card must not silently restart a finished session (#63/#164). A VOD **parked at its final frame** without having ended (scrubbed there, paused there) is the other case and does resume: `play()` rewinds to the start first.

The clock stops with it, on both backends: `clock.currentTime` and `clock.sourceTime` settle on the last sample and stay there, so a progress bar bound to them holds at the end instead of walking past `duration`. Through 6.28.0 the software path was the exception: its master clock kept its rate past end of media, so a session left standing published a position that grew without bound (20.13 s on a 12.0 s source after 20 s, against 11.97 s from a native session on the same file). A host reading the clock after `.ended` on one of those builds is reading that, not a drifting session (AE#374).

### Live: the retune request

```swift
player.liveSourceReset            // PassthroughSubject<Void, Never>; subscribe per session
```

Live's counterpart to a terminal `.error`, and a host that plays live has to subscribe. It fires where the session cannot be revived from inside the engine and only a new `load` can: a source restarted from byte 0 (a transcode respawn), a playlist still frozen after the stall ladder's last reload rung (#65), an in-engine reopen transport whose budget is spent (#199). Production is halted before it fires.

Answering it: negotiate a fresh URL and `load` again, or, where the URL is fixed (an IPTV channel), load the same one again. Guard the answer with one retune in flight, a minimum spacing and a bounded count per session, then surface the exhausted case the way a terminal `.error` would be surfaced, because a ladder that ends on a silent `return` leaves the same dead channel behind a counter.

The same-URL answer is the cheap one rather than a no-op: the #168 carriage verdict (a master advertising HEVC while delivering MPEG-TS) is remembered per exact absolute URL for six hours, 32 entries, so the retune routes straight onto the live ingest instead of re-paying the doomed native mount and its watchdog grace. A URL carrying a rotated per-session token misses that memory and re-pays the one-time discovery per retune, which is worth knowing where a first-frame budget is measured against the retune as well.

Where the token rotates, the key the memory cannot have is one the host does have: the channel. `$videoRoute` publishes the reroute as it happens (`.remoteBypass` becomes `.loopback`), so a host can record that verdict against its own channel id and open the channel's next session on the ingest directly, either with `nativeRemoteHLS: false` (an `m3u8` on the raw live path is routed onto the ingest reader from 6.24.0, at the cost of one failed open) or by handing `HLSLiveIngestReader` to `.custom(_:formatHint: "mpegts")` itself, which costs nothing at all. Either skips the native mount and up to 4 s of carriage-watchdog grace per retune, whatever the URL looks like that time.

Left unsubscribed it costs a channel that stops while the engine still reports a session, which from the outside is indistinguishable from a slow one. The guard, written out: [`Examples/LiveHost/LiveChannelHost.swift`](../Examples/LiveHost/LiveChannelHost.swift).

### The system asks for captions

```swift
player.systemCaptionRequest       // PassthroughSubject<SystemCaptionRequest, Never>; subscribe per session
```

iOS 26's Automatic Subtitles (show when muted, on skip back, on a language mismatch) turn captions on with no read API behind them, so the selection is the only observable ask. The engine deselects its own rendition, because one rendered in fullscreen draws a caption box over the host's overlay, and forwards the request with the language it named. A host that wants the behaviour answers by selecting its own matching track.

### The audio tap ends with its session

`installAudioTap()` returns an `AsyncStream<AudioTapBuffer>` bound to the session it was installed against. It finishes on `load()`, on `stop()`, and on a **session-preserving reload**: an audio-track switch, a subtitle-track switch, a disc-title switch, `reloadAtCurrentPosition()`. Re-install on stream end to follow the new session (#356). This is deliberate rather than a gap: each install gets a fresh monotonic filter, so the new session's timeline starts clean instead of stitched across a reload that resumes slightly behind the old position.

Read `audioTapHasDeliverySource` synchronously after installing: false means the stream will finish without yielding (no session, a video-only source, a backend with no tap path), which is the moment to fail loudly rather than await an empty stream.

### Super resolution is an answer, not a promise

`LoadOptions.superResolution = .automatic` asks; `$superResolutionStatus` answers. `on` is published when a session's first frame has been scaled, not when the session starts, so a processor that refuses its first frame never says `on`; after that the answer changes from `on` to `off`, or to a new `on` when a live source changes size, when a session that was slow steps down a factor, or when a factor that was slow by the GPU's figure alone is tried again after its cool-off (which can follow an `off` with `slow`), each time when the new session scales its first frame. Every other `off` is for the rest of the session. The stage runs solely on `VideoRoute.software`, where decoded frames pass through the engine between the decoder and the display queue; on `loopback` and `remoteBypass` AVPlayer decodes and draws and the status is `off` with `native-route`. On the software route every decision is a runtime answer: `VTLowLatencySuperResolutionScalerConfiguration.isSupported`, `supportedScaleFactors(frameWidth:frameHeight:)` for the source's exact size, and the display's pixel size. The largest offered factor whose output fits the display is taken; a picture that already fills the display gets nothing.

Two processor families are tried, in order. VideoToolbox's low-latency scaler comes first. MetalFX's spatial scaler (`MTLFXSpatialScaler`) is the fallback, used when the first is absent, when the first has no session for the picture (it lists no factor for the size, its factors overshoot the display or do not fit the memory left, or it does not take the pixel format: each family is asked about each picture size, in order), when its session fails to start, or when it refused the session's first frame at every offer and every factor; in that last case the fallback takes over in the same session and the refusal is remembered for the process, so later loads start on the fallback directly. What a refusal covers: the whole family while the family has never scaled a frame in this process and its processor did not name the resolution (`VTFrameProcessorError.unsupportedResolution`), and that picture size alone otherwise, so a family that scales SD and turns down a larger picture keeps SD. (The Apple TV 4K's A12 is a box of the first kind: it advertises the VideoToolbox scaler and refuses every frame with a generic error, so one refused start-up an app session is all it pays.) When the family that refused was the only one listing the size, the status is `unusable`. The fallback has no runtime query for factors, so its envelope is stated in `SuperResolutionPolicy.spatialScalerFactors`: 1.5 and 2 for a source up to 1280x720 whose output is at most 1920x1080, so SD takes 2x, 720p takes 1.5x and 1080 lines and above get nothing. It takes 8-bit 4:2:0 frames, converts to R'G'B' with the frame's own matrix (ITU-R 601 to 576 lines and 709 above when the frame names none), scales on the GPU and writes 4:2:0 back in the source's pixel format, with the source's attachments and nothing added: a picture whose stream declared no colour stays untagged when scaled, exactly as it is when the stage passes it through, so one session is never described two ways. Its tvOS floor is 27.1 (the SDK's declaration); below that it answers unavailable. `SuperResolutionStatus.backend` names the family for a host's log; it is an API name, not words for a screen.

Two things hold whichever family is scaling. A picture whose transfer function attachment is PQ or HLG is never scaled: the status is `off` with `pixfmt` and a `detail` that says HDR. And a frame the GPU refuses because the app is in the background (Metal's `notPermitted`; Picture in Picture keeps the software route decoding there) passes through unscaled and is not counted: it is not slow, not an error, and on a session's first frame not a refusal, so it can never mark a family `unusable`.

It turns itself off, logging `[SuperRes] off reason=...`, when it cannot keep up: for the rest of the session, except after a slow verdict that rests on the GPU's figure alone, which is tried again (below). A frame has two figures: what it cost the processor, and what it cost the decode thread. The MetalFX family takes a frame without being waited for: the decode thread encodes the frame, commits it to the GPU and goes back to decoding, so its figure is that hand-over (plus any wait, below) and the processor's figure is the GPU's own time on the frame. The VideoToolbox family is waited for inside the call, so for it the two are one figure, and both rules read it. What is judged is whether the box keeps up, not how long its slowest frames took (the frame period is 59.94 fps assumed until two timestamps have shown the stream's own cadence). Slow, by the processor: the frames that cost it more than six tenths of the frame period have outnumbered the frames inside that line for long enough, which is its median over the line (10.0 ms at 59.94) and staying there; the other four tenths are the deinterlacer's and the compositor's, which draw on the same GPU. It is kept as a running tally, not as a count over a stretch of frames: a frame over the line adds one, a frame inside it takes one off, never below nothing, and the session is slow when the tally passes 180 (three seconds' worth of frames at 59.94). So that a box over the line on nearly every frame is not left that long, a second tally in which a frame inside the line takes two off passes 90 when more than two frames in three are over the line: every frame over it is slow on the 91st frame after the warm-up (1.5 s), seven in eight after about 2.4 s. Two frames in five over the line, in any order, never add up, where a count over the last thirty frames (the rule for a few hours on 2026-11-10) took them for more than half within seconds. Slow, by the decode thread: the last 30 processed frames kept it, between them, for more than half the frame period each (250 ms in all at 59.94), which is what frames stacking up in flight look like from the thread. Slow, by refused buffers: more than 6 of the last 120 processed frames were refused a destination buffer and went out unscaled. Slow, by delivery: over seconds of steady playback in which the display queue never filled, the frames that came up short, less the frames made up since, have added up. A second is short when more than a fiftieth fewer frames were decoded than the stream has, and more than one frame fewer (one frame under is never short at any frame rate: 23 of 24 and 29 of 30 are jitter, as 59 of 60 is). It is kept as a tally, like the processor's: a short second adds what it was short of, a second that delivered more than the stream has pays back its surplus, and the session is slow when the short seconds counted, the worst of them left out, are short by more than a tenth of a second of picture between them. That is two seconds each under nine tenths of the stream's frames (the whole rule until 2026-11-10 evening), or a smaller shortfall that adds up: 57 of 60 a second is slow on the fourth second, 58 on the fifth, 40 and 56 turn about on the third, and 57 and 59 turn about on the seventh. A second that kept pace does not start the count again (for some hours on 2026-11-10 it did, and a picture that lost two frames a second for good between seconds that kept pace was never stopped); only a second in which the queue filled does, and one that is not judged. One bad second alone is never a verdict. The host's 1 Hz sampler reports each second (`SuperResolutionStage.notePlaybackSecond`: the `enq=+N` and `dclk` of `[SWDiag]`, and whether `SampleBufferRenderer.isReadyForMoreMediaData` answered no at any time in it); the stage counts a second only when one session scaled through all of it past its warm-up, the renderer was not flushed, the clock moved by 0.9 to 1.1 s, and frames were offered to that session both in it and in the second before it. So a channel's first seconds, a pause, a rebuffer, a seek and another playback speed are never judged; neither is a second in which no picture was decoded while the clock ran (sound playing on with the app in the background, a keyframe awaited after a seek, a break in a channel's picture), nor the second in which the picture comes back; and a second in which the queue filled is never behind however few frames it delivered, because the feed loops stop reading while it is full. The verdict is carried out from the decode side by the next frame the session settles, and waits one second for it at most: the next second reported either reaches it again or takes it back, and a flush of the renderer takes it back at once, so a verdict never outlives a gap or a seek. This is where a GPU shared with the deinterlacer shows when the stage itself never held the decode thread. A spike is none of these: one frame in ten at three times the median leaves the session on, because the frames in flight and the display queue absorb it (a p95 held to half a period, the rule until 2026-11-10, turned off a television that was dropping nothing). The first 30 frames are warm-up: they never trip anything and are not counted, so the first frame judged is the thirty-first (a `[SuperRes] warm-up over` line says what they cost), and a box whose GPU is behind is judged slow by the decode thread's rule inside half a second of them (a frame that keeps the thread 12 ms of its N.7 is slow on the twenty-first), one that is over its line on every frame with the thread left free on the ninety-first. A session judged slow is first replaced, once per picture size, by a session at the next factor down where one is offered (2x to 1.5x for SD; the line is `[SuperRes] slow at 2x: ...; stepping down to 1.5x`): the status goes from `on` at the first factor to `on` at the second with no `off` between, frames pass through at source size while the new session starts, and the new session gets its own warm-up and window. Slow there too, or with no lower factor on offer, hands the picture to the next family that lists its size (`[SuperRes] slow at 1.5x: ...; falling back to backend=...`), which starts from its own largest factor with its own warm-up, window and one step; the family that was slow is not asked about that picture size again in the session; one slow verdict is not remembered beyond it (what is, is a factor slow on every try, below). With no family left it is `off` with `slow`. A slow verdict that rests on the processor's figure alone is not the end of the factor it was reached at. That figure is the time between the GPU starting and finishing the frame's commands, so it includes whatever else the GPU did in between: a second picture decoding beside the first or a menu drawn over the video raises every frame's figure together for as long as it lasts, with the decode thread never kept waiting and every frame delivered. So when the verdict is the processor's tally and nothing else (the processor's figure measured apart from the decode thread's, which is the MetalFX family; no delivery verdict standing; no frame in the window refused a buffer: `SuperResolutionPolicy.slowIsTheProcessorsAlone`), the session steps down, hands over or goes off exactly as above, and the factor it left is tried again after a cool-off of 30 s, then 60 s, then 120 s (`slowRetryCoolOffSeconds`), counted from the last such verdict at that picture size: the session scaling below it is ended, frames pass through while the new one starts, and it is judged afresh with its own warm-up (`[SuperRes] retry: 2x again after 30s at 1.5x (retry 1 of 3; it was slow by the GPU's figure alone: overLine=91/91 p50=13.0ms line=10.0ms) ...`; after an `off` the status goes back to `on`). Slow again after the third retry, the factor is given up for the session (`...; slow on each of its 4 tries, 2x is given up for this session and not started again for 60 min`), so a box that is over its line every time ends where it ended before, three and a half minutes and four short trials later. A factor given up that way is remembered for the process (`SuperResolutionRefusalMemory.rememberSlow`), per family, picture size and factor: later sessions do not start it for that size for an hour, twice as long each time the same factor is found slow on every try again, and a day at most (`SuperResolutionPolicy.slowRememberedSeconds`), so the next tune of the channel does not pay the four trials again. The hour is counted on a clock that runs while the box sleeps (`SuperResolutionStage.sleepCountingSeconds`, `CLOCK_MONOTONIC_RAW`), not on the uptime the cool-offs are counted on: an Apple TV asleep for the night wakes with it spent. It starts at the next factor down where there is one; where there is none the status is `off` with `slow` on the first frame, with no session started and a `detail` that says so (`[SuperRes] off reason=slow src=1280x720 factors=[1.5] ... backend=MTLFXSpatialScaler: slow on every try at 1.5x earlier this app session; not started again for 52 min`), and the session's `backends:` line reads `MTLFXSpatialScaler=available(slow at 1280x720 1.5x for 52 min more)`. It runs out because it is a measurement and not a refusal; a spell that passed, a session left before its retries were used, and a slow verdict of any other kind are not remembered at all. A verdict counts toward giving a factor up only when it came within 35 s of the warm-up of its try (`SuperResolutionPolicy.slowVerdictCountsWithinSeconds`; a try is the session that came on for the picture size or the one a retry started, with the step down or hand-over it leads to timed from the same warm-up): a box over its line for good is slow within seconds of every try, and a spell whenever it comes. A later verdict is taken for a spell (`...; 98s into this try, so taken for a spell and not counted against 2x`): it is answered with the first cool-off, counts for nothing, and forgives what was counted before it, so spells at random times never give a factor up and are never remembered. A retry does not begin until the display has gone five seconds without dropping a frame. What is tried again is the factor that was slow, never a larger one. Every other verdict is as final as it was, and ends a retry that was waiting: slow by the decode thread, by refused buffers or by delivery (`...; 2x is not tried again (this verdict is not the GPU's figure alone)`), a stall, display drops, a timeout, an error, thermal, memory; a new picture size starts from the top with nothing waiting. A processor that is waited for (the VideoToolbox family) has one figure, which is the decode thread's own time, and is not tried again. Stall: one frame that kept the decode thread longer than four frame periods (a frame the GPU took that long over while the thread went on decoding is one slow frame). Display drops: the display layer's own dropped-frame counter grew by 6 or more in two consecutive seconds. Also on a processor error, a 250 ms processing timeout, a thermal state of serious or critical (at start or on change), and `shedMemory()`. Every exit hands the frames in hand to the renderer, scaled if the processor finished them and as they came if not, so the picture changes size once and playback continues; nothing here can fail a load or blank the screen.

While the MetalFX family is scaling, the stage holds at most two frames (`SuperResolutionPolicy.maxFramesInFlight`) that the GPU is finishing, and hands them to the renderer in the decoder's order, each with its own timestamp, from a later decoder callback: a scaled frame reaches the display queue up to two frames (one deinterlaced packet) after it was decoded, well ahead of its presentation time. A third frame waits for the oldest, and that wait is the decode thread's time on the books; a session's first frame is always waited for, because its answer is what says whether the processor works on this box. A seek drops what is in flight (the stage follows the renderer's flush generation, and the renderer refuses a held frame decoded before its last flush), the end of media hands it over before the renderer's own reorder buffer is drained, and teardown drops it. A frame whose buffer is on loan from another pool for the length of the decoder's callback only (`SuperResolutionStage.markBorrowed`; the software decoder marks the deinterlacer's own buffer when its copy into the decoder's pool failed) is waited for inside the call. The summary in the `[SuperRes]` lines reads `n=.. p50=.. p95=.. max=.. thread p50=.. p95=.. max=..`: the processor's figures first, then the decode thread's (absent for a family that is waited for), and `line=..ms thread=..ms` after it are the processor's line and the decode thread's budget for the stream's frame period; a slow verdict says which rule it was (`overLine=91/91 p50=.. line=..`: so many of so many frames over the line, counted since the tally that reached the verdict last stood at nothing, `threadHeld=..ms in .. frames allowed=..ms in 30`, `noDestination=7/120`, `delivered=48/60,50/60 (frames a second, with the display queue never full)`), the line that reports a session's figures two seconds in (and again twenty seconds in and every five minutes) reads `keeping up: n=120 ...`, or `over its line so far: overLine=77/88 lead=55 (slow past 90) n=120 ...` when a tally is more than half way to its limit or more than half of the window's frames were over the line, and either ends its figures with `over=36/90 run=1 leadMax=1/180,1/90`: so many of the window's frames (the last 120) over the processor's line, the longest run of frames over it since the last such line, and the highest each tally stood since then against its limit (reported so that a session that stays on shows how near it came; no rule reads them), a `[SuperRes] delivery: 60/60 frames in the first steady second, clock +1.00s, display queue filled` line says once a session what the delivery rule goes by, and a `[SuperRes] behind: delivered=57/60 this second with the display queue never full (2 short seconds counted, 2.9 frames behind with the worst left out, slow past 6.0)` line marks a short second that was not yet a verdict (a lone second writes one only when it is short by more than a tenth of a second of picture; a second that kept pace writes none); the 1 Hz `[SWDiag]` fragment reads `sr=on(2x 704x480 p50=.. p95=.. thread95=.. over=48/120 run=1 leadMax=1/180,1/90 MTLFXSpatialScaler)`, with the run and the leads those of the second the host's sampler last closed; while a factor is waiting to be tried again it says so and in how long, `sr=on(1.5x ... retry=2x in 24s MTLFXSpatialScaler)` or `sr=off(slow retry=1.5x in 24s)`, and the line that reported the verdict ends `; 2x is tried again in 30s (retry 1 of 3)`. A session's first lines carry the answers behind the decisions: `[SuperRes] capability: <family> ...` after the `backends:` line (for the VideoToolbox scaler its smallest and largest source and, from tvOS 27, each scale factor with the largest side and pixel count it takes; for MetalFX the GPU and its recommended working set), and `[SuperRes] memory: pools=..MB working=..MB available=..MB ...` before each `planned` line. What a report from a box that has not been measured should show, and what was decided for such a box and what was left alone, is in [super-resolution-boxes.md](super-resolution-boxes.md).

### What must be set before `load()`

| Set before the load | Why |
| --- | --- |
| `ownsVideoNowPlayingSession` | read when the native host is created; a host preserved across a native to native reload keeps what it was created with |
| `LoadOptions.preferredAudioLanguages` | the picked audio track is muxed at the first frame; a later `selectAudioTrack` costs a reload |
| `LoadOptions.prepareNativeSubtitles`, `externalSubtitles` | the native renditions are declared in the init segment |
| `LoadOptions.panelIsInHDRMode`, `matchContentEnabled` | the display-criteria handshake runs synchronously inside `load` |
| `pictureInPictureActive` | governs the background teardown decision at the moment it happens |

### Isolation, and what runs off the main actor

`AetherEngine` is `@MainActor`. Every method and property in this reference is main-actor isolated unless it says otherwise, so a host drives it from the main actor and gets its published values there too.

Four exceptions, and each is an exception for a reason:

- **`AetherEngine.probe(...)` and `probeDetectingAtmos(...)` are `nonisolated` and synchronous**, and they open the source: a HEAD plus an initial range on a network URL, a real decode pass for the Atmos variant. Call them from a detached task or a background queue. On the main actor they block it for as long as the origin takes, which on a slow one is seconds.
- **`presentationAxisMap` is `nonisolated`**, precisely so a compositor pairing samples off the main actor can convert without hopping.
- **The two frame-time observers are `@Sendable` and are called on the pipeline's own threads**: the producer pump for `NativeVideoFrameTimeObserver` (in decode order), the renderer for `SoftwareVideoFrameTimeObserver` (in presentation order). They must not block and must not assume the main actor.
- **`EngineLog.handler` fires from whatever thread emitted the line** (demuxer, producer, local server, audio bridge). Serialize onto your own queue before writing anywhere.

`player.clock` is a separate `@MainActor ObservableObject` on purpose: its ~10 Hz ticks would otherwise fire `objectWillChange` on the engine and re-render every view observing it, which on tvOS rebuilds open `Menu` dropdowns mid-interaction. Time-driven UI observes `clock`, everything else observes the engine. `diagnostics` is split out for the same reason at 1 Hz.

`FrameExtractor` is an `actor`, so its `thumbnail` / `snapshot` / `prewarm` / `shutdown` are `await`ed from anywhere. The audio tap's `AsyncStream` is likewise consumed from any task; only `installAudioTap()` itself is main-actor.

### One FFmpeg, and it has to be the engine's

AetherEngine calls `avcodec_*`, `avformat_*`, `avutil_*` and `swr_*` as ordinary external symbols. Which binary serves them is decided by the host executable's link, not by the package graph, so a second FFmpeg anywhere in the app can take the calls. Two shapes do it, and neither announces itself:

- **A static FFmpeg pulled in with `-force_load`.** Its symbols become ordinary definitions inside the executable, and a definition in a `.o` beats a dylib for every other object in the same link.
- **A dependency that exports the same symbols.** libVLC is the common one, and it is a reasonable thing to have beside AetherEngine, since the fallback ladder the API is built around invites exactly that pairing. CocoaPods sorts a pod ahead of a vendored framework, so libVLC's libavcodec wins by default.

The engine then runs against headers it was never compiled against: struct layouts, codec ids and the encoder set are all whatever the other build decided. Symptoms do not look like a linking problem. They look like a defect in the engine, and specifically like a defect in whatever the other build happens to be missing.

Every session says which FFmpeg answered, once, at `init`:

```
[FFmpeg] libavcodec 62.28.102, libavformat 62.6.100, libavutil 60.13.100, libswresample 6.0.100
```

and when a major does not match the headers the engine compiled against, that line becomes an `ERROR:` naming the mismatch, the likely cause and the two commands that show it:

```
$ nm -m <executable> | grep _avcodec_find_encoder     # which binary wins
(__TEXT,__text) external _avcodec_find_encoder        #   a definition in the executable itself
(undefined) external _avcodec_find_encoder (from MobileVLCKit)   #   or someone else's dylib

$ otool -L <executable>                               # and in what order
```

The fix is the host's, because nothing inside a library can reach it: link AetherEngine's frameworks ahead of the other FFmpeg, or drop the second copy. The majors the engine expects are the ones FFmpegBuild's headers declare for the pinned version; the line above prints both sides, so there is nothing to look up.

This is not hypothetical. AE#396 was reported as an audio-bridge defect, reproduced on five fixtures and two devices, and was a second FFmpeg one major behind: the engine's only trace was `flac bridge encoder absent from this FFmpeg build`, a true sentence about a build that was not the engine's. That line now names the libavcodec that answered.

## Constructing and binding

```swift
let player = try AetherEngine()
```

| Symbol | What it is |
| --- | --- |
| `AetherEngine()` | `public init() throws`, `@MainActor`, an `ObservableObject`. One engine per playback surface. The audio-session category is declared off-main and never activated here, because AVKit activates per playback and that is what lets tvOS negotiate the HDMI route (#24). |
| `AetherPlayerSurface(engine:)` | SwiftUI view. Drop it in the tree; it mounts and binds an `AetherPlayerView` for you. |
| `AetherPlayerView` | UIKit / AppKit view (`PlatformBaseView` is `UIView` or `NSView`). Hosts the engine's layer. |
| `bind(view:)` | Attach a view. The engine swaps the hosted `CALayer` per session (`AVPlayerLayer` or `AVSampleBufferDisplayLayer`), so a bound host needs no per-route branch. |
| `unbind(view:)` | Detach. The engine holds the view weakly, so this is for hosts that reuse one engine across surfaces. |

## Loading

```swift
try await player.load(url: url)
try await player.load(url: url, startPosition: 347.5, options: LoadOptions(...))
try await player.load(source: .custom(reader, formatHint: "matroska"), options: ...)
try await player.reloadAtCurrentPosition()
```

| Symbol | Contract |
| --- | --- |
| `load(url:startPosition:options:audioSourceStreamIndex:discTitleID:)` | `async throws -> SourceProbe?`. Discardable. Tears down any running session first. |
| `load(source:startPosition:options:audioSourceStreamIndex:discTitleID:)` | Same, for `MediaSource.url` or `.custom(IOReader, formatHint:)`. A custom source whose initial probe fails throws, since it cannot be reopened by URL. |
| `reloadAtCurrentPosition()` | `async throws`. Background reopen at the current position, preserving options. Session-preserving: it finishes an installed audio tap and keeps the native host where it can. |
| `stop(resetDisplayCriteria:finalTeardown:)` | Ends the session, `state` becomes `.idle`, `startupProgress` becomes nil. `resetDisplayCriteria: false` keeps the panel in its current mode across an item handoff. |
| `AetherEngine.probe(url:options:)` / `probe(source:options:)` | `nonisolated static throws -> SourceProbe`. Demux-only metadata read, no decoders, no session. `options` is read for `httpHeaders` only. For a custom reader the caller keeps ownership, `close()` is not called, and the cursor is left unspecified. |
| `AetherEngine.probeDetectingAtmos(url:options:atmosDetection:)` | `probe` plus a bounded decode pass that authoritatively resolves E-AC-3 JOC for an Atmos badge. Strictly more expensive; never on the playback-start path. Decode-side failures degrade to "not confirmed" rather than throwing. |
| `AetherEngine.externalSubtitleTrackIDBase` | `100_000`. Synthetic ids of external subtitle tracks start here. |

`IOReader` is the custom-source protocol: `read`, `seek`, `close` are required; `cancel()`, `makeIndependentReader()` and `discImageProbeEnabled` have defaults that unlock teardown-unblocking, embedded subtitles plus scrub stills, and ISO/UDF probing respectively. Full contract in [formats.md](formats.md).

## Transport

| Symbol | Notes |
| --- | --- |
| `play()` | Rewinds first when parked at the final frame of a VOD; a no-op on `.ended`. |
| `pause()`, `togglePlayPause()` | |
| `seek(to:)` | `async`. Source-axis seconds. Rejected when idle, errored, ended, or live without a DVR window. |
| `seek(toSourceTime:)` | Deprecated alias for `seek(to:)`. The clock is unified onto source PTS, so the two are the same call. |
| `setRate(_:)` | Clamped to `maxSupportedRate`. |
| `lastRequestedRate` | The rate `setRate(_:)` last accepted, after clamping both ends to `0...maxSupportedRate`, so "asked for 4" and "playing at 2" can be told apart. 1 until the first call. Only `setRate(_:)` writes it: a load, `pause()` and `play()` leave it alone, so it is the last request, not a reading of the transport. |
| `maxSupportedRate` | 2.0 for video, 3.0 audio-only. Query after load; returns 2.0 while idle. Size a speed picker against it. |
| `volume` | 0.0 to 1.0. A write before a session exists is remembered and applied at load. |
| `selectTitle(id:)`, `selectChapter(id:)` | Disc titles and chapters. |

## Time

Time lives on `player.clock`, a separate `ObservableObject`, so ~10 Hz ticks never fire `objectWillChange` on the engine.

| Symbol | Axis |
| --- | --- |
| `clock.$currentTime` | playback clock, the scrubber axis |
| `clock.$sourceTime` | source PTS of the displayed frame; render subtitle overlays against this |
| `clock.$progress` | `currentTime / duration` |
| `clock.$bufferedPosition` | source-axis position buffered ahead |
| `clock.$liveEdgeTime`, `clock.$seekableLiveRange`, `clock.$behindLiveSeconds`, `clock.$isAtLiveEdge` | live-window surfaces |
| `player.currentTime`, `sourceTime`, `progress`, `bufferedPosition`, `liveEdgeTime`, `seekableLiveRange`, `behindLiveSeconds`, `isAtLiveEdge` | non-published mirrors of the same values for one-shot reads |
| `$duration` | seconds; a `LoadOptions.declaredDurationSeconds` outranks the container's |

## What the session is doing

| Symbol | Reading |
| --- | --- |
| `$state` | `.idle`, `.loading`, `.playing`, `.paused`, `.seeking`, `.ended`, `.error(String)`. |
| `$errorInfo` | `PlaybackErrorInfo?`, the machine-readable half of `.error`: a `PlaybackErrorKind` token, plus the underlying `NSError` domain and code where one is involved. Non-nil exactly while `state` is `.error`, assigned before it. Classify on this, never on the message. |
| `lastNativeEndFailure` | `(domain: String, code: Int)?`, the error of the last `failedToPlayToEndTime` on the native host for this load, reset by `load`. AVPlayer can fire that notification with no `item.error`, so read this beside `errorInfo` when you must name one code. |
| `$playbackPhase` | The derived one-source-of-truth status: adds `.rebuffering` and `.stalled(reconnecting:)`. Prefer it over stitching `state` + `isBuffering` + `isSeeking`, and over matching log text. Precedence, highest first: `error > ended > idle > loading > stalled > seeking > rebuffering > playing/paused` - a source that stopped delivering stays visible while a seek is in flight, because no seek can land over it and `isSeeking` / `seekEvents` still carry the seek (#410). `.stalled(reconnecting: true)` is a reader that is retrying, `false` a reader whose ladder is spent and whose recovery has passed to the producer's reopen; both mean the source is down. `.rebuffering` is published on the AVPlayer-backed paths: the native loopback session, direct remote HLS, and the bare-AVPlayer audio host (a starved progressive stream, once the item has played), where `.stalled` cannot occur because there is no reader. The FFmpeg audio host has no AVPlayer to wait, so a starving source reads as `.stalled` there instead. The software video host publishes `.rebuffering` for its OWN clock holds (the post-seek and start-position prerolls, the VOD audio-lead exhaustion, the live-edge underrun) once a hold has lasted `SWRebufferPublication.thresholdSeconds` (1.0 s) without a break; the level clears the instant the clock runs again, a shorter hold is never published, a viewer pause reads `.paused`, and a clock that stops with no hold in force is not buffering: after 3 s it raises the level `$softwareClockWedgeSuspected` (review 2026-11-07, E-1 and E-6; verified the same day: a level, not a failure, because a system audio interruption stops the synchronizer the same way and the engine resumes from that itself; a host reads the level as evidence for its own frozen-picture rule). |
| `$isBuffering`, `$isSeeking`, `$seekTarget` | The raw axes `playbackPhase` folds. |
| `seekEvents` | `AnyPublisher<SeekEvent, Never>`: `.began`, `.landed(renderedTime:)`, `.stalled`, `.superseded`, `.rejected(SeekEvent.Rejection)`, each with its `target`, an `id` that spans the seek, and a `SeekEvent.Origin` (`.programmatic`, `.nativeScrub`, `.deferred`; a deferred seek is one the session could not take yet, which is where the engine publishes an optimistic `currentTime` for a position nothing has reached). Use it where the falling edge of `$isSeeking` matters: a level cannot say whether a seek landed, gave up, or was superseded, and a `.stalled` seek can still land later under the same id. |
| `$isSessionReady` | The session is ready in the AVFoundation sense. Not the edge a black cover comes off on. |
| `$hasFirstFrameReadyForDisplay` | The picture for **this** load is up. Latched for the load, cleared at the next `load()` / `stop()`. Audio-only sessions never arm it. On an external screen (`isExternalPlaybackActive`) the local layer never reaches readiness, so the item's readiness is the honest edge and the flag latches there (#315). |
| `$startupProgress` | `StartupProgress?` for a determinate loading bar. |
| `$videoRoute` | `VideoRoute`: which pipeline is actually serving, one of `.none`, `.remoteBypass`, `.loopback`, `.software`, `.audio`. `LoadOptions.nativeRemoteHLS` is only the request; the carriage watchdog, the remembered verdict and the HLS reroutes move a session between routes, mid-session too. Branch on this, above all for who draws subtitles. |
| `$videoFormat` | The format being presented: `.sdr`, `.hdr10`, `.hdr10Plus`, `.dolbyVision`, `.hlg`. |
| `$sourceVideoFormat` | The format the **source** carries, before any panel-driven mapping. The pair is what an honest badge needs: HDR content on an SDR panel differs between the two. |
| `panelPresentsHDR` | tvOS: `Bool?`, whether the engine treats the panel as presenting HDR for this video session, the same verdict that chose the playlist and `$videoFormat`. With Match Content off it is the box's fixed output format as the box has shown it, cleared to false when an HDR master offered there is refused. nil before the first video load and on other platforms. Read this to explain why a session reads SDR rather than sampling `UIScreen`: `potentialEDRHeadroom` is 1.00 on tvOS in every mode, and `currentEDRHeadroom` is 1.00 on an HDR output until HDR has been composited. Not `@Published`. |
| `$sourceDVProfile`, `$sourceVideoFrameRate`, `$sourceVideoBitrate` | Source detail for an info panel. |
| `$sourceVideoCodecName` | The source video codec in the libavcodec spelling ("hevc", "h264", "av1"), nil when the source carries no video. The probe-free remote-HLS bypass maps it back from the item's video sample type, so the field answers on every route rather than going quiet on one of them. Not the same question as `$activeVideoDecoder`: a codec has several decoders, and which one runs depends on the hardware. |
| `$sourceContainerFormat` | The container libavformat opened ("matroska,webm", "mpegts"), nil on the remote-HLS bypass, where AVFoundation opens the source and there is no libav context to ask. This is the container that ARRIVED, which on a remux or transcode session is not the one a host's library metadata describes. |
| `$activeVideoDecoder`, `$activeAudioDecoder` | The decoder names actually in use, for a stats overlay. This is the honest "what is decoding this" surface; `playbackBackend` is not. |
| `$metadata` | `MediaMetadata` parsed at load (title / artist / album / cover). |
| `$mediaChapters`, `$discChapters`, `$discTitles`, `$selectedDiscTitle` | Container chapters, and disc titles / chapters for DVD and Blu-ray ISO sources. |
| `$currentAVPlayer`, `$currentAVPlayerItem` | The live AVFoundation objects, re-emitted on every reload. Both nil on `.software`, which renders into its own layer. A host that only ever hands `currentAVPlayer` to an `AVPlayerViewController` gets audio over an empty video plane on that route (#298). |
| `AetherEngine.displayCapabilities` | `static DisplayCapabilities`: `supportsHDR`, `supportsDolbyVision`, `supportsHDR10`, `supportsHLG` for the current display. What a settings screen should read instead of guessing from the device model. |

`StartupProgress` carries `checkpoint`, `completed`, `total`, `fraction`, `stage` (a `StartupStage` naming the work in flight, for a label beside the bar), `generation`, `isComplete`. Every value is work some part of the load finished, never a timer and never an estimate, so a slow stretch holds and a skipped one jumps. The ladder, in order:

| `StartupCheckpoint` | Finished work |
| --- | --- |
| `.dispatched` | `load()` accepted the request; the previous session is torn down |
| `.sourceOpened` | the source is open and its first bytes arrived (connection, redirects, size probe) |
| `.containerOpened` | `avformat_open_input` returned: the container is identified |
| `.streamsProbed` | `avformat_find_stream_info` returned. On a slow origin the longest single stretch, and the one nothing else exposes |
| `.displayPrepared` | the display-criteria handshake settled, or the path had none |
| `.routed` | native, software, audio or remote-HLS bypass is chosen |
| `.sessionConstructed` | the backend host is built and holds its item |
| `.ready` | the session reports itself ready |
| `.presenting` | the first frame is on screen. The end of the ladder, deliberately not `.playing` |

`.dispatched` is the origin of the axis rather than progress along it, so a fresh sequence publishes `completed == 0` and `total` is eight. A path that legitimately skips work records the checkpoint it does reach and the ones behind it are credited by that alone, so nothing ever waits for a checkpoint its path will never emit. `generation` counts the startups a user waited through rather than teardowns, so an engine-initiated reroute continues the bar instead of resetting it. Sampling the furthest checkpoint at the moment a host gives up turns a failure counter into a map of where loads die.

## Audio tracks

| Symbol | Notes |
| --- | --- |
| `$audioTracks` | `[TrackInfo]`. Republished when `LoadOptions.confirmAtmos` confirms a track. |
| `$activeAudioTrackIndex` | The selected track's id. |
| `selectAudioTrack(index:)` | On a live software-path session with a DVR ring (forward-only live ingest included): in place, with no reload. The ring carries every soundtrack of the source, so the new track is decoded from just after the clock while the picture, the position and the rewind history stay as they are. Everywhere else: a session-preserving reload, roughly 0.5 to 1 s of black (a live reload rejoins the stream, so its position is not kept). `index` is `TrackInfo.id`. A no-op when out of range, already active, or on a forward-only custom source the ring does not cover, which cannot rebuild its pipeline: there a track change is a fresh `load` naming the stream. Every refusal is logged, so a picker that does nothing is explainable. |
| `installAudioTap()`, `removeAudioTap()`, `audioTapHasDeliverySource`, `AetherEngine.audioTapFormat` | Opt-in decoded PCM, mono Float32 48 kHz with source-PTS stamps, off the render path. See the contract above. |

### Speaker groups

| Member | Note |
|---|---|
| `speakerGroupMode` (`@Published`, `SpeakerGroupMode`) | The mode the host asked for, via `setSpeakerGroupMode` or `LoadOptions.speakerGroupMode`; reset by every `load`. |
| `setSpeakerGroupMode(_:)` | Plays only some speakers of the soundtrack. On the software path the decoder applies it from its next frame; on the native path a mode that changes the playing soundtrack reloads onto the software path at the current position (live rejoins the edge). Kept across the engine's own reopens. |
| `isRoutingSpeakerGroups` | Whether the soundtrack playing is being routed by the mode right now: false on `.standard`, on a stereo soundtrack, and on a route that cannot apply it (the AVPlayer bypass, IPT-only Dolby Vision). |
| `nightMode` (`@Published`, `Bool`) | Night Mode as the host asked for it, via `setNightMode` or `LoadOptions.nightMode`; reset by every `load`. |
| `setNightMode(_:)` | Softens loud passages (`NightModeCompressor`). On the software path the decoder applies it from its next frame; on the native path turning it on reloads onto the software path at the current position where the picture allows (not on the AVPlayer bypass). Kept across the engine's own reopens. |
| `isApplyingNightMode` | Whether Night Mode is being applied to the soundtrack playing right now: false when off and on a route that cannot apply it (the AVPlayer bypass, IPT-only Dolby Vision, a live companion audio stream). |

## Subtitles

| Symbol | Notes |
| --- | --- |
| `$subtitleTracks` | `[TrackInfo]`: embedded text, embedded bitmap, external files and a live channel's HLS renditions in one list. |
| `selectSubtitleTrack(index:)`, `clearSubtitle()` | Drives the host-overlay path, or AVPlayer's media selection on `.remoteBypass`. `clearSubtitle()` keeps `nativeSubtitleTracks` listed; only `load` / `stop` reset that. |
| `$subtitleCues` | `[SubtitleCue]`: `.text`, `.richText([SubtitleTextRun])`, or `.image(SubtitleImage)`, with an optional `SubtitleTextPlacement`. Cues carry raw source PTS. |
| `$isSubtitleActive`, `$isLoadingSubtitles` | State for a subtitle toggle: active is the selection, loading is a sidecar or side-demuxer pass in flight. |
| `$activeSubtitleTrackIndex` | The selected id, including one resolved by `preferredSubtitleLanguages`. |
| `$sidecarASSHeader` | The ASS header for the active sidecar, for hosts rendering authored styling. |
| `selectSecondarySubtitleTrack(index:)`, `selectSecondarySidecarSubtitle(url:httpHeaders:)`, `clearSecondarySubtitle()`, `$secondarySubtitleCues`, `$isSecondarySubtitleActive`, `$isLoadingSecondarySubtitles` | The independent second track (bilingual / language learning). |
| `addExternalSubtitleTrack(_:)`, `removeExternalSubtitleTrack(id:)` | Register or unregister an `ExternalSubtitleTrack` at runtime. Returns the `TrackInfo` it was listed as. Tracks added after load are overlay-only; declare them in `LoadOptions.externalSubtitles` to have them join the native renditions. |
| `selectSidecarSubtitle(url:httpHeaders:)` | One-shot sidecar decode without listing a track. Prefer `addExternalSubtitleTrack` + `selectSubtitleTrack`, which keeps the track listed and `activeSubtitleTrackIndex` populated. nil headers forward `LoadOptions.httpHeaders` (credential headers only when the sidecar shares the loaded URL's origin). |
| `$nativeSubtitleTracks`, `setNativeSubtitleSelected(track:)` | The WebVTT renditions declared by `prepareNativeSubtitles`, for PiP / AirPlay / external display. nil deselects. |
| `$nativeSubtitleDefaultOrdinal` | The rendition marked `DEFAULT=YES`, resolved from `nativeSubtitlePreferredLanguages`. A programmatic legible selection only renders if it is the default, so select **this** ordinal. |
| `$nativeSubtitleRenditionAvailable` | At least one cue exists for the native track. Gate the AVMediaSelection picker on it. |
| `$nativeSubtitleRenditionsServed` | Whether the served playlist is the master. A reload signal and a diagnostic, nothing more: whether a legible rendition reaches a wired external display is AVKit's business and is not observable from here. |
| `setNativeSubtitleRendering(_:)` | Hand subtitle drawing to AVKit while the video leaves the host's view hierarchy (PiP, AirPlay, wired external display) and take it back on return. No-op when the active subtitle has no native text equivalent (bitmap, or a track added after load). |
| `teletextPage`, `setTeletextPage(_:)` | The DVB teletext caption page, at load and while the channel plays. |

## Live and DVR

| Symbol | Notes |
| --- | --- |
| `$isLive` | Mirrors `LoadOptions.isLive` for the session. |
| `seekToLiveEdge()` | `async`. |
| `withdrawGrowingSource()` | Timeshift: the host no longer expects a `LoadOptions.growingSource` to grow (the recording's timer ended). The reader stops polling the frontier and the session drains the ring to the true end, then `.ended`. No-op on other sessions. |
| `liveSourceReset` | The retune contract above. |
| `liveScrubThumbnail(atSessionSeconds:maxWidth:)` | Cache-backed still on the live session axis. |
| `$playlistShiftSeconds` | Seconds the producer subtracted from source PTS. Published values already fold it back; exposed for hosts pairing their own samples against AVPlayer's raw clock. |
| `HLSLiveIngestReader(playlistURL:)`, `HLSLiveIngestReader(playlistURL:httpHeaders:)` | The ready-made `IOReader` for ingesting an upstream HLS playlist directly, with AES-128 clear-key and SSAI handling. The headers ride the playlist, every segment and every AES key, which is what a tokenized IPTV origin enforces per request. Unsupported shapes surface a typed `HLSIngestError`. |

### Where a live start's seconds go

On the loopback live path (a raw stream, or an HLS source the engine ingests itself) the join cost is
not probe or decode work, it is one withheld response. The engine serves AVPlayer a playlist of its own,
and AVPlayer starts a live session at the edge minus a holdback of `3 x TARGETDURATION`, the RFC 8216bis
floor that the served playlist advertises. So the first `/media.m3u8` is held until the window carries
that much content behind the edge: serving earlier puts AVPlayer's opening seek inside its own
stall-danger zone, where it restarts in a loop instead of playing (#189). An origin that hands over a
backlog satisfies it at I/O speed, and a strict-realtime origin pays it in wall clock. The native bypass
has no such gate, which is why a host measuring both sees it only on the paths that ingest.

Two things report it, and both are worth reading before a slow live start is treated as a decode
problem. `startupProgress` stalls at `sessionConstructed` for the whole wait, so the checkpoint at the
slow moment tells this apart from the demux probe (`streamsProbed`) and the display handshake
(`routed`). And the first serve logs the interval it held, the window it served, and the holdback it was
measured against, whether it waited or was satisfied immediately.

`LoadOptions.liveJoinProfile` is the lever. `.fastZap` collapses `TARGETDURATION` to the source keyframe
cadence and the holdback follows it down, so the win belongs to the source GOP rather than to the flag:
`TARGETDURATION` can never fall below `ceil(max EXTINF)`, and a long-GOP source therefore keeps most of
its runway under either profile.

## Picture, layers and PiP

| Symbol | Notes |
| --- | --- |
| `videoGravity` | Fill mode of whichever layer is mounted (`AVPlayerLayer` or the software display layer). Settable; this is the aspect-fit / aspect-fill control. |
| `nativePlayerLayer` | The engine's own `AVPlayerLayer`, for a host building `AVPictureInPictureController` around a layer rather than around `currentAVPlayer`. |
| `$softwarePiPSource` | `SoftwarePiPSource` for sample-buffer PiP on the software path: the display layer plus transport answers on the enqueued frames' axis. iOS only in practice; tvOS AVKit does not evaluate sample-buffer content sources (FB9751461). |
| `$softwareDisplaySize` | The rectangle the software path's picture presents at: coded size under the decoder's pixel aspect. Mirrored, not latched, so a mid-stream resolution change re-shapes it. nil on every other path. |
| `$superResolutionStatus` | `SuperResolutionStatus`, the answer to `LoadOptions.superResolution` for this session: `on` with the source size and factor once frames are being scaled, `off` with a reason token otherwise (`setting`, `native-route`, `unavailable`, `no-factor`, `fits-display`, `pixfmt`, `thermal`, then the self-disables `slow`, `stall`, `display-drops`, `timeout`, `error`, `memory`, `start-failed`, and `unusable` when every processor family on the device refused the session's first frame at every offer and every factor, which is remembered per family for the app session so later loads go straight to a family that works, or answer `unusable` without another model load when none does). `backend` names the processor family that is scaling, or was when the stage turned itself off. `detail` is empty except for `error`, `start-failed`, `no-iosurface` and `unusable`, where it names the error domain and code, the frame as offered (pixel format, size, IOSurface backing, planes, padding, attachments) and the formats and source attributes the configuration accepts. Published once per route so a host logs one answer per load; nil while nothing is loaded. While `on`, `$softwareDisplaySize` reports the scaled picture. |
| `sourceVideoWidth`, `sourceVideoHeight`, `sourceVideoPixelAspectRatio` | The source's CODED size and the multiplier that turns it into the presented one (`width * ratio`), read once from the probe. The ratio is 1 on square pixels and on a declared ratio the engine refuses (#290), never a guess; on the paths that draw, prefer what is on screen (`softwareDisplaySize`, `AVPlayerLayer.videoRect`) over recomputing it here. |
| `pictureInPictureActive` | Host-set. Keeps the pipeline and the loopback server alive across a background transition, and keeps the software path decoding video for the window. |
| `backgroundPlaybackEnabled`, `backgroundTeardownGraceSeconds` | Background audio policy; the grace window (15 s default) is what lets a paused session survive a quick app switch. |
| `presentationAxisMap` | `PresentationAxisMap`: `sourceSeconds(forItemSeconds:)`, `itemSeconds(forSourceSeconds:)`, `shiftSeconds(atItemSeconds:)`, `seams` (each a `PresentationAxisMap.Seam` of `itemSeconds` and `shiftSeconds`), `isEmpty`. Readable off the main actor. Cue times and `sourceTime` live on the source axis; `AVPlayerItem.currentTime()` lives on the item axis, and they differ by the producer shift. Returns nil rather than a guess where no axis is established. |
| `setNativeVideoFrameTimeObserver(_:)` | Takes a `NativeVideoFrameTimeObserver`, called per muxed frame on both axes (`NativeVideoFrameTime`: `source`, `item`, `segmentIndex`, `isKeyframe`, `epoch`). Called on the producer pump thread in **decode** order, so `source` is not monotonic under B-frames. `epoch` rises process-wide. |
| `setSoftwareVideoFrameTimeObserver(_:)`, `softwarePresentationTimebase` | The software-path equivalent, a `SoftwareVideoFrameTimeObserver` over `SoftwareVideoFrameTime` (`presentation`, `generation`), in ascending presentation order, on the same axis as the cues. `generation` moves on every renderer flush. |
| `FrameExtractor` | Off-playback stills: `thumbnail(at:maxWidth:)`, `snapshot(at:maxSize:)`, `prewarm()`, `shutdown()`, over a URL or an `IOReader`. Opens its own demuxer, so it needs a source that tolerates a second connection. |

| `holdStandardRange(_:)`, `standardRangeIsHeld` | Static. While held, every engine's display criteria are written in SDR at the request's refresh rate and the request is kept; releasing writes each kept request, so the picture that stays gets its own range back. For a host showing several pictures at once (its other engines use `suppressDisplayCriteria`). No-op off tvOS, with Match Content off, and for an engine that never applied criteria; never creates an engine. |

## Now Playing and the audio session

| Symbol | Notes |
| --- | --- |
| `ownsVideoNowPlayingSession` | Opt in to owning system Now-Playing on the native **video** path. Off by default and that default is load-bearing: an `AVPlayerViewController` host already gets this from AVKit, and opting in costs it AVKit's card, its `externalMetadata` and its transport commands. Read at host creation, so set it before `load()`. |
| `videoNowPlayingSession`, `setVideoNowPlayingInfo(_:)` | The session and its staged identity dictionary. Elapsed / rate / duration are merged from the player; do not stage them. |
| `audioNowPlayingSession`, `setAudioNowPlayingInfo(_:)` | The same pair for the audio-only path, which owns its session unconditionally (there is no AVKit fork there). Pass an empty dictionary to clear. |
| `setExternalMetadata(_:)` | AVKit's on-screen info pane on the video path. Safe before `load()`; replayed at host creation. |
| `audioSessionOwnership` (static, `AudioSessionOwnership`) | `.engine` by default: the engine declares the audio-session category and route-sharing policy at `init()`, off-main, as described under `deactivatesAudioSessionOnStop`. Set `.host` before the first `AetherEngine()` when the app has its own single owner of `AVAudioSession` configuration; the engine then never calls `setCategory` and the host's declaration stands. Activation and the opt-in release are unchanged. |
| `deactivatesAudioSessionOnStop` | Off by default. The engine declares the audio-session category at init and never activates it on the native path, because AVKit activates per playback and that is what lets tvOS negotiate the HDMI route (#24), so it never deactivates it either. Set true only when the app owns the session outright; the engine then releases it on a genuine final teardown, meaning `stop()` and never a reload, handoff or live retune. |
| `disconnectsFromSystemAudioWhileSilent` | Off by default. For a second picture nobody hears beside one that is heard: while this engine's `volume` is 0, Apple's player on the native route is disconnected from system audio (`AVPlayer.setDisconnectedFromSystemAudio`, tvOS / iOS 27), so it neither activates the session nor reconfigures on a route change such as an AirPlay speaker joining; a volume above 0 connects it again (asynchronously). No effect below 27 or on the software route. |

## Stills and thumbnails

| Symbol | Notes |
| --- | --- |
| `scrubThumbnail(atSeconds:maxWidth:)` | Cache-backed still for the active native session, live or VOD. Decodes bytes already produced, so it opens no second connection and works on single-connection sources (debrid / torrent links) where a second demuxer is refused. A live session on the `.software` route has no SegmentCache and is answered by `softwareScrubThumbnail` instead. |
| `softwareScrubThumbnail(atSessionSeconds:maxWidth:)` | `async`. Ring-backed still for a `.software` live session (aerial MPEG-2, TVHeadend, HDHomeRun): decodes a keyframe out of the DVR packet ring the session is already filling, with no second connection or tuner request and no flush of the playing decoder. `seconds` is the session axis `currentTime` and `seek(to:)` use. Keyframe-snapped, so the picture can sit up to one GOP behind the marker. nil means no picture there (outside the ring, not filled that far yet, decode failed, or a zap landed during the decode): keep the last good frame rather than blanking. |
| `vodScrubThumbnail(atSeconds:maxWidth:)`, `liveScrubThumbnail(atSessionSeconds:maxWidth:)` | The two arms, for callers that know which axis they hold. |
| `supportsCacheBackedStills` | True while a native session exists or `supportsRingBackedStills` is true. Gate the scrub-preview affordance on it: it reports capability, not per-frame availability, so a transient nil from `scrubThumbnail` while a segment is still being produced is expected and means "time only, no image". |
| `supportsRingBackedStills` | True while a `.software` live session has a DVR ring and its still decoder, so `softwareScrubThumbnail` can serve. False on VOD, on live without a DVR window, and on the native routes. Capability, not per-position availability, like `supportsCacheBackedStills`. |

## Diagnostics

| Symbol | Notes |
| --- | --- |
| `diagnostics.liveTelemetry` | 1 Hz `LiveTelemetry?` snapshot while playing or paused, nil while idle. On a separate `ObservableObject` so its ticks cannot re-render a host observing the engine. |
| `EngineLog.handler` | Mirror every info-level line into a host capture path. Fires from whatever thread emitted it, so it must be thread-safe and non-blocking. |
| `EngineLog.subsystem`, `EngineLog.Category` | `de.superuser404.AetherEngine`, one category per subsystem: `engine`, `ffmpeg`, `session`, `muxer`, `demux`, `hls.server`, `audio.bridge`, `sw.playback`, `scrub`. |
| `EngineLog.Level` | `.info` reaches os_log and the host handler; `.verbose` is per-segment trace and reaches os_log's debug level **only**, never the handler, which is what keeps a mirrored stream readable. Read the verbose ones with `log stream --level debug`. |
| `EngineLog.emit(_:category:level:)` | Emit a host line into the same stream, for a host that wants its own events interleaved with the engine's. |
| `diagnosticsTag`, `EngineLog.tagged(_:tag:)` | A host running two engines in one process (a main picture and a second, silent one) sets `engine.diagnosticsTag` (`"big"`, `"small"`, `"preview"`), and the routing (`dispatch`, `effective video route`), `load url`, 1 Hz `[SWDiag]`, `[LagDiag]` and 30 s memprobe lines end in ` pic=<tag>`, so a report can say which engine each line is about. Nil (the default) changes no line. `EngineLog.tagged` is the same suffix for a host's own lines. |
| `segmentCacheDiskBytes`, `softwareHostFramesEnqueued` | Point reads for a stats overlay. |
| `networkThroughput` | `NetworkThroughput?`: the link as AVPlayer's access log measures it while a remote stream plays on the native path, read every 2 s. `observedBitrate` is AVPlayer's own figure, an average over the whole log event (one event for a single-variant master, so it moves slowly); `recentBitrate` is the change in bytes transferred over the change in active transfer time across the last four readings (`NetworkThroughputMeter`), nil until there is enough transfer to judge. Nil on the loopback and software routes, which have no remote link. A host steps a weak link down on `recentBitrate` before it stalls. |
| `dvrBytesRetained`, `dvrIngestBytesPerSecond` | The software DVR ring's on-disk bytes and its measured bytes per second of programme (timeshift). The second is what a host sizes `LoadOptions.dvrByteBudget` from; both nil without a ring. |
| `activeProducerShiftSeconds`, `frameAhead`, `clockLeadSeconds` | Divergence diagnostics for tracing a clock that disagrees with the picture. Not for production playback logic. |

## Memory and disk

| Symbol | Notes |
| --- | --- |
| `shedMemory()` | Call on a memory warning. Shuts down the cache-backed scrub-thumbnail extractors (their decode contexts, FrameCaches and segment bytes), empties the remote-bypass BypassSampler's look-behind stills while leaving it sampling, and for the next 10 minutes starts live reader connections at a 32 MB window instead of 64 MB. A live connection already running keeps its window, because ending one loses broadcast bytes; each call re-arms the 10 minutes, and one `memory shed lapsed` line is logged when they pass. Never stops, seeks or reloads. Returns a `MemoryShedReport`. |
| `shedMemoryInAllEngines()` | `shedMemory()` on every engine alive in the process (held weakly), without creating one; one `MemoryShedReport` per engine. The call for a host's memory-warning handler. |
| `MemoryShedReport` | `scrubExtractors`, `lookBehindStills`, `liveHighWaterBytes`, `holdSeconds`. |
| `sweepScratch()` | Static, nonisolated. Deletes every entry of `<tmp>/aether-segments/` (loopback segment caches, `dvr-` rings) that no engine in this process owns, i.e. what a crash or a memory kill left behind. Call once at launch; safe off the main thread and safe while an engine loads, because engines claim their scratch before creating it. On macOS the temporary directory is shared by the user's processes, so do not call it while another engine process may be running. Returns a `ScratchSweepResult` and logs `scratch sweep:`, repeated once at the first session start. |
| `ScratchSweepResult` | `removedEntries`, `removedBytes`, `keptOwnedEntries`, `failedEntries`. |

The 30 s memprobe line carries `availMB=` (`os_proc_available_memory()`, headroom before the process's memory limit) next to `physFP=` on iOS, tvOS and visionOS; `physFP + availMB` is roughly the limit.

## LoadOptions

All flags default to safe values; the table is the full set. Depth for the media-shaped ones is in [formats.md](formats.md).

| Option | Default | What it does |
| --- | --- | --- |
| `httpHeaders` | empty | Extra headers on every probe, range and segment fetch. On `nativeRemoteHLS` they ride into the `AVURLAsset`, so header-enforcing IPTV origins work. Forwarded to sidecar subtitle fetches unless overridden. |
| `isLive` | false | Treat the source as live. Set it explicitly; duration-based auto-detection is too noisy. |
| `dvrWindowSeconds` | nil | Timeshift window. nil means live-only and `seek` is a no-op. |
| `dvrByteBudget` | nil | Byte budget for the software path's DVR ring next to the time window; eviction runs on whichever cuts deeper, keyframe-aligned. Size it from `dvrIngestBytesPerSecond`. |
| `growingSource` | false | The live source is a file still being written (an in-progress recording served with byte ranges, or a local file). The reader polls the frontier instead of ending at the current end, a 416 there is "not grown yet", and the session ends only on `withdrawGrowingSource()` or the deadline, by draining the ring to the true end. Software path. |
| `growingSourceDeadlineSeconds` | 90 | Seconds without a delivered byte after which a `growingSource` is taken to have ended. |
| `initialByteOffset` | nil | Open a `growingSource` at this byte (a head start longer than the budget); rounded forward to a TS packet boundary and presented as byte zero. |
| `ingestPaceFactor` | nil (8 for a growing source) | Seconds of programme the live reader may ingest per wall-clock second while more than a minute ahead of the viewer. Never engages near the edge, so ordinary live channels are untouched. |
| `growingReadAheadSeconds` | nil | Holds a `growingSource`'s reader at most this many seconds of programme (and half the `dvrByteBudget` in ring bytes) ahead of the viewer instead of letting it run to the file's end, so a host that reopens the file wherever the viewer aims never needs a ring as long as the recording. Never holds with the viewer at the edge. Logs `read-ahead holding` / `read-ahead released`. Software path. |
| `softwareDvrWindowSeconds` | nil | The DVR window on the software route (the packet ring, bounded by `dvrByteBudget`) when it should be longer than `dvrWindowSeconds`, which the loopback route's segment cache has to hold within its own retention budget. Applied once the route is known; nil uses `dvrWindowSeconds` everywhere. |
| `liveJoinProfile` | `.standard` | A `LiveJoinProfile`. `.fastZap` collapses TARGETDURATION to the source GOP so an IPTV join costs seconds instead of a full holdback. |
| `liveStartupCushionSeconds` | nil | Seconds of content to have in hand before a loopback live start, for a source that delivers at exactly real time with short holes (its first manifest is the only cushion it will ever have). The first manifest is held until the window holds this much content and at least two segments; under `.fastZap` that replaces the GOP-sized first-serve rule and the cut target rises from 0.5 s to 1 s, under `.standard` it is an extra floor on the holdback. The loopback item's forward buffer rises from 4 s to the cushion. Clamped to 1...20 s; a value that is not a positive finite number is ignored. Only the loopback route reads it: VOD, the direct `nativeRemoteHLS` route and the `.software` route ignore it. |
| `liveTargetDurationFloorSeconds` | nil | The source's delivery interval, for a loopback live source the host knows delivers in bursts (an IPTV relay remuxing a 10 s-segment upstream, read over `url:` or as a `growingSource` recording). Sealed into the first live manifest's TARGETDURATION as a floor (with the observed-cadence floor, the larger wins), so AVPlayer's holdback is three deliveries, the blocking-reload hold outlasts the gap and the unchanged-playlist patience covers it. Clamped to 1...15 s; a value that is not a positive finite number is ignored. VOD and the direct `nativeRemoteHLS` route ignore it; the `.software` route has no TARGETDURATION. |
| `liveBlockingReload` | nil (auto) | LL-HLS blocking-reload override for loopback live sessions. Auto derives eligibility from observed upstream cadence, which is what keeps a bursty relay off a `-15410` loop. |
| `nativeRemoteHLS` | false | Hand a remote `master.m3u8` straight to AVPlayer: no demuxer probe, no loopback. Pair with `isLive: true`. |
| `remoteLiveOffsetSeconds`, `remoteLiveBufferSeconds`, `remoteLiveStallStepSeconds`, `remoteLiveMaxOffsetSeconds` | nil | The weak-link live hold on the `nativeRemoteHLS` live route (`RemoteLiveOffsetPolicy`): start `remoteLiveOffsetSeconds` behind live with `remoteLiveBufferSeconds` of forward buffer asked of AVPlayer, never pulled back toward the edge (`automaticallyPreservesTimeOffsetFromLive` false), and after every stall held `remoteLiveStallStepSeconds` further back, up to `remoteLiveMaxOffsetSeconds`; only `seekToLiveEdge` returns to the start offset. Nil offset: AVPlayer's own live behaviour. Moon TV away from home sends 9 / 30 / 15 / 60. |
| `nativeRemoteHLSIngestFallback` | true | The #168 / #293 carriage recovery and the #363 401/403 bypass refusal recovery. Setting it false turns both off. |
| `audioOnly` | false | Lean audio pipeline, no video machinery. Also set automatically when the probe finds no video stream. |
| `audioBridgeMode` | `.surroundCompat` | Bridge encoder for codecs that cannot stream-copy into fMP4. `.surroundCompat` uses EAC3 for a source with more than two channels and FLAC for one with two or fewer (no surround to carry). `.lossless` uses FLAC up to 7.1 throughout and needs a sink that accepts multichannel LPCM. |
| `confirmAtmos` | false | Background per-track JOC confirmation, republishing `audioTracks` as tracks confirm. Never on the start path; skipped for live and forward-only readers. |
| `speakerGroupMode` | `.standard` | Which speakers of a multichannel soundtrack play (`SpeakerGroupMode`: `standard`, `front`, `centre`, `surround`), for a broadcast carrying two languages in one service. Same as `setSpeakerGroupMode` at load time. |
| `nightMode` | `false` | Night Mode: softens loud passages from the first frame (a linked compressor on the decoded audio). A native load moves to the software path where the picture allows. Same as `setNightMode` at load time. |
| `preferredAudioLanguages` | empty | First-frame audio pick from the engine's single probe. An explicit `audioSourceStreamIndex` still wins. |
| `preferredSubtitleLanguages` | empty | Post-load subtitle activation on the host-overlay path. Pure convenience: no reload and no pre-probe, unlike the audio equivalent. |
| `externalSubtitles` | empty | Sidecar files registered at load, so they rank in the language preference and can join the native renditions. |
| `prepareNativeSubtitles` | false | Declare WebVTT renditions so subtitles survive PiP / AirPlay / external display. |
| `eagerNativeSubtitleReaders` | false | Populate those renditions at load instead of on first selection, for playlists AVKit auto-selects. Only meaningful with `prepareNativeSubtitles`. |
| `nativeSubtitlePreferredLanguages` | empty | Which rendition is marked `DEFAULT=YES`. Read back as `nativeSubtitleDefaultOrdinal`. Does not activate the overlay path, so it cannot double up with the native render. |
| `preserveASSMarkup` | false | Emit raw ASS event lines instead of extracted text; pair with `TrackInfo.assHeader`. |
| `teletextPage` | nil | Fix the DVB teletext caption page instead of letting libzvbi auto-detect. |
| `suppressDisplayCriteria` | false | Skip the display-criteria handshake entirely. For previews and headless runs. |
| `matchContentEnabled` | true | Mirror of `AVDisplayManager.isDisplayCriteriaMatchingEnabled`. False routes HDR through the auto-tonemap path. |
| `panelIsInHDRMode` | false | Mirror of `currentEDRHeadroom > 1`. Governs whether the HDR10-to-DV upgrade is accepted upfront. |
| `softwareDecodeLowres` | 0 | libavcodec `lowres` for the software decoder (1 = half size, 2 = quarter), clamped to the codec's `max_lowres`; for small multi-picture tiles of MPEG-2 sources. 0 decodes at full size. |
| `omitCriteriaColorExtensions` | false | Diagnostic lever: leave colour out of `AVDisplayCriteria` so AVPlayer re-reads it from the bitstream. |
| `keepDvh1TagWithoutDV` | false | Diagnostic lever: force dvh1 tags and a master playlist regardless of display capability. |
| `deinterlaceMode` | `.auto` | A `DeinterlaceMode` for the software path: the Metal / VideoToolbox graph with a CPU bwdif fallback, or `.software` to force the CPU path. |
| `deinterlaceFieldRate` | `.field` | A `DeinterlaceFieldRate`: the hardware deinterlacer emits one frame per field (25i to 50p) or per frame. The software fallback is always frame rate, because doubling a CPU bwdif is the wrong trade and a fallback should not change cost class. |
| `superResolution` | `.off` | A `SuperResolutionMode`. `.automatic` runs super resolution (VideoToolbox's low-latency scaler, or MetalFX's spatial scaler where that one cannot run) on the software path when the processor offers a factor for the source size, the scaled picture fits the display and the processor keeps up; it never runs on the native routes. Read `$superResolutionStatus` for the decision. See "Super resolution is an answer, not a promise". |
| `probesize`, `maxAnalyzeDuration` | nil | Caller-bounded open-time probe budget (defaults 50 MB / 60 s). They fail **open**: an over-tight budget loads with late-resolving tracks silently missing rather than throwing, so validate track presence if you tighten them. Do not pass `0` for `maxAnalyzeDuration`; FFmpeg maps it to a shorter heuristic. |
| `forwardBufferSegments` | nil (10, about 40 s) | How far the producer may race ahead and how much the cache keeps resident. Clamped to 4...2700; past the historical 150 the real bound is the session's disk budget, so a "buffer without limit" option can pass `Int.max`. Ignored on `nativeRemoteHLS`. |
| `sequentialOrigin` | false | Declare an origin that fabricates range answers: one long-lived unranged GET, no ranged probes, non-seekable pb. **Seeking is unavailable**; re-request the archive at a shifted start instead. |
| `declaredDurationSeconds` | nil | Trusted duration, overriding the container's. Required alongside `sequentialOrigin` on VOD, where the tail read is gone. |
| `maxConcurrentSourceRequests` | nil | Most requests the reader may have open against this origin at once, across every path it fetches on (pump ranges, detour blocks, size probes, tail prefetch, subtitle side reader). nil counts without capping and lowers the ceiling on its own after a 429/503/509. Set it when the provider states a limit; `1` also switches off the speculative parallel paths, which exist only to overlap with the pump. Counts **requests**, not TCP connections, because over HTTP/2 a session multiplexes every request onto one connection while the origin still counts each one (AE#377). |
| `autoplay` | true | False mounts paused: the load skips the terminal `play()` and settles at `.paused` for a host that resumes later. |

## Value types

| Type | Carries |
| --- | --- |
| `SourceProbe` | `url`, `durationSeconds`, `videoFormat`, `videoCodecID` / `videoCodecName`, `videoWidth` / `videoHeight`, `videoFrameRate`, `isDolbyVision`, `dvProfile`, `audioTracks`, `subtitleTracks`, `metadata`, `isLive`. |
| `TrackInfo` | `id`, `name`, `codec`, `language`, `channels`, `bitrate`, `isDefault`, `isForced`, `isHearingImpaired`, `isCommentary`, `isAtmos`, `assHeader`, `isExternal`, `isNativelyRenderedSubtitle`. The last one marks a subtitle the playback backend draws itself (a remote-HLS rendition AVFoundation renders), so no cue reaches `subtitleCues` and an overlay control (position, delay, styling) has nothing to act on. |
| `MediaMetadata` | `title`, `artist`, `album`, `artworkData`, `hasDisplayMetadata`. There is no separate album-artist field: a container's album artist is a fallback the parser folds into `artist`. |
| `SubtitleCue` | `id`, `startTime`, `endTime`, `body` (a `SubtitleCue.Body`: `.text`, `.richText`, `.image`), `placement`, plus `text` and `isForced` conveniences. |
| `SubtitleTextRun` | `text`, `color`, `isBold`, `isItalic`, `isUnderlined`, `isStruckThrough`, `fontName`, `fontSize`, `isStyled`. |
| `SubtitleTextPlacement` | `alignment` (numpad), `position` (a [0, 1] anchor). |
| `SubtitleImage` | `cgImage`, `position`, `canvasSize`, `isForced`. |
| `ExternalSubtitleTrack` | `url`, `name`, `language`, `isForced`, `isHearingImpaired`, `isDefault`, `httpHeaders` (nil forwards `LoadOptions.httpHeaders`), `formatHint` for URLs whose path hides the format, and `sourceStreamIndex` for a container holding several subtitle streams. That index addresses the container at `url`, not the played media. |
| `NativeSubtitleTrack` | `ordinal`, `language`, `displayName`, plus `sameLanguageRank(of:in:)` for disambiguating same-language options (eng Full against eng SDH). |
| `TitleInfo` | `id` (0-based, longest first, id 0 is the main feature and the key for `selectTitle`), `name`, `durationSeconds`, `chapterCount`. |
| `ChapterInfo` | `id`, `name`, `startSeconds`, `durationSeconds`. The two publishers differ in axis: `discChapters` are title-relative and seeked through `selectChapter(id:)`, `mediaChapters` carry content timestamps a host passes straight to `seek(to:)` and `selectChapter` no-ops for them. |
| `AudioTapBuffer` | `buffer` (`AVAudioPCMBuffer`), `sourceTime`, `discontinuity`. Non-discontinuity buffers are strictly increasing and non-overlapping, which is what SpeechAnalyzer's input timeline requires. |
| `LiveTelemetry` | The 1 Hz snapshot: bitrates, observed fps, dropped frames, cache and network bytes, A/V gap, RSS. |
| `PlaybackErrorInfo` | `kind`, `underlyingDomain`, `underlyingCode`, `message`. Published as `$errorInfo` beside a `.error` state. |
| `PlaybackErrorKind` | The stable token inside it: `.sourceOpenFailed`, `.sourceRefused` (the origin answered an HTTP status other than a rate limit instead of media; `underlyingCode` is the status), `.customSourceProbeFailed`, `.liveSourceUnavailable`, `.hlsPlaylistOnRawLivePath`, `.dolbyVisionRequiresHardware`, `.demuxedAudioLiveUnsupported`, `.nativeItemFailed`, `.noPlayableTrackWithinBudget`, `.masterPlaylistRejected`, `.vodSourceFailed`, `.sourceRateLimited`, `.softwarePipelineFailed`, `.softwareClockWedged` (reserved, not published: the software route's master clock not advancing for 3 s while told to run, with audio queued ahead of it, no hold in force and no renderer error, as on the Apple TV on 2026-11-06, reaches a host as the level `$softwareClockWedgeSuspected` instead, because a system audio interruption produces the same reading and the engine resumes from that itself; `SWClockWedgePolicy.reportsAsFailure` is false), `.audioSessionFailed`, `.reloadFailed`, `.liveReloadNeverReady`, `.audioTrackSwitchFailed`, `.audioBridgeProducedNoOutput`. `.sourceRateLimited` is the one to branch on separately: the source is being metered, not lost, so the same request is expected to work later and a handoff to a second player will meet the same refusal (AE#377). `.audioBridgeProducedNoOutput` is the other: a source whose audio has to be transcoded into fMP4 (MP3, MP2, DTS, TrueHD, Vorbis, PCM) produced no encoded audio at all, so the mp4 muxer could not build the sample entry it derives from a written packet (AE#396). It used to arrive as `.vodSourceFailed`, which reads as a dead source and ends a fallback ladder; the source is neither gone nor unreadable here, and a second player that decodes the track itself plays the file, so this is a DEMOTE, not a stop. A string-backed struct rather than an enum, so a kind added in a minor release cannot break a host's switch; raw values are API and do not change. |
| `DisplayCapabilities`, `StartupProgress`, `SeekEvent`, `PresentationAxisMap`, `NativeVideoFrameTime`, `SoftwareVideoFrameTime`, `SoftwarePiPSource`, `SystemCaptionRequest`, `AetherEngineError`, `HLSIngestError` | Covered in their sections above. |
| `FontAttachment` | Attached font files for authored ASS rendering: `filename`, `mimeType`, `data`. |

## Public but not host API

Public for the CLI, the test suite, or a diagnostic overlay, and outside the shape this reference documents. They stay source-compatible under semver like everything else, but nothing here should carry playback logic:

- **Test hooks**: `setForceSoftwarePathForTesting`, `setSourceThrottleKbpsForTesting`, `setSoftwareBackgroundAudioOnlyForTesting`, `softwareVideoFramesEnqueuedForTesting`, `setLargeAllocationCensusEnabled`.
- **`playbackBackend`**: the internal rendering backend, exposed read-only for overlays. Hosts must not branch on it; `videoRoute` is the surface that answers the same question honestly.
- **`HLSVideoEngine`** and its `DiagnosticStats`: the loopback session's own machinery, public because `aetherctl` drives it directly.
- **`DiscInspector` / `DiscInspection`**, `DoviRpuConverter` and its probe, `AudioTapProbe`, `SoftwareDecodeProbeResult`, `A53SEIParser`: repro and inspection surfaces behind `aetherctl` subcommands.
- **`HLSLiveIngestReader`'s internals** (`terminalError`, `upstreamTargetDuration`, `observedLiveCadenceSeconds`, `companionAudioReader`): fixture and diagnostic reads.
- **`SubtitleChannel`**: the primary / secondary selector on the engine's internal subtitle routing. No public signature takes one; a host picks the channel by calling the primary or the secondary method.
