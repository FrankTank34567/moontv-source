import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../../data/utils/house_space_words.dart';

/// The house's media storage, at the top of the Recording Manager (the owner,
/// 2026-10-17: "should also show a bar and percentage of total space
/// used/available for media").
///
/// One line and one bar: "Media storage: 62% used · 1.4 TB free of 3.7 TB".
/// The numbers are the server's own measurement of the disk(s) the library
/// and the recordings live on. The thin mark on the bar is where the clearing
/// starts (the recordings trash's floor, 600 GB free): past it, deleted
/// recordings are emptied and old ones may be removed to make room. The bar
/// turns amber when the server calls it getting full and red when full, and
/// the server's sentence says why; colour is never the only signal.
class HouseStorageBar extends StatelessWidget {
  final HouseStorage storage;

  const HouseStorageBar({super.key, required this.storage});

  /// The fill colour for [state]: the accent while there is room.
  static Color fillFor(String state) => switch (state) {
        'full' => AppColorScheme.statusError,
        'getting-full' => AppColorScheme.statusPending,
        _ => AppColorScheme.accent,
      };

  @override
  Widget build(BuildContext context) {
    final used = storage.usedPercent.clamp(0, 100) / 100;
    final floor = storage.floorBytes;
    // Where on the bar "free = floor" falls: used share at that point.
    final floorAt = floor == null || storage.totalBytes <= 0
        ? null
        : (1 - floor / storage.totalBytes).clamp(0.0, 1.0).toDouble();
    final height = (AppTypography.fontSizeXs * 0.45).clamp(5.0, 12.0).toDouble();
    final note = storage.note;
    final line = storageLine(storage);
    return Semantics(
      label: note == null ? line : '$line. $note',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            line,
            style: TextStyle(
              color: AppColorScheme.onSurface.withValues(alpha: 0.8),
              fontSize: AppTypography.fontSizeSm,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          SizedBox(
            height: height,
            child: LayoutBuilder(
              builder: (context, box) => Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(height),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          ColoredBox(
                            color: AppColorScheme.onSurface
                                .withValues(alpha: 0.14),
                          ),
                          FractionallySizedBox(
                            key: const ValueKey<String>('house-storage-fill'),
                            alignment: Alignment.centerLeft,
                            widthFactor: used,
                            child: ColoredBox(color: fillFor(storage.state)),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (floorAt != null)
                    Positioned(
                      key: const ValueKey<String>('house-storage-floor'),
                      left: (box.maxWidth * floorAt - 1).clamp(0.0, box.maxWidth),
                      top: -3,
                      bottom: -3,
                      width: 2,
                      child: ColoredBox(
                        color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                      ),
                    ),
                ],
              ),
            ),
          ),
          if (note != null) ...[
            const SizedBox(height: 6),
            Text(
              note,
              style: TextStyle(
                color: storage.state == 'full'
                    ? AppColorScheme.statusError
                    : AppColorScheme.onSurface.withValues(alpha: 0.75),
                fontSize: AppTypography.fontSizeXs,
                height: 1.3,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
