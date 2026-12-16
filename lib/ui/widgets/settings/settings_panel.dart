import 'package:custom_tv_text_field/custom_tv_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../l10n/app_localizations.dart';
import '../../../util/platform_detection.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/system_motion.dart';
import '../../theme/app_theme.dart';
import '../adaptive/adaptive_glass.dart';
import '../../sound/app_sounds.dart';
import '../focus/tv_surface.dart';
import '../oled/oled_shift.dart';
import '../overlay_sheet.dart';
import 'preference_tiles.dart';
import '../../../util/focus/named_focus_node.dart';

class SettingsPanel extends StatelessWidget {
  final Widget child;

  /// Stable key so the nested navigator survives theme changes: some themes
  /// (Glass, the pixel theme) wrap the panel in a different widget, which would
  /// otherwise rebuild the navigator and drop the user back to the root.
  final GlobalKey navigatorKey;

  static final isOpenNotifier = ValueNotifier<bool>(false);

  const SettingsPanel({
    super.key,
    required this.child,
    required this.navigatorKey,
  });

  /// How long the panel takes to slide in, when motion is allowed.
  static const Duration openDuration = Duration(milliseconds: 220);

  /// The dim over the screen behind the panel: the theme scrim at 54%,
  /// opaque under Reduce Transparency and raised under Increase Contrast
  /// (AppTheme.modalBarrierColor, the rule every dialog barrier follows).
  static Color barrierColor() => AppTheme.modalBarrierColor(
    scrim: AppColorScheme.scrim.withValues(alpha: 0.54),
  );

  static Future<void> open(BuildContext context, Widget content) {
    // The control that opened the panel gets the ring back when it closes
    // (the surface standard, lib/ui/widgets/focus/tv_surface.dart). The
    // unfocus below used to clear the screen's memory of it, so the ring came
    // back to the screen's first item, or to its bare scope.
    final opener = SurfaceOpener.capture();
    FocusManager.instance.primaryFocus?.unfocus();
    final l10n = AppLocalizations.of(context);
    isOpenNotifier.value = true;
    final navigatorKey = GlobalKey();
    final reduceMotion = systemReduceMotion(context);
    final future = showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: l10n.settings,
      barrierColor: barrierColor(),
      // Under Reduce Motion the panel is simply there.
      transitionDuration: reduceMotion ? Duration.zero : openDuration,
      pageBuilder: (_, anim, _) => TvSurfaceScope(
        debugLabel: 'settings panel',
        child: SettingsPanel(navigatorKey: navigatorKey, child: content),
      ),
      transitionBuilder: (context, anim, secondAnim, child) =>
          transition(anim, child),
    );
    return future.whenComplete(() {
      isOpenNotifier.value = false;
      opener.restore();
    });
  }

  /// How the panel arrives and leaves: it slides in from the right edge. On
  /// the Liquid Glass look its glass condenses as it slides (decision D4:
  /// panes form and dissolve, they do not fade as finished sheets); on the
  /// other looks it fades as it slides, as it always has. Under Reduce
  /// Motion the route takes no time, so the panel is simply there.
  @visibleForTesting
  static Widget transition(Animation<double> anim, Widget child) {
    final slide = Tween<Offset>(
      begin: const Offset(1.0, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic));
    return SlideTransition(
      position: slide,
      child: GlassSettings.liquidLook
          ? GlassPresenceTransition(animation: anim, child: child)
          : FadeTransition(opacity: anim, child: child),
    );
  }

  /// The panel's fill where the glass look is off, and the base its sheen is
  /// built from: the theme surface, opaque under Reduce Transparency.
  static Color fallbackColor(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;
    return GlassSettings.reduceTransparency
        ? surface.withValues(alpha: 1)
        : surface;
  }

  /// The panel's own theme: every settings page is a [Scaffold] with an
  /// [AppBar], and both paint the theme background (80% opaque under Glass,
  /// solid elsewhere) over the pane. Inside the panel they are clear, so the
  /// pane is what the viewer sees behind every page.
  static ThemeData panelTheme(ThemeData theme) => theme.copyWith(
    scaffoldBackgroundColor: Colors.transparent,
    appBarTheme: theme.appBarTheme.copyWith(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      elevation: 0,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isMobile = PlatformDetection.useMobileUi;
    final panelWidth = PlatformDetection.isAppleTV
        ? (screenWidth * 0.42).clamp(560.0, screenWidth)
        : isMobile
        ? screenWidth
        : (screenWidth - 16).clamp(320.0, 420.0);
    // Square under the Pixel theme; glassPane rounds with a raw radius, so
    // the theme's corners are asked for here.
    final panelCorner = (isMobile || AppColorScheme.isPixel) ? 0.0 : 16.0;
    final Widget body = SizedBox(
      width: panelWidth,
      height: double.infinity,
      child: Theme(
        data: panelTheme(Theme.of(context)),
        child: SettingsListTypography(
          // OLED protection: the panel is a dialog route, so the theme's
          // page transition never moves it. What is in it moves with the one
          // clock; the sheet itself stays against the screen's edge, so no
          // strip opens beside it (the sheet clips the 2 px).
          child: OledShift(
            child: ScaffoldMessenger(
              child: _SettingsNavigator(key: navigatorKey, initial: child),
            ),
          ),
        ),
      ),
    );
    // The panel is glass on every theme wherever the glass look is on (always
    // on Apple TV unless Interface Style is Material under a non-glass
    // theme): frost at the device's Glass Quality, the near-opaque sheen
    // under Reduce Transparency, the high contrast scrim under Increase
    // Contrast, all from glassPane. It was glass under the Glass theme only,
    // a flat surface under Moonfin by default, and a raw blur under the Apple
    // interface style that ignored both accessibility settings. Reinforced,
    // because it holds a page of text over whatever is behind it.
    Widget content = adaptiveGlass(
      context: context,
      fallbackColor: fallbackColor(context),
      cornerRadius: panelCorner,
      blur: 32,
      reinforced: true,
      child: body,
    );
    final navBorder = ThemeRegistry.active.borders.navBorder;
    if (navBorder != null) {
      content = DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(border: Border(left: navBorder)),
        child: content,
      );
    }
    return Align(
      alignment: Alignment.centerRight,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.horizontal(
          left: Radius.circular(panelCorner),
        ),
        clipBehavior: Clip.antiAlias,
        child: content,
      ),
    );
  }
}

class _SettingsNavigator extends StatefulWidget {
  final Widget initial;

  const _SettingsNavigator({super.key, required this.initial});

  @override
  State<_SettingsNavigator> createState() => _SettingsNavigatorState();
}

class _SettingsNavigatorState extends State<_SettingsNavigator> {
  final _navKey = GlobalKey<NavigatorState>();

  /// Back out of a settings page makes the falling tone, as it does out of
  /// any other screen (lib/ui/sound/app_sounds.dart).
  final _sounds = AppSoundsRouteObserver();
  final _trapScope = NamedFocusScopeNode(
    debugLabel: 'SettingsPanelTrap',
    traversalEdgeBehavior: TraversalEdgeBehavior.stop,
  );
  bool _rootDismissInProgress = false;

  @override
  void dispose() {
    _trapScope.dispose();
    super.dispose();
  }

  void _handleBackDismiss() {
    // An open TV keyboard owns back, so close it instead of popping the panel
    // out from underneath it.
    if (CustomTVTextField.closeTopKeyboard()) return;
    final navigator = _navKey.currentState;
    if (navigator != null && navigator.canPop()) {
      navigator.pop();
      return;
    }
    if (_rootDismissInProgress || !mounted) {
      return;
    }
    _rootDismissInProgress = true;
    DialogBackSuppressor.markDismissed();
    Navigator.of(context, rootNavigator: true).pop();
  }

  @override
  Widget build(BuildContext context) {
    return FocusScope(
      node: _trapScope,
      autofocus: true,
      child: Focus(
        onKeyEvent: (_, event) {
          if (!event.logicalKey.isContextMenuKey) {
            return KeyEventResult.ignored;
          }
          if (event is! KeyDownEvent) {
            return KeyEventResult.handled;
          }
          _handleBackDismiss();
          return KeyEventResult.handled;
        },
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) {
            if (didPop) return;
            _handleBackDismiss();
          },
          child: Navigator(
            key: _navKey,
            observers: [_sounds],
            // A plain page route rather than a MaterialPageRoute: a
            // MaterialPageRoute only animates out under another Material
            // route, and the pages pushed over it here are not. The first
            // page fades out while the next slides over it, because the pages
            // are clear and would otherwise show through each other.
            onGenerateRoute: (_) => PageRouteBuilder<void>(
              pageBuilder: (_, _, _) => widget.initial,
              transitionsBuilder: (_, _, covered, child) => FadeTransition(
                opacity: ReverseAnimation(covered),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

extension SettingsPush on BuildContext {
  Future<void> pushSettingsScreen(Widget screen, {FocusNode? returnFocus}) {
    final focusToRestore = returnFocus ?? FocusManager.instance.primaryFocus;
    return Navigator.of(this)
        .push(
          PageRouteBuilder(
            pageBuilder: (_, _, _) => _AutoFocusWrapper(child: screen),
            // One frame under Reduce Motion, both ways.
            transitionDuration: systemReduceMotion(this)
                ? Duration.zero
                : const Duration(milliseconds: 160),
            reverseTransitionDuration: systemReduceMotion(this)
                ? Duration.zero
                : const Duration(milliseconds: 130),
            transitionsBuilder: (context, anim, secondary, child) {
              final slide =
                  Tween<Offset>(
                    begin: const Offset(1.0, 0.0),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(parent: anim, curve: Curves.easeOutCubic),
                  );
              // The pages are clear so the panel's glass shows behind every
              // one of them, so the page being covered fades out as the next
              // slides over it, and the two never show through each other.
              return FadeTransition(
                opacity: ReverseAnimation(secondary),
                child: SlideTransition(position: slide, child: child),
              );
            },
          ),
        )
        .then((_) {
          if (focusToRestore != null && focusToRestore.context != null) {
            focusToRestore.requestFocus();
          }
        });
  }
}

class _AutoFocusWrapper extends StatefulWidget {
  final Widget child;
  const _AutoFocusWrapper({required this.child});

  @override
  State<_AutoFocusWrapper> createState() => _AutoFocusWrapperState();
}

class _AutoFocusWrapperState extends State<_AutoFocusWrapper> {
  @override
  void initState() {
    super.initState();
    _scheduleInitialFocus();
  }

  void _scheduleInitialFocus({int attempt = 0}) {
    if (!mounted || attempt > 15) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final scope = FocusScope.of(context);
      if (scope.hasFocus) return;
      final didFocus = scope.focusInDirection(TraversalDirection.down);
      if (!didFocus && attempt < 15) {
        Future<void>.delayed(const Duration(milliseconds: 16), () {
          _scheduleInitialFocus(attempt: attempt + 1);
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

