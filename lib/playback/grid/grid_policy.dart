/// The multi-picture grid's rules (Phase 1: three and four live pictures),
/// as pure functions a test can pin row by row.
///
/// Design: the server scripts the design notes,
/// sections 4.1 (layouts), 4.5 (the Phase 0 numbers on the A12), 4.6 (the
/// adaptive cap), 6 (tuners), 8 (navigation), 9 (failures) and the owner's answers
/// in 12a (2026-10-30), go 2026-10-31:
///
///  * The cap is computed on the box, from its own measured headroom, every
///    time a picture is added: `A_box - C_next >= F_box` (T_panel only in
///    the pre-panel check, coordinator 2026-10-31 option (b)), with
///    `n + 1 <= ceiling(model)` and no decoder refusal seen at `n + 1` this
///    session ([GridPolicy.admit]). Past four needs a measurement on that
///    model, never an estimate, so every model's ceiling is four for now.
///  * Sound follows the highlight after it has rested on a picture for at
///    least three seconds, or at once on Select ([GridPolicy.soundDwell]).
///  * Select is that picture full screen; the grid is remembered for 30
///    minutes as "Back to 4 pictures" ([GridPolicy.rememberFor]).
///  * A tuner is kept free for a recording due within 30 minutes
///    ([GridPolicy.tunerVerdict]).
///  * Antenna pictures: two decode on this box (Phase 0 Stage 0, measured at
///    full pace for 6.9 minutes); any further one is converted by the server
///    while it shows ([GridPolicy.convertAntenna]).
///  * CALM! is not a grid picture in Phase 1: in a second engine it took 432 s
///    to its first frame once (Phase 0 finding 3), and its cause is not known.
///    It can still be the big picture.
///
/// Words never name the machinery (STANDING-RULES 13): no "tuner", "stream",
/// "decoder" or "memory" on the television.
library;

import 'dart:math' as math;

import '../two_pictures/two_pictures_policy.dart';
import '../picture_motion.dart';

/// The grid's layouts (design 4.1). The tier follows the count: the number
/// of tiles, the "+ Add a channel" tile included, picks the layout.
enum GridLayout {
  /// One big picture (left, two thirds) and two small ones stacked at the
  /// right: three tiles.
  onePlusTwo,

  /// Four equal pictures, two by two. The default for four tiles.
  twoByTwo,

  /// One big picture and three small ones stacked at the right (Apple's
  /// Multiview 70/30): four tiles.
  onePlusThree,
}

/// The viewer's choice for four tiles ("Layout" in the grid's control row).
enum GridFourLayout { twoByTwo, onePlusThree }

/// What a picture is expected to cost the box, by kind (design 4.6, C_next):
/// each kind has its own history on this device.
enum GridCostKind {
  /// An internet channel: Apple's player, decoded in the system's daemons.
  internet,

  /// An antenna channel decoded on this box (the processor route).
  antennaOnDevice,

  /// An antenna channel the server converts while it shows.
  converted,

  /// A 4K or HDR source (CALM!-class). Not admitted as a grid picture in
  /// Phase 1, but costed so a box that ever admits one is not surprised.
  heavy,
}

/// Why a picture was or was not admitted.
enum GridAdmissionVerdict {
  /// Measured, and it fits.
  admit,

  /// Nothing could be measured (no Apple TV host answers: a test, another
  /// platform). Admitted, as "Two pictures" does with nothing to read.
  admitUnmeasured,

  /// The model's ceiling (or the grid's tile maximum) is reached.
  ceiling,

  /// A picture at this count would not start earlier this session.
  decoderRefused,

  /// The box's lowest reading of the last minute less the picture's cost is
  /// under the floor, or (2026-11-13) the app's own available memory less
  /// the picture's cost is under [GridPolicy.processFloorBytes].
  noRoom,

  /// Serious or critical heat.
  hot,

  /// tvOS asked apps to do less.
  reducedResources,
}

/// The cap's arithmetic for one admission, kept whole for the log line.
class GridAdmission {
  const GridAdmission({
    required this.verdict,
    required this.pictures,
    required this.ceiling,
    this.boxLowestBytes,
    this.costBytes = 0,
    this.panelBytes = 0,
    this.floorBytes = 0,
    this.processAvailableBytes,
    this.processFloorBytes = GridPolicy.processFloorBytes,
  });

  final GridAdmissionVerdict verdict;

  /// Live pictures before this one (the big picture included).
  final int pictures;
  final int ceiling;

  /// A_box: the lowest box reading of the last minute.
  final int? boxLowestBytes;

  /// C_next.
  final int costBytes;

  /// T_panel, for the log only (the pre-panel check uses it; admission
  /// does not, option (b)).
  final int panelBytes;

  /// F_box.
  final int floorBytes;

  /// The app's own available memory (`os_proc_available_memory()`) when the
  /// host measured it; null otherwise.
  final int? processAvailableBytes;

  /// What the app must still have after the picture.
  final int processFloorBytes;

  bool get allowed =>
      verdict == GridAdmissionVerdict.admit ||
      verdict == GridAdmissionVerdict.admitUnmeasured;

  /// A_box - C_next - F_box, or null when nothing was measured.
  int? get spareBytes {
    final box = boxLowestBytes;
    if (box == null) return null;
    return box - costBytes - floorBytes;
  }

  static String _mb(int? bytes) => bytes == null ? '-' : '${bytes >> 20}';

  /// `verdict=admit n=3 ceiling=4 boxLowMB=640 costMB=200 panelMB=160
  /// floorMB=200 spareMB=80`.
  String describe() => 'verdict=${verdict.name} n=$pictures ceiling=$ceiling '
      'boxLowMB=${_mb(boxLowestBytes)} costMB=${_mb(costBytes)} '
      'panelMB=${_mb(panelBytes)} floorMB=${_mb(floorBytes)} '
      'spareMB=${_mb(spareBytes)}'
      '${processAvailableBytes == null ? '' : ' availMB=${_mb(processAvailableBytes)} '
          'appFloorMB=${_mb(processFloorBytes)}'}';

  @override
  String toString() => 'GridAdmission(${describe()})';
}

/// Whether an antenna picture may take a tuner now (design 6).
enum GridTunerVerdict {
  /// A tuner is free after the reserve, or the channel shares one already
  /// held (its own picture, the big picture, or a recording on it).
  admit,

  /// The last free tuner, and a recording starts within 30 minutes.
  reserve,

  /// Every tuner is in use.
  busy,
}

/// What happens to a picture with no first frame in
/// [GridPolicy.firstFrameDeadline] ([GridPolicy.onNoFirstFrame]).
enum GridNoFirstFrame {
  /// Fetched again, converted by the server: the box's own decode did not
  /// draw, and the conversion is the designed way round that (design 4.4).
  fetchConverted,

  /// A card, and the count is refused for the session (design 4.6).
  card,
}

// TODO(l10n): plain English until AppLocalizations is regenerated in a
// change of its own, like the rest of the pictures' words.
abstract final class GridWords {
  static const String addTile = 'Add a channel';
  static const String addTileSpoken = 'Add a channel. Select picks one from the guide.';
  static String backToPictures(int n) => 'Back to $n pictures';
  static const String backToOne = 'Back to one picture';
  static const String addThirdPicture = 'Add a third picture';
  static const String layoutFourEqual = 'Four equal pictures';
  static const String layoutOneBig = 'One big, three small';
  static const String pauseInGrid =
      'Pause works in full screen. Hold Select on a picture and choose Full '
      'screen.';
  static const String notComingIn = "This channel isn't coming in right now.";
  static const String someBecameCards =
      "Some pictures now show what's on instead, so the one you're hearing "
      'stays smooth.';
  static const String recordingTookOne =
      "A recording is starting, so one picture now shows what's on instead.";
  static const String tooWarm =
      'This Apple TV is running warm, so it shows fewer moving pictures '
      'until it cools down.';
  static const String asksForLess =
      'This Apple TV has asked apps to do less for now, so it shows fewer '
      'moving pictures.';
  static String ceiling(int n) => 'This Apple TV shows up to $n pictures at once.';

  /// The cap refused the next picture for room: says which one (the owner
  /// 2026-10-31: each reason its own sentence, "not enough room for a
  /// fourth picture"). [pictures] are the pictures up now.
  static String noRoomFor(int pictures) =>
      'Not enough room on this Apple TV for ${_ordinal(pictures + 1)} picture '
      'right now.';

  /// A picture that drew nothing in [GridPolicy.firstFrameDeadline]: the card
  /// and the line say only what is known. On 2026-10-31 23:29 local time the third
  /// picture (N.3 KBBBSWX, decoded on the box, server log "stopped playback
  /// at 15008 ms") got the old "couldn't start another picture", which read
  /// as the box being full when nothing had measured that.
  static const String wouldNotStart =
      "This picture didn't start in time, so it shows what's on instead.";

  /// An add refused because a picture drew nothing at that count earlier
  /// this session ([GridAdmissionVerdict.decoderRefused]).
  static String refusedAtCount(int pictures) =>
      "A picture didn't start earlier with ${pictures + 1} on screen, so this "
      'Apple TV is staying at $pictures for now.';

  static String _ordinal(int n) => switch (n) {
        2 => 'a second',
        3 => 'a third',
        4 => 'a fourth',
        _ => 'another',
      };
  static const String reserve =
      'A recording starts in the next half hour, so another local channel '
      "can't be added until it's done.";
  static const String calmNotATile =
      "CALM! TV can't be one of several pictures yet. Select it in the guide "
      'to watch it full screen.';
  static const String alreadyOnScreen = 'That channel is already on screen.';
  static const String bigTookChannel =
      'That picture is the big one now, so its square closed.';
  static const String pickToAdd =
      'Pick a channel to add. Back keeps things as they are.';
  static const String pickToChange =
      'Pick a new channel for this picture. Back keeps things as they are.';
  static const String starting = 'Starting';

  // What a card says, plainly, about why it is a card (the owner 2026-10-31: say
  // why, never "isn't coming in" when it is something else).
  static String cardRecording(String? title) => title == null || title.isEmpty
      ? 'The TV is recording right now. This picture comes back when the '
          'recording ends.'
      : 'The TV is recording $title right now. This picture comes back when '
          'the recording ends.';
  static const String cardResting =
      "Resting so the picture you're hearing stays smooth. It comes back by "
      'itself.';
  static const String cardCooling =
      'Resting while this Apple TV cools down. It comes back by itself.';
  static const String cardBusy =
      'Every channel the house can watch at once is in use right now.';

  /// VoiceOver, and the speaker's own label, while the heard picture's sound
  /// is starting.
  static const String soundStarting = 'Sound starting';

  // The press-and-hold menu (design 8).
  static const String menuFullScreen = 'Full screen';

  /// One big and two or three small (the owner 2026-11-14): this picture and the
  /// big one change places; nothing is tuned again.
  static const String menuMakeBig = 'Make this the big picture';
  static const String menuHear = 'Hear this one';
  static const String menuChange = 'Change channel';
  static const String menuRemove = 'Close this picture';
  static String menuSubtitle(int position, int count) =>
      'Picture $position of $count';

  /// VoiceOver: "Picture 3 of 4, N.1 WAAA, Lions at Packers, you are hearing
  /// this one."
  static String spoken({
    required int position,
    required int count,
    required String channel,
    String? programme,
    required bool heard,
    bool card = false,
  }) {
    final parts = <String>[
      'Picture $position of $count',
      channel,
      if (programme != null && programme.isNotEmpty) programme,
      if (card) "showing what's on",
      if (heard) 'you are hearing this one',
    ];
    return '${parts.join(', ')}.';
  }

  /// "38 min left", "1 hr 5 min left", or null.
  static String? timeLeft(Duration? left) {
    if (left == null || left.isNegative) return null;
    final minutes = (left.inSeconds / 60).ceil();
    if (minutes < 60) return '$minutes min left';
    final h = minutes ~/ 60;
    final m = minutes % 60;
    return m == 0 ? '$h hr left' : '$h hr $m min left';
  }
}

abstract final class GridPolicy {
  /// Phase 1's most tiles (the big picture and three more). Phase 2 adds the
  /// 6, 9 and 16 tiers with snapshots.
  static const int tileMaximum = 4;

  /// Antenna (processor) pictures this box decodes itself before the server
  /// converts the next one. Phase 0 Stage 0 (2026-10-31): the big 1080i
  /// picture at field rate and a 720p60 one, both at full pace for 6.9
  /// minutes, thermal nominal. A third was never tried.
  static const int processorPicturesOnBox = 2;

  /// THE BOX'S OWN DECODE CEILING, MEASURED (the owner 2026-11-14: "When I
  /// manipulate a lot of the 4 square pictures it seems to want to
  /// reconnect"). [processorPicturesOnBox] is where every box starts; a box
  /// that has decoded that many pictures itself for [boxDecodeProof] with no
  /// stopped clock among them in [boxStallMemory], and with room on the box
  /// for one more, may decode one more, up to [tileMaximum]. A stopped clock
  /// on a box-decoded picture takes the ceiling back down to what was running
  /// smoothly. Measured per box and per run of the app, never by model, so
  /// an older box simply never earns the step. While the ceiling covers the
  /// pictures up, a change of the big picture no longer fetches a grid
  /// picture again converted.
  static const Duration boxDecodeProof = Duration(minutes: 3);
  static const Duration boxStallMemory = Duration(minutes: 10);

  /// Whether a box decoding [pictures] itself, at [ceiling], has earned one
  /// more: smooth for [boxDecodeProof] ([smoothFor]), no stopped clock since
  /// [sinceLastStall] ago (null: none this run), and [boxAvailableBytes]
  /// leaving [floorBytes] after one more picture's [costBytes].
  static bool boxEarnsAnotherDecode({
    required int pictures,
    required int ceiling,
    required Duration smoothFor,
    required Duration? sinceLastStall,
    required int? boxAvailableBytes,
    required int floorBytes,
    int costBytes = minCostBytes,
  }) {
    if (ceiling >= tileMaximum || pictures < ceiling) return false;
    if (smoothFor < boxDecodeProof) return false;
    if (sinceLastStall != null && sinceLastStall < boxStallMemory) return false;
    if (boxAvailableBytes == null) return false;
    return boxAvailableBytes - costBytes >= floorBytes;
  }

  /// the owner 12a: the sound follows the highlight after it has rested at least
  /// three seconds, or at once on Select.
  static const Duration soundDwell = Duration(seconds: 3);

  /// Decision 3: after Select the grid is remembered this long.
  static const Duration rememberFor = Duration(minutes: 30);

  /// How long the pictures Select left are kept running, hidden and
  /// silent, so "Back to N pictures" brings them back with nothing opened
  /// again (the owner 2026-11-14, "stay connected"). Kept only while the box's
  /// measured memory has room for them; after this, or at any memory or
  /// heat warning, they close as before and "Back to N pictures" opens
  /// them again.
  static const Duration keepForBack = Duration(seconds: 25);

  /// Design 4.6: no first frame this long after the open is a decoder
  /// refusal at this count.
  static const Duration firstFrameDeadline = Duration(seconds: 15);

  /// Design 9: one quiet retry this long after a picture would not start.
  static const Duration quietRetryAfter = Duration(seconds: 10);

  /// Decision 5: a tuner is kept free for a recording due this soon.
  static const Duration recordingReserve = Duration(minutes: 30);

  /// A_box is the lowest reading of this window (readings swing 50 to 200 MB
  /// within a minute, design 4.6).
  static const Duration boxWindow = Duration(seconds: 60);

  /// A picture's cost is the box's drop this long after it was admitted.
  static const Duration costSettle = Duration(seconds: 30);

  /// A panel's transient is the box's lowest reading this long after it
  /// opened over the grid.
  static const Duration panelSettle = Duration(seconds: 15);

  /// Design 9: pictures made into cards by a memory warning come back one at
  /// a time after this long with room.
  static const Duration comeBackAfter = Duration(minutes: 1);

  /// How long a floating overlay that covers the picture stands before it
  /// fades: a picture's name after its channel changed, and the speaker
  /// badge after the sound moved or a press (the owner 2026-11-01: the badge gets
  /// out of the way; the slim edge round the heard picture stays, so which
  /// picture has the sound is always visible with nothing over it).
  static const Duration overlayShowsFor = Duration(seconds: 4);

  /// How long the highlight edge stands with no press before it fades (a
  /// 4 px edge left standing on an OLED is burn-in; the small picture's
  /// rule). The highlight itself is kept: the next press shows it again.
  static const Duration highlightIdle = Duration(seconds: 60);

  /// Every change between picture layouts is ONE smooth motion (the owner
  /// 2026-11-01): Select's tile grows from its square to the whole screen
  /// on its running engine while the others fade out; the big picture
  /// shrinks into its square while the tiles fade in; a tile added, removed
  /// or re-laid-out moves to its new square, fades in, or fades out. One
  /// message to the native view ([GridNative.animateFrames]), which moves
  /// the tiles' own layers with UIKit's ease-in-out curve (six frame
  /// messages over the channel, 30 ms apart, read as steps on an A12 before
  /// this). the owner 2026-10-31 on the old order ("crashes to 3 picture mode,
  /// then stays for a while"): the chosen engine was closed first.
  static const Duration transitionDuration = PictureMotion.duration;

  /// Under Reduce Motion no motion: tiles take their places at once and only
  /// the fades remain, this short.
  static const Duration transitionCrossfade = PictureMotion.crossfade;

  /// A tile is shown only once it is drawing, or after this long (then as
  /// the layer's "Starting" card over its square): the big picture stays
  /// full screen until every picture coming back has its first frame, at
  /// most this long. Never a black square in the middle of a motion.
  static const Duration transitionFirstFrameWait = PictureMotion.firstFrameWait;

  /// How long the grown tile keeps drawing while the big picture, tuned to
  /// the same channel underneath it, is waited for to draw. The tile is then
  /// closed whether or not it did: a picture that takes longer is the host's
  /// own tuning card's business.
  static const Duration fullScreenSwapTimeout = Duration(seconds: 6);

  /// What the APP must still have available after a picture is admitted,
  /// and under which the watch makes the newest silent picture a card
  /// (2026-11-13). tvOS gives an app the same ceiling on the A12 and the A19
  /// (footprint plus available read 2,097 MB in every A19 reading of the
  /// 2026-11-13 report; the A12's warnings came at 1.55 to 1.78 GB footprint
  /// with 320 to 550 MB left), so on the A19, with 8 GB in the box, the
  /// app's own ceiling is what runs out first, not the box. The figure is
  /// the small picture's (MemoryPressure.secondDecodeFloorBytes): under it
  /// the system's warning is close.
  static const int processFloorBytes = 400 << 20;

  /// C_next is never below this: noise must not make a picture free.
  static const int minCostBytes = 50 << 20;

  /// C_next before this box has measured a picture of the kind.
  static const int defaultCostBytes = 200 << 20;

  /// The same for a 4K or HDR source.
  static const int defaultHeavyCostBytes = 450 << 20;

  /// T_panel before this box has measured a panel over the grid: the app's
  /// own guide-open figure, the conservative end (300 to 380 MB).
  static const int defaultPanelBytes = 380 << 20;

  /// T_panel on the A12 from Phase 0 (2026-10-31): the guide opened over four
  /// pictures took the box from 589 to 429 MB at its lowest, about 160 MB.
  /// Measured on this house's AppleTV11,1; used as that model's starting
  /// value until the box measures its own.
  static const int a12PanelBytes = 160 << 20;

  /// C_next's starting history on the A12, SEEDED FROM PHASE 0
  /// (2026-10-31, gates/mp0-1030 run5/run7: the box's mean drop when each
  /// picture was added, the house's own AppleTV11,1), exactly as T_panel
  /// starts at [a12PanelBytes] (coordinator, 2026-10-31: "seed the A12's
  /// per-kind cost history from Phase 0's measured figures"). A kind's seed
  /// is replaced by the box's own measurements as soon as it has one; any
  /// other model starts from the defaults.
  ///  * internet, the full rendition Phase 1 fetches: the 2nd, 3rd and 4th
  ///    picture cost 0, 10 and 60 MB (654 -> 660 -> 650 -> 590 mean).
  ///  * converted antenna: 80 MB, then 0 (654 -> 574 -> 619).
  ///  * antenna decoded on the box: 205 MB, measured on the TV 2026-10-31
  ///    (gates/grid1-1031/proof-aaa695f6a-main): NFL Channel big alone
  ///    reads 654 MB box mean (Phase 0), with KAAA small decoded on the box
  ///    449 (409-491); the app itself grew ~240 MB (FFmpeg decodes in the
  ///    app's process). Stage 0's two antenna pictures showed no drop only
  ///    because nothing else was decoding in the system's daemons then.
  ///  * heavy (4K CALM!): 129 MB, the figure doc 4.6 works with (the next
  ///    picture with CALM! up cost 82 to 142 MB; CALM! itself 28 MB).
  /// The 50 MB floor of [costFor] still applies to every seed.
  static Map<GridCostKind, List<int>> seededCosts(String? model) {
    final m = model?.trim() ?? '';
    if (m.isNotEmpty && m != 'AppleTV11,1') return const {};
    return const {
      GridCostKind.internet: [0, 10 << 20, 60 << 20],
      GridCostKind.converted: [80 << 20, 0],
      GridCostKind.antennaOnDevice: [205 << 20],
      GridCostKind.heavy: [129 << 20],
    };
  }

  /// Whether the grid is offered on [model] at all: wherever "Two pictures"
  /// is (the A10X and the HD get Apple's window only).
  static bool offered(String? model) =>
      TwoPicturesPolicy.offered(twoPicturesTierForModel(model));

  /// The most live pictures on [model]: four everywhere until a measurement
  /// on that model shows room past it ([measured]), and never past
  /// [tileMaximum] in Phase 1. One where the grid is not offered.
  static int ceiling(String? model, {int? measured}) {
    if (!offered(model)) return 1;
    final base = measured != null && measured > 4 ? measured : 4;
    return math.min(base, tileMaximum);
  }

  /// The layout for [tiles] tiles (pictures plus the add tile).
  static GridLayout layoutFor(int tiles, GridFourLayout four) {
    if (tiles <= 3) return GridLayout.onePlusTwo;
    return four == GridFourLayout.onePlusThree
        ? GridLayout.onePlusThree
        : GridLayout.twoByTwo;
  }

  /// How many tiles [layout] has room for.
  static int capacityOf(GridLayout layout) => switch (layout) {
        GridLayout.onePlusTwo => 3,
        GridLayout.twoByTwo => 4,
        GridLayout.onePlusThree => 4,
      };

  /// C_next for [kind] from this box's [history] of measured costs (bytes):
  /// the median, never below [minCostBytes]; the default with no history.
  static int costFor(GridCostKind kind, List<int> history) {
    if (history.isEmpty) {
      return kind == GridCostKind.heavy
          ? defaultHeavyCostBytes
          : defaultCostBytes;
    }
    final sorted = [...history]..sort();
    final mid = sorted.length ~/ 2;
    final median = sorted.length.isOdd
        ? sorted[mid]
        : ((sorted[mid - 1] + sorted[mid]) / 2).round();
    return math.max(median, minCostBytes);
  }

  /// T_panel: the largest transient this box has measured with the grid up,
  /// or the model's starting value.
  static int panelFor(String? model, List<int> measured) {
    if (measured.isNotEmpty) return measured.reduce(math.max);
    return model?.trim() == 'AppleTV11,1' || model == null || model.trim().isEmpty
        ? a12PanelBytes
        : defaultPanelBytes;
  }

  /// The adaptive cap (design 4.6) for picture number [pictures] + 1.
  static GridAdmission admit({
    required int pictures,
    required int ceiling,
    required Set<int> refusedCounts,
    required int? boxLowestBytes,
    required int costBytes,
    required int panelBytes,
    required int floorBytes,
    bool hot = false,
    bool reducedResources = false,
    int? processAvailableBytes,
    int processFloor = processFloorBytes,
  }) {
    GridAdmission verdict(GridAdmissionVerdict v) => GridAdmission(
          verdict: v,
          pictures: pictures,
          ceiling: ceiling,
          boxLowestBytes: boxLowestBytes,
          costBytes: costBytes,
          panelBytes: panelBytes,
          floorBytes: floorBytes,
          processAvailableBytes: processAvailableBytes,
          processFloorBytes: processFloor,
        );
    if (pictures + 1 > ceiling) return verdict(GridAdmissionVerdict.ceiling);
    if (refusedCounts.any((n) => n <= pictures + 1)) {
      return verdict(GridAdmissionVerdict.decoderRefused);
    }
    if (hot) return verdict(GridAdmissionVerdict.hot);
    if (reducedResources) {
      return verdict(GridAdmissionVerdict.reducedResources);
    }
    // The app's own ceiling (2026-11-13): judged with the same C_next, the
    // box's measured drop, as the nearest figure there is; the watch catches
    // a picture that costs the app more.
    if (processAvailableBytes != null &&
        processAvailableBytes - costBytes < processFloor) {
      return verdict(GridAdmissionVerdict.noRoom);
    }
    if (boxLowestBytes == null) {
      return verdict(GridAdmissionVerdict.admitUnmeasured);
    }
    // Coordinator 2026-10-31, after the TV run (option (b)): T_panel is NOT
    // reserved here. The pre-panel check turns silent pictures into cards
    // before a panel opens, so a reserve here counted the panel twice: cards
    // never came back after a top-menu screen and "Back to 4 pictures" was
    // refused at 451 MB. [panelBytes] is kept for the log and that check.
    return boxLowestBytes - costBytes >= floorBytes
        ? verdict(GridAdmissionVerdict.admit)
        : verdict(GridAdmissionVerdict.noRoom);
  }

  /// The one line for a refused admission.
  static String refusalLine(GridAdmission admission) =>
      switch (admission.verdict) {
        GridAdmissionVerdict.ceiling => GridWords.ceiling(admission.ceiling),
        GridAdmissionVerdict.decoderRefused =>
          GridWords.refusedAtCount(admission.pictures),
        GridAdmissionVerdict.hot => GridWords.tooWarm,
        GridAdmissionVerdict.reducedResources => GridWords.asksForLess,
        GridAdmissionVerdict.noRoom => GridWords.noRoomFor(admission.pictures),
        GridAdmissionVerdict.admit ||
        GridAdmissionVerdict.admitUnmeasured =>
          '',
      };

  /// Whether the next antenna picture is converted by the server:
  /// [processorPicturesNow] pictures already decode on this box (the big
  /// picture counts when it is an antenna channel).
  static bool convertAntenna({
    required int processorPicturesNow,
    int ceiling = processorPicturesOnBox,
  }) =>
      processorPicturesNow >= ceiling;

  /// No first frame in [firstFrameDeadline]. An antenna picture decoding on
  /// this box is fetched again converted, once: the conversion is the
  /// designed fallback for an antenna picture the box does not decode
  /// (design 4.4), and it tells the two causes apart. If the converted one
  /// draws, the box can show that many pictures and only its own decode was
  /// short; a card and a refused count would have been wrong. Measured
  /// 2026-10-31 23:29 local time: N.3 KBBBSWX as the third picture, decoded on the
  /// box beside N.5 on the box and an internet big picture, drew nothing in
  /// 15 s (server: DirectPlay, "stopped playback at 15008 ms"), became the
  /// "couldn't start" card, and count 3 was refused for the session, so no
  /// fourth picture could be added at all. A converted antenna picture (N.1)
  /// had drawn in 3.5 and 3.7 s in that evening's TV runs (uploads 03:00Z
  /// and 03:09Z).
  ///
  /// EVERY PICTURE NOT YET CONVERTED, NOT ONLY AN ANTENNA ONE (the owner
  /// 2026-11-14, the A19: "A picture didn't start earlier so this Apple TV
  /// is staying at 3 for now"). 1234 Monster Jam, an internet channel
  /// fetched direct as the fourth picture, received no byte in 15 s
  /// (`[AVIOReader] Persistent open: no first byte within 15s`) and became a
  /// card with count 4 refused for the session, though the same channel had
  /// played big a minute before and a converted picture beside it drew in
  /// 3.6 s. The cause was the engine's shared connection cap (two pump-fed
  /// pictures per server), not the box's decode, and nothing here can tell
  /// the two apart: so a direct picture of any kind is fetched again
  /// converted, and only a converted one that draws nothing is a card. A
  /// card never refuses a count any more; the grid remembers the channel
  /// and fetches it converted from the start for the rest of the session.
  static GridNoFirstFrame onNoFirstFrame({
    required bool antenna,
    required bool converted,
  }) =>
      converted ? GridNoFirstFrame.card : GridNoFirstFrame.fetchConverted;

  /// The tuner rule (design 6) for one antenna picture. [sharesTuner]: the
  /// channel is already held by this television or being recorded, so it
  /// costs no tuner. [timersRead] false (the bookings could not be read)
  /// counts as a recording due: a tuner is never taken on a guess.
  static GridTunerVerdict tunerVerdict({
    required bool sharesTuner,
    required int tunerCount,
    required int recordingsNow,
    required int otherTelevisions,
    required int ownAntennaHolds,
    required bool recordingDueSoon,
    bool timersRead = true,
  }) {
    if (sharesTuner) return GridTunerVerdict.admit;
    final free =
        tunerCount - recordingsNow - otherTelevisions - ownAntennaHolds;
    if (free <= 0) return GridTunerVerdict.busy;
    if (free == 1 && (recordingDueSoon || !timersRead)) {
      return GridTunerVerdict.reserve;
    }
    return GridTunerVerdict.admit;
  }

  /// Which grid pictures give up their tuner for a recording, in order
  /// (design 6): the newest silent antenna picture first, then the next; the
  /// picture with sound is the last to go. [slots] are (slot id, added at,
  /// antenna, heard, live).
  static List<int> yieldOrder(List<GridSlotFacts> slots) {
    final antenna = slots.where((s) => s.antenna && s.live).toList();
    final silent = antenna.where((s) => !s.heard).toList()..sort(_newestFirst);
    final heard = antenna.where((s) => s.heard);
    return [for (final s in silent) s.id, for (final s in heard) s.id];
  }

  /// Which live grid picture becomes a card first when the box is short
  /// (design 9): the most recently added silent one.
  static int? firstToDemote(List<GridSlotFacts> slots) {
    final silent = slots.where((s) => s.live && !s.heard).toList()
      ..sort(_newestFirst);
    return silent.isEmpty ? null : silent.first.id;
  }

  /// Heat or tvOS asking for less: the grid goes down to the picture with
  /// sound plus one (design 4.6). The big picture always stays (it is the
  /// host's own); of the grid's own pictures this keeps the heard one, or
  /// the most recently heard, or the first added. Returns the ids to keep.
  static Set<int> keepWhenConstrained(List<GridSlotFacts> slots) {
    final live = slots.where((s) => s.live).toList();
    if (live.isEmpty) return const <int>{};
    final heard = live.where((s) => s.heard);
    if (heard.isNotEmpty) return {heard.first.id};
    final byHeard = live.where((s) => s.lastHeard != null).toList()
      ..sort((a, b) => b.lastHeard!.compareTo(a.lastHeard!));
    if (byHeard.isNotEmpty) return {byHeard.first.id};
    live.sort((a, b) => _newestFirst(b, a));
    return {live.first.id};
  }

  /// Newest first: by when it was added, then by the order it was added in
  /// (two added within the same instant).
  static int _newestFirst(GridSlotFacts a, GridSlotFacts b) {
    final byTime = b.addedAt.compareTo(a.addedAt);
    return byTime != 0 ? byTime : b.sequence.compareTo(a.sequence);
  }
}

/// What the ordering rules need to know about one grid picture.
class GridSlotFacts {
  const GridSlotFacts({
    required this.id,
    required this.addedAt,
    required this.antenna,
    required this.heard,
    required this.live,
    this.lastHeard,
    this.sequence = 0,
  });

  final int id;

  /// The order it was added in this session (a tie-break for [addedAt]).
  final int sequence;
  final DateTime addedAt;
  final bool antenna;
  final bool heard;
  final bool live;
  final DateTime? lastHeard;
}
