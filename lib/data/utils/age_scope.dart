/// The age limit, applied on this side (the owner, 2026-09-28, of a child's
/// profile: "everything should only show things with their age rating. searches, guide,
/// libraries, etc. so any user with an age restriction should only be
/// displayed things for that restriction").
///
/// Jellyfin filters its own libraries for a profile with a MaxParentalRating,
/// and the server's Unified Search plugin names the guide slots such a
/// profile may not watch (`GET /UnifiedSearch/AgeScope/Guide`). This file is
/// the rule the app applies to what it is handed anyway: the programmes
/// Jellyfin still lists to the profile (it does not recognise the guide's
/// hyphenless "TVMA", measured 2026-09-28: 20 of them reached Kids) and,
/// when the plugin cannot be asked, every programme it has.
///
/// The scale is Jellyfin's: G, TV-Y, TV-G 0; TV-Y7 7; PG, TV-PG 10; PG-13 13;
/// TV-14 14; R, NC-17, TV-MA 17; TV-X, TV-AO 18. A bare number is a minimum
/// age (the antenna guide writes "7", "14", "16"), and so is the number in a
/// regional label such as "MA 15+", "B15" or "18+". This is deliberately a
/// little stricter than Jellyfin, which lets "M 15+" and "B15" through as
/// labels it does not know.
library;

import 'package:server_core/server_core.dart';

import '../viewmodels/live_tv_guide_view_model.dart';

/// What the guide may do with a programme for the signed-in profile.
enum AgeVerdict { allowed, aboveLimit, unrated }

const Map<String, int> _usScores = {
  'APPROVED': 0,
  'G': 0,
  'TV-G': 0,
  'TV-Y': 0,
  'TV-Y7': 7,
  'TV-Y7-FV': 7,
  'PG': 10,
  'TV-PG': 10,
  'PG-13': 13,
  'TV-14': 14,
  'R': 17,
  'NC-17': 17,
  'TV-MA': 17,
  'TV-X': 18,
  'TV-AO': 18,
};

final RegExp _tvRating = RegExp(
  r'^TV[\s-]?(Y7[\s-]?FV|Y7|Y|G|PG|14|MA|X|AO)(?:[\s-]?[DLSV]{1,4})?$',
  caseSensitive: false,
);
final RegExp _bareAge = RegExp(r'^\d{1,2}$');
final RegExp _labelledAge = RegExp(r'^[A-Z]{0,3}\s?-?(\d{1,2})\+?$');

/// A rating label's score on Jellyfin's scale, or null for no rating or one
/// this cannot read ("NR", "Not Rated", "A", an empty string).
int? ageScoreOf(String? rating) {
  if (rating == null) return null;
  final r = rating.trim().toUpperCase();
  if (r.isEmpty) return null;
  final exact = _usScores[r];
  if (exact != null) return exact;
  final tv = _tvRating.firstMatch(r);
  if (tv != null) {
    final core = tv.group(1)!.replaceAll(RegExp(r'[\s-]'), '');
    return _usScores['TV-${core == 'Y7FV' ? 'Y7-FV' : core}'];
  }
  if (_bareAge.hasMatch(r)) {
    final age = int.parse(r);
    return age <= 21 ? age : null;
  }
  final labelled = _labelledAge.firstMatch(r);
  if (labelled != null) {
    final age = int.parse(labelled.group(1)!);
    return age <= 21 ? age : null;
  }
  return null;
}

/// The verdict on one guide programme: the rating decides when there is one;
/// with none, a game is allowed (sport carries no rating), anything else is
/// withheld when the profile blocks unrated programmes, and otherwise it
/// depends on the channel (the owner, 2026-10-04): kept on antenna channels and the
/// internet News, Sports, Kids, Music, Documentary, Religious and Lifestyle
/// ranges, withheld on Movies, Series/Entertainment, Pluto, General and any
/// number not recognised. The same rule as the server's `AgeScope.JudgeGuide`.
///
/// [channelNumber] null means "not known here": the channel rule is then left
/// to the server, whose withheld slots name every such programme, so a row
/// that arrives without its channel's number (a Home card) is not withheld on
/// a guess.
AgeVerdict judgeGuideProgramme({
  required int? maxScore,
  required String? rating,
  bool isSports = false,
  bool blockUnrated = false,
  String? channelNumber,
}) {
  if (maxScore == null) return AgeVerdict.allowed;
  final score = ageScoreOf(rating);
  if (score != null) {
    return score <= maxScore ? AgeVerdict.allowed : AgeVerdict.aboveLimit;
  }
  if (isSports) return AgeVerdict.allowed;
  if (blockUnrated) return AgeVerdict.unrated;
  if (channelNumber == null || unratedKeptOn(channelNumber)) {
    return AgeVerdict.allowed;
  }
  return AgeVerdict.unrated;
}

/// The internet channel ranges the sync scripts number channels into (the
/// server's ChannelCategory, re-verified there): label and first number.
const List<(String, int)> _iptvRanges = [
  ('News', 2000),
  ('Sports', 2100),
  ('Movies & Classic', 2200),
  ('Series, Entertainment & Comedy', 2300),
  ('Kids, Family & Animation', 2500),
  ('Music', 2600),
  ('Documentary, Education, Culture & Science', 2700),
  ('Religious', 2800),
  ('Lifestyle & Interests', 3000),
  ('General & Undefined', 3100),
];

const Set<String> _unratedKept = {
  'News',
  'Sports',
  'Kids, Family & Animation',
  'Music',
  'Documentary, Education, Culture & Science',
  'Religious',
  'Lifestyle & Interests',
};

/// Whether an unrated programme on the channel numbered [channelNumber] is
/// kept for a profile with an age limit (see [judgeGuideProgramme]). Antenna
/// numbers ("N.1") are always kept; Pluto (1000-1999) and anything below 2000
/// or not a number never.
bool unratedKeptOn(String channelNumber) {
  final n = channelNumber.trim();
  if (n.contains('.')) return true;
  final v = int.tryParse(n);
  if (v == null || v < 2000) return false;
  var label = '';
  for (final (l, start) in _iptvRanges) {
    if (v >= start) label = l;
  }
  return _unratedKept.contains(label);
}

/// What a withheld guide cell says, and the notice when it is pressed. No
/// title, no picture: the point is that the programme is not shown.
const String kWithheldProgrammeLabel = 'Not for this profile';
const String kWithheldProgrammeNotice =
    "That program isn't available on this profile.";

/// [programs] for one channel with every programme the profile may not watch
/// replaced by a withheld cell, and every withheld slot Jellyfin left out
/// (which reads as a hole otherwise) filled by one.
///
/// [slots] are the server's withheld slots for this channel; [maxScore] null
/// (no limit) or [isCalm] (CALM! is always allowed) returns [programs] as
/// they are. The result is sorted by start.
/// [programs] for one guide row with every programme carrying one of
/// [blocked] (the profile's Blocked Ratings, upper case) drawn as withheld,
/// the cell an age limit leaves (the owner, 2026-11-21: "the programme shows as
/// withheld, the way age-limited profiles already cover a withheld
/// programme").
List<GuideProgram> withholdBlockedRatings(
  List<GuideProgram> programs, {
  required String channelId,
  required Set<String> blocked,
}) {
  if (blocked.isEmpty) return programs;
  return [
    for (final p in programs)
      if (!p.isWithheld &&
          BlockedRatings.blocks(p.rawData['OfficialRating'], blocked))
        GuideProgram.withheld(
          channelId: channelId,
          startDate: p.startDate,
          endDate: p.endDate,
        )
      else
        p,
  ];
}

List<GuideProgram> withholdForProfile(
  List<GuideProgram> programs, {
  required String channelId,
  required int? maxScore,
  List<WithheldGuideSlot> slots = const [],
  bool blockUnrated = false,
  bool isCalm = false,
  String? channelNumber,
}) {
  if (maxScore == null || isCalm) return programs;
  final slotProgramIds = {
    for (final s in slots)
      if (s.programId != null) s.programId!,
  };
  final out = <GuideProgram>[];
  for (final p in programs) {
    if (p.isWithheld) {
      out.add(p);
      continue;
    }
    final verdict = judgeGuideProgramme(
      maxScore: maxScore,
      rating: p.rawData['OfficialRating']?.toString(),
      isSports: p.isSports,
      blockUnrated: blockUnrated,
      channelNumber: channelNumber,
    );
    if (verdict != AgeVerdict.allowed || slotProgramIds.contains(p.id)) {
      out.add(GuideProgram.withheld(
        channelId: channelId,
        startDate: p.startDate,
        endDate: p.endDate,
      ));
    } else {
      out.add(p);
    }
  }
  for (final s in slots) {
    if (s.channelId != channelId) continue;
    final start = s.startUtc.toLocal();
    final end = s.endUtc.toLocal();
    final overlaps = out.any(
      (p) => start.isBefore(p.endDate) && end.isAfter(p.startDate),
    );
    if (overlaps) continue;
    out.add(GuideProgram.withheld(
      channelId: channelId,
      startDate: start,
      endDate: end,
    ));
  }
  out.sort((a, b) => a.startDate.compareTo(b.startDate));
  return out;
}

/// The shortest stretch between two programmes [withholdGaps] fills. Guide
/// feeds leave a minute or two between programmes now and then; a hidden
/// programme is longer than that.
const Duration kWithheldGapMinimum = Duration(minutes: 5);

/// [programs] (sorted by start, one channel) with every stretch of at least
/// [kWithheldGapMinimum] between two of them filled by a withheld cell.
///
/// For a profile with an age limit on a server that hides from it what it
/// may not watch and names nothing in its place (a Jellyfin without the
/// household plugin): a hole between two programmes is then a programme
/// withheld from the profile, and reads as the same cell the household
/// server's withheld slots draw. Before the first programme and after the
/// last nothing is added: there the guide's data may simply begin or end.
List<GuideProgram> withholdGaps(
  List<GuideProgram> programs, {
  required String channelId,
}) {
  if (programs.length < 2) return programs;
  final out = <GuideProgram>[programs.first];
  var coveredTo = programs.first.endDate;
  for (final p in programs.skip(1)) {
    if (p.startDate.difference(coveredTo) >= kWithheldGapMinimum) {
      out.add(GuideProgram.withheld(
        channelId: channelId,
        startDate: coveredTo,
        endDate: p.startDate,
      ));
    }
    out.add(p);
    if (p.endDate.isAfter(coveredTo)) coveredTo = p.endDate;
  }
  return out.length == programs.length ? programs : out;
}
