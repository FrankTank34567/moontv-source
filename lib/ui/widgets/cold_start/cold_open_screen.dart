import 'dart:async';

import 'package:flutter/foundation.dart'
    show ValueListenable, visibleForTesting;
import 'package:flutter/widgets.dart';
import 'package:moonfin_design/moonfin_design.dart' show AppColorScheme;

import '../../../util/system_motion.dart';
import '../../screens/livetv/overlay/live_sound_cues.dart';
import 'cold_open_assets.dart';
import 'cold_open_playback.dart';
import 'cold_start_gate.dart';
import 'cold_start_loading_screen.dart';

/// What the cold open is currently showing.
@visibleForTesting
enum ColdOpenPicture {
  /// The clip is being staged and opened. The ground is the app's own
  /// background colour, which is the colour the launch storyboard has
  /// already had on the panel since before Flutter started, so this is not a
  /// flash: it is the same screen continuing.
  opening,

  /// The clip, playing.
  clip,

  /// The clip's last frame, standing still. Reduce Motion.
  still,

  /// The painted animation, because there was no clip to play.
  painted,
}

/// The app's cold open: the rendered cartoon-set clip in the cut that fits
/// this screen's shape, the settled frame of it under Reduce Motion, and the
/// painted animation whenever neither of those can happen.
///
/// WHY THERE ARE THREE. The clip is the one that should be on the panel.
/// It is played by a native AVPlayer behind
/// `moonfin/appletv_preview`, which exists on the Apple hosts and nowhere
/// else, and it is decoded on hardware that can decline. So the painted
/// animation stays in the tree and stays reachable, and every route that
/// ends without a clip ends on it: an unsupported platform, a clip that
/// could not be staged out of the bundle, an open that threw, and a player
/// that lost the picture after it already had one. A video cold open that
/// fails must not leave a household staring at a black television.
///
/// The still is not a fallback, it is the Reduce Motion picture. It is frame
/// 95 of the clip, the settled set, so a viewer who has asked for less
/// motion sees the same image everyone else ends on rather than a different
/// screen. It reads the [systemReduceMotion] bit, not
/// `MediaQuery.disableAnimationsOf`, which is always false on Apple TV.
///
/// WHICH CUT. Read once with Reduce Motion, from the screen's own size: the
/// cut whose aspect is nearest ([ColdOpenShape.forSize]), so the set fills
/// most of the panel and the cover fit crops a sliver of stage at most. The
/// clip and the still both follow it. A device turned round during the four
/// seconds keeps the cut it started with: a cold open is far too short to be
/// worth restarting a decode for.
class ColdOpenScreen extends StatefulWidget {
  const ColdOpenScreen({
    super.key,
    this.arrival,
    this.handoff,
    this.handoffLead,
    this.onPaintedFallback,
    this.playbackFactory,
    this.clipPath,
  });

  /// How long there is before the hand-off begins. Only the painted fallback
  /// needs it, to know how much of its own choreography still fits.
  final Duration? arrival;

  /// The gate saying it is about to open.
  final ValueListenable<bool>? handoff;

  /// How long the dissolve into Home runs. The gate owns it.
  final Duration? handoffLead;

  /// Called once when the clip is abandoned for the painted animation, before
  /// the painted animation is built, so the owner of the gate can give its
  /// hand-off the longer lead the painted wash needs. Returns the lead now in
  /// force, which the painted animation is then given.
  final Duration Function()? onPaintedFallback;

  /// Test seam: builds the player. Null means the real one.
  final ColdOpenPlaybackFactory? playbackFactory;

  /// Test seam: the staged clip, instead of waiting on the bundle.
  final String? clipPath;

  @override
  State<ColdOpenScreen> createState() => ColdOpenScreenState();
}

@visibleForTesting
class ColdOpenScreenState extends State<ColdOpenScreen>
    with SingleTickerProviderStateMixin {
  /// What is on the panel right now. Read by tests; the pinning table turns
  /// on it.
  @visibleForTesting
  ColdOpenPicture get picture => _picture;
  ColdOpenPicture _picture = ColdOpenPicture.opening;

  ColdOpenPlayback? _playback;
  StreamSubscription<void>? _failedSub;
  AnimationController? _dissolve;
  final Stopwatch _clock = Stopwatch();
  bool _resolved = false;
  bool _reduceMotion = false;
  ColdOpenShape _shape = ColdOpenShape.tv;

  /// Which cut this screen chose. Read by tests.
  @visibleForTesting
  ColdOpenShape get shape => _shape;

  Duration get _lead => widget.handoffLead ?? ColdOpenAssets.handoffLead;

  /// The lead the gate is running with after a fall back to the painted
  /// animation, when the gate's owner lengthened it. Null until then.
  Duration? _paintedLead;

  @override
  void initState() {
    super.initState();
    _clock.start();
    // The sound and the picture start together. It is fired here, from the
    // widget that knows the cold open has actually reached the panel, and it
    // sounds once per launch whatever else happens after: if the clip fails
    // and the painted animation takes over, the painted screen's own call is
    // a no-op rather than a second sting.
    unawaited(LiveSoundCues.coldStart(asset: ColdOpenAssets.sound));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Read once. A cold open is far too short to be worth restarting because
    // a platform flag was reported a frame late.
    if (_resolved) return;
    _resolved = true;
    _reduceMotion = systemReduceMotion(context);
    // The layer sits above MaterialApp, so in the app there is no MediaQuery
    // to ask and the View is the panel. Tests wrap it in one to say what
    // shape of screen they are. Physical and logical sizes have the same
    // aspect, which is all that is read.
    _shape = ColdOpenShape.forSize(
      MediaQuery.maybeSizeOf(context) ?? View.of(context).physicalSize,
    );

    _dissolve = AnimationController(vsync: this, duration: _lead);
    widget.handoff?.addListener(_onHandoff);

    // PLATFORM FIRST, THEN REDUCE MOTION, and that order is load bearing.
    // Where there is no clip there is nothing for a still of the clip to
    // stand in for: the cold open on Android TV, Windows and the rest is the
    // painted animation, and the painted animation has its own Reduce Motion
    // behaviour -- one still mark, no ticker started at all. Asking Reduce
    // Motion first would put the last frame of a clip those platforms never
    // play in front of them instead.
    if (!coldOpenVideoSupported) {
      _picture = ColdOpenPicture.painted;
      return;
    }
    if (_reduceMotion) {
      // No clip, no player, no decode, no dissolve. One frame of the settled
      // logo and then Home.
      _picture = ColdOpenPicture.still;
      return;
    }
    unawaited(_openClip());
  }

  Future<void> _openClip() async {
    final path = widget.clipPath ?? await ColdOpenClipFile.preloadShape(_shape);
    if (!mounted) return;
    if (path == null || path.isEmpty) {
      _fallBackToPainted();
      return;
    }
    final playback = (widget.playbackFactory ?? AppleTvColdOpenPlayback.new)();
    _playback = playback;
    try {
      await playback.open(Uri.file(path).toString());
      if (!mounted) {
        await playback.dispose();
        return;
      }
      await playback.play();
    } catch (_) {
      if (!mounted) {
        await playback.dispose();
        return;
      }
      _fallBackToPainted();
      return;
    }
    if (!mounted) {
      await playback.dispose();
      return;
    }
    // A player can lose the picture after it had one. That is still a black
    // screen if nothing catches it.
    _failedSub = playback.failed.listen((_) => _fallBackToPainted());
    setState(() => _picture = ColdOpenPicture.clip);
  }

  void _fallBackToPainted() {
    if (!mounted || _picture == ColdOpenPicture.painted) return;
    _failedSub?.cancel();
    _failedSub = null;
    final playback = _playback;
    _playback = null;
    if (playback != null) unawaited(playback.dispose());
    _paintedLead = widget.onPaintedFallback?.call();
    setState(() => _picture = ColdOpenPicture.painted);
  }

  void _onHandoff() {
    if (widget.handoff?.value ?? false) _dissolve?.forward();
  }

  /// What is left of the arrival when the painted animation takes over part
  /// way through a hold that was sized for a four second clip.
  ///
  /// Clamped to the painted animation's own arrival window. Handing it the
  /// whole remainder would stretch a 1350ms entrance over three seconds; the
  /// painted screen already knows what to do with a hold longer than its
  /// arrival, which is to land the mark and then idle, breathing.
  Duration get _paintedArrival {
    var total = widget.arrival ?? ColdStartGate.arrivalWindow;
    // A lengthened lead starts the hand-off earlier inside the same hold, so
    // it comes out of the arrival.
    final paintedLead = _paintedLead;
    final givenLead = widget.handoffLead;
    if (paintedLead != null && givenLead != null && paintedLead > givenLead) {
      total -= paintedLead - givenLead;
    }
    final left = total - _clock.elapsed;
    const floor = Duration(milliseconds: 16);
    if (left <= floor) return floor;
    return left > ColdStartGate.arrivalWindow
        ? ColdStartGate.arrivalWindow
        : left;
  }

  @override
  void dispose() {
    widget.handoff?.removeListener(_onHandoff);
    _failedSub?.cancel();
    unawaited(_playback?.dispose());
    _playback = null;
    _dissolve?.dispose();
    _clock.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final background = AppColorScheme.background;

    if (_picture == ColdOpenPicture.painted) {
      // The painted animation runs its own hand-off wash, which is a
      // different thing from this screen's dissolve and must not be layered
      // under it: two fades over each other is a dimming, not a hand-off.
      return ColdStartLoadingScreen(
        arrival: _paintedArrival,
        handoff: widget.handoff,
        handoffLead: _paintedLead ?? widget.handoffLead,
      );
    }

    Widget picture;
    switch (_picture) {
      case ColdOpenPicture.still:
        picture = Image.asset(
          ColdOpenAssets.stillFor(_shape),
          fit: BoxFit.cover,
          // A still that will not decode is a correctly coloured screen, not
          // a crash on launch and not a broken-image glyph on a television.
          errorBuilder: (_, _, _) => ColoredBox(color: background),
        );
      case ColdOpenPicture.clip:
        final view = _playback?.view();
        // Cover, never contain. The cut is the nearest to this screen's
        // aspect, so covering it crops a few percent of stage at most and no
        // screen ever gets bars on a splash. The texture is laid out at the
        // clip's own pixel size so the aspect it is scaled from is the
        // clip's and not the screen's; see ColdOpenAssets.sizeFor.
        picture = view == null
            ? ColoredBox(color: background)
            : FittedBox(
                fit: BoxFit.cover,
                clipBehavior: Clip.hardEdge,
                child: SizedBox.fromSize(
                  size: ColdOpenAssets.sizeFor(_shape),
                  child: view,
                ),
              );
      case ColdOpenPicture.opening:
      case ColdOpenPicture.painted:
        picture = const SizedBox.expand();
    }

    final dissolve = _dissolve;
    final body = SizedBox.expand(
      child: ColoredBox(
        color: background,
        child: picture,
      ),
    );
    if (dissolve == null) return body;
    return FadeTransition(
      opacity: Tween<double>(begin: 1, end: 0).animate(dissolve),
      child: body,
    );
  }
}
