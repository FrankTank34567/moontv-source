/// The Apple TV's caption styles, one press from the player's Subtitles list
/// (plan .spec/TVOS27-FULL-ADOPTION-PLAN-2026-09-24.md, batch D4; TODO.md "A
/// caption-style chooser in the Subtitles control").
///
/// Settings already lists the styles with a sample of each
/// (lib/ui/screens/settings/system_caption_styles_screen.dart, batch D1). Over
/// the picture the same choice is a last row of the Subtitles list, "Apple TV
/// caption style", naming the style in use; choosing it opens the styles by
/// name, the one in use marked, and picking one asks the Apple TV to use it.
/// The picture behind is the sample.
///
/// The row is offered only where choosing changes what this app draws: on the
/// Apple TV, while subtitles follow the Apple TV's style (otherwise the choice
/// would change other apps and nothing here), and when there are at least two
/// styles to choose between. Whether tvOS lets this app change the style has
/// not been tried on a box; if it says no, the viewer is told in plain words.
library;

import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';

import '../../../l10n/app_localizations.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/idiom/apple_tv_accessibility.dart';
import '../../../util/idiom/caption_profiles.dart';
import '../../../util/platform_detection.dart';
import '../../widgets/floating_notification.dart';
import '../../widgets/track_selector_dialog.dart';

class PlayerSubtitleStyleChoice {
  PlayerSubtitleStyleChoice._();

  /// How long the Subtitles list waits for the styles before it opens
  /// without the row. The list is a press away from the viewer; it never
  /// waits on the styles longer than this.
  static const Duration readLimit = Duration(milliseconds: 400);

  /// Test seams: the styles' source and whether this is the Apple TV.
  @visibleForTesting
  static CaptionProfileSource? debugSource;
  @visibleForTesting
  static bool? debugIsAppleTV;

  static CaptionProfileSource get _source =>
      debugSource ?? AppleTvAccessibility.instance;

  /// The styles to offer as the list's last row, or null when there is no
  /// row: not the Apple TV, subtitles keep the app's own look, fewer than two
  /// styles, or the styles did not answer within [readLimit].
  static Future<CaptionProfiles?> offered({UserPreferences? prefs}) async {
    if (!(debugIsAppleTV ?? PlatformDetection.isAppleTV)) return null;
    final p = prefs ?? GetIt.instance<UserPreferences>();
    if (!p.get(UserPreferences.subtitlesFollowSystemStyle)) return null;
    CaptionProfiles? profiles;
    try {
      profiles = await _source.listCaptionProfiles().timeout(readLimit);
    } catch (_) {
      return null;
    }
    if (profiles == null || profiles.profiles.length < 2) return null;
    return profiles;
  }

  /// The row itself: what it is, and the style in use under it.
  static TrackOption row(AppLocalizations l10n, CaptionProfiles profiles) {
    String? inUse;
    for (final p in profiles.profiles) {
      if (p.active) {
        inUse = p.name;
        break;
      }
    }
    return TrackOption(label: l10n.systemCaptionStyles, subtitle: inUse);
  }

  /// The styles by name, the one in use marked; a pick asks the Apple TV to
  /// use it. Returns once the viewer has chosen or backed out. A style the
  /// Apple TV refuses, or one gone since the list was read, is said in a
  /// floating notification; nothing else is.
  static Future<void> choose(
    BuildContext context,
    CaptionProfiles profiles, {
    bool useRootNavigator = false,
  }) async {
    final l10n = AppLocalizations.of(context);
    final list = profiles.profiles;
    final activeRow = list.indexWhere((p) => p.active);
    final picked = await TrackSelectorDialog.show(
      context,
      title: l10n.systemCaptionStyles,
      options: [for (final p in list) TrackOption(label: p.name)],
      selectedIndex: activeRow < 0 ? null : activeRow,
      useRootNavigator: useRootNavigator,
    );
    if (picked == null || picked < 0 || picked >= list.length) return;
    final profile = list[picked];
    if (profile.active) return;
    final outcome = await _source.setCaptionProfile(profile.id);
    if (!context.mounted) return;
    final notice = switch (outcome) {
      CaptionProfileSetOutcome.accepted => null,
      CaptionProfileSetOutcome.notAccepted => l10n.systemCaptionStyleNotAccepted,
      CaptionProfileSetOutcome.unknownStyle => l10n.systemCaptionStyleGone,
    };
    if (notice != null) FloatingNotification.show(context, '', notice, null);
  }
}
