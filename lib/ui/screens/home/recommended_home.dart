/// The recommended Home, applied once to each person's own layout (the owner,
/// 2026-10-24, on .spec/HOME-REDESIGN-2026-10-24.md: "all profiles").
///
/// THREE LAYOUTS, one per kind of profile ([ProfileKind], read from the
/// server's own policy for the person, so any site gets the right one):
///
///  * **Adult** (section 3.2 of the design, trimmed by the owner 2026-11-22 on the
///    design drift review M4: "the six core rows plus My Media plus one
///    Discover row"): the six questions, one answer each: Your team (Live
///    sports), Continue Watching and Up next, New for you (one row since
///    2026-11-23: the recordings, Just arrived and Recently Added together,
///    newest first; new_for_you_row.dart), On now (the Live TV section
///    with Worth a Look), Start Watching (what is coming up), Since you
///    watched (one row); then My Media and Discover's Trending (the server
///    shows it to adults only). The second Since you watched, Because you
///    watched and the other four Discover rows are off, and can be turned on
///    in Home rows. Everything else the person had switched on stays on,
///    below, in their own order.
///  * **Kids** (section 4): Your team (it only appears for a team they
///    follow), Continue Watching and Up next, New for you, On now (through
///    the age limit), My Media, and nothing else; larger cards.
///  * **Guest** (section 4): On now, New in this home (New for you: Recently
///    Added and the house's Recordings), their own Continue Watching, My
///    Media, and nothing else: nothing learned, no team, no Discover.
///
/// RECORDINGS AND RECENTLY ADDED (the owner, 2026-11-23): "New for you" takes the
/// place of the two in all three layouts. A person still on the 2026-11-22
/// default gets it once ([applyNewForYouOnce]); a person who arranged their
/// own rows keeps their two, and finds "New for you" in Home rows.
///
/// ONCE PER PERSON. The first Home load for a person whose policy is known
/// rewrites their saved layout (`homeSections`, synced per profile by
/// PluginSyncService, so every television of theirs gets it) and sets
/// [UserPreferences.recommendedHomeApplied], kept per person on the server
/// beside the layout (PersonSettingField, every device). A row the person
/// moves or switches off afterwards stays where they put it: the layout is
/// never rewritten again. The same shape as the Discover once
/// (`applyDiscoverDefaultOnce`, home_view_model.dart).
library;

import '../../../auth/models/user.dart';
import '../../../preference/home_section_config.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import 'home_row_density.dart';

/// The kind of profile a person is, for Home's layout and for who may open
/// whom without a PIN ("Who's watching?").
enum ProfileKind {
  /// No age limit and allowed to record: the household's grown-ups.
  adult,

  /// An age limit (the remote site's Kids).
  kids,

  /// No age limit, but not allowed to record (the remote site's Guest).
  guest,
}

/// The kind of profile from the server's policy for it: an age limit is
/// kids; an administrator, or a profile that may record, is an adult; the
/// rest (may not record) is a guest.
ProfileKind profileKindFromPolicy({
  required int? maxParentalRating,
  required bool isAdministrator,
  required bool canManageRecordings,
}) {
  if (maxParentalRating != null) return ProfileKind.kids;
  if (isAdministrator || canManageRecordings) return ProfileKind.adult;
  return ProfileKind.guest;
}

/// [profileKindFromPolicy] for a signed-in [user], or null when its policy
/// has never been read (a user stored by an older build): no layout is
/// rewritten on a guess.
ProfileKind? profileKindOf(User? user) {
  if (user == null) return null;
  // An administrator is a grown-up whatever else its stored record lacks.
  // The remote site's TV is signed in as one (the shared TV account) from a record
  // written before the age limit was stored, and the picker classed it a
  // guest (round 5 TV proof, 2026-10-24: order=adult,kids,guest,guest).
  if (!user.parentalPolicyKnown) {
    return user.isAdministrator ? ProfileKind.adult : null;
  }
  return profileKindFromPolicy(
    maxParentalRating: user.maxParentalRating,
    isAdministrator: user.isAdministrator,
    canManageRecordings: user.canManageRecordings,
  );
}

/// The Discover rows, in the design's order.
const List<HomeSectionType> kDiscoverSections = [
  HomeSectionType.seerrTrending,
  HomeSectionType.seerrPopularMovies,
  HomeSectionType.seerrPopularSeries,
  HomeSectionType.seerrUpcomingMovies,
  HomeSectionType.seerrUpcomingSeries,
];

/// The one Discover row an adult's Home has on by default (the owner, 2026-11-22).
const HomeSectionType kHomeDiscoverRow = HomeSectionType.seerrTrending;

/// The adult lead before 2026-11-22: what a person who never changed their
/// Home has on, in this order ([applyHomeTrimOnce] reads it).
const List<HomeSectionType> _adultLeadBefore1122 = [
  HomeSectionType.liveSports,
  HomeSectionType.startWatching,
  HomeSectionType.resume,
  HomeSectionType.nextUp,
  HomeSectionType.activeRecordings,
  HomeSectionType.latestMedia,
  HomeSectionType.liveTv,
  HomeSectionType.sinceYouWatched1,
  HomeSectionType.sinceYouWatched2,
  HomeSectionType.becauseYouWatched,
  _myMedia,
  ...kDiscoverSections,
];

/// The adult lead of 2026-11-22, before "New for you" (2026-11-23): what the
/// trim leaves on ([applyHomeTrimOnce]), and what [applyNewForYouOnce] looks
/// for.
const List<HomeSectionType> _adultLead1122 = [
  HomeSectionType.liveSports,
  HomeSectionType.startWatching,
  HomeSectionType.resume,
  HomeSectionType.nextUp,
  HomeSectionType.activeRecordings,
  HomeSectionType.latestMedia,
  HomeSectionType.liveTv,
  HomeSectionType.sinceYouWatched1,
  _myMedia,
  kHomeDiscoverRow,
];

/// The kids' and the guests' leads before "New for you" (2026-11-23).
const List<HomeSectionType> _kidsLeadBefore1123 = [
  HomeSectionType.liveSports,
  HomeSectionType.resume,
  HomeSectionType.nextUp,
  HomeSectionType.activeRecordings,
  HomeSectionType.latestMedia,
  HomeSectionType.liveTv,
  _myMedia,
];
const List<HomeSectionType> _guestLeadBefore1123 = [
  HomeSectionType.liveTv,
  HomeSectionType.latestMedia,
  HomeSectionType.activeRecordings,
  HomeSectionType.resume,
  _myMedia,
];

/// The two rows "New for you" replaced (the owner, 2026-11-23).
const Set<HomeSectionType> kRowsInNewForYou = {
  HomeSectionType.activeRecordings,
  HomeSectionType.latestMedia,
};

/// The library tiles ("My Media") in any of their three shapes.
const List<HomeSectionType> kMyMediaSections = [
  HomeSectionType.libraryButtons,
  HomeSectionType.libraryTilesSmall,
];

/// Placeholder in a recipe for "the person's own My Media shape".
const HomeSectionType _myMedia = HomeSectionType.none;

/// The sections each kind of Home leads with, in order. Every one of them is
/// switched on ([_myMedia] is the person's own My Media shape, or the small
/// tiles if they had none on).
List<HomeSectionType> recommendedLead(ProfileKind kind) => switch (kind) {
  ProfileKind.adult => const [
    HomeSectionType.liveSports,
    HomeSectionType.startWatching,
    HomeSectionType.resume,
    HomeSectionType.nextUp,
    HomeSectionType.newForYou,
    HomeSectionType.liveTv,
    HomeSectionType.sinceYouWatched1,
    _myMedia,
    kHomeDiscoverRow,
  ],
  ProfileKind.kids => const [
    HomeSectionType.liveSports,
    HomeSectionType.resume,
    HomeSectionType.nextUp,
    HomeSectionType.newForYou,
    HomeSectionType.liveTv,
    _myMedia,
  ],
  ProfileKind.guest => const [
    HomeSectionType.liveTv,
    HomeSectionType.newForYou,
    HomeSectionType.resume,
    _myMedia,
  ],
};

/// [kind]'s lead before "New for you" (2026-11-23), with Recordings and
/// Recently Added as two rows.
List<HomeSectionType> _leadBefore1123(ProfileKind kind) => switch (kind) {
  ProfileKind.adult => _adultLead1122,
  ProfileKind.kids => _kidsLeadBefore1123,
  ProfileKind.guest => _guestLeadBefore1123,
};

/// Whether a kind of Home keeps the other sections the person had switched
/// on (below its lead), or has only its lead.
bool keepsOtherSections(ProfileKind kind) => kind == ProfileKind.adult;

/// Which sections the adult layout never keeps on below its lead even when a
/// person had them on: the ones the design moves into the lead's own rows.
/// Recordings and Recently Added are in "New for you" (2026-11-23), so a
/// layout that had them on does not show them twice.
const Set<HomeSectionType> _neverKept = kRowsInNewForYou;

/// [current] rearranged into the recommended Home for [kind]: the lead first,
/// switched on, then (adults only) every other section in the person's own
/// order with its own switch, then the rest switched off. Plugin rows and
/// anything else the person made keep their switch and their relative order.
/// Pure.
List<HomeSectionConfig> recommendedHomeSections(
  ProfileKind kind,
  List<HomeSectionConfig> current,
) {
  final byType = <HomeSectionType, HomeSectionConfig>{
    for (final c in current)
      if (c.isBuiltin && c.type != HomeSectionType.none) c.type: c,
  };
  final sorted = List<HomeSectionConfig>.of(current)
    ..sort((a, b) => a.order.compareTo(b.order));

  // The person's own My Media shape: the first one they have on.
  final ownMyMedia = sorted.firstWhere(
    (c) => c.isBuiltin && kMyMediaSections.contains(c.type) && c.enabled,
    orElse: () => const HomeSectionConfig(type: HomeSectionType.libraryTilesSmall),
  );

  final lead = <HomeSectionType>[
    for (final t in recommendedLead(kind))
      t == _myMedia ? ownMyMedia.type : t,
  ];
  final leadSet = lead.toSet();

  final out = <HomeSectionConfig>[];
  var order = 0;
  for (final t in lead) {
    final base = byType[t] ?? HomeSectionConfig(type: t);
    out.add(base.copyWith(enabled: true, order: order++));
  }
  for (final c in sorted) {
    if (c.isBuiltin && leadSet.contains(c.type)) continue;
    if (c.isBuiltin && c.type == HomeSectionType.none) continue;
    final keep = keepsOtherSections(kind) &&
        c.enabled &&
        !(c.isBuiltin && _neverKept.contains(c.type)) &&
        // The other My Media shapes: one is enough.
        !(c.isBuiltin && kMyMediaSections.contains(c.type));
    out.add(c.copyWith(enabled: keep, order: order++));
  }
  return out;
}

/// Applies the recommended Home for [kind] to this person's saved layout,
/// once. True when the layout was changed now. Kids also get larger cards:
/// the posters one size up from medium, and the row spacing off Compact
/// (Compact shrinks the posters).
Future<bool> applyRecommendedHomeOnce(
  UserPreferences prefs, {
  required ProfileKind? kind,
}) async {
  if (kind == null || prefs.get(UserPreferences.recommendedHomeApplied)) {
    return false;
  }
  final before = prefs.homeSectionsConfig;
  final next = recommendedHomeSections(kind, before);
  final changed = HomeSectionConfig.toJsonString(next) !=
      HomeSectionConfig.toJsonString(before);
  if (changed) await prefs.setHomeSectionsConfig(next);
  // The lead turns on as many Since You Watched rows as it names, so the
  // number of rows has to let them all show: it started at one, which hid
  // the second (settings audit 2026-11-21, B #3).
  final sywRows = recommendedLead(kind)
      .where((t) => t.name.startsWith('sinceYouWatched'))
      .length;
  if (sywRows > prefs.get(UserPreferences.sinceYouWatchedNumRows).value) {
    await prefs.set(
      UserPreferences.sinceYouWatchedNumRows,
      SinceYouWatchedNumRows.values.firstWhere((v) => v.value == sywRows),
    );
  }
  if (kind == ProfileKind.kids) {
    final size = prefs.get(UserPreferences.posterSize);
    if (size == PosterSize.small || size == PosterSize.medium) {
      await prefs.set(UserPreferences.posterSize, PosterSize.large);
    }
    if (HomeRowDensity.isCompact(
      prefs.get(UserPreferences.modernHomeRowsPadding),
    )) {
      await prefs.set(
        UserPreferences.modernHomeRowsPadding,
        HomeRowDensity.oldModernMin,
      );
    }
  }
  await prefs.set(UserPreferences.recommendedHomeApplied, true);
  return changed;
}

/// The 2026-11-22 trim (the owner, design drift review M4), once per person, for a
/// person whose Home is still exactly the recommended Home of 2026-10-24:
/// the rows switched on, in that order, and nothing else built in on. Their
/// second Since you watched, Because you watched and four of the five
/// Discover rows go off; nothing moves. Anybody who changed their Home in any
/// way (a row on, off or moved) keeps it exactly as it is. A person the
/// recommended Home has not reached yet gets the trimmed one from it.
///
/// The once is [UserPreferences.homeTrim1122Applied], per person on the
/// server beside the layout, the same shape as [applyRecommendedHomeOnce].
/// True when the layout was changed now.
Future<bool> applyHomeTrimOnce(
  UserPreferences prefs, {
  required ProfileKind? kind,
}) async {
  if (kind == null || prefs.get(UserPreferences.homeTrim1122Applied)) {
    return false;
  }
  if (!prefs.get(UserPreferences.recommendedHomeApplied)) {
    // The recommended Home is still to come, and it is the trimmed one.
    await prefs.set(UserPreferences.homeTrim1122Applied, true);
    return false;
  }
  final before = prefs.homeSectionsConfig;
  final next = trimmedHomeSections(kind, before);
  final changed = next != null;
  if (next != null) await prefs.setHomeSectionsConfig(next);
  await prefs.set(UserPreferences.homeTrim1122Applied, true);
  return changed;
}

/// [current] with the 2026-11-22 trim, or null when it is not the untouched
/// recommended adult Home of 2026-10-24 (then it is the person's own and is
/// left alone). Pure.
List<HomeSectionConfig>? trimmedHomeSections(
  ProfileKind kind,
  List<HomeSectionConfig> current,
) {
  if (kind != ProfileKind.adult) return null;
  final sorted = List<HomeSectionConfig>.of(current)
    ..sort((a, b) => a.order.compareTo(b.order));
  final on = [
    for (final c in sorted)
      if (c.isBuiltin && c.enabled && c.type != HomeSectionType.none) c.type,
  ];
  final ownMyMedia = on.firstWhere(
    kMyMediaSections.contains,
    orElse: () => HomeSectionType.libraryTilesSmall,
  );
  final expected = [
    for (final t in _adultLeadBefore1122) t == _myMedia ? ownMyMedia : t,
  ];
  if (on.length != expected.length) return null;
  for (var i = 0; i < on.length; i++) {
    if (on[i] != expected[i]) return null;
  }
  // The trim's own target, the 2026-11-22 lead: "New for you" comes after
  // it, from [applyNewForYouOnce], which runs next.
  final now = _adultLead1122.toSet();
  final off = {
    for (final t in _adultLeadBefore1122)
      if (t != _myMedia && !now.contains(t)) t,
  };
  return [
    for (final c in current)
      c.isBuiltin && off.contains(c.type) ? c.copyWith(enabled: false) : c,
  ];
}

/// "New for you" in place of Recordings and Recently Added (the owner,
/// 2026-11-23), once per person, for a person whose Home is still exactly
/// the recommended Home of before that day (after the 2026-11-22 trim, for
/// an adult): the rows switched on, in that order, and nothing else built in
/// on. "New for you" goes on where the first of the two was and both go off;
/// nothing else moves. Anybody who changed their Home in any way keeps their
/// two rows, and finds "New for you" in Home rows, switched off. A person the
/// recommended Home has not reached yet gets "New for you" from it.
///
/// The once is [UserPreferences.homeNewForYou1123Applied], per person on the
/// server beside the layout, the same shape as [applyHomeTrimOnce], and it
/// runs after it. True when the layout was changed now.
Future<bool> applyNewForYouOnce(
  UserPreferences prefs, {
  required ProfileKind? kind,
}) async {
  if (kind == null || prefs.get(UserPreferences.homeNewForYou1123Applied)) {
    return false;
  }
  if (!prefs.get(UserPreferences.recommendedHomeApplied)) {
    // The recommended Home is still to come, and it has "New for you".
    await prefs.set(UserPreferences.homeNewForYou1123Applied, true);
    return false;
  }
  final before = prefs.homeSectionsConfig;
  final next = newForYouHomeSections(kind, before);
  final changed = next != null;
  if (next != null) await prefs.setHomeSectionsConfig(next);
  await prefs.set(UserPreferences.homeNewForYou1123Applied, true);
  return changed;
}

/// [current] with "New for you" in place of the two rows, or null when it is
/// not the untouched recommended Home for [kind] of before 2026-11-23 (then
/// it is the person's own and is left alone). Pure.
List<HomeSectionConfig>? newForYouHomeSections(
  ProfileKind kind,
  List<HomeSectionConfig> current,
) {
  final sorted = List<HomeSectionConfig>.of(current)
    ..sort((a, b) => a.order.compareTo(b.order));
  final on = [
    for (final c in sorted)
      if (c.isBuiltin && c.enabled && c.type != HomeSectionType.none) c.type,
  ];
  final ownMyMedia = on.firstWhere(
    kMyMediaSections.contains,
    orElse: () => HomeSectionType.libraryTilesSmall,
  );
  final expected = [
    for (final t in _leadBefore1123(kind)) t == _myMedia ? ownMyMedia : t,
  ];
  if (on.length != expected.length) return null;
  for (var i = 0; i < on.length; i++) {
    if (on[i] != expected[i]) return null;
  }
  // Where the first of the two sat.
  final at = sorted
      .firstWhere((c) => c.isBuiltin && kRowsInNewForYou.contains(c.type))
      .order;
  final out = <HomeSectionConfig>[];
  var placed = false;
  for (final c in current) {
    if (c.isBuiltin && kRowsInNewForYou.contains(c.type)) {
      out.add(c.copyWith(enabled: false));
    } else if (c.isBuiltin && c.type == HomeSectionType.newForYou) {
      out.add(c.copyWith(enabled: true, order: at));
      placed = true;
    } else {
      out.add(c);
    }
  }
  if (!placed) {
    out.add(HomeSectionConfig(type: HomeSectionType.newForYou, order: at));
  }
  return out;
}
