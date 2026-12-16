/// The part of "Two pictures" every Apple TV player screen shares, so the
/// hooks in the two hosts (live TV, and films, episodes and recordings) stay a
/// few marked lines each: the host names its big picture and how to re-tune,
/// mute and message; this does the rest.
///
/// Hooks a host adds, each marked `TWO PICTURES` in the host:
///  * `with TwoPicturesHostMixin` and the [TwoPicturesHost] members;
///  * [attachTwoPictures] in initState, [detachTwoPictures] in dispose;
///  * [twoPicturesBigFrame] around its picture (and its paused still);
///  * [twoPicturesSmallLayer] over its picture;
///  * [twoPicturesCleanKey] in its root key handler over clean video;
///  * [twoPicturesDrawerControls] for the drawer's picture row;
///  * [twoPicturesBack] first in its Back handler (2026-09-28: Back lets go
///    of a picked-out small picture, or puts a moving one down);
///  * [twoPicturesRootFocus], and what the small picture makes way for:
///    [twoPicturesBottomClearance], [twoPicturesTopClearance],
///    [twoPicturesBlockedCorners]; [twoPicturesTopBanner] for its top-centre
///    lines, and [twoPicturesCaptionClearance] for its captions.
library;

import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';

import '../../../../platform/pip_service.dart';
import '../../../../util/screen_reader_announce.dart';
import '../../../../util/system_motion.dart';

import '../../../../playback/grid/grid_controller.dart';
import '../../../../playback/tuner_requests.dart';
import '../../../../playback/two_pictures/two_pictures_controller.dart';
import '../../../widgets/oled/oled_shift.dart';
import '../../livetv/overlay/live_sound_cues.dart';
import '../../livetv/overlay/picture_controls.dart';
import '../grid/grid_layer.dart';
import '../grid/grid_picture_menu.dart';
import '../grid/grid_remote.dart';
import 'small_picture_menu.dart';
import 'small_picture_remote.dart';
import 'two_pictures_layer.dart';

mixin TwoPicturesHostMixin<T extends StatefulWidget> on State<T>
    implements TwoPicturesHost {
  TwoPicturesController get twoPictures => TwoPicturesController.instance;

  /// The multi-picture grid (Phase 1), which grows out of two pictures on a
  /// live host. Its hooks ride on this mixin's, so a host needs no more of
  /// its own than [twoPicturesAntennaChannels], [twoPicturesPlayPause] and
  /// [gridTakesTunerRequest].
  GridController get grid => GridController.instance;

  bool get _gridHere => identical(grid.host, this) && grid.isUp;

  /// Whether a second picture of any kind is up for this host: the small
  /// picture, or the grid. The guide's corner preview and CALM!'s breaks
  /// stay off while it is.
  bool get twoPicturesOrGridUp => twoPictures.isUp || _gridHere;

  /// The antenna channels this host knows (id to the name the viewer knows
  /// it by), for the grid's tuner rule. Empty: the rule reads nothing and
  /// only the app's own count of streams applies.
  Map<String, String> get twoPicturesAntennaChannels =>
      const <String, String>{};

  GridRemote? _gridRemote;

  /// False from the moment this host leaves the tree. Two players go in the
  /// same frame when the stack is replaced (a Top Shelf jump, Home made
  /// plain over a channel a trailer took over): the newer one's detach tells
  /// this one, which is still mounted but already out of the tree, and must
  /// not read the screen or mark itself for build then.
  bool _twoPicturesInTree = true;

  @override
  void deactivate() {
    _twoPicturesInTree = false;
    super.deactivate();
  }

  @override
  void activate() {
    super.activate();
    _twoPicturesInTree = true;
  }

  void _onTwoPicturesChanged() {
    if (!mounted || !_twoPicturesInTree) return;
    setState(() {});
    twoPicturesChanged();
  }

  /// Called after every change of the small picture (it opened, closed,
  /// moved, grew). A host that places its captions clear of the small
  /// picture re-places them here when [twoPicturesCaptionClearance] moved.
  void twoPicturesChanged() {}

  SmallPictureRemote? _smallRemote;

  /// The host's root focus node: the small picture stays picked out only
  /// while the ring is on it (or in the small picture's own menu). Null: no
  /// such rule.
  FocusNode? get twoPicturesRootFocus => null;

  /// What stands up from the bottom edge now (the bar, the drawer, the
  /// paused peek): a small picture in a bottom corner rises above it.
  double get twoPicturesBottomClearance => 0;

  /// What hangs from the top edge now (the top menu): a small picture in a
  /// top corner drops below it.
  double get twoPicturesTopClearance => 0;

  /// Corners a card is using right now (the skip card, Next up, CALM!'s mark
  /// and resume control, the record sheet): the small picture goes to the
  /// nearest free corner while it is up.
  Set<SmallPictureCorner> get twoPicturesBlockedCorners =>
      const <SmallPictureCorner>{};

  /// Where the small picture is drawn now in big and small, or null (none
  /// up, side by side, or not drawn).
  SmallPicturePlacement? twoPicturesPlacement({bool visible = true}) {
    final c = twoPictures;
    if (!identical(c.host, this) ||
        !visible ||
        !c.isUp ||
        c.smallChannel == null ||
        c.layout != TwoPicturesLayout.bigAndSmall) {
      return null;
    }
    final screen = MediaQuery.maybeSizeOf(context);
    if (screen == null) return null;
    return TwoPicturesGeometry.placeSmall(
      screen,
      corner: c.corner,
      size: c.size,
      topClearance: twoPicturesTopClearance,
      bottomClearance: twoPicturesBottomClearance,
      blocked: twoPicturesBlockedCorners,
    );
  }

  /// A top-centre line (a toast, the long-pause line) at [top], kept to the
  /// room beside the small picture while it sits in a top corner, so the
  /// line is never drawn over it. A [Positioned] for the host's [Stack].
  Widget twoPicturesTopBanner({
    Key? key,
    required double top,
    required Widget child,
    bool visible = true,
  }) {
    final screen = MediaQuery.maybeSizeOf(context);
    final insets = screen == null
        ? EdgeInsets.zero
        : TwoPicturesGeometry.topBannerInsets(
            screen, twoPicturesPlacement(visible: visible));
    return Positioned(
      key: key,
      top: top,
      left: insets.left,
      right: insets.right,
      child: OledShift(child: Center(child: child)),
    );
  }

  /// How much of the bottom of the screen the captions must stay above
  /// because of the small picture: the height from its top edge down, while
  /// it sits in a bottom corner; 0 otherwise. The captions are drawn by the
  /// big picture's engine, under the small picture, which would hide the
  /// ends of a long line.
  double twoPicturesCaptionClearance({bool visible = true}) {
    final placement = twoPicturesPlacement(visible: visible);
    final screen = MediaQuery.maybeSizeOf(context);
    if (placement == null || placement.corner.isTop || screen == null) {
      return 0;
    }
    return screen.height - placement.rect.top;
  }

  /// Apple's window, as the native side reports it, for a host that did not
  /// follow it before (the film host). The live host keeps its own copy.
  bool twoPicturesPipPossible = false;
  bool twoPicturesInPip = false;
  StreamSubscription<bool>? _pipPossibleSub;
  StreamSubscription<bool>? _pipChangedSub;

  void attachTwoPictures() {
    twoPictures.attachHost(this);
    twoPictures.addListener(_onTwoPicturesChanged);
    grid.attachHost(this);
    grid.addListener(_onTwoPicturesChanged);
    grid.antennaChannels = () => twoPicturesAntennaChannels;
    _gridRemote = GridRemote(
      controller: grid,
      openMenu: openGridPictureMenu,
      refused: LiveSoundCues.edge,
      announce: (line) {
        if (mounted) announceToScreenReader(context, line);
      },
    );
    _smallRemote = SmallPictureRemote(
      controller: twoPictures,
      openMenu: openSmallPictureMenu,
      openSideBySideMenu: openSideBySidePictureMenu,
      refused: LiveSoundCues.edge,
      announce: (line) {
        if (mounted) announceToScreenReader(context, line);
      },
    );
    FocusManager.instance.addListener(_onFocusMoved);
    if (GetIt.instance.isRegistered<PipService>()) {
      final pip = GetIt.instance<PipService>();
      twoPicturesPipPossible = pip.isPipPossible;
      twoPicturesInPip = pip.isInPiP;
      _pipPossibleSub = pip.onPipPossible.listen((v) {
        if (mounted && v != twoPicturesPipPossible) {
          setState(() => twoPicturesPipPossible = v);
        }
      });
      _pipChangedSub = pip.onPiPChanged.listen((v) {
        // Apple's window opened with two pictures up: the small one closes
        // (TwoPicturesController.noteAppleWindow says why).
        if (v && identical(twoPictures.host, this)) {
          twoPictures.noteAppleWindow(active: true);
        }
        if (mounted && v != twoPicturesInPip) {
          setState(() => twoPicturesInPip = v);
        }
      });
    }
  }

  /// The ring left the picture (the bar came up, a skip card or Next up took
  /// it, the top menu, a panel, the guide): the small picture is not picked
  /// out any more. Its own menu holding the ring is the one exception.
  void _onFocusMoved() {
    final c = twoPictures;
    if (!c.smallHighlighted || c.smallMenuOpen) return;
    if (!identical(c.host, this)) return;
    final root = twoPicturesRootFocus;
    if (root == null) return;
    final primary = FocusManager.instance.primaryFocus;
    if (primary == null || identical(primary, root)) return;
    c.clearSmallHighlight(reason: 'focus-moved');
  }

  void detachTwoPictures() {
    FocusManager.instance.removeListener(_onFocusMoved);
    _smallRemote?.dispose();
    _smallRemote = null;
    _gridRemote?.dispose();
    _gridRemote = null;
    grid.removeListener(_onTwoPicturesChanged);
    grid.detachHost(this);
    _messageTimer?.cancel();
    _pipPossibleSub?.cancel();
    _pipChangedSub?.cancel();
    twoPictures.removeListener(_onTwoPicturesChanged);
    twoPictures.detachHost(this);
  }

  /// Picture in Picture from the drawer, for a host without its own toggle.
  void toggleTwoPicturesPip() {
    if (!GetIt.instance.isRegistered<PipService>()) return;
    unawaited(GetIt.instance<PipService>().togglePictureInPicture());
  }

  /// The one line a refusal or a close leaves, for a host without a toast of
  /// its own (the film host): top centre, where the live host's toasts are,
  /// held six seconds (longer under VoiceOver) and read out.
  String? twoPicturesMessage;
  Timer? _messageTimer;

  @override
  void showTwoPicturesMessage(String text) {
    if (!mounted) return;
    _messageTimer?.cancel();
    setState(() => twoPicturesMessage = text);
    announceToScreenReader(context, text);
    _messageTimer = Timer(
      timeBoxedHold(context, const Duration(seconds: 6)),
      () {
        if (mounted) setState(() => twoPicturesMessage = null);
      },
    );
  }

  /// The host's picture, full screen or in the left half.
  Widget twoPicturesBigFrame(Widget picture) =>
      TwoPicturesBigFrame(controller: twoPictures, grid: grid, child: picture);

  /// THE HOST'S FAILURE CARD STAYS IN ITS PICTURE'S SQUARE (the owner 2026-11-14,
  /// the four-picture grid with the Lakeside State game on BTN: "every now
  /// and then I get a full screen Internet channel isn't working message").
  /// The card was the big picture's own (`PlaybackFailureController`,
  /// channelDown on an internet source), drawn full screen over every
  /// square. With the grid or two pictures up it is now drawn in the big
  /// picture's square only: the same card, scaled down whole and clipped to
  /// the square, and in big and small with the small picture's corner left
  /// clear. The other pictures go on playing, unobstructed. Full screen only
  /// when the whole screen is that one picture.
  ///
  /// [card] is the host's `PlaybackFailureOverlay` (a full-screen widget for
  /// the host's Stack); the result is still a child for that Stack.
  Widget twoPicturesFailureFrame(Widget card) {
    final gridUp = _gridHere;
    final twoUp = identical(twoPictures.host, this) && twoPictures.isUp;
    if (!gridUp && !twoUp) return card;
    final c = twoPictures;
    return TwoPicturesBigFrame(
      controller: c,
      grid: grid,
      child: InSquareFailureCard(
        // Big and small: the big picture's square is the whole screen, with
        // the small picture over it in its corner.
        keepClear: !gridUp && c.layout == TwoPicturesLayout.bigAndSmall
            ? c.smallRect
            : null,
        child: card,
      ),
    );
  }

  /// The small picture, drawn over the host's picture. [visible] false while
  /// the host has the guide drawn in place.
  ///
  /// The multi-picture grid draws here too, under the small picture's
  /// layer (the two are never up together: the grid takes the small
  /// picture over).
  Widget twoPicturesSmallLayer({required bool visible}) => Stack(
        fit: StackFit.expand,
        children: [
          if (identical(grid.host, this))
            GridLayer(
              controller: grid,
              visible: visible,
              bigChannelId: bigChannel?.id,
            ),
          // Only the host the small picture belongs to draws it, as the
          // grid above (the owner 2026-11-14: the small square black, whatever
          // played in it, while the big one played). Two players can be on
          // the stack at once (the channel Home was opened over, and the
          // one under it), and the small picture's engine draws into ONE
          // native view, which each platform view of its type took when it
          // was made: a second layer in the player underneath could take
          // it, leaving the square on screen black over a picture that
          // plays. That layer also told the controller it was covered
          // whenever it built (its route is not the current one).
          if (identical(twoPictures.host, this))
            SmallPictureLayer(
              controller: twoPictures,
              visible: visible,
              bigLabel: bigChannel?.label ?? twoPicturesBigLabel,
              bigChannelId: bigChannel?.id,
              message: twoPicturesMessage,
              topClearance: twoPicturesTopClearance,
              bottomClearance: twoPicturesBottomClearance,
              blockedCorners: twoPicturesBlockedCorners,
            ),
        ],
      );

  /// The big picture's name when it is not a channel (a film's title).
  String? get twoPicturesBigLabel => null;

  /// Over clean video: big and small, the small picture picked out with Up
  /// ([SmallPictureRemote]); side by side, Left, Right and Select. True when
  /// the press was taken.
  bool twoPicturesCleanKey(KeyEvent event) {
    // The grid first: while it is up the arrows, Select and a hold are its.
    if (_gridHere && (_gridRemote?.handleKey(event) ?? false)) return true;
    if (!identical(twoPictures.host, this)) return false;
    if (_smallRemote?.handleKey(event) ?? false) return true;
    return twoPictures.handleCleanKey(event);
  }

  /// Back, asked first by the host's Back handler: lets go of a picked-out
  /// small picture, or puts a moving one down. True when it was taken. Silent,
  /// like the bar going away: nothing changed but where the highlight is.
  bool twoPicturesBack() {
    if (_gridHere && (_gridRemote?.back() ?? false)) return true;
    if (!identical(twoPictures.host, this)) return false;
    return _smallRemote?.back() ?? false;
  }

  /// The small picture's press-and-hold menu (small_picture_menu.dart).
  void openSmallPictureMenu() {
    final c = twoPictures;
    if (!c.smallHighlighted) return;
    _openSmallMenu();
  }

  /// Side by side, a hold on the highlighted picture: its menu (the owner,
  /// 2026-11-22: holding Select is always that picture's menu).
  void openSideBySidePictureMenu(PictureSlot slot) {
    final c = twoPictures;
    if (!mounted || !c.isUp || c.layout != TwoPicturesLayout.sideBySide) {
      return;
    }
    bool stillSideBySide() =>
        c.isUp && c.layout == TwoPicturesLayout.sideBySide;
    if (slot == PictureSlot.small) {
      _openSmallMenu(stillAbout: stillSideBySide);
      return;
    }
    final big = bigChannel;
    unawaited(showSmallPictureMenu(
      context,
      controller: c,
      title: big?.label ?? twoPicturesBigLabel ?? SmallPictureMenuWords.bigSubtitle,
      stillAbout: stillSideBySide,
      items: () => bigPictureMenuItems(
        canSwap: c.canSwap,
        onFullScreen: () => unawaited(c.closeSmall()),
        onClose: () => unawaited(() async {
          await c.swap();
          await c.closeSmall();
        }()),
      ),
    ).then((_) => WidgetsBinding.instance.ensureVisualUpdate()));
  }

  void _openSmallMenu({bool Function()? stillAbout}) {
    final c = twoPictures;
    final channel = c.smallChannel;
    if (!mounted || channel == null) return;
    unawaited(showSmallPictureMenu(
      context,
      controller: c,
      title: channel.label,
      stillAbout: stillAbout,
      items: () => smallPictureMenuItems(
        canSwap: c.canSwap,
        soundOnSmall: c.soundChosenForSmall,
        size: c.size,
        pictureInPicturePossible: twoPicturesPipPossible,
        onSwap: () => unawaited(c.swap()),
        // This picture alone: it becomes the big one, the other closes.
        onFullScreen: () => unawaited(() async {
          await c.swap();
          await c.closeSmall();
        }()),
        onToggleSound: () => unawaited(c.hearSmall(!c.soundChosenForSmall)),
        onChangeChannel: () {
          c.clearSmallHighlight(reason: 'pick');
          c.beginPick();
        },
        onMove: () {
          if (c.beginMove() && mounted) {
            announceToScreenReader(context, TwoPicturesLabels.moveHint);
          }
        },
        onToggleSize: c.toggleSize,
        onSideBySide: () =>
            unawaited(c.setLayout(TwoPicturesLayout.sideBySide)),
        onPictureInPicture: () {
          c.clearSmallHighlight(reason: 'apple-window');
          toggleTwoPicturesPip();
        },
        onClose: () => unawaited(c.closeSmall()),
      ),
    ).then((_) {
      // Closed. If something else took the ring while it was open (a skip
      // card), the small picture is not picked out any more; checked after
      // the frame, once the ring has landed wherever the close put it.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _onFocusMoved();
      });
      WidgetsBinding.instance.ensureVisualUpdate();
    }));
  }

  /// Play/Pause over the grid: nothing pauses there; one line says how.
  /// True when the press was taken (the host then does nothing else).
  bool twoPicturesPlayPause() => _gridHere && grid.playPause();

  /// A recording needs a tuner: the grid gives up one of its own antenna
  /// pictures first (newest silent one). True when it answered; the host
  /// then asks nothing.
  bool gridTakesTunerRequest(TunerRequest req) =>
      _gridHere && grid.takeTunerRequest(req);

  /// A grid picture's press-and-hold menu (grid_picture_menu.dart).
  void openGridPictureMenu(int tile) {
    if (!mounted || !_gridHere) return;
    unawaited(showGridPictureMenu(context, controller: grid, tile: tile)
        .then((_) => WidgetsBinding.instance.ensureVisualUpdate()));
  }

  /// The drawer's picture row for this host now.
  List<PictureControl> twoPicturesDrawerControls({
    required bool pictureInPicturePossible,
    required bool inPictureInPicture,
    required VoidCallback onTogglePictureInPicture,
  }) {
    final c = twoPictures;
    final hosted = identical(c.host, this);
    return buildPictureControls(
      twoPicturesOffered: hosted && c.canOffer,
      twoPicturesUp: hosted && c.isUp,
      canSwap: hosted && c.canSwap,
      layout: c.layout,
      pictureInPicturePossible: pictureInPicturePossible,
      inPictureInPicture: inPictureInPicture,
      onAddSecondPicture: c.beginPick,
      onSwap: () => unawaited(c.swap()),
      onToggleLayout: () => unawaited(c.toggleLayout()),
      onCloseSmallPicture: () => unawaited(c.closeSmall()),
      onTogglePictureInPicture: onTogglePictureInPicture,
      backToPictures: identical(grid.host, this) ? grid.backToCount : null,
      onBackToPictures: () => unawaited(grid.backToPictures()),
      canAddThirdPicture: identical(grid.host, this) && grid.canAddThird,
      onAddThirdPicture: grid.beginAddPick,
    );
  }
}
