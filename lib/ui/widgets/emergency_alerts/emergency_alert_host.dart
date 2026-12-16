/// Emergency alerts over everything: the player, the menus, the guide, the
/// grid and the second picture, on the television and the phone (the owner,
/// 2026-11-17: "It needs to be visible", "as graphical as possible and
/// highly readable", "match the style of the app").
///
/// WHERE IT SITS. lib/app.dart puts [EmergencyAlertHost] in a Stack over the
/// app's root Overlay, inside the television's canvas scale, so it is drawn
/// above every route, dialog, sheet and floating notice the app has.
///
/// THE BANNER is a strip along the bottom of the screen, the height of the
/// player drawer's transport row (the owner, 2026-11-18; emergency_alert_strip.dart
/// has the sizes, the place, and the television's two ways in). It never takes
/// focus by itself: what the person was doing keeps the remote; on the
/// television a Down with nowhere left to go puts the ring on it
/// ([EmergencyAlertStripFocus]) and Select there opens it. A new alert is held
/// on it while it is read, then takes turns with the others until each
/// expires. Its details (the whole text, More info, Dismiss, Remind me,
/// Watch local station, Français) open with a tap on a phone or iPad and,
/// on the television, with Select on the strip or Play/Pause held. They hold
/// the ring as a layer in front of every route (2026-12-08: the live player
/// took it back every frame and the ring pulsed on Close). A full-screen
/// alert that was
/// dismissed is on the strip too. An alert left unacknowledged past its
/// slide-away time (EmergencyAlertService, "SLIDE AWAY") leaves the strip by
/// itself: when it was the last one there, the strip eases down off the
/// bottom of the screen ([EmergencyAlertSlideOff]; a plain fade under Reduce
/// Motion). THE FULL SCREEN takes focus and keeps it (and the
/// remote's transport commands) until it is dismissed with Dismiss or Back;
/// focus then goes back where it was. Its buttons are the fixed actions the
/// home's catalog lists (Dismiss always; Watch local station, More info,
/// Remind me in N minutes), never anything the home sends as code.
///
/// LISTEN TO WEATHER RADIO (2026-11-28, the owner: "is there a button somewhere to
/// listen in to the radio normally?"): on an alert heard on NOAA Weather
/// Radio, and on any alert while the house's receiver is listening, when the
/// home offers its radio channel (the answer's radioListen) and the guide
/// has it. It opens that channel (1.2) like Watch local station does: what
/// the alert paused is not resumed.
///
/// HOW AN ALERT LOOKS comes from the catalog ([AlertLook]): an icon and a
/// colour from the app's own fixed sets, by key, with the catalog's fallback
/// for a key this build does not know.
///
/// Drawn with the app's own glass (`adaptiveGlass`, the zero-blur sheen tier
/// over video, so nothing heavy per frame on the older Apple TV), the app's
/// type ladder and its glass buttons; the alert's level colour is the band
/// across the top. The words sit on a near-opaque panel so they meet WCAG AA
/// over any picture (lib/emergency_alerts/emergency_alert_palette.dart).
library;

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../emergency_alerts/emergency_alert.dart';
import '../../../emergency_alerts/emergency_alert_catalog.dart';
import '../../../emergency_alerts/emergency_alert_palette.dart';
import '../../../emergency_alerts/emergency_alert_service.dart';
import '../../../emergency_alerts/emergency_alert_words.dart';
import '../../../emergency_alerts/local_station.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/named_focus_node.dart';
import '../../../util/platform_detection.dart';
import '../../../util/system_motion.dart';
import '../../screens/livetv/overlay/live_overlay_constants.dart';
import '../../navigation/deep_link_navigator.dart';
import '../../navigation/destinations.dart';
import '../../screensaver/screensaver_controller.dart';
import '../adaptive/adaptive_glass.dart';
import '../app_glass_button.dart';
import '../oled/oled_shift.dart';
import '../overlay_sheet.dart';
import 'emergency_alert_strip.dart';

/// Back while a full-screen alert is up dismisses it, ahead of anything
/// else the app's Back chain would do (lib/app.dart asks [handle] first).
/// [takingOver] also stops the remote's transport commands reaching the
/// player under it.
abstract final class EmergencyAlertBack {
  static VoidCallback? _onBack;

  static bool get takingOver => _onBack != null;

  static bool handle() {
    final f = _onBack;
    if (f == null) return false;
    f();
    return true;
  }

  @visibleForTesting
  static void debugReset() => _onBack = null;
}

bool get _tv => PlatformDetection.useLeanbackUi;

bool _use24Hour() {
  try {
    return GetIt.instance<UserPreferences>().get(
      UserPreferences.use24HourClock,
    );
  } catch (_) {
    return false;
  }
}

class EmergencyAlertHost extends StatefulWidget {
  const EmergencyAlertHost(
      {super.key, this.service, this.findLocal, this.findRadio});

  /// For tests; the app's own service otherwise.
  final EmergencyAlertService? service;

  /// For tests; the signed-in server's antenna channel otherwise.
  final Future<String?> Function()? findLocal;

  /// For tests; the weather radio's channel on the signed-in server otherwise.
  final Future<String?> Function(AlertRadioListen? radio)? findRadio;

  @override
  State<EmergencyAlertHost> createState() => _EmergencyAlertHostState();
}

class _EmergencyAlertHostState extends State<EmergencyAlertHost> {
  EmergencyAlertService get _svc =>
      widget.service ?? EmergencyAlertService.instance;

  /// A bar opened by a tap (phone and tablet), read in full. Not dismissed
  /// by closing it; it simply closes.
  EmergencyAlert? _viewing;
  final Set<String> _announced = <String>{};

  /// The alert the strip is showing now.
  EmergencyAlert? _showing;

  /// What the strip carried when it was last drawn, and, when its last
  /// alert slid away by itself, that strip easing off the screen.
  List<EmergencyAlert> _lastStrip = const <EmergencyAlert>[];
  List<EmergencyAlert>? _leaving;

  /// Television: Play/Pause held opens the strip's alert.
  late final EmergencyAlertHoldToOpen _hold =
      EmergencyAlertHoldToOpen(onHold: _openShowing);

  /// Television: the ring on the strip, and Select there.
  late final EmergencyAlertStripFocus _ring = EmergencyAlertStripFocus(
    onSelect: _openShowing,
    blocked: _ringBlocked,
  );

  /// Where the ring goes back to when the details opened from the strip
  /// close (the strip itself is not drawn while they are up).
  FocusNode? _restoreTo;

  bool _ringBlocked() {
    if (EmergencyAlertBack.takingOver) return true;
    try {
      if (GetIt.instance.isRegistered<ScreensaverController>() &&
          GetIt.instance<ScreensaverController>().visible.value) {
        return true;
      }
    } catch (_) {}
    return false;
  }

  @override
  void initState() {
    super.initState();
    _svc.addListener(_onChange);
    _lastStrip = _svc.presentation.takeover == null
        ? _svc.presentation.strip
        : const <EmergencyAlert>[];
    _syncHold();
  }

  /// The strip is up, on a television, with nothing over it.
  void _syncHold() {
    final p = _svc.presentation;
    final up = _tv &&
        p.takeover == null &&
        _viewing == null &&
        p.strip.isNotEmpty;
    _hold.wanted = up;
    _ring.wanted = up;
  }

  /// The strip's alert opened: by Select with the ring on the strip, or by
  /// Play/Pause held wherever the ring is.
  void _openShowing() {
    if (!mounted) return;
    final a = _showing;
    if (a == null || !_svc.presentation.strip.contains(a)) return;
    _restoreTo = _ring.hasFocus ? _ring.handOff() : null;
    setState(() => _viewing = a);
    _syncHold();
  }

  void _closeViewing() {
    if (!mounted) return;
    setState(() => _viewing = null);
    _syncHold();
  }

  @override
  void didUpdateWidget(covariant EmergencyAlertHost oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.service != widget.service) {
      (oldWidget.service ?? EmergencyAlertService.instance).removeListener(
        _onChange,
      );
      _svc.addListener(_onChange);
    }
  }

  @override
  void dispose() {
    _svc.removeListener(_onChange);
    _hold.dispose();
    _ring.dispose();
    super.dispose();
  }

  void _onChange() {
    if (!mounted) return;
    final p = _svc.presentation;
    final shown = p.takeover ?? p.expandedBanner;
    if (shown != null && _announced.add(shown.memoryKey)) {
      // VoiceOver: a new alert is said at once, interrupting (assertive),
      // with its event, area and headline.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        unawaited(
          SemanticsService.sendAnnouncement(
            View.of(context),
            EmergencyAlertWords.announce(
              shown,
              typeName: _svc.lookOf(shown).typeName,
            ),
            Directionality.maybeOf(context) ?? TextDirection.ltr,
            assertiveness: Assertiveness.assertive,
          ),
        );
      });
    }
    if (p.takeover != null) {
      // The screensaver gives way to a full-screen alert.
      try {
        if (GetIt.instance.isRegistered<ScreensaverController>()) {
          GetIt.instance<ScreensaverController>().dismissIfVisible();
        }
      } catch (_) {}
    }
    final viewing = _viewing;
    if (viewing != null &&
        !_svc.alerts.any((a) => a.memoryKey == viewing.memoryKey)) {
      _viewing = null;
    }
    // The strip emptied because what was on it slid away: it eases off
    // the screen rather than vanishing. Anything else on screen ends that.
    final slid = {for (final a in p.slidAway) a.memoryKey};
    if (p.strip.isNotEmpty || p.takeover != null || _viewing != null) {
      _leaving = null;
    } else if (_lastStrip.isNotEmpty &&
        _lastStrip.any((a) => slid.contains(a.memoryKey))) {
      _leaving = _lastStrip;
    }
    _lastStrip = p.takeover == null && _viewing == null
        ? p.strip
        : const <EmergencyAlert>[];
    setState(() {});
    _syncHold();
  }

  /// The local station, never one of the house's own channels (the weather
  /// radio by the name the home gives it).
  Future<String?> _findLocal() {
    final name = _svc.answer.radioListen?.channelName;
    return findLocalStation(
        notThese: name == null ? const <String>{} : <String>{name});
  }

  @override
  Widget build(BuildContext context) {
    final p = _svc.presentation;
    final takeover = p.takeover;
    final viewing = _viewing;
    final Widget content;
    if (takeover != null) {
      final catalog = _svc.catalog;
      content = EmergencyAlertFullScreen(
        key: ValueKey('full-${takeover.memoryKey}'),
        alert: takeover,
        look: catalog.lookOf(takeover),
        actions: catalog.actions,
        snoozeMinutes: catalog.snoozeMinutes,
        waiting: p.takeoversWaiting,
        findLocal: widget.findLocal ?? _findLocal,
        radio: _svc.radioListen,
        findRadio: widget.findRadio ?? findWeatherRadio,
        onDismiss: () => _svc.dismiss(takeover),
        onSnooze: () => _svc.snooze(takeover),
        onWatchLocal: (channelId) {
          _svc.leavingForLocalStation(takeover);
          navigateWhenReady(Destinations.liveTvChannel(channelId));
        },
        onListenRadio: (channelId) {
          _svc.leavingForLocalStation(takeover);
          navigateWhenReady(Destinations.liveTvChannel(channelId));
        },
      );
    } else if (viewing != null) {
      // The strip's alert, opened: Dismiss takes it off the strip, Remind me
      // takes it off for the catalog's minutes, Back only closes this.
      final catalog = _svc.catalog;
      content = EmergencyAlertFullScreen(
        key: ValueKey('view-${viewing.memoryKey}'),
        alert: viewing,
        restoreTo: _restoreTo,
        look: catalog.lookOf(viewing),
        actions: catalog.actions,
        snoozeMinutes: catalog.snoozeMinutes,
        waiting: 0,
        findLocal: widget.findLocal ?? _findLocal,
        radio: _svc.radioListen,
        findRadio: widget.findRadio ?? findWeatherRadio,
        onDismiss: () {
          _closeViewing();
          _svc.hide(viewing);
        },
        onBackOnly: _closeViewing,
        onSnooze: viewing.sample
            ? null
            : () {
                _closeViewing();
                _svc.snooze(viewing);
              },
        onWatchLocal: (channelId) {
          _closeViewing();
          _svc.leavingForLocalStation(viewing);
          navigateWhenReady(Destinations.liveTvChannel(channelId));
        },
        onListenRadio: (channelId) {
          _closeViewing();
          _svc.leavingForLocalStation(viewing);
          navigateWhenReady(Destinations.liveTvChannel(channelId));
        },
      );
    } else if (p.strip.isNotEmpty) {
      content = _StripPlace(
        child: EmergencyAlertStrip(
          alerts: p.strip,
          fresh: p.expandedBanner,
          lookOf: _svc.lookOf,
          tv: _tv,
          onRead: () {
            final e = p.expandedBanner;
            if (e != null) _svc.bannerRead(e);
          },
          onShowing: (a) => _showing = a,
          focus: _tv ? _ring : null,
          onOpen: PlatformDetection.useMobileUi
              ? (a) {
                  setState(() => _viewing = a);
                  _syncHold();
                }
              : null,
        ),
      );
    } else if (_leaving case final leaving?) {
      content = _StripPlace(
        child: EmergencyAlertSlideOff(
          key: ValueKey('leaving-${leaving.first.memoryKey}'),
          onDone: () {
            if (mounted) setState(() => _leaving = null);
          },
          child: EmergencyAlertStrip(
            alerts: leaving,
            lookOf: _svc.lookOf,
            tv: _tv,
          ),
        ),
      );
    } else {
      content = const SizedBox.shrink();
    }
    return Material(type: MaterialType.transparency, child: content);
  }
}

// ---------------------------------------------------------------------------
// The strip sliding away by itself (the owner, 2026-11-22: "non consequential
// alerts should slide away over time if not acknowledged").

/// Eases its [child] (the strip) down off the bottom of the screen, fading as
/// it goes, then calls [onDone]. Gentle: [duration], slow at first. Under
/// Reduce Motion nothing moves; it simply fades ([reduceMotionDuration]),
/// Apple's dissolve in place of a slide.
class EmergencyAlertSlideOff extends StatefulWidget {
  const EmergencyAlertSlideOff({
    super.key,
    required this.child,
    required this.onDone,
  });

  final Widget child;
  final VoidCallback onDone;

  static const Duration duration = Duration(milliseconds: 1200);
  static const Duration reduceMotionDuration = Duration(milliseconds: 400);

  @override
  State<EmergencyAlertSlideOff> createState() => _EmergencyAlertSlideOffState();
}

class _EmergencyAlertSlideOffState extends State<EmergencyAlertSlideOff>
    with SingleTickerProviderStateMixin {
  late final AnimationController _go = AnimationController(vsync: this)
    ..addStatusListener((s) {
      if (s == AnimationStatus.completed) widget.onDone();
    });
  bool _started = false;
  bool _reduce = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    _reduce = systemReduceMotion(context);
    _go.duration = _reduce
        ? EmergencyAlertSlideOff.reduceMotionDuration
        : EmergencyAlertSlideOff.duration;
    unawaited(_go.forward());
  }

  @override
  void dispose() {
    _go.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final fade = ReverseAnimation(CurvedAnimation(
      parent: _go,
      curve: _reduce ? Curves.easeOut : const Interval(0.35, 1, curve: Curves.easeIn),
    ));
    Widget out = FadeTransition(opacity: fade, child: widget.child);
    if (!_reduce) {
      out = SlideTransition(
        key: const ValueKey('emergency-alert-strip-slide-off'),
        position: Tween<Offset>(begin: Offset.zero, end: const Offset(0, 1))
            .animate(CurvedAnimation(parent: _go, curve: Curves.easeInOutCubic)),
        child: out,
      );
    }
    // Leaving: never a target for a tap or the remote.
    return IgnorePointer(child: out);
  }
}

// ---------------------------------------------------------------------------
// The strip's place: on the bottom edge, or standing on whatever owns the
// bottom of the screen (the drawer, the phone players' bars, the tab bar).

class _StripPlace extends StatelessWidget {
  const _StripPlace({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final reduce = systemReduceMotion(context);
    return ValueListenableBuilder<double>(
      valueListenable: EmergencyAlertStripRoom.bottom,
      builder: (context, room, _) => Stack(
        children: [
          AnimatedPositioned(
            key: const ValueKey('emergency-alert-strip'),
            duration:
                reduce ? Duration.zero : EmergencyAlertStripMetrics.ride,
            curve: LiveOverlayConstants.stageCurve,
            left: 0,
            right: 0,
            bottom: room,
            // A banner never takes the remote from what the person is doing:
            // the ring comes to it only when the viewer brings it
            // ([EmergencyAlertStripFocus], television). On a phone, never.
            child: ExcludeFocus(excluding: !_tv, child: child),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// The full screen.

class EmergencyAlertFullScreen extends StatefulWidget {
  const EmergencyAlertFullScreen({
    super.key,
    required this.alert,
    required this.waiting,
    required this.onDismiss,
    required this.onWatchLocal,
    required this.findLocal,
    this.look,
    this.actions,
    this.snoozeMinutes = AlertCatalog.defaultSnoozeMinutes,
    this.onSnooze,
    this.onBackOnly,
    this.radio,
    this.findRadio,
    this.onListenRadio,
    this.restoreTo,
  });

  final EmergencyAlert alert;

  /// Where the ring goes when this closes (null: wherever it was when this
  /// opened). The strip's alert opened from the strip gives back to where
  /// the ring was before it went onto the strip.
  final FocusNode? restoreTo;

  /// Its icon and colour (the catalog's; the fallback's when null).
  final AlertLook? look;

  /// The actions the catalog lists (every one when null). Dismiss always.
  final Set<AlertAction>? actions;
  final int snoozeMinutes;
  final int waiting;
  final VoidCallback onDismiss;

  /// Null: no snooze (a sample opened from the strip).
  final VoidCallback? onSnooze;

  /// What Back does when it is not Dismiss: the strip's alert, opened, is
  /// only closed by Back (Dismiss takes it off the strip). Null: Back
  /// dismisses, as on the full-screen alert.
  final VoidCallback? onBackOnly;
  final void Function(String channelId) onWatchLocal;

  /// The app's own antenna pick, used when the alert names no channel.
  final Future<String?> Function() findLocal;

  /// The home's weather radio channel (null: an older home, or none).
  final AlertRadioListen? radio;

  /// Finds [radio]'s channel in the guide; null: no radio button.
  final Future<String?> Function(AlertRadioListen? radio)? findRadio;

  /// "Listen to weather radio": opens that channel.
  final void Function(String channelId)? onListenRadio;

  /// The radio button is offered on an alert the radio heard, and on any
  /// alert while the receiver is listening; always only when the home offers
  /// the channel. A sample never offers it.
  static bool offersRadio(EmergencyAlert a, AlertRadioListen? radio) =>
      radio != null &&
      radio.available &&
      !a.sample &&
      (a.source == 'radio' || radio.listening);

  @override
  State<EmergencyAlertFullScreen> createState() =>
      _EmergencyAlertFullScreenState();
}

class _EmergencyAlertFullScreenState extends State<EmergencyAlertFullScreen> {
  final FocusScopeNode _scope = NamedFocusScopeNode(debugLabel: 'EmergencyAlert');
  final FocusNode _dismissNode = NamedFocusNode(debugLabel: 'EmergencyAlertDismiss');
  final ScrollController _scroll = ScrollController();
  final FocusNode _infoBackNode =
      NamedFocusNode(debugLabel: 'EmergencyAlertInfoBack');
  FocusNode? _restore;
  String? _localChannel;
  String? _radioChannel;
  bool _french = false;
  bool _closing = false;

  /// "More info" is open: the whole text and every translation.
  bool _info = false;

  bool _offers(AlertAction a) => widget.actions?.contains(a) ?? true;

  /// This card as a layer in front of every route
  /// ([OverlaySheetController.openFrontLayer]): Back reaches it first, and
  /// no screen under it takes the ring back to its own route while it is up.
  late final VoidCallback _layerClose = _back;

  @override
  void initState() {
    super.initState();
    _restore = widget.restoreTo ?? FocusManager.instance.primaryFocus;
    EmergencyAlertBack._onBack = _back;
    OverlaySheetController.openFrontLayer(_layerClose);
    FocusManager.instance.addListener(_keepFocus);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _dismissNode.requestFocus();
    });
    _findRadio();
    final named = widget.alert.localChannelId;
    if (named != null && named.isNotEmpty) {
      // The home named the station: no need to look for one.
      _localChannel = named;
      return;
    }
    if (!_offers(AlertAction.watchLocal)) return;
    unawaited(
      widget
          .findLocal()
          .then((id) {
            if (mounted && id != null) setState(() => _localChannel = id);
          })
          .catchError((Object _) {}),
    );
  }

  /// Bumped on every new look for the radio, so an answer to an older one
  /// (the radio since gone, or offered again) is not drawn.
  int _radioAsk = 0;

  /// Looks for the radio's channel when this alert offers it; the button
  /// goes at once when it does not.
  void _findRadio() {
    final ask = ++_radioAsk;
    final findRadio = widget.findRadio;
    if (findRadio == null ||
        widget.onListenRadio == null ||
        !EmergencyAlertFullScreen.offersRadio(widget.alert, widget.radio)) {
      _radioChannel = null;
      return;
    }
    void found(String? id) {
      if (mounted && ask == _radioAsk) setState(() => _radioChannel = id);
    }

    unawaited(
      findRadio(widget.radio).then(found).catchError((Object _) => found(null)),
    );
  }

  @override
  void didUpdateWidget(covariant EmergencyAlertFullScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    // The home's answer changes under an open alert (the radio comes back,
    // or goes): the button follows it, without the alert being reopened.
    if (oldWidget.radio != widget.radio) _findRadio();
  }

  /// Focus stays on the alert while it is up: anything under it that asks
  /// for focus (a player's own refocus, the focus watchdog) is put back, on
  /// the button the viewer was on, never back to the first one (2026-12-08:
  /// put back on Close every time, a Right that reached Dismiss looked like
  /// a Right that did nothing).
  void _keepFocus() {
    if (_closing || !mounted) return;
    if (_scope.hasFocus) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _closing || _scope.hasFocus) return;
      final last = _scope.focusedChild;
      if (last != null && last.context != null && last.canRequestFocus) {
        last.requestFocus();
        return;
      }
      (_info ? _infoBackNode : _dismissNode).requestFocus();
    });
  }

  /// Back: out of More info first, else dismiss (or, for the strip's alert
  /// opened, close).
  void _back() {
    if (_info) {
      _showInfo(false);
      return;
    }
    final close = widget.onBackOnly;
    if (close != null) {
      if (_closing) return;
      _closing = true;
      close();
      return;
    }
    _dismiss();
  }

  void _showInfo(bool on) {
    if (_closing) return;
    setState(() => _info = on);
    if (_scroll.hasClients) _scroll.jumpTo(0);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      (on ? _infoBackNode : _dismissNode).requestFocus();
    });
  }

  void _snooze() {
    final f = widget.onSnooze;
    if (f == null || _closing) return;
    _closing = true;
    f();
  }

  void _dismiss() {
    if (_closing) return;
    _closing = true;
    widget.onDismiss();
  }

  void _watchLocal() {
    final id = _localChannel;
    if (id == null || _closing) return;
    _closing = true;
    widget.onWatchLocal(id);
  }

  void _listenRadio() {
    final id = _radioChannel;
    final go = widget.onListenRadio;
    if (id == null || go == null || _closing) return;
    _closing = true;
    go(id);
  }

  @override
  void dispose() {
    _closing = true;
    if (EmergencyAlertBack._onBack == _back) {
      EmergencyAlertBack._onBack = null;
    }
    OverlaySheetController.closeFrontLayer(_layerClose);
    FocusManager.instance.removeListener(_keepFocus);
    final restore = _restore;
    if (restore != null && restore.context != null && restore.canRequestFocus) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (restore.context != null) restore.requestFocus();
      });
    }
    _scope.dispose();
    _dismissNode.dispose();
    _infoBackNode.dispose();
    _scroll.dispose();
    super.dispose();
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    if (key.isUpKey || key.isDownKey) {
      // Up and down read the text; left and right move between buttons.
      if (_scroll.hasClients) {
        final step = _scroll.position.viewportDimension * 0.6;
        final target = (_scroll.offset + (key.isDownKey ? step : -step)).clamp(
          0.0,
          _scroll.position.maxScrollExtent,
        );
        if (systemReduceMotion(context)) {
          _scroll.jumpTo(target);
        } else {
          unawaited(
            _scroll.animateTo(
              target,
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
            ),
          );
        }
      }
      return KeyEventResult.handled;
    }
    if (key.isLeftKey || key.isRightKey) {
      // Left and Right walk the buttons in reading order, across a wrapped
      // second row too (Larger Text, a narrow screen), and stop at the ends.
      // Always handled: an arrow never falls through to what is under the
      // alert (a paused player's skip).
      _walk(key.isRightKey ? 1 : -1);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  /// The buttons, first row first, each row left to right.
  List<FocusNode> _buttons() {
    final nodes = _scope.traversalDescendants
        .where((n) =>
            n is! FocusScopeNode &&
            n.canRequestFocus &&
            !n.skipTraversal &&
            n.context != null)
        .toList();
    int byRow(FocusNode a, FocusNode b) {
      final ra = a.rect;
      final rb = b.rect;
      final dy = ra.center.dy - rb.center.dy;
      if (dy.abs() > math.min(ra.height, rb.height) / 2) {
        return dy < 0 ? -1 : 1;
      }
      return ra.left.compareTo(rb.left);
    }

    return nodes..sort(byRow);
  }

  void _walk(int step) {
    final nodes = _buttons();
    if (nodes.isEmpty) return;
    final p = FocusManager.instance.primaryFocus;
    final at = p == null ? -1 : nodes.indexOf(p);
    final next = at < 0 ? 0 : (at + step).clamp(0, nodes.length - 1);
    if (next != at) nodes[next].requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.alert;
    final look = widget.look ?? AlertCatalog.minimal.lookOf(a);
    final french = a.french;
    final text = _french && french != null ? french : a.text;
    final media = MediaQuery.of(context);
    final side = _tv ? 64.0 : 12.0;
    final buttons = _info
        ? <Widget>[
            AppGlassButton(
              label: EmergencyAlertWords.backToAlert,
              icon: Icons.arrow_back,
              tone: AppGlassTone.primary,
              focusNode: _infoBackNode,
              autofocus: true,
              onPressed: () => _showInfo(false),
              onBack: _back,
            ),
          ]
        : <Widget>[
            // The strip's alert, opened: Close first, where focus starts, so
            // a stray Select never takes it off the strip.
            if (widget.onBackOnly != null)
              AppGlassButton(
                label: EmergencyAlertWords.close,
                icon: Icons.close,
                tone: AppGlassTone.primary,
                focusNode: _dismissNode,
                autofocus: true,
                onPressed: _back,
                onBack: _back,
              ),
            AppGlassButton(
              label: EmergencyAlertWords.dismiss,
              icon: Icons.check,
              tone: widget.onBackOnly == null
                  ? AppGlassTone.primary
                  : AppGlassTone.standard,
              focusNode: widget.onBackOnly == null ? _dismissNode : null,
              autofocus: widget.onBackOnly == null,
              onPressed: _dismiss,
              onBack: _back,
            ),
            if (_localChannel != null && _offers(AlertAction.watchLocal))
              AppGlassButton(
                label: EmergencyAlertWords.watchLocal,
                icon: Icons.live_tv,
                onPressed: _watchLocal,
                onBack: _back,
              ),
            if (_radioChannel != null)
              AppGlassButton(
                key: const ValueKey('emergency-alert-listen-radio'),
                label: EmergencyAlertWords.listenRadio,
                icon: Icons.radio,
                onPressed: _listenRadio,
                onBack: _back,
              ),
            if (_offers(AlertAction.moreInfo))
              AppGlassButton(
                label: EmergencyAlertWords.moreInfo,
                icon: Icons.article_outlined,
                onPressed: () => _showInfo(true),
                onBack: _back,
              ),
            if (widget.onSnooze != null && _offers(AlertAction.snooze))
              AppGlassButton(
                label: EmergencyAlertWords.snooze(widget.snoozeMinutes),
                icon: Icons.snooze,
                onPressed: _snooze,
                onBack: _back,
              ),
            if (french != null)
              AppGlassButton(
                label: _french
                    ? EmergencyAlertWords.english
                    : EmergencyAlertWords.french,
                icon: Icons.translate,
                onPressed: () => setState(() => _french = !_french),
                onBack: _back,
              ),
          ];
    return Stack(
      fit: StackFit.expand,
      children: [
        // The picture under it, dimmed to a fifth: the card is the screen.
        const ModalBarrier(color: kAlertScrim, dismissible: false),
        SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: side,
              vertical: _tv ? 40 : 12,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: _tv ? 1120 : 720,
                  maxHeight: media.size.height,
                ),
                child: FocusScope(
                  node: _scope,
                  child: Focus(
                    canRequestFocus: false,
                    skipTraversal: true,
                    onKeyEvent: _onKey,
                    // OLED protection: it stands until somebody answers it.
                    // A pixel or two inside its own margin: every word stays.
                    child: OledShift(
                      child: _AlertCard(
                        alert: a,
                        look: look,
                        text: _info ? a.text : text,
                        size: _tv ? _AlertSize.tvFull : _AlertSize.phoneFull,
                        scroll: _scroll,
                        physics: const ClampingScrollPhysics(),
                        waiting: _info ? 0 : widget.waiting,
                        details: _info,
                        footer: Wrap(
                          spacing: 16,
                          runSpacing: 12,
                          alignment: WrapAlignment.center,
                          children: buttons,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// The card itself: the full screen, and the strip's alert opened.

enum _AlertSize { tvFull, phoneFull }

class _Sizes {
  const _Sizes(this.event, this.body, this.meta, this.icon, this.label);
  final double event;
  final double body;
  final double meta;
  final double icon;
  final double label;

  // Logical pixels. On the television the app's canvas is drawn 1.45 times
  // larger (lib/app.dart, _TvUiScale), so 42 is about 61 pt and 24 about
  // 35 pt at ten feet, above Apple's 29 pt body size.
  static const Map<_AlertSize, _Sizes> all = <_AlertSize, _Sizes>{
    _AlertSize.tvFull: _Sizes(42, 24, 21, 52, 26),
    _AlertSize.phoneFull: _Sizes(26, 17, 15, 34, 16),
  };
}

class _AlertCard extends StatelessWidget {
  const _AlertCard({
    required this.alert,
    required this.look,
    required this.text,
    required this.size,
    required this.scroll,
    required this.physics,
    this.waiting = 0,
    this.footer,
    this.details = false,
  });

  final EmergencyAlert alert;
  final AlertLook look;
  final AlertText text;

  /// More info: when it starts, and every translation after the text.
  final bool details;
  final _AlertSize size;
  final ScrollController scroll;
  final ScrollPhysics physics;
  final int waiting;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final s = _Sizes.all[size]!;
    final colours = alertColoursFor(look.level);
    final pad = size == _AlertSize.tvFull ? 36.0 : 18.0;
    final radius = AppColorScheme.isPixel ? 0.0 : 28.0;
    final event = alertScreenText(
      text.event.isNotEmpty
          ? text.event
          : EmergencyAlertWords.eventOf(alert, typeName: look.typeName),
    );
    final onset = alert.onset;
    final meta = <(IconData, String)>[
      if (alert.issuer.isNotEmpty)
        (
          Icons.account_balance_outlined,
          EmergencyAlertWords.issuedBy(alert.issuer),
        ),
      if (text.areaDesc.isNotEmpty)
        (Icons.place_outlined, alertScreenText(text.areaDesc)),
      if (details && onset != null)
        (
          Icons.play_circle_outline,
          EmergencyAlertWords.starts(onset, use24Hour: _use24Hour()),
        ),
      (
        Icons.schedule,
        EmergencyAlertWords.until(alert.expires, use24Hour: _use24Hour()),
      ),
      if (alert.quake case final q?)
        if (EmergencyAlertWords.quake(q).isNotEmpty)
          (Icons.landslide_outlined, EmergencyAlertWords.quake(q)),
    ];
    // The system it came through, quietly, under the issuer. Not repeated
    // when it is the issuer's own name.
    final through = alert.sourceLabel.isNotEmpty &&
            alert.sourceLabel.toLowerCase() != alert.issuer.toLowerCase()
        ? EmergencyAlertWords.sentThrough(alert.sourceLabel)
        : null;
    final bodyStyle = TextStyle(
      color: kAlertText,
      fontSize: s.body,
      height: 1.35,
    );
    final body = <Widget>[
      Wrap(
        spacing: 24,
        runSpacing: 6,
        children: [
          for (final (icon, words) in meta)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: s.meta * 1.2, color: kAlertTextSecondary),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    words,
                    style: TextStyle(
                      color: kAlertTextSecondary,
                      fontSize: s.meta,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
      if (through != null) ...[
        const SizedBox(height: 4),
        Text(
          through,
          style: TextStyle(
            color: kAlertTextSecondary,
            fontSize: s.meta * 0.85,
          ),
        ),
      ],
      if (alert.sample || alert.isTest) ...[
        SizedBox(height: s.body * 0.6),
        Text(
          alert.sample
              ? EmergencyAlertWords.sampleNote
              : EmergencyAlertWords.testNote,
          style: bodyStyle.copyWith(fontWeight: FontWeight.w700),
        ),
      ],
      if (text.headline.isNotEmpty) ...[
        SizedBox(height: s.body * 0.8),
        Text(
          alertScreenText(text.headline),
          style: bodyStyle.copyWith(
            fontSize: s.body * 1.15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
      if (text.description.isNotEmpty) ...[
        SizedBox(height: s.body * 0.6),
        Text(alertScreenText(text.description), style: bodyStyle),
      ],
      if (text.instruction.isNotEmpty) ...[
        SizedBox(height: s.body * 0.8),
        DecoratedBox(
          decoration: BoxDecoration(
            border: Border(left: BorderSide(color: colours.band, width: 5)),
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  EmergencyAlertWords.whatToDo,
                  style: bodyStyle.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: s.meta,
                    color: kAlertTextSecondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(alertScreenText(text.instruction), style: bodyStyle),
              ],
            ),
          ),
        ),
      ],
      if (details)
        for (final t in alert.translations) ...[
          SizedBox(height: s.body * 1.2),
          Text(
            EmergencyAlertWords.languageName(t.language),
            style: bodyStyle.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: s.meta,
              color: kAlertTextSecondary,
            ),
          ),
          if (t.event.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              alertScreenText(t.event),
              style: bodyStyle.copyWith(fontWeight: FontWeight.w700),
            ),
          ],
          if (t.areaDesc.isNotEmpty)
            Text(alertScreenText(t.areaDesc), style: bodyStyle),
          if (t.headline.isNotEmpty) ...[
            SizedBox(height: s.body * 0.4),
            Text(
              alertScreenText(t.headline),
              style: bodyStyle.copyWith(fontWeight: FontWeight.w700),
            ),
          ],
          if (t.description.isNotEmpty) ...[
            SizedBox(height: s.body * 0.4),
            Text(alertScreenText(t.description), style: bodyStyle),
          ],
          if (t.instruction.isNotEmpty) ...[
            SizedBox(height: s.body * 0.4),
            Text(alertScreenText(t.instruction), style: bodyStyle),
          ],
        ],
      if (waiting > 0) ...[
        SizedBox(height: s.body * 0.8),
        Text(
          EmergencyAlertWords.more(waiting),
          style: bodyStyle.copyWith(
            color: kAlertTextSecondary,
            fontSize: s.meta,
          ),
        ),
      ],
    ];

    final header = Container(
      color: colours.band,
      padding: EdgeInsets.symmetric(
        horizontal: pad,
        vertical: pad * 0.6,
      ),
      child: Row(
        children: [
          Container(
            width: s.icon * 1.4,
            height: s.icon * 1.4,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: colours.onBand, width: 3),
            ),
            alignment: Alignment.center,
            child: Icon(
              look.icon,
              size: s.icon,
              color: colours.onBand,
            ),
          ),
          SizedBox(width: pad * 0.6),
          Expanded(
            child: Text(
              event,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: colours.onBand,
                fontSize: s.event,
                fontWeight: FontWeight.w800,
                height: 1.1,
              ),
            ),
          ),
          if (alert.isTest) _Label(EmergencyAlertWords.test, size: s.label),
          if (alert.sample) _Label(EmergencyAlertWords.sample, size: s.label),
        ],
      ),
    );

    final scrollable = SingleChildScrollView(
      controller: scroll,
      physics: physics,
      padding: EdgeInsets.fromLTRB(pad, pad * 0.7, pad, pad * 0.7),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: body,
      ),
    );

    final column = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        header,
        Flexible(child: scrollable),
        if (footer != null)
          Padding(
            padding: EdgeInsets.fromLTRB(pad, 0, pad, pad * 0.8),
            child: footer,
          ),
      ],
    );

    return Semantics(
      container: true,
      explicitChildNodes: true,
      child: adaptiveGlass(
        context: context,
        cornerRadius: radius,
        reinforced: true,
        shadow: true,
        overVideo: true,
        fallbackColor: kAlertBody,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(radius),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: kAlertBody,
              border: Border.all(color: colours.band, width: 4),
              borderRadius: BorderRadius.circular(radius),
            ),
            child: column,
          ),
        ),
      ),
    );
  }
}

/// TEST or SAMPLE: big, white on black, outlined, impossible to miss.
class _Label extends StatelessWidget {
  const _Label(this.word, {required this.size});
  final String word;
  final double size;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(left: 12),
    child: Container(
      padding: EdgeInsets.symmetric(
        horizontal: size * 0.6,
        vertical: size * 0.2,
      ),
      decoration: BoxDecoration(
        color: kAlertLabelBackground,
        border: Border.all(color: kAlertLabelText, width: 3),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        word,
        style: TextStyle(
          color: kAlertLabelText,
          fontSize: size * 1.3,
          fontWeight: FontWeight.w900,
          letterSpacing: 2,
        ),
      ),
    ),
  );
}
