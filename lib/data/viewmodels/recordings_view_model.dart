import '../services/age_scope_guide.dart';
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../../playback/in_progress_recording.dart';
import '../../util/mtv_probe.dart';
import '../../util/recording_grouping.dart';
import '../../util/game_card_art.dart';
import '../../util/sports_game_title.dart';
import '../../util/sports_recording_grouping.dart';
import '../models/sports_recordings.dart';

class RecordingItem {
  final String id;
  final String name;
  final String? channelName;
  final String? episodeTitle;
  final String? seriesName;
  final DateTime? startDate;
  final DateTime? endDate;

  /// When the server says this item was CREATED, which on a recording is the
  /// moment the box started writing it. See [recordedAt], which is what
  /// anything ordering by the capture clock actually reads.
  final DateTime? dateCreated;

  final String? overview;
  final Map<String, dynamic>? imageTags;
  final String? parentThumbItemId;
  final String? parentThumbImageTag;
  final String? seriesId;
  final Map<String, dynamic> rawData;

  /// The TIMER this row was built from, when it was built from one.
  ///
  /// A row for something set to record is drawn from the programme the timer
  /// points at, so [id] is the PROGRAMME's id. Cancelling needs the timer's
  /// own id, and sending the programme id to the cancel endpoint cancels
  /// nothing. Null on a row that is a recording rather than a booking.
  final String? timerId;

  const RecordingItem({
    required this.id,
    required this.name,
    this.channelName,
    this.episodeTitle,
    this.seriesName,
    this.startDate,
    this.endDate,
    this.dateCreated,
    this.overview,
    this.imageTags,
    this.parentThumbItemId,
    this.parentThumbImageTag,
    this.seriesId,
    required this.rawData,
    this.timerId,
  });

  factory RecordingItem.fromJson(
    Map<String, dynamic> json, {
    String? timerId,
  }) {
    return RecordingItem(
      id: json['Id']?.toString() ?? '',
      name: json['Name'] as String? ?? '',
      channelName: json['ChannelName'] as String?,
      episodeTitle: json['EpisodeTitle'] as String?,
      seriesName: json['SeriesName'] as String?,
      startDate: json['StartDate'] != null
          ? DateTime.tryParse(json['StartDate'] as String)
          : null,
      endDate: json['EndDate'] != null
          ? DateTime.tryParse(json['EndDate'] as String)
          : null,
      dateCreated: json['DateCreated'] is String
          ? DateTime.tryParse(json['DateCreated'] as String)
          : null,
      overview: json['Overview'] as String?,
      imageTags: json['ImageTags'] as Map<String, dynamic>?,
      parentThumbItemId: json['ParentThumbItemId']?.toString(),
      parentThumbImageTag: json['ParentThumbImageTag'] as String?,
      seriesId: json['SeriesId']?.toString(),
      rawData: json,
      timerId: timerId,
    );
  }

  /// Is this row still being recorded at this moment?
  ///
  /// Reads the two marks a still-open recording carries. Kept as a
  /// getter on the row rather than at each call site so the screen and
  /// the list that feeds it cannot disagree about what is live.
  bool get isRecordingNow => InProgressRecording.isRecordingNow(rawData);

  /// WHERE THE FILE ACTUALLY IS, and the only thing on this row that can tell
  /// a recording from an ordinary library file. See [isRecordedByTheBox].
  ///
  /// Has to be ASKED FOR in `Fields`, exactly like [dateCreated], and is
  /// absent from the response otherwise. See [_fetchRecordings].
  ///
  /// Null rather than empty when the server withholds it, because "withheld"
  /// and "stored at the empty path" must be told apart: the filter fails OPEN
  /// on null, and would wrongly throw the row away on ''.
  String? get path {
    final value = rawData['Path'];
    return value is String && value.isNotEmpty ? value : null;
  }

  /// Does this row carry a mark that ONLY THE DVR puts on things?
  ///
  /// Measured against the household's own server 2026-09-19: of the 1808
  /// library files the recordings feed wrongly hands back, NOT ONE carries
  /// `TimerId`, `SeriesTimerId`, `Status`, `ChannelName` or `StartDate`. All
  /// 1808 are bare of every one of them. So any single one of these marks is
  /// proof the box made this row, whatever its path says or fails to say.
  ///
  /// This exists so [isRecordedByTheBox] can NEVER throw away a capture that
  /// is still being written. A recording in flight is the row a household is
  /// most likely to be waiting for, and it is also the row whose shape differs
  /// most from the rest, so it is given a way through the filter that does not
  /// depend on paths at all.
  bool get carriesDvrMarks =>
      rawData['Type']?.toString() == 'Recording' ||
      rawData['TimerId'] != null ||
      rawData['SeriesTimerId'] != null ||
      rawData['Status'] != null ||
      isRecordingNow;

  /// WHEN THE BOX CAUGHT THIS. The capture clock, and the only date on a
  /// recording that answers "what landed lately".
  ///
  /// NOT [PremiereDate], which is the ORIGINAL AIR DATE. Measured on the
  /// household's server 2026-09-19: 1838 of the 1858 recordings have a
  /// premiere year that is not the year they were recorded, so a "Recent"
  /// strip built on the premiere date is a wall of 1990s sitcoms. A Handy
  /// House episode caught last night carries `PremiereDate`
  /// 1995-10-17 and belongs at the TOP of Recent, not the bottom.
  ///
  /// [StartDate] first, because a recording still being written carries one
  /// and it is the live, authoritative start. Measured the same evening,
  /// every one of the 1858 FINISHED recordings comes back with no StartDate,
  /// no EndDate, no ChannelName and no Status -- the server hands them over
  /// as ordinary library items -- which is why the whole screen fell to its
  /// undated branch and ordered itself alphabetically.
  ///
  /// [DateCreated] is that missing clock, and it is the real one. Measured
  /// against the files on the box: the comedy special has DateCreated
  /// 2026-09-16T04:17:08Z and the DVR wrote it to a file named
  /// `... 2026_09_16_00_17_00.mkv` -- 00:17 local is 04:17 UTC, the same
  /// instant. Its file was last written at 05:37 UTC, which is that start
  /// plus the eighty minutes it runs. DateCreated is the moment the
  /// recording STARTED, on all 1858 of them, with none missing.
  ///
  /// It has to be ASKED FOR: `DateCreated` is absent from the response
  /// unless it is named in `Fields`. See [_fetchRecordings].
  DateTime? get recordedAt => startDate ?? dateCreated;

  /// What a card calls this recording: a recorded game's own title from the
  /// server ("Washington at Lakeside State, Sat Nov 14 4:15 PM", see
  /// `sports_game_title.dart`), otherwise its name. For display only.
  String get displayName => sportsGameTitle(rawData) ?? name;

  String get subtitle {
    final parts = <String>[];
    if (channelName != null && channelName!.isNotEmpty) parts.add(channelName!);
    if (episodeTitle != null && episodeTitle!.isNotEmpty) {
      parts.add(episodeTitle!);
    }
    return parts.join(' \u2022 ');
  }

  /// A recording's own picture, with the recording's own artwork preferred over
  /// anything borrowed from the series it belongs to.
  ///
  /// The card this feeds is a fixed landscape shape, so the order below is
  /// landscape-first, and it matches what a recording actually carries: a
  /// recording, an episode and a programme all keep their own wide picture in
  /// the Primary slot, which is why Primary is asked for before Thumb rather
  /// than after it. Borrowing the series' picture comes last, because every
  /// recording of one series borrows the same one and a row of identical
  /// pictures tells a viewer nothing the titles did not already say.
  ///
  /// Three things were wrong here and each had a visible consequence:
  ///
  ///  * a Thumb tag was answered with the Backdrop address. A recording that
  ///    has a Thumb and no Backdrop got a 404, and a 404 is drawn as the empty
  ///    placeholder with no second attempt, so artwork that existed was never
  ///    shown.
  ///  * no tag was ever sent. The tag is what makes the address change when the
  ///    picture changes, so without it a viewer who had already seen the old
  ///    picture kept being handed it from cache. That is the failure that
  ///    matters most right now: recordings are having their artwork replaced,
  ///    and an address that cannot change would have hidden every replacement.
  ///  * the series fallback also used the Backdrop address for a Thumb id.
  ///
  /// Sizes are unchanged from before deliberately, so nothing about the layout
  /// moves.
  /// The picture for a card that stands for a SHOW rather than for the one
  /// recording behind it.
  ///
  /// the owner, 2026-09-20: *"series and movie rows should be first, using the same
  /// pitcure cards as the main screen, not screengrabs from the recording"*.
  ///
  /// [imageUrl] is right for a card that means one episode: it prefers that
  /// episode's own Primary image, which off a DVR is a frame grabbed out of
  /// the capture. On a collapsed card that frame is actively misleading, since
  /// the card stands for the whole show and the grab comes from whichever
  /// episode happened to be chosen as the representative. Measured against the
  /// household's own server: every recording comes back as an `Episode` with a
  /// `SeriesId` and its own `Primary` tag, so the poster the rest of the app
  /// draws is one hop away and was simply never asked for.
  ///
  /// No tag is passed with the series id on purpose. The tag belongs to the
  /// episode's image, not the series', and sending it would ask the server for
  /// a version of the poster that does not exist.
  String? showImageUrl(ImageApi imageApi) {
    final id = seriesId;
    // WITH THE SERIES' OWN TAG, AND ONLY WITH IT. Jellyfin hands every
    // episode a `SeriesPrimaryImageTag` when the series HAS a poster
    // (measured against the household's server: present on every recording
    // whose show has one), and without it the address never changes when the
    // artwork does. The episode's own ImageTags['Primary'] must NOT be sent
    // with the series id: it belongs to the episode's picture, not the poster.
    //
    // No tag means the series has no poster at all. Asking for one anyway is
    // a 404, and a 404 is drawn as the fault placeholder with no second
    // attempt: that is what "Weekly Game Recaps" and "NFL Game Re-Airs" showed
    // on the Recordings screen (the owner, 2026-09-26: "any recording for a team
    // should carry that teams art throughout all of the screens"). The
    // recording's own picture is the right answer then, and the server now
    // gives every team recording one.
    final tag = rawData['SeriesPrimaryImageTag'];
    if (id != null && id.isNotEmpty && tag is String && tag.isNotEmpty) {
      return imageApi.getPrimaryImageUrl(id, maxHeight: 300, tag: tag);
    }
    // A film, a show with no poster, or anything the server gave no show
    // for: its own picture, poster first because this card is a poster.
    return _ownImageUrl(imageApi, preferThumb: false);
  }

  /// The picture for a 16:9 card of this one recording.
  ///
  /// The Thumb first, because a Thumb is landscape by definition and this
  /// card is landscape. A film's Primary is a 2:3 poster, and a team
  /// recording's poster centre-cropped to 16:9 cuts both logos in half. For
  /// an ordinary recording nothing changes: the box gives it a Primary (the
  /// frame or the episode's still, both landscape) and no Thumb.
  String? imageUrl(ImageApi imageApi) =>
      _ownImageUrl(imageApi, preferThumb: true);

  String? _ownImageUrl(ImageApi imageApi, {required bool preferThumb}) {
    final tags = imageTags;

    String? tagOf(String type) {
      final value = tags?[type];
      return value is String && value.isNotEmpty ? value : null;
    }

    final ownPrimary = tagOf('Primary');
    final ownThumb = tagOf('Thumb');
    String primary() =>
        imageApi.getPrimaryImageUrl(id, maxHeight: 300, tag: ownPrimary);
    String thumb() =>
        imageApi.getThumbImageUrl(id, maxWidth: 400, tag: ownThumb);

    if (preferThumb && ownThumb != null) return thumb();
    if (ownPrimary != null) return primary();
    if (ownThumb != null) return thumb();
    // Backdrops are a list and Jellyfin reports them in BackdropImageTags,
    // never in ImageTags; the ImageTags['Backdrop'] this used to read could
    // not be set, so a recording with only a backdrop drew nothing.
    final backdrops = rawData['BackdropImageTags'];
    final ownBackdrop = backdrops is List && backdrops.isNotEmpty
        ? backdrops.first?.toString()
        : tagOf('Backdrop');
    if (ownBackdrop != null && ownBackdrop.isNotEmpty) {
      return imageApi.getBackdropImageUrl(id, maxWidth: 400, tag: ownBackdrop);
    }
    if (parentThumbItemId != null) {
      return imageApi.getThumbImageUrl(
        parentThumbItemId!,
        maxWidth: 400,
        tag: parentThumbImageTag,
      );
    }
    return null;
  }
}

/// Newest capture first: the order a box of recordings is read in.
///
/// The counterpart of `compareByWatchOrder` in `recording_grouping.dart`, and
/// deliberately a different order from it. That one answers "what do I put on
/// next" and runs oldest-episode-first down a show's own numbering; this one
/// answers "what landed lately" and runs newest-first down the capture clock.
/// A re-run of series one caught last night is FIRST here and LAST there, and
/// both are correct.
///
/// UNDATED LAST, never first, which is the rule every other ordering in these
/// two files already uses: a recording nobody can date is not evidence of
/// being recent.
///
/// STABLE, and that is the whole reason this is a function and not a bare
/// comparator handed to `List.sort`. Dart's sort is introsort and is NOT
/// stable, so anything the clock cannot separate -- two recordings sharing a
/// timestamp, or a server that sent no dates at all -- would be free to come
/// back in a different order on every draw. Two things turn on that:
///
///  * A strip that reshuffles under a viewer who has not touched anything is
///    the kind of fault a household reads as the box being broken.
///  * Anything the clock cannot order must keep THE ORDER THE SERVER SENT.
///    Sorting those by title instead would be the very defect this change
///    exists to remove, reintroduced as a tiebreak.
///
/// So position in the incoming list is the final tiebreak, which makes this a
/// stable sort by the capture clock: dated recordings come out chronological,
/// and undated ones are left exactly as they arrived.
List<RecordingItem> sortedByNewestRecordedFirst(List<RecordingItem> items) {
  final indexed = <(int, RecordingItem)>[
    for (var i = 0; i < items.length; i++) (i, items[i]),
  ];
  indexed.sort((a, b) {
    final aAt = a.$2.recordedAt;
    final bAt = b.$2.recordedAt;
    if (aAt != null && bAt != null) {
      final byTime = bAt.compareTo(aAt);
      if (byTime != 0) return byTime;
    } else if (aAt != null) {
      return -1;
    } else if (bAt != null) {
      return 1;
    }
    return a.$1.compareTo(b.$1);
  });
  return <RecordingItem>[for (final entry in indexed) entry.$2];
}

/// THE DVR'S OWN OUTPUT FOLDERS, as the server itself names them.
///
/// Jellyfin keeps three recording paths, and this household writes to all
/// three. Read from `/System/Configuration/livetv` on 2026-09-19:
///
/// ```
/// RecordingPath        /dvr/recordings/other     1 recording
/// MovieRecordingPath   /dvr/recordings/movies    0 recordings
/// SeriesRecordingPath  /dvr/recordings/shows    54 recordings
/// ```
///
/// SO /dvr/recordings/other IS NOT THE ONLY DVR ROOT, and that is worth
/// saying loudly: the Recordings library on this server lists that path and
/// only that path, so anything written against the Recordings library alone
/// would have shown the household ONE of its fifty-five recordings and hidden
/// the other fifty-four. Measured: asking `/Items` for the Recordings
/// virtual folder recursively returns 3 rows.
///
/// Asked of the server rather than written down here, so that moving the
/// DVR's output does not quietly empty the tab.
///
/// Each root comes back with a trailing slash, so a root cannot claim a
/// sibling that merely starts the same way: /dvr/recordings/movies must not
/// swallow /dvr/recordings/movies-archive.
List<String> dvrRootsFromConfiguration(Map<String, dynamic> configuration) {
  const keys = <String>[
    'RecordingPath',
    'MovieRecordingPath',
    'SeriesRecordingPath',
  ];
  final roots = <String>{};
  for (final key in keys) {
    final value = configuration[key];
    if (value is! String || value.isEmpty) continue;
    roots.add(value.endsWith('/') ? value : '$value/');
  }
  return List<String>.unmodifiable(roots);
}

/// IS THIS ROW SOMETHING THE BOX RECORDED, or a file out of the library?
///
/// THE DEFECT THIS EXISTS FOR. the owner does not have 1858 recordings. He has 55.
/// Measured against his own server three times on 2026-09-19:
///
/// ```
/// /LiveTv/Recordings   1863 rows
///    /media/tv         1756   his TV library
///    /media/movies       52   his film library
///    /dvr/recordings/*   55   his actual recordings
/// ```
///
/// THE CAUSE IS LIBRARY CONFIGURATION, NOT APP CODE. His Shows library lists
/// BOTH /dvr/recordings/shows AND /media/tv; his Movies library lists BOTH
/// /dvr/recordings/movies AND /media/movies. Jellyfin's recordings endpoint
/// returns everything held in any library that contains a DVR path, so his
/// whole collection comes back as recordings. Confirmed against
/// `/Library/VirtualFolders`.
///
/// WHY THE FILTER IS HERE AND NOT A QUERY. There is no server-side question
/// that separates the two sets, because Jellyfin has merged them into one
/// library: the DVR rows and the library rows in the Shows library share the
/// same parent, the same ancestors and the same collection folder. They
/// differ in exactly one thing the server will tell us, which is where the
/// file is. So this is a path test, and it runs here.
///
/// WHY NOT FILTER ON THE CLOCK, which was the other candidate. An earlier
/// reading held that the real recordings carry a whole-minute `DateCreated`
/// (a timer firing) while library files carry sub-second precision (a file
/// being imported). CHECKED, AND IT IS HALF TRUE, and the half that fails is
/// the dangerous half:
///
/// ```
/// library files that are whole-minute      0 of 1808   <- the rule holds
/// recordings that are NOT whole-minute     8 of   55   <- the rule breaks
/// ```
///
/// Eight genuine recordings carry a sub-second DateCreated, among them
/// "The Hollisters S03E15" and the comedy special. A clock filter would
/// have hidden all eight. The path test hides none: every one of the 55 sits
/// under a DVR root and not one of the 1808 does.
///
/// AND THE 1808 REALLY ARE NOT RECORDINGS, which was the thing worth being
/// careful about, because post-processing a finished recording into the
/// library would make filtering these out an act of hiding a household's
/// recordings. Two measurements say it is not happening on this box: the
/// server has NO recording post-processor configured at all
/// (`RecordingPostProcessor` is absent from its Live TV configuration, so
/// nothing moves a finished file anywhere), and none of the 1808 carries a
/// DVR-written filename or any of the marks in [RecordingItem.carriesDvrMarks].
///
/// FAILS OPEN, THREE TIMES OVER, and that shape is deliberate. Showing a
/// household too much is a wrong screen. Hiding a household's recordings is a
/// tab that lies about what the box holds, and there is no way for a viewer to
/// tell that it is lying. So every case this cannot decide is decided in
/// favour of showing the row:
///
///  * a row carrying DVR marks is kept whatever its path, which is what keeps
///    an IN-PROGRESS recording on screen;
///  * if the DVR roots could not be read at all, nothing is filtered;
///  * if a row came back with no path, that row is kept.
///
/// The second of those is not hypothetical. The roots are read from
/// `/System/Configuration/livetv`, which both of this household's accounts
/// can reach because both are administrators. Whether a non-administrator
/// can reach it was NOT determined, and this is what happens if one cannot:
/// the tab shows too much, exactly as it does today, rather than showing
/// nothing.
bool isRecordedByTheBox(RecordingItem item, List<String> dvrRoots) {
  if (item.carriesDvrMarks) return true;
  if (dvrRoots.isEmpty) return true;
  final path = item.path;
  if (path == null) return true;
  for (final root in dvrRoots) {
    if (path.startsWith(root)) return true;
  }
  return false;
}

/// [isRecordedByTheBox] over a whole strip, keeping the order it was given.
List<RecordingItem> onlyRecordedByTheBox(
  List<RecordingItem> items,
  List<String> dvrRoots,
) =>
    <RecordingItem>[
      for (final item in items)
        if (isRecordedByTheBox(item, dvrRoots)) item,
    ];

class TimerItem {
  final String id;
  final String name;
  final String? channelName;
  final String? seriesTimerId;
  final DateTime? startDate;
  final DateTime? endDate;
  final Map<String, dynamic>? programInfo;
  final Map<String, dynamic> rawData;

  const TimerItem({
    required this.id,
    required this.name,
    this.channelName,
    this.seriesTimerId,
    this.startDate,
    this.endDate,
    this.programInfo,
    required this.rawData,
  });

  factory TimerItem.fromJson(Map<String, dynamic> json) {
    return TimerItem(
      id: json['Id']?.toString() ?? '',
      name: json['Name'] as String? ?? '',
      channelName: json['ChannelName'] as String?,
      seriesTimerId: json['SeriesTimerId']?.toString(),
      startDate: json['StartDate'] != null
          ? DateTime.tryParse(json['StartDate'] as String)
          : null,
      endDate: json['EndDate'] != null
          ? DateTime.tryParse(json['EndDate'] as String)
          : null,
      programInfo: json['ProgramInfo'] as Map<String, dynamic>?,
      rawData: json,
    );
  }

  /// Is this a booking the server still means to record? See
  /// [timerWillRecord].
  bool get willRecord => timerWillRecord(rawData);
}

/// Statuses on a `/LiveTv/Timers` row that mean the booking is NOT going to
/// record: the server stood it down, it already happened, or it failed.
const Set<String> _timerStatusesThatWillNotRecord = <String>{
  'Cancelled',
  'Completed',
  'Error',
};

/// Will the booking behind this raw `/LiveTv/Timers` row actually record?
///
/// THE TIMER LIST IS NOT THE SCHEDULE. The server keeps a row for every
/// airing a series rule LOOKED AT, not only the ones it will take. A rule set
/// to new showings only stands a repeat down by leaving its timer in place
/// with `Status: Cancelled`, and it does the same to an episode the household
/// already holds. Measured on the household's server 2026-09-26 04:09 UTC:
/// 163 timers, 113 of them Cancelled. Night Desk alone had 17 rows, 15 of
/// them Cancelled repeats of series 26 on an internet marathon channel
/// (`IsRepeat: true`) and exactly 2 New on KAAA (series 28, episodes 40 and
/// 41). the owner, on the Apple TV that night: *"the recording schedule shows many
/// night desks, but the manager shows 2 coming up. It's set to only record
/// new episodes."* The Recording Manager counts what stands; the Schedule was
/// drawing every row.
///
/// The server itself does not count a stood-down row as booked: the programme
/// nested under each of the 113 Cancelled rows carried no `TimerId` and no
/// `Status`, while all 50 New rows carried both, so the guide already draws
/// those airings as plain listings. This is the same line, drawn for every
/// list the app builds from the timer feed directly, so the Schedule, the
/// "Scheduled in the next 24 hours" strip, the home row and the Recording
/// Manager cannot disagree about what is coming up.
///
/// A row with no `Status` at all is kept. Absence is not a stand-down, and
/// dropping it would hide a booking on the strength of a field that never
/// arrived.
bool timerWillRecord(Map<String, dynamic> raw) {
  final status = raw['Status']?.toString();
  if (status == null) return true;
  return !_timerStatusesThatWillNotRecord.contains(status);
}

/// What the "Scheduled in the next 24 hours" strip shows, from the raw
/// `/LiveTv/Timers` rows.
///
/// Bounded at BOTH ends. It used to check only the far end
/// (`isBefore(now + 24h)`), so a timer whose start had already gone by was
/// still listed as coming up (TODO.md 5874). A booking that started before
/// [now] is not coming up: if it is recording it belongs with the recordings
/// (below), and if it is not, it is not going to. The home screen's
/// `upcomingFromTimers` draws the same line at the same place, so the two
/// strips cannot disagree about what is still ahead.
///
/// Pure, with [now] passed in, so the bound is testable without a clock.
List<RecordingItem> comingUpFromTimers(
  Iterable<Map<String, dynamic>> timers, {
  required DateTime now,
}) {
  final next24h = now.add(const Duration(days: 1));
  return timers
      .map((json) => TimerItem.fromJson(json))
      .where(
        (t) =>
            t.startDate != null &&
            !t.startDate!.isBefore(now) &&
            t.startDate!.isBefore(next24h),
      )
      // A booking the server stood down is not coming up either: a rule set
      // to new showings only leaves each repeat it turned down in the feed
      // as `Status: Cancelled`. See [timerWillRecord].
      .where((t) => t.willRecord)
      // Something being recorded at this moment is not something coming up,
      // and this strip is what is coming up. It belongs with the
      // recordings below, where it can be watched from the start while the
      // rest of it arrives, and where it carries the "Recording now" mark.
      //
      // Leaving it here was also the one row on the screen that could not
      // be opened at all. A row built from a timer is built from the
      // programme it is set to record, so its id is the programme's, and
      // asking that id for playback is answered with HTTP 500 (measured
      // 2026-09-14). The recording's own row has a real id and plays.
      //
      // The home screen already separates these two the same way, for the
      // same reason: see `upcomingFromTimers` in `start_watching_row.dart`.
      // Stopping one early is unaffected and still lives on the Schedule
      // tab, which lists every booking that still stands.
      .where((t) => !InProgressRecording.isRecordingNow(t.rawData, now: now))
      .map((timer) {
        final programData = timer.programInfo;
        if (programData != null) {
          return RecordingItem.fromJson(programData, timerId: timer.id);
        }
        return RecordingItem(
          id: timer.id,
          name: timer.name,
          channelName: timer.channelName,
          startDate: timer.startDate,
          endDate: timer.endDate,
          rawData: timer.rawData,
          timerId: timer.id,
        );
      })
      .toList();
}

/// The sections the Recordings tab is made of, in the order it draws them.
///
/// Named rather than positional so a later pass can let a household put them
/// in its own order without every other part of the screen having to agree
/// about what "the third row" means. The screen turns each one into its
/// heading; the ids carry no words of their own, because a heading a viewer
/// reads belongs in the translations and not in an enum.
enum RecordingsSectionId {
  scheduledNext24h,
  recent,
  series,
  movies,
  sports,
  kids,

  /// Everything the box recorded that none of the four categories above
  /// claimed. See [RecordingsViewModel.otherRecordings] for what actually
  /// lands here and why the screen would otherwise never show it at all.
  other,
}

/// One section of the Recordings tab: which section it is, and what is in it.
///
/// Deliberately the same shape as [ScheduleGroup] in `schedule_view_model.dart`,
/// which the Schedule tab in the same screen is already drawn from with a
/// single loop. The Recordings tab used to be six hand-written rows over six
/// hand-written getters, so the one screen contained two different ideas of
/// what a section is.
class RecordingsSection {
  final RecordingsSectionId id;
  final List<RecordingItem> items;

  const RecordingsSection({required this.id, required this.items});
}

/// How many recordings the "Recent" strip holds.
///
/// The one strip on this screen that is a window rather than a whole
/// category: it answers "what has landed lately", and everything in it
/// appears again under TV Series or Movies, so nothing is out of reach
/// because of it.
///
/// IT IS NO LONGER A `Limit` SENT TO THE SERVER, and the reason is the whole
/// subject of [isRecordedByTheBox]. A server-side limit is a window over the
/// set the SERVER has, and that set is this household's entire library:
/// 1863 rows of which 55 are recordings. Filtering a window is the wrong
/// order of operations, and it fails in a way nobody would see coming.
/// Measured on his box 2026-09-19, the recordings feed comes back strictly
/// newest-DateCreated first, so:
///
/// ```
/// first   40 rows the server sends: 35 of the 55 recordings
/// first 1000 rows the server sends: 35 of the 55 recordings
/// all   1863 rows:                  55 of the 55
/// ```
///
/// The last real recording sits at POSITION 1847. Twenty of the owner's recordings
/// are older than nearly every file in his library, so a forty-row window
/// filtered afterwards is a Recent strip missing twenty recordings. Worse, it
/// is unstable in the one direction that matters: import two hundred episodes
/// into /media/tv tomorrow and they take the top two hundred places, so a
/// forty-row window filtered afterwards would be EMPTY on the morning after
/// a night of recording.
///
/// So Recent is now taken from the strips beside it, which are already
/// fetched, already filtered and already in capture order. The earlier note
/// here said that union was "tried and rejected, because it makes a strip
/// whose whole point is being a cheap window into a function of the four
/// uncapped requests beside it". That reasoning is void: the window was only
/// cheap while it was honest, and it was never honest. Dropping it also
/// removes a fifth request from every load.
const int recentStripLimit = 40;

enum RecordingsState { loading, ready, error }

class RecordingsViewModel extends ChangeNotifier {
  final MediaServerClient _client;

  RecordingsViewModel(this._client);

  ImageApi get imageApi => _client.imageApi;

  RecordingsState _state = RecordingsState.loading;
  RecordingsState get state => _state;

  List<RecordingItem> _recentRecordings = const [];
  List<RecordingItem> get recentRecordings => _recentRecordings;

  List<RecordingItem> _seriesRecordings = const [];
  List<RecordingItem> get seriesRecordings => _seriesRecordings;

  List<RecordingItem> _movieRecordings = const [];
  List<RecordingItem> get movieRecordings => _movieRecordings;

  /// Every sports recording on the box, each once: what the server flags
  /// `IsSports`, plus what [splitOutSports] took out of TV Series, Movies and
  /// Other. See `sports_recording_grouping.dart` for the rule and the owner's
  /// words.
  List<RecordingItem> _sportsRecordings = const [];
  List<RecordingItem> get sportsRecordings => _sportsRecordings;

  /// What was worked out about each sports recording at the last [load]:
  /// sport or not, game or not, whose game, and which airing it is a piece
  /// of. Keyed by recording id.
  Map<String, SportsFacts> _sportsFacts = const {};

  /// The Sports row's cards: a followed team's games gathered under the
  /// team, pieces of one airing drawn once, the rest one card per show. See
  /// [groupSportsRecordings]. Rebuilt whenever [sportsRecordings] changes.
  List<RecordingGroup> _sportsGroups = const [];
  List<RecordingGroup> get sportsGroups => _sportsGroups;

  /// Whether [item] is a game, as the Sports row decides it (the pieces of
  /// one airing judged together, so a piece that lost its guide data is
  /// still a game). Falls back to the guide rule for a recording the last
  /// [load] did not judge.
  bool isGameRecording(RecordingItem item) =>
      _sportsFacts[item.id]?.isGame ?? isGameItem(item.rawData);

  /// The picture for a card standing for [item] on a poster strip: a game's
  /// own (its matchup card), anything else its show's poster
  /// ([RecordingItem.showImageUrl]). the owner, 2026-10-05: "sport small cards
  /// should use each games own picture". See `game_card_art.dart`.
  ///
  /// [standsFor] is how many recordings the card stands for. A card for
  /// several (a show's card, a followed team's "3 games") is the show or the
  /// team, not one game, so it keeps the show's picture: one game's matchup
  /// card on it would name a game the card does not mean (the owner, 2026-11-17:
  /// the matchup card is for the card that IS the game).
  String? cardImageUrl(RecordingItem item, {int standsFor = 1}) =>
      gameArtFor(item, standsFor: standsFor)?.url ??
      item.showImageUrl(imageApi);

  /// The game's own picture for a poster card standing for [standsFor]
  /// recordings, or null for a non-game, a game with none, or a card that
  /// stands for more than one.
  OwnGameArt? gameArtFor(RecordingItem item, {int standsFor = 1}) =>
      standsFor > 1
          ? null
          : ownGameArt(
              item.rawData,
              imageApi,
              id: item.id,
              isGame: isGameRecording(item),
              portrait: true,
            );

  List<RecordingItem> _kidsRecordings = const [];
  List<RecordingItem> get kidsRecordings => _kidsRecordings;

  /// EVERYTHING THE BOX RECORDED THAT NONE OF THE FOUR CATEGORIES CLAIMED.
  ///
  /// The four requests above are the app's ONLY source of recordings, so a
  /// row none of them returns is not merely unsectioned: it is never fetched,
  /// it is not in [recordedItems], it is not in the count on the pill, and
  /// nothing on the screen hints that it exists. On a box shared by
  /// several homes an invisible recording is the one failure a viewer cannot
  /// work around, because they cannot tell it from a recording that was
  /// never made.
  ///
  /// WHETHER ANYTHING IS ACTUALLY IN IT, measured against the household's own
  /// server 2026-09-19 rather than argued about:
  ///
  /// ```
  /// /LiveTv/Recordings                1863 rows: 1810 Episode, 53 Movie
  ///   IsSeries=true                   1810   exactly the Episodes
  ///   IsMovie=true                      53   exactly the Movies
  ///   IsSports=true                      0
  ///   IsKids=true                       14   all of them inside the above
  ///   IsSeries=false&IsMovie=false       0
  /// ```
  ///
  /// So of the 55 recordings the box holds, ZERO fall outside every category
  /// today, and this strip is empty on his screen. It is here for the case
  /// the measurement cannot reach: `IsSeries` selects Episode and `IsMovie`
  /// selects Movie, and A RECORDING STILL BEING WRITTEN IS NEITHER. Measured
  /// 2026-09-14 and written up in `in_progress_recording.dart`: an open
  /// capture comes back `Type: "Recording"`, and only a finished one comes
  /// back Episode or Movie. Nothing was recording on the box tonight, so
  /// whether Jellyfin 12.1 applies that type before or after the category
  /// filter could not be settled by reading; the strip costs one request
  /// that returned nothing, and the thing it guards is the row a household
  /// is most likely to be waiting for.
  ///
  /// It asks the server rather than subtracting client-side, so the app never
  /// has to restate what the server means by each category. Only `IsSeries`
  /// and `IsMovie` are sent false, because a false on the other three is
  /// ignored: measured the same evening, `IsKids=true` returns 14 and
  /// `IsKids=false` returns all 1863, and `IsSports=false` and `IsNews=false`
  /// likewise return all 1863. Sending them would read as a filter that is
  /// not one. Anything the four strips did claim is taken out below, so a
  /// server that answers a false flag more generously than this one cannot
  /// put the same recording on the screen twice.
  List<RecordingItem> _otherRecordings = const [];
  List<RecordingItem> get otherRecordings => _otherRecordings;

  List<RecordingItem> _scheduledNext24h = const [];
  List<RecordingItem> get scheduledNext24h => _scheduledNext24h;

  /// Every section of the Recordings tab, in the order it is drawn.
  ///
  /// Empty sections are included: the screen decides what to do with an empty
  /// one, and a later reordering pass needs the whole set to order, not just
  /// the ones that happen to have something in them today.
  /// ORDER SET BY THE OWNER, 2026-09-20: "series and movie rows should be first
  /// ... scheduled recordings should be at the bottom".
  ///
  /// The reasoning is the household's, and it is sound: Series and Movies are
  /// what somebody actually came to this screen to watch, and what is going to
  /// be recorded in the next day is a thing you check, not a thing you press.
  /// Putting the schedule first meant the first row on the screen was the one
  /// row whose cards cannot be played.
  ///
  /// Recent, Sports, Kids and Other keep the order they already had relative
  /// to each other; only the two ends moved.
  List<RecordingsSection> get sections => [
        RecordingsSection(
          id: RecordingsSectionId.series,
          items: _seriesRecordings,
        ),
        RecordingsSection(
          id: RecordingsSectionId.movies,
          items: _movieRecordings,
        ),
        RecordingsSection(
          id: RecordingsSectionId.recent,
          items: _recentRecordings,
        ),
        RecordingsSection(
          id: RecordingsSectionId.sports,
          items: _sportsRecordings,
        ),
        RecordingsSection(id: RecordingsSectionId.kids, items: _kidsRecordings),
        RecordingsSection(
          id: RecordingsSectionId.other,
          items: _otherRecordings,
        ),
        RecordingsSection(
          id: RecordingsSectionId.scheduledNext24h,
          items: _scheduledNext24h,
        ),
      ];

  /// Everything that is actually on the box, EACH RECORDING ONCE.
  ///
  /// Every section but the one listing what has not been recorded yet. That is
  /// the set the tab counts and the set whose keep marks are worth asking for:
  /// a programme that has not been captured cannot be kept until deleted, and
  /// counting it would state more recordings than exist.
  ///
  /// THE STRIPS OVERLAP, so running them end to end counts the same recording
  /// several times: Sports and Kids are subsets of TV Series and Movies, and
  /// Recent is drawn from all of them. Measured on the household's server
  /// 2026-09-19, AFTER the library is filtered off (see [isRecordedByTheBox]):
  /// the box holds 55 recordings, and the strips return 54 + 1 + 0 + 1 + 0 +
  /// 40 = 96 rows for them. Adding those up is how the tab came to say
  /// "Recordings (171)" on the owner's screenshot.
  ///
  /// Since 2026-09-26 Sports is no longer a subset: sport is taken OUT of TV
  /// Series, Movies and Other ([splitOutSports]), so a game is one row in
  /// Sports and counted once here like everything else.
  ///
  /// The catch-all is counted like any other strip, which is the point of it:
  /// a recording only it holds is one this number would otherwise miss. See
  /// [otherRecordings].
  ///
  /// Order is the order the sections are drawn in, first appearance wins, so
  /// this is stable between reads rather than whatever a set iterates in.
  ///
  /// A recording with no id at all cannot be judged a duplicate of anything,
  /// so it is kept. Two rows sharing an empty id are two recordings until
  /// something says otherwise, and dropping one would understate the box.
  Iterable<RecordingItem> get recordedItems {
    final seen = <String>{};
    final distinct = <RecordingItem>[];
    for (final section in sections) {
      if (section.id == RecordingsSectionId.scheduledNext24h) continue;
      for (final item in section.items) {
        if (item.id.isEmpty || seen.add(item.id)) distinct.add(item);
      }
    }
    return distinct;
  }

  /// How many recordings this screen is holding, each counted once.
  ///
  /// This is what the Recordings pill says, and it is worth being exact about
  /// what it claims: it is the number of DISTINCT recordings the app has in
  /// hand and can put on screen, not the number the server owns.
  ///
  /// AND IT MUST NOT BE THE SERVER'S `TotalRecordCount`. That number is 1863
  /// on this household's box and 55 of those are recordings, which is the
  /// defect this pill was showing. Because [load] asks for every recording in
  /// each category and then takes the library off the answer, counting what
  /// is held is the only count that is true. Measured 2026-09-19: 55.
  int get recordedCount => recordedItems.length;

  RecordingItem? _focusedItem;
  RecordingItem? get focusedItem => _focusedItem;

  void setFocusedItem(RecordingItem item) {
    _focusedItem = item;
    notifyListeners();
  }

  /// Where the DVR writes, as of the last [load]. Empty means "not known",
  /// and [isRecordedByTheBox] treats that as "filter nothing".
  List<String> _dvrRoots = const [];

  List<String> get dvrRoots => _dvrRoots;

  /// Recordings this app has deleted since the list was read ([forget]).
  /// Kept off every strip, including the strips of a later [load], so a
  /// deleted row cannot come back from a read that raced the delete.
  final Set<String> _forgotten = <String>{};

  /// Takes the recordings with [ids] off the screen now, with no round trip.
  ///
  /// This is how a delete leaves the list. A re-read would also do it, but a
  /// re-read can fail, and a failure straight after a delete that worked
  /// would be drawn as the tab's "could not load" state: the error after a
  /// success that the owner met on 2026-09-24 in another form.
  void forget(Iterable<String> ids) {
    final fresh = <String>{
      for (final id in ids)
        if (id.isNotEmpty && !_forgotten.contains(id)) id,
    };
    if (fresh.isEmpty) return;
    _forgotten.addAll(fresh);
    if (!_dropForgotten()) return;
    notifyListeners();
  }

  /// The reverse of [forget], for a recording recovered from Recently Deleted
  /// under the id it had. Nothing is drawn until the next [load] brings it
  /// back from the server.
  void remember(Iterable<String> ids) {
    _forgotten.removeAll(ids);
  }

  /// Whether any strip held a forgotten row.
  bool _dropForgotten() {
    if (_forgotten.isEmpty) return false;
    var changed = false;
    List<RecordingItem> without(List<RecordingItem> strip) {
      if (!strip.any((e) => _forgotten.contains(e.id))) return strip;
      changed = true;
      return [for (final e in strip) if (!_forgotten.contains(e.id)) e];
    }

    _seriesRecordings = without(_seriesRecordings);
    _movieRecordings = without(_movieRecordings);
    final sportsBefore = _sportsRecordings;
    _sportsRecordings = without(_sportsRecordings);
    if (!identical(sportsBefore, _sportsRecordings)) {
      _sportsGroups = groupSportsRecordings(_sportsRecordings, _sportsFacts);
    }
    _kidsRecordings = without(_kidsRecordings);
    _otherRecordings = without(_otherRecordings);
    _recentRecordings = without(_recentRecordings);
    return changed;
  }

  /// Reads every strip.
  ///
  /// [quiet] is the re-read after something changed on a list already on
  /// screen (a delete, marking watched): no spinner, and a read that fails
  /// leaves the list that is there rather than replacing it with the "could
  /// not load" state, because the change itself went through.
  Future<void> load({bool quiet = false}) async {
    final keepOnFailure = quiet && _state == RecordingsState.ready;
    if (!keepOnFailure) {
      _state = RecordingsState.loading;
      notifyListeners();
    }

    try {
      // Asked for ALONGSIDE the recordings, not before them. The filter runs
      // once both have landed, so learning where the DVR writes costs no
      // round trip of its own on the path to a drawn screen.
      final rootsFuture = _loadDvrRoots();
      // The household's Team rules, alongside the recordings for the same
      // reason as the roots: the Sports row is sorted once both have landed.
      final teamsFuture = _loadFollowedTeams();
      // Each asks for ALL of its category. See [_fetchRecordings].
      final recordingsFuture = Future.wait([
        _fetchRecordings(isSeries: true),
        _fetchRecordings(isMovie: true),
        _fetchRecordings(isSports: true),
        _fetchRecordings(isKids: true),
        // The catch-all, alongside the four rather than after them, so it
        // costs no round trip of its own. See [otherRecordings].
        _fetchRecordings(isSeries: false, isMovie: false),
      ]);
      // NOT waited for. /LiveTv/Timers took 4.5-4.8 s on the server for this
      // household's 164 timers on 2026-09-25 (the recordings answer in under
      // a second), and the owner saw the tab sit loading while the other libraries
      // opened at once. It only feeds "Scheduled in the next 24 hours", and an
      // empty section is not drawn, so the tab draws what is recorded as soon
      // as it lands and that section appears when its answer does.
      final timersGeneration = ++_timersGeneration;
      unawaited(_loadScheduledTimers(timersGeneration));

      final answers = await recordingsFuture;
      _dvrRoots = await rootsFuture;

      // NOT ONE STRIP ANSWERED (LV-8). Each request swallows its own failure
      // so one bad strip cannot blank the tab, which also meant a server that
      // was not answering at all drew "No recordings found" and a pill
      // reading "Recordings (0)": a confident zero, the one thing this screen
      // must never say. When every request failed there is no list, and the
      // tab says so and offers to try again.
      if (answers.every((a) => a == null)) {
        throw StateError('no recordings request answered');
      }
      final results = [
        for (final a in answers) a ?? const <RecordingItem>[],
      ];

      // THE LIBRARY COMES OFF HERE, once, before anything downstream sees a
      // row. Everything the screen does -- gathering into show cards,
      // counting for the pill, asking for keep marks -- is then working on
      // the set the box actually recorded. See [isRecordedByTheBox].
      // SPORT COMES OUT OF TV SERIES, MOVIES AND OTHER HERE, so a game is
      // drawn once, in Sports, and never again in the strip its type would
      // have put it in. See `sports_recording_grouping.dart`.
      final split = splitOutSports(
        series: onlyRecordedByTheBox(results[0], _dvrRoots),
        movies: onlyRecordedByTheBox(results[1], _dvrRoots),
        other: onlyRecordedByTheBox(results[4], _dvrRoots),
        serverSports: onlyRecordedByTheBox(results[2], _dvrRoots),
        teams: await teamsFuture,
      );
      _seriesRecordings = split.series;
      _movieRecordings = split.movies;
      _sportsRecordings = split.sports;
      _sportsFacts = split.facts;
      _sportsGroups = groupSportsRecordings(_sportsRecordings, _sportsFacts);
      _kidsRecordings = onlyRecordedByTheBox(results[3], _dvrRoots);
      _otherRecordings = _notAlreadyInACategory(split.other);
      _recentRecordings = _newestAcrossTheStrips();
      _dropForgotten();
      _state = RecordingsState.ready;
    } catch (e) {
      if (keepOnFailure) {
        mtvProbe('MTV-INFO recordings quiet re-read failed, list kept: '
            '${e.runtimeType}');
      } else {
        _state = RecordingsState.error;
      }
    }
    notifyListeners();
  }

  /// The DVR's output folders, or an empty list if the server will not say.
  ///
  /// Never throws and never fails the load. A tab that refused to draw
  /// because it could not read a configuration endpoint would be a worse
  /// outcome than the defect it is here to fix.
  Future<List<String>> _loadDvrRoots() async {
    try {
      return dvrRootsFromConfiguration(
        await _client.adminLiveTvApi.getLiveTvConfiguration(),
      );
    } catch (_) {
      return const <String>[];
    }
  }

  /// The household's Team rules, or none when the server will not say.
  ///
  /// Never throws and never fails the load, like [_loadDvrRoots]: without
  /// the rules the Sports row still holds everything the guide calls sport,
  /// it just cannot gather a team's games under the team.
  Future<List<FollowedTeamRule>> _loadFollowedTeams() async {
    try {
      final api = _client.unifiedSearchApi;
      if (api == null) return const <FollowedTeamRule>[];
      return followedTeamRules(await api.rules());
    } catch (_) {
      return const <FollowedTeamRule>[];
    }
  }

  /// The rows of [feed] that none of the four category strips already hold.
  ///
  /// The catch-all request asks the server for what is in no category, so on
  /// this household's Jellyfin it comes back empty and this returns nothing.
  /// It is not a formality: `IsSeries=false` and `IsMovie=false` are the
  /// only two of the five flags this server honours in the negative (see
  /// [otherRecordings]), so on a server that reads a false flag as "no
  /// filter" the catch-all would return the WHOLE feed and the screen would
  /// draw every recording a second time under a heading that promised the
  /// leftovers.
  ///
  /// Matched by id, and a row with no id is kept, for the same reason
  /// [recordedItems] keeps it: two rows sharing an empty id are two
  /// recordings until something says otherwise.
  List<RecordingItem> _notAlreadyInACategory(List<RecordingItem> feed) {
    final claimed = <String>{
      for (final strip in <List<RecordingItem>>[
        _seriesRecordings,
        _movieRecordings,
        _sportsRecordings,
        _kidsRecordings,
      ])
        for (final item in strip)
          if (item.id.isNotEmpty) item.id,
    };
    return <RecordingItem>[
      for (final item in feed)
        if (item.id.isEmpty || !claimed.contains(item.id)) item,
    ];
  }

  /// The "Recent" strip: the newest [recentStripLimit] recordings held, taken
  /// from the four categorised strips rather than from a fifth request.
  ///
  /// See [recentStripLimit] for why it is no longer a server-side window.
  /// Sports and Kids are subsets of the two above them, so the same recording
  /// arrives more than once and is counted once here, by id, first
  /// appearance winning. A row the server gave no id is kept as its own row
  /// for the same reason [recordedItems] keeps it: two rows sharing an empty
  /// id are two recordings until something says otherwise.
  List<RecordingItem> _newestAcrossTheStrips() {
    final seen = <String>{};
    final held = <RecordingItem>[];
    for (final strip in <List<RecordingItem>>[
      _seriesRecordings,
      _movieRecordings,
      _sportsRecordings,
      _kidsRecordings,
      // A recording no category claimed still landed lately, and Recent is
      // where a viewer looks for what landed lately. Leaving it out would
      // have put the one row the catch-all exists for at the BOTTOM of the
      // screen and nowhere else.
      _otherRecordings,
    ]) {
      for (final item in strip) {
        if (item.id.isEmpty || seen.add(item.id)) held.add(item);
      }
    }
    final newest = sortedByNewestRecordedFirst(held);
    if (newest.length <= recentStripLimit) return newest;
    return newest.sublist(0, recentStripLimit);
  }

  /// A NULL LIMIT MEANS EVERY RECORDING IN THE CATEGORY, and that is the
  /// default on purpose.
  ///
  /// The sixty this used to ask for was a household-sized wall. Measured
  /// against the household's own server 2026-09-19, with the user context the
  /// app sends (without it the endpoint answers "0 of 0" and no error):
  ///
  /// ```
  /// /LiveTv/Recordings?IsSeries=true   1805 recordings across 51 SHOWS
  ///   Limit=60     60 items   0.12s   127 KB   reaches  7 of the 51 shows
  ///   Limit=500   500 items   0.15s  1.09 MB   reaches 22 of the 51 shows
  ///   no Limit   1805 items   0.29s  3.90 MB   reaches ALL 51
  /// ```
  ///
  /// Four shows are 565 of the 1805 on their own -- Suburb Dad 183, Dan's
  /// Diner 149, Town Hall Days 122, Precinct Ten 111 -- so a
  /// window taken off the top of the list is spent on a handful of shows
  /// however wide it is. Five hundred still leaves twenty-nine shows the
  /// household cannot reach at all. There is no number here that is both
  /// small and right, which is why there is no number.
  ///
  /// WHAT IT COSTS THE APP, measured rather than assumed. Timings are AOT
  /// arm64 on the development Mac, so an Apple TV will be some way slower;
  /// they are quoted to show which costs are real and which are noise, not as
  /// a device budget.
  ///
  ///  * Decoding the 3.9 MB does NOT happen on the frame thread. `dio` is
  ///    configured with `FusedTransformer(contentLengthIsolateThreshold:
  ///    50 * 1024)` in `configure_server_dio_io.dart`, and anything past
  ///    50 KB is decoded with `compute`, on its own isolate. The decode
  ///    measured 10.5 ms against 0.33 ms for the sixty, and neither lands on
  ///    a frame.
  ///  * Turning the decoded maps into [RecordingItem] is nothing: 0.22 ms for
  ///    1805 of them, because [RecordingItem.rawData] keeps the map the
  ///    decoder already built rather than copying anything out of it.
  ///  * Holding them costs about 15.6 MB of heap for the whole box, measured
  ///    as the RSS a process grew by while holding 1858 parsed recordings
  ///    with their `rawData`.
  ///  * Drawing is unaffected, because the strips collapse to one card per
  ///    show and the row is a lazy `ListView.separated`: 1805 recordings are
  ///    51 cards, of which about six are ever built.
  ///
  /// The one cost that is NOT free is `groupRecordings`, at 1.35 ms per call
  /// over 1805 items against 0.04 ms over sixty, and the screen used to call
  /// it on every build. See `recording_group_cache.dart`, which is what keeps
  /// that off the focus path.
  ///
  /// Sports and Kids are subsets of the two above them and cost almost
  /// nothing whole (4 and 14 recordings here), but they carry no cap either:
  /// a household that records mostly children's programmes should not meet
  /// this wall in the one strip that matters to it.
  ///
  /// The fifth call sends `isSeries: false, isMovie: false` and is the
  /// cheapest of all of them: measured 2026-09-19 it returns an empty Items
  /// list on this box, because every one of the 1863 rows is an Episode or a
  /// Movie. See [otherRecordings] for what it is guarding against.
  ///
  /// Null when the request failed, so [load] can tell "this strip is empty"
  /// from "nothing answered".
  Future<List<RecordingItem>?> _fetchRecordings({
    bool? isSeries,
    bool? isMovie,
    bool? isSports,
    bool? isKids,
  }) async {
    try {
      final response = await _client.liveTvApi.getRecordings(
        // NO LIMIT, ON ANY STRIP. This used to be a parameter and the Recent
        // strip used to pass sixty, then forty. It is gone rather than
        // defaulted, because a limit here is now actively unsafe: the
        // library comes off this set on the CLIENT, so a server-side window
        // is a window over the wrong set, and capping at forty would hand
        // the household 35 of its 55 recordings. See [recentStripLimit].
        //
        // DateCreated IS THE RECORDING CLOCK and the server does not send
        // it unless it is named here. See [RecordingItem.recordedAt] for how
        // that was measured. Verified against the household's Jellyfin 12.1
        // on 2026-09-19: this exact Fields list returns DateCreated on all
        // 1863 rows and still returns ImageTags and Overview.
        //
        // Path IS THE ONLY THING THAT SEPARATES A RECORDING FROM A LIBRARY
        // FILE on this server, and it is likewise absent unless named. See
        // [isRecordedByTheBox]. It costs about 110 KB over 1863 rows against
        // a 3.9 MB response, and it is what takes the 1863 down to 55.
        //
        // Genres IS HOW SPORT IS KNOWN on this server, and it is also absent
        // unless named: `IsSports=true` returns 0 recordings here, while the
        // twelve sports recordings carry the genre "Sport" (measured
        // 2026-09-26). See `sports_recording_grouping.dart`.
        //
        // CanDelete IS WHAT PUTS DELETE IN THE PRESS-AND-HOLD MENU, and the
        // server leaves it out unless it is named here (Jellyfin fills it only
        // when `Fields` carries it). Without it every recording read as "this
        // viewer may not delete", so the menu's Delete never appeared (the owner,
        // 2026-09-27: "the context hold menu on a single recording show or
        // movie should have a red delete option"). It is the server's answer
        // for the signed-in viewer, so Kids and Guest still get false.
        //
        // ProviderIds CARRIES A GAME'S OWN TITLE (`MoonTvGame`, the owner
        // 2026-11-15: "each title card should be the matchup and the
        // date/time"). See `sports_game_title.dart`.
        fields: 'ImageTags,Overview,DateCreated,Path,Genres,CanDelete,ProviderIds',
        enableImages: true,
        isSeries: isSeries,
        isMovie: isMovie,
        isSports: isSports,
        isKids: isKids,
      );
      return _parseRecordings(response);
    } catch (_) {
      return null;
    }
  }

  /// Counts timer requests so that only the newest one's answer is used: a
  /// slow answer from an earlier load must not overwrite a newer one.
  int _timersGeneration = 0;
  bool _disposed = false;

  Future<void> _loadScheduledTimers(int generation) async {
    try {
      final response = await _client.liveTvApi.getTimers();
      if (_disposed || generation != _timersGeneration) return;
      var items = (response['Items'] as List?) ?? [];
      // A profile with an age limit: only the bookings it may watch.
      final scope = AgeScopeGuide.instance;
      if (scope.applies) {
        final now = DateTime.now();
        final until = now.add(const Duration(days: 1));
        await scope.ensureCovered(now, until);
        if (_disposed || generation != _timersGeneration) return;
        // Left out when the limits cannot be read (allowsBookingRow).
        items = [
          for (final item in items)
            if (item is Map &&
                scope.allowsBookingRow(item.cast<String, dynamic>(),
                    from: now, to: until))
              item,
        ];
      }
      _scheduledNext24h = comingUpFromTimers(
        items.cast<Map<String, dynamic>>(),
        now: DateTime.now(),
      );
      notifyListeners();
    } catch (_) {}
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  /// Every strip comes back NEWEST CAPTURE FIRST, said here rather than
  /// hoped for.
  ///
  /// The server was doing this already and that was the whole trouble. This
  /// household's Jellyfin 12.1 returns /LiveTv/Recordings in descending
  /// DateCreated order -- measured 2026-09-19, strictly non-increasing across
  /// all 1858 -- so the one strip that read correctly, "Recent", read
  /// correctly BY ACCIDENT. It IGNORES SortBy outright: SortOrder=Ascending,
  /// SortOrder=Descending and SortBy=SortName all return the identical 1858
  /// ids in the identical order, so the app cannot ask the server to sort and
  /// must not lean on the order it volunteers.
  ///
  /// Sorting here costs nothing worth naming beside the 0.29 s the request
  /// itself takes, and it means every consumer of these lists -- collapsed
  /// into show cards or drawn one card per recording -- starts from a real
  /// order rather than whatever arrived.
  List<RecordingItem> _parseRecordings(Map<String, dynamic> response) {
    final items = (response['Items'] as List?) ?? [];
    return sortedByNewestRecordedFirst(
      items
          .cast<Map<String, dynamic>>()
          .map((json) => RecordingItem.fromJson(json))
          .toList(),
    );
  }
}
