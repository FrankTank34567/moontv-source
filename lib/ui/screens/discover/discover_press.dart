import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/repositories/unified_search_repository.dart';
import '../../navigation/destinations.dart';
import '../search/title_detail.dart';
import '../search/unified_result_row.dart' show showUnifiedMessageDialog;

// TODO(l10n): the Discover card's words, plain English like search's cards.

/// What a Discover card says under its name: what the press will do.
String discoverCardCaption(DiscoverTitle t) {
  if (t.inLibrary) return 'Here now';
  if (t.canRequest) return t.requestAgain ? 'Request it again' : 'Request it';
  return t.requestStatus ?? 'Requested';
}

/// The press on a Discover card, on the Discover screen and on Home alike.
///
///  * In this house's library: the library item opens.
///  * Anything else: the title card detail (title_detail.dart), the same one
///    search and Home's external lists open (the owner, 2026-10-24): its synopsis,
///    its airings and recording options, and "Request it" ("Request it
///    again" when its earlier request failed or was removed) with the
///    full-quality switch where the house offers it. An earlier request says
///    its own sentence there.
///
/// Answers true when a request was sent.
Future<bool> openDiscoverTitle(
  BuildContext context,
  DiscoverTitle t, {
  UnifiedSearchRepository? repository,
}) async {
  if (t.inLibrary) {
    final id = t.libraryItemId;
    if (id != null) {
      context.push(Destinations.item(id));
    } else {
      showUnifiedMessageDialog(context: context, message: "It's already here.");
    }
    return false;
  }
  return openListTitle(
    context,
    ListTitle.fromDiscover(t, posterUrl: discoverPosterUrl(t.imageUrl)),
    repository: repository,
  );
}

/// The poster as an absolute URL on the household's server. Its sign-in goes
/// in the request's header (server_image_auth.dart, which every network
/// picture in the app asks), never in the URL: `?ApiKey=` put the viewer's
/// token in the server's request log (coordinator, 2026-10-24). Null when there
/// is no picture or no connection to make it absolute against.
String? discoverPosterUrl(String? path) {
  final p = path?.trim() ?? '';
  if (!p.startsWith('/')) return null;
  if (!GetIt.instance.isRegistered<MediaServerClient>()) return null;
  final client = GetIt.instance<MediaServerClient>();
  final base = client.baseUrl.trim();
  if (base.isEmpty) return null;
  final root = base.endsWith('/') ? base.substring(0, base.length - 1) : base;
  return '$root$p';
}

/// Discover titles on Home ride as `seerr` cards (so the Seerr card rules,
/// poster shape and no library context menu, apply) with the title itself in
/// [_key]. The press goes to [openDiscoverTitle], never to Moonbase's Seerr
/// pages.
abstract final class DiscoverHomeItems {
  static const _key = 'DiscoverTitle';

  static AggregatedItem toItem(DiscoverTitle t) => AggregatedItem(
        id: '${t.mediaType}-${t.tmdbId}',
        serverId: 'seerr',
        rawData: {
          'Name': t.title,
          'Type': t.isSeries ? 'Series' : 'Movie',
          'Overview': t.overview ?? '',
          'PosterPath': discoverPosterUrl(t.imageUrl) ?? '',
          'BackdropPath': '',
          'ProductionYear': t.year,
          'SeerrMediaType': t.mediaType,
          _key: t.toJson(),
        },
      );

  static DiscoverTitle? titleOf(AggregatedItem item) {
    final raw = item.rawData[_key];
    return raw is Map ? DiscoverTitle.fromJson(raw) : null;
  }

  static bool isDiscover(AggregatedItem item) =>
      item.serverId == 'seerr' && item.rawData[_key] is Map;
}
