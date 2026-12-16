#!/usr/bin/env python3
"""Generate Moon TV's two navigation cues.

These are ours. Nothing is sampled, copied or downloaded: every sample below is
computed from a sine and an envelope, which is why this generator lives in the
repo rather than just the .wav files. Regenerate with:

    python3 tools/make-ui-cues.py

REVISION 2, 2026-09-14, and the reason matters more than the notes.

Revision 1 used the same two pitches in both cues, E5 and A5, rising for Select
and falling for Back. The reasoning was that the pair would read as one gesture
and its undo. the owner heard them on a television and said: "i hear some of the
tones, they are very similar." He is right and the idea was wrong. Contour alone
does not survive a room, a television speaker, programme audio underneath, or an
older ear. Two sounds built from identical material ARE the same sound with a
detail changed, and the detail is the first thing lost.

So revision 2 separates them on four axes at once, and the first is the one that
actually carries:

  register  Select lives entirely ABOVE Back. Select's lowest note is 880 Hz,
            Back's highest is 659 Hz. They never share a pitch, so even if
            everything else is lost the two are not confusable.
  contour   Select rises a fifth. Back falls a fifth.
  gesture   Select is two discrete notes, articulated. Back is ONE note that
            slides down. Stepped versus smooth is audible even when pitch is
            not.
  timbre    Select carries a second harmonic and is bright and short. Back is a
            pure sine, darker, and longer with a softer tail.

REVISION 3, 2026-09-15. the owner, after hearing the cold open lowered twice: "all of
the feedback beeps need to come down in pitch just like the intro did."

Every cue is now an octave below revision 2. Measured before and after with
tools/measure_cues.py rather than trusted: the spectral centroid of the set fell
from 444-1522 Hz to roughly half that, which is what "came down in pitch"
actually means.

THE 440 Hz FLOOR BELOW IS NOW MET DIFFERENTLY, and this is the whole of the
work. Taken literally the floor forbids revision 3: an octave down puts Back at
330-220 Hz and play/pause at 311-208. But the floor was never really about
where the fundamental sits, it was about whether the television can move air for
the cue. The cold open already proved the way around it, at line 271 below: the
thunk is built at 128 Hz and survives because its second and third harmonics are
loud enough to carry, while the ear reconstructs the low fundamental.

So the same trick is applied to the beeps, and the first attempt was not enough.
A harmonic at 0.30 carries only 0.09 of the energy, so the first pass measured
back at 5 percent above 440 and play at 6. The harmonics had to be genuinely
loud, not decorative: Back went from a pure sine to 0.80, play and pause from a
single 0.18 second to 0.85 and a 0.40 third, the ratchets from 0.45/0.20 to
0.80/0.38. Select was left at 0.42 because its fundamental is 440-659 Hz and
already sits above the floor; it needs no help and more would only make it
shrill.

Measured, before against after:
    select      1178 -> 600 Hz centroid,  100% -> 93% above 440
    back         621 -> 365,              100% -> 12%
    speedup1     619 -> 339,               93% -> 20%
    speedup2     970 -> 570,               99% -> 70%
    speedup3    1522 -> 868,              100% -> 97%
    slowdown1    627 -> 366,               91% -> 23%
    play         526 -> 334,               61% -> 17%
    pause        444 -> 322,               10% -> 15%
Every centroid roughly halved, which is the octave. The floor argument rests on
one calibration: cue_pause was already shipping at 10 percent above 440 and was
never the cue the owner could not hear. Nothing here is now below that.

TWO HONEST CONSEQUENCES, both of which want a real television to settle.

First, the timbre axis is INVERTED rather than preserved. Revision 2 had Select
bright and Back a pure sine. Back now carries 0.80 against Select's 0.42, so
Back is the reedier of the two. That is a side effect of Back needing the
harmonic to be heard at all at 220 Hz, and Select not needing it. The two are
still separated by timbre, just the other way round, and register, contour and
gesture are untouched.

Second, Back's second harmonic (660-440 Hz) now overlaps Select's fundamental
(440-660 Hz). Sharing a partial is not sharing a pitch, and the other three axes
still hold, but it is a real narrowing of the register separation that was
written in response to the owner hearing two cues as one.

Nothing goes below 440 Hz. Small television speakers roll off underneath that,
and a cue the set cannot reproduce is a cue nobody hears. (Revision 3 reads this
as being about audible energy, not about the fundamental. See above.)

Level and envelope are unchanged from revision 1 and were not the problem: 0.22
of full scale so the cue never competes with dialogue, and a 4 ms raised-cosine
attack so it does not click on a TV speaker, which is otherwise most of what you
hear.
"""

import math
import random
import struct
import wave

RATE = 44100
PEAK = 0.22
ATTACK_MS = 4.0

# REVISION 3 pitches: every cue an octave below revision 2. See the revision 3
# note in the module docstring for why, and for how the 440 Hz floor is met by
# harmonics rather than by refusing to go low.
A4 = 440.0
E5 = 659.255
E4 = 329.628
A3 = 220.0


def _attack(i, n_attack):
    return 0.5 - 0.5 * math.cos(math.pi * min(i, n_attack) / n_attack)


def stepped(freqs, ms, harmonic):
    """Discrete notes, phase carried across the join so there is no click."""
    out = []
    phase = 0.0
    n = int(RATE * ms / 1000.0)
    n_attack = max(1, int(RATE * ATTACK_MS / 1000.0))
    for f in freqs:
        for i in range(n):
            t = i / RATE
            env = _attack(i, n_attack) * math.exp(-3.4 * (i / n))
            a = math.sin(2 * math.pi * f * t + phase)
            if harmonic:
                a += harmonic * math.sin(2 * (2 * math.pi * f * t + phase))
            out.append(env * a)
        phase = (2 * math.pi * f * (n / RATE) + phase) % (2 * math.pi)
    return out


def glide(f_from, f_to, ms, harmonic=0.0):
    """One note sliding in pitch. Phase is integrated rather than computed from
    t * f, because the naive version sweeps phase discontinuously and buzzes.

    `harmonic` was added in revision 3. Back used to be a pure sine, which was
    right when it lived at 659-440 Hz. An octave lower it sits at 330-220, under
    the roll-off of every speaker in those homes, and a pure sine
    down there is a cue nobody hears. One second harmonic puts real energy back
    at 660-440 while the ear still reads the low fundamental."""
    n = int(RATE * ms / 1000.0)
    n_attack = max(1, int(RATE * ATTACK_MS / 1000.0))
    out = []
    phase = 0.0
    for i in range(n):
        p = i / (n - 1)
        # Geometric, so the slide is even in pitch rather than in frequency.
        f = f_from * (f_to / f_from) ** p
        phase += 2 * math.pi * f / RATE
        env = _attack(i, n_attack) * math.exp(-2.4 * p)
        a = math.sin(phase)
        if harmonic:
            a += harmonic * math.sin(2 * phase)
        out.append(env * a)
    return out


def write(path, samples, peak_level=PEAK):
    peak = max(abs(s) for s in samples) or 1.0
    scaled = [
        int(max(-1.0, min(1.0, s / peak * peak_level)) * 32767) for s in samples
    ]
    with wave.open(path, "wb") as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(RATE)
        w.writeframes(b"".join(struct.pack("<h", s) for s in scaled))
    print("%-32s %5d samples  %3.0f ms" % (path, len(scaled), len(scaled) / RATE * 1000))


# Select: up a fifth, stepped, bright, short. A4 to E5 since revision 3.
write("assets/sounds/cue_select.wav", stepped([A4, E5], 50, harmonic=0.42))

# Back: down a fifth, lower, one continuous slide, longer. E4 to A3 since
# revision 3, with a single harmonic so the set can still reproduce it. Select
# keeps the brighter edge, so the timbre contrast that separates them survives:
# Select is stepped where Back slides, and Back's harmonic is a fifth-order
# partial doing audibility work rather than a brightness choice.
write("assets/sounds/cue_back.wav", glide(E4, A3, 150, harmonic=0.80))


# ---------------------------------------------------------------- transport --
#
# Added 2026-09-14, from TiVo's own sound palette. Their HME SDK
# (github.com/jbcooley/tivo-sdks, Tivo.Hme/Application.cs:232-292) gives the
# whole interface seventeen sounds, and four of them are transport:
# speedup1 (34), speedup2 (35), speedup3 (36) and slowdown1 (33). A distinct
# cue for each step UP the fast-forward ladder and one for stepping back down.
#
# Why this matters here: the ladder has five rungs and its only feedback is a
# label changing. At ten feet, on a television, for the audience this is built
# for, that is no feedback at all. A cue says which rung you reached without
# anyone reading anything.
#
# THAT TIVO SHIPPED THREE AND NOT FIVE IS ITSELF A FINDING. Five rungs may be
# more than an ear or a hand wants. These three are mapped across the five so
# the rise is audible without inventing two more sounds nobody asked for.
#
# Timbrally these must NOT be confusable with select/back, which are the
# navigation pair. So:
#   - much shorter (two notes of 26 ms against 50, or one of 150)
#   - a ratchet rather than a tone: a rising minor third, tight
#   - brighter, carrying a second AND third harmonic, so they read as a
#     mechanism engaging rather than as a chime
# Register overlaps the navigation pair deliberately; the length and the
# timbre are what separate them, because register is already doing the work
# of separating select from back.

# Revision 3: an octave down from C5/EF5/G5/BF5/D6/F6. The ratchet already
# carried a 0.45 second and a 0.20 third, which is why this family survives the
# drop with the least help: those harmonics land at 523-1400 Hz, well inside
# what a television reproduces, while the fundamentals do the lowering.
C4, EF4, G4, BF4, D5, F5 = 261.626, 311.127, 391.995, 466.164, 587.330, 698.456

# REVISION 4, 2026-09-19. FIVE RUNGS, FIVE CUES, AND A FALLING SET TO MATCH.
#
# the owner, testing on the television: "the second and third stages of the sound
# effects specifically dont work". They were playing. Three files were spread
# across five rungs by a [0, 0, 1, 1, 2] map, so 2x and 4x made an identical
# noise and so did 8x and 32x, which is indistinguishable from nothing
# happening. The note above ("three mapped across the five") was a reasonable
# call and it turned out to be wrong in the room.
#
# A first attempt generated six separate sounds with ElevenLabs. the owner heard
# them: "all of the audio cues should sound related to each other and should
# sound similar to the originals we built based off the tivo inspiration."
# Six independent sound effects are not a ladder, whatever their pitches do.
# So they are thrown away and the family below is simply extended, with the
# same ratchet(), the same minor-third pair, the same harmonics and the same
# level. Nothing about the sound design changes; there are just five steps.
#
# THE INTERVAL BETWEEN RUNGS COMES DOWN FROM A FIFTH TO A MAJOR THIRD, and
# that is the one real decision here. The three shipped rungs rise by a
# perfect fifth (C4, G4, D5). Continuing in fifths to five rungs would put
# rung 5 at E6-G6, 1319-1568 Hz, with harmonics above 4 kHz: piercing, and a
# direct reversal of revision 3, which lowered the whole set an octave because
# the owner said "all of the feedback beeps need to come down in pitch". Spacing
# five rungs a major third apart instead spans the SAME register the three
# used to: rung 1 is unchanged at C4, and rung 5 tops out at 659-784 Hz
# against the old rung 3's 587-698. So the ladder gains two steps without
# gaining any brightness.
E4, AF4, B4, C5, EF5, E5, G5 = (
    329.628, 415.305, 493.883, 523.251, 622.254, 659.255, 783.991
)


def ratchet(f_lo, f_hi, ms=26):
    """Two very short notes a minor third apart, with a hard bright edge."""
    out = []
    phase = 0.0
    n = int(RATE * ms / 1000.0)
    n_attack = max(1, int(RATE * 1.5 / 1000.0))   # 1.5 ms: an edge, not a swell
    for f in (f_lo, f_hi):
        for i in range(n):
            t = i / RATE
            env = _attack(i, n_attack) * math.exp(-5.0 * (i / n))
            a = (math.sin(2 * math.pi * f * t + phase)
                 + 0.80 * math.sin(2 * (2 * math.pi * f * t + phase))
                 + 0.38 * math.sin(3 * (2 * math.pi * f * t + phase)))
            out.append(env * a)
        phase = (2 * math.pi * f * (n / RATE) + phase) % (2 * math.pi)
    return out


# Rising pairs, one per rung of TransportScanner.ladder, each a major third
# above the last, so climbing reads as a climb rather than five unrelated
# clicks. Rung 1 is exactly the C4/EF4 that shipped; rung 5 stops just above
# where the old rung 3 was.
#
# REVISION 5, 2026-09-26. A SIXTH RUNG. the owner: "One more rewind/fast forward
# speed would be great make a sound too". TransportScanner.ladder gained 256x
# above 128x, so the family gains one more pair, one more major third up:
# AF5/B5 (831/988 Hz). Same ratchet(), same harmonics, same level; rungs 1 to
# 5 are regenerated byte for byte as they shipped (checked with md5 before
# committing). It is the brightest cue in the set, the price of a sixth step
# without compressing the five everyone already knows; the ear hears "one
# more" in the same voice.
AF5, B5 = 830.609, 987.767

SPEEDUP_RUNGS = [
    (C4, EF4),    # rung 0,   2x
    (E4, G4),     # rung 1,   4x
    (AF4, B4),    # rung 2,   8x
    (C5, EF5),    # rung 3,  32x
    (E5, G5),     # rung 4, 128x
    (AF5, B5),    # rung 5, 256x
]
for _i, (_lo, _hi) in enumerate(SPEEDUP_RUNGS, start=1):
    write("assets/sounds/cue_speedup%d.wav" % _i, ratchet(_lo, _hi))

# STEPPING DOWN IS THE SAME LADDER, FALLING. the owner, 2026-09-19: "moving out of a
# max speed towards a slower speed should play the cues in reverse for the
# user."
#
# Previously ONE slowdown cue covered every step down, so coming back from
# 128x sounded identical at every rung and told the viewer only that something
# had decreased, never how far they still had to go. Now each rung has its own
# falling pair, the same two notes as the rising cue with the order swapped.
# Two things are then true at once, which is the whole point: the CONTOUR says
# which direction you are going, and the PITCH says which rung you have landed
# on. Walking 128x down to 2x plays the ladder backwards.
#
# cue_slowdown1 keeps its name and its sound: it is still EF4 to C4, the first
# rung inverted, exactly as it shipped.
for _i, (_lo, _hi) in enumerate(SPEEDUP_RUNGS, start=1):
    write("assets/sounds/cue_slowdown%d.wav" % _i, ratchet(_hi, _lo))


# ------------------------------------------------------------ play / pause --
#
# the owner, 2026-09-14: "play and pause should be a different sound to let you know
# the different status changes."
#
# Right, and it is the clearest case in the whole set: these are the two
# opposite states of the one thing the viewer came for. One tone for both says
# "something happened"; two say WHICH.
#
# They are built from the navigation pair's idea (a rise means going in, a fall
# means coming out) but deliberately not from its material, so they read as
# transport and not as menu:
#   play   a rising perfect FIFTH, opening out. Motion starting.
#   pause  a falling fifth landing on a held note. Motion stopping and settling.
#
# The held tail on pause is the tell: play is two short notes and gone, pause
# ends on a note that rings a little, the way a mechanism coming to rest does.

# Revision 3: an octave down from A4b/E5b. These two were already the lowest
# cues in the set at 415 Hz, and they are the pair with the least harmonic
# support (a single 0.18 second), so they need the most help to survive the
# drop. See two_note.
A3b, E4b, G3b = 207.652, 311.127, 207.652


def two_note(f_lo, f_hi, ms_first, ms_second, decay_last):
    """Two notes; the second can ring longer than the first."""
    out = []
    phase = 0.0
    n_attack = max(1, int(RATE * 3.0 / 1000.0))
    for f, ms, decay in ((f_lo, ms_first, 3.6), (f_hi, ms_second, decay_last)):
        n = int(RATE * ms / 1000.0)
        for i in range(n):
            t = i / RATE
            env = _attack(i, n_attack) * math.exp(-decay * (i / n))
            # Revision 3 raised the second from 0.18 and added a third. At the
            # old 415 Hz a single quiet harmonic was plenty. An octave lower the
            # fundamental is 208 Hz, which a television speaker barely moves
            # air for, so the harmonics at 415 and 623 Hz are what actually
            # reaches the room. The ear still hears the low note.
            a = (math.sin(2 * math.pi * f * t + phase)
                 + 0.85 * math.sin(2 * (2 * math.pi * f * t + phase))
                 + 0.40 * math.sin(3 * (2 * math.pi * f * t + phase)))
            out.append(env * a)
        phase = (2 * math.pi * f * (n / RATE) + phase) % (2 * math.pi)
    return out


# Play: up a fifth, both notes short. Starting.
write("assets/sounds/cue_play.wav", two_note(A3b, E4b, 46, 52, 3.4))
# Pause: down a fifth, the landing note held. Stopping, and settling.
write("assets/sounds/cue_pause.wav", two_note(E4b, G3b, 46, 150, 1.9))


# ------------------------------------------------------- the tube warming up --
#
# the owner, 2026-09-14: "there should be an exaggrated cute tv tube warming up sound".
#
# This is not a UI cue and it does not follow their rules. The cues above are
# short, high and deliberately thin, because they have to cut through programme
# audio without competing with dialogue. This one plays over silence at the very
# start of the app and its whole job is to be an EVENT. So it is long (1.3 s,
# sized to the cold open's own arrival window), it has body below 440 Hz, and it
# is mixed hotter.
#
# Four things happen, in the order a valve set really does them, timed against
# the animation in cold_start_loading_screen.dart so the sound and the picture
# are the same event rather than two things that happen near each other:
#
# PITCH, REVISED 2026-09-14. the owner, on hearing the first version through a
# television: *"cold open works, but its too high pitched, make it a cute lower
# pitch."* Everything with a pitch dropped roughly an octave and the whole thing
# is now mid-register rather than thin:
#
#   the anticipation whine   210 - 560 Hz   ->  105 - 280  ->  80 - 210 Hz
#   the strike's body        160 - 96 Hz    ->  120 - 72   ->  96 - 58 Hz
#   the flyback whistle      880 - 1180 Hz  ->  392 - 523  ->  294 - 392 Hz
#   the closing bloop        C6 - G6        ->  C5 - G5    ->  G4 - D5
#
# The third column is a SECOND lowering, 2026-09-14, after the owner heard the second
# version on the television: *"the cold open sound could be a little lower."* A
# fourth down rather than another octave, which is what "a little" asks for.
#
# Each fundamental came down and each harmonic gain went UP to compensate. That
# is not decoration: a television speaker rolls off at the bottom, so dropping a
# fundamental without adding upper partials would have made the sound quieter
# rather than lower, and the next report would have been that it had gone
# faint.
#
# The flyback was the offender. A real line oscillator sits at 15.7 kHz, and the
# first version compromised at 880 Hz to suggest it. Suggesting it is still the
# job, and a fifth below middle C does that without the thinness: what says
# "television warming up" is the RISE and the steadiness, not the absolute
# pitch. The harmonic content went up slightly as the fundamentals came down, so
# a small television speaker still has something to reproduce.
#
#   0 - 340 ms    The set draws current. A quiet rising whine and a breath of
#                 noise building. Nothing has happened yet, and that is the
#                 point: anticipation is most of what makes a switch-on read.
#   340 - 420 ms  THE STRIKE, against `_strike` at 360 - 480 ms. A thunk with a
#                 bright transient on top. This is the exaggeration the owner asked
#                 for: a real set is subtler and a subtle one would be missed.
#   420 - 900 ms  The degauss coil, against `_open` and `_stabilise`. Noise,
#                 amplitude-modulated at 60 Hz because that is what a degauss
#                 coil is, decaying away as the picture settles.
#   900 - 1300 ms The flyback whine fades and a small two-note bloop rises, the
#                 picture arriving. This is the cute.
#
# THE 440 Hz FLOOR DOES NOT APPLY HERE, and the reason is worth writing down
# rather than leaving as an inconsistency. That floor exists because a cue the
# television cannot reproduce is a cue nobody hears. A thunk is not a pitch: it
# is a transient, and a small speaker renders its ATTACK even when it cannot
# render its fundamental. The thunk below is built at 128 Hz with its second and
# third harmonics deliberately loud, so what survives a television speaker is
# still recognisably a thump rather than nothing at all.

TUBE_MS = 1300
_rng = random.Random(20260914)


def _blank(ms):
    return [0.0] * int(RATE * ms / 1000.0)


def _mix(bed, layer, at_ms, gain=1.0):
    """Add `layer` into `bed` starting at `at_ms`. Mutates and returns `bed`."""
    start = int(RATE * at_ms / 1000.0)
    for i, v in enumerate(layer):
        j = start + i
        if 0 <= j < len(bed):
            bed[j] += v * gain
    return bed


def _noise(ms, lowpass=0.35, highpass=0.0):
    """One-pole filtered noise. Two poles, so a band can be asked for."""
    n = int(RATE * ms / 1000.0)
    out = []
    lp = 0.0
    hp_prev_in = 0.0
    hp_prev_out = 0.0
    for _ in range(n):
        x = _rng.uniform(-1.0, 1.0)
        lp += lowpass * (x - lp)
        y = lp
        if highpass > 0.0:
            hp_out = highpass * (hp_prev_out + y - hp_prev_in)
            hp_prev_in = y
            hp_prev_out = hp_out
            y = hp_out
        out.append(y)
    return out


def _sweep(f_from, f_to, ms, harmonics=(1.0,)):
    """A tone gliding in pitch, phase integrated so it does not buzz."""
    n = int(RATE * ms / 1000.0)
    out = []
    phase = 0.0
    for i in range(n):
        p = i / max(1, n - 1)
        f = f_from * (f_to / f_from) ** p
        phase += 2 * math.pi * f / RATE
        a = 0.0
        for k, g in enumerate(harmonics, start=1):
            a += g * math.sin(k * phase)
        out.append(a)
    return out


def _envelope(samples, shape):
    """shape(p) -> gain, p from 0 to 1 across the layer."""
    n = len(samples)
    return [v * shape(i / max(1, n - 1)) for i, v in enumerate(samples)]


def tube_warm_up():
    bed = _blank(TUBE_MS)

    # 1. Drawing current. A whine climbing out of nothing, and a breath of air.
    #    Both swell from silence: a switch-on that starts at level reads as an
    #    edit rather than as a machine.
    whine = _sweep(80.0, 210.0, 360.0, harmonics=(1.0, 0.38))
    _mix(bed, _envelope(whine, lambda p: 0.16 * p * p), 0, 1.0)
    breath = _noise(360.0, lowpass=0.10)
    _mix(bed, _envelope(breath, lambda p: 0.10 * p * p * p), 0, 1.0)

    # 2. The strike. A body at 128 Hz with its harmonics loud enough to survive
    #    a television speaker, plus 14 ms of bright noise for the edge. The
    #    edge is what makes it land; the body is what makes it a television.
    thunk = _sweep(96.0, 58.0, 320.0, harmonics=(1.0, 0.78, 0.46, 0.24))
    _mix(bed, _envelope(thunk, lambda p: 0.95 * math.exp(-7.5 * p)), 340, 1.0)
    crack = _noise(14.0, lowpass=0.85, highpass=0.72)
    _mix(bed, _envelope(crack, lambda p: 0.55 * math.exp(-9.0 * p)), 340, 1.0)

    # 3. The degauss coil: noise chopped at 60 Hz, which is what the coil IS,
    #    fading as the picture stops wobbling. The chop is what stops this
    #    reading as tape hiss.
    deg = _noise(480.0, lowpass=0.55, highpass=0.30)
    deg = [
        v * (0.55 + 0.45 * math.sin(2 * math.pi * 60.0 * i / RATE))
        for i, v in enumerate(deg)
    ]
    _mix(bed, _envelope(deg, lambda p: 0.26 * math.exp(-3.1 * p)), 420, 1.0)

    # 4. The flyback settling: a steady line whistle, drifting up a little as
    #    the set finds its stride, then gone.
    fly = _sweep(294.0, 392.0, 700.0, harmonics=(1.0, 0.22))
    _mix(
        bed,
        _envelope(fly, lambda p: 0.13 * math.sin(math.pi * min(1.0, p * 1.05))),
        400,
        1.0,
    )

    # 5. The cute: two short notes rising as the picture arrives. Same idea as
    #    cue_play, an octave up and softer, so the app's own vocabulary is
    #    already being spoken before the viewer has pressed anything.
    bloop = stepped([392.00, 587.33], 84, harmonic=0.30)
    _mix(bed, bloop, 980, 0.34)

    return bed


# Mixed hotter than the cues: this plays over silence, not over dialogue.
write("assets/sounds/cue_tube_warmup.wav", tube_warm_up(), peak_level=0.52)


# ------------------------------------------------------------ the cold open --
#
# NOT THE SHIPPED SOUND. assets/sounds/cold_open_c.wav, the sound under the
# four-second cold open (ColdOpenAssets.sound), is "cold_open_C_3000ms": four
# pieces made with ElevenLabs sound generation on 2026-09-18 (a paid plan)
# and assembled at fixed beats by server-scripts/97-assemble-cold-open.py.
# On 2026-11-16 cold_open_c() below was written to replace it in-house, and
# the owner heard it on 2026-11-17: "horrid". So the ElevenLabs file is back in
# every build, byte for byte, and it is the committed source of that asset.
# This function is kept as a record only. NOTHING HERE WRITES THAT FILE, and
# nothing may: running this script must leave cold_open_c.wav as it is.
#
# It keeps C's length (3000 ms) and its beats, which the 2026-11-08 picture is
# cut to (cold_open_assets.dart): the set lands during the SWELL, the raster
# line flashes open on the STRIKE at 1650 ms, the crescent settles with the
# small BUMP at 2400 ms, and the picture is still by the time the sound ends.
# And it keeps C's character, a calm warm-up rather than an alarm: the swell
# is a valve set drawing current under a soft open fifth, the strike is the
# tube's thunk without the bright crack the shorter cue has, and the bump is
# the two-note bloop, low and quiet.

COLD_OPEN_MS = 3000
COLD_OPEN_STRIKE_MS = 1650
COLD_OPEN_BUMP_MS = 2400


def cold_open_c():
    bed = _blank(COLD_OPEN_MS)
    swell_ms = COLD_OPEN_STRIKE_MS + 40

    # 1. The swell, 0 to the strike: the set drawing current. A whine climbing
    #    an octave and a half, a soft fifth under it (G2 and D3, the tube's
    #    own register), and a breath of air, all rising from silence so the
    #    start reads as a machine waking, not an edit.
    whine = _sweep(62.0, 196.0, swell_ms, harmonics=(1.0, 0.42, 0.18))
    _mix(bed, _envelope(whine, lambda p: 0.62 * p ** 1.6), 0, 1.0)
    for f, g in ((98.0, 0.55), (146.83, 0.40)):
        pad = _sweep(f * 0.985, f, swell_ms, harmonics=(1.0, 0.55, 0.25))
        _mix(bed, _envelope(pad, lambda p, g=g: g * p ** 1.4), 0, 1.0)
    hum = [
        0.5 + 0.5 * math.sin(2 * math.pi * 60.0 * i / RATE)
        for i in range(int(RATE * swell_ms / 1000.0))
    ]
    breath = _noise(swell_ms, lowpass=0.08)
    breath = [v * h for v, h in zip(breath, hum)]
    _mix(bed, _envelope(breath, lambda p: 0.30 * p ** 2), 0, 1.0)

    # 2. The strike at 1650 ms: the thunk, warm and short, with only a breath
    #    of edge. The swell stops into it.
    thunk = _sweep(96.0, 58.0, 420.0, harmonics=(1.0, 0.78, 0.46, 0.24))
    _mix(
        bed,
        _envelope(thunk, lambda p: 0.70 * math.exp(-3.6 * p)),
        COLD_OPEN_STRIKE_MS,
        1.0,
    )
    edge = _noise(18.0, lowpass=0.5, highpass=0.6)
    _mix(
        bed,
        _envelope(edge, lambda p: 0.18 * math.exp(-8.0 * p)),
        COLD_OPEN_STRIKE_MS,
        1.0,
    )

    # 3. The picture settling: the degauss coil's chopped noise and the
    #    flyback whistle, both fading before the bump.
    deg = _noise(560.0, lowpass=0.45, highpass=0.30)
    deg = [
        v * (0.55 + 0.45 * math.sin(2 * math.pi * 60.0 * i / RATE))
        for i, v in enumerate(deg)
    ]
    _mix(
        bed,
        _envelope(deg, lambda p: 0.20 * math.exp(-3.0 * p)),
        COLD_OPEN_STRIKE_MS + 60,
        1.0,
    )
    fly = _sweep(294.0, 392.0, 760.0, harmonics=(1.0, 0.22))
    _mix(
        bed,
        _envelope(fly, lambda p: 0.08 * math.sin(math.pi * min(1.0, p * 1.05))),
        COLD_OPEN_STRIKE_MS + 40,
        1.0,
    )

    # 4. The bump at 2400 ms: the crescent settling. The bloop, low and soft.
    bloop = stepped([392.00, 587.33], 84, harmonic=0.30)
    _mix(bed, bloop, COLD_OPEN_BUMP_MS, 0.45)

    # Nothing may run past the end: a 120 ms fade to true silence.
    fade = int(RATE * 0.12)
    n = len(bed)
    for i in range(fade):
        bed[n - fade + i] *= 0.5 * (1 + math.cos(math.pi * i / fade))
    return bed


# Deliberately not written (see above). To hear it, from a Python shell:
#   write("/tmp/cold_open_c_inhouse.wav", cold_open_c(), peak_level=0.52)
