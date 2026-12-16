import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../auth/repositories/user_repository.dart';
import '../utils/age_scope.dart';
import '../viewmodels/live_tv_guide_view_model.dart';

/// Who is signed in, as far as the age limit goes.
typedef AgeScopeViewer = ({String? userId, int? maxScore});

/// The guide slots the signed-in profile may not watch, held for the guide
/// and the players (2026-09-28, the owner, of a child's profile: "everything
/// should only show things with their age rating").
///
/// One call to `GET /UnifiedSearch/AgeScope/Guide` covers the whole guide
/// window for every channel and is kept for [freshness]; the guide asks for
/// its window before it draws a batch, the players ask for the channel they
/// are about to show. A profile with no age limit never asks at all.
///
/// When the server cannot be asked (an older plugin, the server's guide copy
/// still loading after a restart, no network) nothing is invented: the guide
/// still hides what Jellyfin hid, and [withholdForProfile] still judges every
/// programme it has by its own rating. The one thing that cannot be known
/// then is what fills a hole Jellyfin left, so a hole stays a hole.
class AgeScopeGuide extends ChangeNotifier {
  AgeScopeGuide({
    AgeScopeViewer Function()? viewer,
    AgeScopeApi? Function()? api,
    DateTime Function()? clock,
    bool Function()? serverSaidNoPlugin,
    Future<bool?> Function()? policyBlocksUnratedProgrammes,
  })  : _viewer = viewer ?? _signedInViewer,
        _api = api ?? _serverApi,
        _clock = clock ?? DateTime.now,
        _saidNoPlugin = serverSaidNoPlugin ?? _signedInServerSaidNoPlugin,
        _policyBlocksUnrated =
            policyBlocksUnratedProgrammes ?? _signedInPolicyBlocksUnrated;

  // ---- A server without the household plugin (the owner 2026-11-14: "Age
  // limited, fall back") ----------------------------------------------------
  //
  // A plain Jellyfin has no withheld slots to read, so asking could only fail
  // and every limited profile stayed blocked. Once the server has SAID it has
  // no such plugin (never merely unknown or unreachable), Jellyfin's own
  // parental controls decide: the profile's MaxParentalRating against each
  // programme's official rating, and its BlockUnratedItems for a programme
  // with none. The household's channel ranges for unrated programmes are the
  // household's, so they do not apply there. Household servers, and any
  // server whose answer is not in yet, keep the fail-closed rule.

  final bool Function() _saidNoPlugin;
  final Future<bool?> Function() _policyBlocksUnrated;

  /// Jellyfin's own rule decides for the signed-in profile.
  bool get jellyfinRulesDecide => _saidNoPlugin();

  /// The profile's BlockUnratedItems, read once per profile on such a
  /// server; null until read.
  bool? _fallbackBlockUnrated;

  static bool _signedInServerSaidNoPlugin() {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<MediaServerClient>()) return false;
    final client = getIt<MediaServerClient>();
    return client is UnifiedSearchPresenceHost &&
        (client as UnifiedSearchPresenceHost).unifiedSearchPresent == false;
  }

  static Future<bool?> _signedInPolicyBlocksUnrated() async {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<MediaServerClient>()) return null;
    try {
      final user = await getIt<MediaServerClient>().usersApi.getCurrentUser();
      final policy = user.policy;
      if (policy == null) return null;
      return policy.blockUnratedItems.contains('LiveTvProgram');
    } catch (_) {
      return null;
    }
  }

  /// The channel number the household's unrated-programme rule reads, or
  /// null where Jellyfin's own rule decides (see [jellyfinRulesDecide]).
  String? _numberForRule(String? channelNumber) =>
      jellyfinRulesDecide ? null : channelNumber;

  /// The app's one instance. Tests build their own.
  static AgeScopeGuide instance = AgeScopeGuide();

  static const Duration freshness = Duration(minutes: 10);

  /// How far ahead one fetch reaches beyond what was asked, so scrolling the
  /// guide a few hours on does not ask again.
  static const Duration lookAhead = Duration(hours: 24);

  final AgeScopeViewer Function() _viewer;
  final AgeScopeApi? Function() _api;
  final DateTime Function() _clock;

  String? _userId;
  DateTime? _fromUtc;
  DateTime? _toUtc;
  DateTime? _fetchedAt;
  bool _blockUnrated = false;
  Map<String, List<WithheldGuideSlot>> _byChannel = const {};
  Future<void>? _inFlight;
  DateTime? _failedAt;

  static AgeScopeViewer _signedInViewer() {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<UserRepository>()) {
      return (userId: null, maxScore: null);
    }
    final user = getIt<UserRepository>().currentUser;
    return (userId: user?.id, maxScore: user?.maxParentalRating);
  }

  static AgeScopeApi? _serverApi() {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<MediaServerClient>()) return null;
    final api = getIt<MediaServerClient>().unifiedSearchApi;
    return api is AgeScopeApi ? api as AgeScopeApi : null;
  }

  /// The signed-in profile's MaxParentalRating, or null for no limit.
  int? get maxScore => _viewer().maxScore;

  /// Whether anything is ever withheld from the signed-in profile by an
  /// age limit (and so whether the server's withheld slots are asked for).
  bool get applies => maxScore != null;

  /// Whether the guide, the players and Home's live rows must judge each
  /// programme for the signed-in profile: an age limit ([applies]), or any
  /// Blocked Ratings of its own (the owner, 2026-11-21). [apply], [pictureAt] and
  /// [allowsProgrammeRow] judge both; only an age limit asks the server.
  bool get filters => applies || BlockedRatings.current.isNotEmpty;

  /// The profile's policy blocks unrated programmes, as the server last said.
  bool get blockUnrated =>
      jellyfinRulesDecide ? (_fallbackBlockUnrated ?? true) : _blockUnrated;

  void _forgetIfSomeoneElse() {
    final id = _viewer().userId;
    if (id == _userId) return;
    _userId = id;
    _reset();
  }

  void _reset() {
    _fromUtc = null;
    _toUtc = null;
    _fetchedAt = null;
    _failedAt = null;
    _blockUnrated = false;
    _fallbackBlockUnrated = null;
    _byChannel = const {};
  }

  bool _covers(DateTime fromUtc, DateTime toUtc) {
    final f = _fromUtc, t = _toUtc, at = _fetchedAt;
    if (f == null || t == null || at == null) return false;
    if (_clock().difference(at) > freshness) return false;
    return !fromUtc.isBefore(f) && !toUtc.isAfter(t);
  }

  /// Whether the withheld slots between [from] and [to] are known and fresh:
  /// false after [ensureCovered] could not ask the server. A caller that must
  /// not offer something it cannot prove allowed reads this.
  bool covers(DateTime from, DateTime to) {
    _forgetIfSomeoneElse();
    // On a server without the plugin there are no slots to know; what must
    // be known is the profile's own policy.
    if (jellyfinRulesDecide) return _fallbackBlockUnrated != null;
    return _covers(from.toUtc(), to.toUtc());
  }

  /// Makes sure the withheld slots between [from] and [to] are known, asking
  /// the server when they are not (or are older than [freshness]). Never
  /// throws; a failure is retried no sooner than a minute later.
  Future<void> ensureCovered(DateTime from, DateTime to) async {
    _forgetIfSomeoneElse();
    if (!applies) return;
    if (jellyfinRulesDecide) {
      if (_fallbackBlockUnrated != null) return;
      final userAtAsk = _userId;
      final blocks = await _policyBlocksUnrated();
      if (_userId != userAtAsk || blocks == null) return;
      _fallbackBlockUnrated = blocks;
      notifyListeners();
      return;
    }
    final fromUtc = from.toUtc();
    final toUtc = to.toUtc();
    if (_covers(fromUtc, toUtc)) return;
    final failed = _failedAt;
    if (failed != null && _clock().difference(failed) < const Duration(minutes: 1)) {
      return;
    }
    final running = _inFlight;
    if (running != null) {
      await running;
      if (_covers(fromUtc, toUtc)) return;
    }
    final api = _api();
    if (api == null) return;
    final askFrom = fromUtc.subtract(const Duration(hours: 1));
    final nowUtc = _clock().toUtc();
    var askTo = toUtc.isAfter(nowUtc.add(lookAhead)) ? toUtc : nowUtc.add(lookAhead);
    if (askTo.difference(askFrom) > const Duration(days: 8)) {
      askTo = askFrom.add(const Duration(days: 8));
    }
    final userAtAsk = _userId;
    final future = () async {
      try {
        final reading = await api.ageScopeGuide(startUtc: askFrom, endUtc: askTo);
        if (_userId != userAtAsk) return;
        final byChannel = <String, List<WithheldGuideSlot>>{};
        for (final slot in reading.withheld) {
          (byChannel[slot.channelId] ??= <WithheldGuideSlot>[]).add(slot);
        }
        _byChannel = byChannel;
        _blockUnrated = reading.blockUnrated;
        _fromUtc = reading.startUtc;
        _toUtc = reading.endUtc;
        _fetchedAt = _clock();
        _failedAt = null;
        notifyListeners();
      } catch (e) {
        _failedAt = _clock();
        debugPrint('AgeScopeGuide: could not read the withheld slots: $e');
      } finally {
        _inFlight = null;
      }
    }();
    _inFlight = future;
    await future;
  }

  /// The server's withheld slots on [channelId] (whatever is held; call
  /// [ensureCovered] first for a window).
  List<WithheldGuideSlot> slotsFor(String channelId) {
    _forgetIfSomeoneElse();
    return _byChannel[channelId] ?? const [];
  }

  /// The withheld slot on [channelId] at [at], if the server named one.
  WithheldGuideSlot? slotAt(String channelId, DateTime at) {
    for (final s in slotsFor(channelId)) {
      if (s.covers(at)) return s;
    }
    return null;
  }

  /// [programs] for one guide row as the signed-in profile may see them.
  ///
  /// On a server without the household plugin there are no withheld slots
  /// to fill the holes Jellyfin leaves where it hid a programme from the
  /// profile (measured on a stock 12.1.0, 2026-11-15: a profile limited to
  /// PG is simply not sent the TV-MA and TV-14 airings, so the guide row went
  /// blank after Garden Hour). There every stretch between two programmes is
  /// filled by the same "Not for this profile" cell the household server's
  /// slots give ([withholdGaps]).
  List<GuideProgram> apply(
    List<GuideProgram> programs, {
    required String channelId,
    bool isCalm = false,
    String? channelNumber,
  }) {
    final blocked = withholdBlockedRatings(
      programs,
      channelId: channelId,
      blocked: isCalm ? const <String>{} : BlockedRatings.current,
    );
    final scoped = withholdForProfile(
      blocked,
      channelId: channelId,
      maxScore: maxScore,
      slots: slotsFor(channelId),
      blockUnrated: blockUnrated,
      isCalm: isCalm,
      channelNumber: _numberForRule(channelNumber),
    );
    if (!applies || isCalm || !jellyfinRulesDecide) return scoped;
    return withholdGaps(scoped, channelId: channelId);
  }

  /// Whether the picture on [channelId] at [at] must not be shown: the
  /// server named the slot, or [programme] (what the player believes is on)
  /// is judged above the limit by its own rating. CALM! is never withheld.
  /// When withheld, the answer carries when the slot ends (null: unknown).
  ({bool withheld, DateTime? until}) pictureAt(
    String channelId,
    DateTime at, {
    GuideProgram? programme,
    bool isCalm = false,
    String? channelNumber,
  }) {
    if (isCalm) return (withheld: false, until: null);
    // Blocked Ratings (the owner, 2026-11-21): a programme carrying one is
    // withheld for this profile whatever its age limit.
    final shown = programme;
    if (shown != null &&
        !at.isBefore(shown.startDate) &&
        at.isBefore(shown.endDate) &&
        BlockedRatings.blocks(
          shown.rawData['OfficialRating'],
          BlockedRatings.current,
        )) {
      return (withheld: true, until: shown.endDate);
    }
    if (!applies) return (withheld: false, until: null);
    final slot = slotAt(channelId, at);
    if (slot != null) return (withheld: true, until: slot.endUtc.toLocal());
    final p = programme;
    if (p != null &&
        !at.isBefore(p.startDate) &&
        at.isBefore(p.endDate) &&
        (p.isWithheld ||
            judgeGuideProgramme(
                  maxScore: maxScore,
                  rating: p.rawData['OfficialRating']?.toString(),
                  isSports: p.isSports,
                  blockUnrated: blockUnrated,
                  channelNumber: _numberForRule(channelNumber),
                ) !=
                AgeVerdict.allowed)) {
      return (withheld: true, until: p.endDate);
    }
    return (withheld: false, until: null);
  }

  /// Whether one live programme row may be offered to the signed-in profile
  /// on Home (On Now, a rule's upcoming booking): a guide item, or a timer
  /// with its `ProgramInfo`. Judged on its own rating and on the server's
  /// withheld slots (by programme id, or by channel and start).
  bool allowsProgrammeRow(Map<String, dynamic> raw) {
    final info = raw['ProgramInfo'];
    final program = info is Map ? info.cast<String, dynamic>() : const <String, dynamic>{};
    final rating = (raw['OfficialRating'] ?? program['OfficialRating'])?.toString();
    // Blocked Ratings (the owner, 2026-11-21), for every profile that set any.
    if (BlockedRatings.blocks(rating, BlockedRatings.current)) return false;
    if (!applies) return true;
    final isSports = raw['IsSports'] == true || program['IsSports'] == true;
    final number = (raw['ChannelNumber'] ?? program['ChannelNumber'])?.toString();
    if (judgeGuideProgramme(
          maxScore: maxScore,
          rating: rating,
          isSports: isSports,
          blockUnrated: blockUnrated,
          channelNumber: number == null || number.isEmpty
              ? null
              : _numberForRule(number),
        ) !=
        AgeVerdict.allowed) {
      return false;
    }
    final channelId = (raw['ChannelId'] ?? program['ChannelId'])?.toString();
    if (channelId == null || channelId.isEmpty) return true;
    final programId = (raw['ProgramId'] ??
            program['Id'] ??
            (raw['Type'] == 'Program' ? raw['Id'] : null))
        ?.toString();
    final start = DateTime.tryParse(
      (raw['StartDate'] ?? program['StartDate'])?.toString() ?? '',
    );
    for (final slot in slotsFor(channelId)) {
      if (programId != null && slot.programId == programId) return false;
      if (start != null && slot.covers(start.add(const Duration(seconds: 1)))) {
        return false;
      }
    }
    return true;
  }

  /// [allowsProgrammeRow] for a household BOOKING (a timer, a series timer):
  /// one of the household's recordings, named to this profile only when it
  /// is provably within the limit. Unlike a guide row, which still shows
  /// what Jellyfin let through when the slots cannot be read, a booking is
  /// left out then: the slots between [from] and [to] (what the caller gave
  /// [ensureCovered]) must be known (the owner: "any user with an age restriction
  /// should only be displayed things for that restriction", 2026-10-05).
  bool allowsBookingRow(
    Map<String, dynamic> raw, {
    required DateTime from,
    required DateTime to,
  }) {
    if (!applies) return allowsProgrammeRow(raw);
    if (!covers(from, to)) return false;
    return allowsProgrammeRow(raw);
  }

  /// What a household recording may be called on screen to the signed-in
  /// profile: its programme, its channel, both or neither (2026-10-05: the
  /// tuner question named an R film the household records while Kids
  /// watched).
  ///
  /// [timer] is the booking as the server lists it (`/LiveTv/Timers`, with
  /// its `ProgramInfo`), or null when it could not be read.
  /// [channelInLineup] is whether its channel is in this profile's guide: a
  /// channel the guide does not show is not named. Call [ensureCovered] for
  /// [from]..[to] first.
  ///
  /// No age limit: both. A limited profile: the channel when it is in the
  /// lineup; the programme only when the channel is, the booking was read,
  /// the withheld slots are known, and the booking passes
  /// [allowsProgrammeRow] (its rating, its programme id, its start).
  RecordingNaming namingFor({
    Map<String, dynamic>? timer,
    required bool channelInLineup,
    required DateTime from,
    required DateTime to,
  }) {
    if (!applies) return RecordingNaming.both;
    final programme = channelInLineup &&
        timer != null &&
        allowsBookingRow(timer, from: from, to: to);
    return RecordingNaming(programme: programme, channel: channelInLineup);
  }

  @visibleForTesting
  void resetForTest() {
    _userId = _viewer().userId;
    _reset();
  }
}

/// What [AgeScopeGuide.namingFor] lets the screen say about one household
/// recording: its programme ("Trivia!") and its channel ("N.1 KBBB").
@immutable
class RecordingNaming {
  const RecordingNaming({required this.programme, required this.channel});

  /// A profile with no age limit, and everything within it.
  static const RecordingNaming both =
      RecordingNaming(programme: true, channel: true);

  final bool programme;
  final bool channel;

  @override
  bool operator ==(Object other) =>
      other is RecordingNaming &&
      other.programme == programme &&
      other.channel == channel;

  @override
  int get hashCode => Object.hash(programme, channel);

  @override
  String toString() =>
      'RecordingNaming(name: $programme, channel: $channel)';
}
