import 'package:flutter/material.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';

import '../../data/services/discover_access.dart';
import '../../l10n/app_localizations.dart';
import '../../preference/user_preferences.dart';

/// The one glyph for Recordings, wherever the place is offered: the nav pill,
/// the top menu over the picture, the sidebar, the phone's bottom bar, the
/// guide's Recordings pill, the Navigation settings and the Home screen's Live
/// TV tile.
///
/// It was `Icons.fiber_dvr` on most of those, which draws the letters DVR:
/// machinery on screen (standing rule 13), and a second name for a place the
/// words everywhere call Recordings. The Home tile already drew the red dot,
/// the same mark the guide puts on a program that will record, so that is
/// the one kept (UI consistency audit item 3, 2026-09-26).
const IconData recordingsIcon = Icons.fiber_manual_record_rounded;

/// The primary navigation, as one list.
///
/// Before this file the three surfaces that draw the nav each held their own
/// literal sequence: [top_toolbar]'s `_buildCenter`, [mobile_bottom_nav_bar]'s
/// `_contentActions` and [left_sidebar]'s `_buildContent`. They happened to
/// agree when this was written, but nothing made them agree, and ordering only
/// one of them would have produced two new disagreements rather than one
/// feature. So the sequence, the ids and the "is this entry showing" question
/// all live here, and each surface supplies only its own rendering of an id.
///
/// The ids are what gets stored in [UserPreferences.navbarOrder], so renaming
/// one silently drops whatever the viewer had arranged for it.
enum NavEntry {
  // The default pill, in this order, for every profile that has not arranged
  // its own (the owner, 2026-11-14: "make the default menu pill for all profiles
  // home, guide, live tv, recordings, search, library"). The six are the only
  // entries whose switches default to on; everything declared after them is
  // off until the viewer turns it on in Settings > Navigation.
  home('home'),
  liveTvGuide('liveTvGuide'),
  liveTv('liveTv'),
  liveTvRecordings('liveTvRecordings'),
  search('search'),
  libraries('libraries'),

  // Off by default, still offered in Settings > Navigation.
  shuffle('shuffle'),
  genres('genres'),
  favorites('favorites'),
  folders('folders'),
  syncPlay('syncPlay'),
  seerr('seerr'),

  // The two that do not move. They are the trailing utility pair on all three
  // surfaces: the toolbar already pins them at FocusTraversalOrder 98 and 99,
  // the bottom bar appends them after the overflow split so they survive a
  // narrow screen, and the sidebar ends with them. Settings in particular is
  // the one entry a viewer has to be able to find without being told where it
  // is, which is exactly what an arrangeable position would take away.
  serverMessages('serverMessages', isPinned: true),
  settings('settings', isPinned: true);

  const NavEntry(this.id, {this.isPinned = false});

  /// What gets stored. Not shown to anyone.
  final String id;

  /// True for an entry the viewer cannot move. See the note above.
  final bool isPinned;

  /// Declaration order is the default order, so a new entry lands where it was
  /// declared rather than at the end.
  static List<NavEntry> get defaultOrder =>
      values.where((e) => !e.isPinned).toList(growable: false);

  static List<NavEntry> get pinned =>
      values.where((e) => e.isPinned).toList(growable: false);

  static NavEntry? byId(String id) {
    for (final entry in values) {
      if (entry.id == id) return entry;
    }
    return null;
  }

  /// The icon the settings list draws for this entry.
  ///
  /// Three of the nav surfaces draw genres, libraries and the request plugin
  /// from image assets at their own sizes, so this is deliberately only the
  /// settings-list stand-in and not a second source of truth for what the nav
  /// itself renders.
  IconData get settingsIcon => switch (this) {
        NavEntry.home => Icons.home_rounded,
        NavEntry.search => Icons.search_rounded,
        NavEntry.shuffle => Icons.shuffle_rounded,
        NavEntry.genres => Icons.theater_comedy,
        NavEntry.favorites => Icons.favorite_rounded,
        NavEntry.liveTv => Icons.live_tv,
        NavEntry.liveTvRecordings => recordingsIcon,
        NavEntry.liveTvGuide => Icons.grid_view_rounded,
        NavEntry.folders => Icons.folder_rounded,
        NavEntry.syncPlay => Icons.groups_rounded,
        NavEntry.seerr => Icons.video_library_outlined,
        NavEntry.libraries => Icons.video_library,
        NavEntry.serverMessages => Icons.info_outline_rounded,
        NavEntry.settings => Icons.settings_rounded,
      };

  /// The word on the button, taken from the same place the nav takes it so the
  /// settings list can never name an entry something the nav does not.
  String label(AppLocalizations l10n, {String? seerrLabel}) => switch (this) {
        NavEntry.home => l10n.home,
        NavEntry.search => l10n.search,
        NavEntry.shuffle => l10n.shuffle,
        NavEntry.genres => l10n.genres,
        NavEntry.favorites => l10n.favorites,
        NavEntry.liveTv => l10n.liveTv,
        NavEntry.liveTvRecordings => l10n.recordings,
        NavEntry.liveTvGuide => l10n.guide,
        NavEntry.folders => l10n.folders,
        NavEntry.syncPlay => l10n.syncPlay,
        NavEntry.seerr => seerrLabel ?? l10n.seerr,
        NavEntry.libraries => l10n.libraries,
        NavEntry.serverMessages => l10n.serverMessages,
        NavEntry.settings => l10n.settings,
      };

  /// The switch that decides whether the viewer wants this entry, or null for
  /// an entry that has no switch of its own.
  ///
  /// Ordering and visibility are separate on purpose: turning an entry off
  /// leaves its place in the order alone, so switching it back on puts it back
  /// where the viewer had it rather than at the end.
  Preference<bool>? get visibilityPreference => switch (this) {
        NavEntry.shuffle => UserPreferences.showShuffleButton,
        NavEntry.genres => UserPreferences.showGenresButton,
        NavEntry.favorites => UserPreferences.showFavoritesButton,
        NavEntry.liveTv => UserPreferences.showLiveTvButton,
        NavEntry.liveTvRecordings => UserPreferences.showLiveTvRecordingsButton,
        NavEntry.liveTvGuide => UserPreferences.showLiveTvGuideButton,
        NavEntry.folders => UserPreferences.enableFolderView,
        NavEntry.syncPlay => UserPreferences.showSyncPlayButton,
        NavEntry.seerr => UserPreferences.showSeerrButton,
        NavEntry.libraries => UserPreferences.showLibrariesInToolbar,
        NavEntry.serverMessages => UserPreferences.showServerMessagesButton,
        NavEntry.home || NavEntry.search || NavEntry.settings => null,
      };
}

/// What this device and this server can offer, as opposed to what the viewer
/// asked for. The two are answered separately everywhere in this file: a
/// capability decides whether an entry could exist at all, a preference decides
/// whether it is wanted, and a switch left on can never put a dead button on a
/// server that cannot serve it.
@immutable
class NavEntryAvailability {
  const NavEntryAvailability({
    required this.hasLiveTv,
    required this.hasLibraries,
    this.seerrAvailable,
  });

  /// The server serves a live TV library.
  final bool hasLiveTv;

  /// There is at least one library to fan out to.
  final bool hasLibraries;

  /// Whether the Discover entry may exist. Null asks [DiscoverAccess]: the
  /// entry is offered only once `GET /UnifiedSearch/Discover` answered 200
  /// for the profile signed in now (the owner, 2026-10-24: Discover for adults
  /// only). Moonbase's Seerr link no longer decides it: it is off at every
  /// house on purpose. Pass a value in a test.
  final bool? seerrAvailable;

  bool get _seerr {
    final given = seerrAvailable;
    if (given != null) return given;
    final access = DiscoverAccess.maybeInstance;
    if (access == null) return false;
    // Asked only while the entry is wanted (the caller checked the switch
    // first). Without this nothing asked for a profile whose Home has no
    // Discover row, and the entry never came (the owner 2026-11-12).
    access.askIfNeeded();
    return access.offered;
  }
}

/// Whether [entry] belongs on screen right now.
///
/// One question, asked the same way by all three surfaces. Anything a single
/// surface needs on top of this (the toolbar's inline libraries fan-out, the
/// bottom bar's overflow split) stays with that surface, because it is about
/// how the entry is drawn rather than whether it is there.
bool isNavEntryVisible(
  NavEntry entry,
  UserPreferences prefs,
  NavEntryAvailability availability,
) {
  switch (entry) {
    case NavEntry.home:
    case NavEntry.search:
    case NavEntry.settings:
      return true;
    case NavEntry.liveTv:
    case NavEntry.liveTvRecordings:
    case NavEntry.liveTvGuide:
      return availability.hasLiveTv && prefs.get(entry.visibilityPreference!);
    case NavEntry.syncPlay:
      return prefs.get(UserPreferences.syncPlayEnabled) &&
          prefs.get(UserPreferences.showSyncPlayButton);
    case NavEntry.seerr:
      return prefs.get(UserPreferences.showSeerrButton) &&
          availability._seerr;
    case NavEntry.libraries:
      return prefs.get(UserPreferences.showLibrariesInToolbar) &&
          availability.hasLibraries;
    case NavEntry.serverMessages:
      return prefs.get(UserPreferences.showServerMessagesButton);
    case NavEntry.shuffle:
    case NavEntry.genres:
    case NavEntry.favorites:
    case NavEntry.folders:
      return prefs.get(entry.visibilityPreference!);
  }
}

/// The arrangeable entries in the order the viewer put them, from the stored
/// string.
///
/// The merge is the same rule [ButtonLayout.ordered] uses for the details and
/// OSD button rows, and it is what makes the stored value safe to keep across
/// upgrades:
///
/// * An id in the stored string that this build no longer knows is skipped.
/// * An entry the stored string never mentions, because it was added after the
///   viewer last arranged this, follows the entry it was declared after rather
///   than being dumped at the end.
/// * An empty or unparseable string gives the default order back.
/// * A duplicate id counts only at its first position.
///
/// Pinned entries are never part of the returned list. They are not arranged,
/// so returning them would invite a caller to treat their position as
/// something the viewer chose.
List<NavEntry> orderedNavEntries(String stored) {
  final all = NavEntry.defaultOrder;
  final storedIds = decodeNavOrder(stored);
  if (storedIds.isEmpty) return all;

  final placed = <String, int>{};
  for (var i = 0; i < storedIds.length; i++) {
    placed.putIfAbsent(storedIds[i], () => i);
  }

  final ranked = <({int rank, int declared, NavEntry entry})>[];
  // Starts below every real rank so an unmentioned entry declared before any
  // placed one stays at the front instead of jumping to it.
  var carried = -1;
  for (var i = 0; i < all.length; i++) {
    carried = placed[all[i].id] ?? carried;
    ranked.add((rank: carried, declared: i, entry: all[i]));
  }
  ranked.sort((a, b) {
    final byRank = a.rank.compareTo(b.rank);
    return byRank != 0 ? byRank : a.declared.compareTo(b.declared);
  });
  return [for (final r in ranked) r.entry];
}

/// [orderedNavEntries] with everything the viewer cannot see right now taken
/// out. This is what the nav surfaces call.
List<NavEntry> visibleNavEntries(
  UserPreferences prefs,
  NavEntryAvailability availability,
) {
  return [
    for (final entry in orderedNavEntries(prefs.get(UserPreferences.navbarOrder)))
      if (isNavEntryVisible(entry, prefs, availability)) entry,
  ];
}

/// Ids only, ignoring blanks and stray whitespace. Kept separate so a test can
/// prove what a hand-edited or half-synced value does.
List<String> decodeNavOrder(String stored) => stored
    .split(',')
    .map((id) => id.trim())
    .where((id) => id.isNotEmpty)
    .toList(growable: false);

/// What gets written back. Pinned entries are dropped rather than stored, so a
/// value written today still means the same thing if the pinned set changes.
String encodeNavOrder(Iterable<NavEntry> entries) =>
    entries.where((e) => !e.isPinned).map((e) => e.id).join(',');

/// The default, as the stored string. Writing this rather than an empty string
/// makes "reset" explicit in the synced profile instead of implicit.
String get defaultNavOrderString => encodeNavOrder(NavEntry.defaultOrder);

/// What pressing an arrow, or finishing a drag, would do.
///
/// Same shape as the Recording Manager's [PriorityMove] in
/// `lib/data/models/rule_priority_order.dart`: a move is either a real new
/// order or it is refused with a sentence the viewer can read. There is no
/// third case where the list appears to move and nothing is written.
@immutable
class NavOrderMove {
  /// The whole arrangeable list in its new order, or null when refused.
  final List<NavEntry>? order;

  /// Why nothing happens, when nothing happens. Null on a real move.
  final String? blockedReason;

  const NavOrderMove.reordered(List<NavEntry> this.order)
      : blockedReason = null;
  const NavOrderMove.blocked(String this.blockedReason) : order = null;

  bool get isPossible => order != null;
}

/// What one press of an arrow would do.
///
/// [rows] is the list as the viewer sees it, which is what
/// [orderedNavEntries] returns.
NavOrderMove planNavMove(
  List<NavEntry> rows,
  NavEntry entry, {
  required bool up,
}) {
  final index = rows.indexOf(entry);
  if (index < 0) {
    // TODO(l10n)
    return const NavOrderMove.blocked('That one is no longer in the list.');
  }
  final target = up ? index - 1 : index + 1;
  if (target < 0) {
    // TODO(l10n)
    return const NavOrderMove.blocked('This is already first.');
  }
  if (target >= rows.length) {
    // TODO(l10n)
    return const NavOrderMove.blocked('This is already last.');
  }
  final reordered = [...rows];
  reordered.insert(target, reordered.removeAt(index));
  return NavOrderMove.reordered(reordered);
}

/// What finishing a drag would do.
///
/// [newIndex] is the drop slot as `ReorderableListView` reports it, which is
/// counted in the list BEFORE the dragged row is taken out. Doing that
/// subtraction here rather than in the screen is what lets a test prove it,
/// because an off-by-one here moves the row one place short and reads as the
/// drag not quite working.
NavOrderMove planNavDrag(List<NavEntry> rows, int oldIndex, int newIndex) {
  if (oldIndex < 0 || oldIndex >= rows.length) {
    // TODO(l10n)
    return const NavOrderMove.blocked('That one is no longer in the list.');
  }
  final target = newIndex > oldIndex ? newIndex - 1 : newIndex;
  if (target < 0 || target >= rows.length) {
    // TODO(l10n)
    return const NavOrderMove.blocked('That is not somewhere it can go.');
  }
  if (target == oldIndex) {
    // TODO(l10n)
    return const NavOrderMove.blocked('It was already there.');
  }
  final reordered = [...rows];
  reordered.insert(target, reordered.removeAt(oldIndex));
  return NavOrderMove.reordered(reordered);
}

/// The last capability answer any nav surface worked out, kept so a surface
/// that has no way to ask can still draw the right entries.
///
/// **The hole this half-fills, stated plainly.** [NavEntryAvailability] is
/// built from `_libraries`, which every nav surface loads asynchronously from
/// [UserViewsRepository]; there is no synchronous cached accessor on that
/// repository (`_cachedConfig` caches only the UserConfiguration, and
/// `getUserViews()` is async). The top menu drawer is drawn OVER A PLAYER,
/// where no nav surface has ever been built, so it has nobody to ask and no
/// time to wait: the viewer pressed Up and the menu has to be there.
///
/// Warm path: the viewer came from the home screen, a toolbar computed this,
/// and the drawer gets the real answer.
///
/// Cold path: deep link or resume into a player on a fresh process, nothing has
/// ever computed it, and this is null. The drawer then falls back to what its
/// HOST knows by construction, which is the honest part of the answer -- the
/// live TV host is playing live TV, so `hasLiveTv` is true there whatever this
/// says, and the film host is playing a library item, so `hasLibraries` is true
/// there. What neither host can know cold is the OTHER capability, and that
/// side deliberately fails closed: a missing Live TV entry is a viewer pressing
/// Up again on the home screen, whereas a dead one is the failure the owner named as
/// worse than no control at all.
///
/// A persisted flag would close the cold path properly. That is a preference
/// with sync implications and is not in this change.
abstract final class NavAvailabilityMemo {
  static NavEntryAvailability? _last;

  /// What a nav surface last worked out, or null if none ever has.
  static NavEntryAvailability? get last => _last;

  /// Called by each nav surface as it builds. Cheap and unconditional: the
  /// value is a pair of bools and writing it is how the cold path becomes warm.
  static void record(NavEntryAvailability availability) {
    _last = availability;
  }

  /// Test hook. Production never clears this.
  @visibleForTesting
  static void reset() => _last = null;

  /// The remembered answer widened by whatever the caller already knows for
  /// certain. Neither side can be narrowed: a host saying "I am playing live
  /// TV" cannot be talked out of it by a stale memo, and a memo that found a
  /// library cannot be talked out of it by a host that is not playing one.
  static NavEntryAvailability orKnown({
    bool knownHasLiveTv = false,
    bool knownHasLibraries = false,
  }) {
    final remembered = _last;
    return NavEntryAvailability(
      hasLiveTv: knownHasLiveTv || (remembered?.hasLiveTv ?? false),
      hasLibraries: knownHasLibraries || (remembered?.hasLibraries ?? false),
    );
  }
}

/// The glyph for [entry] at [size], for a surface that draws the nav as plain
/// icons rather than as its own decorated buttons.
///
/// This is ADDITIVE and moves nothing. The three surfaces that already ship
/// keep their own renderings, including the two that draw genres and libraries
/// from image assets at their own sizes and the one that draws the request
/// plugin's own mark; taking those over would be a refactor of tested code in
/// service of a new feature. What this gives a NEW surface is one place that
/// agrees with them on which glyph means which entry.
///
/// [seerrIcon] is injected rather than imported so this file does not gain a
/// dependency on the plugin's widget; a caller that has no opinion gets the
/// same stand-in the settings list uses.
Widget navEntryIcon(
  NavEntry entry, {
  required double size,
  required Color color,
  Widget Function(double size, Color color)? seerrIcon,
}) {
  if (entry == NavEntry.genres) {
    return Image.asset(
      'assets/icons/genres.png',
      width: size,
      height: size,
      color: color,
      fit: BoxFit.contain,
    );
  }
  if (entry == NavEntry.libraries) {
    return Image.asset(
      'assets/icons/clapperboard.png',
      width: size,
      height: size,
      color: color,
      fit: BoxFit.contain,
    );
  }
  final builder = seerrIcon;
  if (entry == NavEntry.seerr && builder != null) return builder(size, color);
  return Icon(entry.settingsIcon, size: size, color: color);
}
