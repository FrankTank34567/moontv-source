import 'package:playback_core/playback_core.dart' show VideoQuality;

import '../../l10n/app_localizations.dart';

/// Plain names for the picture quality choices (Settings and the player's
/// quality menu say the same words).
String videoQualityLabel(AppLocalizations l10n, VideoQuality q) => switch (q) {
      VideoQuality.automatic => l10n.videoQualityAutomatic,
      VideoQuality.best => l10n.videoQualityBest,
      VideoQuality.high => l10n.videoQualityHigh,
      VideoQuality.medium => l10n.videoQualityMedium,
      VideoQuality.low => l10n.videoQualityLow,
      VideoQuality.lowest => l10n.videoQualityLowest,
    };

/// The one-line explanation under each choice.
String videoQualityDetail(AppLocalizations l10n, VideoQuality q) => switch (q) {
      VideoQuality.automatic => l10n.videoQualityAutomaticDetail,
      VideoQuality.best => l10n.videoQualityBestDetail,
      VideoQuality.high => l10n.videoQualityHighDetail,
      VideoQuality.medium => l10n.videoQualityMediumDetail,
      VideoQuality.low => l10n.videoQualityLowDetail,
      VideoQuality.lowest => l10n.videoQualityLowestDetail,
    };
