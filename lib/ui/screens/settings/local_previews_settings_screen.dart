import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../../data/services/plugin_sync_service.dart';
import '../../../l10n/app_localizations.dart';
import '../../widgets/settings/settings_section_header.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/device_performance.dart';
import '../../../util/platform_detection.dart';
import '../../../util/trailer_sources.dart' show trailerCaptionsApplyHere;
import '../../widgets/adaptive/adaptive_list_section.dart';
import '../../widgets/settings/clean_settings_typography.dart';
import '../../widgets/settings/preference_tiles.dart';
import 'settings_app_bar.dart';

/// Why the media bar trailer is off out of the box, said in the settings rather
/// than only in a code comment: the crossfade into the trailer flashes on some
/// Macs, two attempted fixes each produced a different strobe, and the cause is
/// in native texture compositing (see [UserPreferences.mediaBarTrailerPreview]).
/// A randomly flashing full-screen layer is a photosensitive-seizure risk, so
/// the owner has to be able to turn it back on *knowingly* -- which means the
/// switch stays visible and says what it is, rather than being hidden or
/// dressed up as a performance option.
// TODO(l10n): plain English until a build can regenerate AppLocalizations.
const String _kTrailerPreviewSafetyNote =
    'Off to start with: on some Macs the fade into the trailer flashes, which '
    'is a risk if you are sensitive to flashing images. Turn it on if you want '
    'it, and back off if you see any flicker.';

/// The Trailer Preview row's subtitle: [what] it does, and on a Mac the
/// safety note ([_kTrailerPreviewSafetyNote]).
@visibleForTesting
String trailerPreviewSubtitle(String what) => PlatformDetection.isMacOS
    ? '$what. $_kTrailerPreviewSafetyNote'
    : what;

class LocalPreviewsSettingsScreen extends StatelessWidget {
  const LocalPreviewsSettingsScreen({super.key});

  void _pushSync() {
    final syncService = GetIt.instance<PluginSyncService>();
    if (syncService.pluginAvailable) {
      syncService.pushSettings(GetIt.instance<MediaServerClient>());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // The switch would otherwise read as on while nothing plays, so say why.
    final heldBack =
        GetIt.instance<UserPreferences>().resolveDevicePerformanceTier() ==
        DevicePerformanceTier.reduced;
    return withCleanSettingsTypography(
      context,
      Scaffold(
        appBar: buildSettingsAppBar(context, Text(l10n.localPreviews)),
        body: ListView(
          children: [
            SettingsSectionHeader(l10n.localPreviews),
            adaptiveListSection(
              children: [
                SwitchPreferenceTile(
                  preference: UserPreferences.mediaBarTrailerPreview,
                  title: l10n.trailerPreview,
                  // The localised half still describes what the switch does;
                  // the English half says why it starts off. Both are shown in
                  // both states, because the reason outlives the device tier.
                  // The flashing note is about Macs, so only a Mac shows it
                  // (the owner, 2026-11-21); elsewhere the line says what the
                  // switch does and nothing else.
                  subtitle: trailerPreviewSubtitle(
                    heldBack
                        ? l10n.trailerPreviewHeldBack
                        : l10n.autoPlayTrailers,
                  ),
                  icon: Icons.movie_outlined,
                  onChanged: _pushSync,
                ),
                SwitchPreferenceTile(
                  preference: UserPreferences.mediaBarTrailerAudio,
                  title: l10n.trailerAudio,
                  subtitle: l10n.enableTrailerAudio,
                  icon: Icons.volume_up,
                  onChanged: _pushSync,
                ),
                // Only YouTube's embedded player reads it (settings audit
                // 2026-11-21): never on the Apple TV or in the store build.
                if (trailerCaptionsApplyHere)
                SwitchPreferenceTile(
                  preference: UserPreferences.mediaBarTrailerCaptions,
                  title: l10n.trailerCaptions,
                  subtitle: l10n.trailerCaptionsDescription,
                  icon: Icons.closed_caption_outlined,
                  onChanged: _pushSync,
                ),
                // A card's preview starts on focus, which a touch screen
                // never gives a card (Home reads them only off the phone
                // layout), so not on iPhone or iPad (the owner, 2026-11-21).
                if (!PlatformDetection.useMobileUi) ...[
                SwitchPreferenceTile(
                  preference: UserPreferences.episodePreviewEnabled,
                  title: l10n.mediaPreview,
                  subtitle: l10n.mediaPreviewDescription,
                  icon: Icons.ondemand_video,
                  onChanged: _pushSync,
                ),
                SwitchPreferenceTile(
                  preference: UserPreferences.previewAudioEnabled,
                  title: l10n.previewAudio,
                  subtitle: l10n.enablePreviewAudio,
                  icon: Icons.volume_up,
                  onChanged: _pushSync,
                ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
