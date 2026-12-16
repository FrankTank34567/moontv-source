/// What the guide and Home need from "Two pictures", in one place, so each
/// of their hooks is one marked line
/// (lib/playback/two_pictures/two_pictures_controller.dart).
///
/// Nothing here makes the controller: a screen with nothing playing has none,
/// and then nothing is offered.
library;

import 'dart:async';

import 'package:flutter/widgets.dart';

import '../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../playback/grid/grid_controller.dart';
import '../../../playback/two_pictures/two_pictures_controller.dart';
import '../../../playback/two_pictures/two_pictures_policy.dart';
import '../../widgets/live_tv/program_action_model.dart';
import 'guide_preview_surface.dart';

abstract final class TwoPicturesGuide {
  static TwoPicturesController? get _c => TwoPicturesController.maybeInstance;

  /// The multi-picture grid, when a host has made one.
  static GridController? get _g => GridController.maybeInstance;
  static bool get _gridActive {
    final g = _g;
    return g != null && (g.isUp || g.isPicking);
  }

  /// Whether a player screen is up that can take a small picture.
  static bool get offered => _c?.canOffer ?? false;

  /// Row 1b of the action list for a programme on [channelId]: nothing
  /// unless something is playing to put it beside; the same words for
  /// the row the corner preview is showing; nothing for the big picture's
  /// own channel or the one already small.
  static SmallPictureOffer offerFor(String channelId) {
    final c = _c;
    if (c == null || !c.canOffer || channelId.isEmpty) {
      return SmallPictureOffer.none;
    }
    // The grid is up: the guide's Select changes its highlighted picture,
    // and the hold menu offers "Add to the pictures" while there is a free
    // tile and the channel is not on screen already.
    final g = _g;
    if (g != null && g.isUp) {
      // While there is room for one more picture (the add tile itself is
      // drawn only where the pictures leave a square free).
      if (g.pictureCount >= g.ceiling) return SmallPictureOffer.none;
      if (g.host?.bigChannel?.id == channelId ||
          g.slots.any((s) => s.channel.id == channelId)) {
        return SmallPictureOffer.none;
      }
      return SmallPictureOffer.addToPictures;
    }
    if (_gridActive) return SmallPictureOffer.none;
    if (c.host?.bigChannel?.id == channelId) return SmallPictureOffer.none;
    if (c.isUp && c.smallChannel?.id == channelId) {
      return SmallPictureOffer.none;
    }
    return GuidePreviewSurface.previewChannelId.value == channelId
        ? SmallPictureOffer.keepOnScreen
        : SmallPictureOffer.watchInSmallPicture;
  }

  /// "Watch in the small picture" chosen for
  /// [channel]. The guide closes after it either way.
  static void watchSmall(GuideChannel channel, {required bool keep}) {
    final c = _c;
    if (c == null) return;
    unawaited(c.showSmall(
      SmallPictureChannel.fromGuideChannel(channel),
      via: keep ? 'keep' : 'guide',
    ));
  }

  /// "Add to the pictures" chosen for [channel] while the grid is up. The
  /// guide closes after it.
  static void addToPictures(GuideChannel channel) {
    final g = _g;
    if (g == null) return;
    unawaited(g.addChannel(SmallPictureChannel.fromGuideChannel(channel),
        via: 'guide-menu'));
  }

  /// A guide opened to pick the small picture ("Add a second picture").
  static bool get picking =>
      (_c?.isPicking ?? false) || (_g?.isPicking ?? false);

  /// The guide was asked to watch [channel]. True when it was taken for the
  /// small picture instead; the guide then closes without tuning.
  static bool takePick(GuideChannel? channel) {
    // GRID (decision 10): with the grid up, Select in the guide changes the
    // highlighted picture, or adds the one being picked; the big picture's
    // own channel is tuned as always.
    final g = _g;
    if (g != null && channel != null && _gridActive) {
      return g.takePick(SmallPictureChannel.fromGuideChannel(channel));
    }
    final c = _c;
    if (c == null || channel == null || !c.isPicking) return false;
    // The big picture's own channel: that is "keep things as they are",
    // and the guide's ordinary Select (a tune to the same channel, which
    // does nothing) says so.
    if (c.host?.bigChannel?.id == channel.id) {
      c.endPick();
      return false;
    }
    return c.takePick(SmallPictureChannel.fromGuideChannel(channel));
  }

  /// The guide is going away; a pick not made is a pick cancelled.
  static void guideClosed() {
    _c?.endPick();
    _g?.endPick();
  }

  /// The heading line for a picking guide.
  static String get pickHeading => (_g?.isPicking ?? false)
      ? _g!.pickHeading
      : TwoPicturesWords.pickTheSmallPicture;

  /// Closes the guide the way it closes after a choice: the host's close for
  /// the guide drawn in place, a pop for the guide as a route.
  static void closeGuide(
    BuildContext context, {
    required bool embedded,
    VoidCallback? onClose,
  }) {
    if (embedded) {
      onClose?.call();
      return;
    }
    final navigator = Navigator.of(context);
    if (navigator.canPop()) navigator.pop();
  }
}
