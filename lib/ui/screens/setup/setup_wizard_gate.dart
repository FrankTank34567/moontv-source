import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:server_core/server_core.dart';

import '../../../data/services/connectivity_service.dart';
import '../../../data/services/media_server_client_factory.dart';
import '../../../data/services/plugin_sync_service.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/platform_detection.dart';
import '../../navigation/nav_entries.dart';

/// Which questions the first-run wizard still has to ask, in the order shown.
///
/// [navbar] leads because it is the frame everything after it sits in.
/// [tour] is never suppressed, since it asks nothing that could already have
/// been answered.
enum SetupStep { navbar, mediaBar, homeRows, detailStyle, tour }

/// Decides whether the wizard runs, and for which steps.
///
/// The router asks this on every navigation, so [shouldRun] stays a couple of
/// preference reads and never touches the network. Anything slow happens
/// inside the wizard itself.
class SetupWizardGate {
  SetupWizardGate(this._prefs);

  final UserPreferences _prefs;

  /// Set when a run is abandoned before it can finish, because the server was
  /// out of reach or its settings never arrived. Without it the router would
  /// send the user straight back in on the next navigation and strand them.
  /// In memory only, so the next launch tries again.
  bool _deferredThisLaunch = false;

  /// Set while an explicit re-run from settings is in flight, so the router
  /// leaves it alone even though the server is already marked as set up.
  bool _rerunning = false;

  /// Set while the tour alone is shown again from Settings ([beginTour]).
  bool _touring = false;

  /// Whether a new household is asked the setup questions, or starts on the
  /// app's defaults with the tour left under Settings.
  ///
  /// HIG audit H21 (`.spec/HIG-AUDIT-2026-10-05.md`); HIG Onboarding:
  /// "Postpone nonessential setup flows or customization steps. Provide
  /// reasonable default settings so most people can immediately start
  /// interacting". the owner, 2026-10-05: new households get sensible defaults
  /// instead of the setup questions, and the tour moves to Settings.
  ///
  /// iPhone and iPad: no questions (batch D). Apple TV: no questions either
  /// (batch E; the owner, 2026-10-05, section 5 item 12: "new households get
  /// defaults on the TV too", the tour under Settings > About). Other
  /// platforms (Android, desktop, web) still ask: nobody has looked at them
  /// on a device for this.
  static bool get asksQuestionsOnNewHousehold =>
      !PlatformDetection.isIOS && !PlatformDetection.isAppleTV;

  /// The id the client factory filed this client under, which is also the id
  /// the sync service keys its per-server state by.
  String? _serverIdFor(MediaServerClient client) {
    if (!GetIt.instance.isRegistered<MediaServerClientFactory>()) return null;
    for (final entry
        in GetIt.instance<MediaServerClientFactory>().clients.entries) {
      if (identical(entry.value, client)) return entry.key;
    }
    return null;
  }

  /// Keyed by server id rather than address, so moving a server to a new URL
  /// doesn't read as one nobody has set up yet. It is the same pairing the
  /// settings themselves are scoped by, so the flag can't drift from the
  /// answers it stands for.
  String? _serverKeyFor(MediaServerClient client) {
    final userId = client.userId;
    if (userId == null || userId.isEmpty) return null;
    return '${_serverIdFor(client) ?? client.baseUrl}_$userId';
  }

  bool _isCompleteFor(String serverKey) =>
      _prefs.get(UserPreferences.setupWizardVersionForServer(serverKey)) >=
      UserPreferences.setupWizardVersion;

  bool shouldRun(MediaServerClient client) {
    if (_rerunning || _touring) return true;
    if (_deferredThisLaunch) return false;

    // A server we can't reach can neither serve the previews nor resolve the
    // settings the wizard would otherwise overwrite. Leave the flag unwritten
    // so a later launch, on a better network, still gets the chance.
    if (GetIt.instance.isRegistered<ConnectivityService>() &&
        !GetIt.instance<ConnectivityService>().canReachServer) {
      return false;
    }

    final serverKey = _serverKeyFor(client);
    if (serverKey == null) return false;
    if (_isCompleteFor(serverKey)) return false;
    return remainingSteps().isNotEmpty;
  }

  /// The steps still worth asking, in order.
  ///
  /// Anything already chosen drops out, which on a second device usually
  /// empties the list entirely and finishes the wizard without drawing a
  /// frame. A deliberate re-run asks everything, because going looking for it
  /// says more than the stored values do.
  List<SetupStep> remainingSteps() {
    if (_touring) return const [SetupStep.tour];
    if (_rerunning) {
      // Where the bar is is not the viewer's to choose on an iPhone or iPad:
      // the labelled tab bar is drawn whatever the answer (decision 8.1, HIG
      // audit H3), so the question would change nothing.
      return [
        for (final step in SetupStep.values)
          if (!(step == SetupStep.navbar && PlatformDetection.isIOS)) step,
      ];
    }

    final steps = <SetupStep>[
      if (!_prefs.containsPreference(UserPreferences.navbarPosition))
        SetupStep.navbar,
      if (!_prefs.containsPreference(UserPreferences.mediaBarMode))
        SetupStep.mediaBar,
      if (!_prefs.containsPreference(UserPreferences.homeRowsStyle))
        SetupStep.homeRows,
      if (!_prefs.containsPreference(UserPreferences.detailScreenStyle))
        SetupStep.detailStyle,
    ];
    // The tour only pays for itself alongside something else. On its own it is
    // a splash screen between the user and the app they came to open.
    if (steps.isEmpty) return const [];
    return [...steps, SetupStep.tour];
  }

  /// Waits for the server to hand over this user's settings.
  ///
  /// The plugin resolves a profile shortly after sign-in and applies it whole.
  /// Answering before that lands means watching the answers get overwritten a
  /// second later.
  Future<bool> waitForSettings(
    MediaServerClient client, {
    Duration timeout = const Duration(seconds: 3),
  }) async {
    if (!GetIt.instance.isRegistered<PluginSyncService>()) return true;
    final sync = GetIt.instance<PluginSyncService>();
    // Has to be the id the sync service wrote under. Reading without it falls
    // back to the address, which is a key nothing ever sets, so the wait could
    // only ever time out.
    final serverId = _serverIdFor(client);

    final deadline = DateTime.now().add(timeout);
    while (DateTime.now().isBefore(deadline)) {
      if (sync.isSyncInitializedForServer(client, serverId: serverId)) {
        return true;
      }
      await Future<void>.delayed(const Duration(milliseconds: 120));
    }
    // A server with no plugin on it has no profile coming, so there is nothing
    // left to wait for. One that has the plugin is still going to push, and it
    // would land on top of anything chosen here.
    return !sync.pluginAvailable;
  }

  /// Stand down for the rest of this launch without marking anything done.
  void deferThisLaunch() {
    // The re-run flag goes with it. shouldRun answers true for a re-run before
    // it looks at anything else, so leaving it set sends the router straight
    // back here and the wizard never stops loading.
    _rerunning = false;
    _touring = false;
    _deferredThisLaunch = true;
  }

  /// True while the wizard is running because the viewer asked for it from
  /// Settings (the whole setup again, or the tour alone).
  bool get isAskedFor => _rerunning || _touring;

  /// True while the tour alone is shown, from Settings ([beginTour]).
  bool get isTouring => _touring;

  /// The primary navigation a new household starts with: the app's default
  /// pill, Home, Guide, Live TV, Recordings, Search, Library (the owner,
  /// 2026-11-14: "make the default menu pill for all profiles home, guide,
  /// live tv, recordings, search, library"; it replaced the 2026-10-05 five
  /// with Live TV first). Settings is pinned and stays at the end whatever
  /// this says. Kept equal to the switches' own defaults, so a household the
  /// preset never reached sees the same pill.
  static const List<NavEntry> newHouseholdNavOrder = [
    NavEntry.home,
    NavEntry.liveTvGuide,
    NavEntry.liveTv,
    NavEntry.liveTvRecordings,
    NavEntry.search,
    NavEntry.libraries,
  ];

  /// Every preference the preset writes. A household with any one of them
  /// stored (by a hand on any device of this profile, or by an admin's
  /// default on the server) has a navigation someone chose, and keeps it.
  static List<Preference<Object>> get _navPreferences => <Preference<Object>>[
        UserPreferences.navbarOrder,
        for (final entry in NavEntry.values)
          if (entry.visibilityPreference != null) entry.visibilityPreference!,
      ];

  /// Whether the navigation preset would be written for this household now:
  /// a first run (not one asked for from Settings), on a platform whose
  /// navigation is drawn from the viewer's list, with nothing stored for any
  /// navigation preference.
  ///
  /// Not on iPhone and iPad, whose tab bar is the same fixed five on every
  /// device (decision 8.1); the spec maps the preset to the television's
  /// menu, and writing it there would only thin the More list.
  bool wantsNavPreset() {
    if (isAskedFor) return false;
    if (PlatformDetection.isIOS) return false;
    for (final pref in _navPreferences) {
      if (_prefs.containsPreference(pref)) return false;
    }
    return true;
  }

  /// Writes the new household's navigation ([newHouseholdNavOrder]) when
  /// [wantsNavPreset] says so, and answers whether it did.
  ///
  /// Called only after [waitForSettings] has said the server's settings are
  /// in, so an arrangement the server holds has already landed and is seen
  /// as stored. Existing households are never touched: their nav was set by
  /// hand, so at least one of these is stored.
  Future<bool> applyNavPresetIfNew() async {
    if (!wantsNavPreset()) return false;
    final shown = newHouseholdNavOrder.toSet();
    await _prefs.batchNotifications(() async {
      await _prefs.set(
        UserPreferences.navbarOrder,
        encodeNavOrder(newHouseholdNavOrder),
      );
      for (final entry in NavEntry.values) {
        final pref = entry.visibilityPreference;
        if (pref == null) continue;
        // Server messages keep their own off-by-default switch; it is not a
        // place, and turning it on would add a seventh entry.
        if (entry == NavEntry.serverMessages) continue;
        await _prefs.set(pref, shown.contains(entry));
      }
    });
    return true;
  }

  /// Marks this server and user as set up, whether they answered every question
  /// or skipped the lot. Skipping is an answer: it means stop asking.
  Future<void> markComplete(MediaServerClient client) async {
    _rerunning = false;
    _touring = false;
    final serverKey = _serverKeyFor(client);
    if (serverKey == null) return;
    await _prefs.set(
      UserPreferences.setupWizardVersionForServer(serverKey),
      UserPreferences.setupWizardVersion,
    );
  }

  /// Asks every question again, whatever the stored values say.
  ///
  /// Cleared by [markComplete], which every way out of the wizard goes through.
  void beginRerun() {
    _rerunning = true;
    _touring = false;
    _deferredThisLaunch = false;
  }

  /// Shows the closing tour on its own, from Settings (H21: the tour moves
  /// there for households that are no longer asked anything at first run).
  /// Cleared by [markComplete], like a re-run.
  void beginTour() {
    _touring = true;
    _rerunning = false;
    _deferredThisLaunch = false;
  }
}
