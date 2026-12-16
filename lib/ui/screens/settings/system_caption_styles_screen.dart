import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../../l10n/app_localizations.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/idiom/apple_tv_accessibility.dart';
import '../../../util/idiom/caption_profiles.dart';
import '../../../util/platform_detection.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/settings/clean_settings_typography.dart';
import '../../widgets/settings/preference_tiles.dart';
import '../../widgets/subtitle_preview.dart';
import 'settings_app_bar.dart';

/// Settings > Playback > Subtitles > Subtitle appearance > Apple TV caption
/// style: the Apple TV's saved caption styles, each by name with a line of
/// sample text drawn in it, and the one in use marked "In use". Choosing one
/// asks the Apple TV to use it, for the whole box (plan
/// .spec/TVOS27-FULL-ADOPTION-PLAN-2026-09-24.md, batch D1; the owner, 2026-09-24:
/// "Make the app settings for subtitles honor the tvOS settings if set that
/// way").
///
/// Whether tvOS lets this app change the style has not been tried on a box.
/// If it does not, the viewer is told in plain words and the list is read
/// again, so "In use" still shows the style the Apple TV is actually using.
/// A style whose look could not be read is listed by name alone.
class SystemCaptionStylesScreen extends StatefulWidget {
  const SystemCaptionStylesScreen({super.key, this.source});

  /// Where the styles come from; [AppleTvAccessibility.instance] when null.
  final CaptionProfileSource? source;

  @override
  State<SystemCaptionStylesScreen> createState() =>
      _SystemCaptionStylesScreenState();
}

enum _Notice { none, notAccepted, unknownStyle }

class _SystemCaptionStylesScreenState extends State<SystemCaptionStylesScreen> {
  late final CaptionProfileSource _source =
      widget.source ?? AppleTvAccessibility.instance;

  CaptionProfiles? _profiles;
  bool _loading = true;
  bool _setting = false;
  _Notice _notice = _Notice.none;

  /// Bumped per read, so a read that finishes after a newer one is dropped.
  int _readSerial = 0;

  @override
  void initState() {
    super.initState();
    _source.addListener(_onSourceChanged);
    unawaited(_read());
  }

  @override
  void dispose() {
    _source.removeListener(_onSourceChanged);
    super.dispose();
  }

  /// The caption appearance changed (in Settings, or because a style was set
  /// here): read the list again so "In use" follows it.
  void _onSourceChanged() {
    if (!mounted || _setting) return;
    unawaited(_read());
  }

  Future<void> _read() async {
    final serial = ++_readSerial;
    final profiles = await _source.listCaptionProfiles();
    if (!mounted || serial != _readSerial) return;
    setState(() {
      _profiles = profiles;
      _loading = false;
    });
  }

  Future<void> _choose(CaptionProfile profile) async {
    if (_setting || profile.active) return;
    setState(() {
      _setting = true;
      _notice = _Notice.none;
    });
    final outcome = await _source.setCaptionProfile(profile.id);
    if (!mounted) return;
    _setting = false;
    setState(() {
      _notice = switch (outcome) {
        CaptionProfileSetOutcome.accepted => _Notice.none,
        CaptionProfileSetOutcome.notAccepted => _Notice.notAccepted,
        CaptionProfileSetOutcome.unknownStyle => _Notice.unknownStyle,
      };
    });
    // Whatever the answer, the list is read again, so "In use" shows the
    // style the Apple TV is using rather than the one asked for.
    await _read();
  }

  @override
  Widget build(BuildContext context) {
    final content = _buildContent(context);
    if (PlatformDetection.isTV) return RequestInitialFocus(child: content);
    return content;
  }

  Widget _buildContent(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
    );
    final profiles = _profiles?.profiles ?? const <CaptionProfile>[];
    final prefs = GetIt.instance<UserPreferences>();
    final sampleText = l10n.subtitlePreviewText;

    final notice = switch (_notice) {
      _Notice.none => null,
      _Notice.notAccepted => l10n.systemCaptionStyleNotAccepted,
      _Notice.unknownStyle => l10n.systemCaptionStyleGone,
    };

    return withCleanSettingsTypography(
      context,
      Scaffold(
        appBar: buildSettingsAppBar(context, Text(l10n.systemCaptionStyles)),
        body: ListView(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).padding.bottom + 16,
          ),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Text(l10n.systemCaptionStylesIntro, style: muted),
            ),
            if (notice != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                child: Text(
                  notice,
                  key: const ValueKey('systemCaptionStyleNotice'),
                  style: theme.textTheme.bodyLarge,
                ),
              ),
            if (_loading)
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(l10n.systemCaptionStylesReading, style: muted),
              )
            else if (_profiles == null || profiles.isEmpty) ...[
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(l10n.systemCaptionStylesUnavailable),
              ),
              // Something to stand on with the remote, and a way to ask again
              // without leaving the screen.
              TvFocusHighlight(
                builder: (context, _) => ListTile(
                  key: const ValueKey('systemCaptionStylesTryAgain'),
                  autofocus: PlatformDetection.isTV,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  leading: const Icon(Icons.refresh),
                  title: Text(l10n.systemCaptionStylesTryAgain),
                  onTap: () {
                    setState(() => _loading = true);
                    unawaited(_read());
                  },
                ),
              ),
            ] else
              for (final profile in profiles)
                _ProfileTile(
                  key: ValueKey('captionProfile:${profile.id}'),
                  profile: profile,
                  sample: profile.style == null
                      ? null
                      : SubtitleSampleLine(
                          style: systemSubtitleStyle(prefs, profile.style!),
                          text: sampleText,
                        ),
                  inUseLabel: l10n.systemCaptionStyleInUse,
                  autofocus: PlatformDetection.isTV && profile.active,
                  onTap: () => unawaited(_choose(profile)),
                ),
          ],
        ),
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  const _ProfileTile({
    super.key,
    required this.profile,
    required this.sample,
    required this.inUseLabel,
    required this.autofocus,
    required this.onTap,
  });

  final CaptionProfile profile;
  final Widget? sample;
  final String inUseLabel;
  final bool autofocus;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TvFocusHighlight(
      builder: (context, _) => ListTile(
        autofocus: autofocus,
        focusColor: Colors.transparent,
        hoverColor: Colors.transparent,
        title: Text(profile.name),
        subtitle: sample == null
            ? null
            : Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 4),
                child: Align(alignment: Alignment.centerLeft, child: sample),
              ),
        trailing: profile.active
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.check),
                  const SizedBox(width: 8),
                  Text(inUseLabel),
                ],
              )
            : null,
        onTap: onTap,
      ),
    );
  }
}
