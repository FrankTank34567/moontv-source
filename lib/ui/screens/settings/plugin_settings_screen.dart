import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../data/services/plugin_sync_service.dart';
import '../../../util/system_motion.dart';
import '../../widgets/adaptive/adaptive_dialog.dart';
import '../../widgets/adaptive/adaptive_list_section.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/settings/clean_settings_typography.dart';
import '../../widgets/settings/preference_tiles.dart';
import '../../../l10n/app_localizations.dart';
import '../../../util/focus/named_focus_node.dart';
import '../../widgets/app_glass_button.dart';

class PluginSettingsSection extends StatefulWidget {
  const PluginSettingsSection({super.key});

  @override
  State<PluginSettingsSection> createState() => _PluginSettingsSectionState();
}

class _PluginSettingsSectionState extends State<PluginSettingsSection> {
  late final PluginSyncService _syncService;
  bool _profileSyncBusy = false;

  @override
  void initState() {
    super.initState();
    _syncService = GetIt.instance<PluginSyncService>();
    _syncService.addListener(_onSyncStateChanged);
    _refreshPluginStatus();
  }

  @override
  void dispose() {
    _syncService.removeListener(_onSyncStateChanged);
    super.dispose();
  }

  void _onSyncStateChanged() {
    if (!mounted) return;
    setState(() {});
  }

  Future<void> _refreshPluginStatus() async {
    if (!GetIt.instance.isRegistered<MediaServerClient>()) return;
    final client = GetIt.instance<MediaServerClient>();
    await _syncService.refreshAvailability(client);
  }

  String _profileLabel(String profile, AppLocalizations l10n) {
    switch (profile) {
      case 'global':
        return l10n.global;
      case 'desktop':
        return l10n.desktop;
      case 'mobile':
        return l10n.mobile;
      case 'tv':
        return l10n.tv;
      default:
        return profile;
    }
  }

  Future<void> _pullSelectedProfile() async {
    if (_profileSyncBusy || !_syncService.pluginAvailable) return;
    if (!GetIt.instance.isRegistered<MediaServerClient>()) return;

    setState(() => _profileSyncBusy = true);
    final client = GetIt.instance<MediaServerClient>();
    final profile = _syncService.selectedCustomizationProfile;
    final ok = await _syncService.pullSettingsForProfile(
      client,
      profile: profile,
    );

    if (!mounted) return;
    setState(() => _profileSyncBusy = false);
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          ok
              ? l10n.loadedProfileSettings(_profileLabel(profile, l10n))
              : l10n.failedToLoadProfileSettings(_profileLabel(profile, l10n)),
        ),
      ),
    );
  }

  Future<void> _pushSelectedProfile() async {
    if (_profileSyncBusy || !_syncService.pluginAvailable) return;
    if (!GetIt.instance.isRegistered<MediaServerClient>()) return;

    setState(() => _profileSyncBusy = true);
    final client = GetIt.instance<MediaServerClient>();
    final profile = _syncService.selectedCustomizationProfile;
    await _syncService.pushSettingsForProfile(
      client,
      profile: profile,
      force: true,
    );

    if (!mounted) return;
    setState(() => _profileSyncBusy = false);
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          l10n.syncedSettingsToProfile(_profileLabel(profile, l10n)),
        ),
      ),
    );
  }

  Future<void> _resetSelectedProfile() async {
    if (_profileSyncBusy || !_syncService.pluginAvailable) return;
    if (!GetIt.instance.isRegistered<MediaServerClient>()) return;

    final l10n = AppLocalizations.of(context);
    final profile = _syncService.selectedCustomizationProfile;
    final label = _profileLabel(profile, l10n);

    final confirmed = await showFocusRestoringDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog.adaptive(
        title: Text(l10n.resetProfileTitle(label)),
        content: Text(
          profile == 'global'
              ? l10n.resetGlobalProfileDescription
              : l10n.resetProfileDescription(label),
        ),
        actions: [
          // Focused on open, so a remote lands on the harmless action rather
          // than on the dialog scope, where the first press would go on waking
          // focus up instead of moving between the two.
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(dialogContext, false),
            autofocus: true,
            focusRingColor: AppColorScheme.accent,
            child: Text(l10n.cancel),
          ),
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(dialogContext, true),
            isDestructive: true,
            focusRingColor: AppColorScheme.accent,
            child: Text(l10n.reset),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _profileSyncBusy = true);
    final ok = await _syncService.resetProfileToDefaults(
      GetIt.instance<MediaServerClient>(),
      profile: profile,
    );

    if (!mounted) return;
    setState(() => _profileSyncBusy = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          ok ? l10n.profileReset(label) : l10n.failedToResetProfile(label),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => _buildContent(context);

  Widget _buildContent(BuildContext context) {
    return withCleanSettingsTypography(
      context,
      Builder(
        builder: (context) {
          final l10n = AppLocalizations.of(context);
          final theme = Theme.of(context);
          final colorScheme = theme.colorScheme;
          final borders = ThemeRegistry.active.borders;
          final pluginAvailable = _syncService.pluginAvailable;
          final pluginVersion = _syncService.pluginVersion;
          final pluginStateText = pluginAvailable
              ? l10n.pluginDetectedDescription
              : l10n.pluginNotDetectedDescription;
          final availableServices = <String>[
            if (_syncService.mdblistAvailable) 'MDBList',
            if (_syncService.tmdbAvailable) 'TMDB',
            if (_syncService.seerrEnabled) 'Seerr',
          ];
          // Sync is always on where the server has it (the owner, 2026-11-21).
          final showProfileSync = pluginAvailable;

          return Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Both cards are the settings panel's flat section fill, not
                // an opaque surface laid over the glass panel.
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: _sectionFill(),
                    borderRadius: AppRadius.circular(16),
                    border: Border.fromBorderSide(
                      borders.cardBorder.copyWith(
                        color: pluginAvailable
                            ? colorScheme.primary.withValues(alpha: 0.35)
                            : colorScheme.outlineVariant.withValues(
                                alpha: 0.45,
                              ),
                      ),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: pluginAvailable
                                  ? colorScheme.primary.withValues(alpha: 0.18)
                                  : colorScheme.surfaceContainerHighest,
                              borderRadius: AppRadius.circular(12),
                            ),
                            child: Icon(
                              pluginAvailable
                                  ? Icons.extension
                                  : Icons.extension_off,
                              color: pluginAvailable
                                  ? colorScheme.primary
                                  : colorScheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  pluginAvailable
                                      ? l10n.pluginDetected
                                      : l10n.pluginNotDetected,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  pluginVersion != null &&
                                          pluginVersion.trim().isNotEmpty
                                      ? l10n.pluginStatusVersion(
                                          pluginStateText,
                                          pluginVersion,
                                        )
                                      : pluginStateText,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      if (availableServices.isNotEmpty) ...[
                        const SizedBox(height: 14),
                        Text(
                          l10n.availableServices,
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final service in availableServices)
                              Chip(
                                visualDensity: VisualDensity.compact,
                                avatar: Icon(
                                  Icons.check_circle,
                                  size: 16,
                                  color: AppColorScheme.accent,
                                ),
                                label: Text(service),
                                backgroundColor: borders.chipBackground,
                                side: borders.chipBorder,
                                shape: RoundedRectangleBorder(
                                  borderRadius: borders.chipRadius,
                                ),
                              ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    color: _sectionFill(),
                    borderRadius: AppRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      // Always on with a Moon TV server (the owner, 2026-11-21):
                      // the switch is gone, and this says what happens.
                      ListTile(
                        leading: const Icon(Icons.sync),
                        title: Text(l10n.settingsSyncAlwaysTitle),
                        subtitle: Text(l10n.settingsSyncAlwaysSubtitle),
                      ),
                      if (showProfileSync)
                        _ProfileSyncSection(
                          syncService: _syncService,
                          profileLabel: (p) => _profileLabel(p, l10n),
                          busy: _profileSyncBusy,
                          onLoad: _pullSelectedProfile,
                          onSave: _pushSelectedProfile,
                          onReset: _resetSelectedProfile,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ProfileSyncSection extends StatelessWidget {
  const _ProfileSyncSection({
    required this.syncService,
    required this.profileLabel,
    required this.busy,
    required this.onLoad,
    required this.onSave,
    required this.onReset,
  });

  final PluginSyncService syncService;
  final String Function(String profile) profileLabel;
  final bool busy;
  final VoidCallback onLoad;
  final VoidCallback onSave;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final selected = syncService.selectedCustomizationProfile;
    final currentDeviceProfile = syncService.currentDeviceProfile;
    final profiles = PluginSyncService.supportedProfiles;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.customizationProfile,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.customizationProfileDescription,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final profile in profiles)
                _ProfileChip(
                  label: profileLabel(profile),
                  selected: selected == profile,
                  isCurrentDevice: currentDeviceProfile == profile,
                  onSelected: () {
                    syncService.setSelectedCustomizationProfile(profile);
                  },
                ),
            ],
          ),
          const SizedBox(height: 12),
          Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: AppGlassButton(
                  expand: true,
                  onPressed: busy ? null : onLoad,
                  icon: Icons.cloud_download,
                  label: l10n.loadProfile,
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: AppGlassButton(
                  expand: true,
                  onPressed: busy ? null : onSave,
                  icon: Icons.cloud_upload,
                  label: l10n.syncToProfile,
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: AppGlassButton(
                  expand: true,
                  onPressed: busy ? null : onReset,
                  icon: Icons.restart_alt,
                  label: l10n.resetProfile,
                  tone: AppGlassTone.destructive,
                ),
              ),
            ],
          ),
          if (busy)
            const Padding(
              padding: EdgeInsets.only(top: 12),
              child: LinearProgressIndicator(),
            ),
        ],
      ),
    );
  }
}

class _ProfileChip extends StatefulWidget {
  final String label;
  final bool selected;
  final bool isCurrentDevice;
  final VoidCallback onSelected;

  const _ProfileChip({
    required this.label,
    required this.selected,
    required this.isCurrentDevice,
    required this.onSelected,
  });

  @override
  State<_ProfileChip> createState() => _ProfileChipState();
}

class _ProfileChipState extends State<_ProfileChip> {
  late final FocusNode _focusNode;
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _focusNode = NamedFocusNode(debugLabel: 'ProfileChip_${widget.label}');
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    if (!mounted) return;
    setState(() {
      _focused = _focusNode.hasFocus;
    });
    if (_focusNode.hasFocus) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        Scrollable.ensureVisible(
          context,
          alignment: 0.15,
          alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
          duration: _scrollDuration(context),
          curve: Curves.easeOut,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final borders = ThemeRegistry.active.borders;

    // Lift and light, with the viewer's ring only when one is wanted. It was
    // an accent edge and accent glow on every focus.
    return FocusLift(
      focused: _focused,
      radius: 16,
      maxGrowth: 6,
      child: ChoiceChip(
        focusNode: _focusNode,
        selected: widget.selected,
        showCheckmark: false,
        avatar: widget.isCurrentDevice
            ? Icon(
                Icons.circle,
                size: 10,
                color: AppColorScheme.statusAvailable,
              )
            : null,
        label: Text(widget.label),
        // The theme's labelLarge is 14 on the television (its Apple TV floor
        // does not reach it), so the chip takes the ladder's size.
        labelStyle: const TextStyle(fontSize: AppTypography.fontSizeSm),
        side: borders.chipBorder,
        shape: RoundedRectangleBorder(borderRadius: borders.chipRadius),
        backgroundColor: borders.chipBackground,
        selectedColor: AppColorScheme.accent.withValues(alpha: 0.22),
        onSelected: (_) => widget.onSelected(),
      ),
    );
  }
}

/// The panel's flat section fill, a little stronger under Increase Contrast.
Color _sectionFill() => AppColorScheme.onSurface.withValues(
  alpha: GlassSettings.highContrast
      ? sectionFillAlphaHighContrast
      : sectionFillAlpha,
);

Duration _scrollDuration(BuildContext context) => systemReduceMotion(context)
    ? Duration.zero
    : const Duration(milliseconds: 120);

/// Lifts and lights a Material button when focus lands inside it, with the
/// viewer's ring only when one is wanted, so it shows focus the way every
/// settings row does instead of by the theme's faint overlay alone.
class _LiftOnFocus extends StatefulWidget {
  const _LiftOnFocus({required this.child});

  final Widget child;

  @override
  State<_LiftOnFocus> createState() => _LiftOnFocusState();
}

class _LiftOnFocusState extends State<_LiftOnFocus> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onFocusChange: (f) {
        if (f != _focused) setState(() => _focused = f);
      },
      child: FocusLift(
        focused: _focused,
        radius: 20,
        maxGrowth: 6,
        child: widget.child,
      ),
    );
  }
}
