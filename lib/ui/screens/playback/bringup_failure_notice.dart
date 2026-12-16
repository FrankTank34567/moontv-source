import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';

import '../../../data/services/log_service.dart';
import '../../../l10n/app_localizations.dart';
import '../../../playback/failure/apple_tv_cannot_play.dart';

/// What a viewer is told when a film, an episode or a recording could not be
/// started (PB-2, BEST-PRACTICES-AUDIT-2026-09-24.md).
///
/// A failed [PlaybackBringupState] carries a code in `error` (`playerError`,
/// `recoveryFailed`, `resolveFailed`, `mediaNotReady`,
/// `startupRecoveryAborted`, or an exception's type name) and the player's or
/// the server's own wording in `detail`. Neither is for the screen: every
/// code reads as the same plain sentence, because what the viewer can do
/// about it is the same (go back), and the words behind it go to the
/// diagnostic log, where [LogService] redacts addresses and credentials.
abstract final class BringupFailureNotice {
  /// The English copy, for a screen mounted without localisations (every
  /// widget test that builds a bare `MaterialApp`).
  static const String sentenceEn = "This couldn't be played right now.";
  /// The remote's button is Back everywhere in the app; never Menu.
  static const String backHintEn = 'Press Back to go back.';

  static AppLocalizations? _l10n(BuildContext context) =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  /// The television itself cannot play (`AppleTvCannotPlay`): what to do
  /// about it, in household words. the owner 2026-11-02, after an evening when
  /// nothing played until the Apple TV and the receiver were restarted.
  static const String cannotPlayEn =
      'This Apple TV cannot play video right now. Restart it: hold Back and '
      'TV together until the light blinks. Then turn the TV and the receiver '
      'off and on.';

  /// The one sentence, whatever [PlaybackBringupState.error] says; the
  /// television's own notice while [AppleTvCannotPlay] stands.
  static String sentence(BuildContext context) {
    if (AppleTvCannotPlay.instance.tripped) {
      return _l10n(context)?.appleTvCannotPlay ?? cannotPlayEn;
    }
    return _l10n(context)?.playbackCouldNotPlay ?? sentenceEn;
  }

  /// How to leave, the line every failure card ends with.
  static String backHint(BuildContext context) =>
      _l10n(context)?.failureBackHint ?? backHintEn;

  /// The code and the words behind it, in the diagnostic report (category
  /// playback, warning). A no-op when there is no log to write to.
  static void log(PlaybackBringupState state, {required String surface}) {
    if (state.phase != PlaybackBringupPhase.failed) return;
    if (!GetIt.instance.isRegistered<LogService>()) return;
    final code = state.error;
    final detail = state.detail;
    GetIt.instance<LogService>().playback(
      '$surface bring-up failed: '
      'code=${code == null || code.isEmpty ? '-' : code} '
      'item=${state.itemId ?? '-'} '
      'method=${state.playMethod ?? '-'}',
      level: LogLevel.warning,
      error: detail == null || detail.isEmpty ? null : detail,
    );
  }
}
