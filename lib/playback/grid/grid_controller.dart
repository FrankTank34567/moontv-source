/// The multi-picture grid, Phase 1: three and four live pictures (design
/// the server scripts the design notes section 11).
///
/// WHAT IT IS. The big picture (the host's own engine, with the rewind, the
/// bar and the captions) is tile 0; up to three more pictures, each its own
/// engine in the grid's one native view ([GridNative]), are tiles 1 to 3. It
/// grows out of "Two pictures": adding a third picture hands the small
/// picture's stream to the grid ([TwoPicturesController.handOverToGrid]), so
/// nothing is re-tuned. The layout follows the count (1 + 2 for three tiles,
/// 2 x 2 or 1 + 3 for four), the "+ Add a channel" tile counted.
///
/// THE RULES (the owner 12a, 2026-10-30; go 2026-10-31):
///  * A picture is admitted only when this box's own readings say it fits
///    (the adaptive cap, [GridPolicy.admit]): the lowest box reading of the
///    last minute, less what this kind of picture cost here before, must
///    leave the box floor. A panel's transient is the pre-panel check's own
///    business ([_fitPanel]): it turns silent pictures into cards before a
///    panel opens, and they come back by themselves when it closes.
///  * The sound follows the highlight after it rests three seconds, or at
///    once on "Hear this one". Select makes that picture the big one, with
///    the sound, and the others stay ([selectPicture], the owner 2026-11-22, the
///    one rule of every multi-picture mode); its menu's "Full screen" is that
///    picture alone, and the grid is remembered for 30 minutes ("Back to 4
///    pictures"). Exactly one
///    picture is audible: every other is muted before the heard one is
///    given its sound ([_applySound]), and the heard picture is heard where
///    it plays, never fetched again to be heard (2026-11-14).
///  * One big and two or three small: "Make this the big picture" swaps a
///    small picture's square with the big one's ([makeBig]); nothing is
///    tuned again, every picture keeps playing on its own engine and stream.
///  * Standard range while two or more pictures are up; the picture taken
///    full screen gets its own range back.
///  * A tuner stays free for a recording due within 30 minutes; a recording
///    that needs one takes the newest silent antenna picture first.
///  * Failures demote one step, live to a programme card, with one plain
///    line, never a dialog; the picture with sound is protected.
///
/// EVERY GRID PICTURE REPORTS A PLAY SESSION ([SecondaryLiveSessionReporter],
/// device id `<device>-grid-<n>`): the remote site's tuner watchdog reaps a tuner
/// nobody is reported watching after 5 minutes (Phase 0, Stage 0's two runs
/// ended at ~7 minutes that way). Every open goes through the resolver, so
/// the stream-open journal covers every grid picture (a killed app's streams
/// are closed at the next launch).
///
/// Every line starts `MTV-GRID` and names the picture (`pic=g2`); the
/// engine's own lines carry the same tag.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../data/services/age_scope_guide.dart';
import '../../data/services/antenna_tuner_use.dart';
import '../../data/services/live_stream_capacity_report.dart';
import '../../data/utils/age_scope.dart';
import '../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../util/box_memory_budget.dart';
import '../../util/idiom/glass_hardware.dart';
import '../../util/memory_pressure.dart';
import '../../util/mtv_probe.dart';
import '../../util/system_motion.dart';
import '../big_picture_room.dart';
import '../live_stream_lease.dart';
import '../secondary_live_session.dart';
import '../source_health.dart';
import '../tuner_requests.dart';
import '../two_pictures/two_pictures_controller.dart';
import '../two_pictures/two_pictures_policy.dart';
import 'grid_geometry.dart';
import 'grid_headroom.dart';
import 'grid_native.dart';
import 'grid_policy.dart';
import 'grid_programmes.dart';

enum GridSlotPhase {
  /// The stream is being fetched, or the engine has not drawn yet.
  opening,

  /// Drawing.
  live,

  /// A programme card: no stream, no engine; the channel, what is on and
  /// one line.
  card,
}

/// Why a picture is a card.
enum GridCardReason {
  /// It would not start, or stopped coming in. One quiet retry.
  notComingIn,

  /// The box ran short (the watch, a memory warning, a panel's transient).
  /// Comes back by itself, one at a time, with room.
  memory,

  /// Heat or tvOS asking for less. Comes back when that ends.
  constrained,

  /// A recording needed its tuner.
  recording,

  /// Every tuner was in use when it asked.
  busy,

  /// No first frame in [GridPolicy.firstFrameDeadline].
  wouldNotStart,
}

/// What is on a channel now, for its tile's line and its card.
@immutable
class GridProgramme {
  const GridProgramme({
    required this.title,
    this.end,
    this.start,
    this.matchup,
    this.channelName,
    this.imageUrl,
  });
  final String title;
  final DateTime? end;

  /// When it began, where known (the channel's `CurrentProgram` carries it;
  /// a listing was already chosen as on at the read).
  final DateTime? start;

  /// Whether the label is still true at [at]: start included, end excluded,
  /// the one rule (`programmeOnAt`). An unknown edge does not count against.
  bool isOnAt(DateTime at) =>
      (start == null || !at.isBefore(start!)) &&
      (end == null || at.isBefore(end!));

  /// A sporting event's two teams ("Cal Poly at Highland State"), when the
  /// listing names them (grid_programmes.dart).
  final String? matchup;

  /// The guide's own name for the channel, for a channel the app knows only
  /// by its id.
  final String? channelName;

  /// The programme's own picture, for its card.
  final String? imageUrl;

  /// What the label says: the matchup for a game, else the title.
  String get shown => matchup ?? title;

  /// From the channel's `CurrentProgram`, when the server sent one.
  static GridProgramme? ofChannel(SmallPictureChannel channel) {
    final current = channel.rawData['CurrentProgram'];
    if (current is! Map) return null;
    final title = current['Name']?.toString().trim() ?? '';
    if (title.isEmpty) return null;
    final end = DateTime.tryParse(current['EndDate']?.toString() ?? '');
    final start = DateTime.tryParse(current['StartDate']?.toString() ?? '');
    return GridProgramme(
      title: title,
      end: end?.toLocal(),
      start: start?.toLocal(),
    );
  }
}

/// One grid picture beside the big one.
/// The startup cushion a grid picture of [channel] asks the engine for: the
/// same value the full-screen live payload carries
/// (GuideChannel.liveStartupCushionSeconds: CALM! TV's 8 s, null for every
/// other channel). Round 10 (2026-10-31 grid run): a slot opened without it
/// took the engine's 3 x TARGETDURATION holdback and its 30 s gate timeout.
double? gridLiveStartupCushionSeconds(SmallPictureChannel channel) =>
    GuideChannel.fromRawItem(channel.rawData).liveStartupCushionSeconds;

class GridSlot {
  GridSlot._(this.id, this.channel, this.addedAt, this.kind, this.sequence);

  /// 1 to 3: the engine's tag (`g2`), the session's device id
  /// (`-grid-2`) and the log's `pic=g2`. Stable while the picture is up.
  final int id;
  SmallPictureChannel channel;
  final DateTime addedAt;

  /// The order it was added in this session.
  final int sequence;
  GridCostKind kind;
  GridSlotPhase phase = GridSlotPhase.opening;
  GridCardReason? cardReason;
  LiveStreamLeaseHandle? _handle;
  bool converted = false;
  bool firstFrame = false;
  String? route;
  DateTime? lastHeard;
  double _volume = 0;
  bool _nativeOpen = false;

  /// Its engine is the small picture's, taken over running at 2 -> 3
  /// ([GridNative.adoptSmallPicture]): the next [_openSlot] opens nothing.
  bool _adopted = false;
  DateTime? _openedAt;
  SecondaryLiveSession? _session;
  Timer? _deadline;
  Timer? _retry;
  bool _retried = false;
  bool _reconverted = false;
  int _generation = 0;

  /// Decoded on the box and its clock stopped ([GridWire.stalled]): frozen,
  /// and silent whatever its volume, until it is fetched again converted.
  bool _stalled = false;

  /// Held up, and the server says this channel's own source sends slower
  /// than it plays ([SourceHealth.isLimit]): the square shows the small
  /// "slow source" note, and nothing is fetched again or reopened for it,
  /// which would only throw away what the source has sent (the owner 2026-11-14).
  bool sourceSlow = false;

  /// The source path the server asks after (StreamResolutionResult.sourcePath).
  String? get sourcePath => _handle?.resolution.sourcePath;

  /// The picture count this one was admitted as (its own included), for the
  /// decoder-refusal rule.
  int _admittedAs = 0;

  /// The box's reading when it was admitted, for the cost measured after a
  /// deferred open ("Back to N pictures" places every picture before any
  /// opens).
  int? _admissionBox;

  bool get isCard => phase == GridSlotPhase.card;

  /// What the card names: the recording that has this picture's place.
  String? cardDetail;
  bool get holdsStream => _handle != null;
  bool get antenna => channel.kind == PictureSourceKind.antenna;

  @override
  String toString() => 'GridSlot(g$id ${channel.number ?? channel.id} '
      '${phase.name}${cardReason == null ? '' : ':${cardReason!.name}'})';
}

/// The control row under the grid (design 8: Down from the bottom row).
enum GridControlId { backToOne, layout, add }

@immutable
class GridControl {
  const GridControl(this.id, this.label);
  final GridControlId id;
  final String label;
}

/// What a guide opened from the grid is for.
enum _PickKind { add, change }

class _Pick {
  const _Pick(this.kind, [this.tile = 0]);
  final _PickKind kind;
  final int tile;
}

/// The grid as it was when a picture went full screen (decision 3).
@immutable
class GridMemory {
  const GridMemory({required this.channels, required this.at});

  /// Every picture's channel in tile order, the big one first.
  final List<SmallPictureChannel> channels;
  final DateTime at;
}

/// How the grid reads the tuners: what the server says is recording and who
/// else is watching an antenna channel ([AntennaTunerUse]).
typedef GridTunerReader = Future<AntennaTunerUse?> Function();

/// Asks the big picture to make room for a new grid picture of [needBytes]
/// that must leave [marginBytes] on the box (big_picture_room.dart); true
/// when it stepped down. [short] is the reading that found the box short.
typedef GridMakeRoom = Future<bool> Function({
  required int needBytes,
  required int marginBytes,
  MemoryReading? short,
});

Future<bool> _defaultMakeRoom({
  required int needBytes,
  required int marginBytes,
  MemoryReading? short,
}) async {
  final room = BigPictureRoom.instance;
  if (room == null) return false;
  return room.stepDownForRoom(
    who: 'grid',
    needBytes: needBytes,
    boxMarginBytes: marginBytes,
    before: short,
  );
}

class GridController extends ChangeNotifier with WidgetsBindingObserver {
  GridController({
    GridNative? native,
    LiveStreamLease Function()? lease,
    SmallPictureStreamOpener? openStream,
    Future<void> Function(StreamResolutionResult resolution)? stopConversion,
    SecondaryLiveSessionReporter Function(int slot)? sessions,
    TwoPicturesController Function()? twoPictures,
    String? Function()? model,
    Future<MemoryReading?> Function()? measure,
    Stream<MemoryShed>? sheds,
    bool Function()? hot,
    bool Function()? reducedResources,
    Future<void> Function()? shedEngines,
    GridHeadroom? headroom,
    GridTunerReader? tuners,
    GridProgramme? Function(SmallPictureChannel channel)? programmeOf,
    GridProgrammeFetcher? fetchProgrammes,
    int Function()? floorBytes,
    int Function()? admitFloorBytes,
    GridMakeRoom? makeRoom,
    DateTime Function()? now,
    bool Function()? reduceMotion,
    Future<SourceHealthReading> Function(String? sourcePath)? sourceHealth,
    Duration watchInterval = const Duration(seconds: 1),
    bool observeLifecycle = true,
  })  : _native = native ?? MethodChannelGridNative(),
        _sourceHealth = sourceHealth ?? SourceHealth.instance.forPath,
        _reduceMotion = reduceMotion ?? _systemReduceMotion,
        _lease = lease ?? (() => GetIt.instance<LiveStreamLease>()),
        _openStream = openStream ?? TwoPicturesController.defaultOpenStream,
        _stopConversion =
            stopConversion ?? TwoPicturesController.defaultStopConversion,
        _sessions = sessions ??
            ((slot) => ServerSecondaryLiveSessionReporter.gridPicture(slot)),
        _twoPictures = twoPictures ?? (() => TwoPicturesController.instance),
        _model = model ?? (() => GlassHardware.modelId),
        _measure = measure ?? MemoryPressure.instance.measure,
        _hot = hot ?? (() => MemoryPressure.instance.thermalHot),
        _reduced =
            reducedResources ?? (() => MemoryPressure.instance.reducedResources),
        _shedEngines = shedEngines ??
            (() => MemoryPressure.instance.shedEngines(reason: 'grid')),
        _now = now ?? DateTime.now,
        _tuners = tuners,
        _programmeOf = programmeOf ?? GridProgramme.ofChannel,
        _fetchProgrammes = fetchProgrammes ?? defaultGridProgrammes,
        _floor = floorBytes ??
            (() => BoxMemoryBudget.current.secondDecodeBoxMarginBytes),
        // A stand-in floor (a test) stands for both unless it says otherwise.
        _admitFloor = admitFloorBytes ??
            floorBytes ??
            (() => BoxMemoryBudget.current.secondDecodeWarningMarginBytes),
        _makeRoom = makeRoom ?? _defaultMakeRoom,
        _watchInterval = watchInterval {
    _headroom = headroom ?? GridHeadroom(now: _now);
    _eventSub = _native.events.listen(_onNativeEvent);
    _shedSub = (sheds ?? MemoryPressure.instance.sheds).listen(_onShed);
    if (observeLifecycle) {
      try {
        WidgetsBinding.instance.addObserver(this);
        _observing = true;
      } catch (_) {
        // No binding (a plain unit test).
      }
    }
  }

  /// The system's Reduce Motion, or false where there is no binding to ask
  /// (a plain unit test).
  static bool _systemReduceMotion() {
    try {
      return systemReduceMotionNow();
    } catch (_) {
      return false;
    }
  }

  static GridController? _instance;

  /// The app's one grid. Made by the first player host that attaches.
  static GridController get instance => _instance ??= GridController();

  /// The grid if a host has ever made one, without making it.
  static GridController? get maybeInstance => _instance;

  @visibleForTesting
  static set instance(GridController value) => _instance = value;

  @visibleForTesting
  static void debugReset() {
    _instance?.dispose();
    _instance = null;
  }

  final GridNative _native;
  final bool Function() _reduceMotion;
  final LiveStreamLease Function() _lease;
  final SmallPictureStreamOpener _openStream;
  final Future<void> Function(StreamResolutionResult) _stopConversion;
  final SecondaryLiveSessionReporter Function(int slot) _sessions;
  final TwoPicturesController Function() _twoPictures;
  final String? Function() _model;
  final Future<MemoryReading?> Function() _measure;
  final bool Function() _hot;
  final bool Function() _reduced;
  final Future<void> Function() _shedEngines;
  final DateTime Function() _now;

  /// The server's word on a picture's source (SourceHealth.forPath).
  final Future<SourceHealthReading> Function(String? sourcePath) _sourceHealth;

  /// Whether [slot]'s source is at its limit, asked of the server (cached
  /// there for 20 s). Never throws; an unknown answer is no limit.
  Future<bool> _sourceAtLimit(GridSlot slot) async {
    try {
      return SourceHealth.isLimit(await _sourceHealth(slot.sourcePath));
    } catch (_) {
      return false;
    }
  }

  /// [slot] is held up by its slow source: the note, and no refetch.
  void _holdForSlowSource(GridSlot slot, String why) {
    if (!slot.sourceSlow) {
      mtvProbe('MTV-GRID slow source: $why; the note, no refetch '
          'channel=${slot.channel.number ?? '-'} pic=g${slot.id}');
    }
    slot.sourceSlow = true;
    notifyListeners();
  }
  final GridTunerReader? _tuners;
  final GridProgramme? Function(SmallPictureChannel) _programmeOf;
  final GridProgrammeFetcher _fetchProgrammes;
  Map<String, GridProgramme> _programmes = const {};
  Timer? _programmeTimer;
  Timer? _programmeBoundary;
  final int Function() _floor;

  /// What the box must still have after a NEW grid picture is paid for: its
  /// warning line kept clear (BoxMemoryBudget.secondDecodeWarningMarginBytes,
  /// the owner 2026-11-15). [_floor] stays the watch's and the kept pictures'.
  final int Function() _admitFloor;
  final GridMakeRoom _makeRoom;
  final Duration _watchInterval;
  late final GridHeadroom _headroom;

  StreamSubscription<GridNativeEvent>? _eventSub;
  StreamSubscription<MemoryShed>? _shedSub;
  bool _observing = false;
  bool _disposed = false;

  TwoPicturesHost? _host;

  /// The antenna channels the host knows (id to the name the viewer knows),
  /// for the tuner rule's reading of the server. Set by the host.
  Map<String, String> Function()? antennaChannels;

  final List<GridSlot> _slots = <GridSlot>[];
  int _highlight = 0;

  /// The square of the layout the big picture (tile 0, the host's own
  /// engine) is drawn in: 0, the big square, unless "Make this the big
  /// picture" put a grid picture there ([makeBig]). The grid pictures fill
  /// the other squares in [_slots] order. Tiles are the pictures (0 the
  /// host's, n the n-th grid picture); squares are where they are drawn
  /// ([squareOf], [tileAtSquare]), and the arrows move through squares.
  int _hostSquare = 0;
  bool _highlightShown = true;

  /// The speaker badge on the heard picture: shown when the sound moves and
  /// on any press, faded after [GridPolicy.overlayShowsFor]; the slim edge
  /// round the heard picture never fades (the owner 2026-11-01).
  bool _soundBadgeShown = true;
  Timer? _soundBadgeTimer;
  int _badgeSoundId = 0;

  /// The slot id heard; 0 is the big picture.
  int _soundId = 0;
  bool _bigMuted = false;
  GridFourLayout _four = GridFourLayout.twoByTwo;
  bool _covered = false;
  _Pick? _pick;
  bool _controlRowOpen = false;
  int _controlIndex = 0;
  bool _menuOpen = false;
  GridMemory? _memory;
  Size? _screen;
  Map<int, Rect> _framesSent = const <int, Rect>{};

  /// The motion in flight on the native view ([GridNative.animateFrames]),
  /// for whoever must wait for it: [fullScreen]'s swap, a removed tile's
  /// close.
  Future<void> _transition = Future<void>.value();

  /// The grid is up but not yet shown: the big picture stays full screen,
  /// playing, until every tile has its first frame or
  /// [GridPolicy.transitionFirstFrameWait] has passed since the grid came
  /// up, then shrinks into its square as the tiles fade in (the owner 2026-11-01:
  /// never a black or empty square in the middle of a motion).
  bool _revealHold = false;
  DateTime? _revealBy;
  Timer? _frameWait;
  final Set<int> _refusedCounts = <int>{};

  /// The box's measured decode ceiling (GridPolicy.boxDecodeProof), for this
  /// run of the app; when the box began decoding that many itself, and when
  /// a box-decoded picture's clock last stopped.
  int _boxCeiling = GridPolicy.processorPicturesOnBox;
  DateTime? _boxAtCeilingSince;
  DateTime? _lastBoxStallAt;

  @visibleForTesting
  int get boxDecodeCeiling => _boxCeiling;

  /// One watch tick's evidence for the box's decode ceiling.
  void _noteBoxDecode(int? boxAvailable) {
    final n = _processorPictures();
    final now = _now();
    if (n < _boxCeiling) {
      _boxAtCeilingSince = null;
      return;
    }
    final since = _boxAtCeilingSince ??= now;
    final stall = _lastBoxStallAt;
    if (!GridPolicy.boxEarnsAnotherDecode(
      pictures: n,
      ceiling: _boxCeiling,
      smoothFor: now.difference(since),
      sinceLastStall: stall == null ? null : now.difference(stall),
      boxAvailableBytes: boxAvailable,
      floorBytes: _floor(),
    )) {
      return;
    }
    _boxCeiling++;
    _boxAtCeilingSince = null;
    mtvProbe('MTV-GRID box decodes $n pictures smoothly for '
        '${GridPolicy.boxDecodeProof.inMinutes} min: ceiling now $_boxCeiling');
  }

  /// A box-decoded picture's clock stopped: the ceiling back to what ran.
  void _noteBoxStall() {
    _lastBoxStallAt = _now();
    _boxAtCeilingSince = null;
    final down = (_processorPictures() - 1)
        .clamp(GridPolicy.processorPicturesOnBox, GridPolicy.tileMaximum);
    if (down < _boxCeiling) {
      mtvProbe('MTV-GRID a box-decoded clock stopped: ceiling $_boxCeiling -> '
          '$down');
      _boxCeiling = down;
    }
  }

  /// Channels that drew nothing fetched direct this session: fetched
  /// converted from the start from then on (2026-11-14). Replaces refusing a
  /// count, which one slow channel used to do for the whole session.
  final Set<String> _convertFirst = <String>{};
  bool _standardRange = false;

  /// The picture Select is taking full screen, from the press until the big
  /// picture has taken over its channel: its tile is the whole screen, the
  /// layer draws nothing else, and the big picture's frame is full screen
  /// underneath.
  GridSlot? _leaving;

  /// "Remove the big picture" (round 12): the grid picture taking its place.
  /// Out of [_slots] (the layout is the one without it), still drawing: its
  /// tile moves into the big picture's square, in the one motion that moves
  /// the others to theirs, and covers the big picture while that tunes to
  /// its channel underneath; it goes once the big picture draws. [_end] and
  /// [dispose] release it like any slot.
  GridSlot? _promoting;
  String? _lastBigId;
  bool _busy = false;
  Timer? _dwell;
  Timer? _watch;
  bool _watchBusy = false;
  Timer? _highlightTimer;
  DateTime? _lastShortAt;
  DateTime? _lastChangeAt;
  bool _shortLineShown = false;
  int _sequence = 0;

  /// One-shot timers (a cost or a panel measured later), cancelled when the
  /// grid ends or goes.
  final Set<Timer> _later = <Timer>{};

  void _after(Duration delay, void Function() body) {
    late final Timer timer;
    timer = Timer(delay, () {
      _later.remove(timer);
      body();
    });
    _later.add(timer);
  }

  void _cancelLater() {
    for (final t in _later) {
      t.cancel();
    }
    _later.clear();
  }

  // --- What the screens read ------------------------------------------------

  TwoPicturesHost? get host => _host;
  bool get isUp => _slots.isNotEmpty;
  List<GridSlot> get slots => List<GridSlot>.unmodifiable(_slots);

  /// Select took a picture: it is growing to, or holding, the whole screen
  /// while the big picture tunes to its channel underneath. The layer draws
  /// only the native view; no tiles, no layout in between.
  bool get leavingForFullScreen => _leaving != null;

  /// Up, but the big picture is still the whole screen: the tiles are
  /// waited for ([_revealHold]); the layer draws nothing of the grid yet.
  bool get revealing => _revealHold;

  /// Pictures on screen, the big one included (cards count: they hold a
  /// tile).
  int get pictureCount => 1 + _slots.length;

  /// Moving pictures (the big one included).
  int get liveCount => 1 + _slots.where((s) => !s.isCard).length;

  int get ceiling => GridPolicy.ceiling(_model());

  /// The layout follows the PICTURE count (the owner 2026-11-01: a third picture
  /// goes "straight to the 3-picture layout (1 + 2)"; until then the add
  /// tile counted as a tile, so three pictures drew as 2 x 2 with "+ Add a
  /// channel" in the fourth square and the 1 + 2 layout was never seen).
  GridLayout get layout => GridPolicy.layoutFor(pictureCount, _four);

  /// "+ Add a channel" takes a tile the pictures leave free in their own
  /// layout (two pictures: the third square of 1 + 2), never one that would
  /// change the layout. With it gone (three pictures) the control row's
  /// "Add a channel", the drawer and the guide's hold menu still add.
  bool get showAddTile =>
      isUp && pictureCount < ceiling && pictureCount < GridPolicy.capacityOf(layout);
  int get tileCount => pictureCount + (showAddTile ? 1 : 0);
  GridFourLayout get fourLayout => _four;
  int get highlight => _highlight;
  /// Whether the highlight's edge is drawn: not while something covers the
  /// grid, and not while the control row has the focus (one focus mark on
  /// screen at a time). It stays under a picture's own menu, which is about
  /// that picture.
  bool get highlightShown => _highlightShown && !_covered && !controlRowOpen;

  /// Whether the speaker badge is drawn on the heard picture (the edge round
  /// it is drawn regardless).
  bool get soundBadgeShown => _soundBadgeShown && !_covered;
  bool get isCovered => _covered;
  bool get controlRowOpen => _controlRowOpen && isUp;
  int get controlIndex => _controlIndex;
  bool get menuOpen => _menuOpen;
  bool get isPicking => _pick != null;

  /// The tile index of the "+ Add a channel" tile, or null.
  int? get addTileIndex => showAddTile ? pictureCount : null;

  /// The slot drawn at [tile], or null (the big picture, the add tile).
  GridSlot? slotAt(int tile) =>
      tile >= 1 && tile <= _slots.length ? _slots[tile - 1] : null;

  /// The tile the sound is on (0 is the big picture).
  int get soundTile {
    if (_soundId == 0) return 0;
    final i = _slots.indexWhere((s) => s.id == _soundId);
    return i < 0 ? 0 : i + 1;
  }

  /// Whether [tile] is the one being heard right now.
  bool isHeard(int tile) => !_covered && soundTile == tile;

  /// The channel at [tile] (the big picture's for 0).
  SmallPictureChannel? channelAt(int tile) => tile == 0
      // While a grid picture is promoted, its tile is the one in the big
      // picture's square: its name, not the channel being removed.
      ? (_promoting?.channel ?? _host?.bigChannel)
      : slotAt(tile)?.channel;

  GridProgramme? programmeAt(int tile) {
    final channel = channelAt(tile);
    if (channel == null) return null;
    // Only what is on now: a label whose programme has ended names the
    // channel until the read at the boundary lands, never the old title.
    final at = _now();
    final held = _programmes[channel.id];
    if (held != null && held.isOnAt(at)) return held;
    final server = _programmeOf(channel);
    return server != null && server.isOnAt(at) ? server : null;
  }

  /// The name [tile] is shown by: never a raw id ([GridNames.channelLabel]).
  String labelAt(int tile) {
    final channel = channelAt(tile);
    if (channel == null) return '';
    return GridNames.channelLabel(channel, programmeAt(tile));
  }

  /// Whether [tile]'s sound is actually coming out (2026-10-31, the owner: "its
  /// sound icon says it's the one playing, but no sound comes out"): the
  /// heard tile, drawing, given its volume, and not a picture decoded on the
  /// box whose clock has stopped ([GridWire.stalled]; it is being fetched
  /// again converted, and is audible once that draws).
  bool isAudible(int tile) {
    if (!isHeard(tile)) return false;
    if (tile == 0) return true;
    final slot = slotAt(tile);
    if (slot == null || slot.isCard || !slot.firstFrame) return false;
    if (slot._stalled) return false;
    return slot._volume > 0;
  }

  /// The square of the layout [tile] is drawn in (see [_hostSquare]). The
  /// add tile is always the last square.
  int squareOf(int tile) {
    final hs = _hostSquareNow;
    if (tile == 0) return hs;
    final k = tile - 1;
    return k < hs ? k : k + 1;
  }

  /// The tile drawn in [square] (the inverse of [squareOf]).
  int tileAtSquare(int square) {
    final hs = _hostSquareNow;
    if (square == hs) return 0;
    return square < hs ? square + 1 : square;
  }

  int get _hostSquareNow => _hostSquare.clamp(0, _slots.length);

  /// The tile in the big square: 0 unless [makeBig] moved a grid picture
  /// there.
  int get bigSquareTile => tileAtSquare(0);

  /// Whether "Make this the big picture" applies to [tile]: one big and two
  /// or three small, a moving picture (or the host's own, put back) that is
  /// not in the big square already, and nothing else moving the pictures.
  bool canMakeBig(int tile) {
    if (!isUp || _busy || _leaving != null || _promoting != null) return false;
    if (layout == GridLayout.twoByTwo) return false;
    if (tile < 0 || tile >= pictureCount || tile == addTileIndex) return false;
    if (squareOf(tile) == 0) return false;
    if (tile == 0) return true;
    final slot = slotAt(tile);
    return slot != null && !slot.isCard && slot._nativeOpen;
  }

  Future<void> _refreshProgrammes() async {
    final ids = <String>{
      if (_host?.bigChannel != null) _host!.bigChannel!.id,
      for (final s in _slots) s.channel.id,
    }.toList();
    if (ids.isEmpty) return;
    try {
      final got = await _fetchProgrammes(ids);
      if (_disposed) return;
      _programmes = got;
      notifyListeners();
      _armProgrammeBoundary();
    } catch (_) {
      // The labels keep what they had.
    }
  }

  /// One shot for the earliest end among the labels, so a label moves on at
  /// its programme's end (CALM! runs two to ten minute clips) and not at the
  /// next minute's read (what `nextProgrammeChange` does for the bar).
  void _armProgrammeBoundary() {
    _programmeBoundary?.cancel();
    _programmeBoundary = null;
    final now = _now();
    DateTime? next;
    for (final p in _programmes.values) {
      final end = p.end;
      if (end != null && end.isAfter(now) && (next == null || end.isBefore(next))) {
        next = end;
      }
    }
    if (next == null) return;
    _programmeBoundary = Timer(
      next.difference(now) + const Duration(milliseconds: 300),
      () {
        _programmeBoundary = null;
        if (_disposed) return;
        // Labels drop the ended title at once; the read names the next.
        notifyListeners();
        if (isUp) unawaited(_refreshProgrammes());
      },
    );
  }

  void _startProgrammeClock() {
    _programmeTimer?.cancel();
    unawaited(_refreshProgrammes());
    _programmeTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      if (isUp) unawaited(_refreshProgrammes());
    });
  }

  /// Whether the grid may be offered: a live host that can re-tune its big
  /// picture, on a box that draws more than one picture.
  bool get canOffer {
    final host = _host;
    return host != null &&
        host.canTuneBig &&
        host.bigChannel != null &&
        GridPolicy.offered(_model());
  }

  /// "Add a third picture" in the drawer: two pictures up, no grid yet.
  bool get canAddThird =>
      canOffer && !isUp && _twoPictures().isUp && ceiling >= 3;

  /// "Back to N pictures", while the grid is remembered.
  GridMemory? get remembered {
    final m = _memory;
    if (m == null) return null;
    if (_now().difference(m.at) > GridPolicy.rememberFor) return null;
    return m;
  }

  /// How many pictures "Back to N pictures" would really put up, or null
  /// when that is fewer than two (nothing to offer). A remembered channel
  /// the grid does not take as a picture (CALM! TV, [_isCalm]) comes back
  /// only when it was kept running for "Back" ([_parked]) or is the big
  /// picture now; otherwise "Back" would bring the rest without it
  /// (2026-11-15 A12 proof: CALM! big, KAAA's tile full screen as a card,
  /// "Back to 2 pictures" offered, then "CALM! TV can't be one of several
  /// pictures yet" and nothing came back).
  int? get backToCount {
    final m = remembered;
    if (m == null || isUp || !canOffer) return null;
    final n = _comingBack(m);
    return n >= 2 ? n : null;
  }

  int _comingBack(GridMemory m) => m.channels
      .where((c) =>
          _onScreen(c.id) ||
          !_isCalm(c) ||
          _parked.any((p) => p.channel.id == c.id))
      .length;

  /// The control row's buttons, in order.
  List<GridControl> get controls => [
        const GridControl(GridControlId.backToOne, GridWords.backToOne),
        if (tileCount >= 4)
          GridControl(
            GridControlId.layout,
            _four == GridFourLayout.twoByTwo
                ? GridWords.layoutOneBig
                : GridWords.layoutFourEqual,
          ),
        // Room for one more, whether or not a square is free for the add tile.
        if (pictureCount < ceiling)
          const GridControl(GridControlId.add, GridWords.addTile),
      ];

  /// The heading of a guide opened from the grid.
  String get pickHeading => _pick?.kind == _PickKind.change
      ? GridWords.pickToChange
      : GridWords.pickToAdd;

  /// The big picture's rect while the grid is up, for the host's frame.
  Rect? bigRect(Size screen) {
    // Leaving: the big picture is already the whole screen, under the tile
    // that is growing to cover it.
    if (!isUp || _leaving != null || _revealHold) return null;
    final rects = GridGeometry.tiles(screen, layout);
    final square = _promoting != null ? 0 : squareOf(0);
    return square < rects.length ? rects[square] : rects.first;
  }

  /// One line for the log and the test remote: `grid=up n=4 live=4
  /// layout=twoByTwo hl=1 sound=0 boxLowMB=569 panelMB=160 refused=[]
  /// [g1:N.1:live g2:1234:card:memory] backTo=-`.
  String describe() {
    final box = _headroom.lowestBox;
    final list = [
      for (final s in _slots)
        'g${s.id}:${s.channel.number ?? s.channel.id}:${s.phase.name}'
            '${s.cardReason == null ? '' : ':${s.cardReason!.name}'}'
            '${s.converted ? ':converted' : ''}',
    ];
    return 'grid=${isUp ? 'up' : 'down'} n=$pictureCount live=$liveCount '
        'layout=${isUp ? layout.name : '-'} hl=$_highlight sound=$soundTile '
        'covered=${_covered ? 1 : 0} boxLowMB=${box == null ? '-' : box >> 20} '
        'panelMB=${GridPolicy.panelFor(_model(), _headroom.panels) >> 20} '
        'refused=${_refusedCounts.toList()} [${list.join(' ')}] '
        'backTo=${backToCount ?? '-'}'
        '${_promoting == null ? '' : ' promoting=g${_promoting!.id}'}';
  }

  // --- Hosts ----------------------------------------------------------------

  void attachHost(TwoPicturesHost host) {
    if (identical(_host, host)) return;
    _host = host;
    _lastBigId = null;
    mtvProbe('MTV-GRID host attached host=${host.twoPicturesHostName} '
        'model=${_model() ?? '-'} ceiling=$ceiling');
    unawaited(_headroom.load(_model()));
    // A grid still up belongs to a host that is gone, whether it was replaced
    // or left while a picture was being added (then `previous` is null and
    // the pictures hold streams nobody draws).
    if (isUp) unawaited(_end(reason: 'host-replaced'));
    notifyAfterAnyBuild(notifyListeners, () => _disposed);
  }

  void detachHost(TwoPicturesHost host) {
    if (!identical(_host, host)) return;
    mtvProbe('MTV-GRID host detached up=$isUp');
    _pick = null;
    if (isUp) {
      unawaited(_end(reason: 'host-gone', remember: true));
    } else {
      unawaited(_releaseParked('host-gone'));
    }
    _host = null;
    notifyListeners();
  }

  /// The host's big picture is now [channelId]. A grid picture on the same
  /// channel closes (the big one shows it now). Its range needs nothing
  /// here: the engine's hold writes a new load's HDR as SDR while the grid
  /// is up ([GridNative.setStandardRange]).
  void noteBigChannel(String? channelId) {
    if (channelId == _lastBigId) return;
    _lastBigId = channelId;
    // Kept for "Back to N pictures" while the picture Select chose is the
    // big one; another channel there is a new choice, and the kept ones go
    // (they may hold the tuner it needs).
    if (_parked.isNotEmpty && !isUp && channelId != _parkedFor) {
      unawaited(_releaseParked('big-changed'));
    }
    if (!isUp || _busy) return;
    final same = _slots.where((s) => s.channel.id == channelId).toList();
    for (final s in same) {
      mtvProbe('MTV-GRID big took the channel=${s.channel.number ?? '-'} '
          'pic=g${s.id}');
      unawaited(_removeSlot(s, reason: 'big-took-channel'));
      _host?.showTwoPicturesMessage(GridWords.bigTookChannel);
    }
    unawaited(_reconvertIfNeeded('big-changed'));
  }

  /// Something covers the grid (the guide, a top-menu panel) or stopped
  /// covering it. Covered: every grid picture is silent, the highlight is
  /// hidden, and the panel's transient is measured.
  void setCovered(bool covered) {
    if (covered == _covered) return;
    _covered = covered;
    if (covered) {
      _controlRowOpen = false;
      _measurePanel();
      unawaited(_fitPanel());
    } else {
      unawaited(_restoreOne(GridCardReason.memory, panelOnly: true));
    }
    if (isUp) unawaited(_applySound());
    notifyListeners();
  }

  /// The layer's screen size, for the frames the native view is sent.
  void noteScreen(Size screen) {
    if (_screen == screen) return;
    _screen = screen;
    _pushFrames();
  }

  // --- Picking from the guide -------------------------------------------------

  /// "+ Add a channel", the control row's "Add a channel", or the drawer's
  /// "Add a third picture": the guide opens to pick.
  void beginAddPick() {
    final host = _host;
    if (host == null || !canOffer) return;
    if (pictureCount >= ceiling && isUp) {
      host.showTwoPicturesMessage(GridWords.ceiling(ceiling));
      return;
    }
    _pick = const _Pick(_PickKind.add);
    _controlRowOpen = false;
    mtvProbe('MTV-GRID pick begins kind=add n=$pictureCount');
    notifyListeners();
    host.openGuideToPickSmallPicture();
  }

  /// "Change channel" on [tile].
  void beginChangePick(int tile) {
    final host = _host;
    if (host == null) return;
    _pick = _Pick(_PickKind.change, tile);
    mtvProbe('MTV-GRID pick begins kind=change tile=$tile');
    notifyListeners();
    host.openGuideToPickSmallPicture();
  }

  /// The guide was asked for [channel]. True when the grid took it (the
  /// guide then closes instead of tuning). While the grid is up and nothing
  /// is being picked, Select in the guide changes the HIGHLIGHTED picture
  /// (decision 10); with the big picture highlighted the guide tunes it, as
  /// always (false).
  bool takePick(SmallPictureChannel channel) {
    final pick = _pick;
    _pick = null;
    if (pick == null) {
      if (!isUp) return false;
      final tile = _highlight;
      if (tile == 0) return false;
      if (tile == addTileIndex) {
        unawaited(addChannel(channel, via: 'guide'));
        return true;
      }
      unawaited(changeChannel(tile, channel));
      return true;
    }
    switch (pick.kind) {
      case _PickKind.add:
        unawaited(addChannel(channel, via: 'pick'));
        return true;
      case _PickKind.change:
        if (pick.tile == 0) {
          // The big picture's channel: the guide's own tune does it.
          notifyListeners();
          return false;
        }
        unawaited(changeChannel(pick.tile, channel));
        return true;
    }
  }

  /// The guide closed without a choice.
  void endPick() {
    if (_pick == null) return;
    _pick = null;
    mtvProbe('MTV-GRID pick ended without a choice');
    notifyListeners();
  }

  // --- Adding ------------------------------------------------------------------

  static bool _isCalm(SmallPictureChannel channel) {
    final tags = channel.rawData['Tags'];
    return tags is List &&
        tags.any((t) => t.toString().toLowerCase() == 'moontv:calm');
  }

  /// Puts [channel] in the grid as one more picture. Starts the grid from
  /// "Two pictures" (or from one picture, for "Back to N pictures"). False,
  /// with one line, when it will not.
  ///
  /// [debugIgnoreRoom]: DIAGNOSTIC ONLY (coordinator 2026-10-31, decision
  /// (a)): the test remote's `/pictures?add=..&force=1` admits the picture
  /// whatever the box's reading says, so a TV proof can run on a full box.
  /// Only the memory admission is skipped: the ceiling, the tuner rules, the
  /// memory watch (newest silent picture to a card under the floor) and the
  /// panel check all stay on. Passed by the test remote's /pictures handler alone
  /// (pinned by test/util/debug_pictures_gate_test.dart), which a release
  /// compiles away with the rest of the test remote.
  ///
  /// [openLater]: the picture is placed (admitted, its tile in the layout,
  /// "Starting") but not opened; it is appended here for the caller to open
  /// with the others ("Back to N pictures" places every picture first, so
  /// the layout is final before any stream is asked for).
  Future<bool> addChannel(
    SmallPictureChannel channel, {
    required String via,
    bool debugIgnoreRoom = false,
    List<GridSlot>? openLater,
  }) async {
    final host = _host;
    if (host == null || _disposed || !canOffer || _leaving != null) return false;
    // One add at a time: a second press while the first is taking over from
    // two pictures would start a second grid under it.
    if (_adding) {
      mtvProbe('MTV-GRID add ignored: one is in hand channel=${channel.number ?? '-'}');
      return false;
    }
    _adding = true;
    try {
      // A new grid is not the kept one: their slots and streams go first.
      if (via != 'back' && !isUp) await _releaseParked('new-grid');
      return await _addChannel(channel, via: via,
          debugIgnoreRoom: debugIgnoreRoom, openLater: openLater);
    } finally {
      _adding = false;
    }
  }

  bool _adding = false;

  Future<bool> _addChannel(
    SmallPictureChannel channel, {
    required String via,
    required bool debugIgnoreRoom,
    List<GridSlot>? openLater,
  }) async {
    final host = _host!;
    if (_onScreen(channel.id)) {
      host.showTwoPicturesMessage(GridWords.alreadyOnScreen);
      return false;
    }
    if (_isCalm(channel)) {
      mtvProbe('MTV-GRID refused channel=${channel.number ?? '-'} reason=calm');
      host.showTwoPicturesMessage(GridWords.calmNotATile);
      return false;
    }
    if (await _withheld(channel)) return false;
    final two = _twoPictures();
    final fromTwo = !isUp && two.isUp && two.smallChannel != null;
    final before = isUp ? pictureCount : (fromTwo ? 2 : 1);
    final kind = await _kindFor(channel, extra: 0);
    final admission =
        await _admission(pictures: before, kind: kind.$1, mayMakeRoom: true);
    final roomOnly = admission.verdict == GridAdmissionVerdict.noRoom;
    if (debugIgnoreRoom && roomOnly) {
      mtvProbe('MTV-GRID DEBUG admit despite the cap channel=${channel.number ?? '-'} '
          '${admission.describe()}');
    } else if (!admission.allowed) {
      mtvProbe('MTV-GRID refused channel=${channel.number ?? '-'} via=$via '
          '${admission.describe()}');
      host.showTwoPicturesMessage(GridPolicy.refusalLine(admission));
      return false;
    }
    if (channel.kind == PictureSourceKind.antenna &&
        !await _tunerAllows(channel)) {
      return false;
    }
    // The checks above wait on the server (the tuner read up to 3 s). A live
    // screen left meanwhile has detached: taking the small picture's stream
    // over now would hold it, and its tuner, with nothing to draw it and
    // nothing to end it (Fable review 2026-11-29, G-L11).
    if (_disposed || !identical(_host, host)) {
      mtvProbe('MTV-GRID add dropped: the live screen went channel=${channel.number ?? '-'}');
      return false;
    }
    mtvProbe('MTV-GRID admit channel=${channel.number ?? '-'} via=$via '
        'kind=${kind.$1.name} ${admission.describe()}');
    // From two pictures: the small picture becomes a grid picture on the
    // stream it already holds, and the new one is placed BESIDE it before
    // either opens, so the grid comes up once, in the 1 + 2 layout with
    // both tiles starting (TV 2026-11-01 07:26 local time: the grid came up with
    // the handed-over picture alone, 6.5 s after Add, then changed layout
    // as the new one was placed; the owner saw no third picture).
    GridSlot? first;
    LiveStreamLeaseHandle? firstHandle;
    if (!isUp && fromTwo) {
      // Round 12: the small picture's engine is taken over RUNNING, at the
      // place it is drawn (no re-open, no second reader of its stream, no
      // card); its tile moves from there into its square in the reveal's
      // one motion. Only when the native view cannot take it is the stream
      // opened again, under the reveal hold.
      final firstId = _freeSlotId();
      GridAdoption? adoption;
      final handover = await two.handOverToGrid(adoptEngine: (at) async {
        adoption = await _native.adoptSmallPicture(slot: firstId, frame: at);
        return adoption != null;
      });
      if (handover != null) {
        first = _newSlot(handover.channel,
            await _kindFor(handover.channel, extra: 0, converted: handover.converted),
            id: firstId);
        first.converted = handover.converted;
        first._handle = handover.handle;
        first._admittedAs = 2;
        firstHandle = handover.handle;
        final adopted = adoption;
        if (handover.engineAdopted && adopted != null) {
          first._adopted = true;
          first._nativeOpen = true;
          first._openedAt = _now();
          first.firstFrame = adopted.firstFrame;
          first.route = adopted.route;
          if (adopted.firstFrame) first.phase = GridSlotPhase.live;
          final at = handover.rect;
          if (at != null) _framesSent = <int, Rect>{..._framesSent, first.id: at};
          mtvProbe('MTV-GRID adopted the small picture\'s engine '
              'channel=${first.channel.number ?? '-'} drawing=${adopted.firstFrame ? 1 : 0} '
              'at=${at == null ? '-' : 'small'} pic=g${first.id}');
        } else if (adopted != null) {
          // Taken natively but not handed over after all: let it go.
          await _native.close(firstId);
        }
        _slots.add(first);
      } else if (adoption != null) {
        await _native.close(firstId);
      }
    }
    final wasUp = isUp && first == null;
    if (pictureCount >= ceiling) {
      host.showTwoPicturesMessage(GridWords.ceiling(ceiling));
      if (first != null) {
        // The grid is up with the handed-over picture alone, then.
        _start();
        unawaited(_openSlot(first, existing: firstHandle));
      }
      return false;
    }
    final kindNow = await _kindFor(channel, extra: 0);
    final slot = _newSlot(channel, kindNow);
    slot.converted = kindNow.$1 == GridCostKind.converted;
    slot._admittedAs = pictureCount + 1;
    _slots.add(slot);
    if (!wasUp) _start();
    _lastChangeAt = _now();
    _pushFrames();
    notifyListeners();
    unawaited(_refreshProgrammes());
    slot._admissionBox = _headroom.meanOver(const Duration(seconds: 10));
    if (openLater != null) {
      openLater.add(slot);
      if (first != null) await _openSlot(first, existing: firstHandle);
      return true;
    }
    await Future.wait([
      if (first != null) _openSlot(first, existing: firstHandle),
      _openSlot(slot, admissionBox: slot._admissionBox),
    ]);
    return true;
  }

  bool _onScreen(String channelId) =>
      _host?.bigChannel?.id == channelId ||
      _promoting?.channel.id == channelId ||
      _slots.any((s) => s.channel.id == channelId);

  Future<bool> _withheld(SmallPictureChannel channel) async {
    final ageScope = AgeScopeGuide.instance;
    if (!ageScope.applies) return false;
    final now = DateTime.now();
    await ageScope.ensureCovered(now, now.add(const Duration(hours: 4)));
    if (ageScope.pictureAt(channel.id, now, isCalm: _isCalm(channel)).withheld) {
      mtvProbe('MTV-GRID refused channel=${channel.number ?? '-'}: withheld '
          'for this profile');
      _host?.showTwoPicturesMessage(kWithheldProgrammeNotice);
      return true;
    }
    return false;
  }

  /// The lowest slot id no picture holds (a promoted one included).
  int _freeSlotId() {
    final used = {
      ..._slots.map((s) => s.id),
      ..._parked.map((s) => s.id),
      if (_promoting != null) _promoting!.id,
    };
    var id = 1;
    while (used.contains(id)) {
      id++;
    }
    return id;
  }

  GridSlot _newSlot(SmallPictureChannel channel, (GridCostKind, bool) kind,
      {int? id}) {
    final slot = GridSlot._(id ?? _freeSlotId(), channel, _now(), kind.$1, ++_sequence);
    slot.converted = kind.$2;
    return slot;
  }

  /// Pictures decoding on this box's processor now: the big one when it is
  /// an antenna channel, and every grid picture fetched as it comes that is
  /// an antenna channel or reported the processor route.
  int _processorPictures({GridSlot? except}) {
    final big = _host?.bigKind ?? PictureSourceKind.unknown;
    var n = decodesOnProcessor(big) && big != PictureSourceKind.unknown ? 1 : 0;
    for (final s in _slots) {
      if (identical(s, except) || s.isCard || s.converted) continue;
      if (s.antenna || s.route == 'software') n++;
    }
    return n;
  }

  /// The cost kind for [channel], and whether it is converted by the server.
  Future<(GridCostKind, bool)> _kindFor(
    SmallPictureChannel channel, {
    required int extra,
    bool? converted,
    GridSlot? except,
  }) async {
    if (_isCalm(channel)) return (GridCostKind.heavy, false);
    // A channel that drew nothing direct earlier this session goes
    // converted from the start.
    if (converted == null && _convertFirst.contains(channel.id)) {
      return (GridCostKind.converted, true);
    }
    if (channel.kind == PictureSourceKind.antenna) {
      final convert = converted ??
          GridPolicy.convertAntenna(
              processorPicturesNow: _processorPictures(except: except) + extra,
              ceiling: _boxCeiling);
      return convert
          ? (GridCostKind.converted, true)
          : (GridCostKind.antennaOnDevice, false);
    }
    return (GridCostKind.internet, converted ?? false);
  }

  /// [mayMakeRoom]: a picture the viewer is adding (not a card coming
  /// back by itself) may have the big picture step down to make room when
  /// the BOX alone is short (the owner 2026-11-15, big_picture_room.dart); the
  /// freed room is measured and the admission judged once more on it.
  Future<GridAdmission> _admission({
    required int pictures,
    required GridCostKind kind,
    bool mayMakeRoom = false,
  }) async {
    final host = _host;
    // A third decode (the guide's corner preview) is the first to go.
    host?.stopGuidePreview('grid-room');
    // A fresh reading joins the window, so A_box is never older than now.
    final reading = await _measure();
    final box = reading?.boxAvailableBytes;
    if (box != null) _headroom.addBoxReading(box);
    final admission = GridPolicy.admit(
      pictures: pictures,
      ceiling: ceiling,
      refusedCounts: _refusedCounts,
      boxLowestBytes: _headroom.lowestBox,
      costBytes: GridPolicy.costFor(kind, _costHistory(kind)),
      panelBytes: GridPolicy.panelFor(_model(), _headroom.panels),
      floorBytes: _admitFloor(),
      hot: _hot(),
      reducedResources: _reduced(),
      processAvailableBytes: reading?.availableBytes,
    );
    if (admission.verdict == GridAdmissionVerdict.noRoom) {
      // Every engine gives back what it can without stopping, then once
      // more with a fresh reading.
      try {
        await _shedEngines();
      } catch (_) {}
      final again = await _measure();
      final b2 = again?.boxAvailableBytes;
      if (b2 != null && b2 > (_headroom.lowestBox ?? 0)) {
        // The lowest of the minute still decides; a shed that helped shows
        // up as the minute rolls on.
        _headroom.addBoxReading(b2);
      }
      final cost = admission.costBytes;
      final process = again?.availableBytes ?? reading?.availableBytes;
      final boxIsWhy = (process == null ||
              process - cost >= GridPolicy.processFloorBytes) &&
          admission.boxLowestBytes != null;
      if (mayMakeRoom && boxIsWhy) {
        var stepped = false;
        try {
          stepped = await _makeRoom(
            needBytes: cost,
            marginBytes: admission.floorBytes,
            short: again ?? reading,
          );
        } catch (_) {}
        if (stepped) {
          final after = await _measure();
          final b3 = after?.boxAvailableBytes;
          if (b3 != null) _headroom.restartBoxWindow(b3);
          final judged = GridPolicy.admit(
            pictures: pictures,
            ceiling: ceiling,
            refusedCounts: _refusedCounts,
            boxLowestBytes: _headroom.lowestBox,
            costBytes: cost,
            panelBytes: admission.panelBytes,
            floorBytes: admission.floorBytes,
            hot: _hot(),
            reducedResources: _reduced(),
            processAvailableBytes: after?.availableBytes,
          );
          mtvProbe('MTV-GRID made room: the big picture stepped down '
              '${judged.describe()}');
          return judged;
        }
      }
    }
    return admission;
  }

  /// This box's measured costs for [kind], or the model's seed until it has
  /// one ([GridPolicy.seededCosts]).
  List<int> _costHistory(GridCostKind kind) {
    final live = _headroom.costs(kind);
    if (live.isNotEmpty) return live;
    return GridPolicy.seededCosts(_model())[kind] ?? const <int>[];
  }

  /// The tuner rule (design 6). Shows the line and returns false when an
  /// antenna channel may not take a tuner now.
  Future<bool> _tunerAllows(SmallPictureChannel channel) async {
    final lease = _lease();
    if (lease.snapshot.holdsChannel(channel.id)) return true;
    final reader = _tuners ?? _defaultTuners;
    AntennaTunerUse? use;
    try {
      use = await reader().timeout(const Duration(seconds: 3));
    } catch (_) {
      use = null;
    }
    if (use == null) return true; // The lease's own cap still applies.
    final recordingHere = use.recordings.any(
        (r) => r.raw['ChannelId']?.toString() == channel.id);
    final ownAntenna = _ownAntennaChannels(lease).length;
    final verdict = GridPolicy.tunerVerdict(
      sharesTuner: recordingHere,
      tunerCount: lease.maxTuners,
      recordingsNow: use.recordings.length,
      otherTelevisions: use.viewers.length,
      ownAntennaHolds: ownAntenna,
      recordingDueSoon: use.dueSoon.isNotEmpty,
      timersRead: use.timersRead,
    );
    mtvProbe('MTV-GRID tuners channel=${channel.number ?? '-'} '
        'verdict=${verdict.name} tuners=${lease.maxTuners} '
        'recording=${use.recordings.length} others=${use.viewers.length} '
        'own=$ownAntenna dueSoon=${use.dueSoon.length} '
        'timersRead=${use.timersRead}');
    switch (verdict) {
      case GridTunerVerdict.admit:
        return true;
      case GridTunerVerdict.reserve:
        _host?.showTwoPicturesMessage(GridWords.reserve);
        return false;
      case GridTunerVerdict.busy:
        _host?.showTwoPicturesMessage(LiveStreamCapacityReport.forFailure(
          error: LiveStreamCapacityException(
            snapshot: lease.snapshot,
            requestedChannelName: channel.label,
          ),
          snapshot: lease.snapshot,
          channelName: channel.label,
        ).detail);
        return false;
    }
  }

  /// The antenna channels this television holds a tuner for: the big
  /// picture's, the grid's, the small picture's while it is being handed
  /// over, and any other hold of the lease on a channel the host knows as an
  /// antenna channel (the guide's corner preview). A channel counts once.
  Set<String> _ownAntennaChannels(LiveStreamLease lease) {
    final ids = <String>{};
    final big = _host?.bigChannel;
    if (big != null && big.kind == PictureSourceKind.antenna) ids.add(big.id);
    for (final s in _slots) {
      if (s.antenna && s.holdsStream) ids.add(s.channel.id);
    }
    final two = _twoPictures();
    final small = two.smallChannel;
    if (two.isUp && small != null && small.kind == PictureSourceKind.antenna) {
      ids.add(small.id);
    }
    final known = antennaChannels?.call() ?? const <String, String>{};
    for (final hold in lease.snapshot.holds) {
      if (known.containsKey(hold.channelId)) ids.add(hold.channelId);
    }
    return ids;
  }

  Future<AntennaTunerUse?> _defaultTuners() async {
    if (!GetIt.instance.isRegistered<MediaServerClient>()) return null;
    final client = GetIt.instance<MediaServerClient>();
    final channels = antennaChannels?.call() ?? const <String, String>{};
    if (channels.isEmpty) return null;
    String? own;
    try {
      own = client.deviceInfo.id;
    } catch (_) {
      own = null;
    }
    return AntennaTunerUse.find(
      client: client,
      antennaChannels: channels,
      ownDeviceId: own,
      dueWithin: GridPolicy.recordingReserve,
    );
  }

  /// The grid begins: standard range, the watch.
  void _start() {
    if (!_standardRange) {
      _standardRange = true;
      unawaited(_native.setStandardRange(true));
    }
    _highlightShown = true;
    _armHighlightIdle();
    _badgeSoundId = _soundId;
    _showSoundBadge();
    _startWatch();
    _startProgrammeClock();
    // Shown once its pictures draw ([_pushFrames]): until then the big
    // picture stays the whole screen.
    _revealHold = true;
    _revealBy = _now().add(GridPolicy.transitionFirstFrameWait);
    _armFrameWait(GridPolicy.transitionFirstFrameWait);
    mtvProbe('MTV-GRID up n=$pictureCount layout=${layout.name}');
  }

  // --- Opening one picture -----------------------------------------------------

  Future<void> _openSlot(
    GridSlot slot, {
    LiveStreamLeaseHandle? existing,
    int? admissionBox,
  }) async {
    final host = _host;
    if (host == null) return;
    // The small picture's engine, already running in this tile: nothing is
    // opened, its stream (existing) is the one it reads.
    final adopted = slot._adopted && slot._nativeOpen && existing != null;
    slot._adopted = false;
    final generation = ++slot._generation;
    slot.cardReason = null;
    if (!adopted) {
      slot.phase = GridSlotPhase.opening;
      slot.firstFrame = false;
      slot.route = null;
    }
    host.stopGuidePreview('grid');
    notifyListeners();
    mtvProbe('MTV-GRID open channel=${slot.channel.number ?? '-'} '
        'route=${slot.converted ? 'converted' : 'direct'} kind=${slot.kind.name} '
        'n=$pictureCount${adopted ? ' adopted=1' : ''} pic=g${slot.id}');
    var handle = existing;
    if (handle == null) {
      final lease = _lease();
      // Read before the wait: a change of channel meanwhile may flip it.
      final askedConverted = slot.converted;
      try {
        handle = await lease.acquire(
          channelId: slot.channel.id,
          channelName: slot.channel.label,
          purpose: LiveStreamPurpose.gridPicture,
          open: () => _openStream(slot.channel, converted: slot.converted),
        );
      } catch (e) {
        if (!_current(slot, generation)) return;
        final report = LiveStreamCapacityReport.forFailure(
          error: e,
          snapshot: lease.snapshot,
          channelName: slot.channel.label,
        );
        mtvProbe('MTV-GRID stream refused kind=${report.kind.name} '
            'pic=g${slot.id}');
        if (await _cardForRecording(slot)) return;
        if (report.kind == LiveStreamUnavailableKind.streamFailed) {
          await _toCard(slot, GridCardReason.notComingIn, retry: true);
        } else {
          await _toCard(slot, GridCardReason.busy);
          final uses = report.inUseBy;
          host.showTwoPicturesMessage(
              uses.isEmpty ? report.detail : '${report.detail} ${uses.join(', ')}.');
        }
        return;
      }
      if (!_current(slot, generation)) {
        // Overtaken while the stream opened. A converted one is told to
        // stop first, as on every other way out ([_letGo]): the release
        // closes the stream, not the conversion feeding it.
        if (askedConverted) {
          try {
            await _stopConversion(handle.resolution)
                .timeout(_conversionStopTimeout);
          } catch (_) {}
        }
        await handle.release();
        return;
      }
    }
    slot._handle = handle;
    final resolution = handle.resolution;
    final opened = adopted ||
        await _native.open(
          slot: slot.id,
          url: resolution.streamUrl,
          headers: resolution.requestHeaders,
          volume: 0,
          liveStartupCushionSeconds: gridLiveStartupCushionSeconds(slot.channel),
        );
    if (!_current(slot, generation)) return;
    slot._volume = 0;
    if (!opened) {
      mtvProbe('MTV-GRID engine would not open pic=g${slot.id}');
      await _toCard(slot, GridCardReason.notComingIn, retry: true);
      return;
    }
    slot._nativeOpen = true;
    if (!adopted) slot._openedAt = _now();
    final sessions = _sessions(slot.id);
    slot._session = sessions.begin(
      channelId: slot.channel.id,
      channelNumber: slot.channel.number,
      resolution: resolution,
      muted: () => slot._volume <= 0,
    );
    slot._deadline?.cancel();
    slot._deadline = slot.firstFrame
        ? null
        : Timer(GridPolicy.firstFrameDeadline,
            () => _onNoFirstFrame(slot, generation));
    _scheduleCost(slot, generation, admissionBox);
    mtvProbe('MTV-GRID opening joined=${handle.joinedExistingStream} '
        'method=${resolution.playMethod.name} pic=g${slot.id}');
    _pushFrames();
    notifyListeners();
    await _applySound();
  }

  /// No first frame in [GridPolicy.firstFrameDeadline] for [slot] opened at
  /// [generation]: a slow source is waited on with its note, a direct picture
  /// is fetched again converted, a converted one becomes a card.
  Future<void> _onNoFirstFrame(GridSlot slot, int generation) async {
    if (!_current(slot, generation) || slot.firstFrame) return;
    // A source the server says is too slow is waited on with its note:
    // a converted refetch or a card would only start it over.
    if (await _sourceAtLimit(slot)) {
      if (!_current(slot, generation) || slot.firstFrame) return;
      _holdForSlowSource(slot, 'no first frame in '
          '${GridPolicy.firstFrameDeadline.inSeconds}s');
      slot._deadline = Timer(GridPolicy.firstFrameDeadline,
          () => _onNoFirstFrame(slot, generation));
      return;
    }
    if (!_current(slot, generation) || slot.firstFrame) return;
    final next = GridPolicy.onNoFirstFrame(
      antenna: slot.antenna,
      converted: slot.converted,
    );
    if (next == GridNoFirstFrame.fetchConverted) {
      // Fetched direct and nothing drawn (2026-10-31 23:29 local time, N.3 as
      // the third picture; 2026-11-14, 1234 as the fourth, no byte in
      // 15 s): the server converts it instead, and the channel is
      // converted from the start for the rest of the session.
      _convertFirst.add(slot.channel.id);
      mtvProbe('MTV-GRID no first frame in '
          '${GridPolicy.firstFrameDeadline.inSeconds}s direct: fetched '
          'again converted, and converted from the start this session '
          'channel=${slot.channel.number ?? '-'} pic=g${slot.id}');
      unawaited(_toConverted(slot));
      return;
    }
    // Converted and still nothing: this picture is a card. No count is
    // refused (2026-11-14: one slow channel locked the fourth picture out
    // for the session); the next picture added is tried on its own.
    mtvProbe('MTV-GRID no first frame in '
        '${GridPolicy.firstFrameDeadline.inSeconds}s converted: a card, '
        'picture ${slot._admittedAs} not refused '
        'channel=${slot.channel.number ?? '-'} pic=g${slot.id}');
    unawaited(_toCard(slot, GridCardReason.wouldNotStart));
    _host?.showTwoPicturesMessage(GridWords.wouldNotStart);
  }

  bool _current(GridSlot slot, int generation) =>
      !_disposed && slot._generation == generation && _slots.contains(slot);

  /// C_next's history: the box's drop [GridPolicy.costSettle] after this
  /// admission, only when nothing else was added or taken away meanwhile.
  void _scheduleCost(GridSlot slot, int generation, int? before) {
    if (before == null) return;
    final openedAt = _now();
    _after(GridPolicy.costSettle, () {
      if (!_current(slot, generation) || slot.isCard) return;
      final changed = _lastChangeAt;
      if (changed != null && changed.isAfter(openedAt)) return;
      final after = _headroom.meanOver(const Duration(seconds: 10));
      if (after == null) return;
      final cost = before - after;
      _headroom.recordCost(slot.kind, cost);
      mtvProbe('MTV-GRID cost kind=${slot.kind.name} '
          'beforeMB=${before >> 20} afterMB=${after >> 20} '
          'costMB=${cost >> 20} n=$pictureCount pic=g${slot.id}');
    });
  }

  /// An antenna picture that could not open, or stopped, while every tuner
  /// is taken and a recording is among them (2026-10-31 TV run: the
  /// recording took the tuner, and the card said "isn't coming in"): a card
  /// that says the TV is recording, and comes back when a tuner is free.
  Future<bool> _cardForRecording(GridSlot slot) async {
    if (!slot.antenna) return false;
    final generation = slot._generation;
    AntennaTunerUse? use;
    try {
      use = await (_tuners ?? _defaultTuners)().timeout(const Duration(seconds: 3));
    } catch (_) {
      use = null;
    }
    // The tile was changed or taken away while the tuners were read: the
    // answer is about the channel it had, and there is nothing to card.
    if (!_current(slot, generation)) return true;
    if (use == null || use.recordings.isEmpty) return false;
    final lease = _lease();
    final own = _ownAntennaChannels(lease)..remove(slot.channel.id);
    final verdict = GridPolicy.tunerVerdict(
      sharesTuner: false,
      tunerCount: lease.maxTuners,
      recordingsNow: use.recordings.length,
      otherTelevisions: use.viewers.length,
      ownAntennaHolds: own.length,
      recordingDueSoon: false,
    );
    if (verdict == GridTunerVerdict.admit) return false;
    final rec = use.recordings.last;
    slot.cardDetail = rec.nameShown ? rec.name : null;
    await _toCard(slot, GridCardReason.recording);
    return true;
  }

  /// Recording cards come back when a tuner is free (checked each minute).
  DateTime? _lastRecordingCheck;
  Future<void> _restoreRecordingCards() async {
    final cards = _slots
        .where((s) => s.isCard && s.cardReason == GridCardReason.recording)
        .toList();
    if (cards.isEmpty) return;
    final at = _now();
    final last = _lastRecordingCheck;
    if (last != null && at.difference(last) < const Duration(minutes: 1)) return;
    _lastRecordingCheck = at;
    final slot = cards.first;
    AntennaTunerUse? use;
    try {
      use = await (_tuners ?? _defaultTuners)().timeout(const Duration(seconds: 3));
    } catch (_) {
      return;
    }
    if (use == null) return;
    final lease = _lease();
    final verdict = GridPolicy.tunerVerdict(
      sharesTuner: false,
      tunerCount: lease.maxTuners,
      recordingsNow: use.recordings.length,
      otherTelevisions: use.viewers.length,
      ownAntennaHolds: _ownAntennaChannels(lease).length,
      recordingDueSoon: use.dueSoon.isNotEmpty,
      timersRead: use.timersRead,
    );
    if (verdict != GridTunerVerdict.admit) return;
    mtvProbe('MTV-GRID a tuner is free again pic=g${slot.id}');
    slot.cardDetail = null;
    await _openSlot(slot);
  }

  /// The slot's stream and engine go; it stays on screen as a card.
  Future<void> _toCard(
    GridSlot slot,
    GridCardReason reason, {
    bool retry = false,
  }) async {
    slot._generation++;
    await _letGo(slot);
    slot.phase = GridSlotPhase.card;
    slot.cardReason = reason;
    if (_soundId == slot.id) _soundId = 0;
    _lastChangeAt = _now();
    mtvProbe('MTV-GRID card reason=${reason.name} '
        'channel=${slot.channel.number ?? '-'} pic=g${slot.id}');
    if (retry && !slot._retried) {
      slot._retry?.cancel();
      slot._retry = Timer(GridPolicy.quietRetryAfter, () {
        slot._retry = null;
        if (!_slots.contains(slot) || !slot.isCard) return;
        if (slot.cardReason != GridCardReason.notComingIn) return;
        slot._retried = true;
        mtvProbe('MTV-GRID quiet retry pic=g${slot.id}');
        unawaited(_openSlot(slot));
      });
    }
    _pushFrames();
    notifyListeners();
    await _applySound();
  }

  /// A server conversion stop that has not answered in this long is left to
  /// the stream's close (the server ends the job with the stream); the
  /// release must not wait on it.
  static const Duration _conversionStopTimeout = Duration(seconds: 5);

  /// Stops the engine and lets the stream go (the session first, while the
  /// stream is still held, and a conversion stopped as well as let go).
  ///
  /// The release is the one thing here that must happen (a stream nobody
  /// closes holds a tuner until a watchdog reaps it, 2026-10-31 23:30 local time),
  /// so nothing before it can stop it: the handle leaves the slot before
  /// the first await (a second caller finds none), an engine or session
  /// that throws is logged and passed, a conversion stop is given
  /// [_conversionStopTimeout]. With [keepStream] the handle stays on the
  /// slot for a later call, or for [_end] if the grid ends first.
  Future<void> _letGo(GridSlot slot, {bool keepStream = false}) async {
    slot._deadline?.cancel();
    slot._deadline = null;
    slot._retry?.cancel();
    slot._retry = null;
    final handle = keepStream ? null : slot._handle;
    if (!keepStream) slot._handle = null;
    if (slot._nativeOpen) {
      slot._nativeOpen = false;
      slot.firstFrame = false;
      // Its square is forgotten (the native view forgets it too): a picture
      // opened again in it is shown by the next motion, once it draws.
      if (_framesSent.containsKey(slot.id)) {
        _framesSent = Map<int, Rect>.of(_framesSent)..remove(slot.id);
      }
      try {
        await _native.close(slot.id);
      } catch (e) {
        mtvProbe('MTV-GRID engine close failed ${e.runtimeType} pic=g${slot.id}');
      }
    }
    slot._volume = 0;
    slot._stalled = false;
    final session = slot._session;
    slot._session = null;
    if (session != null) {
      try {
        await session.stop();
      } catch (_) {}
    }
    if (handle == null) return;
    if (slot.converted) {
      try {
        await _stopConversion(handle.resolution).timeout(_conversionStopTimeout);
      } catch (_) {}
    }
    await handle.release();
  }

  /// The big picture takes [slot]'s running engine and stream as its own
  /// ([BigPictureAdoptingHost.adoptBig]; the owner 2026-11-14: "Can we have it
  /// stay connected to move and resize the pictures around smoothly
  /// without noticeable drop out and reconnect"). Only a picture that is
  /// drawing, on a host that can. While the host works the slot holds
  /// neither its stream nor its session, so a grid that ends meanwhile
  /// ([_end]) cannot let go of what the big picture is taking; whatever
  /// the answer, each is let go exactly once: by the big picture's stop
  /// when it was taken, else back on the slot (or released, when the grid
  /// has let the slot go meanwhile, [stillOurs] false).
  Future<BigAdoption> _adoptIntoBig(
    GridSlot slot, {
    required bool Function() stillOurs,
    bool keepBig = false,
  }) async {
    final host = _host;
    final handle = slot._handle;
    if (host is! BigPictureAdoptingHost ||
        handle == null ||
        handle.isReleased ||
        slot.isCard ||
        !slot._nativeOpen ||
        !slot.firstFrame) {
      return BigAdoption.declined;
    }
    final session = slot._session;
    slot._handle = null;
    slot._session = null;
    BigAdoption result;
    try {
      if (keepBig) {
        // Select, remembered: the big picture's own engine goes on, hidden,
        // in the square the chosen tile leaves (its native slot is free the
        // moment its engine is the big picture's), kept for "Back".
        final bigChannel = host?.bigChannel;
        final exchange = await (host as BigPictureAdoptingHost).exchangeBig(
          slot.channel,
          picture: RunningPicture.grid(slot.id),
          stream: handle,
          handBackTo: RunningPicture.grid(slot.id),
        );
        result = exchange.result;
        final back = exchange.handedBack;
        if (back != null) {
          await _keepHandedBack(back.channel, back.stream, id: slot.id);
        } else if (exchange.engineHandedBack) {
          mtvProbe('MTV-GRID the big picture came back without its stream '
              'channel=${bigChannel?.number ?? '-'} pic=g${slot.id}');
          try {
            await _native.close(slot.id);
          } catch (_) {}
        }
      } else {
        result = await (host as BigPictureAdoptingHost).adoptBig(
          slot.channel,
          picture: RunningPicture.grid(slot.id),
          stream: handle,
        );
      }
    } catch (e) {
      mtvProbe('MTV-GRID hand-over threw ${e.runtimeType} pic=g${slot.id}');
      result = BigAdoption.notTuned;
    }
    mtvProbe('MTV-GRID hand-over to the big picture ${result.name} '
        'channel=${slot.channel.number ?? '-'} pic=g${slot.id}');
    if (result == BigAdoption.adopted) {
      // The engine is the big picture's (the native grid let it go without
      // stopping it) and so is the stream; the session ends with the
      // stream living on, or the server would stop its conversion.
      slot._deadline?.cancel();
      slot._deadline = null;
      slot._retry?.cancel();
      slot._retry = null;
      slot._nativeOpen = false;
      slot.firstFrame = false;
      slot._volume = 0;
      slot._stalled = false;
      if (_framesSent.containsKey(slot.id)) {
        _framesSent = Map<int, Rect>.of(_framesSent)..remove(slot.id);
      }
      if (session != null) {
        unawaited(session.stop(streamLivesOn: true).catchError((_) {}));
      }
      // The big picture's engine is this one now, at the volume it had as a
      // tile; the big picture's level is not known any more, so the next
      // sound pass (or [_end]) gives it the level it should have.
      _bigMuted = true;
      return result;
    }
    if (stillOurs()) {
      slot._handle = handle;
      slot._session = session;
    } else {
      // The grid let the slot go meanwhile, without these.
      if (session != null) {
        try {
          await session.stop();
        } catch (_) {}
      }
      if (slot.converted) {
        try {
          await _stopConversion(handle.resolution)
              .timeout(_conversionStopTimeout);
        } catch (_) {}
      }
      await handle.release();
    }
    return result;
  }

  Future<void> _removeSlot(GridSlot slot, {required String reason}) async {
    if (!_slots.contains(slot)) return;
    slot._retry?.cancel();
    slot._generation++;
    final index = _slots.indexOf(slot) + 1;
    final wasBigSquare = squareOf(index) == 0;
    _slots.remove(slot);
    // The picture in the big square went: the big picture goes back to it.
    if (wasBigSquare) _hostSquare = 0;
    _lastChangeAt = _now();
    if (_soundId == slot.id) _soundId = 0;
    mtvProbe('MTV-GRID remove reason=$reason '
        'channel=${slot.channel.number ?? '-'} pic=g${slot.id}');
    if (_highlight >= index && _highlight > 0) _highlight--;
    _clampHighlight();
    if (_slots.isEmpty) {
      await _letGo(slot);
      await _end(reason: 'last-removed');
      return;
    }
    // The removed tile, no longer named, fades out while the others move to
    // their new squares; its engine and stream go once that motion is done
    // (its handle stays on the slot until then, so a grid that ends
    // meanwhile cannot find it in the list: [_letGo] here still runs).
    _pushFrames();
    notifyListeners();
    await _transition;
    await _letGo(slot);
    await _applySound();
  }

  /// A picture that turned out to decode on the processor (an interlaced
  /// internet channel), or a big picture that became an antenna channel,
  /// taking the box past [GridPolicy.processorPicturesOnBox]: the newest
  /// such grid picture is fetched again, converted. Once per picture.
  Future<void> _reconvertIfNeeded(String why) async {
    if (_processorPictures() <= _boxCeiling) return;
    final candidates = _slots
        .where((s) =>
            !s.isCard &&
            !s.converted &&
            !s._reconverted &&
            (s.antenna || s.route == 'software'))
        .toList()
      ..sort((a, b) => b.addedAt.compareTo(a.addedAt));
    if (candidates.isEmpty) return;
    final slot = candidates.first;
    slot._reconverted = true;
    mtvProbe('MTV-GRID converting reason=$why '
        'channel=${slot.channel.number ?? '-'} pic=g${slot.id}');
    await _letGo(slot);
    slot.converted = true;
    slot.kind = GridCostKind.converted;
    await _openSlot(slot);
  }

  // --- Changing, removing, full screen ------------------------------------------

  /// "Change channel" (or the guide's Select) for [tile].
  Future<void> changeChannel(int tile, SmallPictureChannel channel) async {
    final host = _host;
    if (host == null) return;
    if (tile == 0) {
      await host.tuneBig(channel);
      return;
    }
    final slot = slotAt(tile);
    if (slot == null) return;
    if (slot.channel.id == channel.id) {
      if (slot.isCard) {
        slot._retried = false;
        await _openSlot(slot);
      }
      return;
    }
    if (_onScreen(channel.id)) {
      host.showTwoPicturesMessage(GridWords.alreadyOnScreen);
      return;
    }
    if (_isCalm(channel)) {
      host.showTwoPicturesMessage(GridWords.calmNotATile);
      return;
    }
    if (await _withheld(channel)) return;
    if (channel.kind == PictureSourceKind.antenna &&
        !await _tunerAllows(channel)) {
      return;
    }
    mtvProbe('MTV-GRID change channel=${slot.channel.number ?? '-'} -> '
        '${channel.number ?? '-'} pic=g${slot.id}');
    slot._retry?.cancel();
    slot._retried = false;
    slot._reconverted = false;
    await _letGo(slot);
    final kind = await _kindFor(channel, extra: 0, except: slot);
    slot.channel = channel;
    slot.kind = kind.$1;
    slot.converted = kind.$2;
    _lastChangeAt = _now();
    unawaited(_refreshProgrammes());
    await _openSlot(slot);
  }

  /// "Make this the big picture" (the owner 2026-11-14: "on the one big three
  /// small view and one big two small, there's no way to switch the big
  /// picture"): [tile]'s picture and the one in the big square change
  /// squares, in one motion, and nothing else moves. Nothing is tuned or
  /// fetched again: every picture goes on playing on its own engine and
  /// stream, the big picture (the host's, with the rewind) included, in a
  /// small square now. The highlight goes with the chosen picture; the
  /// sound stays with the picture it is on and follows the highlight by the
  /// usual rule (at once if it was already there, else after the three
  /// seconds' rest). Select on the big picture in its small square is still
  /// that picture full screen; on the picture now in the big square, that
  /// one. The squares go back to the usual order when the grid ends, when
  /// the picture in the big square goes, and when the big picture's own
  /// channel is replaced by a grid picture ([remove] on it).
  Future<void> makeBig(int tile) async {
    if (!canMakeBig(tile)) return;
    final chosen = _idAt(tile)!;
    final highlighted = _idAt(_highlight);
    final from = squareOf(tile);
    final count = pictureCount;
    // The pictures by square (null is the big picture), the two exchanged.
    final bySquare = <GridSlot?>[
      for (var square = 0; square < count; square++) slotAt(tileAtSquare(square)),
    ];
    final moving = bySquare[from];
    bySquare[from] = bySquare[0];
    bySquare[0] = moving;
    _hostSquare = bySquare.indexOf(null);
    _slots
      ..clear()
      ..addAll(bySquare.whereType<GridSlot>());
    _highlight = _tileOf(chosen) ?? 0;
    mtvProbe('MTV-GRID make big tile=$tile from=$from '
        'channel=${channelAt(_highlight)?.number ?? '-'} '
        'pic=${chosen == 0 ? 'big' : 'g$chosen'} bigAt=$_hostSquareNow '
        'sound=${_soundId == 0 ? 'big' : 'g$_soundId'}');
    // The rest clock was the chosen picture's already (it rested there to
    // open the menu); only a highlight that was elsewhere starts it now.
    if (highlighted != chosen) _armDwell();
    noteRemoteActivity();
    _pushFrames();
    notifyListeners();
    await _transition;
  }

  /// SELECT ON A PICTURE (the owner, 2026-11-22, one rule for every multi-picture
  /// mode, design drift review M1): it becomes the big one, with the sound,
  /// and every other picture stays. In two by two, which has no big square,
  /// the grid goes to one big and three small with this one big. Already big:
  /// it is given the sound if it did not have it, and nothing moves. Full
  /// screen and closing are in the picture's menu (a hold).
  ///
  /// False when it cannot be the big one (a card, a picture still starting,
  /// the add tile, or the pictures already moving): the remote then opens
  /// the picture's menu, the one place that offers what can be done.
  /// Whether Select on [tile] makes it the big one ([selectPicture]): a
  /// moving picture, or the host's own, not the add tile, with nothing else
  /// moving the pictures, and not already big (in two by two every picture
  /// can be). The menu's "Make this the big picture" row follows this.
  bool canSelectBig(int tile) {
    if (!isUp || _busy || _leaving != null || _promoting != null) return false;
    if (tile < 0 || tile >= pictureCount || tile == addTileIndex) return false;
    if (tile != 0) {
      final slot = slotAt(tile);
      if (slot == null || slot.isCard || !slot._nativeOpen) return false;
    }
    return layout == GridLayout.twoByTwo || squareOf(tile) != 0;
  }

  Future<bool> selectPicture(int tile) async {
    if (!isUp || _busy || _leaving != null || _promoting != null) return false;
    if (tile < 0 || tile >= pictureCount || tile == addTileIndex) return false;
    if (tile != 0) {
      final slot = slotAt(tile);
      if (slot == null || slot.isCard || !slot._nativeOpen) return false;
    }
    final chosen = _idAt(tile);
    mtvProbe('MTV-GRID select tile=$tile layout=${layout.name} '
        'square=${squareOf(tile)}');
    if (layout == GridLayout.twoByTwo) {
      setFourLayout(GridFourLayout.onePlusThree);
    }
    if (canMakeBig(tile)) await makeBig(tile);
    if (_disposed || !isUp) return true;
    final now = chosen == null ? null : _tileOf(chosen);
    if (now != null) await hear(now);
    return true;
  }

  /// "Remove this picture". The big picture cannot leave (it is the host's
  /// own); removing it makes the most recently heard grid picture the big
  /// one instead.
  Future<void> remove(int tile) async {
    final host = _host;
    if (host == null || !isUp) return;
    if (tile != 0) {
      final slot = slotAt(tile);
      if (slot != null) await _removeSlot(slot, reason: 'viewer');
      return;
    }
    final candidates = [..._slots]..sort((a, b) {
        if (a.isCard != b.isCard) return a.isCard ? 1 : -1;
        final x = a.lastHeard, y = b.lastHeard;
        if (x != null && y != null) return y.compareTo(x);
        if (x != null) return -1;
        if (y != null) return 1;
        return a.addedAt.compareTo(b.addedAt);
      });
    final promote = candidates.first;
    await _promote(promote, reason: 'remove-big');
  }

  /// [slot]'s channel becomes the big picture and its tile goes ("Remove the
  /// big picture"). ONE MOTION (round 12, every layout change smooth): its
  /// tile, still drawing on its own engine and stream, moves into the big
  /// picture's square of the layout without it while the others move to
  /// theirs, and covers the big picture, which then tunes to the channel
  /// underneath; the tile goes once the big picture has drawn (or
  /// [GridPolicy.fullScreenSwapTimeout] has passed), so the channel never
  /// leaves the screen. The last grid picture grows to the whole screen
  /// instead, as Select does ([fullScreen], nothing remembered). Before
  /// round 12 the tile's engine was closed first, the square went black and
  /// the big picture loaded the channel in view.
  ///
  /// Its stream is held, set aside in the lease, until the big picture has
  /// tuned: the server shares the tuner with the big picture's own stream
  /// (same live stream id, a second consumer), and the tile's consumer is
  /// closed by this method once, after the motion and the draw, or by [_end]
  /// if the grid ends first ([_promoting] is released there), or kept with
  /// the tile, back in the grid, if the big picture would not tune. Until
  /// 2026-11-01 the stream was kept so the big picture would "join" it,
  /// which the lease took as one consumer for two: the close that never
  /// went out at 23:30:39 local time on 10-31 (channel N.5, reaped 23:40).
  Future<bool> _promote(GridSlot slot, {required String reason}) async {
    final host = _host;
    if (host == null || _promoting != null || _leaving != null) return false;
    if (_slots.length == 1 && identical(_slots.first, slot) && !slot.isCard &&
        slot._nativeOpen && _screen != null) {
      mtvProbe('MTV-GRID promote reason=$reason last=1 '
          'channel=${slot.channel.number ?? '-'} pic=g${slot.id}');
      await fullScreen(1, remember: false);
      return host.bigChannel?.id == slot.channel.id;
    }
    _busy = true;
    try {
      final index = _slots.indexOf(slot);
      final heard = _soundId == slot.id;
      // Shown and drawing: it moves; a card or a picture not yet drawing
      // goes now, and the big picture loads the channel itself.
      final moves = slot._nativeOpen && slot.firstFrame &&
          _framesSent.containsKey(slot.id) && _screen != null;
      mtvProbe('MTV-GRID promote reason=$reason moves=${moves ? 1 : 0} '
          'channel=${slot.channel.number ?? '-'} pic=g${slot.id}');
      _slots.remove(slot);
      _promoting = slot;
      // The promoted picture takes the big square, wherever the big picture
      // was drawn.
      _hostSquare = 0;
      slot._generation++;
      slot._deadline?.cancel();
      slot._deadline = null;
      slot._retry?.cancel();
      slot._retry = null;
      if (!moves) await _letGo(slot, keepStream: true);
      slot._handle?.standAside();
      _highlight = 0;
      _clampHighlight();
      _lastChangeAt = _now();
      // The one motion: the promoted tile to the big square, the others to
      // theirs, the big picture's frame (Flutter's) to the big square under
      // the tile.
      _pushFrames();
      notifyListeners();
      await _transition;
      // Stay connected (the owner 2026-11-14): the big picture takes the tile's
      // running engine and stream, under the tile that now covers it, and
      // nothing is tuned. Anything else is today's tune and swap.
      final adoption = moves
          ? await _adoptIntoBig(slot, stillOurs: () => identical(_promoting, slot))
          : BigAdoption.declined;
      if (adoption == BigAdoption.adopted) {
        _lastBigId = host.bigChannel?.id;
        if (identical(_promoting, slot)) _promoting = null;
        slot._generation++;
        mtvProbe('MTV-GRID promote done adopted=1 pic=g${slot.id}');
        if (heard || _soundId == slot.id) _soundId = 0;
        _clampHighlight();
        if (_slots.isEmpty) {
          await _end(reason: 'promoted-last');
          return true;
        }
        _pushFrames();
        notifyListeners();
        await _applySound();
        return true;
      }
      if (!identical(_promoting, slot)) {
        // The grid ended under the hand-over and let the rest go ([_end]).
        return adoption == BigAdoption.tuned;
      }
      bool tuned;
      if (adoption == BigAdoption.tuned || adoption == BigAdoption.notTuned) {
        tuned = adoption == BigAdoption.tuned;
      } else {
        try {
          tuned = await host.tuneBig(slot.channel);
        } catch (_) {
          tuned = false;
        }
      }
      _lastBigId = host.bigChannel?.id;
      if (tuned && moves && host is BigPictureDrawnHost) {
        final drawn = await (host as BigPictureDrawnHost)
            .bigPictureDrawn(timeout: GridPolicy.fullScreenSwapTimeout);
        mtvProbe('MTV-GRID promote big drawn=$drawn pic=g${slot.id}');
      }
      if (!identical(_promoting, slot)) {
        // The grid ended meanwhile and let it go ([_end]).
        return tuned;
      }
      _promoting = null;
      if (!tuned) {
        mtvProbe('MTV-GRID promote: the big picture would not tune '
            'pic=g${slot.id}');
        host.showTwoPicturesMessage(GridWords.notComingIn);
        // Back where it was, on whatever it still holds.
        _slots.insert(index.clamp(0, _slots.length), slot);
        final handle = slot._handle;
        if (!slot._nativeOpen && handle != null) {
          await _openSlot(slot, existing: handle);
        } else {
          _pushFrames();
          notifyListeners();
        }
        return false;
      }
      slot._generation++;
      // The big picture has the channel on its own consumer: the tile goes,
      // its stream released once.
      await _letGo(slot);
      mtvProbe('MTV-GRID promote done pic=g${slot.id}');
      if (heard || _soundId == slot.id) _soundId = 0;
      _clampHighlight();
      if (_slots.isEmpty) {
        await _end(reason: 'promoted-last');
        return true;
      }
      _pushFrames();
      notifyListeners();
      await _applySound();
      return true;
    } finally {
      _busy = false;
    }
  }

  /// Select: [tile] full screen, with sound, as the big picture with its
  /// rewind. The others stop (tuners and data back) and the grid is
  /// remembered for [GridPolicy.rememberFor].
  ///
  /// Order of operations (the owner 2026-10-31: "it seemingly crashes to 3 picture
  /// mode, then stays for a while before loading the picture I clicked
  /// on"): the chosen picture's tile grows to the whole screen on its
  /// running engine and stream at once, the other tiles are hidden in the
  /// same frame and torn down behind it, and only then does the big picture
  /// tune to the channel underneath; the tile is closed when the big picture
  /// draws. Nothing is reloaded in view, and no layout with fewer tiles is
  /// ever shown. Before this, the others were closed one by one with each
  /// server close awaited (the slot list shrank, so the layer drew the
  /// one-plus-two layout), the chosen engine was closed BEFORE the big
  /// picture was asked to tune, and the big picture then loaded the channel
  /// from nothing.
  ///
  /// The big picture takes its own stream of the channel (the host's tune
  /// resolves and adopts a fresh one): the grown tile's stream is set aside
  /// in the lease first ([LiveStreamLeaseHandle.standAside]), so the
  /// adoption does not close it as stale while the tile is still drawing
  /// from it. The quality step from a converted tile to the direct big
  /// picture happens at the swap, under a drawn frame.
  ///
  /// What is released when (the tile's stream is one consumer the server
  /// counts, the big picture's another, even when the server gives both
  /// one live stream id; each is closed exactly once, by the lease):
  ///  - the other tiles: their engines, sessions and streams go together
  ///    behind the grown tile, as soon as it starts growing;
  ///  - the chosen tile: its stream is released once the big picture has
  ///    drawn the channel (or [GridPolicy.fullScreenSwapTimeout] has
  ///    passed), never earlier, and its conversion is stopped first;
  ///  - the big picture would not tune (false, or threw): the tile keeps its
  ///    stream and stays in the grid, alone; the stream goes with the tile,
  ///    whenever that is;
  ///  - the grid ends under this method for any other reason (Back or Menu
  ///    leaving Live TV, Home, the app backgrounded, the host replaced or
  ///    disposed): [_end] finds the chosen slot still in [_slots], with its
  ///    handle, and releases it; this method then finds no handle and
  ///    releases nothing twice. The slot's generation is bumped at the
  ///    start, so an open still in flight for it releases its own handle on
  ///    arrival and a first-frame deadline or quiet retry cannot act on it.
  ///
  /// [remember] false: no "Back to N pictures" afterwards (the last grid
  /// picture taking the big one's place when that is removed: what was
  /// removed does not come back).
  Future<void> fullScreen(int tile, {bool remember = true}) async {
    final host = _host;
    if (host == null || !isUp || _leaving != null) return;
    final startedAt = _now();
    String elapsed() => 't+${_now().difference(startedAt).inMilliseconds}ms';
    final channels = <SmallPictureChannel>[
      if (host.bigChannel != null) host.bigChannel!,
      for (final s in _slots) s.channel,
    ];
    if (remember) _memory = GridMemory(channels: channels, at: _now());
    final slot = slotAt(tile);
    mtvProbe('MTV-GRID full screen tile=$tile '
        'channel=${channelAt(tile)?.number ?? '-'} remembered=${channels.length}');
    if (slot == null) {
      // The big picture is already the whole screen underneath: the others
      // are kept for "Back" when there is room, as below.
      final others = [..._slots];
      for (final other in others) {
        _slots.remove(other);
        other._retry?.cancel();
        other._generation++;
      }
      await _parkOrLetGo(others,
          keep: remember, forChannel: host.bigChannel?.id ?? '');
      await _end(reason: 'full-screen-big', remember: false, keepParked: true);
      return;
    }
    _busy = true;
    _leaving = slot;
    // Nothing begun for this slot before now may act on it again: an open
    // still in flight releases its handle on arrival ([_current]), and no
    // first-frame deadline or quiet retry closes or reopens its stream
    // under the swap.
    slot._generation++;
    slot._deadline?.cancel();
    slot._deadline = null;
    slot._retry?.cancel();
    slot._retry = null;
    _soundId = slot.id;
    _controlRowOpen = false;
    _menuOpen = false;
    _highlightShown = false;
    unawaited(_native.setHighlight(null));
    // The others leave the layout now (fading out natively, not yet
    // stopped); the layer draws nothing but the native view from here.
    final others = [
      for (final s in _slots)
        if (!identical(s, slot)) s,
    ];
    for (final other in others) {
      _slots.remove(other);
      other._retry?.cancel();
      other._generation++;
    }
    notifyListeners();
    final grown = _grow(slot);
    unawaited(_applySound());
    // Torn down together once the motion has hidden them (their fade-out is
    // part of it), never awaited in between. Each is released once whatever
    // ends the grid meanwhile: this chain runs regardless.
    // Kept only while this Select is still the grid's way out: a grid that
    // ended meanwhile (Back, Home, the host gone) keeps nothing.
    final tornDown = grown.then((_) => _parkOrLetGo(others,
        keep: remember && identical(_leaving, slot),
        forChannel: slot.channel.id));
    if (slot.isCard) {
      // A card has no picture to grow: the big picture tunes it fresh, full
      // screen from the first frame.
      await grown;
      _slots.remove(slot);
      slot._generation++;
      try {
        await host.tuneBig(slot.channel);
      } catch (_) {}
      _lastBigId = host.bigChannel?.id;
      mtvProbe('MTV-GRID full screen card tuned ${elapsed()} pic=g${slot.id}');
      await tornDown;
      await _end(reason: 'full-screen-card', remember: false, keepParked: true);
      return;
    }
    slot._handle?.standAside();
    await grown;
    mtvProbe('MTV-GRID full screen grown ${elapsed()} route=${slot.route ?? '-'} '
        'converted=${slot.converted} pic=g${slot.id}');
    // Stay connected (the owner 2026-11-14): the grown tile's running engine and
    // stream become the big picture's under it, and nothing is tuned.
    // The big picture is kept too (the owner 2026-11-14) when Select is
    // remembered and the box has room for one more picture nobody sees.
    final keepBig = remember && !_disposed && await _roomToKeep();
    final adoption = await _adoptIntoBig(
      slot,
      stillOurs: () => identical(_leaving, slot) && _slots.contains(slot),
      keepBig: keepBig,
    );
    if (adoption == BigAdoption.adopted) {
      _lastBigId = host.bigChannel?.id;
      _slots.remove(slot);
      slot._generation++;
      if (_soundId == slot.id) _soundId = 0;
      await tornDown;
      mtvProbe('MTV-GRID full screen done adopted=1 ${elapsed()} pic=g${slot.id}');
      await _end(reason: 'full-screen', remember: false, keepParked: true);
      return;
    }
    if (!identical(_leaving, slot)) {
      // The grid ended under the hand-over and let the rest go ([_end]).
      await tornDown;
      return;
    }
    bool tuned;
    if (adoption == BigAdoption.tuned || adoption == BigAdoption.notTuned) {
      tuned = adoption == BigAdoption.tuned;
    } else {
      try {
        tuned = await host.tuneBig(slot.channel);
      } catch (_) {
        tuned = false;
      }
    }
    _lastBigId = host.bigChannel?.id;
    mtvProbe('MTV-GRID full screen big tuned=$tuned ${elapsed()} pic=g${slot.id}');
    if (!tuned) {
      // The big picture would not take it: the picture stays the grid's,
      // alone, in the layout for two.
      mtvProbe('MTV-GRID full screen: the big picture would not tune '
          'pic=g${slot.id}');
      host.showTwoPicturesMessage(GridWords.notComingIn);
      await tornDown;
      // The grid stays up with this picture: nothing is kept for "Back".
      await _releaseParked('full-screen-refused');
      _leaving = null;
      _busy = false;
      _clampHighlight();
      _pushFrames();
      notifyListeners();
      await _applySound();
      return;
    }
    if (host is BigPictureDrawnHost) {
      final drawn = await (host as BigPictureDrawnHost)
          .bigPictureDrawn(timeout: GridPolicy.fullScreenSwapTimeout);
      mtvProbe('MTV-GRID full screen big drawn=$drawn ${elapsed()} pic=g${slot.id}');
    }
    // The swap: the big picture has the channel, the tile goes.
    _slots.remove(slot);
    slot._generation++;
    await _letGo(slot);
    await tornDown;
    mtvProbe('MTV-GRID full screen done ${elapsed()} pic=g${slot.id}');
    await _end(reason: 'full-screen', remember: false, keepParked: true);
  }

  // --- Kept for "Back to N pictures" (the owner 2026-11-14, "stay connected") ------

  /// The pictures Select left, still running hidden and silent on their own
  /// engines and streams, for [GridPolicy.keepForBack]: "Back to N
  /// pictures" brings them back with nothing opened again. Not in [_slots]
  /// (the grid is down); every ending lets them go ([_releaseParked]): the
  /// time, a memory or heat warning, the big picture changing channel, a
  /// recording asking for a tuner, the app going to the background, the
  /// host leaving, a new grid, disposal.
  final List<GridSlot> _parked = <GridSlot>[];
  Timer? _parkTimer;
  String? _parkedFor;

  /// Whether any grid picture is up or kept running hidden: a second decode
  /// the big picture's step back up waits for (big_picture_room.dart).
  bool get hasExtraPictures => isUp || _parked.isNotEmpty;

  /// The kept pictures, for tests and the log.
  @visibleForTesting
  List<GridSlot> get debugParked => List.unmodifiable(_parked);

  /// Whether the box's measured memory has room to keep pictures running
  /// that nobody sees (the same floor admission holds the grid to).
  Future<bool> _roomToKeep() async {
    if (_hot() || _reduced()) return false;
    final MemoryReading? reading;
    try {
      reading = await _measure();
    } catch (_) {
      return false;
    }
    if (reading == null) return false;
    final box = reading.boxAvailableBytes;
    final process = reading.availableBytes;
    if (box == null && process == null) return false;
    final floor = _floor();
    return (box == null || box >= floor) &&
        (process == null || process >= floor);
  }

  /// Select's others: kept, hidden and silent, when [keep] and the box has
  /// room; else let go as before. Each is either kept or let go, once.
  Future<void> _parkOrLetGo(
    List<GridSlot> others, {
    required bool keep,
    required String forChannel,
  }) async {
    final keepable = keep
        ? others
            .where((s) =>
                !s.isCard &&
                s._nativeOpen &&
                s.firstFrame &&
                !s._stalled &&
                s._handle != null)
            .toList()
        : const <GridSlot>[];
    final room = keepable.isNotEmpty && !_disposed && await _roomToKeep();
    final parked = <GridSlot>[];
    for (final s in others) {
      if (room && keepable.contains(s) && !_disposed && s._handle != null) {
        s._deadline?.cancel();
        s._deadline = null;
        s._retry?.cancel();
        s._retry = null;
        if (s._volume > 0) {
          s._volume = 0;
          try {
            await _native.setVolume(s.id, 0);
          } catch (_) {}
        }
        parked.add(s);
      } else {
        await _letGo(s);
      }
    }
    if (parked.isEmpty) return;
    _parked.addAll(parked);
    _parkedFor = forChannel;
    _parkTimer?.cancel();
    _parkTimer = Timer(GridPolicy.keepForBack, () {
      _parkTimer = null;
      unawaited(_releaseParked('kept-time-up'));
    });
    mtvProbe('MTV-GRID kept ${parked.length} running for back '
        '${parked.map((s) => 'g${s.id}').join(',')}');
  }

  /// The big picture handed back by Select, running in grid slot [id]
  /// natively with [stream]: kept, hidden and silent, like the others Select
  /// left ([_parked]), so "Back to N pictures" brings it back with nothing
  /// opened. Its session begins here, as a grid picture's does.
  Future<void> _keepHandedBack(
    SmallPictureChannel channel,
    LiveStreamLeaseHandle stream, {
    required int id,
  }) async {
    final converted =
        stream.resolution.playMethod == StreamPlayMethod.transcode;
    final kind = await _kindFor(channel, extra: 0, converted: converted);
    final kept = _newSlot(channel, kind, id: id);
    kept.converted = converted;
    kept._handle = stream;
    kept._nativeOpen = true;
    kept.firstFrame = true;
    kept.phase = GridSlotPhase.live;
    kept._openedAt = _now();
    kept._volume = 0;
    kept._session = _sessions(id).begin(
      channelId: channel.id,
      channelNumber: channel.number,
      resolution: stream.resolution,
      muted: () => kept._volume <= 0,
    );
    if (_disposed) {
      await _letGo(kept);
      return;
    }
    _parked.add(kept);
    // Kept while the picture Select chose (the big one now) stays big.
    _parkedFor ??= _host?.bigChannel?.id;
    _parkTimer ??= Timer(GridPolicy.keepForBack, () {
      _parkTimer = null;
      unawaited(_releaseParked('kept-time-up'));
    });
    mtvProbe('MTV-GRID kept the big picture running for back '
        'channel=${channel.number ?? '-'} pic=g$id');
  }

  /// Lets every kept picture go, as the grid's end lets a picture go.
  Future<void> _releaseParked(String reason) async {
    _parkTimer?.cancel();
    _parkTimer = null;
    _parkedFor = null;
    if (_parked.isEmpty) return;
    final all = [..._parked];
    _parked.clear();
    mtvProbe('MTV-GRID kept pictures let go reason=$reason n=${all.length}');
    for (final s in all) {
      s._generation++;
      try {
        await _letGo(s);
      } catch (_) {}
    }
  }

  /// "Back to N pictures": the kept pictures [m] names are the grid's
  /// again, as they were, before any other is opened. True when one was.
  bool _restoreParked(GridMemory m) {
    _parkTimer?.cancel();
    _parkTimer = null;
    _parkedFor = null;
    if (_parked.isEmpty) return false;
    final keep = <GridSlot>[];
    for (final channel in m.channels) {
      final s = _parked.where((p) => p.channel.id == channel.id).firstOrNull;
      if (s == null || _onScreen(channel.id) || 1 + keep.length >= ceiling) {
        continue;
      }
      keep.add(s);
    }
    final rest = [
      for (final s in _parked)
        if (!keep.contains(s)) s,
    ];
    _parked.clear();
    for (final s in rest) {
      s._generation++;
      unawaited(_letGo(s).catchError((_) {}));
    }
    if (keep.isEmpty) return false;
    _slots.addAll(keep);
    _start();
    _lastChangeAt = _now();
    mtvProbe('MTV-GRID back: ${keep.length} kept pictures as they were '
        '${keep.map((s) => 'g${s.id}').join(',')}');
    _pushFrames();
    notifyListeners();
    unawaited(_applySound());
    return true;
  }

  /// The chosen tile's one motion from its square to the whole screen on its
  /// running engine; the others, no longer named, fade out under it. Nothing
  /// to move (no screen yet, or a card): done at once.
  Future<void> _grow(GridSlot slot) {
    final screen = _screen;
    if (screen == null || !slot._nativeOpen) return Future<void>.value();
    _framesSent = <int, Rect>{slot.id: Offset.zero & screen};
    return _animate(_framesSent);
  }

  /// One motion of the native tiles to [frames] ([GridPolicy
  /// .transitionDuration], or the Reduce Motion crossfade), remembered in
  /// [_transition]. Never throws and never waits past the motion's time
  /// plus a second: a native view that does not answer must not hold a
  /// swap or a release.
  Future<void> _animate(Map<int, Rect> frames) {
    final reduce = _reduceMotion();
    final duration =
        reduce ? GridPolicy.transitionCrossfade : GridPolicy.transitionDuration;
    final motion = _native
        .animateFrames(frames, duration: duration, crossfade: reduce)
        .timeout(duration + const Duration(seconds: 1), onTimeout: () {})
        .catchError((_) {});
    _transition = motion;
    return motion;
  }

  /// "Back to one picture" in the control row: the highlighted one full
  /// screen.
  Future<void> backToOne() => fullScreen(_highlight == addTileIndex ? 0 : _highlight);

  /// "Back to N pictures": the remembered pictures come back, each admitted
  /// as if added, in the order they were.
  Future<void> backToPictures() async {
    final m = remembered;
    final host = _host;
    if (m == null || host == null || isUp) return;
    _memory = null;
    final coming = _comingBack(m);
    mtvProbe('MTV-GRID back to ${m.channels.length} pictures '
        'kept=${_parked.length} coming=$coming');
    if (coming < 2) {
      // Only the big picture would be left: nothing to build a grid on, and
      // the kept pictures nobody can see go as at the end of their time.
      await _releaseParked('back-nothing');
      return;
    }
    // The pictures kept running since Select come back as they are, on
    // their own engines and streams: nothing opened again.
    final kept = _restoreParked(m);
    // Every picture is placed first (admitted, in the layout, "Starting"),
    // then all are opened together: the layout is final before the first
    // stream is asked for, so the big picture shrinks once, not once per
    // picture as each open came back (2026-10-31 23:29 local time: three opens
    // 23:29:20, :24 and :27, the layout changing at each).
    final later = <GridSlot>[];
    for (final channel in m.channels) {
      if (_onScreen(channel.id)) continue;
      if (_isCalm(channel)) {
        // Not kept (a kept one is on screen again by now): the grid does
        // not take it as a picture, and the others come back without it.
        mtvProbe('MTV-GRID back leaves out channel=${channel.number ?? '-'} '
            'reason=calm');
        continue;
      }
      if (kept && pictureCount >= ceiling) break;
      if (pictureCount >= ceiling && isUp) break;
      final two = _twoPictures();
      if (!isUp && two.isUp && two.smallChannel?.id == channel.id) continue;
      final ok = await addChannel(channel, via: 'back', openLater: later);
      if (!ok && !isUp && !kept) {
        // The first one did not come back: nothing to build a grid on.
        return;
      }
    }
    await Future.wait([
      for (final slot in later)
        if (_slots.contains(slot)) _openSlot(slot, admissionBox: slot._admissionBox),
    ]);
  }

  /// The grid ends: every grid picture goes, the big picture keeps its
  /// sound, and the television gets its own range back.
  ///
  /// Every slot still in [_slots] is released here, a tile leaving for full
  /// screen or being promoted included (its handle, set aside in the lease,
  /// is still on the slot until the big picture has drawn): whatever ends
  /// the grid (Back or Menu out of Live TV, Home, the app backgrounded, the
  /// host replaced, the last picture removed) closes every stream the grid
  /// holds, once. One slot's failure to let go does not keep the next one's
  /// stream.
  Future<void> _end({
    required String reason,
    bool remember = false,
    bool keepParked = false,
  }) async {
    final host = _host;
    if (!keepParked) await _releaseParked(reason);
    // A grid ended under a swap ([fullScreen]) is already remembered whole;
    // the one tile left in the list is not what "Back to N pictures" means.
    if (remember && host != null && (isUp || _slots.isNotEmpty) && _leaving == null) {
      _memory = GridMemory(channels: [
        if (host.bigChannel != null) host.bigChannel!,
        for (final s in _slots) s.channel,
      ], at: _now());
    }
    mtvProbe('MTV-GRID down reason=$reason n=$pictureCount');
    final all = [..._slots, ?_promoting];
    _slots.clear();
    _promoting = null;
    for (final s in all) {
      s._retry?.cancel();
      s._generation++;
      try {
        await _letGo(s);
      } catch (e) {
        mtvProbe('MTV-GRID let go failed ${e.runtimeType} pic=g${s.id}');
      }
    }
    _dwell?.cancel();
    _highlightTimer?.cancel();
    _stopWatch();
    _cancelLater();
    _programmeTimer?.cancel();
    _programmeTimer = null;
    _programmeBoundary?.cancel();
    _programmeBoundary = null;
    _highlight = 0;
    _hostSquare = 0;
    _soundId = 0;
    _controlRowOpen = false;
    _pick = null;
    _leaving = null;
    _busy = false;
    _refusedCounts.clear();
    _convertFirst.clear();
    _framesSent = const <int, Rect>{};
    _revealHold = false;
    _revealBy = null;
    _frameWait?.cancel();
    _frameWait = null;
    _soundBadgeTimer?.cancel();
    _soundBadgeTimer = null;
    _soundBadgeShown = true;
    _badgeSoundId = 0;
    if (_standardRange) {
      _standardRange = false;
      await _native.setStandardRange(false);
    }
    try {
      if (_parked.isEmpty) {
        await _native.closeAll();
      } else {
        // The kept pictures play on, hidden: a slot left out of the frames
        // is hidden, not stopped. Every other engine was closed above.
        _framesSent = const <int, Rect>{};
        await _native.setFrames(const <int, Rect>{});
      }
    } catch (e) {
      mtvProbe('MTV-GRID close all failed ${e.runtimeType}');
    }
    if (_bigMuted) {
      _bigMuted = false;
      await host?.setBigVolume(100);
    }
    notifyListeners();
  }

  // --- The highlight, the sound, the remote ------------------------------------

  void _clampHighlight() {
    final last = tileCount - 1;
    if (_highlight > last) _highlight = last < 0 ? 0 : last;
  }

  /// One arrow. Returns the tile it moved to, or null when there is nothing
  /// that way (the remote decides what that means).
  int? moveHighlight(AxisDirection direction) {
    if (!isUp) return null;
    noteRemoteActivity();
    // The arrows move through the squares on screen: after "Make this the
    // big picture" the big square holds another tile than 0.
    final square = GridGeometry.neighbour(
        layout, squareOf(_highlight), direction, tileCount);
    if (square == null) return null;
    final next = tileAtSquare(square);
    _setHighlight(next);
    return next;
  }

  /// The native view lifts the highlighted grid picture (the tvOS focus
  /// effect); the big picture is the host's own view and gets the edge only.
  int? _nativeHighlight;
  void _pushHighlight() {
    final slot = highlightShown ? slotAt(_highlight) : null;
    final id = slot != null && !slot.isCard ? slot.id : null;
    if (id == _nativeHighlight) return;
    _nativeHighlight = id;
    unawaited(_native.setHighlight(id));
  }

  @override
  void notifyListeners() {
    if (!_disposed && isUp) _pushHighlight();
    super.notifyListeners();
  }

  void _setHighlight(int tile) {
    if (tile == _highlight) return;
    _highlight = tile;
    mtvProbe('MTV-GRID highlight tile=$tile '
        'channel=${channelAt(tile)?.number ?? '-'}');
    _armDwell();
    notifyListeners();
  }

  /// the owner 12a: the sound follows after the highlight rests three seconds.
  /// The clock is kept by the PICTURE, not its tile number: a tile number
  /// changes when a picture before it goes or the big square is swapped,
  /// and a clock keyed by the number then gave the sound to whichever
  /// picture took that number, or to none.
  void _armDwell() {
    _dwell?.cancel();
    _dwell = null;
    final id = _idAt(_highlight);
    if (id == null) return;
    _dwell = Timer(GridPolicy.soundDwell, () {
      _dwell = null;
      final tile = _tileOf(id);
      if (tile != null && _highlight == tile && _canHear(tile)) {
        unawaited(hear(tile));
      }
    });
  }

  /// The picture at [tile]: 0 for the big picture, a slot id, or null (the
  /// add tile, nothing there).
  int? _idAt(int tile) => tile == 0 ? 0 : slotAt(tile)?.id;

  /// Where the picture [id] is now (0 is the big picture), or null when it
  /// is gone.
  int? _tileOf(int id) {
    if (id == 0) return 0;
    final i = _slots.indexWhere((s) => s.id == id);
    return i < 0 ? null : i + 1;
  }

  bool _canHear(int tile) {
    if (tile == 0) return true;
    final slot = slotAt(tile);
    return slot != null && !slot.isCard;
  }

  /// The sound moves to [tile] at once ("Hear this one", the dwell), heard
  /// where it plays.
  ///
  /// Until 2026-11-14 a picture decoded on the box was closed here and
  /// fetched again converted before it was heard (2026-10-31, the A12: no
  /// audio clock at volume 100). That cause was found and fixed in the
  /// engine (56e6efba: a window-less live session builds its own audio
  /// look-ahead), and on the A19 every picture decoded on the box ran its
  /// audio clock (2026-11-14 report: aLead 0.8 to 1.5 s, dclk 1.00, for
  /// minutes). the owner's report the same day: "the audio doesn't switch
  /// cleanly". Each first hearing of such a picture blanked it and left the
  /// television silent while it was fetched again (08:51:05 to 08:51:10 and
  /// 08:51:46 to 08:51:52). The conversion is now only for a picture whose
  /// clock has actually stopped ([GridWire.stalled]).
  Future<void> hear(int tile) async {
    if (!isUp || !_canHear(tile)) return;
    final slot = tile == 0 ? null : slotAt(tile);
    final id = slot?.id ?? 0;
    if (id == _soundId) return;
    _soundId = id;
    if (slot != null) slot.lastHeard = _now();
    mtvProbe('MTV-GRID sound tile=$tile pic=${id == 0 ? 'big' : 'g$id'} '
        'route=${id == 0 ? 'big' : slot?.route ?? '-'}');
    notifyListeners();
    await _applySound();
  }

  /// [slot] is fetched again, converted by the server (its stream given
  /// back first, so the tuner is reused, not doubled). Once per picture.
  Future<void> _toConverted(GridSlot slot) async {
    await _letGo(slot);
    slot.converted = true;
    slot.kind = GridCostKind.converted;
    slot._reconverted = true;
    await _openSlot(slot);
  }

  /// EXACTLY ONE PICTURE IS AUDIBLE: the heard one, or none while it
  /// starts. One pass at a time; a call while a pass is out asks for one
  /// more, from the state as it is then, and every caller's future ends
  /// with the last pass. Each pass mutes first and gives the sound last.
  ///
  /// Until 2026-11-14 each call wrote straight through with the heard
  /// picture read once at its start: two calls interleaved at their awaits
  /// (a dwell, a cover, an open) could leave the later write from the
  /// earlier, stale reading, two pictures audible or none; and a picture
  /// given its sound before the one it took it from was muted overlapped
  /// it for the round trip.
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

  /// The picture that should be heard now: none of the grid's while it is
  /// covered or down (the big picture keeps its sound). Read afresh at each
  /// step of a pass, never once at its start: a grid that ends during a
  /// pass must not have the big picture muted by the pass's older reading.
  int get _heardNow => _covered || !isUp ? 0 : _soundId;

  Future<void> _soundPassOnce() async {
    if (isUp && _soundId != _badgeSoundId) {
      // The sound moved: the badge says where it is now, for a while.
      _badgeSoundId = _soundId;
      _showSoundBadge();
    }
    // Everything that must be quiet first.
    for (final s in [..._slots]) {
      if (!s._nativeOpen || s.id == _heardNow || s._volume == 0) continue;
      s._volume = 0;
      await _native.setVolume(s.id, 0);
    }
    if (_heardNow != 0 && !_bigMuted) {
      _bigMuted = true;
      mtvProbe('MTV-GRID big volume=0 heard=g$_heardNow');
      await _host?.setBigVolume(0);
    }
    // The state moved under the mutes: the next pass gives the sound, from
    // what is true then, so nothing is given a sound it lost meanwhile.
    if (_soundAgain) return;
    final heard = _heardNow;
    if (heard == 0) {
      if (_bigMuted) {
        _bigMuted = false;
        mtvProbe('MTV-GRID big volume=100');
        await _host?.setBigVolume(100);
      }
      return;
    }
    final slot = _slots.where((s) => s.id == heard).firstOrNull;
    if (slot == null || !slot._nativeOpen || slot._volume == 100) return;
    slot._volume = 100;
    slot.lastHeard = _now();
    await _native.setVolume(slot.id, 100 * _quietLevelFor(slot));
  }

  /// CALM! over live TV's sound rule (the owner 2026-11-23,
  /// live_calm_pictures.dart): while grid picture [slotId] has the sound and
  /// [channelId] on it is in a commercial break no clip can cover, its sound
  /// is eased down to [level] (0 to 1) and back. Held for that picture and
  /// that channel only: the sound moving, a channel change or the picture
  /// going ends it by itself, so a picture is never heard silent. Its
  /// [GridSlot._volume] stays the one the grid gave it (it IS the heard
  /// picture, and its speaker says so).
  Future<void> setHeardQuiet(int slotId, String channelId, double level) async {
    final l = level < 0 ? 0.0 : (level > 1 ? 1.0 : level);
    _quiet = l >= 1 ? null : (slotId: slotId, channelId: channelId, level: l);
    final slot = _slots.where((s) => s.id == slotId).firstOrNull;
    if (slot == null ||
        slot.channel.id != channelId ||
        _heardNow != slotId ||
        !slot._nativeOpen ||
        slot._volume == 0) {
      return;
    }
    await _native.setVolume(slot.id, 100 * l);
  }

  ({int slotId, String channelId, double level})? _quiet;

  double _quietLevelFor(GridSlot slot) {
    final q = _quiet;
    if (q == null || q.slotId != slot.id || q.channelId != slot.channel.id) {
      return 1;
    }
    return q.level;
  }

  /// A press reached the grid: the highlight's edge shows again and its
  /// idle clock restarts. True when the edge was hidden (that press only
  /// shows it).
  bool noteRemoteActivity() {
    final wasHidden = !_highlightShown;
    _highlightShown = true;
    _armHighlightIdle();
    final badgeWasHidden = !_soundBadgeShown;
    _showSoundBadge();
    if (wasHidden || badgeWasHidden) notifyListeners();
    return wasHidden;
  }

  /// The speaker badge shows (again) and its clock restarts.
  void _showSoundBadge() {
    _soundBadgeShown = true;
    _soundBadgeTimer?.cancel();
    _soundBadgeTimer = Timer(GridPolicy.overlayShowsFor, () {
      _soundBadgeTimer = null;
      _soundBadgeShown = false;
      notifyListeners();
    });
  }

  void _armHighlightIdle() {
    _highlightTimer?.cancel();
    _highlightTimer = Timer(GridPolicy.highlightIdle, () {
      _highlightTimer = null;
      if (_menuOpen || _controlRowOpen) {
        _armHighlightIdle();
        return;
      }
      _highlightShown = false;
      notifyListeners();
    });
  }

  void setMenuOpen(bool open) {
    if (open == _menuOpen) return;
    _menuOpen = open;
    if (!open) noteRemoteActivity();
    notifyListeners();
  }

  void openControlRow() {
    if (!isUp || _controlRowOpen) return;
    _controlRowOpen = true;
    _controlIndex = 0;
    mtvProbe('MTV-GRID control row open');
    notifyListeners();
  }

  void closeControlRow() {
    if (!_controlRowOpen) return;
    _controlRowOpen = false;
    notifyListeners();
  }

  /// Left or Right along the control row. False at its ends.
  bool moveControl(int delta) {
    final next = _controlIndex + delta;
    if (next < 0 || next >= controls.length) return false;
    _controlIndex = next;
    notifyListeners();
    return true;
  }

  /// Select on the control row's button.
  Future<void> selectControl() async {
    final list = controls;
    if (_controlIndex >= list.length) return;
    final id = list[_controlIndex].id;
    _controlRowOpen = false;
    notifyListeners();
    switch (id) {
      case GridControlId.backToOne:
        await backToOne();
      case GridControlId.layout:
        setFourLayout(_four == GridFourLayout.twoByTwo
            ? GridFourLayout.onePlusThree
            : GridFourLayout.twoByTwo);
      case GridControlId.add:
        beginAddPick();
    }
  }

  void setFourLayout(GridFourLayout four) {
    if (four == _four) return;
    _four = four;
    mtvProbe('MTV-GRID layout=${layout.name}');
    _pushFrames();
    notifyListeners();
  }

  /// Play/Pause over the grid: nothing pauses (no rewind on most pictures);
  /// one line says how. True when the grid took the press.
  bool playPause() {
    if (!isUp || _covered) return false;
    _host?.showTwoPicturesMessage(GridWords.pauseInGrid);
    return true;
  }

  // --- The native view's frames -------------------------------------------------

  /// Where every tile goes now, as one motion ([_animate]) when anything
  /// changed. A tile not drawing yet and never shown is left out (the
  /// layer's "Starting" card holds its square) until its first frame or
  /// [GridPolicy.transitionFirstFrameWait] after its engine opened; while
  /// the whole grid is held back ([_revealHold]) nothing is sent until every
  /// tile draws or the wait is up, and then all fade in together as the big
  /// picture shrinks.
  void _pushFrames() {
    final screen = _screen;
    if (screen == null) return;
    // The leaving picture's frame is the whole screen ([_grow]); nothing
    // else is drawn until the big picture has it.
    if (_leaving != null) return;
    final now = _now();
    if (_revealHold) {
      final by = _revealBy;
      final ready = _slots.every((s) => s.isCard || s.firstFrame);
      if (!ready && (by == null || now.isBefore(by))) return;
      _revealHold = false;
      _frameWait?.cancel();
      _frameWait = null;
      mtvProbe('MTV-GRID reveal n=$pictureCount '
          'drawing=${_slots.where((s) => s.firstFrame).length} '
          'waited=${ready ? 0 : 1}');
      notifyListeners();
    }
    final rects = isUp ? GridGeometry.tiles(screen, layout) : const <Rect>[];
    final frames = <int, Rect>{};
    Duration? soonest;
    for (var i = 0; i < _slots.length; i++) {
      final s = _slots[i];
      final square = squareOf(i + 1);
      if (!s._nativeOpen || square >= rects.length) continue;
      if (!s.firstFrame && !_framesSent.containsKey(s.id)) {
        final left = GridPolicy.transitionFirstFrameWait -
            now.difference(s._openedAt ?? now);
        if (left > Duration.zero) {
          if (soonest == null || left < soonest) soonest = left;
          continue;
        }
      }
      frames[s.id] = rects[square];
    }
    // A promoted picture still drawing goes to the big picture's square.
    final promoted = _promoting;
    if (promoted != null && promoted._nativeOpen && rects.isNotEmpty &&
        _framesSent.containsKey(promoted.id)) {
      frames[promoted.id] = rects.first;
    }
    if (soonest != null) _armFrameWait(soonest);
    if (mapEquals(frames, _framesSent)) return;
    _framesSent = frames;
    unawaited(_animate(frames));
  }

  void _armFrameWait(Duration after) {
    _frameWait?.cancel();
    _frameWait = Timer(after + const Duration(milliseconds: 1), () {
      _frameWait = null;
      if (!_disposed) _pushFrames();
    });
  }

  // --- What the engines say ------------------------------------------------------

  void _onNativeEvent(GridNativeEvent event) {
    final kept = _parked.where((s) => s.id == event.slot).firstOrNull;
    if (kept != null && event.kind == GridWire.failed) {
      // A kept picture stopped by itself: it is not coming back.
      _parked.remove(kept);
      kept._generation++;
      mtvProbe('MTV-GRID kept picture stopped by itself pic=g${kept.id}');
      unawaited(_letGo(kept).catchError((_) {}));
      return;
    }
    final slot = _slots.where((s) => s.id == event.slot).firstOrNull;
    if (slot == null || !slot._nativeOpen) return;
    switch (event.kind) {
      case GridWire.firstFrame:
        slot.firstFrame = true;
        slot.sourceSlow = false;
        slot.route = event.route;
        slot.phase = GridSlotPhase.live;
        slot._deadline?.cancel();
        slot._deadline = null;
        mtvProbe('MTV-GRID first frame route=${event.route ?? '-'} '
            'converted=${slot.converted} pic=g${slot.id}');
        _pushFrames();
        notifyListeners();
        if (event.route == 'software' && !slot.antenna && !slot.converted) {
          unawaited(_reconvertIfNeeded('route-check'));
        }
      case GridWire.failed:
        mtvProbe('MTV-GRID stopped reason=${event.reason ?? '-'} '
            'firstFrame=${slot.firstFrame} pic=g${slot.id}');
        final failedGeneration = slot._generation;
        unawaited(() async {
          if (await _cardForRecording(slot)) return;
          // A channel chosen for this tile meanwhile is not the one that
          // failed.
          if (!_current(slot, failedGeneration)) return;
          await _toCard(slot, GridCardReason.notComingIn, retry: true);
        }());
      case GridWire.stalled:
        // Decoded on the box, and its clock stopped: the picture is frozen
        // and its sound with it (2026-11-14 08:50:58, g1 beside a converted
        // picture that had just started). Fetched again converted, the way
        // round the box's own decode that a picture with no first frame
        // takes; heard or not, it keeps its square and the sound stays
        // with it.
        // Not under Select's swap: the tile growing to full screen is the
        // big picture's to replace, and closing it there would black it.
        if (slot.converted || slot._stalled || _leaving != null) return;
        unawaited(() async {
          if (await _sourceAtLimit(slot)) {
            if (_slots.contains(slot) && slot._nativeOpen) {
              _holdForSlowSource(slot, 'clock stopped on the box');
            }
            return;
          }
          if (!_slots.contains(slot) || slot.converted || slot._stalled) return;
          // A slow source is not the box falling behind; this is.
          _noteBoxStall();
          slot._stalled = true;
          mtvProbe('MTV-GRID clock stopped on the box: fetched again converted '
              'heard=${_soundId == slot.id ? 1 : 0} pic=g${slot.id}');
          notifyListeners();
          await _toConverted(slot);
        }());
    }
  }

  // --- The box ----------------------------------------------------------------------

  /// Every [_watchInterval] while the grid is up: the box reading joins the
  /// minute's window; under the floor the newest silent picture becomes a
  /// card (one line, once per episode); with room again for a minute, one
  /// card made by a shortage comes back.
  void _startWatch() {
    _stopWatch();
    _watch = Timer.periodic(_watchInterval, (_) async {
      if (_watchBusy || !isUp) return;
      _watchBusy = true;
      try {
        final reading = await _measure();
        if (!isUp || _disposed) return;
        final box = reading?.boxAvailableBytes;
        final app = reading?.availableBytes;
        if (box == null && app == null) return;
        if (box != null) _headroom.addBoxReading(box);
        _noteBoxDecode(box);
        final floor = _floor();
        // The box's floor, or (2026-11-13) the app's own: on the A19 the
        // app's ceiling is what runs out first (GridPolicy.processFloorBytes).
        final boxShort = box != null && box < floor;
        final appShort = app != null && app < GridPolicy.processFloorBytes;
        if (boxShort || appShort) {
          _lastShortAt = _now();
          final id = GridPolicy.firstToDemote(_facts());
          if (id == null) return;
          final slot = _slots.firstWhere((s) => s.id == id);
          mtvProbe('MTV-GRID watch boxAvailMB=${box == null ? '-' : box >> 20} '
              'floorMB=${floor >> 20} '
              'availMB=${app == null ? '-' : app >> 20} '
              'appFloorMB=${GridPolicy.processFloorBytes >> 20} pic=g$id');
          await _toCard(slot, GridCardReason.memory);
          if (!_shortLineShown) {
            _shortLineShown = true;
            _host?.showTwoPicturesMessage(GridWords.someBecameCards);
          }
          return;
        }
        final short = _lastShortAt;
        if (short != null &&
            _now().difference(short) < GridPolicy.comeBackAfter) {
          return;
        }
        _shortLineShown = false;
        if (!_covered) await _restoreOne(GridCardReason.memory);
        if (!_hot() && !_reduced()) {
          await _restoreOne(GridCardReason.constrained);
        }
        await _restoreRecordingCards();
      } finally {
        _watchBusy = false;
      }
    });
  }

  void _stopWatch() {
    _watch?.cancel();
    _watch = null;
  }

  List<GridSlotFacts> _facts() => [
        for (final s in _slots)
          GridSlotFacts(
            id: s.id,
            addedAt: s.addedAt,
            antenna: s.antenna,
            heard: s.id == _soundId,
            live: !s.isCard,
            lastHeard: s.lastHeard,
            sequence: s.sequence,
          ),
      ];

  final Set<int> _panelCards = <int>{};

  /// One card of [reason] comes back live, if the cap admits it now.
  Future<void> _restoreOne(GridCardReason reason, {bool panelOnly = false}) async {
    if (!isUp || _covered) return;
    final cards = _slots
        .where((s) =>
            s.isCard &&
            s.cardReason == reason &&
            (!panelOnly || _panelCards.contains(s.id)))
        .toList()
      ..sort((a, b) => a.addedAt.compareTo(b.addedAt));
    if (cards.isEmpty) return;
    final slot = cards.first;
    final live = liveCount;
    final admission = await _admission(pictures: live, kind: slot.kind);
    if (!admission.allowed) return;
    _panelCards.remove(slot.id);
    mtvProbe('MTV-GRID comes back reason=${reason.name} '
        '${admission.describe()} pic=g${slot.id}');
    slot._admittedAs = live + 1;
    await _openSlot(slot,
        admissionBox: _headroom.meanOver(const Duration(seconds: 10)));
  }

  /// A panel or the guide opened over the grid: its transient is the box's
  /// drop over the next [GridPolicy.panelSettle] (T_panel's history).
  void _measurePanel() {
    if (!isUp || liveCount < 2) return;
    final before = _headroom.meanOver(const Duration(seconds: 10));
    if (before == null) return;
    _after(GridPolicy.panelSettle, () {
      if (!isUp) return;
      final lowest = _headroom.lowestOver(GridPolicy.panelSettle);
      if (lowest == null) return;
      final transient = before - lowest;
      _headroom.recordPanel(transient);
      mtvProbe('MTV-GRID panel beforeMB=${before >> 20} '
          'lowestMB=${lowest >> 20} transientMB=${transient >> 20} '
          'n=$liveCount');
    });
  }

  /// Design 9: before a panel's transient lands, silent pictures become
  /// cards if the box would not keep its floor with it. They come back when
  /// the panel closes.
  Future<void> _fitPanel() async {
    if (!isUp) return;
    var box = _headroom.lowestBox;
    if (box == null) return;
    final panel = GridPolicy.panelFor(_model(), _headroom.panels);
    final floor = _floor();
    while (box! - panel < floor) {
      final id = GridPolicy.firstToDemote(_facts());
      if (id == null) return;
      final slot = _slots.firstWhere((s) => s.id == id);
      mtvProbe('MTV-GRID panel would not fit boxLowMB=${box >> 20} '
          'panelMB=${panel >> 20} floorMB=${floor >> 20} pic=g$id');
      _panelCards.add(id);
      await _toCard(slot, GridCardReason.memory);
      box += GridPolicy.costFor(slot.kind, _costHistory(slot.kind));
    }
  }

  void _onShed(MemoryShed shed) {
    // Any warning: the kept pictures nobody sees are the first to go.
    if (_parked.isNotEmpty) unawaited(_releaseParked('memory-${shed.source.name}'));
    if (!isUp) return;
    switch (shed.source) {
      case MemoryPressureSource.transient:
        // The app's own pre-panel check said the box is short of a guide's
        // worth; the grid judges with its own measured panel figure.
        unawaited(_fitPanel());
      case MemoryPressureSource.thermal:
      case MemoryPressureSource.reducedResources:
        unawaited(_constrain(shed.source == MemoryPressureSource.thermal
            ? GridWords.tooWarm
            : GridWords.asksForLess));
      case MemoryPressureSource.flutter:
      case MemoryPressureSource.native:
      case MemoryPressureSource.app:
        unawaited(_allSilentToCards());
    }
  }

  Future<void> _allSilentToCards() async {
    _lastShortAt = _now();
    final silent = _slots.where((s) => !s.isCard && s.id != _soundId).toList();
    if (silent.isEmpty) return;
    mtvProbe('MTV-GRID memory warning: ${silent.length} picture(s) to cards');
    for (final s in silent) {
      await _toCard(s, GridCardReason.memory);
    }
    _host?.showTwoPicturesMessage(GridWords.someBecameCards);
  }

  Future<void> _constrain(String line) async {
    final keep = GridPolicy.keepWhenConstrained(_facts());
    final go = _slots.where((s) => !s.isCard && !keep.contains(s.id)).toList();
    if (go.isEmpty) return;
    mtvProbe('MTV-GRID constrained: ${go.length} picture(s) to cards');
    for (final s in go) {
      await _toCard(s, GridCardReason.constrained);
    }
    _host?.showTwoPicturesMessage(line);
  }

  // --- Recordings -------------------------------------------------------------------

  /// A recording needs a tuner (server-aerial-recwatch's question, design
  /// 6). Asked by the live host before it asks its own question. The grid
  /// gives up its newest silent antenna picture first, then the next; the
  /// picture with sound is the last of the grid's to go, and the big
  /// picture's question stays the host's. True when the grid answered.
  bool takeTunerRequest(TunerRequest req) {
    // A recording wants a tuner: the kept pictures nobody sees give theirs
    // back first, and the question goes on to whoever else is asked.
    if (_parked.isNotEmpty) unawaited(_releaseParked('tuner-request'));
    if (!isUp) return false;
    final bigNumber = _host?.bigChannel?.number;
    final matched = _slots
        .where((s) => !s.isCard && s.channel.number == req.watchingNumber)
        .firstOrNull;
    if (matched == null && bigNumber != req.watchingNumber) return false;
    // The recording on the very channel a picture shows shares its tuner.
    if (req.channelNumber == req.watchingNumber) return false;
    final order = GridPolicy.yieldOrder(_facts());
    if (order.isEmpty) return false;
    final first = _slots.firstWhere((s) => s.id == order.first);
    if (matched == null && first.id == _soundId) {
      // Only the heard picture is left to give, and the server asked about
      // the big one: that question is the host's to ask.
      return false;
    }
    TunerRequests.settle(req.id);
    mtvProbe('MTV-GRID tuner for ${req.programme}: '
        'yield channel=${first.channel.number ?? '-'} pic=g${first.id}');
    first.cardDetail = req.programme;
    unawaited(_toCard(first, GridCardReason.recording));
    _host?.showTwoPicturesMessage(GridWords.recordingTookOne);
    return true;
  }

  // --- Lifecycle ------------------------------------------------------------------

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.paused &&
        state != AppLifecycleState.hidden &&
        state != AppLifecycleState.detached) {
      return;
    }
    // Nothing is drawn in the background: every stream goes back, and the
    // grid is remembered for "Back to N pictures".
    if (isUp) {
      unawaited(_end(reason: 'background', remember: true));
    } else {
      unawaited(_releaseParked('background'));
    }
  }

  @override
  void dispose() {
    _disposed = true;
    // Disposed with pictures up (the app torn down): every stream goes, the
    // engine and session with it, not awaited.
    final all = [..._slots, ?_promoting, ..._parked];
    _slots.clear();
    _parked.clear();
    _parkTimer?.cancel();
    _parkTimer = null;
    _promoting = null;
    for (final s in all) {
      s._generation++;
      unawaited(_letGo(s).catchError((_) {}));
    }
    // Nothing of the grid outlives its controller on the screen either: the
    // standard-range hold and the engines go (the only undo [_end] does
    // that this did not, found 2026-11-01 while chasing the screenshot
    // failures after a grid run).
    if (all.isNotEmpty || _standardRange) {
      if (_standardRange) {
        _standardRange = false;
        unawaited(_native.setStandardRange(false).catchError((_) {}));
      }
      unawaited(_native.closeAll().catchError((_) {}));
    }
    _dwell?.cancel();
    _highlightTimer?.cancel();
    _frameWait?.cancel();
    _soundBadgeTimer?.cancel();
    _stopWatch();
    _cancelLater();
    _programmeTimer?.cancel();
    _programmeBoundary?.cancel();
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
