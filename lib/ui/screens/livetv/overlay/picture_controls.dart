/// The picture controls of the expanded drawer: "Two pictures" and Apple's
/// "Picture in Picture", on every player (live TV, recordings, films and
/// episodes).
///
/// the owner, 2026-09-27: *"Put Picture in Picture in the expanded drawer"*, with
/// the "Two pictures" entry beside it, easy to find and not the last item on
/// a long row. This replaces the old place (Down, Down, then right to the
/// last button of the control row, on live TV only).
///
/// WHERE. The first row of the drawer's own content, directly under the
/// control row: one Down from the controls once the drawer is out, before
/// the description. Its own row, never the tail of another one.
///
/// ORDER, and why:
///  * With one picture: **Add a second picture**, then **Picture in
///    Picture**. The first is the thing this app draws itself and works on
///    every channel pair the box allows, antenna included; Apple's window
///    works only where Apple's player draws the picture, and it is the one
///    control that sends the picture out of the app and changes what the TV
///    button does (spec section 4, Use D), so it goes last, as the old row
///    had it for the same reason.
///  * With two pictures: **Swap**, then **Side by side** (or **Big and
///    small**), then **Close the small picture**, then Picture in Picture.
///    Apple's Multiview and YouTube TV both make "make this one the main
///    picture" the primary action on a multiview and put removing one behind
///    it (spec section 2.2 and 2.4); TiVo's rule is that the first row is
///    what the viewer most likely came for (TIVO-DESIGN-PRINCIPLES, and the owner's
///    2026-09-13 contextual table for the action list). Close ends something
///    the viewer chose, so it is never first, and it is never the only
///    thing on the row either.
///
/// WORDS. "Two pictures" is ours; "Picture in Picture" is Apple's own name
/// for its window (Apple TV User Guide), so the two never share a name
/// (question 7). Never "PiP", "stream" or "tuner" (STANDING-RULES 13).
library;

import 'package:flutter/material.dart';

import '../../../../playback/grid/grid_policy.dart';
import '../../../../playback/two_pictures/two_pictures_controller.dart';

enum PictureControlId {
  /// The multi-picture grid, remembered after Select ("Back to 4 pictures").
  backToPictures,
  addSecondPicture,
  /// Two pictures up: the grid's third picture.
  addThirdPicture,
  swap,
  sideBySide,
  bigAndSmall,
  closeSmallPicture,
  pictureInPicture,
  closePictureInPicture,
}

/// One button of the drawer's picture row.
@immutable
class PictureControl {
  const PictureControl({
    required this.id,
    required this.label,
    required this.icon,
    required this.onSelect,
  });

  final PictureControlId id;
  final String label;
  final IconData icon;
  final VoidCallback onSelect;

  @override
  String toString() => 'PictureControl(${id.name}, "$label")';
}

// TODO(l10n): plain English until AppLocalizations is regenerated in a
// change of its own, as the old Picture in Picture control was.
abstract final class PictureControlWords {
  static const String addSecondPicture = 'Add a second picture';
  static const String swap = 'Swap';
  static const String sideBySide = 'Side by side';
  static const String bigAndSmall = 'Big and small';
  static const String closeSmallPicture = 'Close the small picture';
  static const String pictureInPicture = 'Picture in Picture';
  static const String closePictureInPicture = 'Close Picture in Picture';
}

/// The row, in order, for what is true now. Empty when there is nothing to
/// offer (a box that draws one picture, on a channel Apple's window cannot
/// take): then the drawer has no picture row at all, never a dead button.
List<PictureControl> buildPictureControls({
  required bool twoPicturesOffered,
  required bool twoPicturesUp,
  required bool canSwap,
  required TwoPicturesLayout layout,
  required bool pictureInPicturePossible,
  required bool inPictureInPicture,
  required VoidCallback onAddSecondPicture,
  required VoidCallback onSwap,
  required VoidCallback onToggleLayout,
  required VoidCallback onCloseSmallPicture,
  required VoidCallback onTogglePictureInPicture,
  int? backToPictures,
  bool canAddThirdPicture = false,
  VoidCallback? onBackToPictures,
  VoidCallback? onAddThirdPicture,
}) {
  final row = <PictureControl>[];
  // MULTI-PICTURE GRID (design 8, decision 3): after Select took one picture
  // full screen, the row's first button brings the others back for 30
  // minutes.
  if (backToPictures != null && onBackToPictures != null) {
    row.add(PictureControl(
      id: PictureControlId.backToPictures,
      label: GridWords.backToPictures(backToPictures),
      icon: Icons.grid_view_rounded,
      onSelect: onBackToPictures,
    ));
  }
  if (twoPicturesUp) {
    if (canSwap) {
      row.add(PictureControl(
        id: PictureControlId.swap,
        label: PictureControlWords.swap,
        icon: Icons.swap_horiz_rounded,
        onSelect: onSwap,
      ));
    }
    row.add(layout == TwoPicturesLayout.bigAndSmall
        ? PictureControl(
            id: PictureControlId.sideBySide,
            label: PictureControlWords.sideBySide,
            icon: Icons.view_column_rounded,
            onSelect: onToggleLayout,
          )
        : PictureControl(
            id: PictureControlId.bigAndSmall,
            label: PictureControlWords.bigAndSmall,
            icon: Icons.featured_video_outlined,
            onSelect: onToggleLayout,
          ));
    if (canAddThirdPicture && onAddThirdPicture != null) {
      row.add(PictureControl(
        id: PictureControlId.addThirdPicture,
        label: GridWords.addThirdPicture,
        icon: Icons.grid_view_rounded,
        onSelect: onAddThirdPicture,
      ));
    }
    row.add(PictureControl(
      id: PictureControlId.closeSmallPicture,
      label: PictureControlWords.closeSmallPicture,
      icon: Icons.close_rounded,
      onSelect: onCloseSmallPicture,
    ));
  } else if (twoPicturesOffered) {
    row.add(PictureControl(
      id: PictureControlId.addSecondPicture,
      label: PictureControlWords.addSecondPicture,
      icon: Icons.add_to_queue_rounded,
      onSelect: onAddSecondPicture,
    ));
  }
  if (inPictureInPicture) {
    row.add(PictureControl(
      id: PictureControlId.closePictureInPicture,
      label: PictureControlWords.closePictureInPicture,
      icon: Icons.picture_in_picture_rounded,
      onSelect: onTogglePictureInPicture,
    ));
  } else if (pictureInPicturePossible) {
    row.add(PictureControl(
      id: PictureControlId.pictureInPicture,
      label: PictureControlWords.pictureInPicture,
      icon: Icons.picture_in_picture_alt_outlined,
      onSelect: onTogglePictureInPicture,
    ));
  }
  return row;
}
