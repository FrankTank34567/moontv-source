import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../preference/user_preferences.dart';
import '../../../util/platform_detection.dart';
import '../../../util/system_motion.dart';

/// OLED protection: ONE clock that moves every long-lived element of the app
/// by a pixel or two, every couple of minutes, slowly.
///
/// the owner, 2026-09-27 (OLED burn-in question 5): *"OLED protection setting in
/// settings that does this"*, a gentle 1-3 px shift of what stays on the
/// screen for a long time, on by default because the household's televisions
/// are OLED and the shift is invisible in use.
///
/// WHY ONE CLOCK AND NOT A TIMER PER WIDGET. Every wrapped element moves to
/// the same place at the same moment, so a pill and the panel under it can
/// never drift apart and open a gap between them; and there is exactly one
/// timer in the app for all of it, which runs only while something wrapped
/// is on the screen and the setting is on.
///
/// Apple's HIG, "Playing video": *"some devices are prone to image
/// retention, so it's generally better to keep overlays short"*. The fades
/// and time-outs of 2026-09-27 keep them short; this is for what has to
/// stay (a guide left open, a paused picture's drawer, a screensaver clock).
///
/// What is shifted is chosen at the wrap sites ([OledShift]); this class
/// knows nothing about any of them.
///
/// SINCE 2026-12-10 (the owner: "ensure that the watch displays and every other
/// part of the app honors the oled protection setting") the same clock also
/// serves:
///  * [OledPage], every page of the app, moved as one piece, so nothing on a
///    page needs a wrap of its own (lib/ui/theme/oled_page_transitions.dart);
///  * [OledPicture], a live picture that stands still for hours (Ship Watch,
///    Plane Watch, Space Watch), which [picture] walks about;
///  * [OledRestCover], which dims what nobody has touched for a long time.
class OledPixelShift {
  OledPixelShift._();

  static final OledPixelShift instance = OledPixelShift._();

  /// How often the elements move to the next place in [pattern].
  static const Duration interval = Duration(minutes: 2);

  /// How long one move takes. The offset is rounded to whole logical pixels
  /// as it goes, so a 2 px move is two 1 px steps about two seconds apart
  /// rather than a smear of text drawn between pixels. Reduce Motion: no
  /// glide, the move happens in one frame (it is at most 3 px).
  static const Duration glide = Duration(seconds: 4);

  /// The places, in logical pixels, visited in order and then again from
  /// the top. A walk around a 3 x 3 grid 2 px apart: every place is within
  /// 3 px of where the element was laid out (the corners are 2.83 px away),
  /// and every move is between 2 and 2.83 px. Starts at rest, so an element
  /// that appears before the first tick is exactly where it was designed.
  static const List<Offset> pattern = <Offset>[
    Offset(0, 0),
    Offset(2, 0),
    Offset(2, 2),
    Offset(0, 2),
    Offset(-2, 2),
    Offset(-2, 0),
    Offset(-2, -2),
    Offset(0, -2),
    Offset(2, -2),
  ];

  /// The farthest any place in [pattern] is from rest in one direction: what
  /// a full-screen picture is drawn past its edges to keep them covered.
  static const double reach = 2;

  // ------------------------------------------------------------ the picture
  //
  // WHY THESE AMOUNTS. A pixel or two spreads the wear of a hairline but not
  // of a clock's digits, whose strokes are 8 or 9 px of the house's 1080p
  // picture; to take a stroke off the place it stood the walk has to be at
  // least that long. How long it MAY be is set by the pictures themselves:
  // measured on 2026-12-10, the nearest ink to an edge is 15 px at the right
  // (Plane Watch's cards), 15 at the top (Ship Watch's clock) and 6 at the
  // bottom (Space Watch's credit line). So the picture is drawn 14 px
  // wider and 6 px taller than its frame (0.7 and 0.6 percent) and walks 7 px
  // each way across and 3 px up and down: no edge shows and no letter is
  // lost. Wider margins on the server would allow more ([pictureReach] is the
  // one number to change).
  //
  // The walk is two zigzags whose periods share no factor, as Android's
  // always-on display does it (SystemUI's BurnInHelper), so the picture
  // visits its whole box evenly instead of one ring of it. It moves an eighth
  // of a pixel at a time, one frame every [pictureInterval]: nothing anybody
  // can see, nothing for Reduce Motion to leave out, and no frames between.

  /// How far the picture goes from its middle, as fractions of its own width
  /// and height: 7 px of 1920 and 3 px of 1080.
  static const Offset pictureReach = Offset(7 / 1920, 3 / 1080);

  /// How often the picture takes its next small step.
  static const Duration pictureInterval = Duration(seconds: 5);

  /// There and back again, across and up and down.
  static const Duration pictureAcross = Duration(minutes: 17);
  static const Duration pictureUpAndDown = Duration(minutes: 61);

  /// Where the picture is, as fractions of its size ([pictureReach] at most),
  /// or null with the setting off: then it is drawn exactly as it came.
  final ValueNotifier<Offset?> picture = ValueNotifier<Offset?>(null);

  /// How long nobody has used the remote, a key or the screen, in steps of
  /// [pictureInterval]; counted only while an [OledRestCover] is on the
  /// screen ([OledRest] says what follows from it).
  final ValueNotifier<Duration> idle = ValueNotifier<Duration>(Duration.zero);

  /// How fast a dimmed screen comes back: gently for a press, at once for an
  /// alert ([noteUse]).
  Duration wake = wakeGently;
  static const Duration wakeGently = Duration(milliseconds: 1500);

  /// Whether the app's pages rest too ([OledRest.page]): on a television
  /// whose screensaver is switched off in Settings. With it on, the
  /// screensaver comes long before.
  final ValueNotifier<bool> pagesRest = ValueNotifier<bool>(false);

  /// True while a picture is playing behind the pages AND can be seen (the
  /// channel behind Home, not while a focused item's backdrop has taken the
  /// ground over from it). A page's cover is the whole screen, so resting
  /// the page then would dim the programme being watched; a page never rests
  /// while this is true, and its count starts again when the picture stops.
  /// The guide is the exception and rests either way ([OledRest.guide]). Set
  /// by `OledPlaysBehind` (lib/ui/navigation/oled_plays_behind.dart).
  final ValueNotifier<bool> playsBehind = ValueNotifier<bool>(false);

  /// A straight walk from -1 to 1 and back in [period], starting at 0.
  static double _zigzag(Duration t, Duration period) {
    final phase = (t.inMilliseconds / period.inMilliseconds + 0.25) % 1.0;
    return 1 - 2 * (2 * phase - 1).abs();
  }

  /// The picture's place [t] into the walk.
  static Offset picturePlace(Duration t) => Offset(
    _zigzag(t, pictureAcross) * pictureReach.dx,
    _zigzag(t, pictureUpAndDown) * pictureReach.dy,
  );

  Duration _walked = Duration.zero;

  /// Somebody used the remote, a key or the screen, the app came back, or
  /// the channel changed: what was dimmed is bright again, over [wakeGently];
  /// [atOnce] for a new alert.
  void noteUse({bool atOnce = false}) {
    wake = atOnce ? Duration.zero : wakeGently;
    idle.value = Duration.zero;
  }

  int _speed = 1;

  /// Everything here [speed] times faster, to see in a minute what takes half
  /// an hour. Never in a release build; only the test remote sets it
  /// (`/oled?speed=60`, lib/util/debug_remote_server.dart).
  int get speed => _speed;

  set speed(int value) {
    if (kReleaseMode) return;
    _speed = value.clamp(1, 600);
    _period = null;
    _syncClock();
  }

  // ---------------------------------------------------------------------------

  /// Where every wrapped element is to be, right now.
  final ValueNotifier<Offset> offset = ValueNotifier<Offset>(Offset.zero);

  /// [enabled], to listen to.
  final ValueNotifier<bool> on = ValueNotifier<bool>(false);

  bool get _enabled => on.value;

  /// Off until the app binds the preference ([bindPreferences]), which is
  /// why nothing in a widget test moves unless the test turns this on.
  bool get enabled => _enabled;

  set enabled(bool value) {
    if (_enabled == value) return;
    on.value = value;
    if (!value) {
      _step = 0;
      offset.value = Offset.zero;
    }
    _walked = Duration.zero;
    picture.value = value ? Offset.zero : null;
    noteUse();
    _syncClock();
  }

  int _subscribers = 0;

  /// Pictures that walk and covers that wait: while there are any, the clock
  /// ticks every [pictureInterval].
  int _pictures = 0;
  int _step = 0;
  Timer? _clock;

  /// The clock's tick (before [speed]), or null while it is stopped.
  Duration? _period;
  Duration _sinceMove = Duration.zero;

  /// Whether the clock is running (test/diagnostic hook).
  @visibleForTesting
  bool get isTicking => _clock?.isActive == true;

  /// How many [OledShift]s are mounted (test/diagnostic hook).
  @visibleForTesting
  int get subscriberCount => _subscribers;

  UserPreferences? _prefs;

  /// Follows the "OLED protection" preference from now on. Called once by
  /// the app at start-up.
  void bindPreferences(UserPreferences prefs) {
    _prefs?.removeListener(_onPrefsChanged);
    _prefs = prefs;
    prefs.addListener(_onPrefsChanged);
    _onPrefsChanged();
  }

  void unbindPreferences() {
    _prefs?.removeListener(_onPrefsChanged);
    _prefs = null;
  }

  void _onPrefsChanged() {
    final prefs = _prefs;
    if (prefs == null) return;
    pagesRest.value = PlatformDetection.isTV &&
        !prefs.get(UserPreferences.screensaverEnabled);
    enabled = prefs.get(UserPreferences.oledProtection);
  }

  void _subscribe() {
    _subscribers++;
    _syncClock();
  }

  void _unsubscribe() {
    _subscribers--;
    _syncClock();
  }

  void _subscribePicture() {
    _pictures++;
    _syncClock();
  }

  void _unsubscribePicture() {
    _pictures--;
    _syncClock();
  }

  /// One clock: every [interval], or every [pictureInterval] while a still
  /// picture is up, which the elements' own moves then count out.
  void _syncClock() {
    final wanted = !_enabled
        ? null
        : _pictures > 0
        ? pictureInterval
        : _subscribers > 0
        ? interval
        : null;
    if (wanted == _period && (wanted == null) == (_clock == null)) return;
    _clock?.cancel();
    _clock = null;
    _period = wanted;
    if (wanted == null) {
      _sinceMove = Duration.zero;
      return;
    }
    _clock = Timer.periodic(wanted ~/ _speed, (_) => _tick(wanted));
  }

  void _tick(Duration passed) {
    _sinceMove += passed;
    if (_sinceMove >= interval) {
      _sinceMove = Duration.zero;
      _advance();
    }
    if (_pictures == 0) return;
    _walked += passed;
    picture.value = picturePlace(_walked);
    idle.value += passed;
  }

  void _advance() {
    _step = (_step + 1) % pattern.length;
    offset.value = pattern[_step];
  }

  /// Back to the state a fresh app starts in: off, at rest, no clock.
  @visibleForTesting
  void resetForTest() {
    unbindPreferences();
    _clock?.cancel();
    _clock = null;
    _period = null;
    _speed = 1;
    _sinceMove = Duration.zero;
    _walked = Duration.zero;
    on.value = false;
    _step = 0;
    offset.value = Offset.zero;
    picture.value = null;
    pagesRest.value = false;
    playsBehind.value = false;
    noteUse();
  }
}

/// Moves [child] with [OledPixelShift]: a `Transform.translate` of at most
/// 3 px, gliding over [OledPixelShift.glide] (in one frame under Reduce
/// Motion). Paint only: layout, hit areas that matter and focus order are
/// untouched, and the tree has the same shape whether the setting is on or
/// off, so turning it on or off never remounts anything or restarts an
/// animation inside it.
///
/// Wrap the long-lived thing itself, INSIDE any `Positioned`, never the
/// picture: an ordinary film or channel does not burn in one place, and a
/// still one has [OledPicture].
///
/// Inside another one (a page of the app, which [OledPage] moves whole) it
/// stands still, so nothing is ever moved twice.
class OledShift extends StatefulWidget {
  const OledShift({super.key, required this.child});

  final Widget child;

  @override
  State<OledShift> createState() => _OledShiftState();
}

class _OledShiftState extends State<OledShift> {
  @override
  void initState() {
    super.initState();
    OledPixelShift.instance._subscribe();
  }

  @override
  void dispose() {
    OledPixelShift.instance._unsubscribe();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _OledMover(
    moves: !_OledShiftScope.movedAround(context),
    child: _OledShiftScope(child: widget.child),
  );
}

/// The one place the shift is drawn, for [OledShift] and [OledPage].
class _OledMover extends StatelessWidget {
  const _OledMover({required this.moves, required this.child});

  final bool moves;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = systemReduceMotion(context);
    final clock = OledPixelShift.instance;
    return ValueListenableBuilder<Offset>(
      valueListenable: clock.offset,
      child: child,
      builder: (context, place, child) {
        final target = moves ? place : Offset.zero;
        return TweenAnimationBuilder<Offset>(
          // begin == end on the first build, so an element that mounts after
          // the clock has moved appears where everything else already is,
          // rather than gliding there from rest.
          tween: Tween<Offset>(begin: target, end: target),
          duration: reduceMotion
              ? Duration.zero
              : OledPixelShift.glide ~/ clock.speed,
          child: child,
          builder: (context, value, child) => Transform.translate(
            offset: Offset(value.dx.roundToDouble(), value.dy.roundToDouble()),
            // Taps go by the layout, not by the 2 px the picture has moved:
            // moved with it, the band at the edge a page had left belonged
            // to nothing (the iPhone's dead strip at the screen's edge).
            transformHitTests: false,
            child: child,
          ),
        );
      },
    );
  }
}

/// Says to every [OledShift] below that something around it already moves.
class _OledShiftScope extends InheritedWidget {
  const _OledShiftScope({required super.child});

  static bool movedAround(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_OledShiftScope>() != null;

  @override
  bool updateShouldNotify(_OledShiftScope old) => false;
}

/// A page of the app as one long-lived element: Home, an item's page, the
/// settings, the music player, who's watching. Every page gets one from the
/// theme's page transitions (lib/ui/theme/oled_page_transitions.dart) or from
/// the panel it is opened in (lib/ui/navigation/panel_over_picture.dart).
///
/// The film and live TV players, the games and the guide over a channel are
/// pages of another kind and get none, so a picture, also one playing behind
/// Home or a panel, is never moved by the page over it; what stays on those
/// screens has its own [OledShift].
///
/// The page keeps its exact place: at rest it is where it is laid out with
/// the setting off (the owner, 2026-12-11; laid out past the edges, as it first
/// was, everything on it sat 2 px up and left, the Home logo with it). The
/// edge it moves away from shows a thin line of the ground colour
/// ([edgeKey]). It [rest]s as a whole. A page within a page is left to the
/// outer one. The tree has the same shape always, so the setting never mounts
/// a page again.
class OledPage extends StatefulWidget {
  const OledPage({super.key, this.rest = OledRest.page, required this.child});

  final OledRest rest;
  final Widget child;

  /// The line of ground colour round a page that moves ([_OledPageState]).
  static const Key edgeKey = ValueKey<String>('oled-page-edge');

  @override
  State<OledPage> createState() => _OledPageState();
}

class _OledPageState extends State<OledPage> {
  @override
  void initState() {
    super.initState();
    OledPixelShift.instance._subscribe();
  }

  @override
  void dispose() {
    OledPixelShift.instance._unsubscribe();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final outermost = !_OledShiftScope.movedAround(context);
    return OledRestCover(
      rest: outermost ? widget.rest : null,
      child: _OledMover(
        moves: outermost,
        child: ValueListenableBuilder<bool>(
          valueListenable: OledPixelShift.instance.on,
          child: _OledShiftScope(child: widget.child),
          builder: (context, on, child) {
            // The page keeps its exact place (the owner, 2026-12-11). Just outside
            // it on every side, and moving with it, lies a line of the
            // ground colour as wide as the farthest move, so the edge the
            // page has left shows that and not the page underneath. Not
            // over a picture (a page that is not opaque): the picture shows
            // there, as it does through the rest of the page.
            final edged =
                on && outermost && (ModalRoute.opaqueOf(context) ?? true);
            const past = -OledPixelShift.reach;
            return Stack(
              fit: StackFit.expand,
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  left: past,
                  top: past,
                  right: past,
                  bottom: past,
                  child: IgnorePointer(
                    child: DecoratedBox(
                      key: OledPage.edgeKey,
                      decoration: BoxDecoration(
                        border: edged
                            ? Border.all(
                                color: Theme.of(
                                  context,
                                ).scaffoldBackgroundColor,
                                width: OledPixelShift.reach,
                              )
                            : null,
                      ),
                    ),
                  ),
                ),
                Positioned.fill(child: child!),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// When, and how far, something that stands still dims with nobody using the
/// remote. Light is what wears an OLED: RTINGS ran one news channel on two
/// televisions of one model, and the brighter one burned in worse; LG and
/// Samsung dim a still logo for the same reason. Words keep their contrast.
///
/// The black lies over the signal, so the light left is about
/// `(1 - black)^2.2`.
enum OledRest {
  /// The house's drawn channels. Somebody may be watching quietly, and the
  /// walk already protects the lettering: late, and about a third of the
  /// light.
  watch(after: Duration(minutes: 45), black: 0.15),

  /// Listened to rather than watched: the music players and weather radio.
  /// About half the light.
  listen(after: Duration(minutes: 20), black: 0.25),

  /// The app's own pages and the guide, only on a television whose
  /// screensaver is switched off ([OledPixelShift.pagesRest]).
  page(after: Duration(minutes: 30), black: 0.25),

  /// The guide opened as a page over a channel that plays behind it (from
  /// Home's panel over the last channel). The page it is in stands its own
  /// rest down for the picture ([OledPixelShift.playsBehind]); the guide
  /// rests all the same, as the player's own guide does (the owner, 2026-12-10).
  /// This cover is up only then, so the guide is never dimmed twice.
  guide(after: Duration(minutes: 30), black: 0.25);

  const OledRest({required this.after, required this.black});

  final Duration after;
  final double black;

  /// How long the dimming takes: nobody sees it happen.
  static const Duration ramp = Duration(minutes: 5);

  /// The black after [idle] with nobody using the remote.
  double blackAfter(Duration idle) {
    if (idle <= after) return 0;
    final into = (idle - after).inMilliseconds / ramp.inMilliseconds;
    return black * (into > 1 ? 1 : into);
  }
}

/// Dims [child] as [rest] says, or never with none. Any use of the app brings
/// it back ([OledPixelShift.noteUse]), and so does another [subject] (the
/// channel), which may change with nobody at the remote.
class OledRestCover extends StatefulWidget {
  const OledRestCover({
    super.key,
    required this.rest,
    this.subject,
    required this.child,
  });

  final OledRest? rest;
  final Object? subject;
  final Widget child;

  /// The black over a resting picture or page (tests).
  static const Key coverKey = ValueKey<String>('oled-rest-cover');

  @override
  State<OledRestCover> createState() => _OledRestCoverState();
}

class _OledRestCoverState extends State<OledRestCover> {
  final OledPixelShift _clock = OledPixelShift.instance;
  bool _counted = false;
  double _black = 0;

  @override
  void initState() {
    super.initState();
    _clock.idle.addListener(_onIdle);
    _clock.pagesRest.addListener(_onPagesRest);
    _clock.playsBehind.addListener(_onPlaysBehind);
    _sync();
    // What has just come on the screen starts bright.
    if (_counted) _usedSoon();
  }

  @override
  void didUpdateWidget(OledRestCover old) {
    super.didUpdateWidget(old);
    if (old.rest != widget.rest) _sync();
    if (old.subject != widget.subject) _usedSoon();
  }

  @override
  void dispose() {
    _clock.idle.removeListener(_onIdle);
    _clock.pagesRest.removeListener(_onPagesRest);
    _clock.playsBehind.removeListener(_onPlaysBehind);
    if (_counted) _clock._unsubscribePicture();
    super.dispose();
  }

  /// After the build this is called from: others may be listening.
  void _usedSoon() => scheduleMicrotask(_clock.noteUse);

  void _sync() {
    final rest = widget.rest;
    final wanted = switch (rest) {
      null => false,
      OledRest.page => _clock.pagesRest.value && !_clock.playsBehind.value,
      OledRest.guide => _clock.pagesRest.value && _clock.playsBehind.value,
      _ => true,
    };
    if (wanted != _counted) {
      _counted = wanted;
      wanted ? _clock._subscribePicture() : _clock._unsubscribePicture();
    }
    if (!wanted) _black = 0;
  }

  void _onPagesRest() => setState(_sync);

  void _onPlaysBehind() {
    if (widget.rest != OledRest.page && widget.rest != OledRest.guide) return;
    // The picture stopped: the page's rest is counted from now.
    if (!_clock.playsBehind.value) _clock.noteUse();
    setState(_sync);
  }

  void _onIdle() {
    final black = _counted ? widget.rest!.blackAfter(_clock.idle.value) : 0.0;
    if (black != _black) setState(() => _black = black);
  }

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      widget.child,
      if (_counted)
        IgnorePointer(
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: _black, end: _black),
            duration: _black == 0 ? _clock.wake : Duration.zero,
            // Nothing at all over the picture until it dims.
            builder: (context, black, _) => black <= 0
                ? const SizedBox.shrink()
                : ColoredBox(
                    key: OledRestCover.coverKey,
                    color: Color.fromRGBO(0, 0, 0, black),
                  ),
          ),
        ),
    ],
  );
}

/// A live picture, with OLED protection on.
///
/// [drifts]: it is drawn a hair larger than its frame and walks slowly about
/// in it ([OledPixelShift.picture]). Only for the house's own drawn channels,
/// whose margins are known; everything else keeps every pixel of its picture.
/// [rest]: when it dims, or never; [subject] is the channel.
///
/// The native video view underneath is moved by its layer's transform alone
/// (the platform view's mutators, the way lib/app.dart's `_TvUiScale` already
/// scales it): its bounds never change, so nothing is laid out, decoded or
/// asked of the server again, and its own captions, which live in the same
/// view, go with it. One frame every [OledPixelShift.pictureInterval]; with
/// the setting off, or for an ordinary channel, it is drawn exactly as it
/// came and the tree keeps the same shape.
class OledPicture extends StatefulWidget {
  const OledPicture({
    super.key,
    this.drifts = false,
    this.rest,
    this.subject,
    required this.child,
  });

  final bool drifts;
  final OledRest? rest;
  final Object? subject;
  final Widget child;

  @override
  State<OledPicture> createState() => _OledPictureState();
}

class _OledPictureState extends State<OledPicture> {
  bool _counted = false;

  void _count(bool wanted) {
    if (wanted == _counted) return;
    _counted = wanted;
    wanted
        ? OledPixelShift.instance._subscribePicture()
        : OledPixelShift.instance._unsubscribePicture();
  }

  @override
  void initState() {
    super.initState();
    _count(widget.drifts);
  }

  @override
  void didUpdateWidget(OledPicture old) {
    super.didUpdateWidget(old);
    _count(widget.drifts);
  }

  @override
  void dispose() {
    _count(false);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const reach = OledPixelShift.pictureReach;
    // Its own layer: a step paints nothing of what is drawn over the picture.
    return RepaintBoundary(
      child: OledRestCover(
        rest: widget.rest,
        subject: widget.subject,
        child: ValueListenableBuilder<Offset?>(
          valueListenable: OledPixelShift.instance.picture,
          child: widget.child,
          builder: (context, place, child) {
            final at = widget.drifts ? place : null;
            return FractionalTranslation(
              translation: at ?? Offset.zero,
              child: Transform.scale(
                // Just enough that no edge of the frame is ever uncovered.
                scaleX: at == null ? 1 : 1 + 2 * reach.dx,
                scaleY: at == null ? 1 : 1 + 2 * reach.dy,
                child: child,
              ),
            );
          },
        ),
      ),
    );
  }
}
