import 'dart:ui' show Locale;

import 'package:flutter/widgets.dart' show BuildContext, Localizations;

import '../l10n/app_localizations.dart';

/// What the Apple TV engine's "Sharper picture" stage is doing for the
/// session that is open right now, as the `sharperPicture` event carries it
/// up from `AetherPlayerWrapper` (tvOS 27 plan E2).
///
/// the owner, 2026-09-25: *"How will we know it's working? The expanded guide line
/// shows it's active right next to the video quality and audio quality
/// lines?"* So this is read LIVE off the engine, never guessed from the
/// setting: the setting says what was asked for, the engine says what it
/// did, and the two differ on a 1080i channel, on a hot box, and on the day
/// the processor refuses a frame.
///
/// [reason] is the engine's own token (`setting`, `native-route`,
/// `unavailable`, `no-factor`, `fits-display`, `pixfmt`, `no-iosurface`,
/// `thermal`, `memory`, `slow`, `stall`, `display-drops`, `timeout`,
/// `error`, `start-failed`, `unusable`); [sharperPictureLine] turns it into
/// words. It
/// is architecture, so it never reaches the screen as it is.
class SharperPictureStatus {
  const SharperPictureStatus({
    required this.isOn,
    this.reason = '',
    this.factor = 0,
    this.sourceWidth = 0,
    this.sourceHeight = 0,
  });

  /// From the wire map of a `sharperPicture` event. Null for `state: none`,
  /// which the wrapper sends when nothing is loaded (teardown).
  static SharperPictureStatus? fromWire(Map<String, dynamic> map) {
    final state = map['state']?.toString();
    if (state != 'on' && state != 'off') return null;
    return SharperPictureStatus(
      isOn: state == 'on',
      reason: map['reason']?.toString() ?? '',
      factor: _toDouble(map['factor']),
      sourceWidth: _toInt(map['sourceWidth']),
      sourceHeight: _toInt(map['sourceHeight']),
    );
  }

  final bool isOn;
  final String reason;
  final double factor;
  final int sourceWidth;
  final int sourceHeight;

  static double _toDouble(Object? v) =>
      v is num ? v.toDouble() : double.tryParse('$v') ?? 0;
  static int _toInt(Object? v) => v is num ? v.toInt() : int.tryParse('$v') ?? 0;

  @override
  bool operator ==(Object other) =>
      other is SharperPictureStatus &&
      other.isOn == isOn &&
      other.reason == reason &&
      other.factor == factor &&
      other.sourceWidth == sourceWidth &&
      other.sourceHeight == sourceHeight;

  @override
  int get hashCode =>
      Object.hash(isOn, reason, factor, sourceWidth, sourceHeight);

  @override
  String toString() =>
      'SharperPictureStatus(${isOn ? 'on' : 'off'} reason=$reason '
      'factor=$factor src=${sourceWidth}x$sourceHeight)';
}

/// A factor as people say it: `2x`, `1.5x`, never `2.0x`.
String sharperPictureFactorText(double factor) {
  if (factor == factor.roundToDouble()) return '${factor.round()}x';
  return '${factor}x';
}

/// The one plain-words line for the live TV detail (and the film and
/// recording info, which share the component): what "Sharper picture" is
/// doing for the picture on the screen, in the same style as the picture
/// and sound words next to it. Null when nothing has been said yet for this
/// session, and then no line is drawn rather than a guess.
///
/// Rule 13: plain words, never the architecture. Each engine token maps to
/// what a viewer can act on or understand:
/// - `setting`: they switched it off, and Settings is where it comes back.
/// - `no-factor` at full HD or above, and `fits-display`: the picture is
///   already as sharp as the set can show; nothing to gain.
/// - `unavailable`: this Apple TV has no such processor at all; `unusable`:
///   it has one that refuses every frame (the engine tried every way of
///   offering the frame and every factor, and remembers for the session).
/// - `native-route`, `pixfmt`, `no-iosurface`, and `no-factor` for an odd
///   small size: this kind of video is not one it can work on.
/// - `thermal`, `memory`, `slow`, `stall`, `display-drops`, `timeout`: the
///   box tried and could not keep up, so it went back to normal.
/// - `error`, `start-failed`: it stopped working on this programme.
/// - anything else: plainly off.
String? sharperPictureLine(AppLocalizations l10n, SharperPictureStatus? status) {
  if (status == null) return null;
  if (status.isOn) {
    return l10n.sharperPictureLineOn(sharperPictureFactorText(status.factor));
  }
  switch (status.reason) {
    case 'setting':
      return l10n.sharperPictureLineOffSetting;
    case 'fits-display':
      return l10n.sharperPictureLineOffAlreadySharp;
    case 'no-factor':
      return status.sourceWidth >= 1920 || status.sourceHeight >= 1080
          ? l10n.sharperPictureLineOffAlreadySharp
          : l10n.sharperPictureLineOffKind;
    case 'unavailable':
    case 'unusable':
      return l10n.sharperPictureLineOffAppleTv;
    case 'native-route':
    case 'pixfmt':
    case 'no-iosurface':
      return l10n.sharperPictureLineOffKind;
    case 'thermal':
    case 'memory':
    case 'slow':
    case 'stall':
    case 'display-drops':
    case 'timeout':
      return l10n.sharperPictureLineOffKeepUp;
    case 'error':
    case 'start-failed':
      return l10n.sharperPictureLineOffStopped;
    default:
      return l10n.sharperPictureLineOff;
  }
}

/// [sharperPictureLine] for a host's build: the app's localizations when
/// the tree has them, English otherwise, which is the same fallback the
/// live overlay uses for its own words. A host test that pumps without the
/// app delegates must not lose the whole screen to a null check here.
String? sharperPictureLineFor(
  BuildContext context,
  SharperPictureStatus? status,
) {
  final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations) ??
      lookupAppLocalizations(const Locale('en'));
  return sharperPictureLine(l10n, status);
}
