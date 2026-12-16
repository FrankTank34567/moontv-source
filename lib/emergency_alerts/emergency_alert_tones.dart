/// The sounds an emergency alert makes that the app generates at run time:
/// the US attention signal and the app's own chime. No audio file is
/// bundled: each is computed from sine waves when it is needed and handed to
/// the native player as a WAV in memory. Canada's signal is NOT generated:
/// it is the official recording, fetched from the home as data
/// (emergency_alert_sound_assets.dart).
///
/// THE LAW, AND WHY EACH SOUND EXISTS.
///
/// * The US EAS Attention Signal ([usEasAttentionSignal]) is 853 Hz and
///   960 Hz sounded together (47 CFR 11.31(a)(2)). 47 CFR 11.45(a) forbids
///   transmitting "the EAS codes or the EAS Attention Signal, or a recording
///   or simulation thereof, in any circumstance other than in an actual
///   National, State or Local Area emergency or authorized test". So this
///   generator is only ever called by the gate in `emergency_alert_sound.dart`,
///   for a real, verified, EAS-coded US alert issued for this television's
///   own area, never a test, a sample, a preview or the demo. It is never
///   paired with the SAME header bursts (this app makes no SAME tones at all).
///
/// * Canada's Alerting Attention Signal is not here (2026-11-17: the official
///   recording, never an approximation). The earlier run-time approximation of its two
///   chords is gone; the official Pelmorex recording is fetched from the
///   home and checked against its pinned SHA-256
///   (emergency_alert_sound_assets.dart), and the chime stands in when it is
///   missing or does not match.
///
/// * The app's own chime ([alertChime]): two gentle notes one after the
///   other, F5 then D5, never together, nowhere near 853, 960 or 1050 Hz
///   (1050 Hz is the NOAA Weather Radio warning alarm tone). It is what
///   "Hear the sound" plays in Settings, so a person can learn what "sound
///   on" means without ever hearing, or anyone simulating, the real signal.
///   It is also the sound of a real alert the server marks `chime`.
library;

import 'dart:math' as math;
import 'dart:typed_data';

/// The rate every generated alert sound is made at. 22.05 kHz covers the
/// highest tone (960 Hz) many times over and keeps the 8 s buffer small for
/// the older Apple TV.
const int kAlertSampleRate = 22050;

/// The longest the attention signals run (spec section 3: at most 8 s).
const Duration kAttentionSignalLength = Duration(seconds: 8);

/// The US attention signal's two frequencies (47 CFR 11.31(a)(2)).
const double kUsEasLow = 853;
const double kUsEasHigh = 960;

/// NOAA Weather Radio's warning alarm tone: kept out of the chime too.
const double kNwrAlarm = 1050;

/// The chime's two notes, in order (F5, D5).
const double kChimeFirst = 698.46;
const double kChimeSecond = 587.33;

/// Peak level of every sound: well below full scale (about -10 dBFS), so it
/// is clearly heard without ever being the loudest thing the set can do.
const double kAlertPeak = 0.3;

/// The chime is quieter still: it is a gentle sound.
const double kChimePeak = 0.22;

const Duration _fade = Duration(milliseconds: 50);

int _samples(Duration d) => (d.inMicroseconds * kAlertSampleRate) ~/ 1000000;

/// The US EAS attention signal: 853 Hz plus 960 Hz, summed, for [length]
/// (never more than 8 s), with a short fade in and out. See the library
/// comment for the only circumstance it may be played in.
Float64List usEasAttentionSignal({Duration length = kAttentionSignalLength}) {
  final capped = length > kAttentionSignalLength ? kAttentionSignalLength : length;
  final n = _samples(capped);
  final out = Float64List(n);
  final w1 = 2 * math.pi * kUsEasLow / kAlertSampleRate;
  final w2 = 2 * math.pi * kUsEasHigh / kAlertSampleRate;
  for (var i = 0; i < n; i++) {
    out[i] = kAlertPeak * 0.5 * (math.sin(w1 * i) + math.sin(w2 * i));
  }
  _applyFades(out, _samples(_fade));
  return out;
}

/// The two-note chime: F5 for 0.45 s, a short silence, then D5 for 0.6 s,
/// each a soft bell (quick rise, slow fall). One note at a time, always.
Float64List alertChime() {
  final first = _samples(const Duration(milliseconds: 450));
  final gap = _samples(const Duration(milliseconds: 80));
  final second = _samples(const Duration(milliseconds: 600));
  final out = Float64List(first + gap + second);
  void note(int start, int length, double freq) {
    final attack = _samples(const Duration(milliseconds: 12));
    final release = _samples(const Duration(milliseconds: 40));
    for (var i = 0; i < length; i++) {
      final t = i / kAlertSampleRate;
      var env = math.exp(-t / 0.22);
      if (i < attack) env *= i / attack;
      if (length - i <= release) env *= (length - i) / release;
      out[start + i] =
          kChimePeak * env * math.sin(2 * math.pi * freq * i / kAlertSampleRate);
    }
  }

  note(0, first, kChimeFirst);
  note(first + gap, second, kChimeSecond);
  return out;
}

/// Where each note of [alertChime] starts and ends, in samples, for tests.
List<(int start, int end, double freq)> alertChimeNotes() {
  final first = _samples(const Duration(milliseconds: 450));
  final gap = _samples(const Duration(milliseconds: 80));
  final second = _samples(const Duration(milliseconds: 600));
  return <(int, int, double)>[
    (0, first, kChimeFirst),
    (first + gap, first + gap + second, kChimeSecond),
  ];
}

void _applyFades(Float64List s, int fade) {
  final n = s.length;
  final f = math.min(fade, n ~/ 2);
  for (var i = 0; i < f; i++) {
    final g = i / f;
    s[i] *= g;
    s[n - 1 - i] *= g;
  }
}

/// 16-bit mono PCM WAV of [samples] (each -1..1).
Uint8List encodeWav(Float64List samples, {int sampleRate = kAlertSampleRate}) {
  final dataBytes = samples.length * 2;
  final b = ByteData(44 + dataBytes);
  void ascii(int at, String s) {
    for (var i = 0; i < s.length; i++) {
      b.setUint8(at + i, s.codeUnitAt(i));
    }
  }

  ascii(0, 'RIFF');
  b.setUint32(4, 36 + dataBytes, Endian.little);
  ascii(8, 'WAVE');
  ascii(12, 'fmt ');
  b.setUint32(16, 16, Endian.little);
  b.setUint16(20, 1, Endian.little); // PCM
  b.setUint16(22, 1, Endian.little); // mono
  b.setUint32(24, sampleRate, Endian.little);
  b.setUint32(28, sampleRate * 2, Endian.little);
  b.setUint16(32, 2, Endian.little);
  b.setUint16(34, 16, Endian.little);
  ascii(36, 'data');
  b.setUint32(40, dataBytes, Endian.little);
  for (var i = 0; i < samples.length; i++) {
    final v = (samples[i].clamp(-1.0, 1.0) * 32767).round();
    b.setInt16(44 + i * 2, v, Endian.little);
  }
  return b.buffer.asUint8List();
}

/// The power of [freq] in [samples] (Goertzel), normalised so a full-scale
/// sine over the window reads about 0.25. For tests and checks only.
double tonePower(Float64List samples, double freq,
    {int start = 0, int? end, int sampleRate = kAlertSampleRate}) {
  final stop = end ?? samples.length;
  final n = stop - start;
  if (n <= 0) return 0;
  final w = 2 * math.pi * freq / sampleRate;
  final coeff = 2 * math.cos(w);
  var s1 = 0.0, s2 = 0.0;
  for (var i = start; i < stop; i++) {
    final s0 = samples[i] + coeff * s1 - s2;
    s2 = s1;
    s1 = s0;
  }
  final power = s1 * s1 + s2 * s2 - coeff * s1 * s2;
  return power / (n * n);
}
