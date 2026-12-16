import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../widgets/adaptive/sf_symbol.dart';
import '../../../../widgets/bounded_network_image.dart';
import '../../../../widgets/resilient_network_image.dart';

/// The key on the glyph a [DetailPersonAvatar] draws when it has no photo to
/// show, for tests.
const detailPersonAvatarGlyphKey = ValueKey<String>('detail-person-avatar-glyph');

/// A round photo of a person, an artist or an author that is never blank.
///
/// The detail screens drew these as a [CircleAvatar] with `backgroundImage`.
/// That property has no error or retry hook in Flutter at all, so a photo
/// that failed or stalled mid-fetch showed an empty grey disc forever, not
/// even the glyph a missing photo already got. The cast row was fixed for
/// exactly that on 2026-09-22 (the owner: "all of the actors are not loading");
/// this is the same fix, shared, for the person page, the artist page, the
/// book author header and the modern person hero.
///
/// A missing photo, a failed one and a stalled one all show the glyph.
/// The photo is drawn through [ResilientNetworkImage], so it is never
/// re-parented and a late answer still paints over the glyph; it is offline
/// aware the way `offlineAwareImageProvider` was.
class DetailPersonAvatar extends StatelessWidget {
  const DetailPersonAvatar({
    super.key,
    required this.radius,
    required this.imageUrl,
    this.icon = Icons.person,
    this.iconSize,
    this.backgroundColor,
    this.iconColor,
  });

  final double radius;

  /// Null when there is no photo at all.
  final String? imageUrl;

  /// What the disc shows with no photo: a person, or a note for an artist.
  final IconData icon;

  /// Defaults to 80% of the radius, which is what every site used.
  final double? iconSize;

  /// The disc behind the photo. Defaults to the theme's own text colour at
  /// 10%, which is the white 10% these sites drew under the default theme.
  final Color? backgroundColor;

  /// The glyph's colour. Defaults to the theme's text colour at 54%.
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final diameter = radius * 2;
    final url = imageUrl;
    Widget glyph(BuildContext _) => Center(
      key: detailPersonAvatarGlyphKey,
      child: AdaptiveIcon(
        icon,
        color: iconColor ?? AppColorScheme.onSurface.withValues(alpha: 0.54),
        size: iconSize ?? radius * 0.8,
      ),
    );
    return ClipOval(
      child: SizedBox(
        width: diameter,
        height: diameter,
        child: ColoredBox(
          color:
              backgroundColor ??
              AppColorScheme.onSurface.withValues(alpha: 0.1),
          child: url == null || url.isEmpty
              ? glyph(context)
              : ResilientNetworkImage(
                  imageUrl: url,
                  fit: BoxFit.cover,
                  memCacheWidth: BoundedNetworkImage.cacheWidthFor(
                    diameter,
                    MediaQuery.devicePixelRatioOf(context),
                  ),
                  placeholderBuilder: glyph,
                ),
        ),
      ),
    );
  }
}
