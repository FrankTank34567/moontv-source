import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../preference/preference_constants.dart';

/// Whether this profile may see Discover, and its lists (the owner, 2026-10-24:
/// Discover for ADULTS only; the server scripts UnifiedSearchPlugin CHANGELOG
/// "discover").
///
/// The answer is the server's, never the app's: `GET /UnifiedSearch/Discover`
/// answers 200 for an adult and 403 for Kids, Guest or a caller with no
/// user. The Discover entry, its Home rows and their switches in the Home
/// Sections list exist only once the route has answered 200 for the profile
/// signed in now. Until then, after a 403, and on a server without the route,
/// there is nothing to see and nothing is said: a refused profile is never
/// told about Discover at all.
///
/// Moonbase's own Seerr link (`PluginSyncService.seerrAvailable`) is off at
/// every house on purpose (it would bypass the age limits) and is no longer
/// what Discover depends on.
class DiscoverAccess extends ChangeNotifier {
  DiscoverAccess({
    DiscoverApi? Function()? api,
    String? Function()? profileKey,
  })  : _apiOf = api ?? _clientApi,
        _keyOf = profileKey ?? _clientKey;

  final DiscoverApi? Function() _apiOf;
  final String? Function() _keyOf;

  /// The app's own one, or null where it is not registered (most tests):
  /// then nothing about Discover is offered.
  static DiscoverAccess? get maybeInstance =>
      GetIt.instance.isRegistered<DiscoverAccess>()
          ? GetIt.instance<DiscoverAccess>()
          : null;

  static MediaServerClient? get _client =>
      GetIt.instance.isRegistered<MediaServerClient>()
          ? GetIt.instance<MediaServerClient>()
          : null;

  static DiscoverApi? _clientApi() {
    final api = _client?.unifiedSearchApi;
    return api is DiscoverApi ? api as DiscoverApi : null;
  }

  static String? _clientKey() {
    final client = _client;
    final user = client?.userId;
    if (client == null || user == null || user.isEmpty) return null;
    return '${client.baseUrl}|$user';
  }

  /// How long a 200 or a 403 is trusted before the route is asked again.
  static const freshness = Duration(minutes: 10);

  /// How long the first page the check read is handed to the first row that
  /// wants it, so Home does not read Trending twice on launch.
  static const _pageReuse = Duration(minutes: 2);

  _Verdict _verdict = _Verdict.unknown;
  String? _verdictKey;
  DateTime? _verdictAt;
  Future<void>? _checking;
  DiscoverPage? _firstPage;
  DateTime? _firstPageAt;

  _Verdict get _current =>
      _verdictKey != null && _verdictKey == _keyOf() ? _verdict : _Verdict.unknown;

  /// The route answered 200 for this profile (its lists readable or not):
  /// the Discover entry and the Home Sections switches are offered.
  bool get offered => _current == _Verdict.allowed;

  /// A 403 (or no route) is the last word for this profile.
  bool get refused => _current == _Verdict.refused;

  /// Asked and answered for this profile, whatever the answer.
  bool get known => _current != _Verdict.unknown;

  /// How long after an ask that got no answer (no connection, a server
  /// fault) [askIfNeeded] waits before asking again, so a nav bar that
  /// rebuilds often does not ask the server on every frame.
  static const retryAfterFault = Duration(seconds: 30);

  DateTime? _askedAt;
  String? _askedKey;

  /// Asks the server for the profile signed in now when its answer is not
  /// known or is older than [freshness], and nothing is asking already.
  ///
  /// the owner 2026-11-12, "the discover tab doesn't seem to work when toggled in
  /// settings": the entry waited for an answer only Home (with a Discover row
  /// on) or the Home Sections list ever asked for, so a profile with every
  /// Discover row off never got the entry or its switch. The entry asks for
  /// itself now, wherever it is drawn. Safe to call from a build: the read
  /// starts after the frame, and the answer comes back as a notification.
  void askIfNeeded() {
    if (_checking != null) return;
    final key = _keyOf();
    final at = _verdictAt;
    if (known && at != null && DateTime.now().difference(at) < freshness) {
      return;
    }
    final asked = _askedAt;
    if (asked != null &&
        _askedKey == key &&
        DateTime.now().difference(asked) < retryAfterFault) {
      return;
    }
    _askedAt = DateTime.now();
    _askedKey = key;
    scheduleMicrotask(() => unawaited(check()));
  }

  /// Reads Trending's first page to learn the answer for the profile signed
  /// in now, unless a fresh one is held. A server that cannot be reached
  /// leaves the last answer as it was.
  Future<void> check({bool force = false}) {
    final at = _verdictAt;
    if (!force &&
        known &&
        at != null &&
        DateTime.now().difference(at) < freshness) {
      return Future.value();
    }
    final running = _checking;
    if (running != null) return running;
    _askedAt = DateTime.now();
    _askedKey = _keyOf();
    final future = () async {
      try {
        final outcome = await _read(DiscoverList.trending, 1);
        if (outcome is DiscoverShown) {
          _firstPage = outcome.page;
          _firstPageAt = DateTime.now();
        }
      } finally {
        _checking = null;
      }
    }();
    _checking = future;
    return future;
  }

  /// One page of [list] for the profile signed in now.
  Future<DiscoverOutcome> load(DiscoverList list, {int page = 1}) async {
    final held = _firstPage;
    final heldAt = _firstPageAt;
    if (page == 1 &&
        list == DiscoverList.trending &&
        held != null &&
        heldAt != null &&
        offered &&
        DateTime.now().difference(heldAt) < _pageReuse) {
      _firstPage = null;
      return DiscoverShown(held);
    }
    return _read(list, page);
  }

  Future<DiscoverOutcome> _read(DiscoverList list, int page) async {
    final key = _keyOf();
    final api = _apiOf();
    if (key == null || api == null) {
      _settle(key, _Verdict.refused);
      return const DiscoverHidden();
    }
    final DiscoverAnswer answer;
    try {
      answer = await api.discover(list, page: page);
    } catch (e) {
      // Not an answer about this profile: whatever was known stays known.
      if (kDebugMode) debugPrint('[Discover] $list page $page failed: $e');
      return refused ? const DiscoverHidden() : const DiscoverUnavailable();
    }
    switch (answer) {
      case DiscoverRefused():
      case DiscoverNotOffered():
        _settle(key, _Verdict.refused);
        return const DiscoverHidden();
      case DiscoverPage():
        _settle(key, _Verdict.allowed);
        return answer.available
            ? DiscoverShown(answer)
            : const DiscoverUnavailable();
    }
  }

  void _settle(String? key, _Verdict verdict) {
    final changed = _verdictKey != key || _verdict != verdict;
    _verdictKey = key;
    _verdict = verdict;
    _verdictAt = DateTime.now();
    if (verdict != _Verdict.allowed) _firstPage = null;
    if (changed) notifyListeners();
  }

  /// Forget every answer (a sign-out, a test).
  void reset() {
    final had = _verdict != _Verdict.unknown;
    _verdict = _Verdict.unknown;
    _verdictKey = null;
    _verdictAt = null;
    _firstPage = null;
    _askedAt = null;
    _askedKey = null;
    if (had) notifyListeners();
  }

  /// The Discover list a Home section shows, or null for a section that is
  /// not one of the five (Moonbase's other Seerr rows keep their own gate).
  static DiscoverList? listForSection(HomeSectionType type) => switch (type) {
        HomeSectionType.seerrTrending => DiscoverList.trending,
        HomeSectionType.seerrPopularMovies => DiscoverList.popularMovies,
        HomeSectionType.seerrPopularSeries => DiscoverList.popularSeries,
        HomeSectionType.seerrUpcomingMovies => DiscoverList.upcomingMovies,
        HomeSectionType.seerrUpcomingSeries => DiscoverList.upcomingSeries,
        _ => null,
      };

  /// The row names, the same on Home, on the Discover screen and in the Home
  /// Sections list. TODO(l10n)
  static String titleOf(DiscoverList list) => switch (list) {
        DiscoverList.trending => 'Trending',
        DiscoverList.popularMovies => 'Popular films',
        DiscoverList.popularSeries => 'Popular shows',
        DiscoverList.upcomingMovies => 'Coming soon (films)',
        DiscoverList.upcomingSeries => 'Coming soon (shows)',
      };

  /// The one thing said when an adult's house cannot read its lists right
  /// now. Plain words: no service names (rule 13). TODO(l10n)
  static const notAvailableNow = "Discover isn't available right now.";
}

enum _Verdict { unknown, allowed, refused }

/// What one read of a Discover list came to, for the screen and the rows.
sealed class DiscoverOutcome {
  const DiscoverOutcome();
}

/// The list, to draw.
class DiscoverShown extends DiscoverOutcome {
  const DiscoverShown(this.page);
  final DiscoverPage page;
}

/// Not for this profile (403), or no such route: draw nothing, say nothing.
class DiscoverHidden extends DiscoverOutcome {
  const DiscoverHidden();
}

/// The house could not read its lists (200 with Available false, a server
/// fault, no connection). The Discover screen says
/// [DiscoverAccess.notAvailableNow]; Home leaves the row out.
class DiscoverUnavailable extends DiscoverOutcome {
  const DiscoverUnavailable();
}
