import 'dart:async';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/gestures.dart'
    show kBackMouseButton, kForwardMouseButton;
import 'package:flutter/cupertino.dart' show CupertinoTheme, CupertinoThemeData;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tvos/flutter_tvos.dart'
    show TvRemoteController, TvRemoteConfig, FlutterTvosPlatform;
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart' show ShipWatchVariant;
import 'package:window_manager/window_manager.dart';

import 'auth/repositories/server_repository.dart';
import 'auth/repositories/session_repository.dart';
import 'data/models/aggregated_item.dart';
import 'data/services/app_tunnel_service.dart';
import 'data/services/cast/cast_service.dart';
import 'data/services/connectivity_service.dart';
import 'data/services/download_service.dart';
import 'data/services/seerr_notification_service.dart';
import 'data/services/plugin_sync_service.dart';
import 'data/services/server_messages_service.dart';
import 'data/services/retro_artwork/retro_artwork_data_source.dart';
import 'data/services/theme_music_service.dart';
import 'data/services/deep_link_service.dart';
import 'data/services/topshelf_service.dart';
import 'data/services/voice_shortcuts_service.dart';
import 'data/services/watch_next_service.dart';
import 'di/providers.dart';
import 'input/remote_command.dart';
import 'input/remote_command_fallback.dart';
import 'input/remote_command_map.dart';
import 'input/remote_command_router.dart';
import 'l10n/app_localizations.dart';
import 'platform/size_class_channel.dart';
import 'preference/preference_constants.dart' show GlassSettledQuality;
import 'preference/user_preferences.dart';
import 'house_sync/house_sync_open.dart';
import 'syncplay/syncplay_manager.dart';
import 'ui/navigation/home_back_to_menu.dart';
import 'emergency_alerts/emergency_alert_outside_service.dart';
import 'emergency_alerts/emergency_alert_service.dart';
import 'ui/widgets/emergency_alerts/emergency_alert_host.dart';
import 'space_watch/space_watch_line.dart';
import 'ui/widgets/space_watch_line_host.dart';
import 'ui/navigation/app_router.dart';
import 'ui/navigation/deep_link_navigator.dart';
import 'ui/navigation/destinations.dart';
import 'ui/navigation/focus_watchdog.dart';
import 'ui/navigation/home_refresh_bus.dart';
import 'ui/navigation/oled_plays_behind.dart';
import 'ui/sound/app_sounds.dart';
import 'ui/navigation/route_stack.dart';
import 'ui/navigation/shelf_link_follower.dart';
import 'ui/theme/app_theme.dart';
import 'ui/theme/app_theme_controller.dart';
import 'ui/widgets/adaptive/adaptive_layout.dart';
import 'ui/widgets/adaptive/ipad_keyboard.dart';
import 'ui/widgets/adaptive/tv_dialog_width.dart';
import 'ui/widgets/app_update_banner.dart';
import 'ui/widgets/oled/oled_shift.dart';
import 'ui/widgets/cast_mini_player.dart';
import 'ui/widgets/cold_start/cold_start_gate.dart';
import 'ui/widgets/offline_banner.dart';
import 'ui/widgets/server_messages_dialog.dart';
import 'ui/widgets/exit_confirmation_dialog.dart';
import 'ui/widgets/certificate_changed_prompt.dart';
import 'ui/screens/settings/pairing/connect_to_home_screen.dart'
    show ConnectToHomeWords;
import 'ui/widgets/status_banner_pill.dart';
import 'ui/widgets/tunnel_pairing_confirm.dart';
import 'ui/screensaver/screensaver_controller.dart';
import 'ui/screensaver/screensaver_host.dart';
import 'util/app_exit.dart';
import 'util/server_certificate_trust.dart';
import 'util/focus/dpad_keys.dart';
import 'util/focus/remote_button_map.dart';
import 'util/focus/back_press_latch.dart';
import 'util/focus/select_press_latch.dart';
import 'util/focus/held_arrow_navigation.dart';
import 'util/focus/siri_remote_glide.dart';
import 'util/fullscreen_helper.dart';
import 'util/global_shortcut_focus.dart';
import 'util/focus/input_mode_tracker.dart';
import 'util/idiom/app_ui_idiom.dart';
import 'util/idiom/apple_tv_accessibility.dart';
import 'util/idiom/glass_capability.dart';
import 'util/mtv_probe.dart';
import 'util/platform_detection.dart';
import 'ui/widgets/overlay_sheet.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'ui/widgets/focus/focus_theme.dart';
import 'util/focus/describe_focus.dart';
import 'util/focus/key_event_utils.dart';
import 'util/focus/live_focus_context.dart';
import 'util/focus/gamepad/gamepad_navigation_scope.dart';
import 'util/focus/open_popup.dart';
import 'package:custom_tv_text_field/custom_tv_text_field.dart';
import 'ui/widgets/moon_scroll_behavior.dart';
import 'ui/util/app_text_scale.dart';
import 'util/focus/named_focus_node.dart';
import 'demo/demo_badge.dart';

class MoonfinApp extends StatefulWidget {
  const MoonfinApp({super.key});

  @override
  State<MoonfinApp> createState() => _MoonfinAppState();
}

class _MoonfinAppState extends State<MoonfinApp> {
  late final UserPreferences _prefs;
  late final AppThemeController _themeController;
  final DeepLinkService _deepLinks = DeepLinkService();
  Locale? _lastResolvedLocale;

  @override
  void initState() {
    super.initState();
    _prefs = GetIt.instance<UserPreferences>();
    _themeController = AppThemeController.fromPreferences(_prefs);
    _lastResolvedLocale = _resolveLocale();
    AppUiIdiomResolver.setOverride(_prefs.get(UserPreferences.interfaceStyle));
    GlassCapability.apply(_prefs.get(UserPreferences.glassQuality));
    FocusTheme.applyPreference(_prefs.get(UserPreferences.focusOutline));
    _prefs.addListener(_syncThemeFromPrefs);
    _prefs.addListener(_syncFocusOutlineFromPrefs);
    _prefs.addListener(_syncLocaleFromPrefs);
    _prefs.addListener(_syncIdiomFromPrefs);
    _prefs.addListener(_syncGlassFromPrefs);
    // OLED protection: the one pixel-shift clock follows its setting.
    OledPixelShift.instance.bindPreferences(_prefs);
    // And no page rests (dims) while a channel plays behind it.
    OledPlaysBehind.bind();
    EmergencyAlertService.instance.addListener(_brightForNewAlert);
    // iPhone and iPad: the window scene's size classes, for AdaptiveLayout.
    // A no-op everywhere else.
    unawaited(SizeClassChannel.start());
    if (PlatformDetection.isAppleTV || PlatformDetection.isIOS) {
      // Reduce Transparency, Differentiate Without Colour, Button Shapes, Dim
      // Flashing Lights and the system caption style, none of which Flutter
      // forwards, and the live Increase Contrast refresh. Its listener fires
      // on every change so panes redraw at the new tier or scrim. On the
      // Apple TV since 2026-09-25; on iPhone and iPad since HIG audit H5
      // (2026-10-05), through ios/Runner/IosSystemChannel.swift.
      AppleTvAccessibility.instance.addListener(_syncSystemAccessibility);
      unawaited(AppleTvAccessibility.instance.start(_prefs));
    }
    if (PlatformDetection.isAppleTV) {
      // A Top Shelf tile plays, as the profile whose shelf it is
      // (shelf_link_follower.dart; the owner 2026-12-06).
      TopShelfService().startDeepLinkListener(followShelfLink);
      if (!FlutterTvosPlatform.isTvos) {
        // The package gates init on Platform.operatingSystem being tvos and
        // this build reports ios, so init returns early and leaves the remote
        // unconfigured and never forwarding touches. Our own check is a build
        // time define and is the one to trust here, and flipping the test hook
        // is the only way past that guard.
        // ignore: invalid_use_of_visible_for_testing_member
        TvRemoteController.debugForceTvosForTesting = true;
      }
      TvRemoteController.instance.init();
      // Both engine swipe detectors are pushed out of reach so SiriRemoteGlide
      // can drive focus from the raw touch stream instead. Clicks stay native,
      // with the dead zone widened so an off-center click reads as select
      // rather than a direction.
      TvRemoteController.instance.config = const TvRemoteConfig(
        shortSwipeThreshold: 1000000,
        fastSwipeThreshold: 1000000,
        continuousSwipeMoveThreshold: 1000000,
        dpadDeadZone: 0.6,
        keyRepeatInitialDelay: Duration(milliseconds: 450),
        keyRepeatInterval: Duration(milliseconds: 180),
      );
      SiriRemoteGlide.instance.attach();
    }
    if (PlatformDetection.isAndroid && PlatformDetection.isTV) {
      WatchNextService().startDeepLinkListener(navigateWhenReady);
    }
    // Requests a viewer made by name, from the shortcuts iPhone, iPad and Mac
    // publish. The service no-ops everywhere else.
    VoiceShortcutsService().startRequestListener(navigateWhenReady);
    // OS-registered moonfin:// links. The service no-ops on platforms without
    // an app_links backend.
    _deepLinks.startListener(
      navigateWhenReady,
      onTunnelLink: AppTunnelService.enabled ? _pairFromLink : null,
    );
    ServerCertificateTrust.instance.changed.addListener(_onCertificateChanged);
    // Emergency alerts for this television's place: asks now and about every
    // 45 s while the app is in front (never in the demo).
    EmergencyAlertService.instance.start();
    // Space Watch's one quiet line, at most once a night (never with an
    // alert: lib/space_watch/space_watch_line.dart).
    SpaceWatchLineService.instance.start();
    // HOUSE SYNC: screens in the house watching one thing together
    // (lib/house_sync; Hello once signed in, then every 10 minutes).
    startHouseSync();
    // The same alerts outside Moon TV on Apple TV, iPhone and iPad: the
    // icon badge, the Top Shelf, notifications, and the home's registration
    // (emergency_alert_outside_service.dart). A tapped notification opens
    // the alert's details.
    EmergencyAlertOutside.instance.start(openRoute: navigateWhenReady);
    if (AppTunnelService.enabled) {
      AppTunnelService.installRequestHeaders();
      AppTunnelService.instance.installNativeHandler();
      unawaited(_ensureTunnelServer());
    }
  }

  /// A pairing link opened from the TV's QR code: ask first (naming the site
  /// and server, and the pairing it would replace), then pair the built-in
  /// way home, add the home server at its loopback address, and show its
  /// sign-in. Nothing happens until the person confirms (audit N-4).
  Future<void> _pairFromLink(Uri link) async {
    // Whether the person said yes. A pairing that then fails must say so:
    // they agreed and are waiting (Fable review 2026-11-29, X-L4). Saying no
    // needs no word.
    var confirmed = false;
    Object? server;
    try {
      final added = await AppTunnelService.instance.pairAndAdd(
        link.toString(),
        GetIt.instance<ServerRepository>(),
        confirm: (next, current) async {
          final context = await _rootNavigatorContext();
          if (context == null || !context.mounted) return false;
          return confirmed = await confirmTunnelPairing(context, next, current);
        },
      );
      server = added;
      if (added != null) {
        appRouter.go('${Destinations.server}?serverId=${added.id}');
      }
    } catch (e) {
      // The link carries the pairing secret: only the kind of failure is kept.
      debugPrint('MTV-TUNNEL pairing failed: ${e.runtimeType}');
    }
    if (server != null || !confirmed) return;
    final context = await _rootNavigatorContext();
    if (context == null || !context.mounted) return;
    showMessagePill(context, ConnectToHomeWords.notPaired);
  }

  /// A saved server's remembered certificate was replaced (M2): ask once per
  /// change. The server stays refused until the person trusts the new one.
  CertificateChange? _certificatePromptShown;
  Future<void> _onCertificateChanged() async {
    final change = ServerCertificateTrust.instance.changed.value;
    if (change == null || change == _certificatePromptShown) return;
    _certificatePromptShown = change;
    final context = await _rootNavigatorContext();
    if (context == null || !context.mounted) return;
    await confirmCertificateChange(
      context,
      change,
      ServerCertificateTrust.instance,
    );
  }

  /// The root navigator's context, waiting briefly for it on a cold start
  /// (the launch link is replayed before the first frame).
  Future<BuildContext?> _rootNavigatorContext() async {
    for (var i = 0; i < 100; i++) {
      final context = appRouter.routerDelegate.navigatorKey.currentContext;
      if (context != null) return context;
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
    return null;
  }

  Future<void> _ensureTunnelServer() async {
    try {
      final server = await AppTunnelService.instance.ensureServer(
        GetIt.instance<ServerRepository>(),
      );
      if (server != null) {
        navigateWhenReady('${Destinations.server}?serverId=${server.id}');
      }
    } catch (e) {
      debugPrint('MTV-TUNNEL server check failed: $e');
    }
  }

  void _syncThemeFromPrefs() {
    _themeController.refreshFromPreferences(_prefs);
  }

  void _syncIdiomFromPrefs() {
    final before = AppUiIdiomResolver.current;
    AppUiIdiomResolver.setOverride(_prefs.get(UserPreferences.interfaceStyle));
    if (AppUiIdiomResolver.current != before && mounted) {
      setState(() {});
    }
  }

  void _syncSystemAccessibility() {
    // The bridge has already re-run GlassCapability.apply; the shell rebuild
    // is what makes every glassPane and gated BackdropFilter re-read it.
    if (mounted) setState(() {});
  }

  void _syncFocusOutlineFromPrefs() {
    final before = SystemAccessibility.focusOutlineOverride;
    FocusTheme.applyPreference(_prefs.get(UserPreferences.focusOutline));
    if (SystemAccessibility.focusOutlineOverride != before && mounted) {
      setState(() {});
    }
  }

  void _syncGlassFromPrefs() {
    final beforeTier = GlassSettings.tier;
    final beforePackage = GlassSettings.usePackageRenderer;
    GlassCapability.apply(_prefs.get(UserPreferences.glassQuality));
    if ((GlassSettings.tier != beforeTier ||
            GlassSettings.usePackageRenderer != beforePackage) &&
        mounted) {
      setState(() {});
    }
  }

  /// The settled quality persisted by [_onGlassQualityChanged] last session,
  /// or null to run the warm-up benchmark on a first launch.
  GlassQuality? _settledGlassInitialQuality() {
    switch (_prefs.get(UserPreferences.glassSettledQuality)) {
      case GlassSettledQuality.minimal:
        return GlassQuality.minimal;
      case GlassSettledQuality.standard:
        return GlassQuality.standard;
      case GlassSettledQuality.premium:
        return GlassQuality.premium;
      case GlassSettledQuality.unset:
        return null;
    }
  }

  void _onGlassQualityChanged(GlassQuality from, GlassQuality to) {
    GlassCapability.onAdaptiveQualityChanged(from, to);
    unawaited(
      _prefs.set(UserPreferences.glassSettledQuality, switch (to) {
        GlassQuality.minimal => GlassSettledQuality.minimal,
        GlassQuality.standard => GlassSettledQuality.standard,
        GlassQuality.premium => GlassSettledQuality.premium,
      }),
    );
    // GlassBackdrop reads GlassSettings.cheapBackdrop in build, so a
    // throttle step needs a shell rebuild to collapse or restore the bloom.
    if (mounted) setState(() {});
  }

  void _syncLocaleFromPrefs() {
    final next = _resolveLocale();
    if (next != _lastResolvedLocale) {
      _lastResolvedLocale = next;
      if (mounted) {
        setState(() {});
      }
    }
  }

  Locale? _resolveLocale() {
    final override = _prefs.get(UserPreferences.languageOverride);
    if (override == 'system') {
      return null;
    }
    for (final locale in AppLocalizations.supportedLocales) {
      if (locale.toLanguageTag() == override || locale.toString() == override) {
        return locale;
      }
    }
    return null;
  }

  /// The alerts current here when last told.
  Set<String> _alertsSeen = const <String>{};

  /// A still picture that OLED protection has dimmed is bright again when an
  /// alert comes (the alert itself is drawn above it and is never dimmed).
  void _brightForNewAlert() {
    final now = <String>{
      for (final a in EmergencyAlertService.instance.alerts) a.memoryKey,
    };
    if (now.difference(_alertsSeen).isNotEmpty) {
      OledPixelShift.instance.noteUse(atOnce: true);
    }
    _alertsSeen = now;
  }

  @override
  void dispose() {
    ServerCertificateTrust.instance.changed.removeListener(
      _onCertificateChanged,
    );
    _prefs.removeListener(_syncThemeFromPrefs);
    _prefs.removeListener(_syncFocusOutlineFromPrefs);
    _prefs.removeListener(_syncLocaleFromPrefs);
    _prefs.removeListener(_syncIdiomFromPrefs);
    _prefs.removeListener(_syncGlassFromPrefs);
    OledPixelShift.instance.unbindPreferences();
    OledPlaysBehind.unbind();
    EmergencyAlertService.instance.removeListener(_brightForNewAlert);
    AppleTvAccessibility.instance.removeListener(_syncSystemAccessibility);
    _deepLinks.dispose();
    _themeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: AppThemeScope(
        controller: _themeController,
        child: AnimatedBuilder(
          animation: _themeController,
          builder: (context, _) {
            return MaterialApp.router(
              onGenerateTitle: (context) =>
                  AppLocalizations.of(context).appTitle,
              theme: AppTheme.buildTheme(_themeController.activeSpec),
              routerConfig: appRouter,
              // No overscroll indicator on the Apple TV: Material's stretch
              // effect loads a shader the tvOS build has no Metal stage for.
              scrollBehavior: const MoonScrollBehavior(),
              debugShowCheckedModeBanner: false,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              locale: _lastResolvedLocale,
              localeResolutionCallback: (locale, supportedLocales) {
                // Prefer exact match (language + country/script)
                for (final supported in supportedLocales) {
                  if (supported == locale) {
                    return supported;
                  }
                }
                // Fall back to language-only match
                for (final supported in supportedLocales) {
                  if (supported.languageCode == locale?.languageCode) {
                    return supported;
                  }
                }
                return const Locale('en');
              },
              builder: (context, child) {
                // Ship Watch (channel N.1) is drawn by the server in the
                // system's appearance (the owner 2026-11-27: "a light and dark mode
                // depending on system settings"): the app's own look is always
                // dark, so the system's setting is the viewer's choice. Read on
                // every build: a change of the setting rebuilds this.
                ShipWatchVariant.appearance =
                    MediaQuery.platformBrightnessOf(context) == Brightness.dark
                        ? 'dark'
                        : 'light';
                // And its layout (v1.4, the owner: "reformat channel N.1 when it's
                // being watched on a phone"): an iPhone upright or sideways
                // gets its own picture; a turn tunes a playing Ship Watch
                // again (LiveTvPlayerScreen).
                final screen = MediaQuery.sizeOf(context);
                ShipWatchVariant.layout = ShipWatchVariant.layoutFor(
                  phone: PlatformDetection.isIOS,
                  width: screen.width,
                  height: screen.height,
                );
                // iPhone and iPad: the words an extra window shows while the
                // app is open in another, in the app's language (HIG audit
                // H30). Sent only when they change; a no-op elsewhere.
                if (PlatformDetection.isIOS) {
                  AppleTvAccessibility.instance.updateSecondWindowText(
                    AppLocalizations.of(context).secondWindowAlreadyOpen,
                  );
                }
                // The page on top of the stack, pushed pages included: a
                // film pushed over an item page leaves the uri at the item.
                var path = topRouteLocation(
                    appRouter.routerDelegate.currentConfiguration);
                try {
                  path = GoRouterState.of(context).uri.path;
                } catch (_) {}

                final hidePlayer =
                    path.startsWith('/player/') ||
                    path == '/live-tv/player' ||
                    path == '/' ||
                    path == '/server-select' ||
                    path == '/server' ||
                    path == '/login';

                final overlay = Overlay(
                  initialEntries: [
                    OverlayEntry(
                      builder: (context) {
                        final Widget shell = Column(
                          children: [
                            Expanded(
                              child: Stack(
                                children: [
                                  _ConnectivityListener(
                                    child: child ?? const SizedBox.shrink(),
                                  ),
                                  const Align(
                                    alignment: Alignment.topCenter,
                                    child: OledShift(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          OfflineBanner(),
                                          AppUpdateBanner(),
                                        ],
                                      ),
                                    ),
                                  ),
                                  // Over everything while the demo runs
                                  // (lib/demo/demo_badge.dart).
                                  const Positioned.fill(child: DemoBadge()),
                                ],
                              ),
                            ),
                            if (!hidePlayer)
                              const RepaintBoundary(child: CastMiniPlayer()),
                          ],
                        );
                        final glass = AppColorScheme.isGlass;
                        // The backdrop slot stays in the tree even when empty so
                        // toggling the glass theme only swaps this one child and
                        // never restructures the shell below it. Restructuring
                        // would tear down the navigator subtree and drop the
                        // screen the user is on (e.g. an open settings page).
                        Widget content = Stack(
                          fit: StackFit.expand,
                          children: [
                            Positioned.fill(
                              child: glass
                                  ? GlassBackdrop(
                                      animated: GlassSettings.animatedBackdrop,
                                    )
                                  : const SizedBox.shrink(),
                            ),
                            shell,
                            if (PlatformDetection.isTV) const ScreensaverHost(),
                          ],
                        );
                        if (GlassSettings.usePackageRenderer) {
                          // Governs every package-rendered glass pane below.
                          // Benchmarks the device, throttles quality under
                          // GPU and thermal pressure, and recovers when it
                          // cools. The persisted settled quality skips the
                          // warm-up on repeat launches.
                          // ignore: experimental_member_use
                          content = GlassAdaptiveScope(
                            maxQuality: GlassCapability.adaptiveMaxQuality,
                            initialQuality: _settledGlassInitialQuality(),
                            onQualityChanged: _onGlassQualityChanged,
                            child: content,
                          );
                        }
                        // Has to sit inside MaterialApp for ScrollIntent to
                        // resolve, above the router so every route is covered,
                        // and inside the Overlay so dialogs and sheets share
                        // the same focus subtree.
                        return GamepadNavigationScope(
                          child: InputModeTracker(
                            child: _GlobalShortcutScope(
                              // Held arrows speed up in every list, as in
                              // the guide (held_arrow_navigation.dart).
                              child: HeldArrowNavigation(
                                child: Material(
                                  type: MaterialType.transparency,
                                  child: CupertinoTheme(
                                    data: CupertinoThemeData(
                                      brightness: Brightness.dark,
                                      primaryColor: AppColorScheme.accent,
                                      scaffoldBackgroundColor:
                                          AppColorScheme.background,
                                    ),
                                    child: content,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                );

                // On a television every dialog and sheet is capped at a
                // readable width that grows with Larger Text (the owner,
                // 2026-09-24, Q20). Inside the Apple TV canvas, so it
                // measures the 1324 wide screen the dialogs are drawn on.
                // Emergency alerts over everything the app draws: every
                // route, dialog, sheet and notice in the Overlay below
                // (lib/ui/widgets/emergency_alerts/emergency_alert_host.dart).
                // Its own Overlay, for anything under it that needs one; it
                // is not a dialog, so it sits beside the width cap, not in it.
                final capped = Stack(
                  fit: StackFit.expand,
                  children: [
                    TvDialogWidthScope(child: overlay),
                    const SpaceWatchLineHost(),
                    Overlay(
                      initialEntries: [
                        OverlayEntry(
                          builder: (_) => const EmergencyAlertHost(),
                        ),
                      ],
                    ),
                  ],
                );
                // Off TV the screens learn how much room they have from one
                // AdaptiveLayoutScope (size classes on iPhone and iPad, the
                // width elsewhere). Never built on a television, so nothing
                // under it changes there (.spec/IOS-IPADOS-TOUCH-DESIGN-
                // 2026-10-04.md section 7).
                final mainChild = PlatformDetection.isAppleTV
                    ? _TvUiScale(child: capped)
                    : (AdaptiveLayout.enabledForThisBuild
                          ? AdaptiveLayoutScope(child: capped)
                          : capped);

                return ListenableBuilder(
                  listenable: _prefs,
                  builder: (context, _) {
                    // iPhone and iPad: Dynamic Type alone sizes the text;
                    // UI Scaling is not offered there and a stored value is
                    // not applied on top of it (HIG audit H11).
                    final scale = AppTextScale.appScaleForThisPlatform(
                      _prefs.get(UserPreferences.desktopUiScale).scaleFactor,
                    );
                    // The pixel font renders far larger and wider than a normal
                    // face at a given size, so shrink all text to keep dense
                    // layouts from overflowing.
                    final pixelScale = AppColorScheme.isPixel ? 0.6 : 1.0;
                    // The system's Text Size times the app's own size, capped
                    // at AppTextScale.ceiling (1.6, the owner 2026-09-24). tvOS 27's
                    // accessibility sizes reach about 3.1 and used to be
                    // multiplied in with no ceiling.
                    return AppTextScaleScope(
                      appScale: scale,
                      pixelScale: pixelScale,
                      // No cap on iPhone and iPad (Dynamic Type, section 3).
                      cap: AppTextScale.ceilingForThisPlatform,
                      child: mainChild,
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class _GlobalShortcutScope extends StatefulWidget {
  final Widget child;

  /// The router Back, the thumb buttons and the remote command fallback act
  /// on. The app's own ([appRouter]) except in a test.
  final GoRouter? router;

  const _GlobalShortcutScope({required this.child, this.router});

  @override
  State<_GlobalShortcutScope> createState() => _GlobalShortcutScopeState();
}

/// The app's global shortcut scope (Back, the thumb buttons, the remote
/// command fallback) over [router] instead of [appRouter], so a test can
/// drive the real key handler on a router of its own.
@visibleForTesting
Widget globalShortcutScopeForTesting({
  required GoRouter router,
  required Widget child,
}) =>
    _GlobalShortcutScope(router: router, child: child);

/// Puts [router]'s Back dispatcher BEHIND the observers registered so far,
/// so the app's own Back chain (`didPopRoute` below) is asked first.
///
/// THE STUCK GUIDE MENU, the A12 Apple TV, 2026-11-15 (the owner: "the A12 tv
/// got stuck on a context menu from the guide"). A popRoute is offered to the
/// [WidgetsBindingObserver]s in the order they were added, and the first to
/// answer true takes it. The app's chain closes a sheet, a keyboard or a
/// popup before anything else; GoRouter's [RootBackButtonDispatcher] pops the
/// page, which over live TV is the host's PopScope, and there Back toggles
/// the guide. The scope is an ancestor of the Router, so on its first mount
/// it registers first. But the shell above it is rebuilt with a different
/// shape once the window has a size (`_TvUiScale` returns its child bare
/// while the size is zero, then wraps it), which mounts a NEW scope while
/// the old Router still holds the dispatcher's only callback: the dispatcher
/// stays where it was and the new scope lands after it. From then on every
/// popRoute went to the router first. On live TV Back comes as popRoute alone,
/// so with the guide's programme menu open each Back took the guide down
/// behind the menu or put it back up, and the menu never closed (eight
/// presses in the report, 10:46:54 to 10:47:24 local time, until Select on "Watch").
///
/// Moving the dispatcher is safe: it is re-added only when it was registered,
/// so it is never in the list twice, and its own add and remove keep working.
void keepBackChainAheadOfRouter(GoRouter router) {
  final dispatcher = router.backButtonDispatcher;
  if (dispatcher is! RootBackButtonDispatcher) return;
  final binding = WidgetsBinding.instance;
  if (binding.removeObserver(dispatcher)) binding.addObserver(dispatcher);
}

class _GlobalShortcutScopeState extends State<_GlobalShortcutScope>
    with WindowListener, WidgetsBindingObserver {
  static const _maxRouteHistoryEntries = 200;
  static const _mouseThumbNavDebounce = Duration(milliseconds: 180);

  final FocusNode _focusNode = NamedFocusNode(debugLabel: 'GlobalShortcutScope');
  final ScreensaverController _screensaverController =
      GetIt.instance<ScreensaverController>();
  // Not on web. The browser maps the thumb buttons to its own history, which
  // pops the router too, so handling them here as well moves back twice for a
  // single click.
  final bool _trackMouseThumbHistory = PlatformDetection.isDesktop;
  final List<String> _routeHistory = [];
  late final KeyEventCallback _hardwareKeyHandler;

  /// The observe-only `MTV-CMD` key probe (Apple TV, debug and profile).
  KeyEventCallback? _commandProbeHandler;
  Timer? _geometrySaveTimer;
  // Windows answers isMaximized() from an uninitialized WINDOWPLACEMENT and
  // returns whatever was on the stack, so the state is tracked from the window
  // events instead, seeded with the state the window was restored into.
  bool _isMaximized = false;
  int _routeHistoryIndex = -1;
  DateTime? _lastMouseThumbNavAt;
  String? _pendingRouteHistoryLocation;
  bool _exitDialogShowing = false;
  FocusWatchdog? _focusWatchdog;

  GoRouter get _router => widget.router ?? appRouter;

  @override
  void initState() {
    super.initState();
    globalShortcutFocusNode = _focusNode;
    _hardwareKeyHandler = _onHardwareKeyEvent;
    // Ahead of every handler that acts on a key, so the press is noted before
    // anything answers it: the app-wide sound rule keeps one press to one
    // sound (lib/ui/sound/app_sounds.dart). It never handles a key.
    AppSounds.install();
    // A Select counts only if it started and ended on the same focus target:
    // the release of a press that opened a page never activates what that
    // page focused (lib/util/focus/select_press_latch.dart).
    SelectPressLatch.instance.install();
    // One Back press, one step: the press that closed a menu, sheet or dialog
    // does nothing else (lib/util/focus/back_press_latch.dart).
    BackPressLatch.instance.install();
    if (PlatformDetection.isAppleTV) {
      _attachRemoteCommands();
      _rootBackChannel.setMethodCallHandler(_onRootBackNative);
    }
    HardwareKeyboard.instance.addHandler(_hardwareKeyHandler);
    // Only on a television, where the focus ring is the pointer and losing it
    // leaves the viewer with a dead remote. A mouse or a touchscreen can
    // always put focus back by itself.
    if (PlatformDetection.isTV) {
      _focusWatchdog = FocusWatchdog(
        navigator: () => _router.routerDelegate.navigatorKey.currentState,
      )..attach();
    }
    _screensaverController.visible.addListener(_onScreensaverVisibleChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _screensaverController.refreshWakeLock();
    });
    if (_trackMouseThumbHistory) {
      _router.routerDelegate.addListener(_onRouterStateChanged);
      _onRouterStateChanged();
    }
    WidgetsBinding.instance.addObserver(this);
    keepBackChainAheadOfRouter(_router);
    if (PlatformDetection.isDesktop) {
      final prefs = GetIt.instance<UserPreferences>();
      _isMaximized =
          prefs.get(UserPreferences.windowMaximized) &&
          !prefs.get(UserPreferences.windowFullscreen);
      windowManager.addListener(this);
      unawaited(windowManager.setPreventClose(true));
    }
  }

  String _currentRouteLocation() {
    return _router.routerDelegate.currentConfiguration.uri.toString();
  }

  void _onRouterStateChanged() {
    final location = _currentRouteLocation();
    if (_pendingRouteHistoryLocation != null) {
      final expected = _pendingRouteHistoryLocation!;
      _pendingRouteHistoryLocation = null;
      if (location == expected) {
        return;
      }
    }

    if (_routeHistoryIndex >= 0 &&
        _routeHistoryIndex < _routeHistory.length &&
        _routeHistory[_routeHistoryIndex] == location) {
      return;
    }

    if (_routeHistory.isEmpty) {
      _routeHistory.add(location);
      _routeHistoryIndex = 0;
      return;
    }

    final previousIndex = _routeHistoryIndex - 1;
    if (previousIndex >= 0 && _routeHistory[previousIndex] == location) {
      _routeHistoryIndex = previousIndex;
      return;
    }

    final nextIndex = _routeHistoryIndex + 1;
    if (nextIndex < _routeHistory.length &&
        _routeHistory[nextIndex] == location) {
      _routeHistoryIndex = nextIndex;
      return;
    }

    if (_routeHistoryIndex < _routeHistory.length - 1) {
      _routeHistory.removeRange(_routeHistoryIndex + 1, _routeHistory.length);
    }

    _routeHistory.add(location);
    _routeHistoryIndex = _routeHistory.length - 1;
    if (_routeHistory.length > _maxRouteHistoryEntries) {
      final overflow = _routeHistory.length - _maxRouteHistoryEntries;
      _routeHistory.removeRange(0, overflow);
      _routeHistoryIndex -= overflow;
    }
  }

  bool _canRouteHistoryForward() {
    return _routeHistoryIndex >= 0 &&
        _routeHistoryIndex < _routeHistory.length - 1;
  }

  void _navigateRouteHistory(int delta) {
    final next = _routeHistoryIndex + delta;
    if (next < 0 || next >= _routeHistory.length) {
      return;
    }
    _routeHistoryIndex = next;
    final target = _routeHistory[next];
    _pendingRouteHistoryLocation = target;
    _router.go(target);
  }

  bool _hasPagelessRouteOnTop(NavigatorState navigatorState) {
    var hasPagelessRouteOnTop = false;
    navigatorState.popUntil((route) {
      hasPagelessRouteOnTop = route.settings is! Page;
      return true;
    });
    return hasPagelessRouteOnTop;
  }

  bool _handleMouseBackNavigation() {
    if (_isPlayerRoute()) {
      return false;
    }

    if (OverlaySheetController.closeTopSheet()) {
      return true;
    }

    final navigatorState = _router.routerDelegate.navigatorKey.currentState;
    if (navigatorState != null && _hasPagelessRouteOnTop(navigatorState)) {
      unawaited(navigatorState.maybePop());
      return true;
    }

    if (_router.canPop()) {
      _router.pop();
      return true;
    }

    if (RemoteButtonMap.interceptsBackAtRoot && !_exitDialogShowing) {
      _exitDialogShowing = true;
      unawaited(_showExitConfirmation());
      return true;
    }

    return false;
  }

  bool _handleMouseForwardNavigation() {
    if (_isPlayerRoute()) {
      return false;
    }

    if (_canRouteHistoryForward()) {
      _navigateRouteHistory(1);
      return true;
    }

    return false;
  }

  bool _canHandleMouseThumbNavigation() {
    if (_pendingRouteHistoryLocation != null) {
      return false;
    }

    final now = DateTime.now();
    if (_lastMouseThumbNavAt != null &&
        now.difference(_lastMouseThumbNavAt!) < _mouseThumbNavDebounce) {
      return false;
    }

    _lastMouseThumbNavAt = now;
    return true;
  }

  void _onPointerDown(PointerDownEvent event) {
    OledPixelShift.instance.noteUse();
    if (PlatformDetection.isTV) {
      _screensaverController.notifyInteraction();
    }
    if (!_trackMouseThumbHistory) {
      return;
    }

    final isBackPressed = (event.buttons & kBackMouseButton) != 0;
    final isForwardPressed = (event.buttons & kForwardMouseButton) != 0;
    if (isBackPressed == isForwardPressed) {
      return;
    }
    if (!_canHandleMouseThumbNavigation()) {
      return;
    }

    if (isBackPressed) {
      _handleMouseBackNavigation();
      return;
    }
    if (isForwardPressed) {
      _handleMouseForwardNavigation();
      return;
    }
  }

  @override
  Future<bool> didPopRoute() async {
    // A Back with no key behind it (the Menu button, delivered as the
    // system's pop). Noted for the sound rule; it makes no sound itself.
    AppSounds.notePress(back: true);
    OledPixelShift.instance.noteUse();
    if (PlatformDetection.isTV && _screensaverController.dismissIfVisible()) {
      return _backTook('screensaver');
    }
    // The other half of a key press that already closed something.
    final latch = BackPressLatch.instance;
    if (latch.swallowPopRoute()) return _backTook('latch');
    if (DialogBackSuppressor.consume()) return _backTook('suppressed');
    // A full-screen emergency alert: Back dismisses it, before anything
    // under it can take the press.
    if (EmergencyAlertBack.handle()) {
      latch.noteClosed(BackHalf.popRoute);
      return _backTook('emergency-alert');
    }
    if (CustomTVTextField.closeTopKeyboard()) {
      latch.noteClosed(BackHalf.popRoute);
      return _backTook('keyboard');
    }
    if (OverlaySheetController.closeTopSheet()) {
      latch.noteClosed(BackHalf.popRoute);
      return _backTook('sheet');
    }
    if (InlineBackInterceptor.handleBack()) {
      latch.noteClosed(BackHalf.popRoute);
      return _backTook('inline');
    }
    // A dialog, menu or sheet route on top closes, ahead of the player check:
    // over a player the popRoute used to go on to the router, which popped the
    // dialog, and the escape half then reached the player's own Back (its
    // echo rule covers only a popRoute that reached the PLAYER), so one press
    // closed the dialog and opened the guide. Noted before the pop is awaited:
    // the escape half arrives in the same turn.
    final rootNavigator = _router.routerDelegate.navigatorKey.currentState;
    final popup = rootNavigator == null
        ? null
        : openPopupFor(
            focus: FocusManager.instance.primaryFocus,
            root: rootNavigator,
          );
    if (popup != null) {
      latch.noteClosed(BackHalf.popRoute);
      _backTook('popup');
      await popup.navigator.maybePop();
      return true;
    }
    if (_isPlayerRoute()) {
      // A player owns Back. The popRoute half of a press is the one that
      // always arrives (on the owner's Apple TV a real Back on live TV came as
      // popRoute only, 2026-09-25), so it goes on to the router and the
      // player's PopScope as it always did; an Escape key that follows within
      // BackPressEcho.window is the same press and the player drops it. See
      // lib/input/back_press_echo.dart for why swallowing this half (as
      // c0c66bdfb did) broke Back to the guide. The player marks the echo in
      // its PopScope, only when this half actually reached it (a film with
      // nothing under it is not reached, and its Escape must then act).
      _backTook('player');
      return false;
    }
    // Home on a television: Back with the ring in the rows takes it to the
    // main-menu pill (home_back_to_menu.dart, the owner 2026-10-17); on the pill it
    // goes on to leave the app as before.
    // From here on every answer is a step (the ring to the main-menu pill, a
    // screen popped, the exit question), and the escape half of the same
    // press must not take a second one: measured in
    // test/focus/surface_focus_standard_test.dart, the engine's popRoute
    // then escape popped two screens for one press.
    if (HomeBackToMenu.handle()) {
      latch.noteClosed(BackHalf.popRoute);
      return _backTook('home-menu');
    }
    final navigatorState = _router.routerDelegate.navigatorKey.currentState;
    if (navigatorState == null) return false;
    if (_hasPagelessRouteOnTop(navigatorState)) {
      latch.noteClosed(BackHalf.popRoute);
      _backTook('pageless');
      await navigatorState.maybePop();
      return true;
    }
    if (!_router.canPop()) {
      // Apple TV: Back at the app's own first screen belongs to tvOS, which
      // takes the viewer to the Apple TV Home Screen, at once and with no
      // sheet (the owner, 2026-09-26: "Exit straight no hold back sheet"). The
      // press is handed back unanswered: GoRouter's dispatcher finds nothing
      // to pop (Home's PopScope lets a root pop bubble on Apple TV), so the
      // framework calls SystemNavigator.pop, and the flutter-tvos engine
      // answers that by suspending the app to the Home Screen
      // (tvos/Runner/MoonTvFlutterViewController.swift has the native half;
      // test/app/root_back_leaves_to_home_screen_test.dart pins this one).
      if (!RemoteButtonMap.interceptsBackAtRoot) {
        _backTook('system');
        return false;
      }
      latch.noteClosed(BackHalf.popRoute);
      _backTook('exit');
      if (!_exitDialogShowing) {
        _exitDialogShowing = true;
        unawaited(_showExitConfirmation());
      }
      return true;
    }
    // The router pops the screen on top.
    latch.noteClosed(BackHalf.popRoute);
    _backTook('router');
    return false;
  }

  /// One `MTV-BACK` line per popRoute, naming what took it, so a report from
  /// the television shows every Back press. On live TV a Back is a popRoute
  /// alone (no key, so no `MTV-CMD` line); the 2026-11-15 report of the stuck
  /// guide menu had eight of them and not one line saying so.
  bool _backTook(String who) {
    mtvProbe('MTV-BACK popRoute took=$who');
    return true;
  }

  /// Whether a player is the page on top of the stack.
  ///
  /// Read from the route stack, never from `currentConfiguration.uri`: a
  /// push leaves that uri at the page underneath, and every film started
  /// from an item page is a push (`PlaybackLauncher` pushes `/player/video`
  /// over `/item/:id`), as is live television from the guide. Until
  /// 2026-09-25 this read the uri and answered false for the whole of such a
  /// film, so the deferred pop in [_onHardwareKeyEvent] ended the film on the
  /// same press the host had spent taking the bar down
  /// (test/app/back_in_pushed_film_test.dart).
  bool _isPlayerRoute() =>
      playerRouteOnTop(_router.routerDelegate.currentConfiguration);

  bool _isHomeRoute() =>
      topRouteLocation(_router.routerDelegate.currentConfiguration) == '/home';

  bool _isEditingText() {
    // Never reads a defunct element: the focus can still name a control of a
    // screen that closed on this very press (live_focus_context.dart).
    if (focusIsInEditableText(FocusManager.instance.primaryFocus)) {
      return true;
    }
    if (CustomTVTextField.isKeyboardVisibleNotifier.value) {
      return true;
    }
    return false;
  }

  AppRemoteCommandFallback? _commandFallback;

  /// The remote command layer (`lib/input/`), Apple TV only: every command
  /// tvOS can deliver, whatever remote sent it.
  ///
  ///  * The observe-only probe, registered ahead of the key handler below so
  ///    its line comes first. It never handles a key.
  ///  * The app-wide guard: screensaver, cold open, text entry.
  ///  * The fallback for screens with no handler of their own.
  ///  * The native channel, which is told it may send what it has held.
  void _attachRemoteCommands() {
    final router = RemoteCommandRouter.instance;
    if (mtvProbes) {
      final probe = _commandProbeHandler =
          (event) => router.observeKey(event, textInput: _isEditingText());
      HardwareKeyboard.instance.addHandler(probe);
    }
    router.guard = _remoteCommandGuard;
    final fallback = _commandFallback = AppRemoteCommandFallback(
      currentPath: () =>
          topRouteLocation(_router.routerDelegate.currentConfiguration),
      isPlayerRoute: _isPlayerRoute,
      openGuide: () {
        final navContext =
            _router.routerDelegate.navigatorKey.currentContext;
        if (navContext != null && navContext.mounted) {
          navContext.navigateToGuide();
        }
      },
      push: (route) => unawaited(_router.push<void>(route)),
      // The same back chain the Menu button's popRoute runs.
      back: () => unawaited(didPopRoute()),
    );
    router.fallback = fallback;
    router.attachNative();
  }

  /// Why a command must not act right now, or null.
  ///
  /// A key never gets this far while the screensaver is up (its own handler
  /// wakes it and eats the key). A native command has no key, so it is the
  /// one that wakes the screensaver here, and it is dropped just as the
  /// waking key is: the press that wakes the television does not also act.
  RemoteCommandGuard? _remoteCommandGuard(RemoteCommandEvent event) {
    final native = event.source != RemoteCommandSource.key;
    if (native) OledPixelShift.instance.noteUse();
    if (PlatformDetection.isTV && _screensaverController.visible.value) {
      if (native) _screensaverController.dismiss();
      return RemoteCommandGuard.screensaver;
    }
    if (native && PlatformDetection.isTV) {
      _screensaverController.notifyInteraction();
    }
    // A full-screen emergency alert owns the remote until it is dismissed:
    // no channel change, play or seek reaches the player under it.
    if (EmergencyAlertBack.takingOver) return RemoteCommandGuard.emergencyAlert;
    if (!ColdStartGate.instance.isReady) return RemoteCommandGuard.coldOpen;
    if (_isEditingText()) return RemoteCommandGuard.textInput;
    return null;
  }

  bool _onHardwareKeyEvent(KeyEvent event) {
    // A picture dimmed by OLED protection comes back with any press.
    OledPixelShift.instance.noteUse();
    if (PlatformDetection.isTV &&
        _screensaverController.handleKeyEvent(event)) {
      return true;
    }
    // The other half (or the repeats, or the release) of a Back press that
    // already closed a surface: nothing else acts on it. The focus tree's
    // half of the same key is stopped by the latch's own early handler.
    if (event.logicalKey.isBackKey &&
        BackPressLatch.instance.shouldSwallowKey(event)) {
      return true;
    }
    if (event is! KeyDownEvent) {
      return false;
    }

    final key = event.logicalKey;
    final keys = HardwareKeyboard.instance.logicalKeysPressed;
    // iPad keyboard: Command-F opens Search (section 4.6 of the iPhone/iPad
    // touch design). Not over a player, and not while typing, where the
    // field is the viewer's.
    if (IpadKeyboard.isSearchShortcut(event, keys) &&
        !_isPlayerRoute() &&
        !_isEditingText()) {
      final top =
          topRouteLocation(_router.routerDelegate.currentConfiguration);
      if (top != Destinations.search) _router.push(Destinations.search);
      return true;
    }
    final ctrlPressed =
        keys.contains(LogicalKeyboardKey.controlLeft) ||
        keys.contains(LogicalKeyboardKey.controlRight);

    final isBackspace = key == LogicalKeyboardKey.backspace;
    if (key.isBackKey) {
      if (isBackspace && _isEditingText()) {
        return false;
      }
      // Back with the on-screen keyboard up should dismiss the keyboard rather
      // than navigate. This runs ahead of the focus tree and the field has no
      // key handling of its own, so without it the route pops out from under
      // an open keyboard.
      final latch = BackPressLatch.instance;
      if (EmergencyAlertBack.handle()) {
        latch.noteClosed(BackHalf.key, key: event);
        return true;
      }
      if (CustomTVTextField.closeTopKeyboard()) {
        if (PlatformDetection.isAndroid && key == LogicalKeyboardKey.goBack) {
          DialogBackSuppressor.markDismissed();
        }
        latch.noteClosed(BackHalf.key, key: event);
        return true;
      }
      if (OverlaySheetController.closeTopSheet()) {
        latch.noteClosed(BackHalf.key, key: event);
        return true;
      }
      if (InlineBackInterceptor.handleBack()) {
        if (PlatformDetection.isAndroid && key == LogicalKeyboardKey.goBack) {
          DialogBackSuppressor.markDismissed();
        }
        latch.noteClosed(BackHalf.key, key: event);
        return true;
      }
      final focus = FocusManager.instance.primaryFocus;
      final popup = openPopupFor(
        focus: focus,
        root: _router.routerDelegate.navigatorKey.currentState,
      );
      if (popup != null) {
        // The focus tree sees every key after the handlers here, whatever they
        // return, and a popup holding focus closes itself from there through
        // its own back handler or the framework's dismiss action. Acting on it
        // here as well would pop twice, so the handler only stands aside, and
        // the latch lets this down through to it but nothing after it.
        if (focusIsInside(focus, popup.route)) {
          latch.noteClosed(BackHalf.key, key: event, treeClosesIt: true);
          return false;
        }
        // Focus wandered out of the popup, so nothing else will close it.
        latch.noteClosed(BackHalf.key, key: event);
        unawaited(popup.navigator.maybePop());
        if (PlatformDetection.isAndroid && key == LogicalKeyboardKey.goBack) {
          DialogBackSuppressor.markDismissed();
        }
        return true;
      }
      if (_isPlayerRoute()) {
        return false;
      }
      if (HomeBackToMenu.handle()) {
        latch.noteClosed(BackHalf.key, key: event);
        return true;
      }
      if (_router.canPop()) {
        // On Android the system also delivers popRoute via MethodChannel for the
        // system back button (goBack). For other back-like keys (escape, browserBack),
        // we must manually pop in Flutter even on Android.
        if (PlatformDetection.isAndroid && key == LogicalKeyboardKey.goBack) {
          return true;
        }
        // A step: a popRoute of the same press (none comes on a keyboard)
        // must not take a second.
        latch.noteClosed(BackHalf.key, key: event);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          // Checked again: the pop runs a frame later, and by then something
          // else in the same frame (a player leaving on its own, a second
          // Back from a burst of queued keys) may already have popped.
          // Measured on the Apple TV 2026-09-24: "GoError: There is nothing
          // to pop" from this line after a backgrounded app flushed its keys.
          if (!mounted || !_router.canPop()) return;
          _router.pop();
        });
      } else {
        // See didPopRoute: on Apple TV the root Back press is the system's,
        // and the popRoute half of the same press has already handed it over.
        if (!RemoteButtonMap.interceptsBackAtRoot) return false;
        if (!_exitDialogShowing) {
          if (PlatformDetection.isAndroid && key == LogicalKeyboardKey.goBack) {
            return true;
          }
          _exitDialogShowing = true;
          unawaited(_showExitConfirmation());
        }
      }
      return true;
    }

    final altPressed = keys.contains(LogicalKeyboardKey.altLeft) ||
        keys.contains(LogicalKeyboardKey.altRight);

    if (PlatformDetection.useDesktopUi &&
        (key == LogicalKeyboardKey.f11 || (key == LogicalKeyboardKey.enter && altPressed))) {
      unawaited(FullscreenHelper.toggle());
      return true;
    }

    if (PlatformDetection.isDesktop &&
        ctrlPressed &&
        key == LogicalKeyboardKey.keyQ) {
      unawaited(windowManager.close());
      return true;
    }

    return false;
  }

  Future<void> _showExitConfirmation() async {
    try {
      final shouldConfirm = GetIt.instance<UserPreferences>().get(
        UserPreferences.confirmExit,
      );
      // Not reached on Apple TV since 2026-09-26: the root Back there is
      // tvOS's (see didPopRoute), and the sheet is only the fallback in
      // _onRootBackNative. The Apple TV term stays so a future caller cannot
      // reach AppExit.closeApp from it.
      if (!shouldConfirm && !PlatformDetection.isAppleTV) {
        await AppExit.closeApp();
        return;
      }
      final navContext = _router.routerDelegate.navigatorKey.currentContext;
      if (navContext == null || !navContext.mounted) {
        return;
      }
      await showExitConfirmationDialog(navContext);
    } catch (_) {
    } finally {
      _exitDialogShowing = false;
    }
  }

  /// Where the native side says a root Back was not taken by tvOS. Shared
  /// with `tvos/Runner/MoonTvFlutterViewController.swift`
  /// (`rootBackChannelName`).
  static const MethodChannel _rootBackChannel =
      MethodChannel('moontv/root_back');

  /// The native side asked tvOS for the Home Screen after a root Back and the
  /// app was still in front a moment later. It has never been seen; it is
  /// here because a Back that does nothing on the first screen strands a
  /// viewer with no way out they can see, which `.spec/REMOTE-BUTTON-MAP.md`
  /// ranks as the worst outcome in this product. So the press is answered
  /// with the one thing that still works: the hint to press and hold Back,
  /// which tvOS handles from any screen and the app cannot intercept.
  ///
  /// Answered at once; the sheet is not waited for, so the native call never
  /// hangs on a viewer reading it.
  Future<Object?> _onRootBackNative(MethodCall call) async {
    if (call.method != 'notTaken') return null;
    mtvProbe('MTV-BACK root not taken by tvOS: showing the hold-Back hint');
    if (_exitDialogShowing) return null;
    final navContext = _router.routerDelegate.navigatorKey.currentContext;
    if (navContext == null || !navContext.mounted) return null;
    _exitDialogShowing = true;
    unawaited(showExitConfirmationDialog(navContext)
        .catchError((Object _) {})
        .whenComplete(() => _exitDialogShowing = false));
    return null;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final paused = state != AppLifecycleState.resumed;
    _screensaverController.activityPaused = paused;
    // Somebody opened the app again, or woke the television.
    if (!paused) OledPixelShift.instance.noteUse();
    _maybePausePlaybackForBackground(state);
  }

  void _maybePausePlaybackForBackground(AppLifecycleState state) {
    if (!PlatformDetection.isTV) return;
    final isBackground =
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden ||
        state == AppLifecycleState.detached;
    if (!isBackground) return;

    if (GetIt.instance.isRegistered<PlaybackManager>()) {
      final manager = GetIt.instance<PlaybackManager>();
      final item = manager.queueService.currentItem;
      bool isAudio = false;
      if (item is AggregatedItem) {
        isAudio = item.isAudioLike;
      } else if (item is String) {
        try {
          final meta = manager.currentOfflineMetadata;
          if (meta != null) {
            final type = meta['Type']?.toString();
            final mediaType = meta['MediaType']?.toString();
            isAudio =
                type == 'Audio' || type == 'AudioBook' || mediaType == 'Audio';
          }
        } catch (_) {}
      }
      if (isAudio) return;
    }

    if (!GetIt.instance.isRegistered<PlaybackArbiter>()) return;
    final arbiter = GetIt.instance<PlaybackArbiter>();
    if (arbiter.pipActive) return;
    if (GetIt.instance.isRegistered<CastService>() &&
        GetIt.instance<CastService>().activeKind != null) {
      return;
    }
    unawaited(arbiter.pauseForBackground());
  }

  @override
  void dispose() {
    _geometrySaveTimer?.cancel();
    if (PlatformDetection.isDesktop) {
      windowManager.removeListener(this);
    }
    if (_trackMouseThumbHistory) {
      _router.routerDelegate.removeListener(_onRouterStateChanged);
    }
    WidgetsBinding.instance.removeObserver(this);
    HardwareKeyboard.instance.removeHandler(_hardwareKeyHandler);
    AppSounds.uninstall();
    SelectPressLatch.instance.uninstall();
    final probe = _commandProbeHandler;
    if (probe != null) HardwareKeyboard.instance.removeHandler(probe);
    if (identical(RemoteCommandRouter.instance.fallback, _commandFallback)) {
      RemoteCommandRouter.instance.fallback = null;
      RemoteCommandRouter.instance.guard = null;
    }
    _focusWatchdog?.detach();
    if (PlatformDetection.isAppleTV) {
      _rootBackChannel.setMethodCallHandler(null);
    }
    _screensaverController.visible.removeListener(_onScreensaverVisibleChanged);
    _focusNode.dispose();
    super.dispose();
  }

  // When the screensaver comes up, silence the theme song playing under it.
  void _onScreensaverVisibleChanged() {
    if (_screensaverController.visible.value) {
      GetIt.instance<ThemeMusicService>().forceStop();
    }
  }

  Future<void> _saveWindowGeometry() async {
    try {
      final prefs = GetIt.instance<UserPreferences>();
      final isFullScreen = await windowManager.isFullScreen();
      await prefs.set(UserPreferences.windowFullscreen, isFullScreen);
      await prefs.set(UserPreferences.windowMaximized, _isMaximized);
      // Keep the last windowed bounds. Neither state reports the size the
      // window would return to, so saving either would lose the real one.
      if (isFullScreen || _isMaximized) return;
      final size = await windowManager.getSize();
      final pos = await windowManager.getPosition();
      await prefs.set(UserPreferences.windowWidth, size.width);
      await prefs.set(UserPreferences.windowHeight, size.height);
      await prefs.set(UserPreferences.windowX, pos.dx);
      await prefs.set(UserPreferences.windowY, pos.dy);
    } catch (_) {}
  }

  void _scheduleSaveGeometry() {
    _geometrySaveTimer?.cancel();
    _geometrySaveTimer = Timer(const Duration(milliseconds: 500), () {
      _saveWindowGeometry();
    });
  }

  @override
  void onWindowEvent(String eventName) {
    if (eventName == 'maximize') {
      _isMaximized = true;
    } else if (eventName == 'unmaximize') {
      _isMaximized = false;
    }
    if (eventName == 'move' ||
        eventName == 'resize' ||
        eventName == 'moved' ||
        eventName == 'resized' ||
        eventName == 'maximize' ||
        eventName == 'unmaximize' ||
        eventName == 'enter-full-screen' ||
        eventName == 'leave-full-screen') {
      _scheduleSaveGeometry();
    }
  }

  @override
  void onWindowClose() {
    unawaited(_handleWindowClose());
  }

  Future<void> _handleWindowClose() async {
    _geometrySaveTimer?.cancel();
    // Read the window bounds before hiding so the saved geometry stays correct
    // on platforms where a hidden window reports stale size or position.
    await _saveWindowGeometry();
    // Hide right away so the window disappears instantly while the slower
    // database and preference teardown finishes.
    try {
      await windowManager.hide();
    } catch (_) {}
    await AppExit.prepareForExit();
    await windowManager.destroy();
  }

  @override
  void onWindowFocus() {
    if (_isPlayerRoute()) return;
    if (_isHomeRoute()) return;
    if (FocusManager.instance.primaryFocus == null && !_focusNode.hasFocus) {
      _focusNode.requestFocus();
    }
  }

  KeyEventResult _onKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }

    final key = event.logicalKey;
    final keys = HardwareKeyboard.instance.logicalKeysPressed;
    final altPressed = keys.contains(LogicalKeyboardKey.altLeft) ||
        keys.contains(LogicalKeyboardKey.altRight);

    if ((key == LogicalKeyboardKey.enter || key == LogicalKeyboardKey.select) && !altPressed) {
      final result = activateFocusedTarget(context);
      // This Focus is the outermost one: a Select that arrives here was
      // answered by nothing under it, and with no activate action for the
      // focused thing either, nothing at all happens. A press that does
      // nothing must leave a line (the owner 2026-11-02 22:59 local time on the Apple
      // TV: two Selects, nothing logged at all).
      if (result == KeyEventResult.ignored &&
          event is KeyDownEvent &&
          PlatformDetection.isTV) {
        mtvProbe('MTV-SELECT unanswered: no screen acted on Select, '
            'focus=${describeFocusNode(FocusManager.instance.primaryFocus)} '
            'route=${_currentRouteLocation()}');
      }
      return result;
    }

    // A remote command no screen took (`lib/input/`). Never a Siri Remote
    // key: the table has no entry for any of them. On a player screen that
    // has a handler of its own this does nothing, because that screen already
    // asked about the key from its own handler and let it go on purpose.
    if (PlatformDetection.isAppleTV &&
        (!_isPlayerRoute() || !RemoteCommandRouter.instance.hasScreenHandler)) {
      final command = RemoteCommandMap.fromKeyEvent(event);
      if (command != null &&
          RemoteCommandRouter.instance.dispatch(command).stopsKey) {
        return KeyEventResult.handled;
      }
    }

    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: _onPointerDown,
      child: Focus(
        autofocus: !kIsWeb,
        focusNode: _focusNode,
        onKeyEvent: _onKeyEvent,
        child: widget.child,
      ),
    );
  }
}

class _ConnectivityListener extends ConsumerStatefulWidget {
  final Widget child;
  const _ConnectivityListener({required this.child});

  @override
  ConsumerState<_ConnectivityListener> createState() =>
      _ConnectivityListenerState();
}

class _ConnectivityListenerState extends ConsumerState<_ConnectivityListener>
    with WidgetsBindingObserver {
  bool? _wasOnline;
  bool? _wasServerReachable;
  StreamSubscription<SyncPlayUiEvent>? _syncPlayEventsSub;
  StreamSubscription<String>? _downloadErrorSub;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    ref.read(syncPlayRuntimeCoordinatorProvider);
    final manager = ref.read(syncPlayManagerProvider);
    _syncPlayEventsSub = manager.uiEvents.listen(_handleSyncPlayEvent);
    if (GetIt.instance.isRegistered<PluginSyncService>()) {
      if (GetIt.instance.isRegistered<SeerrNotificationService>()) {
        final notificationService =
            GetIt.instance<SeerrNotificationService>();
        GetIt.instance<PluginSyncService>().onSeerrNotification =
            (title, body, route, {requestId, isRequest = false}) =>
                notificationService.show(
                  title,
                  body,
                  route,
                  requestId: requestId,
                  isRequest: isRequest,
                );
      }
    }
    if (GetIt.instance.isRegistered<ServerMessagesService>()) {
      GetIt.instance<ServerMessagesService>().addListener(
        _handleServerMessagesChanged,
      );
    }
    if (GetIt.instance.isRegistered<DownloadService>()) {
      _downloadErrorSub = GetIt.instance<DownloadService>().errors.listen(
        _handleDownloadError,
      );
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _syncPlayEventsSub?.cancel();
    _downloadErrorSub?.cancel();
    if (GetIt.instance.isRegistered<PluginSyncService>()) {
      GetIt.instance<PluginSyncService>().onSeerrNotification = null;
    }
    if (GetIt.instance.isRegistered<ServerMessagesService>()) {
      GetIt.instance<ServerMessagesService>().removeListener(
        _handleServerMessagesChanged,
      );
    }
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final coordinator = ref.read(syncPlayRuntimeCoordinatorProvider);
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      coordinator.appDidEnterBackground();
      _backgroundAwareSession?.onAppBackgrounded();
    } else if (state == AppLifecycleState.resumed) {
      coordinator.appDidBecomeActive();
      RetroArtworkDataSourceFactory.notifyAppResumed();
      _backgroundAwareSession?.onAppResumed();
      if (GetIt.instance.isRegistered<ConnectivityService>()) {
        GetIt.instance<ConnectivityService>().onAppResumed();
      }
    }
  }

  /// The session that drops its server websocket in the background and
  /// reopens it on return: the phone, and the Apple TV (round 10). tvOS
  /// suspends a backgrounded app and gives it no screen, so a socket left
  /// open there swallowed a remote Play the server then counted as done; it
  /// is closed instead, the server waits, and the foreground reopens it
  /// (SessionRepository.onAppBackgrounded, remote_control_session.dart).
  /// Desktops and the other televisions stay foreground-like and keep
  /// answering remote control commands.
  SessionRepository? get _backgroundAwareSession {
    if (!PlatformDetection.isMobile && !PlatformDetection.isAppleTV) {
      return null;
    }
    if (!GetIt.instance.isRegistered<SessionRepository>()) return null;
    return GetIt.instance<SessionRepository>();
  }

  void _handleSyncPlayEvent(SyncPlayUiEvent event) {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    switch (event) {
      case SyncPlayUserJoinedEvent(:final userName):
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.syncPlayUserJoinedGroup(userName)),
            duration: const Duration(seconds: 3),
          ),
        );
      case SyncPlayUserLeftEvent(:final userName):
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.syncPlayUserLeftGroup(userName)),
            duration: const Duration(seconds: 3),
          ),
        );
      case SyncPlayLibraryAccessDeniedEvent():
        final navContext =
            appRouter.routerDelegate.navigatorKey.currentContext ?? context;
        showDialog<void>(
          context: navContext,
          builder: (ctx) => AlertDialog(
            icon: const Icon(Icons.lock_outline_rounded),
            title: Text(l10n.syncPlayAccessDeniedTitle),
            content: Text(l10n.syncPlayAccessDeniedMessage),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: Text(l10n.ok),
              ),
            ],
          ),
        );
    }
  }

  void _handleDownloadError(String message) {
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    messenger.showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 5),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  BuildContext? _navigatorContext() {
    if (!mounted) return null;
    final navContext =
        appRouter.routerDelegate.navigatorKey.currentContext ?? context;
    return navContext.mounted ? navContext : null;
  }

  /// Opens the messages window for messages the admin marked as "open the
  /// window". Nothing else opens on its own.
  void _handleServerMessagesChanged() {
    final service = GetIt.instance<ServerMessagesService>();
    if (service.pendingPopups.isEmpty) return;

    final navContext = _navigatorContext();
    if (navContext == null) return;

    service.markPopupsRead();
    showServerMessagesDialog(navContext);
  }

  /// Fires whenever server reachability flips (either way) so home swaps
  /// between live rows and offline downloaded-only rows automatically.
  void _handleServerReachabilityChanged() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      homeRefreshBus.requestNowOrAfterNavigation();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isOnline = ref.watch(isOnlineProvider);
    final serverReachable = ref.watch(activeServerReachableProvider);

    if (_wasServerReachable != null && _wasServerReachable != serverReachable) {
      _handleServerReachabilityChanged();
    }
    _wasServerReachable = serverReachable;

    if (_wasOnline != null && _wasOnline != isOnline) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isOnline
                  ? 'Back online. Syncing progress...'
                  : 'You are offline.',
            ),
            duration: const Duration(seconds: 3),
          ),
        );
      });
    }
    _wasOnline = isOnline;

    return widget.child;
  }
}

class _TvUiScale extends StatelessWidget {
  const _TvUiScale({required this.child});

  final Widget child;

  static const double _targetScale = 1.45;
  static const double _designWidth = 1920 / _targetScale;

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final realSize = mq.size;
    if (realSize.width <= 0) {
      return child;
    }
    final scale = realSize.width / _designWidth;
    final logicalSize = Size(realSize.width / scale, realSize.height / scale);
    EdgeInsets scaleInsets(EdgeInsets insets, {bool zeroTop = false}) =>
        EdgeInsets.fromLTRB(
          insets.left / scale,
          zeroTop ? 0 : insets.top / scale,
          insets.right / scale,
          insets.bottom / scale,
        );
    return FittedBox(
      fit: BoxFit.fill,
      child: SizedBox(
        width: logicalSize.width,
        height: logicalSize.height,
        child: MediaQuery(
          data: mq.copyWith(
            size: logicalSize,
            devicePixelRatio: mq.devicePixelRatio * scale,
            padding: scaleInsets(mq.padding, zeroTop: true),
            viewPadding: scaleInsets(mq.viewPadding, zeroTop: true),
            viewInsets: scaleInsets(mq.viewInsets),
          ),
          child: child,
        ),
      ),
    );
  }
}
