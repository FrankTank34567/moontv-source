import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../utils/recording_coverage.dart';
import '../viewmodels/series_recordings_view_model.dart';
import 'recording_rule_options.dart';

/// One row of the single standing-rule manager (the Recording Manager).
///
/// TIVO-DESIGN-PRINCIPLES.md §2/§3: ongoing priority lives in exactly ONE
/// list, and every kind of standing rule shares one manager. Before this the
/// app had two screens that disagreed -- a Jellyfin-only "Series Recordings"
/// that could edit everything, and this list, which saw all three systems but
/// could only reprioritise and delete.
///
/// A [ManagedRule] is the union of the two: the plugin's `RuleOrRequest` (the
/// authoritative description of the standing intent) plus, when one exists,
/// the Jellyfin `SeriesTimer` that is the writable handle on it.
@immutable
class ManagedRule {
  /// The rule as the plugin describes it, or -- for a Jellyfin series timer
  /// the plugin does not list -- a locally synthesised equivalent.
  final UnifiedRuleOrRequest rule;

  /// The Jellyfin series timer backing this rule, when there is one.
  ///
  /// For a `jellyfin-native` rule this is Jellyfin's own timer. For a
  /// `tvheadend` rule it is the read-only PROJECTION the server plugin
  /// publishes (`TvHeadendDvrService`, `ServiceName: "TVHeadend Rules"`) --
  /// same single intent, surfaced through Jellyfin's API so that keep-count
  /// and cancel work through the stock endpoints. Null when the plugin lists a
  /// rule Jellyfin has no handle for at all (any Seerr request, and any
  /// TVHeadend rule on a server without the DVR bridge).
  final SeriesTimerItem? timer;

  const ManagedRule({required this.rule, this.timer});

  ManagedRule copyWith({UnifiedRuleOrRequest? rule, SeriesTimerItem? timer}) =>
      ManagedRule(rule: rule ?? this.rule, timer: timer ?? this.timer);

  String get id => rule.id;
  String get title => rule.title;
  bool get isRequest => rule.isSeerr;

  /// True when this row's Jellyfin handle is a projection of a rule that
  /// really lives in TVHeadend, rather than a Jellyfin-owned timer.
  bool get timerIsProjection => rule.isTvHeadend;

  /// Which system actually holds the rule, and therefore which settings can be
  /// expressed at all.
  ///
  /// `watchfor` used to fall through to [RecordingRuleKind.jellyfinNative],
  /// and because a Watch For rule has no Jellyfin series timer behind it
  /// (measured on this household's server on 2026-09-13: three `wf-` rules,
  /// zero matching timers) the editor showed it as a rule nothing could be
  /// done to, under a coverage sentence that named the wrong reach. It is its
  /// own kind now, and it is the kind the source control belongs to.
  RecordingRuleKind get kind => switch (rule.sourceSystem) {
        'seerr' => RecordingRuleKind.seerrRequest,
        'tvheadend' => RecordingRuleKind.tvheadendFulltext,
        'watchfor' => RecordingRuleKind.watchForRule,
        _ => RecordingRuleKind.jellyfinNative,
      };
}

/// Reads the `ExternalId` a Jellyfin series timer carries.
///
/// For a timer published by the server plugin's `TvHeadendDvrService` this is
/// the TVHeadend autorec uuid -- which is exactly the `Id` the plugin's
/// `/UnifiedSearch/Rules` returns for the same rule. That identity is the
/// de-duplication key; see [mergeStandingRules].
String? seriesTimerExternalId(SeriesTimerItem timer) {
  final raw = timer.rawData['ExternalId'];
  if (raw == null) return null;
  final text = raw.toString().trim();
  return text.isEmpty ? null : text;
}

/// Merges the plugin's rule list with Jellyfin's own series timers into the one
/// list the manager shows.
///
/// **The de-duplication key is identity, not title.** A Jellyfin series timer
/// is already represented when either
///   * its `Id` is a rule id -- the plugin listed it as `jellyfin-native`; or
///   * its `ExternalId` is a rule id -- the plugin listed the TVHeadend rule
///     this timer is a projection of.
///
/// Verified against the live server 2026-09-07: the four titles that appeared
/// in BOTH screens (Local News, Lions Games, Red Wings Games, Weather Now)
/// are one intent each, not two. Each of those Jellyfin timers carries
/// `ServiceName: "TVHeadend Rules"` and an `ExternalId` equal to the TVHeadend
/// autorec uuid the plugin returns, and their downstream Jellyfin timers map
/// 1:1 onto TVHeadend's own upcoming DVR entries -- nothing is recorded twice
/// (`TvHeadendDvrService` exposes no channels and no streams, so Jellyfin has
/// nothing to tune; its timers are surfaced, not executed).
///
/// The server plugin does its own de-dup on TITLE, which happens to give the
/// same answer on this server but would wrongly hide a genuinely native timer
/// that shares a title with a TVHeadend rule. Matching on ids here is strictly
/// safer, and it is also what gives every TVHeadend row its writable handle.
List<ManagedRule> mergeStandingRules({
  required List<UnifiedRuleOrRequest> rules,
  required List<SeriesTimerItem> timers,
}) {
  final ruleIds = <String>{for (final r in rules) r.id};
  final timerForRuleId = <String, SeriesTimerItem>{};
  final claimed = <String>{};

  for (final timer in timers) {
    if (ruleIds.contains(timer.id)) {
      timerForRuleId[timer.id] = timer;
      claimed.add(timer.id);
      continue;
    }
    final external = seriesTimerExternalId(timer);
    if (external != null && ruleIds.contains(external)) {
      timerForRuleId[external] = timer;
      claimed.add(timer.id);
    }
  }

  final merged = <ManagedRule>[
    for (final rule in rules)
      ManagedRule(rule: rule, timer: timerForRuleId[rule.id]),
  ];

  // Anything Jellyfin knows about that the plugin never mentioned -- a server
  // with no Unified Search plugin at all, or a timer created after the
  // plugin's last look. These are the rows the old Series Recordings screen
  // was the only way to reach.
  for (final timer in timers) {
    if (claimed.contains(timer.id)) continue;
    merged.add(
      ManagedRule(
        rule: UnifiedRuleOrRequest(
          sourceSystem: 'jellyfin-native',
          id: timer.id,
          // TODO(l10n)
          title: timer.name,
          status: 'watching',
          coverage: UnifiedCoverage.recordingAuthoritativeBroadcast,
          // Read off the timer, because this row has no plugin description to
          // read it from and the timer is the thing that actually holds the
          // setting. the owner's standing rule leaves no room for a row that says
          // nothing about its own reach: a rule set to new showings only is
          // turning airings down whether or not a plugin happened to list it.
          //
          // The wording is the SAME wording the plugin sends for the same
          // setting, so a household whose server lists some timers and not
          // others never sees the one setting described two ways.
          recordNewOnly: timer.rawData['RecordNewOnly'] as bool?,
          recordNewOnlyLabel: switch (timer.rawData['RecordNewOnly']) {
            // TODO(l10n)
            true => 'New showings only',
            // TODO(l10n)
            false => 'New showings and repeats',
            _ => null,
          },
          recordNewOnlySetBy: 'set on this rule',
        ),
        timer: timer,
      ),
    );
  }

  return List<ManagedRule>.unmodifiable(merged);
}

/// Normalises a show's name for matching: case, edge whitespace and runs of
/// inner whitespace all stop mattering.
String _matchKey(String raw) =>
    raw.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');

/// Finds the standing rule that covers a show, given the only key a library
/// detail page has: its name.
///
/// The list passed in must be the one [mergeStandingRules] built. That is the
/// point: a show page and the Recording Manager have to agree about whether a
/// show is being recorded, and the only way to guarantee that is for both to
/// read the same merged list rather than each running its own query.
///
/// Matching is by name because a library item and a standing rule have no id
/// in common. A rule is a match when either
///   * its title is the show's name; or
///   * its phrase is the show's name. A phrase rule created from this show
///     stores the name it was made from, and that is what makes a rule made
///     here recognisable here afterwards.
///
/// An exact title match always wins over a phrase match, so a series rule is
/// never shadowed by a phrase rule that happens to share the words.
///
/// Requests are skipped. A request is not a recording, so it cannot be the
/// answer to "is this being recorded".
ManagedRule? standingRuleForTitle(List<ManagedRule> rules, String title) {
  final key = _matchKey(title);
  if (key.isEmpty) return null;
  ManagedRule? byPattern;
  for (final rule in rules) {
    if (rule.isRequest) continue;
    if (_matchKey(rule.title) == key) return rule;
    final pattern = rule.rule.pattern;
    if (byPattern == null && pattern != null && _matchKey(pattern) == key) {
      byPattern = rule;
    }
  }
  return byPattern;
}

/// Turning a merged row into the one editor's input.
///
/// The whole point of the merge is that every row opens the SAME
/// [RecordingOptionsScreen]. What differs is only which rows that screen is
/// allowed to show, and that is decided here -- from what the backing system
/// can really be made to store, not from what would look tidy.
extension ManagedRuleEditing on ManagedRule {
  /// What this rule takes -- new showings only, or repeats too -- for a rule
  /// that can only REPORT it.
  ///
  /// Every kind states this. Two can also change it: a server-held series
  /// timer, because the app holds a writable handle on it, and a Watch For
  /// rule on a server whose settings route takes the answer (measured
  /// 2026-09-14 against a disposable rule; before that the same route answered
  /// 400 to every spelling of the field). Where neither holds, the fact is put
  /// on the screen as a fact and no control is drawn that would do nothing.
  ///
  /// Null where the row IS a control, so the two can never appear together.
  String? get _newShowingsStatement =>
      rule.canSetNewShowings ? null : newShowingsPhrase(rule);

  /// Which airings this rule takes, as the SERVER reported it -- never as this
  /// class's own default.
  ///
  /// Null when the server said nothing, and then [RecordingRuleOptions
  /// .episodesKnown] is false and the screen stops claiming an answer. the owner's
  /// Lions rule is why: its editor read "Recording new episodes" off the
  /// constructor default and would have said the same of a rule set to take
  /// repeats.
  EpisodeSelection? get _newShowings => switch (rule.recordNewOnly) {
        true => EpisodeSelection.newOnly,
        false => EpisodeSelection.newAndRepeats,
        null => null,
      };

  /// The one coverage sentence for this rule, from the one place that decides
  /// it. The editor and the manager row read the same function, so the two
  /// screens cannot describe the same rule differently.
  String? get _coverageSentence =>
      coverageHeadline(rule.coverage, serverLabel: rule.coverageLabel);

  static Duration? _seconds(int? seconds) =>
      seconds == null ? null : Duration(seconds: seconds);

  /// The rule as the editor sees it, with every row it cannot save removed.
  ///
  /// Where the server keeps (the row carried `KeepUntil` and `KeepEditable:
  /// true`; the design notes, "Keeping settings on every
  /// rule"), Keep until and Keep at most are the server's, on any kind of rule.
  RecordingRuleOptions editorOptions() {
    final options = _editorOptions();
    if (!rule.canSetKeeping || kind == RecordingRuleKind.seerrRequest) {
      return options;
    }
    return options.copyWith(
      keepingOnServer: true,
      keepUntilDeleted: rule.keepsUntilDeleted,
      keepAtMost: rule.keepAtMost ?? 0,
      keepFullNote: rule.full == true ? rule.fullNote : null,
      keepAtMostServerLabel: rule.keepAtMostLabel,
      keepAtMostServerValue: rule.keepAtMost,
      heldCount: rule.heldCount,
      keptCount: rule.keptCount,
    );
  }

  RecordingRuleOptions _editorOptions() {
    final handle = timer;
    switch (kind) {
      // Nothing about a request is adjustable. The editor is still the right
      // destination -- it is where "cancel this" lives, and one door beats two.
      case RecordingRuleKind.seerrRequest:
        return RecordingRuleOptions(
          kind: RecordingRuleKind.seerrRequest,
          coverageLabel: _coverageSentence,
        );

      // A Watch For rule. Every row it gets is one the server will really
      // store, and every one of them is decided from what the rule itself
      // said rather than from the kind: the choices and words for the source
      // row come off the rule, and the new-showings row and the arrows appear
      // only when the rule list says this server has those write routes. A
      // server without them states both settings instead.
      case RecordingRuleKind.watchForRule:
        return RecordingRuleOptions(
          kind: RecordingRuleKind.watchForRule,
          sourcePreference: rule.sourcePreference,
          sourceOptions: rule.sourcePreferenceOptions,
          coverageLabel: _coverageSentence,
          priority: RulePriorityLabel.fromValue(rule.priority),
          // How long it keeps looking, and how good a picture it insists on.
          // Both are read off the rule and never assumed: a server too old to
          // send them is also too old to store them, and `canSetPatience-
          // AndQuality` reads exactly that, so the two rows disappear on such
          // a server rather than writing into a route that is not there.
          patienceDays: rule.patienceDays ?? 0,
          qualityFloorHeight: rule.qualityFloorHeight ?? 0,
          episodes: _newShowings ?? EpisodeSelection.newOnly,
          episodesKnown: _newShowings != null,
          episodesStatement: _newShowingsStatement,
          episodesStatementNote: newShowingsSetByNote(rule),
          // How early it starts and how long it keeps going: what is stored
          // on the rule, or the usual for its kind when nothing is. Both
          // usuals come off the row, never from this file, because the
          // server is what knows a team rule's usual is 30 minutes.
          startEarly: Duration(
            seconds: rule.prePaddingSeconds ?? rule.usualPrePaddingSeconds ?? 0,
          ),
          stopLate: Duration(
            seconds:
                rule.postPaddingSeconds ?? rule.usualPostPaddingSeconds ?? 0,
          ),
          usualStartEarly: _seconds(rule.usualPrePaddingSeconds),
          usualStopLate: _seconds(rule.usualPostPaddingSeconds),
          usualSportsStopLate: _seconds(rule.usualSportsPostPaddingSeconds),
          stopLateSetOnRule: rule.postPaddingSeconds != null,
          capabilityOverrides: RecordingRuleCapabilities.forKind(
            RecordingRuleKind.watchForRule,
          ).restrict(
            source: rule.canSetSource,
            patienceAndQuality: rule.canSetPatienceAndQuality,
            episodes: rule.canSetNewShowings,
            priority: rule.canSetPriority,
            padding: rule.canSetPadding,
          ),
        );

      // A TVHeadend autorec. Priority is real (the plugin has a priority
      // endpoint) and so is the keep-count (the plugin's DVR bridge writes
      // `maxcount` straight back into TVHeadend) -- but only when this server
      // actually publishes the bridge's series timer, hence the handle test.
      //
      // The sport qualifier is withheld on a SAVED rule: nothing server-side
      // stores it (the plugin writes no `cat1`), so offering it here would be
      // a control that forgets. It remains on the creation path, where it does
      // shape what gets made. The "what this matches" preview is unaffected --
      // it is gated on the rule matching a phrase, not on that row.
      case RecordingRuleKind.tvheadendFulltext:
        return RecordingRuleOptions(
          kind: RecordingRuleKind.tvheadendFulltext,
          // Read off the rule, never assumed. This branch used to hard-code
          // "antenna only" for every rule that reached it, which was still
          // true here but was the same assumption that made a Watch For rule
          // claim it too.
          coverageLabel: _coverageSentence,
          keepAtMost: rule.maxCount ?? 0,
          priority: RulePriorityLabel.fromValue(rule.priority),
          episodes: _newShowings ?? EpisodeSelection.newOnly,
          episodesKnown: _newShowings != null,
          episodesStatement: _newShowingsStatement,
          episodesStatementNote: newShowingsSetByNote(rule),
          capabilityOverrides:
              RecordingRuleCapabilities.forKind(
            RecordingRuleKind.tvheadendFulltext,
          ).restrict(
            keepAtMost: handle != null,
            sport: false,
            source: rule.canSetSource,
          ),
        );

      // A Jellyfin series timer: the full editor, exactly as the old separate
      // "Series Recordings" screen offered it, read from and written back to
      // the same `/LiveTv/SeriesTimers` shape.
      case RecordingRuleKind.jellyfinNative:
        if (handle == null) {
          // The plugin named a native rule Jellyfin has no timer for. Nothing
          // can be written, so nothing is offered but the stop row.
          return RecordingRuleOptions(
            kind: RecordingRuleKind.jellyfinNative,
            coverageLabel: _coverageSentence,
            // No timer to write to, so the setting is reported like every
            // other kind that cannot take it. The row below DOES get a
            // control, because there the handle exists.
            episodes: _newShowings ?? EpisodeSelection.newOnly,
            episodesKnown: _newShowings != null,
            episodesStatement: _newShowingsStatement,
            episodesStatementNote: newShowingsSetByNote(rule),
            capabilityOverrides: const RecordingRuleCapabilities(
              episodes: false,
              channel: false,
              keepAtMost: false,
              padding: false,
              priority: false,
            ),
          );
        }
        return RecordingRuleOptions.fromJellyfinSeriesTimer(handle.rawData)
            .copyWith(
          coverageLabel: _coverageSentence,
          capabilityOverrides: RecordingRuleCapabilities.forKind(
            RecordingRuleKind.jellyfinNative,
          ).restrict(source: rule.canSetSource),
        );
    }
  }
}
