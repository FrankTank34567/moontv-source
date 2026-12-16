/// "Go to series" and "Go to film" in the player's drawer: which page the
/// button opens for what is playing, and whether this profile may see it.
///
/// the owner, 2026-11-13, on the new Apple TV: *"shows need a go to series button
/// in the bottom drawer"*, then *"same with movies"*. The button opens the
/// show's (or the film's) own page over the paused picture, as every
/// top-menu screen opens, and Back comes back to the programme.
///
/// The button is offered only when there is a page to go to and this profile
/// may see it. A control that is offered and goes nowhere is worse than no
/// control (the drawer's standing rule), so every doubt hides it:
///  * a channel, or a programme on one, has no page of its own here;
///  * a recording the server files under no show has none either;
///  * the show must answer as a show for THIS person: the server applies the
///    profile's parental limits to that answer (a kids profile is never
///    given a show above its ratings), and a miss of any kind hides the
///    button;
///  * the household's own blocked ratings (Settings > Parental controls),
///    which the app applies to every row, apply here too.
library;

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';

import '../../../preference/user_preferences.dart';
import '../../navigation/destinations.dart';
import '../livetv/overlay/live_playback_overlay.dart' show LiveOverlayControl;

/// Which of the two buttons a page is reached by.
enum ShowPageKind { series, film }

/// The page the drawer's button opens: the show's for an episode or a
/// recording of a series, the film's own for a film.
@immutable
class ShowPageTarget {
  const ShowPageTarget({
    required this.kind,
    required this.itemId,
    this.serverId,
  });

  final ShowPageKind kind;

  /// The show's id for [ShowPageKind.series]; the film's own for
  /// [ShowPageKind.film].
  final String itemId;

  /// The server the item came from, so the page asks the same one.
  final String? serverId;

  /// Where the page lives.
  String get route => Destinations.item(itemId, serverId: serverId);

  /// The drawer control that offers it.
  LiveOverlayControl get control => switch (kind) {
    ShowPageKind.series => LiveOverlayControl.goToSeries,
    ShowPageKind.film => LiveOverlayControl.goToFilm,
  };

  /// What the server must call the page for it to be this one.
  String get expectedType => switch (kind) {
    ShowPageKind.series => 'Series',
    ShowPageKind.film => 'Movie',
  };

  @override
  bool operator ==(Object other) =>
      other is ShowPageTarget &&
      other.kind == kind &&
      other.itemId == itemId &&
      other.serverId == serverId;

  @override
  int get hashCode => Object.hash(kind, itemId, serverId);

  @override
  String toString() => 'ShowPageTarget(${kind.name} $itemId)';
}

abstract final class ShowPage {
  /// What is on the air rather than in the library: a channel and the
  /// programmes on it. A guide's series id names the broadcaster's series,
  /// not a show in the library, so these never offer a page.
  static const Set<String> _broadcastTypes = {
    'TvChannel',
    'LiveTvChannel',
    'Program',
    'LiveTvProgram',
    'Channel',
  };

  /// The page the item playing would open, read from the item's own data
  /// ([raw], the server's item map), before anyone has asked the server
  /// whether this profile may see it. Null when there is none:
  ///  * anything on a channel ([_broadcastTypes]);
  ///  * an item the server gives no `SeriesId` and that is not a film (a
  ///    recording filed under no show, a home video, a trailer).
  ///
  /// `Type` and `SeriesId` are members the server always sends, whatever
  /// fields the screen that started playback asked for.
  static ShowPageTarget? candidate(
    Map<String, dynamic>? raw, {
    String? serverId,
  }) {
    if (raw == null) return null;
    final type = (raw['Type'] as String?)?.trim() ?? '';
    if (_broadcastTypes.contains(type)) return null;
    final seriesId = _id(raw['SeriesId']);
    if (seriesId != null) {
      return ShowPageTarget(
        kind: ShowPageKind.series,
        itemId: seriesId,
        serverId: serverId,
      );
    }
    final id = _id(raw['Id']);
    if (type == 'Movie' && id != null) {
      return ShowPageTarget(
        kind: ShowPageKind.film,
        itemId: id,
        serverId: serverId,
      );
    }
    return null;
  }

  /// [candidate] as this profile may see it, or null. [fetch] asks the
  /// server for the page's item as the signed-in person (the user-scoped
  /// item call, which carries the profile's parental limits); a failure, an
  /// empty answer or an item of another kind hides the button, and so does
  /// a rating in [blockedRatings] (upper case, as [blockedRatingsOf]
  /// gives them).
  static Future<ShowPageTarget?> confirm(
    ShowPageTarget candidate, {
    required Future<Map<String, dynamic>> Function(String itemId) fetch,
    required Set<String> blockedRatings,
  }) async {
    final Map<String, dynamic> page;
    try {
      page = await fetch(candidate.itemId);
    } catch (_) {
      return null;
    }
    if (_id(page['Id']) == null) return null;
    if (page['Type'] != candidate.expectedType) return null;
    if (isBlocked(page['OfficialRating'], blockedRatings)) return null;
    return candidate;
  }

  /// Whether [rating] is one of [blockedRatings]. An unrated item is never
  /// blocked here; the server's own "block unrated" setting has already
  /// kept it from the answer [confirm] reads.
  static bool isBlocked(Object? rating, Set<String> blockedRatings) {
    if (blockedRatings.isEmpty || rating is! String) return false;
    final r = rating.trim().toUpperCase();
    return r.isNotEmpty && blockedRatings.contains(r);
  }

  /// The household's blocked ratings (Settings > Parental controls), read
  /// the way the rows read them (`row_data_source.dart`). Empty without
  /// preferences (a widget test that registers none).
  static Set<String> blockedRatingsOf([UserPreferences? prefs]) {
    final p =
        prefs ??
        (GetIt.instance.isRegistered<UserPreferences>()
            ? GetIt.instance<UserPreferences>()
            : null);
    if (p == null) return const <String>{};
    final csv = p.get(UserPreferences.blockedParentalRatings);
    if (csv.trim().isEmpty) return const <String>{};
    return csv
        .split(',')
        .map((e) => e.trim().toUpperCase())
        .where((e) => e.isNotEmpty)
        .toSet();
  }

  static String? _id(Object? value) {
    final s = value?.toString().trim();
    return s == null || s.isEmpty ? null : s;
  }
}
