/// Home on the television, dense (the owner, 2026-10-24: "it scrolls choppy, the
/// giant pictures at the top take too much room, and there's too much space
/// between rows, so only one row ever is there at a time"; with his photos of
/// the Apple TV app, Netflix, Disney+ and Prime).
///
/// THE LAYOUT. Classic rows with the info band: a small hero at the top (at
/// most ~27% of the screen: [kDenseTvHeroHeight]) that scrolls away once
/// focus is in the rows, where the band takes its place and says what the
/// focused card is (title, year and rating on one line, the reason line,
/// two lines of the story). Under it, landscape cards in tight rows, three
/// whole rows on the 1920 x 1080 screen; each card's second line says how
/// much is left, which episode and its rating ("42m remaining · S1:E3 ·
/// TV-14"), as Disney+ does.
///
/// HOW IT REACHES A TELEVISION: once per person on a TV, the person's own
/// synced layout is switched to it ([applyDenseTvHomeOnce]); every value is
/// an ordinary setting the person can change back in Settings > Home Screen,
/// and the once is kept per person, so a change they make stays. the owner's
/// earlier choices are untouched: the Home order and reason lines, Live
/// sports, Who's watching, Back to the program, Home over the picture.
library;

import 'package:jellyfin_preference/jellyfin_preference.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/platform_detection.dart';

/// The hero's height on a television in the dense layout: 200 of the 745
/// points the Apple TV gives Flutter (27%). It was 320 (43%).
const double kDenseTvHeroHeight = 200;

/// The row heading's padding above and below its title on a TV in Classic
/// rows (16 and 8 before).
const double kDenseTvHeadingTop = 4;
const double kDenseTvHeadingBottom = 4;

/// Classic rows on a television: the dense layout's tuning applies.
bool isDenseTvLayout(UserPreferences prefs) =>
    PlatformDetection.isTV &&
    prefs.get(UserPreferences.homeRowsStyle) == HomeRowsStyle.v1;

/// A row height the layout test uses for the last row on screen (one dense
/// row with its heading, a little over).
const double denseRowHeightForTest = 180;

/// The person's layout switched to the dense TV Home, once. True when it
/// changed something now. Kids get the cards one size larger.
Future<bool> applyDenseTvHomeOnce(
  UserPreferences prefs, {
  required bool isTv,
  bool kids = false,
}) async {
  if (!isTv || prefs.get(UserPreferences.denseTvHomeApplied)) return false;
  var changed = false;
  Future<void> put<T>(Preference<T> p, T v) async {
    if (prefs.get(p) == v) return;
    changed = true;
    await prefs.set(p, v);
  }

  await put(UserPreferences.homeRowsStyle, HomeRowsStyle.v1);
  await put(UserPreferences.homeRowInfoOverlay, true);
  await put(UserPreferences.homeRowsUniversalOverride, true);
  await put(UserPreferences.homeRowsUniversalImageType, ImageType.thumb);
  await put(UserPreferences.posterSize, kids ? PosterSize.large : PosterSize.medium);
  await put(UserPreferences.classicHomeRowsPadding, 0);
  // The band says what the focused card is about, in two lines.
  await put(UserPreferences.hideHomeMediaDescription, false);
  await put(UserPreferences.mediaBarMode, UserPreferences.mediaBarModeBanner);
  await prefs.set(UserPreferences.denseTvHomeApplied, true);
  return changed;
}

/// A card's second line in the dense layout: the time left when it was
/// started, the episode, and the rating ("42m remaining · S1:E3 · TV-14"); a
/// film not started gets its year and rating. Null when there is nothing.
String? denseCardLine(AggregatedItem item) {
  final parts = <String>[];
  final left = remainingWords(item);
  if (left != null) parts.add(left);
  final s = item.parentIndexNumber;
  final e = item.indexNumber;
  if (item.type == 'Episode' && s != null && e != null) {
    parts.add('S$s:E$e');
  } else if (left == null && item.productionYear != null) {
    parts.add('${item.productionYear}');
  }
  final rating = item.officialRating?.trim();
  if (rating != null && rating.isNotEmpty) parts.add(rating);
  return parts.isEmpty ? null : parts.join(' · ');
}

/// "42m remaining", "1h 5m remaining", or null when not started or done.
String? remainingWords(AggregatedItem item) {
  final pos = item.playbackPositionTicks ?? 0;
  final total = item.runTimeTicks ?? 0;
  if (pos <= 0 || total <= 0 || pos >= total || item.isPlayed) return null;
  final minutes = ((total - pos) / 600000000).ceil();
  if (minutes <= 0) return null;
  if (minutes < 60) return '${minutes}m remaining';
  final h = minutes ~/ 60;
  final m = minutes % 60;
  return m == 0 ? '${h}h remaining' : '${h}h ${m}m remaining';
}
