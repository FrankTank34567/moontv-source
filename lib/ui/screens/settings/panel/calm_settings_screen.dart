part of '../settings_side_panel.dart';

/// CALM!'s own settings screen, reached from its own row on the first
/// settings level (the owner, 2026-11-22, on the design drift review M8: "the
/// CALM! switches moved out of Automation and Queue into their own CALM!
/// settings row"). A headline feature is found by its name.
///
/// The same three rows that sat under the commercials row in Automation and
/// Queue, with the same gates: the Apple TV only (its film and live hosts
/// are the only readers; settings audit 2026-11-21), the live switch only
/// while CALM! says yes, the start-behind switch only while that is on too.
/// The commercials row stays where it was, and while CALM! is set to "Yes,
/// always" it still says why it is no longer a control.
class _CalmSettingsScreen extends StatefulWidget {
  const _CalmSettingsScreen();

  @override
  State<_CalmSettingsScreen> createState() => _CalmSettingsScreenState();
}

class _CalmSettingsScreenState extends State<_CalmSettingsScreen> {
  late final UserPreferences _prefs;

  /// Whether there is any CALM! to play. Null when nothing has registered
  /// the service, which reads as [CalmAvailability.unknown].
  CalmLibraryService? _calm;

  @override
  void initState() {
    super.initState();
    _prefs = GetIt.instance<UserPreferences>();
    _prefs.addListener(_onChanged);
    if (GetIt.instance.isRegistered<CalmLibraryService>()) {
      final calm = GetIt.instance<CalmLibraryService>();
      _calm = calm;
      calm.addListener(_onChanged);
      // One request, on opening the screen, so the row can be honest about
      // whether it can work.
      unawaited(calm.ensureLoaded());
    }
  }

  @override
  void dispose() {
    _prefs.removeListener(_onChanged);
    _calm?.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    if (!mounted) return;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final availability = _calm?.availability ?? CalmAvailability.unknown;
    final calmLiveOffered = !availability.knownUnplayable &&
        _prefs.get(UserPreferences.calmAdvertReplacement) !=
            CalmAdvertReplacement.off;
    return Scaffold(
      appBar: buildSettingsAppBar(context, const Text(kCalmName)),
      body: ListView(
        children: [
          adaptiveListSection(
            children: [
              // SHOWN AND DISABLED, NOT HIDDEN, when there is nothing to
              // play: a row that appears and disappears as the vistas are
              // ingested explains nothing (the owner asked for the empty case to be
              // decided, 2026-09-19).
              if (availability.knownUnplayable)
                ListTile(
                  leading: const Icon(Icons.landscape_outlined),
                  title: Text(calmReplacementTitle()),
                  subtitle: Text(calmUnavailableReason(availability)),
                )
              else
                EnumPreferenceTile<CalmAdvertReplacement>(
                  preference: UserPreferences.calmAdvertReplacement,
                  title: calmReplacementTitle(),
                  description: calmReplacementDescription(),
                  icon: Icons.landscape_outlined,
                  labelOf: calmReplacementLabel,
                  dialogSubtitleOf: calmReplacementOptionDescription,
                ),
              // Follows the row above and does nothing without it.
              if (calmLiveOffered)
                SwitchPreferenceTile(
                  preference: UserPreferences.calmOverLiveTv,
                  title: calmLiveTvTitle(),
                  subtitle: calmLiveTvDescription(),
                  icon: Icons.live_tv_outlined,
                ),
              if (calmLiveOffered &&
                  _prefs.get(UserPreferences.calmOverLiveTv))
                SwitchPreferenceTile(
                  preference: UserPreferences.calmLiveStartBehind,
                  title: calmLiveStartBehindTitle(l10n),
                  subtitle: calmLiveStartBehindDescription(l10n),
                  icon: Icons.history,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
