# Super resolution on a box nobody has measured

Written 2026-11-10, after the keep-up work of that day and before any report from an Apple TV 4K
(4th generation, A19); the keep-up rule and the figures from the A12 were brought up to date that
evening, after the first report with frames in flight (the last section). It walks every decision the software route's super resolution stage makes
("Sharper picture" in the Moon TV app) as it would run on a box whose answers differ from the one
the rules were written on, says what was changed for that, what was left alone and why, and what
the first report from such a box should show.

The rule the stage keeps: no model or chip is named in code. Every decision is a runtime answer or
a measurement, so the same build runs on both boxes and on the next one.

## What is known, and how

| Fact | Source |
|---|---|
| The Apple TV 4K (2nd generation, A12, tvOS 27.2) lists 704x480 and 720x480 at 1.5 and 2 and 1280x720 at 1.5 for VideoToolbox's low-latency scaler, accepts `420v` only, and refuses every first frame with `com.apple.VideoProcessing` -1. MetalFX's spatial scaler then scales. | Report from that television, 2026-11-10 |
| A Mac with macOS 27.0.1 (Apple silicon) answers: `isSupported` true; scale factors 1.5, 2 and 4; 1.5x for a source up to 1280 a side and 1,638,400 pixels, 2x up to 960 a side and 921,600 pixels, 4x up to 480 a side and 230,400 pixels; source between 96x96 and 1280x1280; `420v` only. So 640x360 to 960x540 list 1.5 and 2, 1280x720 lists 1.5, and 1440x1080 and 1920x1080 list nothing. | Probe run on the Mac that runs the suite, 2026-11-10 |
| On the A12 with MetalFX scaling, frames in flight (GPU time a frame, then what the decode thread spent): 704x480 at 2x p50 8.7 ms, p95 15.6 ms, thread p50 1.2 ms; at 1.5x p50 6.9 ms, p95 11.6 ms, thread p50 1.2 ms, with nothing dropped, the clock at 1.00 and 58 to 60 frames a second delivered; 1280x720 at 1.5x p50 12.1 to 12.9 ms, p95 14.8 to 31.2 ms. A session started in the middle of a stream costs the GPU the same in its first thirty frames as after them; one that begins with the channel has frames of 30 to 50 ms while the decoder fills the display queue. | Reports from that television, 2026-11-10 evening |
| On that Mac the scaler takes frames in decode order (timestamps going backwards), takes the same timestamp twice, takes sixty calls outstanding at once, and gives the same picture for a frame whatever came before it. A frame costs 2.5 ms (704x480 at 2x, p95 2.6) and 3.6 ms (1280x720 at 1.5x, p95 4.4), waited for. | Same probe |
| A device that reports the scaler as supported can list nothing for a resolution, and a listed size can still be refused when a frame is processed. | Apple, developer forum threads 821701 and 805338 |
| The full `VTSuperResolutionScaler` is not on tvOS. MetalFX spatial is tvOS 27.1 and later, on every Apple TV 4K GPU. | tvOS 27.2 SDK headers, Metal feature set tables |
| The 4th generation box: A19 (GPU family Apple10), about 8 GB of memory against about 3 GB (third party figures), hardware AV1 decode, HDR10+ and Dolby Vision 8.1, output still at most 4K at 60 with HDR. | Apple's pages; EveryMac for memory |

What nobody knows yet: what the 4th generation box answers for the VideoToolbox scaler, and whether
it accepts frames. Likely the Mac's envelope (the limits look like the algorithm's, not the
chip's), and likely accepted. Both are guesses until a unit reports.

## The decisions, walked on a box whose first family accepts frames

### 1. Which family scales a picture

Two families are tried in order: VideoToolbox's scaler (machine-learned, the better picture where
it runs), then MetalFX's spatial scaler (a GPU pass, with a fixed envelope: a source up to 1280x720,
an output up to 1920x1080).

Changed on 2026-11-10 for a box whose first family works for some pictures and not others:

- **Asked per picture size.** The plan used to take the first usable family's answer for the
  stage's. Now each usable family is asked, in order, for a factor that fits the display and whose
  pools fit the memory left, and for a backend that takes the pixel format; the first with all of
  that is started. A first family that lists nothing for 720p (Apple's own example) no longer turns
  a 720p channel off while the second family lists it. A full range 4:2:0 picture, which the
  VideoToolbox scaler does not take on any machine measured, goes to MetalFX on every box.
- **A refusal is remembered for what it was about.** A family that refuses a session's first frame
  at every factor is not started again in the app session. That covers the whole family only while
  the family has never scaled a frame in this process and its processor did not name the
  resolution (`VTFrameProcessorError.unsupportedResolution`); otherwise it covers that picture size
  alone. The A12 never scales a frame with the first family and answers with a generic error, so
  it behaves exactly as before: one refused start-up an app session. A later picture is answered
  with that refusal (`unusable`) only when no family asked lists its size and the refused family
  would have had a session for it; a picture the family asked turns down for its pixel format or
  the memory left keeps that reason, whatever was refused before it.
- **Slow goes to the next family before off.** A session judged slow steps down one factor; slow
  again, or with no lower factor (720p has one), the picture goes to the next family that lists
  its size, for the rest of the session at that size. Off is for when no family is left.
- **Slow by the GPU's figure alone is tried again.** A family whose frames are in flight and
  whose verdict was its GPU figure and nothing else gets the factor back after a cool-off of
  30 s, then 60 s, then 120 s, ending whatever took the picture over meanwhile (the last
  section has the rule). The VideoToolbox family is waited for and has one figure, so on a box
  where it scales, a slow verdict is still its last word on that picture for the session.
- **Who takes a picture over.** A family that gives a picture up (refused, or slow) hands it to
  the next family that lists a factor fitting the display and takes the pixel format. Whether
  that family's pools fit the memory left is asked by the plan once the session being given up
  has ended and given its own pools back, not while it is still alive.

Left as it is:

- **The VideoToolbox family is waited for on the decode thread**, and has one figure: how long
  the thread waited. Both keep-up rules read it (the last section has them): its typical frame
  must stay inside six tenths of the frame period (10.0 ms at 59.94), and over the last thirty
  frames it must not keep the thread for more than half of the frames' time (8.3 ms a frame on
  average). For a thread that also decodes and hands frames on, the second is the one that binds, and the
  Mac's figures (2.5 ms for SD, 3.6 to 4.4 ms for 720p) leave room on a box within twice the
  Mac's cost: at 7.2 ms with one frame in ten at 8.8 ms it stays on, where the rule before
  2026-11-10 evening (a p95 against half a period) handed 720p to MetalFX. Warm-up (the first
  thirty frames are not judged) and the step down apply to it as to any family; the stage does
  not know which family it is timing.
- **Should it take frames without being waited for, as MetalFX does?** Not yet. The verdict would
  not change (the processor's own time is held to the same budget); only the decode thread would
  be freed, and nothing measured says it needs to be. It is possible: on the Mac the processor
  took sixty overlapping calls and returned the same pictures. Do it if a report shows the
  VideoToolbox family ending `slow` with `threadHeld=` in the line, or on with `p50` near 8 ms
  together with `layerDrop` growing in `[SWDiag]`; the stage already has everything for a family whose frames are in
  flight (`SuperResolutionBackend.submit`), so it is the backend's `submit` and its `end` with
  frames outstanding, which needs a device to verify.
- **A session that fails to start** still leaves its family alone for the rest of the playback
  session and moves to the next, without trying the family's next factor down. No box has shown a
  start that fails at one factor and works at another.
- **One refusal cannot tell two boxes apart.** A family that has never scaled a frame in the app
  session and refuses a picture with a generic error is written off as a whole. That is the A12.
  It is also a box whose scaler would have scaled SD, if the first channel of the app session
  happened to be a size it refuses: there the better family is lost until the next launch, and
  MetalFX scales meanwhile, as on the A12. Asking again at the next new size would settle it, at
  the cost of one more refused start-up on the A12 in each app session (its report shows about
  40 ms from a session being up to its refusal, and the fallback comes on that much later). That
  trade waits for a report that shows such a box exists.
- **One slow verdict is not remembered beyond the session.** A tune of a channel whose first
  factor is too slow pays the trial again (thirty frames of warm-up, then about twenty more for a
  family that is waited for and ninety-one or more for one whose frames are in flight, then the
  step or the hand-over). That is right for a single verdict, because the figures move with
  what else the box is doing. What is remembered, since the second review of 2026-11-10, is a
  factor that was slow on every try of a session, the first and each of its three retries
  (which only a family whose frames are in flight has), each time within 35 s of the try
  coming on (a later verdict is a spell, and is never counted: below): the television's two 720p sessions
  showed the same verdict on every tune, and with the retries each tune would have paid four
  trials. Such a factor is not started for that picture size by later sessions for an hour,
  twice as long each time it is found so again, a day at most. The hour is counted on a clock
  that runs while the box sleeps (the uptime the cool-offs are counted on stops then), so an
  Apple TV asleep for the night wakes with it spent. It runs out because it is a
  measurement and not a refusal: held for the whole app session, one long spell would cost a
  healthy factor until the next launch.
- **Not this box, but the next app:** a VideoToolbox frame refused because the app is in the
  background is not told apart from any other refusal (MetalFX's is: `skipped`). tvOS never gets
  there, because a backgrounded app stops playing. Settle it before the iPhone and iPad apps run
  the stage under Picture in Picture, or a first frame met in the background could write the
  family off for the app session.

### 2. Larger pictures: 1080 at 2x on a 4K display

No machine measured lists 1080 for the VideoToolbox scaler: its largest source is 1280 a side, and
the largest output it produces is 1920x1080 (1920x1920 for a square picture). If a box does list
it, the rules already hold, and tests now pin them with that box's answers faked:

- 1080 at 2x is 3840x2160. Twenty destination buffers and four conforming copies in 8-bit 4:2:0
  are 249 MiB (twice that at 10 bits), charged against `os_proc_available_memory` before anything
  is allocated: the pools may take a quarter of what is left and must leave 256 MiB.
- With too little left the plan takes the next factor down (1.5x, 145 MiB) instead of going off;
  with too little for any factor it is off with `memory`, and nothing is built.
- The pool of twenty covers the reorder buffer (four), the display queue (eight) and the screen
  at 4K as it does at SD: the count of frames held does not depend on their size.
- Too slow at 2x steps down to 1.5x; too slow there goes to the next family, and with none that
  lists 1080 the stage is off with `slow`.

One thing to watch that no rule bounds: a session's first thirty frames are not judged. A family
that is waited for and takes longer than a frame period for each of them holds the decode thread
for that long before the verdict (thirty frames at 50 ms are 1.5 s for half a second of picture).
Nothing measured comes near that (the slowest figure is 4.4 ms). If a report ever shows a
`warm-up over` line with `p50` above the frame period, bound the warm-up by its total cost to the
decode thread.

### 3. MetalFX's envelope: should a fast GPU take 1080 lines?

Not changed. The envelope (source up to 1280x720, output up to 1920x1080) is a fixed rule, the
same on every box, and it is what keeps the A12 from ever attempting a 1080 picture.

Why not a measured gate now:

- The one box that has measured it says no. The A12's GPU takes 12.1 to 12.9 ms over 1280x720 at
  1.5x (1920x1080 out), which is over its line of 10.0 ms at 59.94 and is turned off as slow; a
  1080 source at 1.5x is 2.25 times those output pixels. On a box whose first family scales SD
  and 720p, the MetalFX family never runs, so that box never measures it.
- The arithmetic is not encouraging on a faster GPU either. On the Mac that runs the suite the
  GPU takes 1.08 ms for 1408x960 out and 1.66 ms for 1920x1080 out, nearly all of it in
  proportion to the output's pixels (0.73 ms a megapixel, 0.07 ms fixed). 1080 at 2x is 6.1
  times the pixels of SD at 2x and at 1.5x 3.5 times, at field rate, with a 249 or 145 MiB pool
  and 40 or 26 MiB of textures. A GPU half as fast as that Mac's would be over its line at 2x (12.6 ms against 10.0).
- The gain is the smallest of any size: the television already scales 1080 to its panel.

If it is wanted later, the safe shape is: keep the fixed envelope as the default; admit a larger
source only on a box whose own steady MetalFX sessions in this process measured a GPU time per
output pixel that predicts under half the budget at the larger size; let the existing memory rule
and watchdog judge the session like any other. A box with no measurement, or a slow one, never
attempts it. That needs the A12's GPU figure first, to show the gate keeps it out by a wide margin.

### 4. HDR

Nothing changes on a box that adds HDR10+ and Dolby Vision 8.1. A picture whose transfer function
is PQ (HDR10, HDR10+, Dolby Vision 8.1's base layer) or HLG is never scaled, by any family,
whatever its size or pixel format: `off` with `pixfmt`. Every frame goes on as it came, with its
own timestamp and HDR10+ payload; a test now pins that with a first family that would take the
picture. The software decoder tags each frame with the transfer function libavcodec reports for
it, and the hardware decoder with the stream's, which is also what the host reads to put the
display layer in HDR mode; a frame that says PQ or HLG is all the stage goes by.

MetalFX has an HDR colour processing mode. It is not used. Scaling HDR would mean that mode, 10-bit
planes through the conversion passes, and a decision about the dynamic metadata, which describes
the picture as mastered.

### 5. Routes

Super resolution runs only where a decoded frame passes through the engine: the software route.
Hardware AV1 decode moves AV1 sources off it. `VideoRoutingPolicy.requiresSoftwarePath` sends AV1 to
software only when VideoToolbox cannot decode it, so on the A12 an AV1 source is decoded by dav1d
and can be sharpened, and on a box with the AV1 decoder it plays on the native route, where the
status is `off` with `native-route`. That is fewer sources for the stage on the new box, not more,
and the right trade (hardware decode against a sharpening pass). MPEG-2, interlaced H.264 and the
long tail of software codecs stay on the software route on every box.

## What the first report from a new box should show

Tune one SD antenna channel (704x480 or 720x480), one 720p channel and one 1080i channel, each for
ten seconds, with Sharper picture on. Read the `[SuperRes]` lines and the `sr=` fragment of
`[SWDiag]`.

1. `backends: VTLowLatencySuperResolutionScaler=available MTLFXSpatialScaler=available`. If
   MetalFX says `unavailable(needs tvOS 27.1)`, the box is on an older tvOS and has one family.
2. `capability: VTLowLatencySuperResolutionScaler min=.. max=.. factors=[..] 1.5x<=..px/..px ...`.
   This is the answer to "does the new box list more". The Mac's line is `min=96x96 max=1280x1280
   factors=[1.5,2,4] 1.5x<=1280px/1638400px 2x<=960px/921600px 4x<=480px/230400px`. A larger
   `max=` means 1080 may be listed.
3. `capability: MTLFXSpatialScaler gpu=.. workingSetMB=..`.
4. `memory: pools=..MB working=..MB available=..MB`. `available` is what the app may still dirty
   on this box at that moment (`os_proc_available_memory`). Apple publishes no figure for any
   Apple TV, so this line is the only place it is ever seen.
5. `planned src=704x480 ... factors=[..] ... -> factor=2 ... backend=VTLowLatencySuperResolutionScaler`,
   then `on ... startSession=..ms`.
6. Then one of:
   - **It works:** no `first frame refused` line; `warm-up over: n=30 p50=.. p95=..` and, two
     seconds in, `keeping up: n=120 p50=.. p95=.. max=.. over=../90 run=.. leadMax=../180,../90 line=10.0ms thread=8.3ms ... backend=VTLowLatencySuperResolutionScaler`.
     One set of figures (no `thread` figures): that family is waited for, and both lines apply
     to its one figure. A `delivery: 60/60 frames in the first steady second, clock +1.00s,
     display queue filled` line follows within three seconds of the warm-up. `sr=on(2x 704x480 p50=..
     p95=.. over=../120 run=.. leadMax=../180,../90 VTLowLatencySuperResolutionScaler)` every
     second, `layerDrop` not growing.
   - **It refuses like the A12:** `first frame refused at 2x (domain=.. code=..)`, the same at
     1.5x, then `backend=VTLowLatencySuperResolutionScaler unusable: ... remembered for this app
     session; falling back to backend=MTLFXSpatialScaler`, and the A12's flow from there with two
     sets of figures (`thread p50=..`).
   - **It refuses one size after scaling another:** `backend=VTLowLatencySuperResolutionScaler
     refused the first frame at every factor for 1280x720 ...; remembered for this picture size
     for this app session; falling back to backend=MTLFXSpatialScaler`, and the next session's
     first line reads `VTLowLatencySuperResolutionScaler=available(refused 1280x720 earlier this
     app session)`.
   - **It is too slow:** `slow at 2x: threadHeld=..ms in .. frames allowed=250.3ms in 30 ...;
     stepping down to 1.5x` (the decode thread kept for more than half its time: a family that
     is waited for keeps it for the whole of every frame, so this is the rule that finds it
     first; `overLine=91/91 p50=.. line=10.0ms` is the processor's own tally, which a family
     whose frames are in flight reaches), and if slow again `slow at 1.5x: ...;
     backend=VTLowLatencySuperResolutionScaler is not asked about 704x480 again this session;
     falling back to backend=MTLFXSpatialScaler`.
7. The 720p channel: `factors=[1.5]`, `factor=1.5 out=1920x1080`. The p50 here is the figure
   closest to its line (720p is 59.94 frames a second without a deinterlacer).
8. The 1080i channel: `off reason=no-factor ... backend=VTLowLatencySuperResolutionScaler; also
   asked backend=MTLFXSpatialScaler: no-factor` if the box lists what the Mac lists. If it lists
   1080: `memory: pools=249MB` (or 145MB at 1.5x) and the lines of 6.

What to send back if something else happens: the lines above as they are, plus any `off reason=`
line with its detail. `off reason=error` and `unusable` carry the processor's error domain and
code, the frame as offered and the formats accepted.

## The A12, measured, and the keep-up rule it led to (2026-11-10 evening)

The first report with frames in flight came from the Apple TV 4K (2nd generation, A12, tvOS 27.2),
MetalFX scaling, on an MPEG-2 704x480 antenna channel deinterlaced in hardware to 59.94 and on a
1280x720 channel at 59.94. The rule it met held the GPU's slowest frames in twenty to half a frame
period (more than 6 of the last 120 frames over 8.3 ms, by either figure), and turned everything
off:

| Session | GPU p50 | GPU p95 | Decode thread p50 / p95 | Old verdict |
|---|---|---|---|---|
| SD at 2x (ten frames judged) | 8.7 ms | 15.6 ms | 1.2 / 2.4 ms | slow, step down |
| SD at 1.5x (twenty frames judged) | 6.9 ms | 11.6 ms | 1.2 / 1.4 ms | off, slow |
| 1280x720 at 1.5x (eight frames judged, twice) | 12.9 and 12.1 ms | 14.8 and 31.2 ms | 0.7 / 1.0 and 1.0 / 5.2 ms | off, slow |

While SD was on at 1.5x the display dropped nothing, the clock ran at 1.00 and 58 to 60 frames a
second were delivered. The box was keeping up.

### What was wrong with the rule

- Half a period is the budget of a thread that is waited on. A frame in flight has the whole
  period as far as the decode thread goes; what the GPU has to leave is room for the hardware
  deinterlacer's field and the compositor's frame.
- The GPU's figure is the time between starting and finishing the frame's commands, so it
  includes whatever else the GPU did in between. The slowest frames in twenty are about twice
  the typical one on that box without any frame being late.
- Part of that was the measure itself. With two frames in flight the GPU starts on the second
  while it is finishing the first, and the second's span covered some of the first's work: on a
  Mac the second of two frames handed over back to back read 1.67 to 1.87 ms where a frame alone
  reads 1.08. A deinterlaced packet is two fields a moment apart. The figure is now a frame's
  own (`SuperResolutionPolicy.ownProcessingSeconds`), so the next report's p95 should sit
  closer to its p50 on interlaced channels; by how much, only that report can say.

### The rule now

The thirty warm-up frames are left out of all of it.

1. **The processor's typical frame against its line.** The line is six tenths of the frame
   period (10.0 ms at 59.94); the other four tenths are the deinterlacer's and the compositor's.
   Six tenths sits 15 percent above what the A12 measured for SD at 2x and 17 percent below what
   it measured for 720p, the nearest figures either side. Slow when the frames over the line
   have outnumbered the frames inside it for long enough, kept as a running tally:
   - a frame over the line adds one, a frame inside it takes one off, never below nothing; slow
     when the tally passes 180 (three seconds' worth of frames). It climbs only while more than
     half the frames are over the line, which is the median being over it.
   - a second tally, in which a frame inside the line takes two off; slow when it passes 90. It
     climbs only while more than two frames in three are over the line, and is what stops a box
     that is over it on nearly every frame sooner than three seconds.
2. **The decode thread's time.** Slow when the last thirty frames kept the decode thread, between
   them, for more than half of their frame periods (250 ms at 59.94). The stage holds two frames
   in flight and a third waits for the oldest, so this is what a GPU that is behind looks like
   from the thread, a frame or a packet at a time. It is the rule that stops a box that cannot
   keep up, inside half a second.
3. **Delivery, once a second.** A second that one session scaled through steadily came up short
   when the display queue never filled in it and more than a fiftieth fewer frames were decoded
   than the stream has, and more than one frame fewer (58 of 60 or fewer; 22 of 24; 28 of 30).
   Short seconds add up as a tally: a short second adds what it was short of, a second that
   delivered more than the stream has pays back its surplus, a second that merely kept pace
   changes nothing, and only a second in which the queue filled (or one that is not judged)
   starts the count again. Slow when the tally, its worst second left out, is short by more than
   a tenth of a second of picture: two seconds each under nine tenths, 57 of 60 for four
   seconds, 58 of 60 for five, 40 and 56 turn about for three, or 57 and 59 turn about for
   seven. This is where a GPU shared with the deinterlacer shows when the stage
   itself never held the thread. A second in which the queue filled is never behind: the feed
   loops stop reading while it is full (the report shows 16 frames and then none for a second
   at the start of a channel whose first picture is 2.09 s ahead of its first sound, with
   nothing wrong; a tune with nothing being scaled shows the same).
   - Only a second in which frames were offered to the session counts, and only if frames were
     offered in the second before it too. The clock runs on with no picture decoded while a
     keyframe is awaited after a seek, through a break in a channel's picture, and on an iPhone
     or iPad while the app plays sound in the background; such a second read "0 of 60, queue
     never full" and two of them stepped a healthy session down on the next frame, whenever it
     came. They are not judged now, nor is the second in which the picture comes back.
   - The verdict is carried out by the next frame the session settles, and waits one second
     for it at most. The next second reported either reaches it again or takes it back, and a
     seek (the renderer flushed) takes it back at once.
4. **Unchanged:** the display's own drop counter (6 or more in each of two seconds), a frame
   that does not come back in 250 ms, errors, thermal, memory. A stall is now one frame that
   kept the decode thread for more than four periods; a frame the GPU took that long over with
   the thread free is one slow frame.

Every slow is answered as before: one step down a factor, then the next family, then off. What
is new since the second review of 2026-11-10 is what happens after a slow verdict that rests on
the processor's figure alone (the next section but one).

How soon each rule speaks, in frames after the warm-up (a second is 60 of them):

| The box | Which rule | When |
|---|---|---|
| GPU behind, frames waiting on it (the thread kept 12 ms a frame) | the decode thread's | frame 21, 0.35 s |
| Every frame over the line, the thread free | nearly every frame | frame 91, 1.5 s |
| Seven frames in eight over the line (720p on the A12) | nearly every frame | about frame 144, 2.4 s |
| Five frames in eight over the line | the median | about frame 720, 12 s |
| Half of the frames over the line, in random order | the median | some minutes; not at all in a fixed turn-about |
| Two in five over the line (SD at 2x as reconstructed), or one in five (1.5x) | none | never |

### Why a tally, and why these limits

For a few hours on 2026-11-10 the median was a count: more than fifteen of the last thirty frames
over the line. A review found that it is reached by chance. The tests that pinned "stays on"
played the television's frames over and over in the order they were written down, and a cycle
with at most half its frames over the line can never put sixteen of thirty over it. Drawn in
random order through the same code, the 2x frames (four in ten over the line) were slow in 300 of
300 sessions, after a second and a half at the median, and the 1.5x frames (two in ten over) in
277 of 300 within the hour. A count over 120 frames instead takes the 2x frames for slow about
once every half minute.

A count asks how many of a fixed stretch were over the line, and a stretch is over half by luck
often. A tally asks whether the frames over the line have kept ahead of the frames inside it, and
luck does not keep ahead: with two frames in five over the line, each frame inside it pays back
one over it and the tally keeps returning to nothing.

The limits are set by frames that do not arrive one at a time. Whatever else the GPU is doing
lasts for several frames, so slow frames come in runs. Simulated for 3000 hours of stream each
(`.scratch/fix-checker4/sim.c` on the machine that did this work; `SuperResolutionChanceTests` runs
an hour or two of each in the suite, and more when `AETHER_SR_REPLAY_HOURS` is set):

| Frames, as the television's lines allow them | A count over 30 | A count over 120 | Tally one off, limit 60 | The two tallies now |
|---|---|---|---|---|
| SD at 2x, random order | 1800 an hour | 99 an hour | none | none |
| SD at 2x, in runs of four | 3500 an hour | 460 an hour | 5.5 an hour | none |
| SD at 2x, in runs of eight | 4200 an hour | 735 an hour | 82 an hour | 0.9 an hour |
| SD at 1.5x, random order | 3 an hour | none | none | none |
| SD at 1.5x, in runs of four | 610 an hour | 0.75 an hour | none | none |
| SD at 1.5x, in runs of eight | 1400 an hour | 31 an hour | 0.17 an hour | none |

(false verdicts an hour; "none" is none in 3000 hours.)

What this costs: a box that is over the line on every frame with its decode thread free is
stopped by this rule after 91 frames (1.5 s), not 16. No count of frames over the line can do
better and still leave the 2x frames alone when they come four at a time: such a session has
every frame of a whole second over the line about once in thirty hours (0.4 to the fifteenth, at
32,400 chances an hour), so a rule that stops the every-frame box inside a second stops that
session too. A box whose GPU is really behind does not wait for this rule: the decode thread's
rule has it inside half a second.

What is still open: SD at 2x in runs of eight steps down to 1.5x about once an hour, and with
half its frames over the line (the most its summary line allows) within minutes. Whether the
television's frames come in runs that long, and what share of them is over the line now that a
frame's GPU time no longer includes the frame ahead of it, only its next report can say. At 1.5x
nothing above comes near a verdict.

### A spell is not a slow box: trying a factor again

The processor's figure is the time between the GPU starting and finishing a frame's commands,
so it includes whatever else the GPU did in between. Something else that wants the GPU for a few
seconds raises every frame's figure together, and the tallies above cannot tell that from a box
that is too slow: through the watchdog, the television's own SD frames with every GPU figure 40
percent higher are slow at 2x in a second and a half, 30 percent higher in about two seconds, 20
percent in about seven; at 1.5x it takes 60 percent to be slow in under three seconds. Until now
a slow verdict was final for the session, so one such spell ended 2x, and a second one ended
1.5x. The television's report shows a spell: 12:56:17 to 12:56:35, the display dropping 1 to 9
frames a second with nothing being scaled, while the guide's preview decoded beside the big
picture. (That was beside a 720p picture; whether the GPU's figure for an SD picture rises the
same way is what the next report's `over=` and `leadMax=` are for.)

So a slow verdict is now one of two kinds.

- **The processor's figure alone.** The verdict is the processor's tally and nothing else: the
  figure was measured apart from the decode thread's time (frames in flight, which is the
  MetalFX family), no delivery verdict stood beside it, and no frame in the window was refused a
  buffer. The decode thread was never kept and every frame came, so playback was not hurt. The
  session steps down, hands over or goes off exactly as before, and the factor it left is
  **tried again after a cool-off: 30 s, then 60 s, then 120 s**, counted from the last such
  verdict. The session scaling below it is ended, frames pass through for the few of them the
  new session takes to start, and it is judged afresh with its own thirty frames of warm-up.
  Slow again after the third retry, it is given up for the session.
- **Anything more.** Slow by the decode thread's time (a GPU that is behind), by refused
  buffers or by delivery, and every stall, timeout, error, display-drop, thermal or memory
  verdict, is as final as it was, and ends a retry that was waiting: a picture that was late
  with fewer pixels is not helped by more. A processor that is waited for (the VideoToolbox
  family) has one figure, which is the decode thread's own time, so it is never tried again.

The details that keep this from hurting:

- **One retry at a time, from the top.** When a spell is heavy enough for 1.5x to be slow as
  well, the stage is off, and what is tried again is 2x, no sooner than the cool-off after the
  1.5x verdict. Each factor has its own count.
- **Never above the factor that was slow.** A retry is of that factor; a larger one the memory
  rule had passed over on the way to it stays passed over.
- **A quiet display first.** A retry does not begin within five seconds of a second in which
  the display dropped a frame: a trial begun in the middle of whatever is making the display
  late would be judged by it, and could meet the display-drop rule, which is final.
- **Counted only when it came soon after the try.** A verdict counts against its factor only
  when it came within 35 s of the warm-up of its try (below). A later one is a spell: answered
  with thirty seconds again, not counted, and what was counted before it is forgiven. Every box
  measured or simulated that is over its line for good is stopped inside 35 s of coming on.
  (Until the third review of 2026-11-10 this was five minutes of keeping up after a retry.)
- **A new picture size starts from the top**, with nothing waiting.

What a box that is slow every time costs itself: four trials instead of one, the first three
followed by 30, 60 and 120 seconds at the factor below or off. For the television's 720p that is
four stretches of 2.9 s of scaled picture in three and a half minutes, each ended by the
processor's rule with the decode thread free, and then off.

| The box | Before | Now |
|---|---|---|
| GPU behind, frames waiting on it | stepped down in 0.35 s, for the session | the same: the thread's rule is not tried again |
| Every frame over the line, the thread free | stepped down in 1.5 s, off 1.5 s later, for the session | the same two verdicts; tried again from 2x after 30 s, 60 s and 120 s; off for the session after the fourth round |
| SD at 2x, a ten second spell at +50 percent | 1.5x for the rest of the session | 1.5x from 1.5 s into the spell, 2x again thirty seconds after that verdict |
| 1280x720 at 1.5x on the A12 | off after 2.4 s, on every tune | off after 2.4 s; tried again at 30 s, 90 s and 210 s; off for the session, and off at once on every 720p tune of the next hour |
| SD, a fifteen second spell every one to four minutes for two hours | given up at both factors within a few spells, off for the session and remembered for an hour | 2x steps down in each spell and is back thirty seconds later; nothing given up, nothing remembered |

### A spell at random times is not a slow box

A checker found, the same night, what five minutes of forgiveness left: a healthy box whose GPU
is taken for a few seconds every one to four minutes (the guide's preview opened again and again)
met each spell before the five minutes were up, so every spell used a retry. Both factors were
given up for the session within a few spells and remembered for an hour, doubling to a day.
Through the stage, with the television's SD frames in random order and fifteen seconds of every
frame at 13 ms every 60 to 240 s, all three seeds tried ended off.

What tells the two apart is when the verdicts come. A box that is over its line for good is
slow within seconds of each try coming on, every time: 1.5 s after the warm-up with every frame
over the line, 2.4 s for 720p on the A12, about 12 s with five frames in eight over it. A spell
is slow whenever the spell comes. So a verdict by the GPU's figure alone counts against its
factor only when it came within 35 s of the warm-up of its try
(`SuperResolutionPolicy.slowVerdictCountsWithinSeconds`), and a factor is given up for the
session, and remembered, only after four counted verdicts running. A later verdict is answered
with thirty seconds and counts for nothing, and what was counted before it is forgiven.

- **A try, not a session.** A try is the session that came on for a picture size, or the one a
  retry started; the step down or hand-over it leads to belongs to it and is timed from the same
  warm-up. Timed from each session's own warm-up, the 1.5x session that a 2x verdict starts
  inside the same spell is slow within seconds every time, and would be counted on every spell.
  A box slow at both factors is still counted at both: about four seconds into the try for the
  pair.
- **Why 35 s and not a minute.** A spell comes whenever it comes, and what keeps it from being
  counted is how rarely it lands that soon after a try; the retry after a spell comes thirty
  seconds later, and the next spell one to four minutes after the last. Modelled for two hours
  300 times with fifteen second spells every 60 to 240 s (and again with thirty second spells),
  35 s gave nothing up in any run; 40 s gave 2x up in two, and 60 s in 45. Spells every one to
  two minutes are still counted now and then at 35 s (2x given up in about a quarter of two-hour
  runs, 1.5x in about one in eight): a GPU taken that often is near a box that is too slow.
- **What is still counted.** A spell longer than the cool-offs (minutes of something else on the
  GPU) is slow within seconds of each try, and is given up and remembered for an hour, as
  before. A box just over its line, half its frames over it, takes minutes to be slow; its
  verdicts are taken for spells and it is tried again every thirty seconds and a little, each
  try costing it frames over the line with the decode thread free.

The line of a verdict taken for a spell says so before what it says about trying again:
`slow at 2x: overLine=91/91 ...; stepping down to 1.5x ...; 98s into this try, so taken for a
spell and not counted against 2x; 2x is tried again in 30s (retry 1 of 3)`, and the 1.5x
session the spell reaches next, `off reason=slow ... factor=1.5 ...; 101s into this try, so
taken for a spell and not counted against 1.5x; 2x is tried again in 30s (retry 1 of 3)`.

### A steady shortfall, and what is still not stopped

Until 2026-11-10 evening the delivery rule was two seconds running, each under nine tenths of the
stream's frames. A review found what that leaves alone: 57 of 60 every second for ten minutes
(1800 frames short), and 40 and 56 turn about. Does it matter, when the display's drop counter and
the decode thread are watched as well? It does. Frames that arrive late and in order are shown
late, not dropped, so the display's counter does not move; the stage is not holding the thread;
and the GPU's own figure can sit inside its line the whole time. Nothing else sees a picture that
slips three frames further behind its sound every second, and it never recovers by itself while
the queue never fills. So the shortfall of short seconds is now added up (rule 3 above).

For some hours the short seconds had to be consecutive, and any second that kept pace wiped the
run. A second review found what that leaves alone: 57 and 59 turn about loses two frames a
second for good and reached no verdict in ten minutes, nor did 30 and 59, nor four seconds at 58
followed by one at 60. So it is a tally now, like the processor's. A second that kept pace adds
nothing and wipes nothing; one that delivered more than the stream has (the picture catching up)
pays back that much, first off what is counted and then off the worst second, which is left out;
only a second in which the queue filled starts it again, because then the picture is as far
ahead as it can be. And a second is short only when it is more than one frame under as well as
more than a fiftieth: at 24, 25 and 30 frames a second a fiftieth is half a frame, so 23 of 24
counted as short and four of them running were a verdict.

Replayed through it with the display queue taken as never full, the television's playing seconds
of that day (259 in its three reports) never hold more than three short seconds in the tally,
and the most it stands at, the worst left out, is two frames (a tenth of a second of picture is
six). The one exception is the start of a channel, 0, 44 and 58 frames in three seconds, where
the queue was full and waiting for the clock; the queue's own answer is what excuses those, as
it did before.

What the tally does not excuse, and the consecutive rule did: two bad seconds some time apart
with the queue never full between them (a picture that breaks for half a second, twice). The
first is the one left out; whatever of it was not made up since is still owed when the second
comes. On a box whose queue fills in steady playback, which the television's does, each fill
starts the count again and this cannot arise.

Left as they are, and why:

- **59 of 60 every second.** A second is short only when it is more than a fiftieth under. A
  sixtieth under is what a healthy second reads about one time in seven, and the frame period the
  count is made with can itself read a hundredth off on a stream whose frames are not all one
  length. A picture short by one frame a second is a quarter of a second behind after fifteen
  seconds; if a report ever shows that (`enq=+59` second after second with `dclk=1.00`, and a
  `delivery:` line that says `display queue never full`), the measure to change to is the
  timestamps of the frames offered against the clock, which needs no frame period at all.
- **Five display drops a second.** The line stays at 6 or more in each of two seconds. The
  television's own report shows the display dropping 1 to 9 frames a second in 17 of 19 seconds
  with nothing being scaled (12:56:17 to 12:56:35 in the LAFF report, 52 frames in all, while a
  second picture was decoding beside the big one), including 9, 4 and 7 in three seconds running.
  A lower line, or drops added up over seconds, would turn Sharper picture off for drops it did
  not cause.
- **A pair of frames at 9.9 and 30 ms with the thread waiting 15 ms on every second frame.** As
  a replay of fixed figures it reaches nothing: half the frames are over the line, turn about,
  and the thread is kept 8.1 ms a frame against 8.3. It is not a box that can exist as
  described. A GPU that needs 39.9 ms for a packet that lasts 33.4 falls further behind with
  every packet, so the waits grow until the thread's rule has it, or the frames come up short.

### What it decides for the A12's figures

Replayed frame for frame as far as a summary line allows (`SuperResolutionTelevisionReplayTests`
in the order written, `SuperResolutionChanceTests` in random order and in runs of four; given the
same frames, the first p95 rule trips on the frames the television's lines name):

- **SD at 2x: stays on at 2x.** Ten frames were all the old rule left to go by, so this is the
  verdict the next report has to confirm. If the typical frame comes in over 10.0 ms there, it
  steps down to 1.5x and stays.
- **SD at 1.5x: stays on.**
- **1280x720 at 1.5x: off, slow**, on the 144th frame judged, 2.4 s after the warm-up (it was
  the nineteenth under the count of thirty). In random order it is slow every time, inside five
  seconds. Three quarters of every period on the scaler alone, next to a software decode of 720p
  at 59.94, is too much for that GPU; nothing else on that box lists 720p. With the decode
  thread free that is the GPU's figure alone, so it is tried again 30 s, 90 s and 210 s after
  the first verdict, is slow each time, and is then off for the session and not started on a
  720p tune for the next hour (two hours the time after that, and so on).
- **A box twice as slow, with the figures as doubled (its thread left free):** slow at 2x on the
  91st frame judged, stepped down, slow at 1.5x on the 91st, off: 242 frames after first coming
  on. With the thread left free that is the processor's figure alone, so both are tried again
  from 2x after 30 s, 60 s and 120 s, and the stage is off for the session after the fourth
  round. A real GPU that slow has frames waiting on it, and the thread's rule ends each session
  in about twenty frames, for good.

### What the next report from the A12 should show

On an SD antenna channel:

```
[SuperRes] on src=704x480 factor=2 out=1408x960 startSession=..ms passthroughFrames=.. path=software backend=MTLFXSpatialScaler
[SuperRes] warm-up over: n=30 p50=.. p95=.. max=.. thread p50=.. p95=.. max=.. overLine=.. (not judged) line=10.0ms thread=8.3ms factor=2 src=704x480 backend=MTLFXSpatialScaler
[SuperRes] delivery: 60/60 frames in the first steady second, clock +1.00s, display queue filled factor=2 src=704x480 backend=MTLFXSpatialScaler
[SuperRes] keeping up: n=120 p50=.. p95=.. max=.. thread p50=.. p95=.. max=.. over=../90 run=.. leadMax=../180,../90 line=10.0ms thread=8.3ms factor=2 src=704x480 backend=MTLFXSpatialScaler
```

(the `delivery` and `keeping up` lines in either order, each within three seconds of the warm-up
line; `keeping up` again at `n=1200`, twenty seconds in, and every five minutes after) and every
second `sr=on(2x 704x480 p50=.. p95=.. thread95=.. over=../120 run=.. leadMax=../180,../90
MTLFXSpatialScaler)` in `[SWDiag]` with `enq=+58` to `+62`, `dclk=1.00` and `layerDrop` not
growing.

The three figures after the times are what the last report could not say, and what decides
whether SD stays at 2x for good:

- `over=a/b`: a of the last b frames (the last 120, two seconds) cost the GPU more than the
  line. The last report's ten frames at 2x suggest about four in ten (`over=48/120`), and two in
  ten at 1.5x. Above `60/120` the median is over the line.
- `run=n`: the longest run of frames over the line, one after another. In `keeping up` it is the
  longest since the last `keeping up` line; in `[SWDiag]` the longest in the second that line
  closes. Runs of up to four at 2x never add up; runs of eight step 2x down about once an hour,
  and runs of sixteen within minutes.
- `leadMax=x/180,y/90`: the highest each tally stood over the same stretch, against its limit
  (the median's, then the nearly-every-frame one). A session nowhere near a verdict reads single
  figures; `leadMax=120/180` or `60/90` is one that came two thirds of the way.

`startSession` will
be some tens of milliseconds longer than the 16 to 26 ms of the last report: the session now
makes its pool's twenty buffers before it comes on. `p50` near 8.7 ms is what the last report
predicts, with `p95` nearer to it than 15.6 ms was if the frame ahead was part of that figure;
the `thread` figures of the warm-up line should be nearer the steady ones than before (a p95 of
3.2 ms against 1.4 ms in the last report's session that started mid-stream).

If 2x is too much after all, one of:

```
[SuperRes] slow at 2x: overLine=../.. p50=..ms line=10.0ms n=.. ...; stepping down to 1.5x src=704x480 backend=MTLFXSpatialScaler; 2x is tried again in 30s (retry 1 of 3)
[SuperRes] slow at 2x: threadHeld=..ms in .. frames allowed=250.3ms in 30 n=.. ...; stepping down to 1.5x ...
[SuperRes] behind: delivered=../60 this second with the display queue never full (1 short second counted, 0.0 frames behind with the worst left out, slow past 6.0) factor=2 ...
[SuperRes] slow at 2x: delivered=../60,../60 (frames a second, with the display queue never full) n=.. ...; stepping down to 1.5x ...
```

then `on ... factor=1.5` and the same four lines at 1.5x. `overLine=a/b` reads "a of the last b
frames cost the GPU more than the line", counted since the tally that reached the verdict last
stood at nothing: `91/91` is every frame, `125/142` seven in eight, and a pair near `450/720` the
median a little over the line for twelve seconds.

Only the first of those four, the `overLine=` verdict, is tried again, and its line says so. From
then `[SWDiag]` reads `sr=on(1.5x 704x480 ... retry=2x in 24s MTLFXSpatialScaler)`, counting down,
and thirty seconds after the verdict:

```
[SuperRes] retry: 2x again after 30s at 1.5x (retry 1 of 3; it was slow by the GPU's figure alone: overLine=../.. p50=..ms line=10.0ms) src=704x480 backend=MTLFXSpatialScaler
[SuperRes] memory: pools=40MB ...
[SuperRes] planned src=704x480 ... -> factor=2 ...
[SuperRes] on src=704x480 factor=2 ...
[SuperRes] warm-up over: n=30 ... factor=2 ...
```

and then either the healthy lines at 2x for good, or the same verdict ending `; 2x is tried again
in 60s (retry 2 of 3)`, then `120s (retry 3 of 3)`, then `; slow on each of its 4 tries, 2x is
given up for this session and not started again for 60 min`. A spell that comes more than 35 s
after the try's `warm-up over` line adds `; ..s into this try, so taken for a spell and not
counted against 2x`, and the count starts again: the next verdict ends `in 30s (retry 1 of 3)`. When 1.5x is slow in the same spell,
the stage is off between tries: `off reason=slow overLine=.. ... factor=1.5 ...; 2x is tried again
in 30s (retry 1 of 3)`, `sr=off(slow retry=2x in 24s)`, and `retry: 2x again after 3.s off (...)`.
A verdict of any other kind while a factor waits ends the wait: `...; 2x is not tried again (this
verdict is not the GPU's figure alone)`.

On a 720p channel at 59.94, about 2.4 s after the `warm-up over` line:

```
[SuperRes] off reason=slow overLine=125/142 p50=12..ms line=10.0ms n=174 ... factor=1.5 src=1280x720 backend=MTLFXSpatialScaler; 1.5x is tried again in 30s (retry 1 of 3)
```

(the counts near those), with `sr=off(slow retry=1.5x in ..s)` in `[SWDiag]`. Two seconds in, on
its way there, where a healthy session writes `keeping up: n=120`, it writes `over its line so
far: overLine=77/88 lead=55 (slow past 90) n=120 p50=12..ms ...`: a session whose tally is more
than half way to a verdict is not said to be keeping up, and neither is one with more than half
of the window's frames over the line (`over=` above `45/90`), wherever its tallies happen to
stand on that frame. Then `retry: 1.5x again after 30s off (retry 1 of 3; ...)` and the same
verdict with `60s (retry 2 of 3)`, with `120s (retry 3 of 3)`, and the fourth time with `; slow
on each of its 4 tries, 1.5x is given up for this session and not started again for 60 min`:
four stretches of about three seconds of scaled picture, at 0 s, 33 s, 96 s and 219 s into the
tune. A 720p channel tuned within that hour then says, on its first frame and with no session
started:

```
[SuperRes] backends: VTLowLatencySuperResolutionScaler=unusable(refused earlier this app session) MTLFXSpatialScaler=available(slow at 1280x720 1.5x for 52 min more)
[SuperRes] off reason=slow src=1280x720 factors=[1.5] display=3840x2160 backend=MTLFXSpatialScaler: slow on every try at 1.5x earlier this app session; not started again for 52 min
```

(A 720p tune left before its three and a half minutes are up has not used its retries, so the
next one starts the trial again, as before.)

**One more step for the television test,** to see a spell: on an SD channel with Sharper picture
on at 2x, open the guide and let its preview play for twenty seconds, close it, and bring up the
info overlay for a few seconds. In `[SWDiag]`, watch `over=`, `run=` and `leadMax=` while the
preview decodes. If they stay where they were (`over=` near `48/120`, `leadMax=` in single
figures), a second picture does not raise the scaler's GPU figure on that box and nothing more
happens. If `leadMax=` climbs and a `slow at 2x: overLine=` line follows, the `retry:` line
should come thirty seconds after it (later by up to five seconds at a time while `layerDrop`
is still growing), and 2x should then stay. A `display-drops` verdict in that test is the one
outcome the retries do not cover: it is final, and the `layerDrop` figures of the seconds before
it are what to send.

What to send back if it goes another way: the `[SuperRes]` lines as they are and ten `[SWDiag]`
lines from either side of the verdict. Two things in particular. A `delivery:` line that says
`display queue never full` with the frames near 60 means the queue is not filling in steady
playback on that channel, and the delivery rule then rests on the count of frames alone: send
the `enq=` figures of a minute of it, since every second at 58 or under counts there. And a
`display-drops` verdict with `p50` well inside the line means the compositor wants more of the
GPU than four tenths of a period.

### Two things the report showed that are not the scaler's doing

- **The picture holding at the start of a channel.** On the SD channel the first decoded picture
  was stamped 2.09 s after the first sound. The display queue filled in 0.16 s (ten frames) and
  then waited for the clock, so `[SWDiag]` read `enq=+16`, `enq=+0`, `enq=+44` while the sound
  played. That is the stream and how its start is lined up, with Sharper picture on or off (the
  morning's report shows `enq=+14`, `enq=+18` on a tune with nothing being scaled yet and the
  picture 1.53 s ahead). It is not a hold made by the 2x session, and nothing in the stage
  changes it.
- **Frames of 30 to 50 ms in the warm-up lines.** They belong to sessions that began with the
  channel. In those first frames the decoder runs ahead of the stream to fill the display queue
  (twelve frames in 0.13 s) with the deinterlacer beside it on the GPU and two frames in flight.
  The session that started in the middle of the stream, 16 ms after the one before it ended, with
  a fresh scaler, fresh textures and a fresh pool, cost the GPU 6.4 ms at the median over its
  first thirty frames and 6.9 ms after them. So there is no first use left on the GPU for a
  pre-warm to pay; what a session's start did leave to the first frames was the pool's buffers,
  made on the decode thread, and those are now made at the start.

### Measured on the Mac, and not changed

Whether the three conversion passes are where the time goes: on the Mac the GPU takes 0.65 ms for
704x480 at 1.5x, 1.08 ms at 2x and 1.66 ms for 1280x720 at 1.5x. That is 0.73 ms a megapixel of
output, 0.09 ms a megapixel of input (the pass into R'G'B') and 0.07 ms that does not depend on
size: no fixed cost worth removing, and nothing to gain there from fewer passes. The A12's 1.5x
costing four fifths of its 2x is more likely the GPU's own doing: a GPU runs at more than one
speed, and this Mac's takes 1.1 ms over the same frame when little is asked of it and 0.5 ms when
other work keeps it busy. A median near the line can therefore mean a GPU that is coasting, which
is one more reason the thread's figure and the delivery of frames are judged beside it. Feeding
MetalFX the luma plane alone would remove a pass and change the picture; it was not tried.
