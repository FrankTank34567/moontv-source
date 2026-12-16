import 'package:server_core/server_core.dart';

import '../../../../data/repositories/unified_search_repository.dart';
import '../../../../data/utils/profile_rights.dart';

/// What the player's record sheet may offer the signed-in profile, as the
/// server decides it (TODO "the player's own Record sheet still opens for
/// Kids/Guest", 2026-10-05).
///
/// The server's rules, read from the Unified Search plugin
/// (LiveTvTimerAgeFilter, RuleCreators, RecordSeries):
///  * a profile whose policy does not allow recording (Guest) may set up,
///    change or stop nothing: Jellyfin and the plugin refuse every write;
///  * a profile with an age limit that may record (a child's profile, the owner
///    2026-09-28: "should be able to set recordings too") may ADD a recording or a
///    rule for what it may watch, and may CHANGE or STOP only what it made
///    itself (the owner 2026-10-04); a showing of a rule it made counts as its own.
///    Everything else is the household's, refused with
///    "This recording belongs to the household, so this profile can't change
///    it.";
///  * everyone else, and every profile on a server without the plugin (no
///    one there checks who made what), may do all of it.
///
/// Adding needs nothing here: the sheet does not open over a programme the
/// age limit withholds, and what is left is within it. Changing needs to know
/// who made the recording. The server says so per rule in `GET Rules`
/// (`CanChange`) and, since 2026-10-05, per booking in `GET Timers`
/// (`CanChange`, a one-off outside any rule included: Kids was offered
/// "Stop recording" on a household one-off and only the refusal said no). A
/// booking that list does not name is the household's. Only a server that
/// cannot be asked (an older plugin) leaves a one-off offered, with the
/// server's answer remembered ([RecordSheetMemory]): a refusal takes the rows
/// away for that booking.
class RecordSheetRights {
  /// The sheet opens at all.
  final bool canRecord;

  /// The recording on this programme may be stopped or lengthened.
  final bool canChangeShowing;

  /// The every-episode rule on this programme may be stopped or edited.
  final bool canChangeSeries;

  const RecordSheetRights({
    required this.canRecord,
    required this.canChangeShowing,
    required this.canChangeSeries,
  });

  static const RecordSheetRights all = RecordSheetRights(
    canRecord: true,
    canChangeShowing: true,
    canChangeSeries: true,
  );

  static const RecordSheetRights none = RecordSheetRights(
    canRecord: false,
    canChangeShowing: false,
    canChangeSeries: false,
  );

  /// Whether [decide] needs `GET Rules` for this programme: only a profile
  /// with an age limit, on a server that judges, with a rule on it.
  static bool needsRules({
    required ProfileRights rights,
    required bool serverJudges,
    String? seriesTimerId,
  }) =>
      rights.canRecord &&
      rights.ageLimited &&
      serverJudges &&
      (seriesTimerId ?? '').isNotEmpty;

  /// Whether [decide] needs `GET Timers` for this programme: only a profile
  /// with an age limit, on a server that judges, with a booking on it.
  static bool needsTimerRights({
    required ProfileRights rights,
    required bool serverJudges,
    String? timerId,
  }) =>
      rights.canRecord &&
      rights.ageLimited &&
      serverJudges &&
      (timerId ?? '').isNotEmpty;

  /// [rules] is `GET Rules` as this profile read it, or null when it was not
  /// read or the read failed (then a rule is treated as the household's, as
  /// the Recording Manager treats one the server did not list).
  ///
  /// [timerRights] is `GET Timers` (booking id to CanChange), or null when
  /// the server could not be asked. When known it decides the booking: a
  /// booking it does not list is the household's.
  static RecordSheetRights decide({
    required ProfileRights rights,
    required bool serverJudges,
    String? timerId,
    String? seriesTimerId,
    List<UnifiedRuleOrRequest>? rules,
    Map<String, bool>? timerRights,
    RecordSheetMemory? memory,
  }) {
    if (!rights.canRecord) return none;
    if (!rights.ageLimited || !serverJudges) return all;
    final mem = memory ?? RecordSheetMemory();
    final timer = timerId ?? '';
    final series = seriesTimerId ?? '';

    bool seriesIsOwn() {
      if (series.isEmpty) return false;
      if (mem.refused.contains(series)) return false;
      if (rules == null) return false;
      for (final r in rules) {
        if (r.id == series) return r.canChange;
      }
      // Not listed: the household's (WatchingForViewModel.canChangeItem).
      return false;
    }

    final seriesOk = series.isEmpty || seriesIsOwn();
    bool showingOk;
    if (timer.isEmpty) {
      showingOk = true;
    } else if (mem.refused.contains(timer)) {
      showingOk = false;
    } else if (timerRights != null) {
      // The server's answer for this booking (a showing of the profile's own
      // rule counts as its own there too).
      showingOk = timerRights[timer] ?? false;
    } else if (series.isNotEmpty) {
      // A showing of a rule: the profile's when the rule is.
      showingOk = seriesIsOwn();
    } else {
      // A one-off outside any rule on a server that cannot say ahead who
      // made it (no `GET Timers`): offered, and its answer remembered.
      showingOk = true;
    }
    return RecordSheetRights(
      canRecord: true,
      canChangeShowing: showingOk,
      canChangeSeries: seriesOk,
    );
  }

  /// [decide] with what it needs read from the server: `GET Rules` when the
  /// programme has an every-episode rule, `GET Timers` when it has a booking,
  /// each only for a profile with an age limit. The player's sheet and the
  /// guide's list both come through here, so they offer the same rows.
  static Future<RecordSheetRights> read({
    required ProfileRights rights,
    required UnifiedSearchRepository? unified,
    String? timerId,
    String? seriesTimerId,
    RecordSheetMemory? memory,
  }) async {
    final serverJudges = unified?.isAvailable ?? false;
    List<UnifiedRuleOrRequest>? rules;
    if (unified != null &&
        needsRules(
          rights: rights,
          serverJudges: serverJudges,
          seriesTimerId: seriesTimerId,
        )) {
      final read = await unified.rules();
      rules = unified.lastRulesReadFailed ? null : read;
    }
    Map<String, bool>? timerRights;
    if (unified != null &&
        needsTimerRights(
          rights: rights,
          serverJudges: serverJudges,
          timerId: timerId,
        )) {
      timerRights = await unified.timerRights();
    }
    return decide(
      rights: rights,
      serverJudges: serverJudges,
      timerId: timerId,
      seriesTimerId: seriesTimerId,
      rules: rules,
      timerRights: timerRights,
      memory: memory,
    );
  }

  @override
  String toString() => 'RecordSheetRights(canRecord: $canRecord, '
      'showing: $canChangeShowing, series: $canChangeSeries)';
}

/// What this screen has learnt from the server's answers since it opened:
/// the bookings and rules it refused to let this profile change, as the
/// household's. A rule the server lists says so ahead ([RecordSheetRights]);
/// a one-off booking outside any rule is only known by asking, once.
class RecordSheetMemory {
  /// Booking and rule ids the server refused to let this profile change.
  final Set<String> refused = <String>{};

  void wasRefused(String? id) {
    if (id != null && id.isNotEmpty) refused.add(id);
  }
}
