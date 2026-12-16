import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../seerr_download_progress_bar.dart';

/// The caption under a poster in the requests grid.
///
/// The grid sizes its tiles before layout, so the caption has a fixed
/// reservation rather than a measured height. Keeping the caption here, next
/// to that number, is what lets a test catch the two drifting apart.
class SeerrRequestTileCaption extends StatelessWidget {
  final String title;
  final String requestedBy;
  final String date;
  final double scale;

  /// Fills the fixed status slot: the download bar or the status pill.
  final Widget status;

  final List<Widget> actions;

  const SeerrRequestTileCaption({
    super.key,
    required this.title,
    required this.requestedBy,
    required this.date,
    required this.scale,
    required this.status,
    this.actions = const [],
  });

  /// Height a tile reserves beyond its poster at scale 1 and the OS default
  /// text size.
  ///
  /// Sized for the fullest caption, which is a pending request a manager can
  /// approve or decline: inset, title, status slot, requester, date and the
  /// action row, with a few pixels over for font line heights. Use
  /// [reservedHeightFor] rather than this: a reader who has turned the OS text
  /// size up needs more than this, and this number knows nothing about that.
  static const double reservedHeight = 150;

  static const double _titleFontSize = 14;
  static const double _metaFontSize = 12;

  /// The font size the caption's action buttons draw their label at, and the
  /// box they draw it in.
  static const double _actionFontSize = 12.5;
  static const double _actionIconSize = 16;
  static const double _actionMinHeight = 32;
  static const double _actionVerticalPadding = 6;

  /// The caption's styles leave [TextStyle.height] unset, so a line box is
  /// whatever the font's own metrics make it -- around 1.17 for the fonts this
  /// app ships, and half again the font size for others. Deliberately generous
  /// rather than exact: at the default text size the reservation is [
  /// reservedHeight] anyway, so the slack costs nothing, and past that a few
  /// spare pixels beat a clipped caption.
  static const double _lineHeightFactor = 1.5;

  static const double _statusSlotHeight = 26;

  /// The status slot: [_statusSlotHeight], or the download bar's own height
  /// when that is taller.
  ///
  /// The bar's label reads the theme's `labelMedium`, which the Apple TV text
  /// floor raises from 12 to 16. At 26 the slot held a 12 pt label, the gap
  /// and the track exactly; with the floored label the column ran 5 or more
  /// pixels past the slot on every downloading tile, and further at a larger
  /// text size, which the fixed number never knew about.
  static double _statusSlot(BuildContext context, double scale) => math.max(
    _statusSlotHeight * scale,
    SeerrDownloadProgressBar.heightFor(context, scale: scale),
  );
  static const double _padTop = 8;
  static const double _padBottom = 10;
  static const double _gapAfterTitle = 4;
  static const double _gapAfterStatus = 4;
  static const double _gapBeforeActions = 6;

  /// The height a tile has to reserve beyond its poster for the caption to
  /// fit, at [scale] and at the OS text size in force.
  ///
  /// The insets and the status slot are logical pixels and the text is
  /// text-scaled, so neither number can stand in for the other. Sized for the
  /// fullest caption so every tile in a row keeps its poster level, and never
  /// shorter than [reservedHeight] so the layout only changes when the text
  /// needs the room.
  static double reservedHeightFor(
    BuildContext context, {
    required double scale,
  }) {
    final scaler = MediaQuery.textScalerOf(context);
    double line(double fontSize) =>
        scaler.scale(fontSize * scale) * _lineHeightFactor;
    final actionContent = math.max(
      _actionIconSize * scale,
      line(_actionFontSize),
    );
    final actions = math.max(
      _actionMinHeight * scale,
      actionContent + _actionVerticalPadding * 2 * scale,
    );
    final caption =
        (_padTop + _padBottom) * scale +
        line(_titleFontSize) +
        _gapAfterTitle * scale +
        _statusSlot(context, scale) +
        _gapAfterStatus * scale +
        line(_metaFontSize) +
        line(_metaFontSize) +
        _gapBeforeActions * scale +
        actions;
    return math.max(reservedHeight * scale, caption);
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = AppColorScheme.onSurface;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        10 * scale,
        _padTop * scale,
        10 * scale,
        _padBottom * scale,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: TextStyle(
              color: onSurface,
              fontSize: _titleFontSize * scale,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: _gapAfterTitle * scale),
          // Fixed height. The bar is taller than a status word and the poster
          // takes what the caption leaves, so reserve one height to keep
          // posters level across a row.
          SizedBox(
            height: _statusSlot(context, scale),
            width: double.infinity,
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: status,
            ),
          ),
          SizedBox(height: _gapAfterStatus * scale),
          Text(
            requestedBy,
            style: TextStyle(
              color: onSurface.withValues(alpha: 0.54),
              fontSize: _metaFontSize * scale,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          if (date.isNotEmpty)
            Text(
              date,
              style: TextStyle(
                color: onSurface.withValues(alpha: 0.38),
                fontSize: _metaFontSize * scale,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          if (actions.isNotEmpty) ...[
            SizedBox(height: _gapBeforeActions * scale),
            Row(children: actions),
          ],
        ],
      ),
    );
  }
}
