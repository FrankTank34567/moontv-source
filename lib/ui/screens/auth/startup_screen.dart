import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:server_core/server_core.dart';

import '../livetv/last_channel_behind_home.dart';
import '../profiles/who_is_watching.dart';
import '../../../auth/repositories/server_repository.dart';
import '../../../auth/repositories/session_repository.dart';
import '../../../auth/store/authentication_preferences.dart';
import '../../../auth/store/credential_store.dart';
import '../../../data/services/connectivity_service.dart';
import '../../../data/services/log_service.dart';
import '../../../l10n/app_localizations.dart';
import '../../../util/pin_code_util.dart';
import '../../../preference/preference_constants.dart';
import '../../../util/platform_detection.dart';
import '../../navigation/destinations.dart';
import '../../widgets/adaptive/adaptive_dialog.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/pin_entry_dialog.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/brand_mark.dart';
import '../../widgets/cold_start/cold_start_gate.dart';

class StartupScreen extends StatefulWidget {
  final bool bootstrapActiveSession;

  const StartupScreen({
    super.key,
    this.bootstrapActiveSession = false,
  });

  @override
  State<StartupScreen> createState() => _StartupScreenState();
}

class _StartupScreenState extends State<StartupScreen>
    with SingleTickerProviderStateMixin {
  /// How long the brand mark and spinner stand alone before a line says what
  /// is happening. A box that powers on with the router still booting can sit
  /// here for the whole of the session restore (8 s to connect, up to 30 s
  /// when the host accepts and stalls), and a spinner with no words for that
  /// long reads as a hang (audit AP-6).
  static const stillConnectingAfter = Duration(seconds: 8);

  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;
  Timer? _stillConnectingTimer;
  bool _stillConnecting = false;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    );
    _fadeController.forward();
    _stillConnectingTimer = Timer(stillConnectingAfter, () {
      if (mounted) setState(() => _stillConnecting = true);
    });
    _initialize();
  }

  @override
  void dispose() {
    _stillConnectingTimer?.cancel();
    _fadeController.dispose();
    super.dispose();
  }

  /// On a cold boot the app can win the race against Wi-Fi association and
  /// see the device as offline for a few seconds. Waiting here keeps the
  /// splash up briefly instead of bouncing the user to the offline fallback.
  /// Once online, also settle server reachability (the boot-time check runs
  /// before a client exists) so home loads in the right online/offline mode.
  Future<void> _waitForNetworkSettle() async {
    final connectivity = GetIt.instance<ConnectivityService>();
    if (!connectivity.isOnline) {
      await connectivity.waitForOnline(const Duration(seconds: 5));
    }
    // Not on the Apple TV: connectivity_plus has no tvOS registration, so
    // recheckNow's first call throws MissingPluginException every launch.
    // ConnectivityService already treats the Apple TV as online and probes
    // the server itself (its _checkInitialState).
    if (!PlatformDetection.isAppleTV &&
        connectivity.isOnline &&
        GetIt.instance.isRegistered<MediaServerClient>()) {
      try {
        await connectivity.recheckNow();
      } catch (_) {}
    }
  }

  /// Runs the start-up sequence, and makes sure it always ends somewhere.
  ///
  /// Nothing in the sequence was wrapped: an exception from any await (the
  /// stored-server load writes to the auth store, the session restore talks
  /// to the server) left the spinner up for ever with no route change, and
  /// on the Apple TV the only button that did anything was Back, which
  /// leaves the app (audit AP-6). A failure now lifts the cold start and
  /// goes to server selection, which can reach everything else.
  Future<void> _initialize() async {
    try {
      await _runStartup();
    } catch (e, stack) {
      if (GetIt.instance.isRegistered<LogService>()) {
        GetIt.instance<LogService>().logCrash('Start-up failed', '$e\n$stack');
      }
      ColdStartGate.instance.markReady('startupFailed');
      if (mounted) context.go(Destinations.serverSelect);
    }
  }

  Future<void> _runStartup() async {
    final session = GetIt.instance<SessionRepository>();
    final serverRepo = GetIt.instance<ServerRepository>();
    final credentialStore = GetIt.instance<CredentialStore>();
    final authPrefs = GetIt.instance<AuthenticationPreferences>();

    if (session.state != SessionState.ready) {
      // Never wait here forever. A session that cannot finish restoring would
      // otherwise hold the splash with nothing on screen to say why.
      await session.stateStream
          .firstWhere((s) => s == SessionState.ready)
          .timeout(
            const Duration(seconds: 15),
            onTimeout: () => SessionState.ready,
          );
    }

    await serverRepo.loadStoredServers();

    if (widget.bootstrapActiveSession && session.activeUserId != null) {
      await _waitForNetworkSettle();
      if (mounted) _goHomeOnLaunch();
      return;
    }

    final behavior = authPrefs.loginBehavior;
    String? targetUserId;

    // Always start with the last-used server as a universal fallback so that
    // any edge case where a behavior-specific ID is not set still lands on
    // the correct server's user-select page rather than the Add Server screen.
    String? targetServerId = authPrefs.savedLastServerId.isNotEmpty
        ? authPrefs.savedLastServerId
        : null;

    if (behavior == UserSelectBehavior.lastUser) {
      targetUserId = authPrefs.savedLastUserId;
    } else if (behavior == UserSelectBehavior.currentUser) {
      final autoServerId = authPrefs.savedAutoLoginServerId;
      if (autoServerId.isNotEmpty) targetServerId = autoServerId;
      targetUserId = authPrefs.savedAutoLoginUserId;
    }

    bool pinEnabledForAutoLoginUser = false;
    if (targetUserId != null && targetUserId.isNotEmpty) {
      final store = GetIt.instance<PreferenceStore>();
      final pinUtil = PinCodeUtil(store, targetUserId);
      pinEnabledForAutoLoginUser = pinUtil.isPinEnabled;
    }

    final restored = (authPrefs.shouldAlwaysAuthenticate || pinEnabledForAutoLoginUser)
        ? false
        : await session.restoreSession();

    if (!mounted) return;

    // Read the flag either way so a one-off failure doesn't carry over to the
    // next launch, but only warn when it cost the user something. A session
    // that came back has the token it needs and the warning is just noise.
    final storageFailed = credentialStore.consumeSecureStorageUnavailable();
    if (storageFailed && !(restored && session.activeUserId != null)) {
      // Anything the viewer has to read or answer ends the cold start: the
      // loading screen covers the whole app and would otherwise hide the
      // dialog it is waiting on.
      ColdStartGate.instance.markReady('secureStorageWarning');
      await _showSecureStorageWarning();
      if (!mounted) return;
    }

    if (restored && session.activeUserId != null) {
      final store = GetIt.instance<PreferenceStore>();
      final pinUtil = PinCodeUtil(store, session.activeUserId!);

      if (pinUtil.isPinEnabled) {
        // The PIN pad is a dialog under the cold-start screen. Lift it first.
        ColdStartGate.instance.markReady('pinPrompt');
        final verified = await PinEntryDialog.show(
          context,
          mode: PinEntryMode.verify,
          onVerify: pinUtil.verifyPin,
          onForgotPin: () {
            if (mounted) context.go(Destinations.serverSelect);
          },
        );

        if (!verified) {
          if (mounted) context.go(Destinations.serverSelect);
          return;
        }
      }

      await _waitForNetworkSettle();
      if (mounted) _goHomeOnLaunch();
    } else {
      // No session to restore, so there is no first data fetch to wait for and
      // the viewer is about to be asked to pick a server or sign in.
      ColdStartGate.instance.markReady('signInRequired');
      if (mounted) {
        if (targetServerId != null && targetServerId.isNotEmpty) {
          // A previously-used server is known — go straight to user selection
          // for that server rather than the Add Server page.
          context.go('${Destinations.server}?serverId=$targetServerId');
        } else {
          context.go(Destinations.serverSelect);
        }
      }
    }
  }

  /// Home, for a session that came back by itself, and on the Apple TV the
  /// last channel playing behind it once the cold open hands off (the owner,
  /// 2026-10-17, replacing the 10-05 "open on the last channel"; every guard
  /// is in [LastChannelBehindHome]). Only this path arms it: a sign-in, a PIN
  /// or a profile pick ends somewhere the viewer chose.
  void _goHomeOnLaunch() {
    final router = GoRouter.of(context);
    context.go(Destinations.home);
    LastChannelBehindHome.arm(router: router);
    // "Who's watching?" (the owner, 2026-10-24), once, after the launch above has
    // settled: over Home, and over the picture when one is behind it.
    WhoIsWatchingLaunch.arm(router: router);
  }

  Future<void> _showSecureStorageWarning() async {
    final l10n = AppLocalizations.of(context);
    await showFocusRestoringDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (context) => AlertDialog.adaptive(
        title: Text(l10n.secureStorageUnavailable),
        content: Text(
          l10n.secureStorageUnavailableMessage,
        ),
        actions: [
          adaptiveDialogAction(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.ok),
          ),
        ],
      ),
    );
  }

  bool get _isLargeScreen {
    final platform = defaultTargetPlatform;
    return platform == TargetPlatform.linux ||
        platform == TargetPlatform.macOS ||
        platform == TargetPlatform.windows;
  }

  @override
  Widget build(BuildContext context) =>
      RequestInitialFocus(child: _buildContent(context));

  Widget _buildContent(BuildContext context) {
    final gradientColors = [
      AppColorScheme.background,
      AppColorScheme.surfaceVariant,
      AppColorScheme.surface,
    ];
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: gradientColors,
          ),
        ),
        child: Center(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                BrandMark(height: _isLargeScreen ? 80 : 56),
                const SizedBox(height: AppSpacing.space2xl),
                SizedBox(
                  height: 24,
                  width: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColorScheme.accent.withValues(alpha: 0.7),
                  ),
                ),
                const SizedBox(height: AppSpacing.spaceLg),
                // Always laid out, so the mark and spinner do not jump when
                // the line fades in.
                AnimatedOpacity(
                  opacity: _stillConnecting ? 1 : 0,
                  duration: const Duration(milliseconds: 600),
                  child: Text(
                    AppLocalizations.of(context).startupStillConnecting,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColorScheme.onSurface.withValues(alpha: 0.75),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
