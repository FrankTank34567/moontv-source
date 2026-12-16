/// When an emergency alert may make a sound, and the one native door it
/// makes it through.
///
/// THE GATE ([decideAlertSound]) is the server scripts
/// docs/EMERGENCY-ALERTS-SPEC.md section 3, rule for rule. Every one of these
/// must hold, for every tone:
///
///  1. the alert is verified (FEMA's signature and chain, or NWS over TLS, or
///     Canada's NAAD feed, as the home checked it);
///  2. the tone fits the alert: `usEas` only for an EAS-coded US alert,
///     `caAttention` only for a Canadian one, `none` never sounds;
///  3. it is not a test or an exercise, and did not come off the radio;
///  4. it is active, and has not already sounded on this device (by id and
///     revision);
///  5. its type's sound is on (a forced type's as the home says; the
///     person's choice, or the home's default, for the others);
///  6. the app is not in demo mode, and this is not a preview or a sample.
///
/// WHY (47 CFR 11.45(a)): the EAS Attention Signal, "or a recording or
/// simulation thereof", may not be transmitted "in any circumstance other
/// than in an actual National, State or Local Area emergency or authorized
/// test". Rules 1 to 4 confine it to an actual alert issued for this
/// television's area, and tests are excluded outright; rule 6 keeps it out of
/// Settings' samples and the App Store demo. Settings' "Hear the sound" never
/// comes through here: it plays the chime, which is not a signal.
///
/// CANADA'S SIGNAL (`caAttention`) is the OFFICIAL recording (2026-11-17:
/// never an approximation), held to its own rule the same
/// way: NPAS Common Look and Feel Guidance 2.0, 8.4.5, "The Canadian Alerting
/// Attention Signal is only to be used for the purpose of bringing attention
/// to alerts issued through the NPAS, for testing, and for public education.
/// Use ... for any other purpose is strictly prohibited". So it passes the
/// same six rules, and rule 2 allows it only for a Canadian alert (the home
/// gives the key only to a verified, real Broadcast Immediately one); this
/// app never plays it for a test, a sample, a preview or the demo, never as
/// Settings' sample, and never for a US alert. Pelmorex's terms grant no
/// licence to bundle the file, so it is not in the app: the home fetched it
/// from Pelmorex and serves it as data, and the app keeps it only while its
/// bytes match the catalog's pinned SHA-256, checked again just before it
/// plays (emergency_alert_sound_assets.dart). Missing or not matching: the
/// chime plays instead (CLF 2.0, 8.4.2 allows "an alternative alert signal or
/// tone"), never the US signal ([AlertSoundPlayer.play]).
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../util/debug_output_mute.dart';
import 'emergency_alert.dart';
import 'emergency_alert_tones.dart';

/// Why an alert stays silent (one per rule of the gate).
enum AlertSoundRefusal {
  notVerified,
  toneDoesNotFit,
  testOrRadio,
  notActiveOrAlreadySounded,
  typeSoundOff,
  demoOrSample,
}

@immutable
class AlertSoundDecision {
  const AlertSoundDecision.play(AlertTone this.tone) : refusal = null;
  const AlertSoundDecision.silent(AlertSoundRefusal this.refusal) : tone = null;

  /// The tone to play, or null.
  final AlertTone? tone;
  final AlertSoundRefusal? refusal;

  bool get plays => tone != null;

  @override
  String toString() => plays ? 'play ${tone!.name}' : 'silent ${refusal!.name}';
}

/// The gate. [typeSoundOn] is the alert's type's sound after forcing and
/// the person's choice. [tone] is the sound key asked about (the alert's own
/// `tone` unless the catalog silenced it: AlertCatalog.toneOf).
AlertSoundDecision decideAlertSound(
  EmergencyAlert alert, {
  required bool typeSoundOn,
  required DateTime now,
  required bool alreadySounded,
  required bool demo,
  bool preview = false,
  AlertTone? tone,
}) {
  // 6. Never in the demo, a preview or a sample.
  if (demo || preview || alert.sample) {
    return const AlertSoundDecision.silent(AlertSoundRefusal.demoOrSample);
  }
  // 1. Verified.
  if (!alert.verified) {
    return const AlertSoundDecision.silent(AlertSoundRefusal.notVerified);
  }
  // 3. Not a test, an exercise or the radio.
  if (alert.test || alert.exercise || alert.source == 'radio' ||
      alert.source == 'test') {
    return const AlertSoundDecision.silent(AlertSoundRefusal.testOrRadio);
  }
  // 2. The tone fits the alert. Never the US signal for a Canadian alert,
  // never Canada's for a US one, and the US one only with a real SAME code.
  final key = tone ?? alert.tone;
  final fits = switch (key) {
    AlertTone.usEas => alert.easCoded && !alert.isCanadian,
    AlertTone.caAttention => alert.isCanadian,
    AlertTone.chime => true,
    AlertTone.none => false,
  };
  if (!fits) {
    return const AlertSoundDecision.silent(AlertSoundRefusal.toneDoesNotFit);
  }
  // 4. Active, and not sounded here before.
  if (!alert.isActiveAt(now) || alreadySounded) {
    return const AlertSoundDecision.silent(
        AlertSoundRefusal.notActiveOrAlreadySounded);
  }
  // 5. The type's sound.
  if (!typeSoundOn) {
    return const AlertSoundDecision.silent(AlertSoundRefusal.typeSoundOff);
  }
  return AlertSoundDecision.play(key);
}

/// The WAV of a GENERATED tone the gate allowed: the US signal, or the
/// chime. Only [decideAlertSound]'s answer and Settings' chime come here.
/// Canada's signal is never generated: `caAttention` without the official
/// recording is the chime.
Uint8List alertToneWav(AlertTone tone) => switch (tone) {
      AlertTone.usEas => encodeWav(usEasAttentionSignal()),
      AlertTone.caAttention ||
      AlertTone.chime ||
      AlertTone.none =>
        encodeWav(alertChime()),
    };

/// Plays one alert sound at a time through the app's own audio channel
/// (`moonfin/appletv_theme_music`, shared by tvOS and iOS: Flutter emits no
/// tvOS plugin registrant, so no pub plugin is used). The generated tones'
/// level is baked into the samples (about -10 dBFS); the official Canadian
/// recording is played as it was published. The native side (an
/// AVAudioPlayer built from the bytes, which reads a WAV or an mp3 alike)
/// plays it once and stops it on [stop].
class AlertSoundPlayer {
  AlertSoundPlayer._();

  static final AlertSoundPlayer instance = AlertSoundPlayer._();

  static const MethodChannel _channel =
      MethodChannel('moonfin/appletv_theme_music');

  /// Tests put a recorder here; nothing then reaches the native side, so a
  /// test can never make the Mac play a sound.
  @visibleForTesting
  static void Function(String event, AlertTone? tone)? debugSink;

  /// With [debugSink] set: the bytes the last play would have sent (the
  /// official recording for `caAttention`, else null for a generated tone).
  @visibleForTesting
  static Uint8List? debugLastRecording;

  /// The tone playing now, or null.
  AlertTone? get playing => _playing;
  AlertTone? _playing;

  /// Plays [tone]. For `caAttention`, [recording] is the official
  /// recording, already checked against the catalog's SHA-256
  /// (AlertSoundAssets.verified); without it the chime plays instead, never
  /// a generated imitation and never the US signal. [recording] is ignored
  /// for every other tone.
  Future<void> play(AlertTone tone, {Uint8List? recording}) async {
    final official =
        tone == AlertTone.caAttention && recording != null && recording.isNotEmpty
            ? recording
            : null;
    final sounds = tone == AlertTone.caAttention && official == null
        ? AlertTone.chime
        : tone;
    _playing = sounds;
    final sink = debugSink;
    if (sink != null) {
      debugLastRecording = official;
      sink('play', sounds);
      return;
    }
    // The test remote's silent mode (diagnostic builds only).
    if (DebugOutputMute.on) return;
    try {
      // The key is still `wav` for the native side: it hands whatever bytes
      // come to AVAudioPlayer(data:), which reads the mp3 as well.
      await _channel.invokeMethod<void>('playAlertSound', <String, Object>{
        'wav': official ?? alertToneWav(sounds),
        'volume': 1.0,
      });
    } catch (_) {
      // No native side (a platform without the channel): silent.
    }
  }

  Future<void> stop() async {
    if (_playing == null) return;
    _playing = null;
    final sink = debugSink;
    if (sink != null) {
      sink('stop', null);
      return;
    }
    try {
      await _channel.invokeMethod<void>('stopAlertSound');
    } catch (_) {}
  }
}
