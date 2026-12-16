import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';

import '../../../l10n/app_localizations.dart';
import '../../../playback/adaptive_quality_service.dart';
import '../../widgets/track_selector_dialog.dart';
import '../../widgets/video_quality_labels.dart';

/// The Apple TV player's Picture quality list (the owner 2026-11-14: "Also there is
/// no quality control on the Apple tv side"). Opened from the drawer's
/// Picture quality control ([LiveOverlayControl.quality]) on the live host
/// and on the film and recording host, so both offer the same list.
///
/// The same choices and words as the iPhone and iPad player's menu and
/// Settings ([VideoQuality.values], [videoQualityLabel], with
/// [videoQualityDetail] under each, as Settings shows them): Automatic, then
/// Best available (the full picture) and the fixed sizes down to Lowest. In
/// the television's own list style, the one Subtitles and Audio open
/// ([TrackSelectorDialog], a question box over the picture).
///
/// What a row does differs from the phone on purpose: a choice here is FOR
/// THIS PLAYBACK ([AdaptiveQualityService.chooseForThisPlay]). A fixed size
/// holds until another programme or film starts, and Automatic never moves
/// it; the device's own choice in Settings is untouched. The picture starts
/// again at its place at the new size.
abstract final class TvQualityMenu {
  static AdaptiveQualityService? get _service =>
      GetIt.instance.isRegistered<AdaptiveQualityService>()
          ? GetIt.instance<AdaptiveQualityService>()
          : null;

  /// Whether the control is offered for [resolution]: something playing from
  /// the server whose size can be asked for. Not a downloaded file (it plays
  /// as it is), not a live channel's own quality ladder away from home (its
  /// player moves between the ladder's sizes by itself), not a channel read
  /// straight from the house (Ship Watch in the device's palette,
  /// [StreamResolutionResult.houseLiveStream]: one address at every size,
  /// so a choice could change nothing, and a list that does nothing is not
  /// offered; 2026-12-03).
  static bool offeredFor(StreamResolutionResult? resolution) =>
      _service != null &&
      resolution != null &&
      !resolution.isLocalMedia &&
      !resolution.liveLadder &&
      !resolution.houseLiveStream;

  /// The choice in force, in the list's words, for the control's VoiceOver
  /// value.
  static String? valueLabel(BuildContext context) {
    final service = _service;
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    return service == null || l10n == null
        ? null
        : videoQualityLabel(l10n, service.effectiveChoice);
  }

  /// Opens the list over the picture and applies the row chosen. [opened]
  /// and [closed] are the host's (its stage's sheet state and its focus):
  /// the same calls its Subtitles and Audio lists make around the box.
  /// [say] is the host's short line, for a choice what plays cannot take (a
  /// recording still being made plays from its own file at its own size).
  static Future<void> show(
    BuildContext context, {
    VoidCallback? opened,
    VoidCallback? closed,
    ValueChanged<String>? say,
  }) async {
    final service = _service;
    if (service == null) return;
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        lookupAppLocalizations(const Locale('en'));
    const options = VideoQuality.values;
    final current = service.effectiveChoice;
    opened?.call();
    final row = await TrackSelectorDialog.show(
      context,
      title: l10n.videoQualityTitle,
      options: [
        for (final q in options)
          TrackOption(
            label: videoQualityLabel(l10n, q),
            subtitle: videoQualityDetail(l10n, q),
          ),
      ],
      selectedIndex: options.indexOf(current),
      useRootNavigator: false,
    );
    closed?.call();
    if (row == null || row < 0 || row >= options.length) return;
    final picked = options[row];
    if (picked == current) return;
    final applied = await service.chooseForThisPlay(picked);
    if (!applied) say?.call(l10n.videoQualityRecordingOwnQuality);
  }
}
