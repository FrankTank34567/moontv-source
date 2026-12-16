/// "Two pictures": a second live channel, small and silent, over whatever
/// the big picture is playing, drawn by this app itself (not Apple's system
/// Picture in Picture, which keeps its own name, "Picture in Picture").
///
/// Design: `.spec/PICTURE-IN-PICTURE-UX-2026-09-26.md`, every recommended
/// answer decided by the owner 2026-09-27:
///
///  1. Back with two pictures up opens the guide; it never closes the small
///     picture. (Nothing here reads Back.)
///  2. The default layout is big and small, the small one top right, 30
///     percent wide, clear of the status bar and captions.
///  3. Big and small: the small picture is silent unless the viewer asks for
///     its sound ("Hear this one" in its press-and-hold menu, 2026-09-28).
///     Side by side: the sound follows the highlight (Left and Right).
///  4. A panel over the paused big picture (the top menu) leaves the small
///     one playing, silent.
///  5. On the A12 two antenna pictures are not drawn here until Stage 0 has
///     passed: the SMALL one is converted by the server while it shows.
///  6. Select in side by side makes the highlighted picture big. Select in the
///     guide tunes the BIG picture, as always.
///
/// OWNERSHIP. This controller owns the small picture's stream (its
/// [LiveStreamLease] handle, purpose "Small picture"), its engine (through
/// [SecondPictureNative]) and its sound. The big picture stays the host's:
/// its engine, its rewind, its bar, its captions, its Now Playing. A swap
/// re-tunes both rather than moving engines between slots, so the big
/// picture is always the one with the rewind and the bar (the drawer belongs
/// to the BIG picture).
///
/// Every line this writes starts `MTV-2PIC` and carries `pic=small`, like the
/// engine's own lines for this picture (`AetherEngine.diagnosticsTag`).
library;

import '../../data/services/age_scope_guide.dart';
import '../../data/utils/age_scope.dart';
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../data/models/aggregated_item.dart';
import '../../data/services/live_stream_capacity_report.dart';
import '../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../util/focus/dpad_keys.dart';
import '../../util/idiom/glass_hardware.dart';
import '../../util/box_memory_budget.dart';
import '../../util/memory_pressure.dart';
import '../../util/mtv_probe.dart';
import '../big_picture_room.dart';
import '../live_stream_lease.dart';
import 'second_picture_native.dart';
import '../secondary_live_session.dart';
import 'two_pictures_policy.dart';
import '../picture_motion.dart';
import '../../util/system_motion.dart';

/// A channel that can go in the small picture.
@immutable
class SmallPictureChannel {
  const SmallPictureChannel({
    required this.id,
    required this.name,
    this.number,
    this.rawData = const <String, dynamic>{},
    required this.kind,
  });

  factory SmallPictureChannel.fromGuideChannel(GuideChannel channel) =>
      SmallPictureChannel(
        id: channel.id,
        name: channel.name,
        number: channel.number,
        rawData: channel.rawData,
        kind: pictureKindOfChannel(channel),
      );

  final String id;
  final String name;
  final String? number;
  final Map<String, dynamic> rawData;
  final PictureSourceKind kind;

  /// "N.1 WAAA", or the name alone.
  String get label {
    final n = number?.trim() ?? '';
    return n.isEmpty ? name : '$n $name';
  }

  @override
  String toString() => 'SmallPictureChannel(${number ?? '-'} $id)';
}

/// What [TwoPicturesController.handOverToGrid] gives the grid: the small
/// picture's channel and its stream, still held.
@immutable
class SmallPictureHandover {
  const SmallPictureHandover({
    required this.channel,
    required this.handle,
    required this.converted,
    this.engineAdopted = false,
    this.rect,
  });

  final SmallPictureChannel channel;
  final LiveStreamLeaseHandle handle;
  final bool converted;

  /// The small picture's engine was taken over, running, by the grid's
  /// native view (round 12): nothing is opened again.
  final bool engineAdopted;

  /// Where the small picture was drawn when it was handed over, if known.
  final Rect? rect;
}

enum TwoPicturesLayout {
  /// The big picture full screen, the small one top right. The default.
  bigAndSmall,

  /// Two equal halves, the sound on the highlighted one.
  sideBySide,
}

enum PictureSlot { big, small }

/// Where the small picture sits in big and small (the owner, 2026-09-28: "move
/// it"). Remembered for as long as the app runs, like its size.
enum SmallPictureCorner {
  topRight,
  topLeft,
  bottomLeft,
  bottomRight;

  bool get isTop => this == topRight || this == topLeft;
  bool get isRight => this == topRight || this == bottomRight;

  /// The corner above or below this one.
  SmallPictureCorner get vertical => switch (this) {
        topRight => bottomRight,
        bottomRight => topRight,
        topLeft => bottomLeft,
        bottomLeft => topLeft,
      };

  /// The corner beside this one.
  SmallPictureCorner get horizontal => switch (this) {
        topRight => topLeft,
        topLeft => topRight,
        bottomLeft => bottomRight,
        bottomRight => bottomLeft,
      };

  /// The corner across the screen.
  SmallPictureCorner get diagonal => vertical.horizontal;

  /// Plain words for VoiceOver.
  String get spoken => switch (this) {
        topRight => 'top right',
        topLeft => 'top left',
        bottomLeft => 'bottom left',
        bottomRight => 'bottom right',
      };
}

/// How big the small picture is drawn. Only the drawn size changes: the
/// stream and its decode are the same at either size.
enum SmallPictureSize {
  /// 30 percent of the screen wide (576 x 324 on the 1920 canvas).
  small,

  /// 40 percent (768 x 432).
  medium,
}

enum SmallPicturePhase {
  off,

  /// The stream is being fetched, or the engine has not drawn yet.
  opening,

  /// The engine is up. [TwoPicturesController.firstFrameShown] says whether
  /// it has drawn.
  showing,
}

/// What a player screen lends the controller. Both Apple TV hosts implement
/// it (live TV and the film/recording host); see `TwoPicturesHostMixin`.
abstract class TwoPicturesHost {
  /// `live` or `vod`, for the log.
  String get twoPicturesHostName;

  /// The channel the big picture is showing, or null (a film, a recording).
  SmallPictureChannel? get bigChannel;

  /// How the big picture decodes, as far as the host can tell.
  PictureSourceKind get bigKind;

  /// Whether this host can re-tune its big picture (Swap). False on the
  /// film host: a film cannot go in the small picture.
  bool get canTuneBig;

  /// Re-tunes the big picture to [channel]. True when it is now showing it.
  Future<bool> tuneBig(SmallPictureChannel channel);

  /// The big picture's volume, 0 to 100.
  Future<void> setBigVolume(double volume);

  /// One plain line on the host's own status area (never a dialog).
  void showTwoPicturesMessage(String text);

  /// Closes the guide's corner preview, a third decode, before a second
  /// picture starts. [reason] is for the log.
  void stopGuidePreview(String reason);

  /// Opens the guide to pick the small picture.
  void openGuideToPickSmallPicture();
}

/// A host that can say when its big picture has drawn after a tune. The grid
/// keeps the picture Select chose on screen, grown to the whole screen on its
/// own engine, until this answers (or its timeout), so the swap to the big
/// picture happens under a drawn frame and never shows a blank.
abstract class BigPictureDrawnHost {
  /// Completes true when the big picture has presented a frame since the
  /// last tune, false at [timeout].
  Future<bool> bigPictureDrawn({required Duration timeout});
}

/// What [BigPictureAdoptingHost.adoptBig] did.
enum BigAdoption {
  /// Nothing: the big picture is as it was, and the caller goes on the
  /// usual way ([TwoPicturesHost.tuneBig] and its swap).
  declined,

  /// The picture's running engine and its stream are the big picture's
  /// now. The caller forgets the picture without closing its engine or
  /// letting its stream go, and stops its own session with the stream
  /// living on ([SecondaryLiveSession.stop]).
  adopted,

  /// The hand-over began but could not finish, and the big picture tuned
  /// the channel the usual way: it is showing it. The picture and its
  /// stream are still the caller's, as after [TwoPicturesHost.tuneBig]
  /// answered true.
  tuned,

  /// As [tuned], but the tune failed too: as [TwoPicturesHost.tuneBig]
  /// answering false.
  notTuned,
}

/// A host whose big picture can take over a picture that is already
/// running, with no reopen (the owner 2026-11-14: "Can we have it stay connected
/// to move and resize the pictures around smoothly without noticeable drop
/// out and reconnect"). The grid's "Remove the big picture" and Select (a
/// picture full screen) ask this first.
abstract class BigPictureAdoptingHost {
  /// Makes [picture], playing [channel] from [stream], the big picture on
  /// its own engine.
  Future<BigAdoption> adoptBig(
    SmallPictureChannel channel, {
    required RunningPicture picture,
    required LiveStreamLeaseHandle stream,
  });

  /// As [adoptBig], and the big picture's own engine goes on RUNNING in
  /// [handBackTo] (the small picture for the two-pictures swap, a hidden
  /// grid slot for "Back to N pictures") with its stream, which becomes the
  /// caller's ([BigExchange.handedBack]). Nothing is handed back when the
  /// host cannot (then this is [adoptBig]).
  Future<BigExchange> exchangeBig(
    SmallPictureChannel channel, {
    required RunningPicture picture,
    required LiveStreamLeaseHandle stream,
    required RunningPicture handBackTo,
  });
}

/// What [BigPictureAdoptingHost.exchangeBig] did.
class BigExchange {
  const BigExchange(
    this.result, {
    this.handedBack,
    this.engineHandedBack = false,
  });

  /// As [BigPictureAdoptingHost.adoptBig]'s answer.
  final BigAdoption result;

  /// The channel the big picture was showing and its stream, now running in
  /// the hand-back place and the caller's: it reports that picture's session
  /// and lets the stream go, once. Null when nothing was handed back.
  final ({SmallPictureChannel channel, LiveStreamLeaseHandle stream})?
      handedBack;

  /// The engine is running in the hand-back place natively. True with
  /// [handedBack] null: its stream could not be handed on (it has been let
  /// go), and the caller closes that picture.
  final bool engineHandedBack;
}

/// Fetches a stream for the small picture. [converted] asks the server for
/// an H.264 conversion of this one session.
typedef SmallPictureStreamOpener = Future<StreamResolutionResult> Function(
  SmallPictureChannel channel, {
  required bool converted,
});

/// Whether there is room for the small picture now
/// ([MemoryPressure.roomForSecondDecode]). [needBytes] is 0 when the new
/// small picture replaces one already up; [shed] is what the app may give
/// back first.
typedef SmallPictureRoomCheck = Future<DecodeRoom> Function({
  required int needBytes,
  Future<void> Function()? shed,
});

class TwoPicturesController extends ChangeNotifier with WidgetsBindingObserver {
  TwoPicturesController({
    SecondPictureNative? native,
    LiveStreamLease Function()? lease,
    SmallPictureStreamOpener? openStream,
    Future<void> Function(StreamResolutionResult resolution)? stopConversion,
    SecondaryLiveSessionReporter? sessions,
    TwoPicturesTier Function()? tier,
    Stream<MemoryShed>? sheds,
    bool Function()? memoryConstrained,
    SmallPictureRoomCheck? room,
    Future<int?> Function()? availableBytes,
    Future<int?> Function()? boxAvailableBytes,
    Future<MemoryReading?> Function()? measure,
    Future<void> Function()? shedEngines,
    Duration watchInterval = const Duration(seconds: 1),
    Duration leaseSettle = const Duration(seconds: 3),
    Duration highlightIdle = defaultHighlightIdle,
    Duration? firstFrameWait,
    Duration? convertedFirstFrameWait,
    Duration stallAgainWithin = kStallAgainWithin,
    bool observeLifecycle = true,
  })  : _highlightIdle = highlightIdle,
        // The watch is the real engine's: a stand-in native side (a test)
        // has it only when it asks for it.
        _firstFrameWait =
            firstFrameWait ?? (native == null ? kFirstFrameWait : null),
        _convertedFirstFrameWait = convertedFirstFrameWait ??
            (native == null ? kConvertedFirstFrameWait : null),
        _stallAgainWithin = stallAgainWithin,
        _native = native ?? MethodChannelSecondPictureNative(),
        _lease = lease ?? (() => GetIt.instance<LiveStreamLease>()),
        _openStream = openStream ?? _defaultOpenStream,
        _stopConversion = stopConversion ?? _defaultStopConversion,
        _sessions = sessions ?? ServerSecondaryLiveSessionReporter(),
        _tier = tier ?? (() => twoPicturesTierForModel(GlassHardware.modelId)),
        _room = room ??
            (memoryConstrained != null
                ? _legacyRoom(memoryConstrained)
                : _defaultRoom),
        _measure = measure ??
            (availableBytes != null || boxAvailableBytes != null
                ? _composedMeasure(availableBytes, boxAvailableBytes)
                : MemoryPressure.instance.measure),
        _shedEngines = shedEngines ??
            (() => MemoryPressure.instance.shedEngines(reason: 'small-picture')),
        _watchInterval = watchInterval,
        _leaseSettle = leaseSettle {
    _eventSub = _native.events.listen(_onNativeEvent);
    _shedSub = (sheds ?? MemoryPressure.instance.sheds).listen(_onShed);
    if (observeLifecycle) {
      try {
        WidgetsBinding.instance.addObserver(this);
        _observing = true;
      } catch (_) {
        // No binding (a plain unit test): no background close.
      }
    }
  }

  static TwoPicturesController? _instance;

  /// The app's one controller. Created on first use.
  static TwoPicturesController get instance =>
      _instance ??= TwoPicturesController();

  /// The controller if a player screen has ever made one, without making
  /// it: the guide and Home ask this, so a screen with nothing playing never
  /// starts one.
  static TwoPicturesController? get maybeInstance => _instance;

  @visibleForTesting
  static set instance(TwoPicturesController value) => _instance = value;

  @visibleForTesting
  static void debugReset() {
    _instance?.dispose();
    _instance = null;
  }

  final SecondPictureNative _native;
  final LiveStreamLease Function() _lease;
  final SmallPictureStreamOpener _openStream;
  final Future<void> Function(StreamResolutionResult) _stopConversion;

  /// The server's view of the small picture: one play session per stream
  /// (secondary_live_session.dart says why the tuner watchdog needs it).
  final SecondaryLiveSessionReporter _sessions;
  final Map<LiveStreamLeaseHandle, SecondaryLiveSession> _sessionFor =
      <LiveStreamLeaseHandle, SecondaryLiveSession>{};
  final TwoPicturesTier Function() _tier;
  final SmallPictureRoomCheck _room;
  /// The watch's reading: the process's available memory and the box's
  /// ([MemoryReading]).
  final Future<MemoryReading?> Function() _measure;
  final Future<void> Function() _shedEngines;

  /// A test's separate process and box readings as one measurement.
  static Future<MemoryReading?> Function() _composedMeasure(
    Future<int?> Function()? availableBytes,
    Future<int?> Function()? boxAvailableBytes,
  ) =>
      () async {
        final available =
            availableBytes == null ? null : await availableBytes();
        final box = boxAvailableBytes == null ? null : await boxAvailableBytes();
        if (available == null && box == null) return null;
        return MemoryReading(
          availableBytes: available,
          box: box == null ? null : BoxMemory(availableBytes: box),
        );
      };
  final Duration _watchInterval;
  final Duration _leaseSettle;
  final Duration _highlightIdle;
  Timer? _watch;
  bool _watchBusy = false;
  StreamSubscription<SecondPictureEvent>? _eventSub;
  StreamSubscription<MemoryShed>? _shedSub;
  bool _observing = false;
  bool _disposed = false;

  TwoPicturesHost? _host;
  SmallPicturePhase _phase = SmallPicturePhase.off;
  SmallPictureChannel? _channel;
  LiveStreamLeaseHandle? _handle;
  bool _converted = false;
  bool _firstFrameShown = false;
  bool _reopenedConverted = false;

  // --- A small picture that does not draw, or stops (the owner 2026-11-14) -----

  /// How long an open small picture has to draw its first frame before it is
  /// fetched again converted (decoded on the box), or closed with its line
  /// (already converted). A direct antenna picture draws in about a second
  /// (0.92 s in the 11-14 report); a converted one in about five.
  static const Duration kFirstFrameWait = Duration(seconds: 12);
  static const Duration kConvertedFirstFrameWait = Duration(seconds: 25);

  /// A second clock stop this soon after the in-place kick is fetched again
  /// converted instead of kicked again.
  static const Duration kStallAgainWithin = Duration(minutes: 2);
  final Duration? _firstFrameWait;
  final Duration? _convertedFirstFrameWait;
  final Duration _stallAgainWithin;
  Timer? _firstFrameTimer;
  Timer? _stallMemory;

  /// Started when the engine opened for [generation]; ended by its first
  /// frame, a close, or another open.
  void _watchFirstFrame(int generation, SmallPictureChannel channel) {
    _firstFrameTimer?.cancel();
    final converted = _converted;
    final wait = converted ? _convertedFirstFrameWait : _firstFrameWait;
    if (wait == null) return;
    _firstFrameTimer = Timer(wait, () {
      _firstFrameTimer = null;
      if (_disposed || generation != _generation || !isUp) return;
      if (_firstFrameShown || _channel?.id != channel.id) return;
      if (!converted) {
        mtvProbe('MTV-2PIC no first frame in ${wait.inSeconds} s; fetched '
            'again converted channel=${channel.number ?? '-'} pic=small');
        _reopenedConverted = true;
        unawaited(_open(channel, converted: true, via: 'no-first-frame'));
        return;
      }
      mtvProbe('MTV-2PIC no first frame in ${wait.inSeconds} s converted; '
          'closed channel=${channel.number ?? '-'} pic=small');
      unawaited(_close(
        reason: 'no-first-frame',
        message: TwoPicturesWords.smallStopped,
      ));
    });
  }

  /// The small picture's clock stopped while told to play
  /// ([SecondPictureWire.stalled]): first the viewer's pause and play in
  /// place, as the owner's pause and play brought a full-screen picture back; a
  /// second stop within [kStallAgainWithin], or a native side that cannot
  /// kick, fetches it again converted, keeping its square and its sound (the
  /// grid's answer, b4244f663).
  void _onStalled(SecondPictureEvent event) {
    final channel = _channel;
    if (channel == null || _phase != SmallPicturePhase.showing) return;
    // Fading out at the viewer's own close: a picture on its way out is not
    // brought back. A reopen started here finished after the close had
    // cleared the channel, and left a picture up with no label that nothing
    // watched.
    if (_leaving) return;
    final native = _native;
    if (_stallMemory == null && native is SecondPictureKick) {
      mtvProbe('MTV-2PIC clock stopped route=${event.route ?? '-'}; pause '
          'and play in place channel=${channel.number ?? '-'} pic=small');
      _stallMemory = Timer(_stallAgainWithin, () => _stallMemory = null);
      unawaited((native as SecondPictureKick).kick());
      return;
    }
    if (_converted) return;
    mtvProbe('MTV-2PIC clock stopped again route=${event.route ?? '-'}; '
        'fetched again converted channel=${channel.number ?? '-'} pic=small');
    _stallMemory?.cancel();
    _stallMemory = null;
    _reopenedConverted = true;
    unawaited(_open(channel, converted: true, via: 'stalled'));
  }

  void _endPictureWatches() {
    _firstFrameTimer?.cancel();
    _firstFrameTimer = null;
    _stallMemory?.cancel();
    _stallMemory = null;
  }
  TwoPicturesLayout _layout = TwoPicturesLayout.bigAndSmall;
  PictureSlot _highlight = PictureSlot.big;
  PictureSlot _sound = PictureSlot.big;
  bool _bigMuted = false;
  bool _covered = false;
  bool _picking = false;
  bool _swapping = false;
  String? _lastBigId;
  int _generation = 0;

  // Big and small, picked out with the remote (2026-09-28).
  bool _smallHighlighted = false;
  bool _moving = false;
  bool _smallMenuOpen = false;
  Timer? _highlightTimer;
  // Remembered for the session: not reset when the small picture closes.
  SmallPictureCorner _corner = SmallPictureCorner.topRight;
  SmallPictureSize _size = SmallPictureSize.small;

  // --- What the screens read ----------------------------------------------

  TwoPicturesTier get tier => _tier();
  TwoPicturesHost? get host => _host;
  SmallPicturePhase get phase => _phase;
  bool get isUp => _phase != SmallPicturePhase.off;
  SmallPictureChannel? get smallChannel => _channel;
  bool get isConverted => _converted;
  bool get firstFrameShown => _firstFrameShown;

  /// The viewer closed the small picture and it is fading out (round 12,
  /// one motion for every layout change): still drawn, its engine and stream
  /// go once the fade has ended.
  bool get leaving => _leaving;
  bool _leaving = false;
  TwoPicturesLayout get layout => _layout;
  PictureSlot get highlight => _highlight;
  PictureSlot get soundOn => _sound;
  bool get isPicking => _picking;
  bool get isCovered => _covered;

  /// Big and small: whether the small picture is picked out (its edge in the
  /// viewer's focus colour). Select swaps, a hold opens its menu.
  bool get smallHighlighted =>
      _smallHighlighted && isUp && _layout == TwoPicturesLayout.bigAndSmall;

  /// Big and small: the small picture is being moved between corners.
  bool get movingSmall => _moving && smallHighlighted;

  /// Whether the small picture's press-and-hold menu is open.
  bool get smallMenuOpen => _smallMenuOpen;

  /// Where the viewer put the small picture, and how big.
  SmallPictureCorner get corner => _corner;
  SmallPictureSize get size => _size;

  /// Whether the small picture can be picked out with the remote now: up, in
  /// big and small, and nothing over the host.
  bool get canHighlightSmall =>
      isUp && _layout == TwoPicturesLayout.bigAndSmall && !_covered;

  /// Whether "Two pictures" may be offered right now: a player screen is up
  /// and this box can draw two.
  bool get canOffer => _host != null && TwoPicturesPolicy.offered(tier);

  /// Whether Swap is possible: two pictures up and a host that can re-tune.
  bool get canSwap =>
      isUp && !_swapping && (_host?.canTuneBig ?? false) &&
      _host?.bigChannel != null;

  // --- Hosts ----------------------------------------------------------------

  void attachHost(TwoPicturesHost host) {
    if (identical(_host, host)) return;
    final previous = _host;
    _host = host;
    // Not read from the host here: attach runs in the host's initState,
    // before it knows its channel. Its first build tells [noteBigChannel].
    _lastBigId = null;
    mtvProbe('MTV-2PIC host attached host=${host.twoPicturesHostName} '
        'tier=${tier.name} pic=small');
    if (previous != null && isUp) {
      // A new player took over: the small picture belonged to the old one.
      unawaited(_close(reason: 'host-replaced'));
    }
    notifyAfterAnyBuild(notifyListeners, () => _disposed);
  }

  /// The host is going away. The small picture goes with it: it belonged to
  /// what was playing.
  void detachHost(TwoPicturesHost host) {
    if (!identical(_host, host)) return;
    mtvProbe('MTV-2PIC host detached host=${host.twoPicturesHostName} '
        'up=$isUp pic=small');
    _picking = false;
    if (isUp) unawaited(_close(reason: 'host-gone'));
    _host = null;
    notifyListeners();
  }

  /// The host's big picture is now [channelId] (a tune from the guide, a
  /// flip, a swap). Called from the host's build; cheap when nothing moved.
  void noteBigChannel(String? channelId) {
    if (channelId == _lastBigId) return;
    _lastBigId = channelId;
    if (!isUp || _swapping) return;
    final small = _channel;
    if (small == null) return;
    if (channelId != null && channelId == small.id) {
      mtvProbe('MTV-2PIC big took the small channel=${small.number ?? '-'} '
          'pic=small');
      unawaited(_close(
        reason: 'big-took-channel',
        message: TwoPicturesWords.bigTookSmallChannel,
      ));
      return;
    }
    // The pair changed. On the A12 a small antenna picture fetched direct
    // next to an internet big picture has to be converted once the big one
    // is an antenna channel too.
    final host = _host;
    if (host == null) return;
    final decision = TwoPicturesPolicy.decide(
      tier: tier,
      big: host.bigKind,
      small: small.kind,
    );
    if (decision.route == SmallPictureRoute.converted && !_converted) {
      mtvProbe('MTV-2PIC pair changed, converting the small picture '
          'channel=${small.number ?? '-'} pic=small');
      unawaited(_open(small, converted: true, via: 'pair-changed'));
    }
  }

  /// The host's route is covered (a panel over the paused picture, or the
  /// guide) or uncovered. While covered the small picture is silent and the
  /// sound, if it had it, goes back to the big one.
  void setCovered(bool covered) {
    if (covered == _covered) return;
    _covered = covered;
    // The guide or a panel over the host: nothing is picked out under it.
    if (covered) _dropHighlight('covered');
    if (isUp) unawaited(_applySound());
    notifyListeners();
  }

  // --- Picking from the guide -----------------------------------------------

  /// "Add a second picture": the guide opens to pick the small picture.
  void beginPick() {
    final host = _host;
    if (host == null) return;
    if (!TwoPicturesPolicy.offered(tier)) {
      host.showTwoPicturesMessage(TwoPicturesWords.appleWindowOnly);
      return;
    }
    _picking = true;
    mtvProbe('MTV-2PIC pick begins host=${host.twoPicturesHostName} '
        'pic=small');
    notifyListeners();
    host.openGuideToPickSmallPicture();
  }

  /// The guide was asked for [channel] while picking. True when it was taken
  /// for the small picture (the guide then closes instead of tuning).
  bool takePick(SmallPictureChannel? channel) {
    if (!_picking || channel == null) return false;
    _picking = false;
    unawaited(showSmall(channel, via: 'pick'));
    return true;
  }

  /// The guide closed. Back from a picking guide keeps things as they were.
  void endPick() {
    if (!_picking) return;
    _picking = false;
    mtvProbe('MTV-2PIC pick ended without a choice pic=small');
    notifyListeners();
  }

  // --- Opening and closing --------------------------------------------------

  /// Puts [channel] in the small picture. [via] is for the log (`guide`,
  /// `keep`, `team-card`, `pick`). False, with one line on the host's status
  /// area, when it will not.
  Future<bool> showSmall(SmallPictureChannel channel, {required String via}) async {
    final host = _host;
    if (host == null || _disposed) return false;
    if (!TwoPicturesPolicy.offered(tier)) {
      host.showTwoPicturesMessage(TwoPicturesWords.appleWindowOnly);
      return false;
    }
    if (host.bigChannel?.id == channel.id) {
      host.showTwoPicturesMessage(TwoPicturesWords.sameChannel);
      return false;
    }
    if (_channel?.id == channel.id && isUp) return true;
    // ROOM (2026-09-27): measured, not the ten minutes after any warning.
    // A picture that replaces one already up (another channel, a swap)
    // costs nothing more than what is already spent.
    final replacing = isUp || via == 'swap' || via == 'swap-undo';
    final room = await _room(
      needBytes: replacing ? 0 : MemoryPressure.secondDecodeNeedBytes,
      shed: () async {
        // A third decode is the first thing to go; then every engine gives
        // back what it can without stopping.
        host.stopGuidePreview('two-pictures-room');
        await _shedEngines();
      },
    );
    if (_disposed || !identical(_host, host)) return false;
    if (!room.allowed) {
      mtvProbe('MTV-2PIC refused channel=${channel.number ?? '-'} '
          'reason=${room.verdict.name} '
          'availMB=${_mb(room.judgedAvailableBytes)} '
          'boxAvailMB=${_mb(room.judgedBoxAvailableBytes)} '
          'needMB=${_mb(room.needBytes)} marginMB=${_mb(room.marginBytes)} '
          'boxMarginMB=${_mb(room.boxMarginBytes)} '
          'shed=${room.shed ? 1 : 0} pic=small');
      host.showTwoPicturesMessage(roomRefusalLine(room.verdict));
      return false;
    }
    // A replacement keeps the watch's reading of the first open.
    if (!replacing || _gateAvailableBytes == null) {
      _gateAvailableBytes = room.judgedAvailableBytes;
    }
    final decision = TwoPicturesPolicy.decide(
      tier: tier,
      big: host.bigKind,
      small: channel.kind,
    );
    if (decision.route == SmallPictureRoute.refused) {
      mtvProbe('MTV-2PIC refused channel=${channel.number ?? '-'} '
          'reason=policy tier=${tier.name} big=${host.bigKind.name} '
          'small=${channel.kind.name} pic=small');
      host.showTwoPicturesMessage(decision.message!);
      return false;
    }
    return _open(
      channel,
      converted: decision.route == SmallPictureRoute.converted,
      via: via,
    );
  }

  /// "Close the small picture".
  Future<void> closeSmall({String reason = 'viewer'}) =>
      _close(reason: reason);

  Future<bool> _open(
    SmallPictureChannel channel, {
    required bool converted,
    required String via,
  }) async {
    final host = _host;
    if (host == null) return false;
    // The age limit (2026-09-28): a channel whose programme this profile may
    // not watch does not open in the small picture either. Checked at the
    // open only; a withheld programme starting while it is up is not caught.
    final ageScope = AgeScopeGuide.instance;
    if (ageScope.filters) {
      final now = DateTime.now();
      await ageScope.ensureCovered(now, now.add(const Duration(hours: 4)));
      final tags = channel.rawData['Tags'];
      final isCalm = tags is List && tags.contains('moontv:calm');
      if (ageScope.pictureAt(channel.id, now, isCalm: isCalm).withheld) {
        mtvProbe('MTV-2PIC refused channel=${channel.number ?? '-'}: withheld for this profile');
        host.showTwoPicturesMessage(kWithheldProgrammeNotice);
        return false;
      }
    }
    final generation = ++_generation;
    // Whatever was small goes first, its stream included, unless it is the
    // same channel (a conversion of the picture already up keeps its hold
    // until the new one is in hand, below).
    final previousHandle = _handle;
    final previousResolution = previousHandle?.resolution;
    final previousWasConverted = _converted;
    final sameChannel = _channel?.id == channel.id;
    _handle = null;
    if (isUp) await _native.close();
    if (!sameChannel) {
      await _releaseHandle(previousHandle, previousResolution,
          wasConverted: previousWasConverted);
    }
    host.stopGuidePreview('two-pictures');
    _phase = SmallPicturePhase.opening;
    _channel = channel;
    _converted = converted;
    _firstFrameShown = false;
    if (!sameChannel) {
      _reopenedConverted = false;
      _endPictureWatches();
    }
    notifyListeners();
    mtvProbe('MTV-2PIC open channel=${channel.number ?? '-'} via=$via '
        'route=${converted ? 'converted' : 'direct'} tier=${tier.name} '
        'big=${host.bigKind.name} small=${channel.kind.name} pic=small');

    final lease = _lease();
    // A conversion must be a stream of its own. The lease joins a channel it
    // already holds (the guide's corner preview of the same row, just
    // closed), which would hand back the direct stream; wait for that hold
    // to be let go first. Bounded: after [_leaseSettle] it goes ahead.
    if (converted) {
      final deadline = DateTime.now().add(_leaseSettle);
      while (lease.snapshot.holdsChannel(channel.id) &&
          !(sameChannel && previousHandle != null) &&
          DateTime.now().isBefore(deadline)) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
        if (generation != _generation) return false;
      }
    }

    LiveStreamLeaseHandle? handle;
    try {
      if (sameChannel && previousHandle != null && converted) {
        // Converting the picture already up: the old hold goes once the new
        // stream is open, so the channel is never let go in between. The
        // lease would join the old hold, so this one is asked for directly.
        await _releaseHandle(previousHandle, previousResolution,
            wasConverted: previousWasConverted);
      }
      handle = await lease.acquire(
        channelId: channel.id,
        channelName: channel.label,
        purpose: LiveStreamPurpose.smallPicture,
        open: () => _openStream(channel, converted: converted),
      );
    } catch (e) {
      if (generation != _generation) return false;
      final report = LiveStreamCapacityReport.forFailure(
        error: e,
        snapshot: lease.snapshot,
        channelName: channel.label,
      );
      mtvProbe('MTV-2PIC stream refused channel=${channel.number ?? '-'} '
          'kind=${report.kind.name} pic=small');
      _resetToOff();
      host.showTwoPicturesMessage(_capacityLine(report));
      return false;
    }
    if (generation != _generation || _disposed) {
      // Overtaken: let go as every other path lets go, so a conversion the
      // server started for this open is stopped, not left to notice.
      await _releaseHandle(handle, handle.resolution, wasConverted: converted);
      return false;
    }
    _handle = handle;
    final resolution = handle.resolution;
    final opened = await _native.open(
      url: resolution.streamUrl,
      headers: resolution.requestHeaders,
      volume: 0,
    );
    if (generation != _generation || _disposed) return false;
    if (!opened) {
      mtvProbe('MTV-2PIC engine would not open channel=${channel.number ?? '-'} '
          'pic=small');
      await _releaseHandle(handle, resolution, wasConverted: converted);
      _handle = null;
      _resetToOff();
      host.showTwoPicturesMessage(TwoPicturesWords.smallWouldNotStart);
      return false;
    }
    _phase = SmallPicturePhase.showing;
    _watchFirstFrame(generation, channel);
    // Reported from here, the engine open: the stream is held and drawn.
    final session = _sessions.begin(
      channelId: channel.id,
      channelNumber: channel.number,
      resolution: resolution,
      muted: () => !smallHasSound,
    );
    if (session != null) _sessionFor[handle] = session;
    mtvProbe('MTV-2PIC showing channel=${channel.number ?? '-'} '
        'joined=${handle.joinedExistingStream} '
        'method=${resolution.playMethod.name} pic=small');
    notifyListeners();
    // Only where memory can be measured (the Apple TV host answers): with
    // nothing to read there is nothing to watch.
    if (_gateAvailableBytes != null) _startWatch(generation);
    await _applySound();
    return true;
  }

  // --- The memory watch --------------------------------------------------------

  /// Available memory when the room check passed, for the cost line.
  int? _gateAvailableBytes;

  /// While the small picture is up, available memory is read every
  /// [_watchInterval]. Below [MemoryPressure.secondDecodeFloorBytes] the
  /// small picture closes, with one line, before the system has to warn:
  /// Home or a details page opened over the pictures can take 600 MB and
  /// more (1.1 to 1.78 GB in the reports of 2026-09-25 and 09-26), and the
  /// big picture must never be the one that pays. At about 30 s one
  /// `MTV-2PIC mem` line records what the small picture cost, measured.
  ///
  /// THE BOX TOO (2026-10-24): the same reading carries the whole Apple TV's
  /// available memory when the host measures it, and below
  /// [BoxMemoryBudget.secondDecodeBoxFloorBytes] the small picture closes the
  /// same way. The process figure stayed at 1,150 to 1,300 MB while the box
  /// ran out and the kernel killed the app (JetsamEvent 12:35:45 local time); a 4K
  /// HDR clip in the system's render server is what takes the box, and the
  /// small picture is the first thing this app can give back for it.
  void _startWatch(int generation) {
    _stopWatch();
    final opened = DateTime.now();
    var costLogged = false;
    _watch = Timer.periodic(_watchInterval, (_) async {
      if (_watchBusy) return;
      _watchBusy = true;
      try {
        final reading = await _measure();
        if (generation != _generation || !isUp || _disposed) return;
        if (reading == null) return;
        final available = reading.availableBytes;
        final boxAvailable = reading.boxAvailableBytes;
        final age = DateTime.now().difference(opened);
        if (!costLogged && age >= const Duration(seconds: 30)) {
          costLogged = true;
          final gate = _gateAvailableBytes;
          mtvProbe('MTV-2PIC mem t+${age.inSeconds}s '
              'availMB=${_mb(available)} gateAvailMB=${_mb(gate)} '
              'costMB=${gate == null || available == null ? '-' : _mb(gate - available)} '
              'boxAvailMB=${_mb(boxAvailable)} '
              'converted=$_converted pic=small');
        }
        if (boxAvailable != null &&
            boxAvailable < BoxMemoryBudget.current.secondDecodeBoxFloorBytes) {
          mtvProbe('MTV-2PIC watch closing boxAvailMB=${_mb(boxAvailable)} '
              'boxFloorMB=${_mb(BoxMemoryBudget.current.secondDecodeBoxFloorBytes)} '
              'availMB=${_mb(available)} pic=small');
          await _close(
            reason: 'watch:box-low-memory',
            message: TwoPicturesWords.closedToKeepSmooth,
          );
          return;
        }
        if (available != null &&
            available < MemoryPressure.secondDecodeFloorBytes) {
          mtvProbe('MTV-2PIC watch closing availMB=${_mb(available)} '
              'floorMB=${_mb(MemoryPressure.secondDecodeFloorBytes)} '
              'pic=small');
          await _close(
            reason: 'watch:low-memory',
            message: TwoPicturesWords.closedToKeepSmooth,
          );
        }
      } finally {
        _watchBusy = false;
      }
    });
  }

  void _stopWatch() {
    _watch?.cancel();
    _watch = null;
  }

  static String _mb(int? bytes) =>
      bytes == null ? '-' : '${bytes >> 20}';

  /// The one line for a refusal on room, by what the check found. Never
  /// "try again later" unless something will change by itself.
  @visibleForTesting
  static String roomRefusalLine(DecodeRoomVerdict verdict) {
    switch (verdict) {
      case DecodeRoomVerdict.hot:
        return TwoPicturesWords.tooWarm;
      case DecodeRoomVerdict.reducedResources:
        return TwoPicturesWords.appleTvAsksForLess;
      case DecodeRoomVerdict.justWarned:
        return TwoPicturesWords.noRoomJustNow;
      case DecodeRoomVerdict.constrainedUnmeasured:
        return TwoPicturesWords.noRoomForAWhile;
      case DecodeRoomVerdict.boxShort:
        return TwoPicturesWords.boxHasNoRoom;
      case DecodeRoomVerdict.short:
      case DecodeRoomVerdict.room:
      case DecodeRoomVerdict.roomUnmeasured:
        return TwoPicturesWords.noRoomNow;
    }
  }

  static Future<DecodeRoom> _defaultRoom({
    required int needBytes,
    Future<void> Function()? shed,
  }) =>
      MemoryPressure.instance.roomForSecondDecode(
        who: 'small',
        needBytes: needBytes,
        shed: shed,
        // A NEW small picture keeps the box above its warning line, and the
        // big picture makes room for it first (the owner 2026-11-15; A12 11-15:
        // let in at 530 MB, closed by a warning at 371 MB 3.2 s later). A
        // small picture replacing one already up (need 0) keeps the margin
        // it has.
        boxMarginBytes: needBytes > 0
            ? BoxMemoryBudget.current.secondDecodeWarningMarginBytes
            : null,
        makeRoom: needBytes > 0 ? _makeRoom(needBytes) : null,
      );

  static Future<bool> Function(MemoryReading? short)? _makeRoom(
      int needBytes) {
    final room = BigPictureRoom.instance;
    if (room == null) return null;
    return (short) => room.stepDownForRoom(
          who: 'small',
          needBytes: needBytes,
          boxMarginBytes: BoxMemoryBudget.current.secondDecodeWarningMarginBytes,
          before: short,
        );
  }

  /// A test's `memoryConstrained` flag as a room check: nothing measured,
  /// the older rule.
  static SmallPictureRoomCheck _legacyRoom(bool Function() constrained) =>
      ({required int needBytes, Future<void> Function()? shed}) async =>
          DecodeRoom(
            verdict: constrained()
                ? DecodeRoomVerdict.constrainedUnmeasured
                : DecodeRoomVerdict.roomUnmeasured,
            needBytes: needBytes,
            marginBytes: MemoryPressure.secondDecodeMarginBytes,
          );

  /// Closes the small picture. The big picture always gets its sound back,
  /// even from a host that is going away or an app going to the background:
  /// the big engine's volume outlives the host (the shared engine keeps the
  /// viewer's volume across loads), so a mute left behind would make the
  /// next programme silent.
  Future<void> _close({
    required String reason,
    String? message,
  }) async {
    if (_phase == SmallPicturePhase.off && _handle == null) return;
    // A second press while it fades out is the same close.
    if (_leaving && reason == 'viewer') return;
    final host = _host;
    _generation++;
    final handle = _handle;
    final resolution = handle?.resolution;
    final wasConverted = _converted;
    final channel = _channel;
    _handle = null;
    mtvProbe('MTV-2PIC close channel=${channel?.number ?? '-'} reason=$reason '
        'converted=$wasConverted pic=small');
    // The viewer's own close of a picture on screen is a motion: it fades
    // out (PictureMotion), and its engine stops and its stream goes once
    // the fade has ended, never before. Anything else (the host going, the
    // app backgrounded, a failure, memory) closes at once.
    if (reason == 'viewer' && _drawnRect != null && _firstFrameShown &&
        _phase == SmallPicturePhase.showing && !_disposed) {
      final reduce = _reduceMotionNow();
      final fade = reduce ? PictureMotion.crossfade : PictureMotion.duration;
      _leaving = true;
      mtvProbe('MTV-2PIC motion out ms=${fade.inMilliseconds} '
          'still=${reduce ? 1 : 0} pic=small');
      notifyListeners();
      await Future<void>.delayed(fade);
    }
    _leaving = false;
    _resetToOff();
    await _native.close();
    await _releaseHandle(handle, resolution, wasConverted: wasConverted);
    if (_bigMuted) {
      _bigMuted = false;
      await host?.setBigVolume(100);
    }
    if (message != null) _host?.showTwoPicturesMessage(message);
  }

  void _resetToOff() {
    _stopWatch();
    _endPictureWatches();
    _dropHighlight('off');
    _phase = SmallPicturePhase.off;
    _channel = null;
    _converted = false;
    _firstFrameShown = false;
    _layout = TwoPicturesLayout.bigAndSmall;
    _highlight = PictureSlot.big;
    _sound = PictureSlot.big;
    notifyListeners();
  }

  Future<void> _releaseHandle(
    LiveStreamLeaseHandle? handle,
    StreamResolutionResult? resolution, {
    required bool wasConverted,
  }) async {
    if (handle == null) return;
    // The session ends first, while the stream is still held: the server
    // never sees the tuner busy with nobody watching it.
    final session = _sessionFor.remove(handle);
    if (session != null) await session.stop();
    // A conversion is stopped as well as let go: closing the stream ends the
    // server's input, and this ends the conversion without waiting for it
    // to notice (the owner's cost rule: nothing kept running on the server).
    if (wasConverted && resolution != null) {
      try {
        await _stopConversion(resolution);
      } catch (_) {}
    }
    await handle.release();
  }

  // --- The grid takes over (multi-picture Phase 1) ---------------------------

  /// The multi-picture grid is starting with this small picture as one of
  /// its pictures (lib/playback/grid/grid_controller.dart). The small
  /// picture's engine and session stop and this controller goes off, but the
  /// STREAM IS KEPT: its hold is handed to the grid, which opens the same
  /// stream in its own view, so an antenna channel never gives its tuner back
  /// in between. Null when nothing is up. The big picture gets its sound
  /// back here; the grid decides the sound from then on.
  ///
  /// [adoptEngine] (round 12, every layout change smooth): the grid's native
  /// view takes this picture's RUNNING engine for its tile, given where the
  /// picture is drawn now; true when it did. It is asked before this
  /// picture goes off the screen, so the picture never leaves it: no
  /// re-open, no second reader of the stream, no "Starting" or "isn't
  /// coming in" card. When it cannot (false, or it threw), the engine stops
  /// here as before and the grid opens the stream again.
  Future<SmallPictureHandover?> handOverToGrid({
    Future<bool> Function(Rect? at)? adoptEngine,
  }) async {
    final handle = _handle;
    final channel = _channel;
    if (!isUp || handle == null || channel == null ||
        _phase != SmallPicturePhase.showing) {
      return null;
    }
    final converted = _converted;
    final rect = _drawnRect;
    _generation++;
    _handle = null;
    final session = _sessionFor.remove(handle);
    var adopted = false;
    if (adoptEngine != null) {
      try {
        adopted = await adoptEngine(rect);
      } catch (_) {
        adopted = false;
      }
    }
    mtvProbe('MTV-2PIC handed to the grid channel=${channel.number ?? '-'} '
        'converted=$converted engine=${adopted ? 'adopted' : 'closed'} pic=small');
    _resetToOff();
    if (!adopted) await _native.close();
    // The session's stop report goes to the server on its own: the grid
    // must not wait for it (TV 2026-11-01 07:26:33 local time: the POST took
    // 6.5 s over the remote site's link, during which the small picture was
    // gone and the grid not yet up, one picture on the screen). The stream
    // lives on, the grid's now: the stop must not end its conversion
    // ([SecondaryLiveSession.stop]).
    if (session != null) unawaited(session.stop(streamLivesOn: true));
    if (_bigMuted) {
      _bigMuted = false;
      await _host?.setBigVolume(100);
    }
    return SmallPictureHandover(
      channel: channel,
      handle: handle,
      converted: converted,
      engineAdopted: adopted,
      rect: rect,
    );
  }

  static bool _reduceMotionNow() {
    try {
      return systemReduceMotionNow();
    } catch (_) {
      return false;
    }
  }

  /// Where the small picture is drawn (the layer says, after each build):
  /// the grid places an adopted engine's tile there, so the 2 -> 3 motion
  /// starts from it.
  Rect? _drawnRect;
  void noteSmallRect(Rect? rect) => _drawnRect = rect;

  /// Where the small picture is drawn on the screen, null when it is not.
  Rect? get smallRect => _drawnRect;

  @visibleForTesting
  Rect? get drawnRectForTest => _drawnRect;

  /// The stream opener the small picture uses (the device profile, the
  /// server conversion when asked), for the grid's pictures.
  static Future<StreamResolutionResult> defaultOpenStream(
    SmallPictureChannel channel, {
    required bool converted,
  }) =>
      _defaultOpenStream(channel, converted: converted);

  /// Ends a server conversion at once ([_releaseHandle] says why).
  static Future<void> defaultStopConversion(
    StreamResolutionResult resolution,
  ) =>
      _defaultStopConversion(resolution);

  // --- Swap and layouts -------------------------------------------------------

  /// "Swap": the small picture's channel becomes the big picture and the big
  /// one goes small. Both are re-tuned (a moment of black on each); the big
  /// picture keeps being the one with the rewind, the bar and the sound.
  Future<void> swap() async {
    final host = _host;
    final small = _channel;
    final big = host?.bigChannel;
    if (host == null || small == null || big == null || !canSwap) return;
    if (await _swapRunning(host, small: small, big: big)) return;
    _swapping = true;
    final keep = _handle;
    final keepResolution = keep?.resolution;
    final keepConverted = _converted;
    _handle = null;
    _generation++;
    mtvProbe('MTV-2PIC swap big=${big.number ?? '-'} small=${small.number ?? '-'} '
        'pic=small');
    // The small engine stops first; its hold on the channel does not, so the
    // big picture joins a stream that is still open.
    await _native.close();
    _phase = SmallPicturePhase.opening;
    _channel = big;
    _firstFrameShown = false;
    // The route check is about the channel now going small, not the last one.
    _reopenedConverted = false;
    _highlight = PictureSlot.big;
    _sound = PictureSlot.big;
    _dropHighlight('swap');
    notifyListeners();
    bool tuned = false;
    try {
      tuned = await host.tuneBig(small);
    } catch (_) {
      tuned = false;
    }
    _swapping = false;
    _lastBigId = host.bigChannel?.id;
    await _releaseHandle(keep, keepResolution, wasConverted: keepConverted);
    if (!tuned) {
      mtvProbe('MTV-2PIC swap: big would not tune, small back on '
          'channel=${small.number ?? '-'} pic=small');
      _resetToOff();
      await showSmall(small, via: 'swap-undo');
      return;
    }
    // The old big channel goes small, fetched as the tier allows next to the
    // new big picture.
    _phase = SmallPicturePhase.off;
    await showSmall(big, via: 'swap');
  }

  /// Stay connected (the owner 2026-11-14: "Can we have it stay connected to move
  /// and resize the pictures around smoothly without noticeable drop out and
  /// reconnect"): the swap as an exchange of the two RUNNING engines. The
  /// big picture takes the small one's engine and stream, and its own goes
  /// on in the small picture's place with its stream
  /// ([BigPictureAdoptingHost.exchangeBig]); nothing is tuned or opened.
  /// The small picture's session ends with its stream living on, and one
  /// begins for the channel it now shows.
  ///
  /// False, with nothing done, when the host cannot (no such host, or it
  /// declined) or the small picture is not drawing: the swap goes on the
  /// usual way. Every other outcome is finished here, never worse than the
  /// usual swap: the big picture's engine not handed back reopens its
  /// channel small as the usual swap does; a host that tuned instead ends as
  /// the usual swap ends; a host that could not tune leaves the small
  /// picture as it was.
  Future<bool> _swapRunning(
    TwoPicturesHost host, {
    required SmallPictureChannel small,
    required SmallPictureChannel big,
  }) async {
    final keep = _handle;
    if (host is! BigPictureAdoptingHost ||
        keep == null ||
        keep.isReleased ||
        _phase != SmallPicturePhase.showing ||
        !_firstFrameShown) {
      return false;
    }
    _swapping = true;
    final generation = ++_generation;
    final keepConverted = _converted;
    final session = _sessionFor.remove(keep);
    _handle = null;
    mtvProbe('MTV-2PIC swap running big=${big.number ?? '-'} '
        'small=${small.number ?? '-'} pic=small');
    BigExchange exchange;
    try {
      exchange = await (host as BigPictureAdoptingHost).exchangeBig(
        small,
        picture: const RunningPicture.small(),
        stream: keep,
        handBackTo: const RunningPicture.small(),
      );
    } catch (_) {
      exchange = const BigExchange(BigAdoption.notTuned);
    }
    _swapping = false;
    _lastBigId = host.bigChannel?.id;
    mtvProbe('MTV-2PIC swap running ${exchange.result.name} '
        'handedBack=${exchange.handedBack == null ? 0 : 1} pic=small');
    void restore() {
      _handle = keep;
      if (session != null) _sessionFor[keep] = session;
    }

    switch (exchange.result) {
      case BigAdoption.declined:
        restore();
        return false;
      case BigAdoption.notTuned:
        // The small picture was closed while the big one was asked (the
        // host went, memory ran short): the close found no stream to let go,
        // because this swap was holding it. Putting it back now would leave
        // a tuner and its session held by a picture that is off, with
        // nothing left to close them. They are let go here.
        if (_disposed || generation != _generation) {
          if (session != null) {
            try {
              await session.stop();
            } catch (_) {}
          }
          await _releaseHandle(keep, keep.resolution,
              wasConverted: keepConverted);
          return true;
        }
        // The big picture could not take it or tune it: the small picture
        // is still running as it was.
        restore();
        notifyListeners();
        await _applySound();
        return true;
      case BigAdoption.tuned:
        // The big picture tuned the channel itself: the usual swap's end.
        restore();
        _handle = null;
        _endPictureWatches();
        await _native.close();
        await _releaseHandle(keep, keep.resolution, wasConverted: keepConverted);
        _phase = SmallPicturePhase.off;
        _channel = null;
        _firstFrameShown = false;
        await showSmall(big, via: 'swap');
        return true;
      case BigAdoption.adopted:
        if (session != null) {
          unawaited(session.stop(streamLivesOn: true).catchError((_) {}));
        }
        _endPictureWatches();
        _highlight = PictureSlot.big;
        _sound = PictureSlot.big;
        _dropHighlight('swap');
        // The big picture's level is not known any more: the next pass
        // gives it the one it should have.
        _bigMuted = true;
        final back = exchange.handedBack;
        if (back == null || _disposed || generation != _generation) {
          if (exchange.engineHandedBack || back != null) await _native.close();
          if (back != null) {
            await _releaseHandle(back.stream, back.stream.resolution,
                wasConverted: back.stream.resolution.playMethod ==
                    StreamPlayMethod.transcode);
          }
          _phase = SmallPicturePhase.off;
          _channel = null;
          _firstFrameShown = false;
          await showSmall(big, via: 'swap');
          return true;
        }
        final resolution = back.stream.resolution;
        _channel = back.channel;
        _handle = back.stream;
        _converted = resolution.playMethod == StreamPlayMethod.transcode;
        _reopenedConverted = false;
        _phase = SmallPicturePhase.showing;
        _firstFrameShown = true;
        final next = _sessions.begin(
          channelId: back.channel.id,
          channelNumber: back.channel.number,
          resolution: resolution,
          muted: () => !smallHasSound,
        );
        if (next != null) _sessionFor[back.stream] = next;
        mtvProbe('MTV-2PIC swap done running: small=${back.channel.number ?? '-'} '
            'method=${resolution.playMethod.name} pic=small');
        if (_gateAvailableBytes != null) _startWatch(generation);
        notifyListeners();
        await _applySound();
        return true;
    }
  }

  /// "Side by side" / "Big and small".
  Future<void> setLayout(TwoPicturesLayout layout) async {
    if (!isUp || layout == _layout) return;
    _dropHighlight('layout');
    _layout = layout;
    _highlight = PictureSlot.big;
    _sound = PictureSlot.big;
    mtvProbe('MTV-2PIC layout=${layout.name} pic=small');
    notifyListeners();
    await _applySound();
  }

  Future<void> toggleLayout() => setLayout(
        _layout == TwoPicturesLayout.bigAndSmall
            ? TwoPicturesLayout.sideBySide
            : TwoPicturesLayout.bigAndSmall,
      );

  /// Side by side: the highlight, and the sound with it.
  Future<void> moveHighlight(PictureSlot slot) async {
    if (!isUp || _layout != TwoPicturesLayout.sideBySide) return;
    if (_highlight == slot) return;
    _highlight = slot;
    _sound = slot;
    mtvProbe('MTV-2PIC highlight=${slot.name} sound=${slot.name} pic=small');
    notifyListeners();
    await _applySound();
  }

  /// Side by side, Select: the highlighted picture becomes the big one and
  /// the layout goes back to big and small.
  Future<void> makeHighlightedBig() async {
    if (!isUp) return;
    final wasSmall = _highlight == PictureSlot.small;
    await setLayout(TwoPicturesLayout.bigAndSmall);
    if (wasSmall) await swap();
  }

  /// Where the sound goes: the big picture unless the small one was given it
  /// (side by side, the highlight on it; big and small, "Hear this one") and
  /// nothing covers the host. Exactly one is audible: the one losing the
  /// sound is muted before the other is given it, one pass at a time, and a
  /// call while a pass is out asks for one more from the state as it is
  /// then (the grid's rule, [GridController]; 2026-11-14). Until then the
  /// small picture was given its sound before the big one was muted, and two
  /// quick moves could finish in the order they started from.
  Future<void> _applySound() {
    final running = _soundPass;
    if (running != null) {
      _soundAgain = true;
      return running;
    }
    final pass = _runSoundPasses();
    _soundPass = pass;
    return pass;
  }

  Future<void>? _soundPass;
  bool _soundAgain = false;

  Future<void> _runSoundPasses() async {
    try {
      do {
        _soundAgain = false;
        await _soundPassOnce();
      } while (_soundAgain && !_disposed);
    } finally {
      _soundPass = null;
    }
  }

  /// Each step reads [smallHasSound] afresh: a picture closed during a pass
  /// must not have the big picture muted by the pass's older reading.
  Future<void> _soundPassOnce() async {
    if (!smallHasSound) await _native.setVolume(0);
    if (smallHasSound && !_bigMuted) {
      _bigMuted = true;
      mtvProbe('MTV-2PIC big volume=0 pic=small');
      await _host?.setBigVolume(0);
    }
    if (_soundAgain) return;
    if (smallHasSound) {
      await _native.setVolume(100 * _quietLevelNow);
    } else if (_bigMuted) {
      _bigMuted = false;
      mtvProbe('MTV-2PIC big volume=100 pic=small');
      await _host?.setBigVolume(100);
    }
  }

  /// CALM! over live TV's sound rule (the owner 2026-11-23,
  /// live_calm_pictures.dart): while the small picture has the sound and its
  /// channel is in a commercial break no clip can cover, its sound is eased
  /// down to [level] (0 to 1) and back. Kept for that one channel with the
  /// sound: a swap, a new channel or the sound moving to the big picture
  /// ends it by itself, so the small picture never comes back silent.
  Future<void> setHeardQuiet(String channelId, double level) async {
    final l = level < 0 ? 0.0 : (level > 1 ? 1.0 : level);
    _quietChannelId = l >= 1 ? null : channelId;
    _quietLevel = l;
    if (!smallHasSound || _channel?.id != channelId) return;
    await _native.setVolume(100 * l);
  }

  String? _quietChannelId;
  double _quietLevel = 1;

  /// The level the sound rule holds the small picture's sound at now: 1
  /// unless it is held for the channel on it.
  double get _quietLevelNow =>
      _quietChannelId != null && _quietChannelId == _channel?.id
          ? _quietLevel
          : 1;

  /// True when the small picture is the one making the sound right now.
  bool get smallHasSound =>
      isUp && !_covered && _sound == PictureSlot.small;

  /// Whether the viewer gave the small picture the sound, covered or not
  /// (the menu's wording follows this, not the moment's covering).
  bool get soundChosenForSmall => isUp && _sound == PictureSlot.small;

  // --- Big and small: the small picture picked out (2026-09-28) -------------

  /// How long a highlight (or a move) stays with no press before it lets go
  /// by itself: a 4 px edge left standing on an OLED is burn-in, the same
  /// reason the drawer folds away after a minute while playing (the owner,
  /// 2026-09-27, OLED question 2).
  static const Duration defaultHighlightIdle = Duration(seconds: 60);

  /// Up over clean video: the small picture is picked out.
  bool highlightSmall() {
    if (!canHighlightSmall) return false;
    if (_smallHighlighted) return true;
    _smallHighlighted = true;
    _moving = false;
    mtvProbe('MTV-2PIC highlight small channel=${_channel?.number ?? '-'} '
        'corner=${_corner.name} size=${_size.name} pic=small');
    _armHighlightIdle();
    notifyListeners();
    return true;
  }

  /// The highlight lets go (Down, Back, Left, Right, the focus moving on, the
  /// idle clock). The small picture stays where it is.
  void clearSmallHighlight({required String reason}) {
    if (!_smallHighlighted && !_moving) return;
    _dropHighlight(reason);
    notifyListeners();
  }

  void _dropHighlight(String reason) {
    _highlightTimer?.cancel();
    _highlightTimer = null;
    if (!_smallHighlighted && !_moving) return;
    _smallHighlighted = false;
    _moving = false;
    mtvProbe('MTV-2PIC highlight off reason=$reason pic=small');
  }

  /// A press the highlight took: its idle clock starts again.
  void noteRemoteActivity() {
    if (_smallHighlighted) _armHighlightIdle();
  }

  void _armHighlightIdle() {
    _highlightTimer?.cancel();
    _highlightTimer = Timer(_highlightIdle, () {
      _highlightTimer = null;
      // Not from under its own menu: the menu is what is being looked at.
      if (_smallMenuOpen) {
        _armHighlightIdle();
        return;
      }
      clearSmallHighlight(reason: 'idle');
    });
  }

  /// The small picture's menu opened or closed (the host's mixin says).
  void setSmallMenuOpen(bool open) {
    if (open == _smallMenuOpen) return;
    _smallMenuOpen = open;
    if (!open) noteRemoteActivity();
    notifyListeners();
  }

  /// "Move": the small picture is picked up; the arrows take it to the
  /// corner that way, and a press (or Back) puts it down.
  bool beginMove() {
    if (!canHighlightSmall) return false;
    _smallHighlighted = true;
    _moving = true;
    mtvProbe('MTV-2PIC move begins corner=${_corner.name} pic=small');
    _armHighlightIdle();
    notifyListeners();
    return true;
  }

  /// One step toward [direction]. False, and nothing moves, when there is no
  /// corner that way.
  bool moveSmallToward(AxisDirection direction) {
    if (!movingSmall) return false;
    final next = switch (direction) {
      AxisDirection.up => _corner.isTop ? null : _corner.vertical,
      AxisDirection.down => _corner.isTop ? _corner.vertical : null,
      AxisDirection.left => _corner.isRight ? _corner.horizontal : null,
      AxisDirection.right => _corner.isRight ? null : _corner.horizontal,
    };
    _armHighlightIdle();
    if (next == null) return false;
    _corner = next;
    mtvProbe('MTV-2PIC moved corner=${next.name} pic=small');
    notifyListeners();
    return true;
  }

  /// Put down where it is. It stays picked out.
  void endMove() {
    if (!_moving) return;
    _moving = false;
    mtvProbe('MTV-2PIC move ends corner=${_corner.name} pic=small');
    _armHighlightIdle();
    notifyListeners();
  }

  /// "Make it bigger" / "Make it smaller". The stream is not touched.
  void toggleSize() {
    if (!isUp) return;
    _size = _size == SmallPictureSize.small
        ? SmallPictureSize.medium
        : SmallPictureSize.small;
    mtvProbe('MTV-2PIC size=${_size.name} pic=small');
    noteRemoteActivity();
    notifyListeners();
  }

  /// Big and small: "Hear this one" (true) or "Hear the big picture".
  Future<void> hearSmall(bool small) async {
    if (!isUp) return;
    final slot = small ? PictureSlot.small : PictureSlot.big;
    if (_sound == slot) return;
    _sound = slot;
    mtvProbe('MTV-2PIC sound=${slot.name} layout=${_layout.name} pic=small');
    noteRemoteActivity();
    notifyListeners();
    await _applySound();
  }

  /// Apple's Picture in Picture window opened. The big picture has gone into
  /// it, the screen behind is empty, and the window sits in a corner of its
  /// own: the small picture closes, with one line, rather than leave two
  /// small pictures on black. It would close anyway the moment the viewer
  /// leaves the app, which is what the window is for.
  void noteAppleWindow({required bool active}) {
    if (!active || !isUp) return;
    unawaited(_close(
      reason: 'apple-window',
      message: TwoPicturesWords.closedForAppleWindow,
    ));
  }

  // --- The remote over clean video -------------------------------------------

  /// Side by side over clean video: Left and Right move the highlight and the
  /// sound, Select makes the highlighted picture big. Every other press, and
  /// every press in big and small, is the host's as before (Left and Right
  /// keep their skips there). Key-ups and repeats of a key handled here are
  /// swallowed too, so a held arrow cannot start a scan behind the viewer's
  /// back.
  bool handleCleanKey(KeyEvent event) {
    if (!isUp || _layout != TwoPicturesLayout.sideBySide || _covered) {
      return false;
    }
    final key = event.logicalKey;
    if (key.isLeftKey || key.isRightKey) {
      if (event is KeyDownEvent) {
        unawaited(moveHighlight(
          key.isRightKey ? PictureSlot.small : PictureSlot.big,
        ));
      }
      return true;
    }
    if (key.isSelectKey) {
      if (event is KeyDownEvent) unawaited(makeHighlightedBig());
      return true;
    }
    return false;
  }

  // --- What the native side and the box say ----------------------------------

  void _onNativeEvent(SecondPictureEvent event) {
    if (!isUp) return;
    switch (event.kind) {
      case SecondPictureWire.firstFrame:
        _firstFrameShown = true;
        _firstFrameTimer?.cancel();
        _firstFrameTimer = null;
        mtvProbe('MTV-2PIC first frame route=${event.route ?? '-'} '
            'converted=$_converted pic=small');
        notifyListeners();
        final host = _host;
        final channel = _channel;
        if (host != null &&
            channel != null &&
            !_leaving &&
            !_converted &&
            !_reopenedConverted &&
            TwoPicturesPolicy.needsConversionAfterRoute(
              tier: tier,
              big: host.bigKind,
              route: event.route,
            )) {
          // An internet channel that turned out to be interlaced, next to an
          // antenna big picture on the A12: fetched again, converted.
          _reopenedConverted = true;
          mtvProbe('MTV-2PIC small decodes on the processor, converting '
              'channel=${channel.number ?? '-'} pic=small');
          unawaited(_open(channel, converted: true, via: 'route-check'));
        }
      case SecondPictureWire.failed:
        unawaited(_close(
          reason: 'failed:${event.reason ?? '-'}',
          message: TwoPicturesWords.smallStopped,
        ));
      case SecondPictureWire.closedByHost:
        unawaited(_close(
          reason: 'host:${event.reason ?? '-'}',
          message: TwoPicturesWords.closedToKeepSmooth,
        ));
      case SecondPictureWire.stalled:
        _onStalled(event);
    }
  }

  /// Every shed closes the small picture: a warning, heat, tvOS asking for
  /// less, and (2026-10-24) a [MemoryPressureSource.transient] shed, which
  /// [MemoryPressure.prepareForTransient] sends before a guide open or a
  /// film start ONLY when the box or the process measured short of what the
  /// transient needs. Closing the small picture then is accepted: it is the
  /// second decode the kernel would take next, and it leaves with its own
  /// line. A transient with room sends no shed and the small picture stays.
  void _onShed(MemoryShed shed) {
    if (!isUp) return;
    unawaited(_close(
      reason: 'shed:${shed.source.name}',
      message: TwoPicturesWords.closedToKeepSmooth,
    ));
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.paused &&
        state != AppLifecycleState.hidden &&
        state != AppLifecycleState.detached) {
      return;
    }
    // The stream is given back on the way out anyway (the lease releases
    // every hold that may be released in the background); the engine goes
    // with it rather than drawing a channel nobody holds.
    if (isUp) unawaited(_close(reason: 'background'));
  }

  // --- Defaults -------------------------------------------------------------

  /// The device profile the small picture asks with: this device's own (the
  /// codecs, containers and HLS the engine plays), never none. With no
  /// profile the server has nothing to build a transcode from, and a
  /// converted ask came back as a plain stream URL with no transcode (MP0
  /// grid harness, 2026-10-30). Converted: no direct play entries (the server
  /// must convert) and the small picture's bitrate as the profile's ceiling.
  @visibleForTesting
  static Map<String, dynamic>? smallPictureDeviceProfile(
    PlayerBackend? backend, {
    required bool converted,
  }) {
    if (backend == null) return null;
    final profile =
        backend.getDeviceProfile(useProgressiveTranscode: converted);
    if (converted) {
      profile['MaxStreamingBitrate'] = TwoPicturesPolicy.convertedMaxBitrate;
    }
    return profile;
  }

  static Future<StreamResolutionResult> _defaultOpenStream(
    SmallPictureChannel channel, {
    required bool converted,
  }) {
    final resolver = GetIt.instance<MediaStreamResolver>();
    final client = GetIt.instance<MediaServerClient>();
    final backend = GetIt.instance.isRegistered<PlayerBackend>()
        ? GetIt.instance<PlayerBackend>()
        : null;
    return resolver.resolve(
      AggregatedItem(
        id: channel.id,
        serverId: client.baseUrl,
        rawData: channel.rawData,
      ),
      deviceProfile: smallPictureDeviceProfile(backend, converted: converted),
      // Direct: the raw transport stream, which the engine decodes like the
      // big picture's. Converted: H.264 from the server, for this one
      // session, at a bitrate the small picture can use.
      maxStreamingBitrate:
          converted ? TwoPicturesPolicy.convertedMaxBitrate : null,
      enableDirectPlay: !converted,
      enableDirectStream: !converted,
      enableTranscoding: true,
    );
  }

  static Future<void> _defaultStopConversion(
    StreamResolutionResult resolution,
  ) async {
    if (!GetIt.instance.isRegistered<PlayerService>()) return;
    await GetIt.instance<PlayerService>().stopTranscoding(resolution);
  }

  /// The capacity sentence for a refused start: the report's own words (the
  /// "This home can watch or record 4 channels at the same time" wording),
  /// with what is using them when this app knows.
  static String _capacityLine(LiveStreamCapacityReport report) {
    if (report.kind == LiveStreamUnavailableKind.streamFailed) {
      return TwoPicturesWords.smallWouldNotStart;
    }
    final uses = report.inUseBy;
    if (uses.isEmpty) return report.detail;
    return '${report.detail} ${uses.join(', ')}.';
  }

  @override
  void dispose() {
    _disposed = true;
    _generation++;
    for (final session in _sessionFor.values) {
      unawaited(session.stop());
    }
    _sessionFor.clear();
    _stopWatch();
    _endPictureWatches();
    _highlightTimer?.cancel();
    _eventSub?.cancel();
    _shedSub?.cancel();
    if (_observing) {
      try {
        WidgetsBinding.instance.removeObserver(this);
      } catch (_) {}
    }
    super.dispose();
  }
}

/// A host attaches in its initState, which runs inside a build. Another
/// player still mounted under the new one (a programme taken over, waiting
/// to be revealed) and its drawer listen to these controllers from outside
/// the subtree being built: told at once, they would be marked for build
/// mid-frame ("setState() or markNeedsBuild() called during build"). Inside
/// a build they hear of it after the frame; anywhere else, at once.
void notifyAfterAnyBuild(
  VoidCallback notify,
  bool Function() disposed,
) {
  SchedulerBinding? binding;
  try {
    binding = SchedulerBinding.instance;
  } catch (_) {
    binding = null;
  }
  if (binding == null ||
      binding.schedulerPhase != SchedulerPhase.persistentCallbacks) {
    notify();
    return;
  }
  binding.addPostFrameCallback((_) {
    if (!disposed()) notify();
  });
}
