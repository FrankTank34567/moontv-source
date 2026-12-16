import 'package:get_it/get_it.dart';

import '../../ui/navigation/destinations.dart';
import '../../util/mtv_probe.dart';
import 'deep_link_service.dart';
import 'log_service.dart';

/// One line about a Top Shelf tile, with no id in it: to the probes, and to
/// the diagnostic log, which a release build keeps when the person has
/// switched it on (Settings), so a report from the build the household
/// runs says what became of a tile. Until 2026-12-06 a release build said
/// nothing at all, and a refused tile looked exactly like a tile never sent.
void logShelfLink(String message) {
  mtvProbe('MTV-LINK $message');
  if (!GetIt.instance.isRegistered<LogService>()) return;
  GetIt.instance<LogService>().log(
    LogCategory.general,
    'Top Shelf: $message',
    level: LogLevel.info,
  );
}

/// What a Top Shelf tile does when it is chosen.
enum ShelfLinkKind {
  /// A film, an episode, a recording, a show: its page opens and plays at
  /// once, the way Play on a Home card does (`playItemFromCard`).
  play,

  /// A channel or an airing on it (On Now, Live sports, CALM!): the channel
  /// is tuned.
  tune,

  /// Something that is not played (a folder, a photo): its page.
  page,

  /// An emergency alert: its details, never a stream.
  alert,
}

/// One of the Top Shelf's own `moonfin://` links, resolved.
///
/// the owner, 2026-12-06: "None of the Apple TV top row shortcuts actually go to
/// the show they point to, the user just lands on the home page with that
/// show selected. They should go straight into playback". So every tile that
/// can play plays, whichever of the two actions tvOS used: Select (the
/// tile's `displayAction`) and Play/Pause (its `playAction`). A shelf
/// written by an older build carries `moonfin://item` on Select, and that
/// plays too: on the Apple TV nothing but the shelf sends this app a URL.
///
/// Apple, Human Interface Guidelines, Top Shelf: show content "letting
/// people resume media playback or jump back into active gameplay".
/// https://developer.apple.com/design/human-interface-guidelines/top-shelf
class ShelfLink {
  const ShelfLink({
    required this.kind,
    required this.route,
    this.userId,
    this.serverId,
  });

  final ShelfLinkKind kind;

  /// The in-app route that does it.
  final String route;

  /// The profile whose shelf it is (the app writes the shelf for whoever is
  /// watching). Null on a shelf written before 2026-12-06.
  final String? userId;
  final String? serverId;

  bool get plays => kind == ShelfLinkKind.play || kind == ShelfLinkKind.tune;

  /// The kinds of thing whose page plays at once, as a Home card's Play
  /// does (`context_action.dart`, `_playableTypes`), plus the live kinds,
  /// which tune.
  static const playableTypes = <String>{
    'Movie',
    'Episode',
    'Series',
    'Season',
    'Audio',
    'MusicAlbum',
    'BoxSet',
    'Recording',
    'Video',
    'MusicVideo',
  };

  /// Resolves [uri], or null when it is not one of the shelf's links or an
  /// id in it does not look like an id (security review 2026-11-17, L5).
  /// [whyRefused] says which.
  static ShelfLink? parse(Uri uri) => whyRefused(uri) == null ? _parse(uri) : null;

  /// Why [uri] is not followed, in words with no id in them (for the
  /// diagnostic log, which a release build keeps), or null when it is.
  static String? whyRefused(Uri uri) {
    if (uri.scheme != 'moonfin') return 'not a moonfin link';
    if (!DeepLinkService.isValidLinkId(uri.queryParameters['id'])) {
      return 'no id, or an id that is not one';
    }
    if (uri.host == 'alert') return null;
    if (uri.host != 'play' && uri.host != 'item') return 'host ${uri.host}';
    for (final key in ['channelId', 'userId']) {
      final value = uri.queryParameters[key];
      if (value != null &&
          value.isNotEmpty &&
          !DeepLinkService.isValidLinkId(value)) {
        return '$key is not an id';
      }
    }
    final serverId = uri.queryParameters['serverId'];
    if (serverId != null &&
        serverId.isNotEmpty &&
        !DeepLinkService.isValidServerRef(serverId)) {
      return 'serverId is neither an id nor a server address';
    }
    return null;
  }

  static ShelfLink? _parse(Uri uri) {
    final id = uri.queryParameters['id'];
    if (uri.host == 'alert') {
      return ShelfLink(
        kind: ShelfLinkKind.alert,
        route: Destinations.emergencyAlertFor(id!),
      );
    }
    if (uri.host != 'play' && uri.host != 'item') return null;
    String? optionalId(String key) {
      final value = uri.queryParameters[key];
      return (value == null || value.isEmpty) ? null : value;
    }

    // Checked by [whyRefused]: ids are ids; the server is its id or its
    // address (`AggregatedItem.serverId` is usually `client.baseUrl`).
    final channelId = optionalId('channelId');
    final serverId = optionalId('serverId');
    final userId = optionalId('userId');
    final type = optionalId('type');

    if (Destinations.isLiveTvChannelType(type) ||
        (Destinations.isLiveTvProgramType(type) && channelId != null)) {
      return ShelfLink(
        kind: ShelfLinkKind.tune,
        route: Destinations.itemOrPhoto(
          id!,
          serverId: serverId,
          type: type,
          channelId: channelId,
        ),
        userId: userId,
        serverId: serverId,
      );
    }
    // A folder, a photo, a programme with no channel, anything else that
    // names its type and is not played: its page, as Select on a Home card.
    if (type != null && !playableTypes.contains(type)) {
      return ShelfLink(
        kind: ShelfLinkKind.page,
        route: Destinations.itemOrPhoto(id!, serverId: serverId, type: type),
        userId: userId,
        serverId: serverId,
      );
    }
    // No type (a shelf from before types were written) or a playable one:
    // its page, playing at once.
    return ShelfLink(
      kind: ShelfLinkKind.play,
      route: Destinations.item(id!, serverId: serverId, autoPlay: true),
      userId: userId,
      serverId: serverId,
    );
  }
}
