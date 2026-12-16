/// What the Top Shelf shows besides the home rows, read for itself so the
/// shelf does not depend on which Home sections a household switched on.
///
/// the owner, 2026-10-17: the shelf's rows are Live sports now, Continue Watching,
/// New Recordings, On Now and CALM!. Continue Watching and On Now are Home's
/// own rows; the other three are read here:
///
///  * the live sports ([LiveSportsRepository], one guide read per quarter
///    hour);
///  * the new recordings: finished recordings the viewer has not seen since
///    Recordings was last opened, by the same ledger the icon's number keeps
///    (`recording_badge_service.dart`); with no ledger for this account, the
///    ones finished in the last day;
///  * CALM!: the channel tagged `moontv:calm`, one tile.
///
/// Everything is the signed-in profile's: the server answers each read for
/// that profile, and [TopShelfFeedsSnapshot.userId] keeps one profile's
/// answer from ever being written for another. A profile with an age limit
/// gets no recording above it.
library;

import 'dart:async';
import 'dart:convert';

import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../preference/user_preferences.dart';
import '../models/aggregated_item.dart';
import '../utils/age_scope.dart';
import '../viewmodels/live_tv_guide_view_model.dart' show GuideChannel;
import 'age_scope_guide.dart';
import 'live_sports.dart';
import 'recording_badge_live.dart' show recordingBadgeAccount;
import 'recording_badge_service.dart';

/// One read of the feeds, for one profile.
class TopShelfFeedsSnapshot {
  const TopShelfFeedsSnapshot({
    required this.userId,
    this.liveSports = const [],
    this.liveSportsAgeProven = false,
    this.newRecordings = const [],
    this.calm,
  });

  static const TopShelfFeedsSnapshot empty = TopShelfFeedsSnapshot(
    userId: null,
  );

  final String? userId;

  /// [LiveSportsList.games].
  final List<AggregatedItem> liveSports;

  /// [LiveSportsList.ageProven]: the shelf lists games only when true.
  final bool liveSportsAgeProven;
  final List<AggregatedItem> newRecordings;
  final AggregatedItem? calm;

  bool get isEmpty =>
      liveSports.isEmpty && newRecordings.isEmpty && calm == null;
}

/// At most this many new recordings on the shelf.
const int kTopShelfNewRecordingsMax = 10;

/// With no "seen" ledger for this account, a recording is new for this long
/// after it was made.
const Duration kTopShelfNewRecordingsFallbackAge = Duration(hours: 24);

/// The new recordings among [recordings] (newest first, as the server
/// lists them), for a profile whose seen ledger is [ledger] on [account].
///
///  * Still being recorded: not new yet (it is not finished).
///  * A ledger for this account: every finished one it has not seen.
///  * No ledger, or another account's: the ones made in the last
///    [kTopShelfNewRecordingsFallbackAge].
///  * [maxScore] set (an age limit): none rated above it.
List<AggregatedItem> newRecordingsSince({
  required List<AggregatedItem> recordings,
  required RecordingBadgeLedger? ledger,
  required String account,
  required DateTime now,
  int? maxScore,
  bool blockUnrated = false,
}) {
  final useLedger = ledger != null && ledger.account == account;
  final out = <AggregatedItem>[];
  for (final r in recordings) {
    if (r.id.isEmpty) continue;
    if (r.rawData['Status']?.toString() == 'InProgress') continue;
    if (useLedger) {
      if (ledger.seenIds.contains(r.id)) continue;
    } else {
      final made = DateTime.tryParse('${r.rawData['DateCreated'] ?? ''}');
      if (made == null ||
          now.difference(made.toLocal()) > kTopShelfNewRecordingsFallbackAge) {
        continue;
      }
    }
    if (maxScore != null) {
      final verdict = judgeGuideProgramme(
        maxScore: maxScore,
        rating: r.rawData['OfficialRating']?.toString(),
        isSports: r.rawData['IsSports'] == true,
        blockUnrated: blockUnrated,
      );
      if (verdict != AgeVerdict.allowed) continue;
    }
    out.add(r);
    if (out.length >= kTopShelfNewRecordingsMax) break;
  }
  return out;
}

class TopShelfFeeds {
  TopShelfFeeds({
    MediaServerClient? client,
    LiveSportsRepository? liveSports,
    RecordingBadgeStore? ledgerStore,
    AgeScopeGuide? ageScope,
    DateTime Function()? clock,
  }) : _clientOverride = client,
       _liveSportsOverride = liveSports,
       _ledgerStore = ledgerStore ?? const SharedPreferencesBadgeStore(),
       _ageScopeOverride = ageScope,
       _clock = clock ?? DateTime.now;

  static TopShelfFeeds instance = TopShelfFeeds();

  static const Duration recordingsFreshness = Duration(minutes: 15);
  static const Duration calmFreshness = Duration(hours: 6);

  final MediaServerClient? _clientOverride;
  final LiveSportsRepository? _liveSportsOverride;
  final RecordingBadgeStore _ledgerStore;
  final AgeScopeGuide? _ageScopeOverride;
  final DateTime Function() _clock;

  String? _userId;
  List<AggregatedItem> _recordings = const [];
  DateTime? _recordingsAt;
  AggregatedItem? _calm;
  DateTime? _calmAt;
  Future<TopShelfFeedsSnapshot?>? _inFlight;

  MediaServerClient? get _client {
    if (_clientOverride != null) return _clientOverride;
    final getIt = GetIt.instance;
    return getIt.isRegistered<MediaServerClient>()
        ? getIt<MediaServerClient>()
        : null;
  }

  LiveSportsRepository get _liveSports =>
      _liveSportsOverride ?? LiveSportsRepository.instance;

  AgeScopeGuide get _ageScope => _ageScopeOverride ?? AgeScopeGuide.instance;

  Set<String> _hiddenIds() {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<UserPreferences>()) return const {};
    try {
      return getIt<UserPreferences>().getHiddenContinueWatchingItems().keys.toSet();
    } catch (_) {
      return const {};
    }
  }

  /// The household's clock form, for the shelf's wording.
  bool use24Hour() {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<UserPreferences>()) return false;
    return getIt<UserPreferences>().get(UserPreferences.use24HourClock);
  }

  /// The feeds for the signed-in profile, or null when nobody is signed in.
  /// A part that cannot be read keeps its last answer for this profile.
  /// Never throws.
  Future<TopShelfFeedsSnapshot?> load({bool force = false}) =>
      _inFlight ??= _load(force).whenComplete(() => _inFlight = null);

  Future<TopShelfFeedsSnapshot?> _load(bool force) async {
    final client = _client;
    final userId = client?.userId;
    if (client == null || userId == null) return null;
    if (_userId != userId) {
      _userId = userId;
      _recordings = const [];
      _recordingsAt = null;
      _calm = null;
      _calmAt = null;
    }
    final now = _clock();
    final sportsFuture = _liveSports.load(force: force);
    final recordingsFuture = _loadRecordings(client, now, force);
    final calmFuture = _loadCalm(client, now, force);
    final sports = await sportsFuture;
    await recordingsFuture;
    await calmFuture;
    if (client.userId != userId) return null;
    // A game the viewer took off Home stays off the shelf too.
    final hidden = _hiddenIds();
    return TopShelfFeedsSnapshot(
      userId: userId,
      liveSports: [
        for (final g in sports?.games ?? const <AggregatedItem>[])
          if (!hidden.contains(g.id)) g,
      ],
      liveSportsAgeProven: sports?.ageProven ?? false,
      newRecordings: _recordings,
      calm: _calm,
    );
  }

  static const String _recordingFields =
      'DateCreated,Type,UserData,Overview,Genres,RunTimeTicks,SeriesName,'
      'SeriesId,SeriesPrimaryImageTag,Status,ImageTags,BackdropImageTags,'
      'ParentThumbItemId,ParentThumbImageTag,ParentBackdropItemId,'
      'ParentBackdropImageTags,OfficialRating,PrimaryImageAspectRatio';

  Future<void> _loadRecordings(
    MediaServerClient client,
    DateTime now,
    bool force,
  ) async {
    final at = _recordingsAt;
    if (!force && at != null && now.difference(at) < recordingsFreshness) {
      return;
    }
    try {
      final response = await client.liveTvApi.getRecordings(
        limit: 60,
        fields: _recordingFields,
        enableImages: true,
      );
      final raw = response['Items'];
      final recordings = <AggregatedItem>[
        if (raw is List)
          for (final entry in raw)
            if (entry is Map && entry['Id'] != null)
              AggregatedItem(
                id: entry['Id'].toString(),
                serverId: client.baseUrl,
                rawData: Map<String, dynamic>.from(entry),
              ),
      ];
      RecordingBadgeLedger? ledger;
      try {
        final text = await _ledgerStore.read();
        ledger = text == null
            ? null
            : RecordingBadgeLedger.fromJson(jsonDecode(text));
      } catch (_) {
        ledger = null;
      }
      final scope = _ageScope;
      _recordings = List.unmodifiable(
        newRecordingsSince(
          recordings: recordings,
          ledger: ledger,
          account: recordingBadgeAccount(client),
          now: now,
          maxScore: scope.maxScore,
          blockUnrated: scope.blockUnrated,
        ),
      );
      _recordingsAt = now;
    } catch (_) {
      // The last answer stands.
    }
  }

  Future<void> _loadCalm(
    MediaServerClient client,
    DateTime now,
    bool force,
  ) async {
    final at = _calmAt;
    if (!force && at != null && now.difference(at) < calmFreshness) return;
    try {
      final response = await client.liveTvApi.getChannels(
        fields: 'ImageTags,Tags',
      );
      final raw = response['Items'];
      AggregatedItem? found;
      if (raw is List) {
        for (final entry in raw) {
          if (entry is! Map || entry['Id'] == null) continue;
          final map = Map<String, dynamic>.from(entry);
          final channel = GuideChannel.fromRawItem(map);
          if (!channel.isCalmChannel || channel.isHidden) continue;
          found = AggregatedItem(
            id: entry['Id'].toString(),
            serverId: client.baseUrl,
            rawData: {...map, 'Type': map['Type'] ?? 'TvChannel'},
          );
          break;
        }
      }
      _calm = found;
      _calmAt = now;
    } catch (_) {
      // The last answer stands.
    }
  }
}
